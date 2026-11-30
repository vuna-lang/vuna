open Vuna_runtime
type t_ScanMode = C_ScanMode_ScanDigest | C_ScanMode_ScanImports
and t_ToolContext = { f_ToolContext_tcDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List; f_ToolContext_tcDepHashes : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_ToolContext_tcNeeded : string B_dData_dList.t_List; f_ToolContext_tcOwnNames : string B_dData_dList.t_List; f_ToolContext_tcStats : Driver_dIface.t_SourceInfo B_dData_dList.t_List }
and t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosure.t_ClosureMod B_dData_dList.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe }

# 128 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ensureDirPathFuel = (fun (dtb_u_u1 : string) (dtb_u_u2 : string) (dtb_u_u6 : int) (dtb_u_u7 : string) -> (if (dtb_u_u6 <= 0) then (let dtb_u_u9 = 0 in (Obj.repr ((fun (dtb_u_u10 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u9)))) else (if (if (if (dtb_u_u7 = "") then true else (dtb_u_u7 = ".")) then true else (dtb_u_u7 = "/")) then (let dtb_u_u12 = 0 in (Obj.repr ((fun (dtb_u_u13 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u12)))) else (Obj.repr ((fun (dtb_u_u18 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u21 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1) dtb_u_u7) dtb_u_u18) in (if dtb_u_u21 then (let dtb_u_u23 = 0 in dtb_u_u23) else (let dtb_u_u32 = (((((v_ensureDirPathFuel_u_udirect dtb_u_u1) dtb_u_u2) (dtb_u_u6 - 1)) (Base_dSource.v_parentOfPath dtb_u_u7)) dtb_u_u18) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u1) dtb_u_u7)) dtb_u_u18))))))))))
# 128 "Vuna/Compiler/Driver/Compile.vuna"
and v_ensureDirPathFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u9 = 0 in dtb_u_u9) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u12 = 0 in dtb_u_u12) else (let dtb_u_u21 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u21 then (let dtb_u_u23 = 0 in dtb_u_u23) else (let dtb_u_u32 = (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) (fuel - 1)) (Base_dSource.v_parentOfPath path)) _u_ueffTok) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))

# 125 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_ensureDirPathFuel nFs) nProcess) 256) path))

# 125 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> ((Obj.magic ((((v_ensureDirPathFuel nFs) nProcess) 256) path)) _u_ueffTok))

# 167 "Vuna/Compiler/Driver/Compile.vuna"
let v_modHashPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = (m).Loader_dClosure.f_ClosureMod_cmAddr })

# 180 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__4)
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u55) -> ((Obj.magic ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u55)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u56 : string) (dtb_u_u59 : string) (dtb_u_u60 : string) -> (Obj.repr ((fun (dtb_u_u65 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if (dtb_u_u76 = dtb_u_u60) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65)))))))

# 248 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u76 = content) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))))

# 289 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u85 : string) (dtb_u_u86 : string) -> (let dtb_u_u87 = (dtb_u_u85 ^ "/ffi") in (Obj.repr ((fun (dtb_u_u92 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u80) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 dtb_u_u92) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect dtb_u_u80) dtb_u_u81) (dtb_u_u86 ^ "/ffi")) dtb_u_u92) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u80) (String.concat "" [dtb_u_u87; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u80) (String.concat "" [dtb_u_u86; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) dtb_u_u92) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147))))))))))

# 289 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u87 = (ctxDir ^ "/ffi") in (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 _u_ueffTok) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u87; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) (String.concat "" [outDir; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) _u_ueffTok) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147)))))))

# 323 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaSchema = 2

# 326 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaFileName = "build-meta.json"

# 330 "Vuna/Compiler/Driver/Compile.vuna"
let v_textHash = (fun (s : string) -> (Base_dHash.v_contentKey s))

# 336 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilerFingerprint = (fun (nFs : string) (nEnv : string) -> ((Loader_dFingerprint.v_compilerFingerprintEff nFs) nEnv))

# 336 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilerFingerprint_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> ((Obj.magic ((Loader_dFingerprint.v_compilerFingerprintEff nFs) nEnv)) _u_ueffTok))

# 341 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectVunaMeta = (fun (nFs : string) (dir : string) -> ((((Base_dWalk.v_collectFilesEff nFs) Frontend_dPackages_dSource.v_skipSourceDir) (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))) dir))

# 341 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectVunaMeta_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> ((Obj.magic ((((Base_dWalk.v_collectFilesEff nFs) Frontend_dPackages_dSource.v_skipSourceDir) (fun (dtb_u_u159 : string) -> ((B_dData_dString.v_endsWith ".vuna") dtb_u_u159))) dir)) _u_ueffTok))

# 344 "Vuna/Compiler/Driver/Compile.vuna"
let v_dropPrefixMeta = (fun (prefix : string) (s : string) -> (if ((B_dData_dString.v_startsWith prefix) s) then (((B_dData_dString.v_substring (B_dData_dString.v_byteLength prefix)) (bi_natSub (B_dData_dString.v_byteLength s) (B_dData_dString.v_byteLength prefix))) s) else s))

# 354 "Vuna/Compiler/Driver/Compile.vuna"
let v_slashToDot = (fun (c : int) -> (if (c = 47) then 46 else c))

# 351 "Vuna/Compiler/Driver/Compile.vuna"
let v_slashesToDots = (fun (s : string) -> (B_dData_dList.dtp_pack ((B_dData_dList.v_map v_slashToDot) (B_dData_dList.dtp_unpack s))))

# 357 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleNameOfPath = (fun (rootPath : string) (path : string) -> (let rel0 = ((v_dropPrefixMeta (rootPath ^ "/")) path) in (let rel = (if ((B_dData_dString.v_endsWith ".vuna") rel0) then (((B_dData_dString.v_substring 0) (bi_natSub (B_dData_dString.v_byteLength rel0) 5)) rel0) else rel0) in (v_slashesToDots rel))))

# 372 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = (m).Loader_dClosure.f_ClosureMod_cmKey })

# 381 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_closureHashOf = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> (match dtb__21 with
  | { B_dData_dPair.f_Pair_first = dtb__23; B_dData_dPair.f_Pair_second = dtb__24 } -> ((v_closureHashOf dtb__22) ((mc1 * 1000003) + dtb__24))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 386 "Vuna/Compiler/Driver/Compile.vuna"
let v_entrySource = (fun (dtb_u_u175 : string) (dtb_u_u178 : string) -> (Obj.repr ((fun (dtb_u_u183 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u186 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u175) dtb_u_u178) dtb_u_u183) in (let dtb_u_u188 = { B_dData_dPair.f_Pair_first = "<entry>"; B_dData_dPair.f_Pair_second = (v_textHash dtb_u_u186) } in dtb_u_u188))))))

# 386 "Vuna/Compiler/Driver/Compile.vuna"
let v_entrySource_u_udirect = (fun (nFs : string) (entry : string) _u_ueffTok -> (let dtb_u_u186 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u188 = { B_dData_dPair.f_Pair_first = "<entry>"; B_dData_dPair.f_Pair_second = (v_textHash dtb_u_u186) } in dtb_u_u188)))

# 393 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownRootsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> ((B_dData_dList.v_filter (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((Frontend_dPackages_dPkg.v_rootName r) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))) (Frontend_dPackages_dPkg.v_contextRoots ctx)))

# 426 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilerClosureModule = "Vuna.Compiler.Loader.Fingerprint"

# 452 "Vuna/Compiler/Driver/Compile.vuna"
let v_manifestIdentityOf = (fun (dtb_u_u192 : string) (dtb_u_u195 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u196 : int) -> (let dtb_u_u197 = ((Frontend_dPackages_dPkg.v_rootDir dtb_u_u195) ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u202 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u205 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u192) dtb_u_u197) dtb_u_u202) in (let dtb_u_u211 = Obj.obj ((if dtb_u_u205 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u192) dtb_u_u197) else (let dtb_u_u214 = "" in (Obj.repr ((fun (dtb_u_u215 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u214)))))) in (let dtb_u_u216 = (dtb_u_u211 dtb_u_u202) in (let dtb_u_u218 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName dtb_u_u195); B_dData_dPair.f_Pair_second = (String.concat "" ["manifest:"; (string_of_int (v_textHash dtb_u_u216)); ":"; (string_of_int dtb_u_u196)]) } in dtb_u_u218)))))))))

# 452 "Vuna/Compiler/Driver/Compile.vuna"
let v_manifestIdentityOf_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) (h : int) _u_ueffTok -> (let dtb_u_u197 = ((Frontend_dPackages_dPkg.v_rootDir root) ^ "/vuna.toml") in (let dtb_u_u205 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u197) _u_ueffTok) in (let dtb_u_u211 = Obj.obj ((if dtb_u_u205 then ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u197) else (let dtb_u_u214 = "" in (Obj.repr ((fun (dtb_u_u215 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u214)))))) in (let dtb_u_u216 = (dtb_u_u211 _u_ueffTok) in (let dtb_u_u218 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName root); B_dData_dPair.f_Pair_second = (String.concat "" ["manifest:"; (string_of_int (v_textHash dtb_u_u216)); ":"; (string_of_int h)]) } in dtb_u_u218))))))

# 480 "Vuna/Compiler/Driver/Compile.vuna"
let v_pairText = (fun (p : (string, string) B_dData_dPair.t_Pair) -> (String.concat "" [(B_dData_dPair.v_firstOf p); "="; (B_dData_dPair.v_secondOf p)]))

# 477 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIdentitiesHash = (fun (pairs : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("dep-identities", ((B_dData_dList.v_map v_pairText) pairs)))))

# 483 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaPairText = (fun (mc0 : (string, int) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__31; B_dData_dPair.f_Pair_second = dtb__32 } -> (String.concat "" ["{\"name\":\""; dtb__31; "\",\"hash\":"; (string_of_int dtb__32); "}"])
  | _ -> failwith "DT: impossible branch"
))

# 486 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinJsonList = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (match dtb__34 with
  | B_dData_dList.C_List_Nil -> dtb__33
  | _ -> (String.concat "" [dtb__33; ","; (v_joinJsonList dtb__34)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 507 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaPathOf = (fun (outDir : string) -> (String.concat "" [outDir; "/"; v_metaFileName]))

# 536 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u229 : string) (dtb_u_u232 : string) (dtb_u_u233 : string) (dtb_u_u234 : string) -> (Obj.repr ((fun (dtb_u_u239 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u242 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u229) dtb_u_u232) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (dtb_u_u233, B_dData_dList.C_List_Nil))))))) dtb_u_u239) in (let dtb_u_u244 = (if (dtb_u_u242 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; dtb_u_u234; ": sh build.sh "; dtb_u_u233; " failed in "; dtb_u_u232; " (exit "; (string_of_int dtb_u_u242); ")"]))) in dtb_u_u244))))))

# 536 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u242 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dir) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (out, B_dData_dList.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u244 = (if (dtb_u_u242 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u242); ")"]))) in dtb_u_u244)))

# 551 "Vuna/Compiler/Driver/Compile.vuna"
let v_maybeSemanticText = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> dtb__37
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 556 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSemanticText = (fun (d : Frontend_dManifest.t_Dependency) -> (String.concat "" [(d).Frontend_dManifest.f_Dependency_depAlias; "|"; (Frontend_dManifest.v_depSourceText (d).Frontend_dManifest.f_Dependency_depSource); "|"; (v_maybeSemanticText (d).Frontend_dManifest.f_Dependency_depHash); "|"; (v_maybeSemanticText (d).Frontend_dManifest.f_Dependency_depIdentity)]))

# 560 "Vuna/Compiler/Driver/Compile.vuna"
let v_manifestSemanticText = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> (let man = (dtb__38).Frontend_dPackages_dPkg.f_Package_packageManifest in (let exportsText = (match (man).Frontend_dManifest.f_Manifest_manifestExports with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> ((B_dData_dString.v_join ",") dtb__39)
  | _ -> failwith "DT: impossible branch"
) in (let preludeText = (if (man).Frontend_dManifest.f_Manifest_manifestImplicitPrelude then "true" else "false") in ((B_dData_dString.v_join "\n") (B_dData_dList.C_List__x58__x58_ (("name:" ^ (v_maybeSemanticText (man).Frontend_dManifest.f_Manifest_manifestName)), (B_dData_dList.C_List__x58__x58_ (("exports:" ^ exportsText), (B_dData_dList.C_List__x58__x58_ (("implicit-prelude:" ^ preludeText), ((B_dData_dList.v_map v_depSemanticText) (man).Frontend_dManifest.f_Manifest_manifestDependencies)))))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 589 "Vuna/Compiler/Driver/Compile.vuna"
let v_depPackagesOf = (fun (mc0 : Frontend_dPackages_dPkg.t_Package) -> (match mc0 with
  | { Frontend_dPackages_dPkg.f_Package_packageManifest = dtb__40; Frontend_dPackages_dPkg.f_Package_packageDependencies = dtb__41; Frontend_dPackages_dPkg.f_Package_packageDir = dtb__42 } -> dtb__41
  | _ -> failwith "DT: impossible branch"
))

# 577 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_collectDepPackages = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> (if ((B_dData_dList.v_memName (Frontend_dPackages_dPkg.v_packageName dtb__43)) mc0) then ((v_collectDepPackages mc0) dtb__44) else (match ((v_collectDepPackages (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageName dtb__43), mc0))) (v_depPackagesOf dtb__43)) with
  | { B_dData_dPair.f_Pair_first = dtb__45; B_dData_dPair.f_Pair_second = dtb__46 } -> (match ((v_collectDepPackages dtb__45) dtb__44) with
  | { B_dData_dPair.f_Pair_first = dtb__47; B_dData_dPair.f_Pair_second = dtb__48 } -> { B_dData_dPair.f_Pair_first = dtb__47; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__46) (B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__48))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 592 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_allNamesIn = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> (if ((B_dData_dList.v_memName dtb__49) mc1) then ((v_allNamesIn dtb__50) mc1) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 603 "Vuna/Compiler/Driver/Compile.vuna"
let v_depPackageList = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> (B_dData_dPair.v_secondOf ((v_collectDepPackages B_dData_dList.C_List_Nil) (dtb__51).Frontend_dPackages_dPkg.f_Package_packageDependencies))
  | _ -> failwith "DT: impossible branch"
))

# 609 "Vuna/Compiler/Driver/Compile.vuna"
let v_depPackageCount = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (B_dData_dList.v_length (v_depPackageList ctx)))

# 621 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceObjectCodec = "module-iface 6"

# 629 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("pkg", (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))))))

# 649 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextImplicitPrelude = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__52) -> (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb__52)
  | _ -> failwith "DT: impossible branch"
))

# 655 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgPreludePair = (fun (entry : Loader_dClosure.t_ClosurePkg) -> { B_dData_dPair.f_Pair_first = (entry).Loader_dClosure.f_ClosurePkg_peName; B_dData_dPair.f_Pair_second = (entry).Loader_dClosure.f_ClosurePkg_peImplicitPrelude })

# 658 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findClosurePkg = (fun (mc0 : string) (mc1 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__54) -> (if ((dtb__53).Loader_dClosure.f_ClosurePkg_peName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__53)) else ((v_findClosurePkg mc0) dtb__54))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 662 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findClosureMod = (fun (mc0 : string) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (if ((dtb__55).Loader_dClosure.f_ClosureMod_cmName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__55)) else ((v_findClosureMod mc0) dtb__56))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 690 "Vuna/Compiler/Driver/Compile.vuna"
let v_digestPkgFor = (fun (r : Frontend_dPackages_dPkg.t_Root) -> { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName r); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir r); Loader_dClosure.f_ClosurePkg_peKey = ""; Loader_dClosure.f_ClosurePkg_peEnv = ""; Loader_dClosure.f_ClosurePkg_peImplicitPrelude = true })

# 699 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanModEff = (fun (dtb_u_u287 : string) (dtb_u_u290 : t_ScanMode) (dtb_u_u291 : Loader_dClosure.t_ClosurePkg) (dtb_u_u292 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u293 : string) -> (Obj.repr ((fun (dtb_u_u298 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u301 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u287) dtb_u_u293) dtb_u_u298) in (let dtb_u_u302 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir dtb_u_u292)) dtb_u_u293) in (let dtb_u_u303 = (Base_dHash.v_contentAddress dtb_u_u301) in (let dtb_u_u304 = (v_textHash dtb_u_u301) in (match dtb_u_u290 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u306 = { Loader_dClosure.f_ClosureMod_cmPkg = (dtb_u_u291).Loader_dClosure.f_ClosurePkg_peName; Loader_dClosure.f_ClosureMod_cmPkgKey = (dtb_u_u291).Loader_dClosure.f_ClosurePkg_peKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (dtb_u_u291).Loader_dClosure.f_ClosurePkg_peEnv; Loader_dClosure.f_ClosureMod_cmName = dtb_u_u302; Loader_dClosure.f_ClosureMod_cmPath = dtb_u_u293; Loader_dClosure.f_ClosureMod_cmSrc = dtb_u_u303; Loader_dClosure.f_ClosureMod_cmKey = dtb_u_u304; Loader_dClosure.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosure.f_ClosureMod_cmAddr = "" } in dtb_u_u306)
  | C_ScanMode_ScanImports -> (let dtb_u_u315 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect dtb_u_u287) dtb_u_u293) dtb_u_u301) dtb_u_u298) in (let dtb_u_u316 = (match dtb_u_u315 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u320) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiag.C_Check_OkC (dtb_u_u321) -> (let dtb_u_u322 = ((Loader_dAddr.v_headerOfSource "") (B_dData_dPair.v_firstOf dtb_u_u321)) in (dtb_u_u322).Loader_dAddr.f_ModHeader_mhImports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u318 = { Loader_dClosure.f_ClosureMod_cmPkg = (dtb_u_u291).Loader_dClosure.f_ClosurePkg_peName; Loader_dClosure.f_ClosureMod_cmPkgKey = (dtb_u_u291).Loader_dClosure.f_ClosurePkg_peKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (dtb_u_u291).Loader_dClosure.f_ClosurePkg_peEnv; Loader_dClosure.f_ClosureMod_cmName = dtb_u_u302; Loader_dClosure.f_ClosureMod_cmPath = dtb_u_u293; Loader_dClosure.f_ClosureMod_cmSrc = dtb_u_u303; Loader_dClosure.f_ClosureMod_cmKey = dtb_u_u304; Loader_dClosure.f_ClosureMod_cmImports = dtb_u_u316; Loader_dClosure.f_ClosureMod_cmAddr = "" } in dtb_u_u318)))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 699 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanModEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosure.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (p : string) _u_ueffTok -> (let dtb_u_u301 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) p) _u_ueffTok) in (let dtb_u_u302 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir root)) p) in (let dtb_u_u303 = (Base_dHash.v_contentAddress dtb_u_u301) in (let dtb_u_u304 = (v_textHash dtb_u_u301) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u306 = { Loader_dClosure.f_ClosureMod_cmPkg = (pe).Loader_dClosure.f_ClosurePkg_peName; Loader_dClosure.f_ClosureMod_cmPkgKey = (pe).Loader_dClosure.f_ClosurePkg_peKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosure.f_ClosurePkg_peEnv; Loader_dClosure.f_ClosureMod_cmName = dtb_u_u302; Loader_dClosure.f_ClosureMod_cmPath = p; Loader_dClosure.f_ClosureMod_cmSrc = dtb_u_u303; Loader_dClosure.f_ClosureMod_cmKey = dtb_u_u304; Loader_dClosure.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosure.f_ClosureMod_cmAddr = "" } in dtb_u_u306)
  | C_ScanMode_ScanImports -> (let dtb_u_u315 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect nFs) p) dtb_u_u301) _u_ueffTok) in (let dtb_u_u316 = (match dtb_u_u315 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u320) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiag.C_Check_OkC (dtb_u_u321) -> (let dtb_u_u322 = ((Loader_dAddr.v_headerOfSource "") (B_dData_dPair.v_firstOf dtb_u_u321)) in (dtb_u_u322).Loader_dAddr.f_ModHeader_mhImports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u318 = { Loader_dClosure.f_ClosureMod_cmPkg = (pe).Loader_dClosure.f_ClosurePkg_peName; Loader_dClosure.f_ClosureMod_cmPkgKey = (pe).Loader_dClosure.f_ClosurePkg_peKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosure.f_ClosurePkg_peEnv; Loader_dClosure.f_ClosureMod_cmName = dtb_u_u302; Loader_dClosure.f_ClosureMod_cmPath = p; Loader_dClosure.f_ClosureMod_cmSrc = dtb_u_u303; Loader_dClosure.f_ClosureMod_cmKey = dtb_u_u304; Loader_dClosure.f_ClosureMod_cmImports = dtb_u_u316; Loader_dClosure.f_ClosureMod_cmAddr = "" } in dtb_u_u318)))
  | _ -> failwith "DT: impossible branch"
))))))

# 693 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanRootEff = (fun (dtb_u_u323 : string) (dtb_u_u326 : t_ScanMode) (dtb_u_u327 : Loader_dClosure.t_ClosurePkg) (dtb_u_u328 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u329 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u334 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u337 = (((v_collectVunaMeta_u_udirect dtb_u_u323) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u328)) dtb_u_u334) in ((Obj.magic ((Base_dWalk.v_mapEff (fun (dtb_u_u338 : string) -> (((((v_scanModEff dtb_u_u323) dtb_u_u326) dtb_u_u327) dtb_u_u328) dtb_u_u338))) dtb_u_u337)) dtb_u_u334))))))

# 693 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanRootEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosure.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (acc : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u337 = (((v_collectVunaMeta_u_udirect nFs) (Frontend_dPackages_dPkg.v_rootDir root)) _u_ueffTok) in ((Obj.magic ((Base_dWalk.v_mapEff (fun (dtb_u_u338 : string) -> (((((v_scanModEff nFs) mode) pe) root) dtb_u_u338))) dtb_u_u337)) _u_ueffTok)))

# 675 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanRootsEff = (fun (dtb_u_u339 : string) (dtb_u_u342 : t_ScanMode) (dtb_u_u343 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u344 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u349 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u357 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u352 : Frontend_dPackages_dPkg.t_Root) -> (match dtb_u_u342 with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff dtb_u_u339) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u352)) dtb_u_u352) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u352)) dtb_u_u344) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u354 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u355 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u354)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u356) -> (Obj.magic (((((v_scanRootEff dtb_u_u339) C_ScanMode_ScanImports) dtb_u_u356) dtb_u_u352) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) dtb_u_u343) dtb_u_u349) in (let dtb_u_u359 = ((B_dData_dList.v_concatMap (fun (dtb_u_u361 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u361))) dtb_u_u357) in dtb_u_u359))))))

# 675 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanRootsEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u357 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u352 : Frontend_dPackages_dPkg.t_Root) -> (match mode with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u352)) dtb_u_u352) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u352)) pkgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u354 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u355 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u354)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u356) -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanImports) dtb_u_u356) dtb_u_u352) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) roots) _u_ueffTok) in (let dtb_u_u359 = ((B_dData_dList.v_concatMap (fun (dtb_u_u361 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u361))) dtb_u_u357) in dtb_u_u359)))

# 365 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootSources = (fun (dtb_u_u362 : string) (dtb_u_u365 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u370 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u373 = (((((v_scanRootsEff_u_udirect dtb_u_u362) C_ScanMode_ScanDigest) (B_dData_dList.C_List__x58__x58_ (dtb_u_u365, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) dtb_u_u370) in (let dtb_u_u374 = ((B_dData_dList.v_map v_closurePairOf) dtb_u_u373) in (let dtb_u_u376 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u378 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u379 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u378))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u379))))) dtb_u_u374) in dtb_u_u376)))))))

# 365 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootSources_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u373 = (((((v_scanRootsEff_u_udirect nFs) C_ScanMode_ScanDigest) (B_dData_dList.C_List__x58__x58_ (root, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u374 = ((B_dData_dList.v_map v_closurePairOf) dtb_u_u373) in (let dtb_u_u376 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u378 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u379 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u378))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u379))))) dtb_u_u374) in dtb_u_u376))))

# 375 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootHash = (fun (dtb_u_u380 : string) (dtb_u_u383 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u388 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u391 = (((v_rootSources_u_udirect dtb_u_u380) dtb_u_u383) dtb_u_u388) in (let dtb_u_u393 = ((v_closureHashOf dtb_u_u391) 0) in dtb_u_u393))))))

# 375 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootHash_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u391 = (((v_rootSources_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u393 = ((v_closureHashOf dtb_u_u391) 0) in dtb_u_u393)))

# 396 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextSources = (fun (dtb_u_u395 : string) (dtb_u_u398 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u399 : string) -> (Obj.repr ((fun (dtb_u_u404 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u407 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources dtb_u_u395)) (v_ownRootsOf dtb_u_u398)) dtb_u_u404) in (let dtb_u_u415 = (((v_entrySource_u_udirect dtb_u_u395) dtb_u_u399) dtb_u_u404) in (let dtb_u_u417 = ((B_dData_dList.v_append dtb_u_u407) (B_dData_dList.C_List__x58__x58_ (dtb_u_u415, B_dData_dList.C_List_Nil))) in dtb_u_u417)))))))

# 396 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextSources_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u407 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources nFs)) (v_ownRootsOf ctx)) _u_ueffTok) in (let dtb_u_u415 = (((v_entrySource_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u417 = ((B_dData_dList.v_append dtb_u_u407) (B_dData_dList.C_List__x58__x58_ (dtb_u_u415, B_dData_dList.C_List_Nil))) in dtb_u_u417))))

# 404 "Vuna/Compiler/Driver/Compile.vuna"
let v_dependencyHashes = (fun (dtb_u_u419 : string) (dtb_u_u422 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u422) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u424 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u425 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u424))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u426, dtb_u_u427) -> (Obj.repr ((fun (dtb_u_u432 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u447 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u435 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u440 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u443 = (((v_rootHash_u_udirect dtb_u_u419) dtb_u_u435) dtb_u_u440) in (let dtb_u_u445 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName dtb_u_u435); B_dData_dPair.f_Pair_second = dtb_u_u443 } in dtb_u_u445))))))) dtb_u_u427) dtb_u_u432) in (let dtb_u_u449 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u451 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u452 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u451))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u452))))) dtb_u_u447) in dtb_u_u449)))))
  | _ -> failwith "DT: impossible branch"
))

# 404 "Vuna/Compiler/Driver/Compile.vuna"
let v_dependencyHashes_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextRoots ctx) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u424 = B_dData_dList.C_List_Nil in dtb_u_u424)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u426, dtb_u_u427) -> (let dtb_u_u447 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u435 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u440 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u443 = (((v_rootHash_u_udirect nFs) dtb_u_u435) dtb_u_u440) in (let dtb_u_u445 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName dtb_u_u435); B_dData_dPair.f_Pair_second = dtb_u_u443 } in dtb_u_u445))))))) dtb_u_u427) _u_ueffTok) in (let dtb_u_u449 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u451 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u452 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u451))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u452))))) dtb_u_u447) in dtb_u_u449))
  | _ -> failwith "DT: impossible branch"
))

# 463 "Vuna/Compiler/Driver/Compile.vuna"
let v_depRootIdentityEff = (fun (dtb_u_u453 : string) (dtb_u_u454 : string) (dtb_u_u455 : string) (dtb_u_u460 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u465 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u468 = (((v_rootHash_u_udirect dtb_u_u453) dtb_u_u460) dtb_u_u465) in (let dtb_u_u469 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["dep-identity="; (Frontend_dPackages_dPkg.v_rootName dtb_u_u460); " verdict=manifest src="; (string_of_int dtb_u_u468)])) else 0) in ((Obj.magic (((v_manifestIdentityOf dtb_u_u453) dtb_u_u460) dtb_u_u468)) dtb_u_u465)))))))

# 463 "Vuna/Compiler/Driver/Compile.vuna"
let v_depRootIdentityEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u468 = (((v_rootHash_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u469 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["dep-identity="; (Frontend_dPackages_dPkg.v_rootName root); " verdict=manifest src="; (string_of_int dtb_u_u468)])) else 0) in ((Obj.magic (((v_manifestIdentityOf nFs) root) dtb_u_u468)) _u_ueffTok))))

# 471 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIdentitiesEff = (fun (dtb_u_u470 : string) (dtb_u_u471 : string) (dtb_u_u472 : string) (dtb_u_u477 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u477) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u479 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u480 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u479))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u481, dtb_u_u482) -> ((Base_dWalk.v_mapEff (((v_depRootIdentityEff dtb_u_u470) dtb_u_u471) dtb_u_u472)) dtb_u_u482)
  | _ -> failwith "DT: impossible branch"
))

# 471 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIdentitiesEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextRoots ctx) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u479 = B_dData_dList.C_List_Nil in dtb_u_u479)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u481, dtb_u_u482) -> ((Obj.magic ((Base_dWalk.v_mapEff (((v_depRootIdentityEff nFs) nEnv) nProcess)) dtb_u_u482)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 430 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildIdForEff = (fun (dtb_u_u483 : string) (dtb_u_u484 : string) (dtb_u_u485 : string) (dtb_u_u490 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u495 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u498 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources dtb_u_u483)) (v_ownRootsOf dtb_u_u490)) dtb_u_u495) in (if ((B_dData_dList.v_memName v_compilerClosureModule) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb_u_u498)) then (let dtb_u_u506 = (((((v_depIdentitiesEff_u_udirect dtb_u_u483) dtb_u_u484) dtb_u_u485) dtb_u_u490) dtb_u_u495) in (let dtb_u_u508 = ((Loader_dFingerprint.v_compilerIdOf dtb_u_u498) (v_depIdentitiesHash dtb_u_u506)) in dtb_u_u508)) else ((Obj.magic ((Loader_dFingerprint.v_compilerTagEff dtb_u_u483) dtb_u_u484)) dtb_u_u495)))))))

# 430 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildIdForEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u498 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources nFs)) (v_ownRootsOf ctx)) _u_ueffTok) in (if ((B_dData_dList.v_memName v_compilerClosureModule) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb_u_u498)) then (let dtb_u_u506 = (((((v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u508 = ((Loader_dFingerprint.v_compilerIdOf dtb_u_u498) (v_depIdentitiesHash dtb_u_u506)) in dtb_u_u508)) else ((Obj.magic ((Loader_dFingerprint.v_compilerTagEff nFs) nEnv)) _u_ueffTok))))

# 261 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u510 : string) (dtb_u_u511 : string) (dtb_u_u512 : string) (dtb_u_u517 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u518 : string) (dtb_u_u519 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u524 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u527 = ((((v_ensureDirPath_u_udirect dtb_u_u510) dtb_u_u512) dtb_u_u518) dtb_u_u524) in (let dtb_u_u535 = (((((v_buildIdForEff_u_udirect dtb_u_u510) dtb_u_u511) dtb_u_u512) dtb_u_u517) dtb_u_u524) in (let dtb_u_u543 = ((((v_writeFileIfChanged_u_udirect dtb_u_u510) (String.concat "" [dtb_u_u518; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u535 ^ "\n")) dtb_u_u524) in (let dtb_u_u544 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u552 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u510) dtb_u_u518) dtb_u_u519) dtb_u_u524) in (match dtb_u_u552 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u553) -> (let dtb_u_u555 = (Base_dDiag.C_Check_ErrC (dtb_u_u553)) in dtb_u_u555)
  | Base_dDiag.C_Check_OkC (dtb_u_u557) -> (let dtb_u_u558 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u559 = (Driver_dSplit.v_splitGraph dtb_u_u519) in (let dtb_u_u560 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u568 = (((((v_copyFfiFiles_u_udirect dtb_u_u510) dtb_u_u512) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u517)) dtb_u_u518) dtb_u_u524) in (let dtb_u_u576 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u510) (dtb_u_u518 ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u559) dtb_u_u568)) dtb_u_u524) in (let dtb_u_u577 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u579 = (Base_dDiag.C_Check_OkC (dtb_u_u557)) in dtb_u_u579)))))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 261 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u527 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u535 = (((((v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u543 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u535 ^ "\n")) _u_ueffTok) in (let dtb_u_u544 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u552 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u552 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u553) -> (let dtb_u_u555 = (Base_dDiag.C_Check_ErrC (dtb_u_u553)) in dtb_u_u555)
  | Base_dDiag.C_Check_OkC (dtb_u_u557) -> (let dtb_u_u558 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u559 = (Driver_dSplit.v_splitGraph files) in (let dtb_u_u560 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u568 = (((((v_copyFfiFiles_u_udirect nFs) nProcess) (Frontend_dPackages_dPkg.v_contextDir ctx)) outDir) _u_ueffTok) in (let dtb_u_u576 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u559) dtb_u_u568)) _u_ueffTok) in (let dtb_u_u577 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u579 = (Base_dDiag.C_Check_OkC (dtb_u_u557)) in dtb_u_u579)))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 494 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildMetaText = (fun (dtb_u_u581 : string) (dtb_u_u582 : string) (dtb_u_u586 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u587 : string) (dtb_u_u588 : bool) -> (Obj.repr ((fun (dtb_u_u593 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u596 = ((((v_contextSources_u_udirect dtb_u_u581) dtb_u_u586) dtb_u_u587) dtb_u_u593) in (let dtb_u_u604 = (((v_dependencyHashes_u_udirect dtb_u_u581) dtb_u_u586) dtb_u_u593) in (let dtb_u_u612 = (((Loader_dFingerprint.v_cacheTagEff_u_udirect dtb_u_u581) dtb_u_u582) dtb_u_u593) in (let dtb_u_u613 = (v_textHash (v_manifestSemanticText (dtb_u_u586).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u614 = (Base_dSource.v_baseName dtb_u_u587) in (let dtb_u_u615 = (if dtb_u_u588 then "true" else "false") in (let dtb_u_u617 = (String.concat "" ["{\"schema\":"; (string_of_int v_metaSchema); ",\"compiler\":\""; dtb_u_u612; "\",\"package\":\""; (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u586); "\",\"entry\":\""; dtb_u_u614; "\",\"linked\":"; dtb_u_u615; ",\"closure\":"; (string_of_int ((v_closureHashOf dtb_u_u596) 0)); ",\"manifest\":"; (string_of_int dtb_u_u613); ",\"sources\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u596)); "],\"dependencies\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u604)); "]}\n"]) in dtb_u_u617)))))))))))

# 494 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildMetaText_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (linked : bool) _u_ueffTok -> (let dtb_u_u596 = ((((v_contextSources_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u604 = (((v_dependencyHashes_u_udirect nFs) ctx) _u_ueffTok) in (let dtb_u_u612 = (((Loader_dFingerprint.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u613 = (v_textHash (v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u614 = (Base_dSource.v_baseName entry) in (let dtb_u_u615 = (if linked then "true" else "false") in (let dtb_u_u617 = (String.concat "" ["{\"schema\":"; (string_of_int v_metaSchema); ",\"compiler\":\""; dtb_u_u612; "\",\"package\":\""; (Frontend_dPackages_dPkg.v_contextPackageName ctx); "\",\"entry\":\""; dtb_u_u614; "\",\"linked\":"; dtb_u_u615; ",\"closure\":"; (string_of_int ((v_closureHashOf dtb_u_u596) 0)); ",\"manifest\":"; (string_of_int dtb_u_u613); ",\"sources\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u596)); "],\"dependencies\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u604)); "]}\n"]) in dtb_u_u617))))))))

# 510 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeBuildMeta = (fun (dtb_u_u619 : string) (dtb_u_u620 : string) (dtb_u_u624 : string) (dtb_u_u625 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u626 : string) (dtb_u_u627 : bool) -> (Obj.repr ((fun (dtb_u_u632 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u635 = ((((((v_buildMetaText_u_udirect dtb_u_u619) dtb_u_u620) dtb_u_u625) dtb_u_u626) dtb_u_u627) dtb_u_u632) in (let dtb_u_u643 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u619) (v_metaPathOf dtb_u_u624)) dtb_u_u635) dtb_u_u632) in (let dtb_u_u645 = dtb_u_u643 in dtb_u_u645)))))))

# 510 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeBuildMeta_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (linked : bool) _u_ueffTok -> (let dtb_u_u635 = ((((((v_buildMetaText_u_udirect nFs) nEnv) ctx) entry) linked) _u_ueffTok) in (let dtb_u_u643 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (v_metaPathOf outDir)) dtb_u_u635) _u_ueffTok) in (let dtb_u_u645 = dtb_u_u643 in dtb_u_u645))))

# 518 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaUpToDate = (fun (dtb_u_u647 : string) (dtb_u_u648 : string) (dtb_u_u652 : string) (dtb_u_u653 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u654 : string) (dtb_u_u655 : string) -> (let dtb_u_u656 = (v_metaPathOf dtb_u_u652) in (Obj.repr ((fun (dtb_u_u661 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u664 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u647) dtb_u_u656) dtb_u_u661) in (let dtb_u_u670 = Obj.obj ((if dtb_u_u664 then ((B_dEffect_dFs.v_fsFileExists dtb_u_u647) dtb_u_u655) else (let dtb_u_u673 = false in (Obj.repr ((fun (dtb_u_u674 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u673)))))) in (let dtb_u_u675 = (dtb_u_u670 dtb_u_u661) in (if (if dtb_u_u664 then dtb_u_u675 else false) then (let dtb_u_u683 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u647) dtb_u_u656) dtb_u_u661) in (let dtb_u_u691 = ((((((v_buildMetaText_u_udirect dtb_u_u647) dtb_u_u648) dtb_u_u653) dtb_u_u654) true) dtb_u_u661) in (let dtb_u_u693 = (dtb_u_u683 = dtb_u_u691) in dtb_u_u693))) else (let dtb_u_u696 = false in dtb_u_u696))))))))))

# 518 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaUpToDate_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (binPath : string) _u_ueffTok -> (let dtb_u_u656 = (v_metaPathOf outDir) in (let dtb_u_u664 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u656) _u_ueffTok) in (let dtb_u_u670 = Obj.obj ((if dtb_u_u664 then ((B_dEffect_dFs.v_fsFileExists nFs) binPath) else (let dtb_u_u673 = false in (Obj.repr ((fun (dtb_u_u674 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u673)))))) in (let dtb_u_u675 = (dtb_u_u670 _u_ueffTok) in (if (if dtb_u_u664 then dtb_u_u675 else false) then (let dtb_u_u683 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u656) _u_ueffTok) in (let dtb_u_u691 = ((((((v_buildMetaText_u_udirect nFs) nEnv) ctx) entry) true) _u_ueffTok) in (let dtb_u_u693 = (dtb_u_u683 = dtb_u_u691) in dtb_u_u693))) else (let dtb_u_u696 = false in dtb_u_u696)))))))

# 723 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModsEff = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextRoots ctx)) pkgs))

# 723 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModsEff_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextRoots ctx)) pkgs)) _u_ueffTok))

# 731 "Vuna/Compiler/Driver/Compile.vuna"
let v_appendPrelude = (fun (preludeByPkg : (string, bool) B_dContainer_dHashMap.t_HashMap) (hasPrelude : bool) (m : Loader_dClosure.t_ClosureMod) -> (let enabled = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (m).Loader_dClosure.f_ClosureMod_cmPkg) preludeByPkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> dtb__122
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if (if (if (if hasPrelude then enabled else false) then ((m).Loader_dClosure.f_ClosureMod_cmName <> "Prelude") else false) then (B_dData_dBool.v_not ((B_dData_dList.v_memName "Prelude") (m).Loader_dClosure.f_ClosureMod_cmImports)) else false) then { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosure.f_ClosureMod_cmImports) (B_dData_dList.C_List__x58__x58_ ("Prelude", B_dData_dList.C_List_Nil))); Loader_dClosure.f_ClosureMod_cmAddr = "" } else m)))

# 752 "Vuna/Compiler/Driver/Compile.vuna"
let v_modNameOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 755 "Vuna/Compiler/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 758 "Vuna/Compiler/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 770 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__123) -> dtb__123
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 780 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (v_modNameOf m); B_dData_dPair.f_Pair_second = (String.concat "" [(m).Loader_dClosure.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosure.f_ClosureMod_cmSrc]) })

# 777 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 784 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAddrOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> (Loader_dAddr.v_addrOf ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("module-iface", (B_dData_dList.C_List__x58__x58_ (v_ifaceObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgKey, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmName, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmSrc, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgEnv, B_dData_dList.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosure.f_ClosureMod_cmImports))))

# 789 "Vuna/Compiler/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = (m).Loader_dClosure.f_ClosureMod_cmImports; Loader_dClosure.f_ClosureMod_cmAddr = ((v_ifaceAddrOf srcTbl) m) })

# 809 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u722 : string) (dtb_u_u723 : string) (dtb_u_u724 : string) (dtb_u_u725 : string) (dtb_u_u731 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u732 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u737 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u740 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u737) in (let dtb_u_u748 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u723) dtb_u_u737) in (let dtb_u_u756 = ((((v_closureModsEff_u_udirect dtb_u_u722) dtb_u_u731) dtb_u_u732) dtb_u_u737) in (let dtb_u_u764 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u723) dtb_u_u737) in (let dtb_u_u765 = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map v_modNameOf) dtb_u_u756)) in (let dtb_u_u766 = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) dtb_u_u732)) in (let dtb_u_u767 = ((B_dData_dList.v_map ((v_appendPrelude dtb_u_u766) dtb_u_u765)) dtb_u_u756) in (let dtb_u_u768 = (v_srcTblOf dtb_u_u767) in (let dtb_u_u769 = ((B_dData_dList.v_map (v_withAddr dtb_u_u768)) dtb_u_u767) in (let dtb_u_u775 = Obj.obj ((let dtb_u_u778 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u767)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u764 - dtb_u_u748) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u779 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u778))))) in (let dtb_u_u780 = (dtb_u_u775 dtb_u_u737) in (let dtb_u_u788 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u737) in (let dtb_u_u789 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u769) in (let dtb_u_u790 = (Driver_dGraph.v_graphStats dtb_u_u789) in (let dtb_u_u791 = (match (Driver_dGraph.v_graphLayers dtb_u_u789) with
  | Base_dDiag.C_Check_OkC (dtb_u_u796) -> (string_of_int (B_dData_dList.v_length dtb_u_u796))
  | Base_dDiag.C_Check_ErrC (dtb_u_u797) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u792 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u790).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u790).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u790).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u791])) else 0) in (let dtb_u_u794 = dtb_u_u769 in dtb_u_u794)))))))))))))))))))))

# 809 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u740 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u748 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u756 = ((((v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u764 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u765 = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map v_modNameOf) dtb_u_u756)) in (let dtb_u_u766 = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) pkgs)) in (let dtb_u_u767 = ((B_dData_dList.v_map ((v_appendPrelude dtb_u_u766) dtb_u_u765)) dtb_u_u756) in (let dtb_u_u768 = (v_srcTblOf dtb_u_u767) in (let dtb_u_u769 = ((B_dData_dList.v_map (v_withAddr dtb_u_u768)) dtb_u_u767) in (let dtb_u_u775 = Obj.obj ((let dtb_u_u778 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u767)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u764 - dtb_u_u748) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u779 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u778))))) in (let dtb_u_u780 = (dtb_u_u775 _u_ueffTok) in (let dtb_u_u788 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u789 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u769) in (let dtb_u_u790 = (Driver_dGraph.v_graphStats dtb_u_u789) in (let dtb_u_u791 = (match (Driver_dGraph.v_graphLayers dtb_u_u789) with
  | Base_dDiag.C_Check_OkC (dtb_u_u796) -> (string_of_int (B_dData_dList.v_length dtb_u_u796))
  | Base_dDiag.C_Check_ErrC (dtb_u_u797) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u792 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u790).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u790).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u790).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u791])) else 0) in (let dtb_u_u794 = dtb_u_u769 in dtb_u_u794))))))))))))))))))

# 901 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleStateDirEff = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb__138))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))
  | _ -> failwith "DT: impossible branch"
))

# 901 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleStateDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u803) -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb_u_u803))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 908 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleIfaceDirEff = (fun (dtb_u_u804 : string) (dtb_u_u807 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u808 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u813 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u816 = ((((v_moduleStateDirEff_u_udirect dtb_u_u804) dtb_u_u807) dtb_u_u808) dtb_u_u813) in (let dtb_u_u818 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u816) in dtb_u_u818))))))

# 908 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleIfaceDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u816 = ((((v_moduleStateDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u818 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u816) in dtb_u_u818)))

# 915 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownIfaceDirEff = (fun (dtb_u_u820 : string) (dtb_u_u821 : string) (dtb_u_u825 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u830 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u833 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u820) dtb_u_u821) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u825)) dtb_u_u830) in (let dtb_u_u834 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u833) in (let dtb_u_u842 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u820) dtb_u_u834) dtb_u_u830) in (let dtb_u_u844 = dtb_u_u834 in dtb_u_u844))))))))

# 915 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownIfaceDirEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u833 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u834 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u833) in (let dtb_u_u842 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) dtb_u_u834) _u_ueffTok) in (let dtb_u_u844 = dtb_u_u834 in dtb_u_u844)))))

# 926 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceInEff = (fun (dtb_u_u846 : string) (dtb_u_u849 : string) (dtb_u_u850 : string) -> (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u855 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u858 = (((((Base_dStore.v_storeReadEff_u_udirect dtb_u_u846) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u849; "/"; dtb_u_u850])) dtb_u_u855) in (let dtb_u_u860 = (match dtb_u_u858 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u862) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u862)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u860)))))))

# 926 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceInEff_u_udirect = (fun (nFs : string) (dir : string) (a : string) _u_ueffTok -> ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u855 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u858 = (((((Base_dStore.v_storeReadEff_u_udirect nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dir; "/"; a])) dtb_u_u855) in (let dtb_u_u860 = (match dtb_u_u858 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u862) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u862)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u860))))))) _u_ueffTok))

# 938 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceOfModEff = (fun (dtb_u_u863 : string) (dtb_u_u864 : string) (dtb_u_u868 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u869 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u874 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u877 = ((((v_moduleIfaceDirEff_u_udirect dtb_u_u864) dtb_u_u868) dtb_u_u869) dtb_u_u874) in ((Obj.magic (((v_readIfaceInEff dtb_u_u863) dtb_u_u877) (dtb_u_u869).Loader_dClosure.f_ClosureMod_cmAddr)) dtb_u_u874))))))

# 938 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u877 = ((((v_moduleIfaceDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in ((Obj.magic (((v_readIfaceInEff nFs) dtb_u_u877) (m).Loader_dClosure.f_ClosureMod_cmAddr)) _u_ueffTok)))

# 960 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_readIfaceListPartialSeq = (fun (dtb_u_u878 : string) (dtb_u_u879 : string) (dtb_u_u883 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u884 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u884 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u885, dtb_u_u886) -> (Obj.repr ((fun (dtb_u_u891 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u894 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u878) dtb_u_u879) dtb_u_u883) dtb_u_u885) dtb_u_u891) in (let dtb_u_u902 = (((((v_readIfaceListPartialSeq_u_udirect dtb_u_u878) dtb_u_u879) dtb_u_u883) dtb_u_u886) dtb_u_u891) in (let dtb_u_u904 = (match dtb_u_u894 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u902
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u906) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u906, dtb_u_u902))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u904))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u908 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u909 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u908))))
  | _ -> failwith "DT: impossible branch"
))
# 960 "Vuna/Compiler/Driver/Compile.vuna"
and v_readIfaceListPartialSeq_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u885, dtb_u_u886) -> (let dtb_u_u894 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u885) _u_ueffTok) in (let dtb_u_u902 = (((((v_readIfaceListPartialSeq_u_udirect nFs) nEnv) mc0) dtb_u_u886) _u_ueffTok) in (let dtb_u_u904 = (match dtb_u_u894 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u902
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u906) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u906, dtb_u_u902))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u904)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u908 = B_dData_dList.C_List_Nil in dtb_u_u908)
  | _ -> failwith "DT: impossible branch"
))

# 972 "Vuna/Compiler/Driver/Compile.vuna"
let v_modImportsOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 975 "Vuna/Compiler/Driver/Compile.vuna"
let v_modPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = m })

# 978 "Vuna/Compiler/Driver/Compile.vuna"
let v_readPlannedIface = (fun (dtb_u_u912 : string) (dtb_u_u913 : string) (dtb_u_u917 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u918 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u923 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u926 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u912) dtb_u_u913) dtb_u_u917) dtb_u_u918) dtb_u_u923) in (let dtb_u_u928 = { B_dData_dPair.f_Pair_first = (dtb_u_u918).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u926 } in dtb_u_u928))))))

# 978 "Vuna/Compiler/Driver/Compile.vuna"
let v_readPlannedIface_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u926 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u928 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u926 } in dtb_u_u928)))

# 988 "Vuna/Compiler/Driver/Compile.vuna"
let v_countIfaceHit = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__159; B_dData_dPair.f_Pair_second = dtb__160 } -> (match dtb__160 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 984 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_countIfaceHits = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> ((v_countIfaceHit dtb__162) + (v_countIfaceHits dtb__163))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 999 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_lookupPlanned = (fun (mc0 : string) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (match dtb__164 with
  | { B_dData_dPair.f_Pair_first = dtb__166; B_dData_dPair.f_Pair_second = dtb__167 } -> (if (dtb__166 = mc0) then dtb__167 else ((v_lookupPlanned mc0) dtb__165))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 992 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_collectPlanned = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__168, dtb__169) -> (match ((v_lookupPlanned (dtb__168).Loader_dClosure.f_ClosureMod_cmName) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> (B_dData_dList.C_List__x58__x58_ (dtb__170, ((v_collectPlanned dtb__169) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_collectPlanned dtb__169) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 947 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceListPartialEff = (fun (dtb_u_u948 : string) (dtb_u_u949 : string) (dtb_u_u953 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u954 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) dtb_u_u954) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u955) -> ((((v_readIfaceListPartialSeq dtb_u_u948) dtb_u_u949) dtb_u_u953) dtb_u_u954)
  | Base_dDiag.C_Check_OkC (dtb_u_u956) -> (let dtb_u_u957 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u956) in (Obj.repr ((fun (dtb_u_u962 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u966 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u965 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface dtb_u_u948) dtb_u_u949) dtb_u_u953) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u965))))) dtb_u_u957) dtb_u_u962) in (let dtb_u_u972 = Obj.obj ((let dtb_u_u975 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length dtb_u_u954)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u966)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u966) - (v_countIfaceHits dtb_u_u966)))])) else 0) in (Obj.repr ((fun (dtb_u_u976 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u975))))) in (let dtb_u_u977 = (dtb_u_u972 dtb_u_u962) in (let dtb_u_u979 = ((v_collectPlanned dtb_u_u954) dtb_u_u966) in dtb_u_u979))))))))
  | _ -> failwith "DT: impossible branch"
))

# 947 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceListPartialEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) mods) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u955) -> ((Obj.magic ((((v_readIfaceListPartialSeq nFs) nEnv) ctx) mods)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u956) -> (let dtb_u_u957 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u956) in (let dtb_u_u966 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u965 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface nFs) nEnv) ctx) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u965))))) dtb_u_u957) _u_ueffTok) in (let dtb_u_u972 = Obj.obj ((let dtb_u_u975 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length mods)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u966)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u966) - (v_countIfaceHits dtb_u_u966)))])) else 0) in (Obj.repr ((fun (dtb_u_u976 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u975))))) in (let dtb_u_u977 = (dtb_u_u972 _u_ueffTok) in (let dtb_u_u979 = ((v_collectPlanned mods) dtb_u_u966) in dtb_u_u979)))))
  | _ -> failwith "DT: impossible branch"
))

# 1003 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_readIfaceListInEff = (fun (dtb_u_u981 : string) (dtb_u_u982 : string) (dtb_u_u986 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u987 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u987 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u988, dtb_u_u989) -> (Obj.repr ((fun (dtb_u_u994 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u997 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u981) dtb_u_u982) dtb_u_u986) dtb_u_u988) dtb_u_u994) in (match dtb_u_u997 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u998 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-miss "; (dtb_u_u988).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u988).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u988).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u988).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u999 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u988).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u988).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u1007 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u994) in (let dtb_u_u1009 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1009))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1011) -> (let dtb_u_u1019 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u994) in (let dtb_u_u1027 = (((((v_readIfaceListInEff_u_udirect dtb_u_u981) dtb_u_u982) dtb_u_u986) dtb_u_u989) dtb_u_u994) in (let dtb_u_u1029 = (match dtb_u_u1027 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1031) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u1011, dtb_u_u1031))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1029)))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1033 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1034 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1033))))
  | _ -> failwith "DT: impossible branch"
))
# 1003 "Vuna/Compiler/Driver/Compile.vuna"
and v_readIfaceListInEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u988, dtb_u_u989) -> (let dtb_u_u997 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u988) _u_ueffTok) in (match dtb_u_u997 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u998 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-miss "; (dtb_u_u988).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u988).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u988).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u988).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u999 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u988).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u988).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u1007 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u1009 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1009))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1011) -> (let dtb_u_u1019 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u1027 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) mc0) dtb_u_u989) _u_ueffTok) in (let dtb_u_u1029 = (match dtb_u_u1027 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1031) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u1011, dtb_u_u1031))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1029)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1033 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in dtb_u_u1033)
  | _ -> failwith "DT: impossible branch"
))

# 1027 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 1030 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 1060 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 1063 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosure.t_ClosureMod) (b : Loader_dClosure.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 1070 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) (b : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> ((v_closureOrderLess (B_dData_dPair.v_firstOf a)) (B_dData_dPair.v_firstOf b)))

# 1073 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 1076 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = p))

# 1079 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (if ((B_dData_dList.v_memName (dtb__189).Loader_dClosure.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__190) mc1) else ((v_distinctPkgs dtb__190) (B_dData_dList.C_List__x58__x58_ ((dtb__189).Loader_dClosure.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1085 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u1053 : string) (dtb_u_u1054 : string) (dtb_u_u1058 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1059 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u1059 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1060, dtb_u_u1061) -> (Obj.repr ((fun (dtb_u_u1066 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1069 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u1053) dtb_u_u1054) dtb_u_u1058) dtb_u_u1060) dtb_u_u1066) in (let dtb_u_u1077 = (((((v_probePairs_u_udirect dtb_u_u1053) dtb_u_u1054) dtb_u_u1058) dtb_u_u1061) dtb_u_u1066) in (match dtb_u_u1069 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1085 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u1066) in (let dtb_u_u1087 = dtb_u_u1077 in dtb_u_u1087))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1089) -> (let dtb_u_u1097 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u1066) in (let dtb_u_u1099 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u1060; B_dData_dPair.f_Pair_second = dtb_u_u1089 }, dtb_u_u1077)) in dtb_u_u1099))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1102 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1103 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1102))))
  | _ -> failwith "DT: impossible branch"
))
# 1085 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1060, dtb_u_u1061) -> (let dtb_u_u1069 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u1060) _u_ueffTok) in (let dtb_u_u1077 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u1061) _u_ueffTok) in (match dtb_u_u1069 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1085 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u1087 = dtb_u_u1077 in dtb_u_u1087))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1089) -> (let dtb_u_u1097 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u1099 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u1060; B_dData_dPair.f_Pair_second = dtb_u_u1089 }, dtb_u_u1077)) in dtb_u_u1099))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1102 = B_dData_dList.C_List_Nil in dtb_u_u1102)
  | _ -> failwith "DT: impossible branch"
))

# 1102 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__202, dtb__203) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__202) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__202)) else ((v_findDepPackage mc0) dtb__203))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1168 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__204, dtb__205) -> (if ((B_dData_dList.v_memName dtb__204) dtb__205) then true else (v_duplicateNamesOf dtb__205))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1165 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic pair))))) pairs)))

# 1182 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__206, dtb__207) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__206) = mc0) then (dtb__206).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__207))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1198 "Vuna/Compiler/Driver/Compile.vuna"
let v_importNameStr = (fun (mc0 : Frontend_dAst.t_Import) -> (match mc0 with
  | { Frontend_dAst.f_Import_importName = dtb__208; Frontend_dAst.f_Import_importIsQualified = dtb__209; Frontend_dAst.f_Import_importAlias = dtb__210; Frontend_dAst.f_Import_importRef = dtb__211 } -> dtb__208
  | _ -> failwith "DT: impossible branch"
))

# 1216 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf = (fun (dtb_u_u1122 : string) (dtb_u_u1125 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1126 : string) (dtb_u_u1127 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1132 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1135 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect dtb_u_u1122) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1125)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1125)) dtb_u_u1126) dtb_u_u1127) dtb_u_u1132) in (let dtb_u_u1137 = (match dtb_u_u1135 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1139) -> ((B_dData_dList.v_map v_importNameStr) dtb_u_u1127)
  | Base_dDiag.C_Check_OkC (dtb_u_u1140) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append dtb_u_u1127) dtb_u_u1140))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1137))))))

# 1216 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (current : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1135 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) current) imports) _u_ueffTok) in (let dtb_u_u1137 = (match dtb_u_u1135 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1139) -> ((B_dData_dList.v_map v_importNameStr) imports)
  | Base_dDiag.C_Check_OkC (dtb_u_u1140) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append imports) dtb_u_u1140))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1137)))

# 1201 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource = (fun (dtb_u_u1141 : string) (dtb_u_u1142 : string) (dtb_u_u1143 : string) (dtb_u_u1148 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1149 : string) (dtb_u_u1150 : string) -> (Obj.repr ((fun (dtb_u_u1155 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1158 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect dtb_u_u1141) dtb_u_u1149) dtb_u_u1150) dtb_u_u1155) in (match dtb_u_u1158 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1159) -> (let dtb_u_u1161 = B_dData_dList.C_List_Nil in dtb_u_u1161)
  | Base_dDiag.C_Check_OkC (dtb_u_u1163) -> (let dtb_u_u1164 = (B_dData_dPair.v_firstOf dtb_u_u1163) in (let dtb_u_u1165 = (dtb_u_u1164).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1166 = (dtb_u_u1164).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1167 = dtb_u_u1165 in (match dtb_u_u1167 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u1141) dtb_u_u1148) "") dtb_u_u1166)) dtb_u_u1155)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1168) -> (match dtb_u_u1168 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1169; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1170; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1171; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1172; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1173; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1174; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1175 } -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u1141) dtb_u_u1148) dtb_u_u1169) dtb_u_u1166)) dtb_u_u1155)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1201 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1158 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect nFs) label) source) _u_ueffTok) in (match dtb_u_u1158 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1159) -> (let dtb_u_u1161 = B_dData_dList.C_List_Nil in dtb_u_u1161)
  | Base_dDiag.C_Check_OkC (dtb_u_u1163) -> (let dtb_u_u1164 = (B_dData_dPair.v_firstOf dtb_u_u1163) in (let dtb_u_u1165 = (dtb_u_u1164).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1166 = (dtb_u_u1164).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1167 = dtb_u_u1165 in (match dtb_u_u1167 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) "") dtb_u_u1166)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1168) -> (match dtb_u_u1168 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1169; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1170; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1171; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1172; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1173; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1174; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1175 } -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) dtb_u_u1169) dtb_u_u1166)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1231 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled = (fun (dtb_u_u1176 : string) -> (Obj.repr ((fun (dtb_u_u1183 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1186 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1176) "VUNA_IFACE_TOOL") dtb_u_u1183) in (let dtb_u_u1188 = (dtb_u_u1186 <> "0") in dtb_u_u1188))))))

# 1231 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1186 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_TOOL") _u_ueffTok) in (let dtb_u_u1188 = (dtb_u_u1186 <> "0") in dtb_u_u1188)))

# 1242 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 1245 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModImports = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 1239 "Vuna/Compiler/Driver/Compile.vuna"
let v_importClosureOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((Loader_dClosure.v_reachableFrom v_closureModName) v_closureModImports) starts) mods))

# 1248 "Vuna/Compiler/Driver/Compile.vuna"
let v_isNeededMod = (fun (needed : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed))

# 1252 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (needed : string B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isNeededMod needed)) ((v_depModsOf ctx) mods)))

# 1317 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolTextHash = Driver_dIface.v_payloadDigest

# 1320 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath = (fun (dtb_u_u1199 : string) (dtb_u_u1202 : string) -> (Obj.repr ((fun (dtb_u_u1207 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1210 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1199) dtb_u_u1202) dtb_u_u1207) in (let dtb_u_u1216 = Obj.obj ((((fun dtb_u_u1220 dtb_u_u1221 -> (Obj.repr ((fun (dtb_u_u1222 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1223 = Obj.obj (dtb_u_u1221) in (dtb_u_u1220 (dtb_u_u1223 dtb_u_u1222))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1199) dtb_u_u1202))) in (let dtb_u_u1224 = (dtb_u_u1216 dtb_u_u1207) in (let dtb_u_u1230 = Obj.obj ((((fun dtb_u_u1234 dtb_u_u1235 -> (Obj.repr ((fun (dtb_u_u1236 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1237 = Obj.obj (dtb_u_u1235) in (dtb_u_u1234 (dtb_u_u1237 dtb_u_u1236))))))) (fun (dtb_u_u1238 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1238))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1199) dtb_u_u1202))) in (let dtb_u_u1239 = (dtb_u_u1230 dtb_u_u1207) in (let dtb_u_u1241 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1202; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u1210); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1224; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1239 } in dtb_u_u1241))))))))))

# 1320 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u1210 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1216 = Obj.obj ((((fun dtb_u_u1220 dtb_u_u1221 -> (Obj.repr ((fun (dtb_u_u1222 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1223 = Obj.obj (dtb_u_u1221) in (dtb_u_u1220 (dtb_u_u1223 dtb_u_u1222))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) path))) in (let dtb_u_u1224 = (dtb_u_u1216 _u_ueffTok) in (let dtb_u_u1230 = Obj.obj ((((fun dtb_u_u1234 dtb_u_u1235 -> (Obj.repr ((fun (dtb_u_u1236 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1237 = Obj.obj (dtb_u_u1235) in (dtb_u_u1234 (dtb_u_u1237 dtb_u_u1236))))))) (fun (dtb_u_u1238 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1238))) ((B_dEffect_dFs.v_fsFileSize nFs) path))) in (let dtb_u_u1239 = (dtb_u_u1230 _u_ueffTok) in (let dtb_u_u1241 = { Driver_dIface.f_SourceInfo_siPath = path; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u1210); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1224; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1239 } in dtb_u_u1241)))))))

# 1328 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec = (fun (dtb_u_u1243 : string) -> (Obj.repr ((fun (dtb_u_u1250 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1253 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1243) dtb_u_u1250) in (let dtb_u_u1255 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u1253 / 1000000) in dtb_u_u1255))))))

# 1328 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec_u_udirect = (fun (nClock : string) _u_ueffTok -> (let dtb_u_u1253 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1255 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u1253 / 1000000) in dtb_u_u1255)))

# 1336 "Vuna/Compiler/Driver/Compile.vuna"
let v_mtimeSafetyWindowSec = 5

# 1341 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh = (fun (dtb_u_u1257 : string) (dtb_u_u1260 : int) (dtb_u_u1261 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u1262 = (Driver_dIface.v_siPathOf dtb_u_u1261) in (Obj.repr ((fun (dtb_u_u1267 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1270 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1257) dtb_u_u1262) dtb_u_u1267) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u1270) false) then (let dtb_u_u1272 = false in dtb_u_u1272) else (let dtb_u_u1279 = Obj.obj ((((fun dtb_u_u1283 dtb_u_u1284 -> (Obj.repr ((fun (dtb_u_u1285 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1286 = Obj.obj (dtb_u_u1284) in (dtb_u_u1283 (dtb_u_u1286 dtb_u_u1285))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1257) dtb_u_u1262))) in (let dtb_u_u1287 = (dtb_u_u1279 dtb_u_u1267) in (let dtb_u_u1293 = Obj.obj ((((fun dtb_u_u1297 dtb_u_u1298 -> (Obj.repr ((fun (dtb_u_u1299 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1300 = Obj.obj (dtb_u_u1298) in (dtb_u_u1297 (dtb_u_u1300 dtb_u_u1299))))))) (fun (dtb_u_u1301 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1301))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1257) dtb_u_u1262))) in (let dtb_u_u1302 = (dtb_u_u1293 dtb_u_u1267) in (if (if (if (dtb_u_u1287 = (Driver_dIface.v_siMtimeOf dtb_u_u1261)) then (dtb_u_u1302 = (Driver_dIface.v_siSizeOf dtb_u_u1261)) else false) then (((Driver_dIface.v_siMtimeOf dtb_u_u1261) + v_mtimeSafetyWindowSec) <= dtb_u_u1260) else false) then (let dtb_u_u1304 = true in dtb_u_u1304) else (let dtb_u_u1313 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1257) dtb_u_u1262) dtb_u_u1267) in (let dtb_u_u1315 = ((Driver_dIface.v_payloadDigest dtb_u_u1313) = (Driver_dIface.v_siHashOf dtb_u_u1261)) in dtb_u_u1315))))))))))))))

# 1341 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh_u_udirect = (fun (nFs : string) (builtSec : int) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1262 = (Driver_dIface.v_siPathOf si) in (let dtb_u_u1270 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1262) _u_ueffTok) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u1270) false) then (let dtb_u_u1272 = false in dtb_u_u1272) else (let dtb_u_u1279 = Obj.obj ((((fun dtb_u_u1283 dtb_u_u1284 -> (Obj.repr ((fun (dtb_u_u1285 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1286 = Obj.obj (dtb_u_u1284) in (dtb_u_u1283 (dtb_u_u1286 dtb_u_u1285))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u1262))) in (let dtb_u_u1287 = (dtb_u_u1279 _u_ueffTok) in (let dtb_u_u1293 = Obj.obj ((((fun dtb_u_u1297 dtb_u_u1298 -> (Obj.repr ((fun (dtb_u_u1299 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1300 = Obj.obj (dtb_u_u1298) in (dtb_u_u1297 (dtb_u_u1300 dtb_u_u1299))))))) (fun (dtb_u_u1301 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1301))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u1262))) in (let dtb_u_u1302 = (dtb_u_u1293 _u_ueffTok) in (if (if (if (dtb_u_u1287 = (Driver_dIface.v_siMtimeOf si)) then (dtb_u_u1302 = (Driver_dIface.v_siSizeOf si)) else false) then (((Driver_dIface.v_siMtimeOf si) + v_mtimeSafetyWindowSec) <= builtSec) else false) then (let dtb_u_u1304 = true in dtb_u_u1304) else (let dtb_u_u1313 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u1262) _u_ueffTok) in (let dtb_u_u1315 = ((Driver_dIface.v_payloadDigest dtb_u_u1313) = (Driver_dIface.v_siHashOf si)) in dtb_u_u1315)))))))))))

# 1361 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_toolSessionFresh = (fun (dtb_u_u1317 : string) (dtb_u_u1320 : int) (dtb_u_u1321 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) -> (match dtb_u_u1321 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1322, dtb_u_u1323) -> (Obj.repr ((fun (dtb_u_u1328 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1331 = ((((v_sourceFresh_u_udirect dtb_u_u1317) dtb_u_u1320) dtb_u_u1322) dtb_u_u1328) in (if dtb_u_u1331 then ((Obj.magic (((v_toolSessionFresh dtb_u_u1317) dtb_u_u1320) dtb_u_u1323)) dtb_u_u1328) else (let dtb_u_u1333 = false in dtb_u_u1333))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1336 = true in (Obj.repr ((fun (dtb_u_u1337 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1336))))
  | _ -> failwith "DT: impossible branch"
))
# 1361 "Vuna/Compiler/Driver/Compile.vuna"
and v_toolSessionFresh_u_udirect = (fun (nFs : string) (mc0 : int) (mc1 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1322, dtb_u_u1323) -> (let dtb_u_u1331 = ((((v_sourceFresh_u_udirect nFs) mc0) dtb_u_u1322) _u_ueffTok) in (if dtb_u_u1331 then ((Obj.magic (((v_toolSessionFresh nFs) mc0) dtb_u_u1323)) _u_ueffTok) else (let dtb_u_u1333 = false in dtb_u_u1333)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1336 = true in dtb_u_u1336)
  | _ -> failwith "DT: impossible branch"
))

# 1410 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod = (fun (dtb_u_u1338 : string) (dtb_u_u1341 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1346 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1347 = Obj.obj ((((fun dtb_u_u1351 dtb_u_u1352 -> (Obj.repr ((fun (dtb_u_u1353 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1354 = Obj.obj (dtb_u_u1352) in (dtb_u_u1351 (dtb_u_u1354 dtb_u_u1353))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1338) (dtb_u_u1341).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1355 = (dtb_u_u1347 dtb_u_u1346) in (let dtb_u_u1361 = Obj.obj ((((fun dtb_u_u1365 dtb_u_u1366 -> (Obj.repr ((fun (dtb_u_u1367 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1368 = Obj.obj (dtb_u_u1366) in (dtb_u_u1365 (dtb_u_u1368 dtb_u_u1367))))))) (fun (dtb_u_u1369 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1369))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1338) (dtb_u_u1341).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1370 = (dtb_u_u1361 dtb_u_u1346) in (let dtb_u_u1372 = { Driver_dIface.f_SourceInfo_siPath = (dtb_u_u1341).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u1341).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1355; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1370 } in dtb_u_u1372)))))))))

# 1410 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod_u_udirect = (fun (nFs : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1347 = Obj.obj ((((fun dtb_u_u1351 dtb_u_u1352 -> (Obj.repr ((fun (dtb_u_u1353 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1354 = Obj.obj (dtb_u_u1352) in (dtb_u_u1351 (dtb_u_u1354 dtb_u_u1353))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1355 = (dtb_u_u1347 _u_ueffTok) in (let dtb_u_u1361 = Obj.obj ((((fun dtb_u_u1365 dtb_u_u1366 -> (Obj.repr ((fun (dtb_u_u1367 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1368 = Obj.obj (dtb_u_u1366) in (dtb_u_u1365 (dtb_u_u1368 dtb_u_u1367))))))) (fun (dtb_u_u1369 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1369))) ((B_dEffect_dFs.v_fsFileSize nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1370 = (dtb_u_u1361 _u_ueffTok) in (let dtb_u_u1372 = { Driver_dIface.f_SourceInfo_siPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1355; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1370 } in dtb_u_u1372))))))

# 1435 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanWanted = (fun (needed : string B_dData_dList.t_List) (exclude : string B_dData_dMaybe.t_Maybe) (m : Loader_dClosure.t_ClosureMod) -> (if ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed) then (match exclude with
  | B_dData_dMaybe.C_Maybe_Just (dtb__260) -> ((m).Loader_dClosure.f_ClosureMod_cmName <> dtb__260)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) else false))

# 1504 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dSource.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 1557 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCompilerFingerprint = (fun (nFs : string) (nEnv : string) -> ((v_compilerFingerprint nFs) nEnv))

# 1557 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCompilerFingerprint_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> ((Obj.magic ((v_compilerFingerprint nFs) nEnv)) _u_ueffTok))

# 1637 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u1384 : string) -> (Obj.repr ((fun (dtb_u_u1391 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1394 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1384) "VUNA_ELAB_FULL") dtb_u_u1391) in (let dtb_u_u1396 = (dtb_u_u1394 = "1") in dtb_u_u1396))))))

# 1637 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1394 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u1396 = (dtb_u_u1394 = "1") in dtb_u_u1396)))

# 1645 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u1398 : string) -> (Obj.repr ((fun (dtb_u_u1405 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1408 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1398) "VUNA_IFACE_AUDIT") dtb_u_u1405) in (let dtb_u_u1410 = (dtb_u_u1408 = "1") in dtb_u_u1410))))))

# 1645 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1408 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u1410 = (dtb_u_u1408 = "1") in dtb_u_u1410)))

# 1655 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__265) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__265))
  | Base_dDiag.C_Check_OkC (dtb__266) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 1661 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__267) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__267))
  | Base_dDiag.C_Check_OkC (dtb__268) -> ("ok\n" ^ ((Base_dBytes.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dPair.v_firstOf dtb__268)))
  | _ -> failwith "DT: impossible branch"
))

# 1665 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__269, dtb__270) -> (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) dtb__270) B_dData_dList.C_List_Nil) then dtb__269 else (String.concat "" [dtb__269; "\n"; (v_joinLines dtb__270)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1671 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 1718 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface = (fun (dtb_u_u1425 : string) (dtb_u_u1426 : string) (dtb_u_u1427 : string) (dtb_u_u1432 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1433 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1438 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1441 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u1425) dtb_u_u1426) dtb_u_u1432) dtb_u_u1433) dtb_u_u1438) in (let dtb_u_u1443 = { B_dData_dPair.f_Pair_first = dtb_u_u1433; B_dData_dPair.f_Pair_second = dtb_u_u1441 } in dtb_u_u1443))))))

# 1718 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1441 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u1443 = { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = dtb_u_u1441 } in dtb_u_u1443)))

# 1744 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readIfaces = (fun (mc0 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__273, dtb__274) -> (match (B_dData_dPair.v_secondOf dtb__273) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readIfaces dtb__274)
  | B_dData_dMaybe.C_Maybe_Just (dtb__275) -> (B_dData_dList.C_List__x58__x58_ (dtb__275, (v_readIfaces dtb__274)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1762 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__276, dtb__277) -> (if ((B_dData_dString.v_startsWith (dtb__276 ^ ".")) mc1) then true else ((v_fromDirty dtb__277) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1757 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (if ((v_fromDirty mc0) (dtb__278).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__279))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1754 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleIface) -> ((v_anyExportFrom dirty) (Driver_dIface.v_miExportsOf mi)))

# 1769 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1778 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)))) cands)))

# 1731 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u1468 : string) (dtb_u_u1469 : string) (dtb_u_u1470 : string) (dtb_u_u1475 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1476 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1481 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1484 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u1468) dtb_u_u1469) dtb_u_u1470) dtb_u_u1475)) ((v_selfModsOf dtb_u_u1475) dtb_u_u1476)) dtb_u_u1481) in (let dtb_u_u1485 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf dtb_u_u1475) dtb_u_u1476)) in (let dtb_u_u1486 = (v_readIfaces dtb_u_u1484) in (let dtb_u_u1487 = ((B_dData_dList.v_filter (fun (dtb_u_u1492 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1492) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1486))))) dtb_u_u1485) in (let dtb_u_u1488 = ((v_collectClean dtb_u_u1487) dtb_u_u1486) in (let dtb_u_u1490 = (if ((B_dData_dList.v_length dtb_u_u1488) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1488))) in dtb_u_u1490))))))))))

# 1731 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1484 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u1485 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u1486 = (v_readIfaces dtb_u_u1484) in (let dtb_u_u1487 = ((B_dData_dList.v_filter (fun (dtb_u_u1492 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1492) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1486))))) dtb_u_u1485) in (let dtb_u_u1488 = ((v_collectClean dtb_u_u1487) dtb_u_u1486) in (let dtb_u_u1490 = (if ((B_dData_dList.v_length dtb_u_u1488) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1488))) in dtb_u_u1490)))))))

# 220 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u1493 : string) (dtb_u_u1494 : string) (dtb_u_u1495 : string) (dtb_u_u1496 : string) (dtb_u_u1502 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1503 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u1508 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1511 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u1493) dtb_u_u1495) dtb_u_u1496) dtb_u_u1502) (dtb_u_u1503).f_SplitInputs_siClosure) dtb_u_u1508) in (let dtb_u_u1513 = (match dtb_u_u1511 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1515) -> dtb_u_u1515
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1513))))))

# 220 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u1511 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u1513 = (match dtb_u_u1511 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1515) -> dtb_u_u1515
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1513)))

# 1818 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1818 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 1856 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanHashOf = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__285, dtb__286) -> (if ((Driver_dIface.v_miNameOf dtb__285) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Driver_dIface.v_miIfaceHashOf dtb__285))) else ((v_cleanHashOf dtb__286) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1843 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_moduleDepsOk = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__287, dtb__288) -> (match dtb__287 with
  | { B_dData_dPair.f_Pair_first = dtb__289; B_dData_dPair.f_Pair_second = dtb__290 } -> (if (dtb__290 = Driver_dIface.v_depMissingHash) then (((v_moduleDepsOk mc0) mc1) dtb__288) else (match ((B_dData_dList.v_lookupPair dtb__289) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__291) -> (if (dtb__291 = dtb__290) then (((v_moduleDepsOk mc0) mc1) dtb__288) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_cleanHashOf mc1) dtb__289) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__292) -> (if (dtb__292 = dtb__290) then (((v_moduleDepsOk mc0) mc1) dtb__288) else false)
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

# 1491 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanPass = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__293, dtb__294) -> (if (((v_moduleDepsOk mc0) mc2) (Driver_dIface.v_miDepHashesOf dtb__293)) then ((((v_cleanPass mc0) dtb__294) (B_dData_dList.C_List__x58__x58_ (dtb__293, mc2))) (B_dData_dList.C_List__x58__x58_ (dtb__293, mc3))) else (let p = ((((v_cleanPass mc0) dtb__294) mc2) mc3) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__293, (B_dData_dPair.v_firstOf p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse mc3) }
  | _ -> failwith "DT: impossible branch"
))

# 1476 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanFixpoint = (fun (fuel : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (pending : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then ((B_dData_dList.v_append (B_dData_dList.v_reverse pending)) cleanRev) else (let nd_uscrut4 = ((((v_cleanPass depTbl) pending) cleanRev) B_dData_dList.C_List_Nil) in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__295; B_dData_dPair.f_Pair_second = dtb__296 } -> (match dtb__295 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__296)) cleanRev)
  | _ -> (if ((B_dData_dList.v_length dtb__296) = 0) then cleanRev else (let _u = ((Base_dObs.v_obsCounter "vuna.tool.clean.kept") (B_dData_dList.v_length dtb__296)) in ((((v_cleanFixpoint (fuel - 1)) depTbl) dtb__295) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__296)) cleanRev))))
)
  | _ -> failwith "DT: impossible branch"
))))

# 1868 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceCompilerTag = (fun (nFs : string) (nEnv : string) -> ((Loader_dFingerprint.v_compilerTagEff nFs) nEnv))

# 1868 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceCompilerTag_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> ((Obj.magic ((Loader_dFingerprint.v_compilerTagEff nFs) nEnv)) _u_ueffTok))

# 859 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootEnvHashOf = (fun (dtb_u_u1558 : string) (dtb_u_u1559 : string) (dtb_u_u1563 : string) -> (Obj.repr ((fun (dtb_u_u1568 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1569 = Obj.obj ((let dtb_u_u1572 = (dtb_u_u1563 ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u1573 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1572))))) in (let dtb_u_u1574 = (dtb_u_u1569 dtb_u_u1568) in (let dtb_u_u1582 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1558) dtb_u_u1574) dtb_u_u1568) in (let dtb_u_u1588 = Obj.obj ((if dtb_u_u1582 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u1558) dtb_u_u1574) else (let dtb_u_u1591 = "" in (Obj.repr ((fun (dtb_u_u1592 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1591)))))) in (let dtb_u_u1593 = (dtb_u_u1588 dtb_u_u1568) in (let dtb_u_u1601 = (((v_ifaceCompilerTag_u_udirect dtb_u_u1558) dtb_u_u1559) dtb_u_u1568) in (let dtb_u_u1603 = (v_textHash (String.concat "" [(string_of_int (v_textHash dtb_u_u1593)); "|"; dtb_u_u1601; "|"])) in dtb_u_u1603)))))))))))

# 859 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootEnvHashOf_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (let dtb_u_u1569 = Obj.obj ((let dtb_u_u1572 = (dir ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u1573 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1572))))) in (let dtb_u_u1574 = (dtb_u_u1569 _u_ueffTok) in (let dtb_u_u1582 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1574) _u_ueffTok) in (let dtb_u_u1588 = Obj.obj ((if dtb_u_u1582 then ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u1574) else (let dtb_u_u1591 = "" in (Obj.repr ((fun (dtb_u_u1592 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1591)))))) in (let dtb_u_u1593 = (dtb_u_u1588 _u_ueffTok) in (let dtb_u_u1601 = (((v_ifaceCompilerTag_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u1603 = (v_textHash (String.concat "" [(string_of_int (v_textHash dtb_u_u1593)); "|"; dtb_u_u1601; "|"])) in dtb_u_u1603))))))))

# 868 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootPkgTableEff = (fun (dtb_u_u1605 : string) (dtb_u_u1606 : string) (dtb_u_u1610 : Frontend_dPackages_dPkg.t_PackageContext) -> ((Base_dWalk.v_mapEff (fun (dtb_u_u1611 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u1616 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1619 = ((((v_rootEnvHashOf_u_udirect dtb_u_u1605) dtb_u_u1606) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u1611)) dtb_u_u1616) in (let dtb_u_u1621 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1611); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir dtb_u_u1611); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_rootName dtb_u_u1611)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1619); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_rootImplicitPrelude dtb_u_u1611) } in dtb_u_u1621))))))) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1610)))

# 868 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootPkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff (fun (dtb_u_u1611 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u1616 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1619 = ((((v_rootEnvHashOf_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u1611)) dtb_u_u1616) in (let dtb_u_u1621 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1611); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir dtb_u_u1611); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_rootName dtb_u_u1611)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1619); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_rootImplicitPrelude dtb_u_u1611) } in dtb_u_u1621))))))) (Frontend_dPackages_dPkg.v_contextRoots ctx))) _u_ueffTok))

# 885 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff = (fun (dtb_u_u1623 : string) (dtb_u_u1624 : string) (dtb_u_u1625 : string) (dtb_u_u1626 : string) (dtb_u_u1632 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1637 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1640 = ((((v_rootPkgTableEff_u_udirect dtb_u_u1623) dtb_u_u1625) dtb_u_u1632) dtb_u_u1637) in (let dtb_u_u1648 = (((((((v_ifaceModsWithEff_u_udirect dtb_u_u1623) dtb_u_u1624) dtb_u_u1625) dtb_u_u1626) dtb_u_u1632) dtb_u_u1640) dtb_u_u1637) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1623) dtb_u_u1625) dtb_u_u1632) dtb_u_u1648)) dtb_u_u1637)))))))

# 885 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1640 = ((((v_rootPkgTableEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u1648 = (((((((v_ifaceModsWithEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1640) _u_ueffTok) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1648)) _u_ueffTok))))

# 1286 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf = (fun (dtb_u_u1649 : string) (dtb_u_u1650 : string) (dtb_u_u1651 : string) (dtb_u_u1652 : string) (dtb_u_u1658 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u1658).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1659) -> (let dtb_u_u1661 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1662 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1661))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifacesForRootsEff dtb_u_u1649) dtb_u_u1650) dtb_u_u1651) dtb_u_u1652) dtb_u_u1658)
  | _ -> failwith "DT: impossible branch"
))

# 1286 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1659) -> (let dtb_u_u1661 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1661)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_ifacesForRootsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1692 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u1663 : string) (dtb_u_u1664 : string) (dtb_u_u1665 : string) (dtb_u_u1670 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u1671 = (v_textHash (v_manifestSemanticText (dtb_u_u1670).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u1676 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1679 = (((((v_depIdentitiesEff_u_udirect dtb_u_u1663) dtb_u_u1664) dtb_u_u1665) dtb_u_u1670) dtb_u_u1676) in (let dtb_u_u1687 = (((v_ifaceCompilerTag_u_udirect dtb_u_u1663) dtb_u_u1664) dtb_u_u1676) in (let dtb_u_u1689 = (v_textHash (String.concat "" [(string_of_int dtb_u_u1671); "|"; dtb_u_u1687; "|"; (v_joinLines ((B_dData_dList.v_map v_pairText) dtb_u_u1679))])) in dtb_u_u1689))))))))

# 1692 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1671 = (v_textHash (v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u1679 = (((((v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1687 = (((v_ifaceCompilerTag_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u1689 = (v_textHash (String.concat "" [(string_of_int dtb_u_u1671); "|"; dtb_u_u1687; "|"; (v_joinLines ((B_dData_dList.v_map v_pairText) dtb_u_u1679))])) in dtb_u_u1689)))))

# 632 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u1691 : string) (dtb_u_u1692 : string) (dtb_u_u1693 : string) (dtb_u_u1698 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1703 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1706 = (((((v_packageEnvHash_u_udirect dtb_u_u1691) dtb_u_u1692) dtb_u_u1693) dtb_u_u1698) dtb_u_u1703) in (let dtb_u_u1707 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1698); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1698); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1698)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1706); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u1698) } in (let dtb_u_u1727 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1715 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1720 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1723 = (((((v_packageEnvHash_u_udirect dtb_u_u1691) dtb_u_u1692) dtb_u_u1693) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1715)) dtb_u_u1720) in (let dtb_u_u1725 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1715); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1715); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u1715)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1723); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u1715) } in dtb_u_u1725))))))) (v_depPackageList dtb_u_u1698)) dtb_u_u1703) in (let dtb_u_u1729 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u1707, dtb_u_u1727)) in dtb_u_u1729))))))))

# 632 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1706 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1707 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1706); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u1727 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1715 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1720 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1723 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1715)) dtb_u_u1720) in (let dtb_u_u1725 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1715); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1715); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u1715)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1723); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u1715) } in dtb_u_u1725))))))) (v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u1729 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u1707, dtb_u_u1727)) in dtb_u_u1729)))))

# 803 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u1731 : string) (dtb_u_u1732 : string) (dtb_u_u1733 : string) (dtb_u_u1734 : string) (dtb_u_u1740 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1745 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1748 = (((((v_pkgTableEff_u_udirect dtb_u_u1731) dtb_u_u1733) dtb_u_u1734) dtb_u_u1740) dtb_u_u1745) in ((Obj.magic ((((((v_ifaceModsWithEff dtb_u_u1731) dtb_u_u1732) dtb_u_u1733) dtb_u_u1734) dtb_u_u1740) dtb_u_u1748)) dtb_u_u1745))))))

# 803 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1748 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_ifaceModsWithEff nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1748)) _u_ueffTok)))

# 839 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u1749 : string) (dtb_u_u1750 : string) (dtb_u_u1751 : string) (dtb_u_u1752 : string) (dtb_u_u1758 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u1758).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1760 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1761 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1760))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1762) -> (((((v_ifaceModsEff dtb_u_u1749) dtb_u_u1750) dtb_u_u1751) dtb_u_u1752) dtb_u_u1758)
  | _ -> failwith "DT: impossible branch"
))

# 839 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1760 = B_dData_dList.C_List_Nil in dtb_u_u1760)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1762) -> ((Obj.magic (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 878 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u1763 : string) (dtb_u_u1764 : string) (dtb_u_u1765 : string) (dtb_u_u1766 : string) (dtb_u_u1772 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1777 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1780 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1763) dtb_u_u1764) dtb_u_u1765) dtb_u_u1766) dtb_u_u1772) dtb_u_u1777) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1763) dtb_u_u1765) dtb_u_u1772) dtb_u_u1780)) dtb_u_u1777))))))

# 878 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1780 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1780)) _u_ueffTok)))

# 1255 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource = (fun (dtb_u_u1781 : string) (dtb_u_u1782 : string) (dtb_u_u1783 : string) (dtb_u_u1784 : string) (dtb_u_u1790 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1791 : string) (dtb_u_u1792 : string) -> (Obj.repr ((fun (dtb_u_u1797 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1800 = ((v_toolEnabled_u_udirect dtb_u_u1783) dtb_u_u1797) in (if dtb_u_u1800 then (let dtb_u_u1808 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1781) dtb_u_u1782) dtb_u_u1783) dtb_u_u1784) dtb_u_u1790) dtb_u_u1797) in (let dtb_u_u1816 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1781) dtb_u_u1783) dtb_u_u1784) dtb_u_u1790) dtb_u_u1791) dtb_u_u1792) dtb_u_u1797) in (let dtb_u_u1817 = ((v_importClosureOf dtb_u_u1808) dtb_u_u1816) in (let dtb_u_u1818 = (((v_toolDepModsOf dtb_u_u1790) dtb_u_u1808) dtb_u_u1817) in (let dtb_u_u1819 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1818)))) else 0) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1781) dtb_u_u1783) dtb_u_u1790) dtb_u_u1818)) dtb_u_u1797)))))) else (let dtb_u_u1821 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1821)))))))

# 1255 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1800 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1800 then (let dtb_u_u1808 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1816 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u1817 = ((v_importClosureOf dtb_u_u1808) dtb_u_u1816) in (let dtb_u_u1818 = (((v_toolDepModsOf ctx) dtb_u_u1808) dtb_u_u1817) in (let dtb_u_u1819 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1818)))) else 0) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1818)) _u_ueffTok)))))) else (let dtb_u_u1821 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1821))))

# 1273 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) -> (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program))

# 1273 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> ((Obj.magic (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program)) _u_ueffTok))

# 1369 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports = (fun (dtb_u_u1834 : string) (dtb_u_u1835 : string) (dtb_u_u1836 : string) (dtb_u_u1837 : string) (dtb_u_u1843 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1844 : t_ToolContext) (dtb_u_u1845 : string) (dtb_u_u1846 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1851 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1854 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1834) dtb_u_u1835) dtb_u_u1836) dtb_u_u1837) dtb_u_u1843) dtb_u_u1851) in (let dtb_u_u1862 = (((((v_toolImportNamesOf_u_udirect dtb_u_u1834) dtb_u_u1843) dtb_u_u1845) dtb_u_u1846) dtb_u_u1851) in (let dtb_u_u1864 = ((v_importClosureOf dtb_u_u1854) dtb_u_u1862) in dtb_u_u1864)))))))

# 1369 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1854 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1862 = (((((v_toolImportNamesOf_u_udirect nFs) ctx) currentName) imports) _u_ueffTok) in (let dtb_u_u1864 = ((v_importClosureOf dtb_u_u1854) dtb_u_u1862) in dtb_u_u1864))))

# 1378 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed = (fun (dtb_u_u1866 : string) (dtb_u_u1867 : string) (dtb_u_u1868 : string) (dtb_u_u1869 : string) (dtb_u_u1875 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1876 : string) (dtb_u_u1877 : string) -> (Obj.repr ((fun (dtb_u_u1882 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1885 = ((v_toolEnabled_u_udirect dtb_u_u1868) dtb_u_u1882) in (if dtb_u_u1885 then (let dtb_u_u1893 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") dtb_u_u1882) in (let dtb_u_u1901 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1866) dtb_u_u1867) dtb_u_u1868) dtb_u_u1869) dtb_u_u1875) dtb_u_u1882) in (let dtb_u_u1909 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1866) dtb_u_u1868) dtb_u_u1869) dtb_u_u1875) dtb_u_u1876) dtb_u_u1877) dtb_u_u1882) in (let dtb_u_u1910 = ((v_importClosureOf dtb_u_u1901) dtb_u_u1909) in (let dtb_u_u1911 = (((v_toolDepModsOf dtb_u_u1875) dtb_u_u1901) dtb_u_u1910) in (let dtb_u_u1912 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u1911) in (let dtb_u_u1913 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf dtb_u_u1875) dtb_u_u1901)) in (let dtb_u_u1914 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1911)))) else 0) in (let dtb_u_u1922 = (((((v_readIfaceListInEff_u_udirect dtb_u_u1866) dtb_u_u1868) dtb_u_u1875) dtb_u_u1911) dtb_u_u1882) in (match dtb_u_u1922 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1930 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") dtb_u_u1882) in (let dtb_u_u1932 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1932))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1934) -> (let dtb_u_u1942 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") dtb_u_u1882) in (let dtb_u_u1950 = (((Base_dWalk.v_mapEff_u_udirect (v_statOfClosureMod dtb_u_u1866)) dtb_u_u1911) dtb_u_u1882) in (let dtb_u_u1952 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u1934; f_ToolContext_tcDepHashes = dtb_u_u1912; f_ToolContext_tcNeeded = dtb_u_u1910; f_ToolContext_tcOwnNames = dtb_u_u1913; f_ToolContext_tcStats = dtb_u_u1950 })) in dtb_u_u1952)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u1961 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") dtb_u_u1882) in (let dtb_u_u1963 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1963))))))))

# 1378 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1885 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1885 then (let dtb_u_u1893 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") _u_ueffTok) in (let dtb_u_u1901 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1909 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u1910 = ((v_importClosureOf dtb_u_u1901) dtb_u_u1909) in (let dtb_u_u1911 = (((v_toolDepModsOf ctx) dtb_u_u1901) dtb_u_u1910) in (let dtb_u_u1912 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u1911) in (let dtb_u_u1913 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf ctx) dtb_u_u1901)) in (let dtb_u_u1914 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1911)))) else 0) in (let dtb_u_u1922 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) ctx) dtb_u_u1911) _u_ueffTok) in (match dtb_u_u1922 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1930 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") _u_ueffTok) in (let dtb_u_u1932 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1932))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1934) -> (let dtb_u_u1942 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") _u_ueffTok) in (let dtb_u_u1950 = (((Base_dWalk.v_mapEff_u_udirect (v_statOfClosureMod nFs)) dtb_u_u1911) _u_ueffTok) in (let dtb_u_u1952 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u1934; f_ToolContext_tcDepHashes = dtb_u_u1912; f_ToolContext_tcNeeded = dtb_u_u1910; f_ToolContext_tcOwnNames = dtb_u_u1913; f_ToolContext_tcStats = dtb_u_u1950 })) in dtb_u_u1952)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u1961 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") _u_ueffTok) in (let dtb_u_u1963 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1963)))))

# 1524 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded = (fun (dtb_u_u1965 : string) (dtb_u_u1966 : string) (dtb_u_u1967 : string) (dtb_u_u1968 : string) (dtb_u_u1974 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1975 : Driver_dIface.t_ModuleIface) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1974) = "") then (let dtb_u_u1977 = 0 in (Obj.repr ((fun (dtb_u_u1978 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1977)))) else (Obj.repr ((fun (dtb_u_u1983 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1986 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1965) dtb_u_u1966) dtb_u_u1967) dtb_u_u1968) dtb_u_u1974) dtb_u_u1983) in (match ((v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u1975)) dtb_u_u1986) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1988 = 0 in dtb_u_u1988)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1990) -> (let dtb_u_u1998 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u1965) dtb_u_u1967) dtb_u_u1974) dtb_u_u1983) in (let dtb_u_u2006 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u1965) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u1998; "/"; (dtb_u_u1990).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u1975))) dtb_u_u1983) in (let dtb_u_u2008 = 0 in dtb_u_u2008)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1524 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mi : Driver_dIface.t_ModuleIface) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1977 = 0 in dtb_u_u1977) else (let dtb_u_u1986 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (match ((v_findClosureMod (Driver_dIface.v_miNameOf mi)) dtb_u_u1986) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1988 = 0 in dtb_u_u1988)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1990) -> (let dtb_u_u1998 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u2006 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u1998; "/"; (dtb_u_u1990).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface mi))) _u_ueffTok) in (let dtb_u_u2008 = 0 in dtb_u_u2008)))
  | _ -> failwith "DT: impossible branch"
))))

# 1509 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface = (fun (dtb_u_u2010 : string) (dtb_u_u2011 : string) (dtb_u_u2012 : string) (dtb_u_u2013 : string) (dtb_u_u2019 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2020 : t_ToolContext) (dtb_u_u2021 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2022 : Driver_dDt.t_CheckedPackage) (dtb_u_u2023 : string) (dtb_u_u2024 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u2025 = (v_ifaceLocNorm dtb_u_u2019) in (let dtb_u_u2026 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2019)) dtb_u_u2024) (dtb_u_u2020).f_ToolContext_tcDepHashes) (dtb_u_u2022).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2021) (dtb_u_u2022).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u2022).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u2022).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u2025) dtb_u_u2023) in (match dtb_u_u2026 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2027) -> (let dtb_u_u2029 = (Base_dDiag.C_Check_ErrC (dtb_u_u2027)) in (Obj.repr ((fun (dtb_u_u2030 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2029))))
  | Base_dDiag.C_Check_OkC (dtb_u_u2031) -> (Obj.repr ((fun (dtb_u_u2036 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2039 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u2010) dtb_u_u2011) dtb_u_u2012) dtb_u_u2013) dtb_u_u2019) dtb_u_u2031) dtb_u_u2036) in (let dtb_u_u2041 = (Base_dDiag.C_Check_OkC (dtb_u_u2031)) in dtb_u_u2041)))))
  | _ -> failwith "DT: impossible branch"
))))

# 1509 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u2025 = (v_ifaceLocNorm ctx) in (let dtb_u_u2026 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) (tool).f_ToolContext_tcDepHashes) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u2025) name) in (match dtb_u_u2026 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2027) -> (let dtb_u_u2029 = (Base_dDiag.C_Check_ErrC (dtb_u_u2027)) in dtb_u_u2029)
  | Base_dDiag.C_Check_OkC (dtb_u_u2031) -> (let dtb_u_u2039 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2031) _u_ueffTok) in (let dtb_u_u2041 = (Base_dDiag.C_Check_OkC (dtb_u_u2031)) in dtb_u_u2041))
  | _ -> failwith "DT: impossible branch"
))))

# 1681 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable = (fun (dtb_u_u2043 : string) (dtb_u_u2044 : string) (dtb_u_u2045 : string) (dtb_u_u2046 : string) (dtb_u_u2052 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2057 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2060 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2043) dtb_u_u2044) dtb_u_u2045) dtb_u_u2046) dtb_u_u2052) dtb_u_u2057) in (let dtb_u_u2062 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u2052) dtb_u_u2060)) in dtb_u_u2062))))))

# 1681 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2060 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2062 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u2060)) in dtb_u_u2062)))

# 1724 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u2064 : string) (dtb_u_u2065 : string) (dtb_u_u2066 : string) (dtb_u_u2067 : string) (dtb_u_u2073 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2078 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2081 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2064) dtb_u_u2065) dtb_u_u2066) dtb_u_u2067) dtb_u_u2073) dtb_u_u2078) in ((Obj.magic (((((v_ownCleanInfoWith dtb_u_u2064) dtb_u_u2066) dtb_u_u2067) dtb_u_u2073) dtb_u_u2081)) dtb_u_u2078))))))

# 1724 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2081 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) dtb_u_u2081)) _u_ueffTok)))

# 1790 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u2082 : string) (dtb_u_u2083 : string) (dtb_u_u2084 : string) (dtb_u_u2085 : string) (dtb_u_u2091 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2096 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2099 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2082) dtb_u_u2083) dtb_u_u2084) dtb_u_u2085) dtb_u_u2091) dtb_u_u2096) in (let dtb_u_u2107 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u2082) dtb_u_u2084) dtb_u_u2085) dtb_u_u2091)) ((v_selfModsOf dtb_u_u2091) dtb_u_u2099)) dtb_u_u2096) in (let dtb_u_u2108 = ((v_selfModsOf dtb_u_u2091) dtb_u_u2099) in (let dtb_u_u2109 = ((B_dData_dList.v_map v_modNameOf) dtb_u_u2108) in (let dtb_u_u2110 = (v_readIfaces dtb_u_u2107) in (let dtb_u_u2111 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2110) in (let dtb_u_u2112 = ((B_dData_dList.v_filter (fun (dtb_u_u2126 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2126) dtb_u_u2111)))) dtb_u_u2109) in (let dtb_u_u2113 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u2110) + 1)) B_dData_dList.C_List_Nil) dtb_u_u2110) in (let dtb_u_u2114 = ((B_dData_dList.v_filter (fun (dtb_u_u2125 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2125) dtb_u_u2112)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2125) dtb_u_u2113)) else false))) dtb_u_u2109) in (let dtb_u_u2115 = ((B_dData_dList.v_filter (fun (dtb_u_u2124 : string) -> ((B_dData_dList.v_memName dtb_u_u2124) dtb_u_u2113))) dtb_u_u2109) in (let dtb_u_u2116 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2091) in (let dtb_u_u2117 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u2121 : string) -> (String.concat "" ["explain "; dtb_u_u2116; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2121)); " hit"]))) dtb_u_u2114)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u2122 : string) -> (String.concat "" ["explain "; dtb_u_u2116; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2122)); " stale:no-iface"]))) dtb_u_u2112)) ((B_dData_dList.v_map (fun (dtb_u_u2123 : string) -> (String.concat "" ["explain "; dtb_u_u2116; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2123)); " stale:reexport-dirty"]))) dtb_u_u2115))) in (let dtb_u_u2119 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u2117) in dtb_u_u2119)))))))))))))))))

# 1790 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2099 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2107 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u2099)) _u_ueffTok) in (let dtb_u_u2108 = ((v_selfModsOf ctx) dtb_u_u2099) in (let dtb_u_u2109 = ((B_dData_dList.v_map v_modNameOf) dtb_u_u2108) in (let dtb_u_u2110 = (v_readIfaces dtb_u_u2107) in (let dtb_u_u2111 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2110) in (let dtb_u_u2112 = ((B_dData_dList.v_filter (fun (dtb_u_u2126 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2126) dtb_u_u2111)))) dtb_u_u2109) in (let dtb_u_u2113 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u2110) + 1)) B_dData_dList.C_List_Nil) dtb_u_u2110) in (let dtb_u_u2114 = ((B_dData_dList.v_filter (fun (dtb_u_u2125 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2125) dtb_u_u2112)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2125) dtb_u_u2113)) else false))) dtb_u_u2109) in (let dtb_u_u2115 = ((B_dData_dList.v_filter (fun (dtb_u_u2124 : string) -> ((B_dData_dList.v_memName dtb_u_u2124) dtb_u_u2113))) dtb_u_u2109) in (let dtb_u_u2116 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u2117 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u2121 : string) -> (String.concat "" ["explain "; dtb_u_u2116; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2121)); " hit"]))) dtb_u_u2114)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u2122 : string) -> (String.concat "" ["explain "; dtb_u_u2116; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2122)); " stale:no-iface"]))) dtb_u_u2112)) ((B_dData_dList.v_map (fun (dtb_u_u2123 : string) -> (String.concat "" ["explain "; dtb_u_u2116; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2123)); " stale:reexport-dirty"]))) dtb_u_u2115))) in (let dtb_u_u2119 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u2117) in dtb_u_u2119))))))))))))))

# 1808 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1808 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 1811 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModules = (fun (dtb_u_u2137 : string) (dtb_u_u2138 : string) (dtb_u_u2139 : string) (dtb_u_u2140 : string) (dtb_u_u2146 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2151 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2154 = ((((((v_ownCleanInfo_u_udirect dtb_u_u2137) dtb_u_u2138) dtb_u_u2139) dtb_u_u2140) dtb_u_u2146) dtb_u_u2151) in (let dtb_u_u2156 = dtb_u_u2154 in dtb_u_u2156))))))

# 1811 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModules_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2154 = ((((((v_ownCleanInfo_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2156 = dtb_u_u2154 in dtb_u_u2156)))

# 1824 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty = (fun (dtb_u_u2158 : string) (dtb_u_u2159 : string) (dtb_u_u2160 : string) (dtb_u_u2161 : string) (dtb_u_u2167 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2172 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2175 = ((((((v_ownCleanModules_u_udirect dtb_u_u2158) dtb_u_u2159) dtb_u_u2160) dtb_u_u2161) dtb_u_u2167) dtb_u_u2172) in (let dtb_u_u2177 = (match dtb_u_u2175 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2179) -> dtb_u_u2179
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2177))))))

# 1824 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2175 = ((((((v_ownCleanModules_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2177 = (match dtb_u_u2175 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2179) -> dtb_u_u2179
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2177)))

# 1541 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold = (fun (dtb_u_u2180 : string) (dtb_u_u2181 : string) (dtb_u_u2182 : string) (dtb_u_u2183 : string) (dtb_u_u2189 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2190 : Driver_dDt.t_CheckedPackage) (dtb_u_u2191 : string) (dtb_u_u2192 : Driver_dIface.t_SourceInfo) -> (Obj.repr ((fun (dtb_u_u2197 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2200 = ((((((v_cleanIfacesOrEmpty_u_udirect dtb_u_u2180) dtb_u_u2181) dtb_u_u2182) dtb_u_u2183) dtb_u_u2189) dtb_u_u2197) in (let dtb_u_u2208 = ((((((v_depIfaceHashTable_u_udirect dtb_u_u2180) dtb_u_u2181) dtb_u_u2182) dtb_u_u2183) dtb_u_u2189) dtb_u_u2197) in (let dtb_u_u2209 = (v_ifaceLocNorm dtb_u_u2189) in (let dtb_u_u2210 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2189)) dtb_u_u2192) dtb_u_u2208) (dtb_u_u2190).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2200) (dtb_u_u2190).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u2190).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u2190).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u2209) dtb_u_u2191) in (match dtb_u_u2210 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2211) -> (let dtb_u_u2213 = (Base_dDiag.C_Check_ErrC (dtb_u_u2211)) in dtb_u_u2213)
  | Base_dDiag.C_Check_OkC (dtb_u_u2215) -> (let dtb_u_u2223 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u2180) dtb_u_u2181) dtb_u_u2182) dtb_u_u2183) dtb_u_u2189) dtb_u_u2215) dtb_u_u2197) in (let dtb_u_u2225 = (Base_dDiag.C_Check_OkC (dtb_u_u2215)) in dtb_u_u2225))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1541 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u2200 = ((((((v_cleanIfacesOrEmpty_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2208 = ((((((v_depIfaceHashTable_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2209 = (v_ifaceLocNorm ctx) in (let dtb_u_u2210 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) dtb_u_u2208) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2200) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u2209) name) in (match dtb_u_u2210 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2211) -> (let dtb_u_u2213 = (Base_dDiag.C_Check_ErrC (dtb_u_u2211)) in dtb_u_u2213)
  | Base_dDiag.C_Check_OkC (dtb_u_u2215) -> (let dtb_u_u2223 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2215) _u_ueffTok) in (let dtb_u_u2225 = (Base_dDiag.C_Check_OkC (dtb_u_u2215)) in dtb_u_u2225))
  | _ -> failwith "DT: impossible branch"
))))))

# 1879 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u2227 : string) (dtb_u_u2228 : string) (dtb_u_u2232 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u2237 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2240 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u2228) (dtb_u_u2232).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u2237) in (let dtb_u_u2246 = Obj.obj ((((fun dtb_u_u2250 dtb_u_u2251 -> (Obj.repr ((fun (dtb_u_u2252 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2253 = Obj.obj (dtb_u_u2251) in (dtb_u_u2250 (dtb_u_u2253 dtb_u_u2252))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u2227) dtb_u_u2240))) in (let dtb_u_u2254 = (dtb_u_u2246 dtb_u_u2237) in (let dtb_u_u2260 = Obj.obj ((((fun dtb_u_u2264 dtb_u_u2265 -> (Obj.repr ((fun (dtb_u_u2266 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2267 = Obj.obj (dtb_u_u2265) in (dtb_u_u2264 (dtb_u_u2267 dtb_u_u2266))))))) (fun (dtb_u_u2268 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u2268))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u2227) dtb_u_u2240))) in (let dtb_u_u2269 = (dtb_u_u2260 dtb_u_u2237) in (let dtb_u_u2271 = { B_dData_dPair.f_Pair_first = (dtb_u_u2232).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u2240; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u2232).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u2254; Driver_dIface.f_SourceInfo_siSize = dtb_u_u2269 } } in dtb_u_u2271))))))))))

# 1879 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u2240 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u2246 = Obj.obj ((((fun dtb_u_u2250 dtb_u_u2251 -> (Obj.repr ((fun (dtb_u_u2252 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2253 = Obj.obj (dtb_u_u2251) in (dtb_u_u2250 (dtb_u_u2253 dtb_u_u2252))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u2240))) in (let dtb_u_u2254 = (dtb_u_u2246 _u_ueffTok) in (let dtb_u_u2260 = Obj.obj ((((fun dtb_u_u2264 dtb_u_u2265 -> (Obj.repr ((fun (dtb_u_u2266 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2267 = Obj.obj (dtb_u_u2265) in (dtb_u_u2264 (dtb_u_u2267 dtb_u_u2266))))))) (fun (dtb_u_u2268 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u2268))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u2240))) in (let dtb_u_u2269 = (dtb_u_u2260 _u_ueffTok) in (let dtb_u_u2271 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u2240; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u2254; Driver_dIface.f_SourceInfo_siSize = dtb_u_u2269 } } in dtb_u_u2271)))))))

# 1876 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1876 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 1894 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__396) -> true
  | _ -> failwith "DT: impossible branch"
))

# 846 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u2282 : string) (dtb_u_u2283 : string) (dtb_u_u2284 : string) (dtb_u_u2285 : string) (dtb_u_u2291 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2291) = "") then (let dtb_u_u2293 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2294 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2293)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u2291)) then (let dtb_u_u2296 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2297 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2296)))) else (Obj.repr ((fun (dtb_u_u2302 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2305 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2282) dtb_u_u2283) dtb_u_u2284) dtb_u_u2285) dtb_u_u2291) dtb_u_u2302) in (let dtb_u_u2307 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2305)) in dtb_u_u2307))))))))

# 846 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u2293 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2293) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u2296 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2296) else (let dtb_u_u2305 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2307 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2305)) in dtb_u_u2307)))))

# 1901 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 1173 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__399) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__399)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 1137 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u2316 : string) (dtb_u_u2317 : string) (dtb_u_u2321 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2322 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2323 : string) -> (Obj.repr ((fun (dtb_u_u2328 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2331 = (((((v_probePairs_u_udirect dtb_u_u2316) dtb_u_u2317) dtb_u_u2321) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u2323)) dtb_u_u2322)) dtb_u_u2328) in (let dtb_u_u2332 = ((B_dData_dList.v_map (fun (dtb_u_u2337 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u2337))))) dtb_u_u2331) in (let dtb_u_u2333 = ((B_dData_dList.v_map v_modNameOf) (((v_exportedDepModsOf dtb_u_u2321) dtb_u_u2323) dtb_u_u2322)) in (let dtb_u_u2335 = (if ((v_allNamesIn dtb_u_u2333) dtb_u_u2332) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u2331))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u2335))))))))

# 1137 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u2331 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u2332 = ((B_dData_dList.v_map (fun (dtb_u_u2337 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u2337))))) dtb_u_u2331) in (let dtb_u_u2333 = ((B_dData_dList.v_map v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u2335 = (if ((v_allNamesIn dtb_u_u2333) dtb_u_u2332) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u2331))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u2335)))))

# 1910 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__402) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__402) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__403) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__403)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1924 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u2342 : string) -> (Obj.repr ((fun (dtb_u_u2349 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2352 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2342) "VUNA_IFACE_WRITE") dtb_u_u2349) in (let dtb_u_u2354 = (dtb_u_u2352 <> "0") in dtb_u_u2354))))))

# 1924 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u2352 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u2354 = (dtb_u_u2352 <> "0") in dtb_u_u2354)))

# 2028 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__406, dtb__407) -> (if ((B_dData_dList.v_memName (dtb__406).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__407) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__406).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__407) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2045 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__408, dtb__409) -> (let h = (Driver_dIface.v_miIfaceHashOf dtb__408) in (let h2 = (Driver_dIface.v_hashOfIface dtb__408) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_miNameOf dtb__408); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__409) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 2062 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_writeIfaceObjects = (fun (dtb_u_u2367 : string) (dtb_u_u2368 : string) (dtb_u_u2369 : string) (dtb_u_u2374 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2375 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2376 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u2376 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2377, dtb_u_u2378) -> (match ((v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u2377)) dtb_u_u2375) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_writeIfaceObjects dtb_u_u2367) dtb_u_u2368) dtb_u_u2369) dtb_u_u2374) dtb_u_u2375) dtb_u_u2378)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2379) -> (Obj.repr ((fun (dtb_u_u2384 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2387 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u2367) dtb_u_u2368) dtb_u_u2374) dtb_u_u2384) in (let dtb_u_u2395 = ((((v_readIfaceInEff_u_udirect dtb_u_u2367) dtb_u_u2387) (dtb_u_u2379).Loader_dClosure.f_ClosureMod_cmAddr) dtb_u_u2384) in (let dtb_u_u2396 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u2395) dtb_u_u2377) in (let dtb_u_u2404 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u2367) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2387; "/"; (dtb_u_u2379).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2396))) dtb_u_u2384) in (let dtb_u_u2412 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u2367) dtb_u_u2368) dtb_u_u2369) dtb_u_u2374) dtb_u_u2375) dtb_u_u2378) dtb_u_u2384) in (let dtb_u_u2414 = (if (dtb_u_u2404 > 0) then (dtb_u_u2412 + 1) else dtb_u_u2412) in dtb_u_u2414)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2417 = 0 in (Obj.repr ((fun (dtb_u_u2418 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2417))))
  | _ -> failwith "DT: impossible branch"
))
# 2062 "Vuna/Compiler/Driver/Compile.vuna"
and v_writeIfaceObjects_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2377, dtb_u_u2378) -> (match ((v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u2377)) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((v_writeIfaceObjects nFs) nEnv) nProcess) mc0) mc1) dtb_u_u2378)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2379) -> (let dtb_u_u2387 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) mc0) _u_ueffTok) in (let dtb_u_u2395 = ((((v_readIfaceInEff_u_udirect nFs) dtb_u_u2387) (dtb_u_u2379).Loader_dClosure.f_ClosureMod_cmAddr) _u_ueffTok) in (let dtb_u_u2396 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u2395) dtb_u_u2377) in (let dtb_u_u2404 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2387; "/"; (dtb_u_u2379).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2396))) _u_ueffTok) in (let dtb_u_u2412 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) mc0) mc1) dtb_u_u2378) _u_ueffTok) in (let dtb_u_u2414 = (if (dtb_u_u2404 > 0) then (dtb_u_u2412 + 1) else dtb_u_u2412) in dtb_u_u2414))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2417 = 0 in dtb_u_u2417)
  | _ -> failwith "DT: impossible branch"
))

# 2086 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u2419 : string) -> (Obj.repr ((fun (dtb_u_u2426 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2429 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2419) "VUNA_IFACE_SELFTEST") dtb_u_u2426) in (let dtb_u_u2431 = (dtb_u_u2429 = "1") in dtb_u_u2431))))))

# 2086 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u2429 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u2431 = (dtb_u_u2429 = "1") in dtb_u_u2431)))

# 1837 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u2433 : string) (dtb_u_u2436 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u2441 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2444 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u2433) dtb_u_u2441) in (let dtb_u_u2446 = (if dtb_u_u2444 then ((Driver_dIface.v_hashOfIface dtb_u_u2436) = (Driver_dIface.v_miIfaceHashOf dtb_u_u2436)) else true) in dtb_u_u2446))))))

# 1837 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u2444 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2446 = (if dtb_u_u2444 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_miIfaceHashOf m)) else true) in dtb_u_u2446)))

# 1454 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanSelfOk = (fun (dtb_u_u2448 : string) (dtb_u_u2449 : string) (dtb_u_u2453 : int) (dtb_u_u2454 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2455 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u2454 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2456, dtb_u_u2457) -> (Obj.repr ((fun (dtb_u_u2462 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2465 = (((v_payloadSelfOk_u_udirect dtb_u_u2449) dtb_u_u2456) dtb_u_u2462) in (let dtb_u_u2466 = (if dtb_u_u2465 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u2456))) else 0)) in (let dtb_u_u2474 = ((((v_sourceFresh_u_udirect dtb_u_u2448) dtb_u_u2453) (Driver_dIface.v_miSourceOf dtb_u_u2456)) dtb_u_u2462) in (let dtb_u_u2475 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u2456)) in (let dtb_u_u2476 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u2456)) in (let dtb_u_u2477 = (if (if (if dtb_u_u2474 then dtb_u_u2475 else false) then dtb_u_u2465 else false) then (B_dData_dBool.v_not dtb_u_u2476) else false) in (let dtb_u_u2478 = (if dtb_u_u2465 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u2479 = (if dtb_u_u2474 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u2480 = (if dtb_u_u2475 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u2481 = (if dtb_u_u2476 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk dtb_u_u2448) dtb_u_u2449) dtb_u_u2453) dtb_u_u2457) (if dtb_u_u2477 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u2456, dtb_u_u2455)) else dtb_u_u2455))) dtb_u_u2462))))))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2483 = (B_dData_dList.v_reverse dtb_u_u2455) in (Obj.repr ((fun (dtb_u_u2484 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2483))))
  | _ -> failwith "DT: impossible branch"
))
# 1454 "Vuna/Compiler/Driver/Compile.vuna"
and v_cleanSelfOk_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : int) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2456, dtb_u_u2457) -> (let dtb_u_u2465 = (((v_payloadSelfOk_u_udirect nEnv) dtb_u_u2456) _u_ueffTok) in (let dtb_u_u2466 = (if dtb_u_u2465 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u2456))) else 0)) in (let dtb_u_u2474 = ((((v_sourceFresh_u_udirect nFs) mc0) (Driver_dIface.v_miSourceOf dtb_u_u2456)) _u_ueffTok) in (let dtb_u_u2475 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u2456)) in (let dtb_u_u2476 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u2456)) in (let dtb_u_u2477 = (if (if (if dtb_u_u2474 then dtb_u_u2475 else false) then dtb_u_u2465 else false) then (B_dData_dBool.v_not dtb_u_u2476) else false) in (let dtb_u_u2478 = (if dtb_u_u2465 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u2479 = (if dtb_u_u2474 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u2480 = (if dtb_u_u2475 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u2481 = (if dtb_u_u2476 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk nFs) nEnv) mc0) dtb_u_u2457) (if dtb_u_u2477 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u2456, mc2)) else mc2))) _u_ueffTok)))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2483 = (B_dData_dList.v_reverse mc2) in dtb_u_u2483)
  | _ -> failwith "DT: impossible branch"
))

# 1448 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo = (fun (dtb_u_u2485 : string) (dtb_u_u2486 : string) (dtb_u_u2490 : int) (dtb_u_u2491 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u2492 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2493 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2498 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2501 = ((((((v_cleanSelfOk_u_udirect dtb_u_u2485) dtb_u_u2486) dtb_u_u2490) dtb_u_u2492) B_dData_dList.C_List_Nil) dtb_u_u2498) in (let dtb_u_u2503 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u2501) + 1)) dtb_u_u2491) dtb_u_u2501) dtb_u_u2493) in dtb_u_u2503))))))

# 1448 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo_u_udirect = (fun (nFs : string) (nEnv : string) (builtSec : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2501 = ((((((v_cleanSelfOk_u_udirect nFs) nEnv) builtSec) cands) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u2503 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u2501) + 1)) depTbl) dtb_u_u2501) cleanRev) in dtb_u_u2503)))

# 1420 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules = (fun (dtb_u_u2505 : string) (dtb_u_u2506 : string) (dtb_u_u2507 : string) (dtb_u_u2508 : string) (dtb_u_u2514 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2515 : t_ToolContext) (dtb_u_u2516 : int) (dtb_u_u2517 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2518 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2523 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2526 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2505) dtb_u_u2506) dtb_u_u2507) dtb_u_u2508) dtb_u_u2514) dtb_u_u2523) in (let dtb_u_u2527 = ((B_dData_dList.v_filter ((v_ownCleanWanted dtb_u_u2518) dtb_u_u2517)) ((v_selfModsOf dtb_u_u2514) dtb_u_u2526)) in (let dtb_u_u2528 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u2527)) in (let dtb_u_u2536 = (((((v_readIfaceListPartialEff_u_udirect dtb_u_u2505) dtb_u_u2507) dtb_u_u2514) dtb_u_u2527) dtb_u_u2523) in (let dtb_u_u2537 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u2536)) in ((Obj.magic ((((((v_toolCleanGo dtb_u_u2505) dtb_u_u2507) dtb_u_u2516) (dtb_u_u2515).f_ToolContext_tcDepHashes) dtb_u_u2536) B_dData_dList.C_List_Nil)) dtb_u_u2523))))))))))

# 1420 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (builtSec : int) (exclude : string B_dData_dMaybe.t_Maybe) (needed : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2526 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2527 = ((B_dData_dList.v_filter ((v_ownCleanWanted needed) exclude)) ((v_selfModsOf ctx) dtb_u_u2526)) in (let dtb_u_u2528 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u2527)) in (let dtb_u_u2536 = (((((v_readIfaceListPartialEff_u_udirect nFs) nEnv) ctx) dtb_u_u2527) _u_ueffTok) in (let dtb_u_u2537 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u2536)) in ((Obj.magic ((((((v_toolCleanGo nFs) nEnv) builtSec) (tool).f_ToolContext_tcDepHashes) dtb_u_u2536) B_dData_dList.C_List_Nil)) _u_ueffTok)))))))

# 2039 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u2538 : string) (dtb_u_u2541 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2546 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2549 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u2538) dtb_u_u2546) in (let dtb_u_u2551 = (if dtb_u_u2549 then (v_ifaceSelfCheckGo dtb_u_u2541) else true) in dtb_u_u2551))))))

# 2039 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2549 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2551 = (if dtb_u_u2549 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u2551)))

# 1942 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u2553 : string) (dtb_u_u2554 : string) (dtb_u_u2555 : string) (dtb_u_u2556 : string) (dtb_u_u2562 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2563 : Driver_dDt.t_CheckedPackage) (dtb_u_u2564 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2565 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2562) = "") then (let dtb_u_u2567 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2568 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2567)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u2562)) then (let dtb_u_u2570 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2571 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2570)))) else (Obj.repr ((fun (dtb_u_u2576 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2579 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u2553) dtb_u_u2555) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u2562)) dtb_u_u2576) in (let dtb_u_u2580 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u2588 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2554) dtb_u_u2576) in (let dtb_u_u2594 = Obj.obj ((match dtb_u_u2564 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2596) -> (let dtb_u_u2598 = dtb_u_u2596 in (Obj.repr ((fun (dtb_u_u2599 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2598))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u2553) dtb_u_u2554) dtb_u_u2555) dtb_u_u2556) dtb_u_u2562)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2600 = (dtb_u_u2594 dtb_u_u2576) in (let dtb_u_u2608 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2554) dtb_u_u2576) in (let dtb_u_u2616 = (((((v_ownSourceInfos_u_udirect dtb_u_u2553) dtb_u_u2555) dtb_u_u2562) dtb_u_u2600) dtb_u_u2576) in (let dtb_u_u2624 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2554) dtb_u_u2576) in (let dtb_u_u2625 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u2562) dtb_u_u2600)) in (let dtb_u_u2626 = ((v_selfModsOf dtb_u_u2562) dtb_u_u2600) in (let dtb_u_u2627 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2565) in (let dtb_u_u2628 = ((v_exportedOwnOf dtb_u_u2562) dtb_u_u2626) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2562)) dtb_u_u2616) dtb_u_u2625) (dtb_u_u2563).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2565) (dtb_u_u2563).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u2563).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u2563).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u2562)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2629) -> (let dtb_u_u2630 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u2629))) else 0) in (let dtb_u_u2632 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2632))
  | Base_dDiag.C_Check_OkC (dtb_u_u2634) -> (let dtb_u_u2642 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2554) dtb_u_u2576) in (let dtb_u_u2643 = ((v_missingNamesOf dtb_u_u2628) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2634)) in (let dtb_u_u2644 = ((B_dData_dList.v_filter (fun (dtb_u_u2689 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u2689)) dtb_u_u2627)))) dtb_u_u2634) in (if ((B_dData_dList.v_length dtb_u_u2643) > 0) then (let dtb_u_u2645 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2626)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u2628)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u2634)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u2643)])) else 0) in (let dtb_u_u2647 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2647)) else (let dtb_u_u2656 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u2555) dtb_u_u2644) dtb_u_u2576) in (if (B_dData_dBool.v_not dtb_u_u2656) then (let dtb_u_u2657 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u2644)))) else 0) in (let dtb_u_u2659 = (Base_dDiag.C_Check_OkC (dtb_u_u2634)) in dtb_u_u2659)) else (let dtb_u_u2668 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u2576) in (let dtb_u_u2676 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u2553) dtb_u_u2555) dtb_u_u2556) dtb_u_u2562) dtb_u_u2626) dtb_u_u2644) dtb_u_u2576) in (let dtb_u_u2684 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2554) dtb_u_u2576) in (let dtb_u_u2685 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u2676); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u2634)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2626)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2608 - dtb_u_u2588) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2624 - dtb_u_u2608) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2642 - dtb_u_u2624) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2684 - dtb_u_u2642) / 1000)); "ms"])) else 0) in (let dtb_u_u2687 = (Base_dDiag.C_Check_OkC (dtb_u_u2634)) in dtb_u_u2687)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1942 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u2567 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2567) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u2570 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2570) else (let dtb_u_u2579 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u2580 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u2588 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2594 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2596) -> (let dtb_u_u2598 = dtb_u_u2596 in (Obj.repr ((fun (dtb_u_u2599 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2598))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2600 = (dtb_u_u2594 _u_ueffTok) in (let dtb_u_u2608 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2616 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u2600) _u_ueffTok) in (let dtb_u_u2624 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2625 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u2600)) in (let dtb_u_u2626 = ((v_selfModsOf ctx) dtb_u_u2600) in (let dtb_u_u2627 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) clean) in (let dtb_u_u2628 = ((v_exportedOwnOf ctx) dtb_u_u2626) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u2616) dtb_u_u2625) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2629) -> (let dtb_u_u2630 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u2629))) else 0) in (let dtb_u_u2632 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2632))
  | Base_dDiag.C_Check_OkC (dtb_u_u2634) -> (let dtb_u_u2642 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2643 = ((v_missingNamesOf dtb_u_u2628) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2634)) in (let dtb_u_u2644 = ((B_dData_dList.v_filter (fun (dtb_u_u2689 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u2689)) dtb_u_u2627)))) dtb_u_u2634) in (if ((B_dData_dList.v_length dtb_u_u2643) > 0) then (let dtb_u_u2645 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2626)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u2628)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u2634)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u2643)])) else 0) in (let dtb_u_u2647 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2647)) else (let dtb_u_u2656 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u2644) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u2656) then (let dtb_u_u2657 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u2644)))) else 0) in (let dtb_u_u2659 = (Base_dDiag.C_Check_OkC (dtb_u_u2634)) in dtb_u_u2659)) else (let dtb_u_u2668 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u2676 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u2626) dtb_u_u2644) _u_ueffTok) in (let dtb_u_u2684 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2685 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u2676); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u2634)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2626)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2608 - dtb_u_u2588) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2624 - dtb_u_u2608) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2642 - dtb_u_u2624) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2684 - dtb_u_u2642) / 1000)); "ms"])) else 0) in (let dtb_u_u2687 = (Base_dDiag.C_Check_OkC (dtb_u_u2634)) in dtb_u_u2687)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1936 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u2690 : string) (dtb_u_u2691 : string) (dtb_u_u2692 : string) (dtb_u_u2693 : string) (dtb_u_u2699 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2700 : Driver_dDt.t_CheckedPackage) (dtb_u_u2701 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2702 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2707 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2710 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u2692) dtb_u_u2707) in (if (B_dData_dBool.v_not dtb_u_u2710) then (let dtb_u_u2712 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2712) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u2690) dtb_u_u2691) dtb_u_u2692) dtb_u_u2693) dtb_u_u2699) dtb_u_u2700) dtb_u_u2701) dtb_u_u2702)) dtb_u_u2707)))))))

# 1936 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2710 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u2710) then (let dtb_u_u2712 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2712) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 203 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u2714 : string) (dtb_u_u2715 : string) (dtb_u_u2716 : string) (dtb_u_u2717 : string) (dtb_u_u2723 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2724 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2725 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2726 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (dtb_u_u2727 : string) -> (match dtb_u_u2726 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2728) -> (match dtb_u_u2728 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2729; B_dData_dPair.f_Pair_second = dtb_u_u2730 } -> (Obj.repr ((fun (dtb_u_u2735 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2738 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u2714) dtb_u_u2715) dtb_u_u2716) dtb_u_u2717) dtb_u_u2723) dtb_u_u2730) dtb_u_u2724) dtb_u_u2725) dtb_u_u2735) in (match dtb_u_u2738 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2739) -> (let dtb_u_u2741 = (Base_dDiag.C_Check_ErrC (dtb_u_u2739)) in dtb_u_u2741)
  | Base_dDiag.C_Check_OkC (dtb_u_u2743) -> (let dtb_u_u2751 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u2714) dtb_u_u2716) dtb_u_u2717) dtb_u_u2723) dtb_u_u2727) (Driver_dSplit.v_canonicalTopo dtb_u_u2729)) dtb_u_u2735) in (let dtb_u_u2753 = (match dtb_u_u2751 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2755) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2755))
  | Base_dDiag.C_Check_OkC (dtb_u_u2756) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2756; B_dData_dPair.f_Pair_second = (dtb_u_u2730).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2753))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2757) -> (let dtb_u_u2759 = (Base_dDiag.C_Check_ErrC (dtb_u_u2757)) in (Obj.repr ((fun (dtb_u_u2760 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2759))))
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2728) -> (match dtb_u_u2728 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2729; B_dData_dPair.f_Pair_second = dtb_u_u2730 } -> (let dtb_u_u2738 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u2730) mc1) mc2) _u_ueffTok) in (match dtb_u_u2738 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2739) -> (let dtb_u_u2741 = (Base_dDiag.C_Check_ErrC (dtb_u_u2739)) in dtb_u_u2741)
  | Base_dDiag.C_Check_OkC (dtb_u_u2743) -> (let dtb_u_u2751 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u2729)) _u_ueffTok) in (let dtb_u_u2753 = (match dtb_u_u2751 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2755) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2755))
  | Base_dDiag.C_Check_OkC (dtb_u_u2756) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2756; B_dData_dPair.f_Pair_second = (dtb_u_u2730).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2753))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2757) -> (let dtb_u_u2759 = (Base_dDiag.C_Check_ErrC (dtb_u_u2757)) in dtb_u_u2759)
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u2761 : string) (dtb_u_u2762 : string) (dtb_u_u2763 : string) (dtb_u_u2764 : string) (dtb_u_u2765 : string) (dtb_u_u2772 : t_SplitInputs) (dtb_u_u2773 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2774 : string) (dtb_u_u2775 : bool) (dtb_u_u2776 : string) -> (Obj.repr ((fun (dtb_u_u2781 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2784 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u2761) dtb_u_u2763) dtb_u_u2764) dtb_u_u2765) dtb_u_u2773) dtb_u_u2772) dtb_u_u2781) in (let dtb_u_u2792 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2761) dtb_u_u2762) dtb_u_u2763) dtb_u_u2764) dtb_u_u2765) dtb_u_u2773) (dtb_u_u2772).f_SplitInputs_siDepIfaces) dtb_u_u2774) dtb_u_u2775) dtb_u_u2781) in ((Obj.magic (((((((((v_publishChecked dtb_u_u2761) dtb_u_u2763) dtb_u_u2764) dtb_u_u2765) dtb_u_u2773) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2772).f_SplitInputs_siClosure))) dtb_u_u2784) dtb_u_u2792) dtb_u_u2776)) dtb_u_u2781)))))))

# 192 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2784 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u2792 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u2784) dtb_u_u2792) outDir)) _u_ueffTok))))

# 188 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 188 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 232 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u2809 : string) (dtb_u_u2810 : string) (dtb_u_u2811 : string) (dtb_u_u2812 : string) (dtb_u_u2813 : string) (dtb_u_u2820 : t_SplitInputs) (dtb_u_u2821 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2822 : string) (dtb_u_u2823 : bool) (dtb_u_u2824 : string) -> (Obj.repr ((fun (dtb_u_u2829 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2832 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2809) dtb_u_u2810) dtb_u_u2811) dtb_u_u2812) dtb_u_u2813) dtb_u_u2821) (dtb_u_u2820).f_SplitInputs_siDepIfaces) dtb_u_u2822) dtb_u_u2823) dtb_u_u2829) in (let dtb_u_u2840 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u2809) dtb_u_u2810) dtb_u_u2812) dtb_u_u2813) dtb_u_u2821) dtb_u_u2822) dtb_u_u2823) dtb_u_u2829) in (let dtb_u_u2841 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u2822)) else 0) in (let dtb_u_u2847 = Obj.obj ((let dtb_u_u2850 = ((((v_auditCompare "compile") dtb_u_u2822) (v_splitSignatureOf dtb_u_u2832)) (v_splitSignatureOf dtb_u_u2840)) in (Obj.repr ((fun (dtb_u_u2851 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2850))))) in (let dtb_u_u2852 = (dtb_u_u2847 dtb_u_u2829) in (match dtb_u_u2852 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2853) -> (let dtb_u_u2855 = (Base_dDiag.C_Check_ErrC (dtb_u_u2853)) in dtb_u_u2855)
  | Base_dDiag.C_Check_OkC (dtb_u_u2857) -> ((Obj.magic (((((((((v_publishChecked dtb_u_u2809) dtb_u_u2811) dtb_u_u2812) dtb_u_u2813) dtb_u_u2821) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2820).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u2832) dtb_u_u2824)) dtb_u_u2829)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 232 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2832 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u2840 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u2841 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u2847 = Obj.obj ((let dtb_u_u2850 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u2832)) (v_splitSignatureOf dtb_u_u2840)) in (Obj.repr ((fun (dtb_u_u2851 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2850))))) in (let dtb_u_u2852 = (dtb_u_u2847 _u_ueffTok) in (match dtb_u_u2852 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2853) -> (let dtb_u_u2855 = (Base_dDiag.C_Check_ErrC (dtb_u_u2853)) in dtb_u_u2855)
  | Base_dDiag.C_Check_OkC (dtb_u_u2857) -> ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u2832) outDir)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 157 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u2858 : string) (dtb_u_u2859 : string) (dtb_u_u2860 : string) (dtb_u_u2861 : string) (dtb_u_u2862 : string) (dtb_u_u2869 : t_SplitInputs) (dtb_u_u2870 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2871 : string) (dtb_u_u2872 : bool) (dtb_u_u2873 : string) -> (Obj.repr ((fun (dtb_u_u2878 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2881 = ((v_ifaceAuditRequested_u_udirect dtb_u_u2861) dtb_u_u2878) in (if dtb_u_u2881 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u2858) dtb_u_u2859) dtb_u_u2860) dtb_u_u2861) dtb_u_u2862) dtb_u_u2869) dtb_u_u2870) dtb_u_u2871) dtb_u_u2872) dtb_u_u2873)) dtb_u_u2878) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u2858) dtb_u_u2859) dtb_u_u2860) dtb_u_u2861) dtb_u_u2862) dtb_u_u2869) dtb_u_u2870) dtb_u_u2871) dtb_u_u2872) dtb_u_u2873)) dtb_u_u2878)))))))

# 157 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2881 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2881 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 1932 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil))

# 1932 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1919 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) -> (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing))

# 1919 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) _u_ueffTok -> ((Obj.magic (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 2102 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u2905 : string) (dtb_u_u2906 : string) (dtb_u_u2907 : string) (dtb_u_u2908 : string) (dtb_u_u2914 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2915 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2916 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2917 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u2922 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2923 = Obj.obj (dtb_u_u2917) in (let dtb_u_u2925 = (dtb_u_u2923 dtb_u_u2922) in (match dtb_u_u2925 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2926) -> (let dtb_u_u2928 = (Base_dDiag.C_Check_ErrC (dtb_u_u2926)) in dtb_u_u2928)
  | Base_dDiag.C_Check_OkC (dtb_u_u2930) -> (let dtb_u_u2938 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u2905) dtb_u_u2906) dtb_u_u2907) dtb_u_u2908) dtb_u_u2914) (B_dData_dPair.v_secondOf dtb_u_u2930)) dtb_u_u2915) dtb_u_u2916) dtb_u_u2922) in (match dtb_u_u2938 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2939) -> (let dtb_u_u2941 = (Base_dDiag.C_Check_ErrC (dtb_u_u2939)) in dtb_u_u2941)
  | Base_dDiag.C_Check_OkC (dtb_u_u2943) -> (let dtb_u_u2945 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u2930); B_dData_dPair.f_Pair_second = dtb_u_u2943 })) in dtb_u_u2945)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 2102 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u2923 = Obj.obj (checked) in (let dtb_u_u2925 = (dtb_u_u2923 _u_ueffTok) in (match dtb_u_u2925 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2926) -> (let dtb_u_u2928 = (Base_dDiag.C_Check_ErrC (dtb_u_u2926)) in dtb_u_u2928)
  | Base_dDiag.C_Check_OkC (dtb_u_u2930) -> (let dtb_u_u2938 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dPair.v_secondOf dtb_u_u2930)) pre) clean) _u_ueffTok) in (match dtb_u_u2938 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2939) -> (let dtb_u_u2941 = (Base_dDiag.C_Check_ErrC (dtb_u_u2939)) in dtb_u_u2941)
  | Base_dDiag.C_Check_OkC (dtb_u_u2943) -> (let dtb_u_u2945 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u2930); B_dData_dPair.f_Pair_second = dtb_u_u2943 })) in dtb_u_u2945)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 2096 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 2096 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked)) _u_ueffTok))

# 1613 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe = (fun (dtb_u_u2959 : string) (dtb_u_u2960 : string) (dtb_u_u2961 : string) (dtb_u_u2962 : string) (dtb_u_u2968 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2969 : string) -> (let dtb_u_u2970 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u2975 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2978 = ((((((v_shadowClosureMods_u_udirect dtb_u_u2959) dtb_u_u2960) dtb_u_u2961) dtb_u_u2962) dtb_u_u2968) dtb_u_u2975) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u2959) dtb_u_u2960) dtb_u_u2961) dtb_u_u2962) dtb_u_u2968) dtb_u_u2978) (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u2959) dtb_u_u2961) dtb_u_u2962) dtb_u_u2968) dtb_u_u2969))) dtb_u_u2975)))))))

# 1613 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u2970 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u2978 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2978) (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry))) _u_ueffTok))))

# 2093 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked))

# 2093 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked)) _u_ueffTok))

# 2116 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u2990 : string) (dtb_u_u2991 : string) (dtb_u_u2992 : string) (dtb_u_u2997 : bool) (dtb_u_u2998 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2999 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u2997 then (let dtb_u_u3001 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u3002 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3001)))) else (Obj.repr ((fun (dtb_u_u3007 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3010 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2990) dtb_u_u2991) dtb_u_u2992) dtb_u_u2998) dtb_u_u2999) dtb_u_u3007) in (let dtb_u_u3012 = (match dtb_u_u3010 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3014) -> dtb_u_u3014
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u3012)))))))

# 2116 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u3001 = B_dData_dList.C_List_Nil in dtb_u_u3001) else (let dtb_u_u3010 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u3012 = (match dtb_u_u3010 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3014) -> dtb_u_u3014
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u3012))))

# 2178 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib = (fun (dtb_u_u3015 : string) (dtb_u_u3016 : string) (dtb_u_u3017 : string) (dtb_u_u3018 : string) (dtb_u_u3024 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3025 : string B_dData_dList.t_List) -> (let dtb_u_u3026 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u3031 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3034 = ((((((v_shadowClosureMods_u_udirect dtb_u_u3015) dtb_u_u3016) dtb_u_u3017) dtb_u_u3018) dtb_u_u3024) dtb_u_u3031) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u3015) dtb_u_u3016) dtb_u_u3017) dtb_u_u3018) dtb_u_u3024) dtb_u_u3034) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u3015) dtb_u_u3017) dtb_u_u3018) dtb_u_u3024) dtb_u_u3025))) dtb_u_u3031)))))))

# 2178 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3026 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u3034 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3034) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names))) _u_ueffTok))))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u3035 : string) (dtb_u_u3036 : string) (dtb_u_u3037 : string) (dtb_u_u3038 : string) (dtb_u_u3044 : int) (dtb_u_u3045 : bool) (dtb_u_u3046 : bool) (dtb_u_u3047 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u3048 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u3045) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u3047)) in (Obj.repr ((fun (dtb_u_u3053 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3056 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u3035) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u3047)) dtb_u_u3053) in (if dtb_u_u3056 then (let dtb_u_u3064 = (((((((((v_checkUncachedExeAt_u_udirect dtb_u_u3035) dtb_u_u3036) dtb_u_u3037) dtb_u_u3038) dtb_u_u3044) dtb_u_u3046) dtb_u_u3048) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u3047)) dtb_u_u3053) in (let dtb_u_u3065 = dtb_u_u3064 in (match dtb_u_u3065 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3066) -> (match dtb_u_u3066 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3067; B_dData_dPair.f_Pair_second = dtb_u_u3068 } -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u3047) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3070 = (Base_dDiag.C_Check_OkC (dtb_u_u3067)) in dtb_u_u3070)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3072) -> (let dtb_u_u3080 = ((v_elabFullRequested_u_udirect dtb_u_u3037) dtb_u_u3053) in (let dtb_u_u3081 = ((v_allNamesIn dtb_u_u3072) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u3068)) in (if (if (B_dData_dBool.v_not dtb_u_u3080) then dtb_u_u3081 else false) then (let dtb_u_u3082 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3072)))) else 0) in (let dtb_u_u3084 = (Base_dDiag.C_Check_OkC (dtb_u_u3067)) in dtb_u_u3084)) else (let dtb_u_u3093 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u3035) dtb_u_u3036) dtb_u_u3037) dtb_u_u3038) dtb_u_u3044) false) dtb_u_u3048) dtb_u_u3072) dtb_u_u3053) in (let dtb_u_u3094 = dtb_u_u3093 in (match dtb_u_u3094 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3095) -> (match dtb_u_u3095 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3096; B_dData_dPair.f_Pair_second = dtb_u_u3097 } -> (let dtb_u_u3099 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u3067) dtb_u_u3096))) in dtb_u_u3099)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3101) -> (let dtb_u_u3103 = (Base_dDiag.C_Check_ErrC (dtb_u_u3101)) in dtb_u_u3103)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3105) -> (let dtb_u_u3107 = (Base_dDiag.C_Check_ErrC (dtb_u_u3105)) in dtb_u_u3107)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u3047) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3110 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u3047) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u3047)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u3047)) in dtb_u_u3110)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3112) -> (let dtb_u_u3120 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u3035) dtb_u_u3036) dtb_u_u3037) dtb_u_u3038) dtb_u_u3044) dtb_u_u3046) dtb_u_u3048) dtb_u_u3112) dtb_u_u3053) in (let dtb_u_u3121 = dtb_u_u3120 in (match dtb_u_u3121 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3122) -> (match dtb_u_u3122 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3123; B_dData_dPair.f_Pair_second = dtb_u_u3124 } -> (let dtb_u_u3126 = (Base_dDiag.C_Check_OkC (dtb_u_u3123)) in dtb_u_u3126)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3128) -> (let dtb_u_u3130 = (Base_dDiag.C_Check_ErrC (dtb_u_u3128)) in dtb_u_u3130)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
# 1044 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u3132 : string) (dtb_u_u3133 : string) (dtb_u_u3134 : string) (dtb_u_u3135 : string) (dtb_u_u3141 : int) (dtb_u_u3142 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3143 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u3142).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3145 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u3146 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3145))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3147) -> (Obj.repr ((fun (dtb_u_u3152 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3155 = ((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u3132) dtb_u_u3133) dtb_u_u3134) dtb_u_u3135) dtb_u_u3141) dtb_u_u3142) dtb_u_u3143) dtb_u_u3152) in (match dtb_u_u3155 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3156 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u3158 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3158))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3160) -> (let dtb_u_u3162 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u3160))) in dtb_u_u3162)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 1108 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u3164 : string) (dtb_u_u3165 : string) (dtb_u_u3166 : string) (dtb_u_u3167 : string) (dtb_u_u3173 : int) (dtb_u_u3174 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3175 : string) -> (if (dtb_u_u3173 <= 0) then (let dtb_u_u3177 = false in (Obj.repr ((fun (dtb_u_u3178 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3177)))) else (match ((v_findDepPackage dtb_u_u3175) (v_depPackageList dtb_u_u3174)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3180 = false in (Obj.repr ((fun (dtb_u_u3181 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3180))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3182) -> (let dtb_u_u3183 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u3175)) else 0) in (Obj.repr ((fun (dtb_u_u3188 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3191 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u3188) in (let dtb_u_u3199 = (((((((((v_checkPackageAt_u_udirect dtb_u_u3164) dtb_u_u3165) dtb_u_u3166) dtb_u_u3167) (dtb_u_u3173 - 1)) false) false) dtb_u_u3182) dtb_u_u3188) in (let dtb_u_u3201 = (match dtb_u_u3199 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3203) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u3204) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u3201)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 1126 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u3205 : string) (dtb_u_u3206 : string) (dtb_u_u3207 : string) (dtb_u_u3208 : string) (dtb_u_u3214 : int) (dtb_u_u3215 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3216 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3217 : string) -> (Obj.repr ((fun (dtb_u_u3222 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3225 = ((((((v_probeRequired_u_udirect dtb_u_u3205) dtb_u_u3207) dtb_u_u3215) dtb_u_u3216) dtb_u_u3217) dtb_u_u3222) in (match dtb_u_u3225 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3226) -> (let dtb_u_u3228 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3226)) in dtb_u_u3228)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3237 = ((((((((v_buildDepEffAt_u_udirect dtb_u_u3205) dtb_u_u3206) dtb_u_u3207) dtb_u_u3208) dtb_u_u3214) dtb_u_u3215) dtb_u_u3217) dtb_u_u3222) in (if dtb_u_u3237 then ((Obj.magic (((((v_probeRequired dtb_u_u3205) dtb_u_u3207) dtb_u_u3215) dtb_u_u3216) dtb_u_u3217)) dtb_u_u3222) else (let dtb_u_u3239 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3239)))
  | _ -> failwith "DT: impossible branch"
))))))
# 1146 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u3241 : string) (dtb_u_u3242 : string) (dtb_u_u3243 : string) (dtb_u_u3244 : string) (dtb_u_u3250 : int) (dtb_u_u3251 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3252 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3253 : string B_dData_dList.t_List) (dtb_u_u3254 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match dtb_u_u3253 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u3255, dtb_u_u3256) -> (Obj.repr ((fun (dtb_u_u3261 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3264 = (((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u3241) dtb_u_u3242) dtb_u_u3243) dtb_u_u3244) dtb_u_u3250) dtb_u_u3251) dtb_u_u3252) dtb_u_u3255) dtb_u_u3261) in (match dtb_u_u3264 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3266 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3266)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3268) -> ((Obj.magic (((((((((v_goPkgsAt dtb_u_u3241) dtb_u_u3242) dtb_u_u3243) dtb_u_u3244) dtb_u_u3250) dtb_u_u3251) dtb_u_u3252) dtb_u_u3256) ((B_dData_dList.v_append dtb_u_u3254) dtb_u_u3268))) dtb_u_u3261)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u3254) then (let dtb_u_u3269 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u3271 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u3272 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3271))))) else (let dtb_u_u3274 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3254)) in (Obj.repr ((fun (dtb_u_u3275 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3274)))))
  | _ -> failwith "DT: impossible branch"
))
# 1187 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 1561 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt = (fun (dtb_u_u3288 : string) (dtb_u_u3289 : string) (dtb_u_u3290 : string) (dtb_u_u3291 : string) (dtb_u_u3297 : int) (dtb_u_u3298 : bool) (dtb_u_u3299 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3300 : string) -> (Obj.repr ((fun (dtb_u_u3305 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3308 = ((v_elabFullRequested_u_udirect dtb_u_u3290) dtb_u_u3305) in (if dtb_u_u3308 then ((Obj.magic ((((((v_fullCheckExe dtb_u_u3288) dtb_u_u3289) dtb_u_u3290) dtb_u_u3291) dtb_u_u3299) dtb_u_u3300)) dtb_u_u3305) else (let dtb_u_u3316 = ((((((v_summaryClosureMods_u_udirect dtb_u_u3288) dtb_u_u3289) dtb_u_u3290) dtb_u_u3291) dtb_u_u3299) dtb_u_u3305) in (let dtb_u_u3324 = ((v_ifaceAuditRequested_u_udirect dtb_u_u3290) dtb_u_u3305) in (if dtb_u_u3324 then ((Obj.magic (((((((((v_auditCheckExeAt dtb_u_u3288) dtb_u_u3289) dtb_u_u3290) dtb_u_u3291) dtb_u_u3297) dtb_u_u3298) dtb_u_u3299) dtb_u_u3316) dtb_u_u3300)) dtb_u_u3305) else (let dtb_u_u3332 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u3288) dtb_u_u3289) dtb_u_u3290) dtb_u_u3291) dtb_u_u3297) dtb_u_u3298) dtb_u_u3299) dtb_u_u3316) dtb_u_u3300) dtb_u_u3305) in (let dtb_u_u3340 = (((((((v_cleanForWrite_u_udirect dtb_u_u3288) dtb_u_u3290) dtb_u_u3291) dtb_u_u3298) dtb_u_u3299) dtb_u_u3316) dtb_u_u3305) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u3288) dtb_u_u3289) dtb_u_u3290) dtb_u_u3291) dtb_u_u3299) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3316))) dtb_u_u3340) (let dtb_u_u3342 = dtb_u_u3332 in (Obj.repr ((fun (dtb_u_u3343 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3342)))))) dtb_u_u3305))))))))))))
# 1581 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt = (fun (dtb_u_u3344 : string) (dtb_u_u3345 : string) (dtb_u_u3346 : string) (dtb_u_u3347 : string) (dtb_u_u3353 : int) (dtb_u_u3354 : bool) (dtb_u_u3355 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3356 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3357 : string) -> (Obj.repr ((fun (dtb_u_u3362 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3365 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u3344) dtb_u_u3345) dtb_u_u3346) dtb_u_u3347) dtb_u_u3353) dtb_u_u3355) dtb_u_u3356) dtb_u_u3362) in (match dtb_u_u3365 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3366 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u3344) dtb_u_u3346) dtb_u_u3347) dtb_u_u3355) dtb_u_u3357)) dtb_u_u3362))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3367) -> (let dtb_u_u3375 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u3344) dtb_u_u3346) dtb_u_u3347) dtb_u_u3355) dtb_u_u3356) dtb_u_u3362) in (match dtb_u_u3375 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3376) -> (let dtb_u_u3377 = (if dtb_u_u3354 then B_dData_dList.C_List_Nil else dtb_u_u3376) in (let dtb_u_u3378 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount dtb_u_u3355)))) else 0) in (let dtb_u_u3379 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3377)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts dtb_u_u3344) dtb_u_u3346) dtb_u_u3347) dtb_u_u3355) dtb_u_u3357) dtb_u_u3367) dtb_u_u3377)) dtb_u_u3362))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3380 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount dtb_u_u3355)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts dtb_u_u3344) dtb_u_u3346) dtb_u_u3347) dtb_u_u3355) dtb_u_u3357) dtb_u_u3367)) dtb_u_u3362))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1623 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt = (fun (dtb_u_u3381 : string) (dtb_u_u3382 : string) (dtb_u_u3383 : string) (dtb_u_u3384 : string) (dtb_u_u3390 : int) (dtb_u_u3391 : bool) (dtb_u_u3392 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3393 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3394 : string) -> (Obj.repr ((fun (dtb_u_u3399 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3402 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u3381) dtb_u_u3382) dtb_u_u3383) dtb_u_u3384) dtb_u_u3390) dtb_u_u3391) dtb_u_u3392) dtb_u_u3393) dtb_u_u3394) dtb_u_u3399) in (let dtb_u_u3410 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect dtb_u_u3381) dtb_u_u3383) dtb_u_u3384) dtb_u_u3392) dtb_u_u3394) dtb_u_u3399) in (let dtb_u_u3411 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ dtb_u_u3394)) else 0) in (let dtb_u_u3417 = Obj.obj ((let dtb_u_u3420 = ((((v_auditCompare "check") dtb_u_u3394) (v_checkSignatureOf dtb_u_u3402)) (v_checkSignatureOf dtb_u_u3410)) in (Obj.repr ((fun (dtb_u_u3421 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3420))))) in (let dtb_u_u3422 = (dtb_u_u3417 dtb_u_u3399) in (match dtb_u_u3422 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3423) -> (let dtb_u_u3425 = (Base_dDiag.C_Check_ErrC (dtb_u_u3423)) in dtb_u_u3425)
  | Base_dDiag.C_Check_OkC (dtb_u_u3427) -> ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u3381) dtb_u_u3382) dtb_u_u3383) dtb_u_u3384) dtb_u_u3392) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3393))) (let dtb_u_u3429 = dtb_u_u3402 in (Obj.repr ((fun (dtb_u_u3430 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3429)))))) dtb_u_u3399)
  | _ -> failwith "DT: impossible branch"
))))))))))
# 2129 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt = (fun (dtb_u_u3431 : string) (dtb_u_u3432 : string) (dtb_u_u3433 : string) (dtb_u_u3434 : string) (dtb_u_u3440 : int) (dtb_u_u3441 : bool) (dtb_u_u3442 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3443 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3448 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3451 = ((v_elabFullRequested_u_udirect dtb_u_u3433) dtb_u_u3448) in (if dtb_u_u3451 then ((Obj.magic ((((((v_fullCheckLib dtb_u_u3431) dtb_u_u3432) dtb_u_u3433) dtb_u_u3434) dtb_u_u3442) dtb_u_u3443)) dtb_u_u3448) else (let dtb_u_u3459 = ((((((v_summaryClosureMods_u_udirect dtb_u_u3431) dtb_u_u3432) dtb_u_u3433) dtb_u_u3434) dtb_u_u3442) dtb_u_u3448) in (let dtb_u_u3467 = ((v_ifaceAuditRequested_u_udirect dtb_u_u3433) dtb_u_u3448) in (if dtb_u_u3467 then ((Obj.magic (((((((((v_auditCheckLibAt dtb_u_u3431) dtb_u_u3432) dtb_u_u3433) dtb_u_u3434) dtb_u_u3440) dtb_u_u3441) dtb_u_u3442) dtb_u_u3459) dtb_u_u3443)) dtb_u_u3448) else (let dtb_u_u3475 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u3431) dtb_u_u3432) dtb_u_u3433) dtb_u_u3434) dtb_u_u3440) dtb_u_u3441) dtb_u_u3442) dtb_u_u3459) dtb_u_u3443) dtb_u_u3448) in (let dtb_u_u3483 = (((((((v_cleanForWrite_u_udirect dtb_u_u3431) dtb_u_u3433) dtb_u_u3434) dtb_u_u3441) dtb_u_u3442) dtb_u_u3459) dtb_u_u3448) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u3431) dtb_u_u3432) dtb_u_u3433) dtb_u_u3434) dtb_u_u3442) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3459))) dtb_u_u3483) (let dtb_u_u3485 = dtb_u_u3475 in (Obj.repr ((fun (dtb_u_u3486 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3485)))))) dtb_u_u3448))))))))))))
# 2147 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt = (fun (dtb_u_u3487 : string) (dtb_u_u3488 : string) (dtb_u_u3489 : string) (dtb_u_u3490 : string) (dtb_u_u3496 : int) (dtb_u_u3497 : bool) (dtb_u_u3498 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3499 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3500 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3505 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3508 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u3487) dtb_u_u3488) dtb_u_u3489) dtb_u_u3490) dtb_u_u3496) dtb_u_u3498) dtb_u_u3499) dtb_u_u3505) in (match dtb_u_u3508 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3509 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u3487) dtb_u_u3489) dtb_u_u3490) dtb_u_u3498) dtb_u_u3500)) dtb_u_u3505))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3510) -> (let dtb_u_u3518 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u3487) dtb_u_u3489) dtb_u_u3490) dtb_u_u3498) dtb_u_u3499) dtb_u_u3505) in (match dtb_u_u3518 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3519) -> (let dtb_u_u3520 = (if dtb_u_u3497 then B_dData_dList.C_List_Nil else dtb_u_u3519) in (let dtb_u_u3521 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount dtb_u_u3498)))) else 0) in (let dtb_u_u3522 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3520)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts dtb_u_u3487) dtb_u_u3489) dtb_u_u3490) dtb_u_u3498) dtb_u_u3500) dtb_u_u3510) dtb_u_u3520)) dtb_u_u3505))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3523 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount dtb_u_u3498)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts dtb_u_u3487) dtb_u_u3489) dtb_u_u3490) dtb_u_u3498) dtb_u_u3500) dtb_u_u3510)) dtb_u_u3505))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 2186 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt = (fun (dtb_u_u3524 : string) (dtb_u_u3525 : string) (dtb_u_u3526 : string) (dtb_u_u3527 : string) (dtb_u_u3533 : int) (dtb_u_u3534 : bool) (dtb_u_u3535 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3536 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3537 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3542 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3545 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u3524) dtb_u_u3525) dtb_u_u3526) dtb_u_u3527) dtb_u_u3533) dtb_u_u3534) dtb_u_u3535) dtb_u_u3536) dtb_u_u3537) dtb_u_u3542) in (let dtb_u_u3553 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect dtb_u_u3524) dtb_u_u3526) dtb_u_u3527) dtb_u_u3535) dtb_u_u3537) dtb_u_u3542) in (let dtb_u_u3554 = (v_joinLines dtb_u_u3537) in (let dtb_u_u3555 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u3554)) else 0) in (let dtb_u_u3561 = Obj.obj ((let dtb_u_u3564 = ((((v_auditCompare "check-lib") dtb_u_u3554) (v_checkSignatureOf dtb_u_u3545)) (v_checkSignatureOf dtb_u_u3553)) in (Obj.repr ((fun (dtb_u_u3565 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3564))))) in (let dtb_u_u3566 = (dtb_u_u3561 dtb_u_u3542) in (match dtb_u_u3566 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3567) -> (let dtb_u_u3569 = (Base_dDiag.C_Check_ErrC (dtb_u_u3567)) in dtb_u_u3569)
  | Base_dDiag.C_Check_OkC (dtb_u_u3571) -> ((Obj.magic ((((((v_checkAndShadow dtb_u_u3524) dtb_u_u3525) dtb_u_u3526) dtb_u_u3527) dtb_u_u3535) (let dtb_u_u3573 = dtb_u_u3545 in (Obj.repr ((fun (dtb_u_u3574 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3573)))))) dtb_u_u3542)
  | _ -> failwith "DT: impossible branch"
)))))))))))
# 71 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (release : bool) (wantWarnings : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u3048 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u3056 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u3056 then (let dtb_u_u3064 = (((((((((v_checkUncachedExeAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u3048) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (let dtb_u_u3065 = dtb_u_u3064 in (match dtb_u_u3065 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3066) -> (match dtb_u_u3066 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3067; B_dData_dPair.f_Pair_second = dtb_u_u3068 } -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3070 = (Base_dDiag.C_Check_OkC (dtb_u_u3067)) in dtb_u_u3070)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3072) -> (let dtb_u_u3080 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u3081 = ((v_allNamesIn dtb_u_u3072) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u3068)) in (if (if (B_dData_dBool.v_not dtb_u_u3080) then dtb_u_u3081 else false) then (let dtb_u_u3082 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3072)))) else 0) in (let dtb_u_u3084 = (Base_dDiag.C_Check_OkC (dtb_u_u3067)) in dtb_u_u3084)) else (let dtb_u_u3093 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) false) dtb_u_u3048) dtb_u_u3072) _u_ueffTok) in (let dtb_u_u3094 = dtb_u_u3093 in (match dtb_u_u3094 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3095) -> (match dtb_u_u3095 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3096; B_dData_dPair.f_Pair_second = dtb_u_u3097 } -> (let dtb_u_u3099 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u3067) dtb_u_u3096))) in dtb_u_u3099)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3101) -> (let dtb_u_u3103 = (Base_dDiag.C_Check_ErrC (dtb_u_u3101)) in dtb_u_u3103)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3105) -> (let dtb_u_u3107 = (Base_dDiag.C_Check_ErrC (dtb_u_u3105)) in dtb_u_u3107)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3110 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u3110)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3112) -> (let dtb_u_u3120 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u3048) dtb_u_u3112) _u_ueffTok) in (let dtb_u_u3121 = dtb_u_u3120 in (match dtb_u_u3121 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3122) -> (match dtb_u_u3122 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3123; B_dData_dPair.f_Pair_second = dtb_u_u3124 } -> (let dtb_u_u3126 = (Base_dDiag.C_Check_OkC (dtb_u_u3123)) in dtb_u_u3126)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3128) -> (let dtb_u_u3130 = (Base_dDiag.C_Check_ErrC (dtb_u_u3128)) in dtb_u_u3130)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 1044 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3145 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3145)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3147) -> (let dtb_u_u3155 = ((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3155 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3156 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u3158 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3158))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3160) -> (let dtb_u_u3162 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u3160))) in dtb_u_u3162)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 1108 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u3177 = false in dtb_u_u3177) else (match ((v_findDepPackage p) (v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3180 = false in dtb_u_u3180)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3182) -> (let dtb_u_u3183 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u3191 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u3199 = (((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) (fuel - 1)) false) false) dtb_u_u3182) _u_ueffTok) in (let dtb_u_u3201 = (match dtb_u_u3199 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3203) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u3204) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u3201))))
  | _ -> failwith "DT: impossible branch"
)))
# 1126 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u3225 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u3225 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3226) -> (let dtb_u_u3228 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3226)) in dtb_u_u3228)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3237 = ((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u3237 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u3239 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3239)))
  | _ -> failwith "DT: impossible branch"
)))
# 1146 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : int) (mc1 : Frontend_dPackages_dPkg.t_PackageContext) (mc2 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u3255, dtb_u_u3256) -> (let dtb_u_u3264 = (((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u3255) _u_ueffTok) in (match dtb_u_u3264 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3266 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3266)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3268) -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u3256) ((B_dData_dList.v_append mc4) dtb_u_u3268))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc4) then (let dtb_u_u3269 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u3271 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3271)) else (let dtb_u_u3274 = (B_dData_dMaybe.C_Maybe_Just (mc4)) in dtb_u_u3274))
  | _ -> failwith "DT: impossible branch"
))
# 1187 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 1561 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u3308 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3308 then ((Obj.magic ((((((v_fullCheckExe nFs) nClock) nEnv) nProcess) ctx) entry)) _u_ueffTok) else (let dtb_u_u3316 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3324 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3324 then ((Obj.magic (((((((((v_auditCheckExeAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3316) entry)) _u_ueffTok) else (let dtb_u_u3332 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3316) entry) _u_ueffTok) in (let dtb_u_u3340 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u3316) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3316))) dtb_u_u3340) (let dtb_u_u3342 = dtb_u_u3332 in (Obj.repr ((fun (dtb_u_u3343 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3342)))))) _u_ueffTok)))))))))
# 1581 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u3365 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3365 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3366 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3367) -> (let dtb_u_u3375 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u3375 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3376) -> (let dtb_u_u3377 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u3376) in (let dtb_u_u3378 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount ctx)))) else 0) in (let dtb_u_u3379 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3377)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u3367) dtb_u_u3377)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3380 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u3367)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1623 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u3402 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) entry) _u_ueffTok) in (let dtb_u_u3410 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u3411 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ entry)) else 0) in (let dtb_u_u3417 = Obj.obj ((let dtb_u_u3420 = ((((v_auditCompare "check") entry) (v_checkSignatureOf dtb_u_u3402)) (v_checkSignatureOf dtb_u_u3410)) in (Obj.repr ((fun (dtb_u_u3421 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3420))))) in (let dtb_u_u3422 = (dtb_u_u3417 _u_ueffTok) in (match dtb_u_u3422 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3423) -> (let dtb_u_u3425 = (Base_dDiag.C_Check_ErrC (dtb_u_u3423)) in dtb_u_u3425)
  | Base_dDiag.C_Check_OkC (dtb_u_u3427) -> ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) (let dtb_u_u3429 = dtb_u_u3402 in (Obj.repr ((fun (dtb_u_u3430 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3429)))))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))
# 2129 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3451 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3451 then ((Obj.magic ((((((v_fullCheckLib nFs) nClock) nEnv) nProcess) ctx) names)) _u_ueffTok) else (let dtb_u_u3459 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3467 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3467 then ((Obj.magic (((((((((v_auditCheckLibAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3459) names)) _u_ueffTok) else (let dtb_u_u3475 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3459) names) _u_ueffTok) in (let dtb_u_u3483 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u3459) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3459))) dtb_u_u3483) (let dtb_u_u3485 = dtb_u_u3475 in (Obj.repr ((fun (dtb_u_u3486 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3485)))))) _u_ueffTok)))))))))
# 2147 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3508 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3508 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3509 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3510) -> (let dtb_u_u3518 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u3518 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3519) -> (let dtb_u_u3520 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u3519) in (let dtb_u_u3521 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount ctx)))) else 0) in (let dtb_u_u3522 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3520)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts nFs) nEnv) nProcess) ctx) names) dtb_u_u3510) dtb_u_u3520)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3523 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts nFs) nEnv) nProcess) ctx) names) dtb_u_u3510)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 2186 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3545 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) names) _u_ueffTok) in (let dtb_u_u3553 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) names) _u_ueffTok) in (let dtb_u_u3554 = (v_joinLines names) in (let dtb_u_u3555 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u3554)) else 0) in (let dtb_u_u3561 = Obj.obj ((let dtb_u_u3564 = ((((v_auditCompare "check-lib") dtb_u_u3554) (v_checkSignatureOf dtb_u_u3545)) (v_checkSignatureOf dtb_u_u3553)) in (Obj.repr ((fun (dtb_u_u3565 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3564))))) in (let dtb_u_u3566 = (dtb_u_u3561 _u_ueffTok) in (match dtb_u_u3566 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3567) -> (let dtb_u_u3569 = (Base_dDiag.C_Check_ErrC (dtb_u_u3567)) in dtb_u_u3569)
  | Base_dDiag.C_Check_OkC (dtb_u_u3571) -> ((Obj.magic ((((((v_checkAndShadow nFs) nClock) nEnv) nProcess) ctx) (let dtb_u_u3573 = dtb_u_u3545 in (Obj.repr ((fun (dtb_u_u3574 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3573)))))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))))

# 67 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun nFs nClock nEnv nProcess -> (((((v_checkPackageAt nFs) nClock) nEnv) nProcess) 64))

# 67 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueta6 _u_ueffTok -> ((Obj.magic (((((((v_checkPackage _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5) _u_ueta6)) _u_ueffTok))

# 1041 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun nFs nClock nEnv nProcess -> (((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) 64))

# 1041 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueffTok -> ((Obj.magic ((((((v_depIfacesOfWith _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5)) _u_ueffTok))

# 1033 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf = (fun (dtb_u_u3593 : string) (dtb_u_u3594 : string) (dtb_u_u3595 : string) (dtb_u_u3596 : string) (dtb_u_u3602 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3607 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3610 = ((((((v_ifaceModsEff_u_udirect dtb_u_u3593) dtb_u_u3594) dtb_u_u3595) dtb_u_u3596) dtb_u_u3602) dtb_u_u3607) in ((Obj.magic ((((((v_depIfacesOfWith dtb_u_u3593) dtb_u_u3594) dtb_u_u3595) dtb_u_u3596) dtb_u_u3602) dtb_u_u3610)) dtb_u_u3607))))))

# 1033 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3610 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_depIfacesOfWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3610)) _u_ueffTok)))

# 1192 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForCheck = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx))

# 1192 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForCheck_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> ((Obj.magic (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok))

# 1276 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool = (fun (dtb_u_u3621 : string) (dtb_u_u3622 : string) (dtb_u_u3623 : string) (dtb_u_u3624 : string) (dtb_u_u3630 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3635 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3638 = ((v_toolEnabled_u_udirect dtb_u_u3623) dtb_u_u3635) in (if dtb_u_u3638 then ((Obj.magic (((((v_depIfacesOf dtb_u_u3621) dtb_u_u3622) dtb_u_u3623) dtb_u_u3624) dtb_u_u3630)) dtb_u_u3635) else (let dtb_u_u3640 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3640)))))))

# 1276 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3638 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3638 then ((Obj.magic (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok) else (let dtb_u_u3640 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3640))))

# 2205 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u3642 : string) (dtb_u_u3643 : string) (dtb_u_u3644 : string) (dtb_u_u3645 : string) (dtb_u_u3651 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3656 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3659 = ((((((v_ifaceModsEff_u_udirect dtb_u_u3642) dtb_u_u3643) dtb_u_u3644) dtb_u_u3645) dtb_u_u3651) dtb_u_u3656) in (let dtb_u_u3667 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u3642) dtb_u_u3643) dtb_u_u3644) dtb_u_u3645) dtb_u_u3651) dtb_u_u3659) dtb_u_u3656) in (let dtb_u_u3669 = { f_SplitInputs_siClosure = dtb_u_u3659; f_SplitInputs_siDepIfaces = dtb_u_u3667 } in dtb_u_u3669)))))))

# 2205 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3659 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3667 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3659) _u_ueffTok) in (let dtb_u_u3669 = { f_SplitInputs_siClosure = dtb_u_u3659; f_SplitInputs_siDepIfaces = dtb_u_u3667 } in dtb_u_u3669))))

# 149 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u3671 : string) (dtb_u_u3672 : string) (dtb_u_u3673 : string) (dtb_u_u3674 : string) (dtb_u_u3675 : string) (dtb_u_u3682 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3683 : string) (dtb_u_u3684 : bool) (dtb_u_u3685 : string) -> (Obj.repr ((fun (dtb_u_u3690 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3693 = ((((((v_splitInputsOf_u_udirect dtb_u_u3671) dtb_u_u3673) dtb_u_u3674) dtb_u_u3675) dtb_u_u3682) dtb_u_u3690) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u3671) dtb_u_u3672) dtb_u_u3673) dtb_u_u3674) dtb_u_u3675) dtb_u_u3693) dtb_u_u3682) dtb_u_u3683) dtb_u_u3684) dtb_u_u3685)) dtb_u_u3690))))))

# 149 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u3693 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u3693) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 1307 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepIfaces = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__610; f_ToolContext_tcDepHashes = dtb__611; f_ToolContext_tcNeeded = dtb__612; f_ToolContext_tcOwnNames = dtb__613; f_ToolContext_tcStats = dtb__614 } -> dtb__610
  | _ -> failwith "DT: impossible branch"
))

# 1308 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepHashes = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__615; f_ToolContext_tcDepHashes = dtb__616; f_ToolContext_tcNeeded = dtb__617; f_ToolContext_tcOwnNames = dtb__618; f_ToolContext_tcStats = dtb__619 } -> dtb__616
  | _ -> failwith "DT: impossible branch"
))

# 1309 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcNeeded = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__620; f_ToolContext_tcDepHashes = dtb__621; f_ToolContext_tcNeeded = dtb__622; f_ToolContext_tcOwnNames = dtb__623; f_ToolContext_tcStats = dtb__624 } -> dtb__622
  | _ -> failwith "DT: impossible branch"
))

# 1312 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcOwnNames = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__625; f_ToolContext_tcDepHashes = dtb__626; f_ToolContext_tcNeeded = dtb__627; f_ToolContext_tcOwnNames = dtb__628; f_ToolContext_tcStats = dtb__629 } -> dtb__628
  | _ -> failwith "DT: impossible branch"
))

# 1313 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcStats = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__630; f_ToolContext_tcDepHashes = dtb__631; f_ToolContext_tcNeeded = dtb__632; f_ToolContext_tcOwnNames = dtb__633; f_ToolContext_tcStats = dtb__634 } -> dtb__634
  | _ -> failwith "DT: impossible branch"
))

# 2201 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__635; f_SplitInputs_siDepIfaces = dtb__636 } -> dtb__635
  | _ -> failwith "DT: impossible branch"
))

# 2202 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__637; f_SplitInputs_siDepIfaces = dtb__638 } -> dtb__638
  | _ -> failwith "DT: impossible branch"
))
