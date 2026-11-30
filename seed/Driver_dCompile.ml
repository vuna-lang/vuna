open Vuna_runtime
type t_ScanMode = C_ScanMode_ScanDigest | C_ScanMode_ScanImports
and t_ToolContext = { f_ToolContext_tcDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List; f_ToolContext_tcDepHashes : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_ToolContext_tcNeeded : string B_dData_dList.t_List; f_ToolContext_tcOwnNames : string B_dData_dList.t_List; f_ToolContext_tcStats : Driver_dIface.t_SourceInfo B_dData_dList.t_List }
and t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosure.t_ClosureMod B_dData_dList.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe }

# 129 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ensureDirPathFuel = (fun (dtb_u_u1 : string) (dtb_u_u2 : string) (dtb_u_u6 : int) (dtb_u_u7 : string) -> (if (dtb_u_u6 <= 0) then (let dtb_u_u9 = 0 in (Obj.repr ((fun (dtb_u_u10 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u9)))) else (if (if (if (dtb_u_u7 = "") then true else (dtb_u_u7 = ".")) then true else (dtb_u_u7 = "/")) then (let dtb_u_u12 = 0 in (Obj.repr ((fun (dtb_u_u13 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u12)))) else (Obj.repr ((fun (dtb_u_u18 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u21 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1) dtb_u_u7) dtb_u_u18) in (if dtb_u_u21 then (let dtb_u_u23 = 0 in dtb_u_u23) else (let dtb_u_u32 = (((((v_ensureDirPathFuel_u_udirect dtb_u_u1) dtb_u_u2) (dtb_u_u6 - 1)) (Base_dSource.v_parentOfPath dtb_u_u7)) dtb_u_u18) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u1) dtb_u_u7)) dtb_u_u18))))))))))
# 129 "Vuna/Compiler/Driver/Compile.vuna"
and v_ensureDirPathFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u9 = 0 in dtb_u_u9) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u12 = 0 in dtb_u_u12) else (let dtb_u_u21 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u21 then (let dtb_u_u23 = 0 in dtb_u_u23) else (let dtb_u_u32 = (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) (fuel - 1)) (Base_dSource.v_parentOfPath path)) _u_ueffTok) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))

# 126 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_ensureDirPathFuel nFs) nProcess) 256) path))

# 126 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> ((Obj.magic ((((v_ensureDirPathFuel nFs) nProcess) 256) path)) _u_ueffTok))

# 168 "Vuna/Compiler/Driver/Compile.vuna"
let v_modHashPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = (m).Loader_dClosure.f_ClosureMod_cmAddr })

# 181 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__4)
  | _ -> failwith "DT: impossible branch"
))

# 181 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u55) -> ((Obj.magic ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u55)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u56 : string) (dtb_u_u59 : string) (dtb_u_u60 : string) -> (Obj.repr ((fun (dtb_u_u65 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if (dtb_u_u76 = dtb_u_u60) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65)))))))

# 249 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u76 = content) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))))

# 290 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u85 : string) (dtb_u_u86 : string) -> (let dtb_u_u87 = (dtb_u_u85 ^ "/ffi") in (Obj.repr ((fun (dtb_u_u92 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u80) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 dtb_u_u92) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect dtb_u_u80) dtb_u_u81) (dtb_u_u86 ^ "/ffi")) dtb_u_u92) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u80) (String.concat "" [dtb_u_u87; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u80) (String.concat "" [dtb_u_u86; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) dtb_u_u92) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147))))))))))

# 290 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u87 = (ctxDir ^ "/ffi") in (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 _u_ueffTok) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u87; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) (String.concat "" [outDir; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) _u_ueffTok) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147)))))))

# 324 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaSchema = 2

# 327 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaFileName = "build-meta.json"

# 331 "Vuna/Compiler/Driver/Compile.vuna"
let v_textHash = (fun (s : string) -> (Base_dHash.v_contentKey s))

# 337 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilerFingerprint = (fun (nFs : string) (nEnv : string) -> ((Loader_dFingerprint.v_compilerFingerprintEff nFs) nEnv))

# 337 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilerFingerprint_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> ((Obj.magic ((Loader_dFingerprint.v_compilerFingerprintEff nFs) nEnv)) _u_ueffTok))

# 342 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectVunaMeta = (fun (nFs : string) (dir : string) -> ((((Base_dWalk.v_collectFilesEff nFs) Frontend_dPackages_dSource.v_skipSourceDir) (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))) dir))

# 342 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectVunaMeta_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> ((Obj.magic ((((Base_dWalk.v_collectFilesEff nFs) Frontend_dPackages_dSource.v_skipSourceDir) (fun (dtb_u_u159 : string) -> ((B_dData_dString.v_endsWith ".vuna") dtb_u_u159))) dir)) _u_ueffTok))

# 345 "Vuna/Compiler/Driver/Compile.vuna"
let v_dropPrefixMeta = (fun (prefix : string) (s : string) -> (if ((B_dData_dString.v_startsWith prefix) s) then (((B_dData_dString.v_substring (B_dData_dString.v_byteLength prefix)) (bi_natSub (B_dData_dString.v_byteLength s) (B_dData_dString.v_byteLength prefix))) s) else s))

# 355 "Vuna/Compiler/Driver/Compile.vuna"
let v_slashToDot = (fun (c : int) -> (if (c = 47) then 46 else c))

# 352 "Vuna/Compiler/Driver/Compile.vuna"
let v_slashesToDots = (fun (s : string) -> (B_dData_dList.dtp_pack ((B_dData_dList.v_map v_slashToDot) (B_dData_dList.dtp_unpack s))))

# 358 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleNameOfPath = (fun (rootPath : string) (path : string) -> (let rel0 = ((v_dropPrefixMeta (rootPath ^ "/")) path) in (let rel = (if ((B_dData_dString.v_endsWith ".vuna") rel0) then (((B_dData_dString.v_substring 0) (bi_natSub (B_dData_dString.v_byteLength rel0) 5)) rel0) else rel0) in (v_slashesToDots rel))))

# 373 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = (m).Loader_dClosure.f_ClosureMod_cmKey })

# 382 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_closureHashOf = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> (match dtb__21 with
  | { B_dData_dPair.f_Pair_first = dtb__23; B_dData_dPair.f_Pair_second = dtb__24 } -> ((v_closureHashOf dtb__22) ((mc1 * 1000003) + dtb__24))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 387 "Vuna/Compiler/Driver/Compile.vuna"
let v_entrySource = (fun (dtb_u_u175 : string) (dtb_u_u178 : string) -> (Obj.repr ((fun (dtb_u_u183 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u186 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u175) dtb_u_u178) dtb_u_u183) in (let dtb_u_u188 = { B_dData_dPair.f_Pair_first = "<entry>"; B_dData_dPair.f_Pair_second = (v_textHash dtb_u_u186) } in dtb_u_u188))))))

# 387 "Vuna/Compiler/Driver/Compile.vuna"
let v_entrySource_u_udirect = (fun (nFs : string) (entry : string) _u_ueffTok -> (let dtb_u_u186 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u188 = { B_dData_dPair.f_Pair_first = "<entry>"; B_dData_dPair.f_Pair_second = (v_textHash dtb_u_u186) } in dtb_u_u188)))

# 394 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownRootsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> ((B_dData_dList.v_filter (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((Frontend_dPackages_dPkg.v_rootName r) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))) (Frontend_dPackages_dPkg.v_contextRoots ctx)))

# 427 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilerClosureModule = "Vuna.Compiler.Loader.Fingerprint"

# 453 "Vuna/Compiler/Driver/Compile.vuna"
let v_manifestIdentityOf = (fun (dtb_u_u192 : string) (dtb_u_u195 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u196 : int) -> (let dtb_u_u197 = ((Frontend_dPackages_dPkg.v_rootDir dtb_u_u195) ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u202 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u205 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u192) dtb_u_u197) dtb_u_u202) in (let dtb_u_u211 = Obj.obj ((if dtb_u_u205 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u192) dtb_u_u197) else (let dtb_u_u214 = "" in (Obj.repr ((fun (dtb_u_u215 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u214)))))) in (let dtb_u_u216 = (dtb_u_u211 dtb_u_u202) in (let dtb_u_u218 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName dtb_u_u195); B_dData_dPair.f_Pair_second = (String.concat "" ["manifest:"; (string_of_int (v_textHash dtb_u_u216)); ":"; (string_of_int dtb_u_u196)]) } in dtb_u_u218)))))))))

# 453 "Vuna/Compiler/Driver/Compile.vuna"
let v_manifestIdentityOf_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) (h : int) _u_ueffTok -> (let dtb_u_u197 = ((Frontend_dPackages_dPkg.v_rootDir root) ^ "/vuna.toml") in (let dtb_u_u205 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u197) _u_ueffTok) in (let dtb_u_u211 = Obj.obj ((if dtb_u_u205 then ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u197) else (let dtb_u_u214 = "" in (Obj.repr ((fun (dtb_u_u215 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u214)))))) in (let dtb_u_u216 = (dtb_u_u211 _u_ueffTok) in (let dtb_u_u218 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName root); B_dData_dPair.f_Pair_second = (String.concat "" ["manifest:"; (string_of_int (v_textHash dtb_u_u216)); ":"; (string_of_int h)]) } in dtb_u_u218))))))

# 481 "Vuna/Compiler/Driver/Compile.vuna"
let v_pairText = (fun (p : (string, string) B_dData_dPair.t_Pair) -> (String.concat "" [(B_dData_dPair.v_firstOf p); "="; (B_dData_dPair.v_secondOf p)]))

# 478 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIdentitiesHash = (fun (pairs : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("dep-identities", ((B_dData_dList.v_map v_pairText) pairs)))))

# 484 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaPairText = (fun (mc0 : (string, int) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__31; B_dData_dPair.f_Pair_second = dtb__32 } -> (String.concat "" ["{\"name\":\""; dtb__31; "\",\"hash\":"; (string_of_int dtb__32); "}"])
  | _ -> failwith "DT: impossible branch"
))

# 487 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinJsonList = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (match dtb__34 with
  | B_dData_dList.C_List_Nil -> dtb__33
  | _ -> (String.concat "" [dtb__33; ","; (v_joinJsonList dtb__34)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 508 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaPathOf = (fun (outDir : string) -> (String.concat "" [outDir; "/"; v_metaFileName]))

# 537 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u229 : string) (dtb_u_u232 : string) (dtb_u_u233 : string) (dtb_u_u234 : string) -> (Obj.repr ((fun (dtb_u_u239 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u242 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u229) dtb_u_u232) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (dtb_u_u233, B_dData_dList.C_List_Nil))))))) dtb_u_u239) in (let dtb_u_u244 = (if (dtb_u_u242 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; dtb_u_u234; ": sh build.sh "; dtb_u_u233; " failed in "; dtb_u_u232; " (exit "; (string_of_int dtb_u_u242); ")"]))) in dtb_u_u244))))))

# 537 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u242 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dir) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (out, B_dData_dList.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u244 = (if (dtb_u_u242 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u242); ")"]))) in dtb_u_u244)))

# 553 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceObjectCodec = "module-iface 6"

# 561 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("pkg", (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))))))

# 581 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextImplicitPrelude = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb__37)
  | _ -> failwith "DT: impossible branch"
))

# 587 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgPreludePair = (fun (entry : Loader_dClosure.t_ClosurePkg) -> { B_dData_dPair.f_Pair_first = (entry).Loader_dClosure.f_ClosurePkg_peName; B_dData_dPair.f_Pair_second = (entry).Loader_dClosure.f_ClosurePkg_peImplicitPrelude })

# 590 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findClosurePkg = (fun (mc0 : string) (mc1 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (if ((dtb__38).Loader_dClosure.f_ClosurePkg_peName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__38)) else ((v_findClosurePkg mc0) dtb__39))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 594 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findClosureMod = (fun (mc0 : string) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (if ((dtb__40).Loader_dClosure.f_ClosureMod_cmName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__40)) else ((v_findClosureMod mc0) dtb__41))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vuna/Compiler/Driver/Compile.vuna"
let v_digestPkgFor = (fun (r : Frontend_dPackages_dPkg.t_Root) -> { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName r); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir r); Loader_dClosure.f_ClosurePkg_peKey = ""; Loader_dClosure.f_ClosurePkg_peEnv = ""; Loader_dClosure.f_ClosurePkg_peImplicitPrelude = true })

# 631 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanModEff = (fun (dtb_u_u259 : string) (dtb_u_u262 : t_ScanMode) (dtb_u_u263 : Loader_dClosure.t_ClosurePkg) (dtb_u_u264 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u265 : string) -> (Obj.repr ((fun (dtb_u_u270 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u273 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u259) dtb_u_u265) dtb_u_u270) in (let dtb_u_u274 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir dtb_u_u264)) dtb_u_u265) in (let dtb_u_u275 = (Base_dHash.v_contentAddress dtb_u_u273) in (let dtb_u_u276 = (v_textHash dtb_u_u273) in (match dtb_u_u262 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u278 = { Loader_dClosure.f_ClosureMod_cmPkg = (dtb_u_u263).Loader_dClosure.f_ClosurePkg_peName; Loader_dClosure.f_ClosureMod_cmPkgKey = (dtb_u_u263).Loader_dClosure.f_ClosurePkg_peKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (dtb_u_u263).Loader_dClosure.f_ClosurePkg_peEnv; Loader_dClosure.f_ClosureMod_cmName = dtb_u_u274; Loader_dClosure.f_ClosureMod_cmPath = dtb_u_u265; Loader_dClosure.f_ClosureMod_cmSrc = dtb_u_u275; Loader_dClosure.f_ClosureMod_cmKey = dtb_u_u276; Loader_dClosure.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosure.f_ClosureMod_cmAddr = "" } in dtb_u_u278)
  | C_ScanMode_ScanImports -> (let dtb_u_u287 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect dtb_u_u259) dtb_u_u265) dtb_u_u273) dtb_u_u270) in (let dtb_u_u288 = (match dtb_u_u287 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u292) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiag.C_Check_OkC (dtb_u_u293) -> (let dtb_u_u294 = ((Loader_dAddr.v_headerOfSource "") (B_dData_dPair.v_firstOf dtb_u_u293)) in (dtb_u_u294).Loader_dAddr.f_ModHeader_mhImports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u290 = { Loader_dClosure.f_ClosureMod_cmPkg = (dtb_u_u263).Loader_dClosure.f_ClosurePkg_peName; Loader_dClosure.f_ClosureMod_cmPkgKey = (dtb_u_u263).Loader_dClosure.f_ClosurePkg_peKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (dtb_u_u263).Loader_dClosure.f_ClosurePkg_peEnv; Loader_dClosure.f_ClosureMod_cmName = dtb_u_u274; Loader_dClosure.f_ClosureMod_cmPath = dtb_u_u265; Loader_dClosure.f_ClosureMod_cmSrc = dtb_u_u275; Loader_dClosure.f_ClosureMod_cmKey = dtb_u_u276; Loader_dClosure.f_ClosureMod_cmImports = dtb_u_u288; Loader_dClosure.f_ClosureMod_cmAddr = "" } in dtb_u_u290)))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 631 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanModEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosure.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (p : string) _u_ueffTok -> (let dtb_u_u273 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) p) _u_ueffTok) in (let dtb_u_u274 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir root)) p) in (let dtb_u_u275 = (Base_dHash.v_contentAddress dtb_u_u273) in (let dtb_u_u276 = (v_textHash dtb_u_u273) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u278 = { Loader_dClosure.f_ClosureMod_cmPkg = (pe).Loader_dClosure.f_ClosurePkg_peName; Loader_dClosure.f_ClosureMod_cmPkgKey = (pe).Loader_dClosure.f_ClosurePkg_peKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosure.f_ClosurePkg_peEnv; Loader_dClosure.f_ClosureMod_cmName = dtb_u_u274; Loader_dClosure.f_ClosureMod_cmPath = p; Loader_dClosure.f_ClosureMod_cmSrc = dtb_u_u275; Loader_dClosure.f_ClosureMod_cmKey = dtb_u_u276; Loader_dClosure.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosure.f_ClosureMod_cmAddr = "" } in dtb_u_u278)
  | C_ScanMode_ScanImports -> (let dtb_u_u287 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect nFs) p) dtb_u_u273) _u_ueffTok) in (let dtb_u_u288 = (match dtb_u_u287 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u292) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiag.C_Check_OkC (dtb_u_u293) -> (let dtb_u_u294 = ((Loader_dAddr.v_headerOfSource "") (B_dData_dPair.v_firstOf dtb_u_u293)) in (dtb_u_u294).Loader_dAddr.f_ModHeader_mhImports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u290 = { Loader_dClosure.f_ClosureMod_cmPkg = (pe).Loader_dClosure.f_ClosurePkg_peName; Loader_dClosure.f_ClosureMod_cmPkgKey = (pe).Loader_dClosure.f_ClosurePkg_peKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosure.f_ClosurePkg_peEnv; Loader_dClosure.f_ClosureMod_cmName = dtb_u_u274; Loader_dClosure.f_ClosureMod_cmPath = p; Loader_dClosure.f_ClosureMod_cmSrc = dtb_u_u275; Loader_dClosure.f_ClosureMod_cmKey = dtb_u_u276; Loader_dClosure.f_ClosureMod_cmImports = dtb_u_u288; Loader_dClosure.f_ClosureMod_cmAddr = "" } in dtb_u_u290)))
  | _ -> failwith "DT: impossible branch"
))))))

# 625 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanRootEff = (fun (dtb_u_u295 : string) (dtb_u_u298 : t_ScanMode) (dtb_u_u299 : Loader_dClosure.t_ClosurePkg) (dtb_u_u300 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u301 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u306 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u309 = (((v_collectVunaMeta_u_udirect dtb_u_u295) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u300)) dtb_u_u306) in ((Obj.magic ((Base_dWalk.v_mapEff (fun (dtb_u_u310 : string) -> (((((v_scanModEff dtb_u_u295) dtb_u_u298) dtb_u_u299) dtb_u_u300) dtb_u_u310))) dtb_u_u309)) dtb_u_u306))))))

# 625 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanRootEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosure.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (acc : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u309 = (((v_collectVunaMeta_u_udirect nFs) (Frontend_dPackages_dPkg.v_rootDir root)) _u_ueffTok) in ((Obj.magic ((Base_dWalk.v_mapEff (fun (dtb_u_u310 : string) -> (((((v_scanModEff nFs) mode) pe) root) dtb_u_u310))) dtb_u_u309)) _u_ueffTok)))

# 607 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanRootsEff = (fun (dtb_u_u311 : string) (dtb_u_u314 : t_ScanMode) (dtb_u_u315 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u316 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u321 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u329 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u324 : Frontend_dPackages_dPkg.t_Root) -> (match dtb_u_u314 with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff dtb_u_u311) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u324)) dtb_u_u324) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u324)) dtb_u_u316) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u326 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u327 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u326)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u328) -> (Obj.magic (((((v_scanRootEff dtb_u_u311) C_ScanMode_ScanImports) dtb_u_u328) dtb_u_u324) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) dtb_u_u315) dtb_u_u321) in (let dtb_u_u331 = ((B_dData_dList.v_concatMap (fun (dtb_u_u333 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u333))) dtb_u_u329) in dtb_u_u331))))))

# 607 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanRootsEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u329 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u324 : Frontend_dPackages_dPkg.t_Root) -> (match mode with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u324)) dtb_u_u324) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u324)) pkgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u326 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u327 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u326)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u328) -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanImports) dtb_u_u328) dtb_u_u324) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) roots) _u_ueffTok) in (let dtb_u_u331 = ((B_dData_dList.v_concatMap (fun (dtb_u_u333 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u333))) dtb_u_u329) in dtb_u_u331)))

# 366 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootSources = (fun (dtb_u_u334 : string) (dtb_u_u337 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u342 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u345 = (((((v_scanRootsEff_u_udirect dtb_u_u334) C_ScanMode_ScanDigest) (B_dData_dList.C_List__x58__x58_ (dtb_u_u337, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) dtb_u_u342) in (let dtb_u_u346 = ((B_dData_dList.v_map v_closurePairOf) dtb_u_u345) in (let dtb_u_u348 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u350 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u351 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u350))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u351))))) dtb_u_u346) in dtb_u_u348)))))))

# 366 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootSources_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u345 = (((((v_scanRootsEff_u_udirect nFs) C_ScanMode_ScanDigest) (B_dData_dList.C_List__x58__x58_ (root, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u346 = ((B_dData_dList.v_map v_closurePairOf) dtb_u_u345) in (let dtb_u_u348 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u350 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u351 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u350))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u351))))) dtb_u_u346) in dtb_u_u348))))

# 376 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootHash = (fun (dtb_u_u352 : string) (dtb_u_u355 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u360 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u363 = (((v_rootSources_u_udirect dtb_u_u352) dtb_u_u355) dtb_u_u360) in (let dtb_u_u365 = ((v_closureHashOf dtb_u_u363) 0) in dtb_u_u365))))))

# 376 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootHash_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u363 = (((v_rootSources_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u365 = ((v_closureHashOf dtb_u_u363) 0) in dtb_u_u365)))

# 397 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextSources = (fun (dtb_u_u367 : string) (dtb_u_u370 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u371 : string) -> (Obj.repr ((fun (dtb_u_u376 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u379 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources dtb_u_u367)) (v_ownRootsOf dtb_u_u370)) dtb_u_u376) in (let dtb_u_u387 = (((v_entrySource_u_udirect dtb_u_u367) dtb_u_u371) dtb_u_u376) in (let dtb_u_u389 = ((B_dData_dList.v_append dtb_u_u379) (B_dData_dList.C_List__x58__x58_ (dtb_u_u387, B_dData_dList.C_List_Nil))) in dtb_u_u389)))))))

# 397 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextSources_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u379 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources nFs)) (v_ownRootsOf ctx)) _u_ueffTok) in (let dtb_u_u387 = (((v_entrySource_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u389 = ((B_dData_dList.v_append dtb_u_u379) (B_dData_dList.C_List__x58__x58_ (dtb_u_u387, B_dData_dList.C_List_Nil))) in dtb_u_u389))))

# 405 "Vuna/Compiler/Driver/Compile.vuna"
let v_dependencyHashes = (fun (dtb_u_u391 : string) (dtb_u_u394 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u394) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u396 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u397 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u396))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u398, dtb_u_u399) -> (Obj.repr ((fun (dtb_u_u404 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u419 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u407 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u412 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u415 = (((v_rootHash_u_udirect dtb_u_u391) dtb_u_u407) dtb_u_u412) in (let dtb_u_u417 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName dtb_u_u407); B_dData_dPair.f_Pair_second = dtb_u_u415 } in dtb_u_u417))))))) dtb_u_u399) dtb_u_u404) in (let dtb_u_u421 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u423 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u424 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u423))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u424))))) dtb_u_u419) in dtb_u_u421)))))
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Compiler/Driver/Compile.vuna"
let v_dependencyHashes_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextRoots ctx) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u396 = B_dData_dList.C_List_Nil in dtb_u_u396)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u398, dtb_u_u399) -> (let dtb_u_u419 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u407 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u412 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u415 = (((v_rootHash_u_udirect nFs) dtb_u_u407) dtb_u_u412) in (let dtb_u_u417 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName dtb_u_u407); B_dData_dPair.f_Pair_second = dtb_u_u415 } in dtb_u_u417))))))) dtb_u_u399) _u_ueffTok) in (let dtb_u_u421 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u423 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u424 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u423))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u424))))) dtb_u_u419) in dtb_u_u421))
  | _ -> failwith "DT: impossible branch"
))

# 464 "Vuna/Compiler/Driver/Compile.vuna"
let v_depRootIdentityEff = (fun (dtb_u_u425 : string) (dtb_u_u426 : string) (dtb_u_u427 : string) (dtb_u_u432 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u437 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u440 = (((v_rootHash_u_udirect dtb_u_u425) dtb_u_u432) dtb_u_u437) in (let dtb_u_u441 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["dep-identity="; (Frontend_dPackages_dPkg.v_rootName dtb_u_u432); " verdict=manifest src="; (string_of_int dtb_u_u440)])) else 0) in ((Obj.magic (((v_manifestIdentityOf dtb_u_u425) dtb_u_u432) dtb_u_u440)) dtb_u_u437)))))))

# 464 "Vuna/Compiler/Driver/Compile.vuna"
let v_depRootIdentityEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u440 = (((v_rootHash_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u441 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["dep-identity="; (Frontend_dPackages_dPkg.v_rootName root); " verdict=manifest src="; (string_of_int dtb_u_u440)])) else 0) in ((Obj.magic (((v_manifestIdentityOf nFs) root) dtb_u_u440)) _u_ueffTok))))

# 472 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIdentitiesEff = (fun (dtb_u_u442 : string) (dtb_u_u443 : string) (dtb_u_u444 : string) (dtb_u_u449 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u449) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u451 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u452 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u451))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u453, dtb_u_u454) -> ((Base_dWalk.v_mapEff (((v_depRootIdentityEff dtb_u_u442) dtb_u_u443) dtb_u_u444)) dtb_u_u454)
  | _ -> failwith "DT: impossible branch"
))

# 472 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIdentitiesEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextRoots ctx) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u451 = B_dData_dList.C_List_Nil in dtb_u_u451)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u453, dtb_u_u454) -> ((Obj.magic ((Base_dWalk.v_mapEff (((v_depRootIdentityEff nFs) nEnv) nProcess)) dtb_u_u454)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 431 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildIdForEff = (fun (dtb_u_u455 : string) (dtb_u_u456 : string) (dtb_u_u457 : string) (dtb_u_u462 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u467 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u470 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources dtb_u_u455)) (v_ownRootsOf dtb_u_u462)) dtb_u_u467) in (if ((B_dData_dList.v_memName v_compilerClosureModule) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb_u_u470)) then (let dtb_u_u478 = (((((v_depIdentitiesEff_u_udirect dtb_u_u455) dtb_u_u456) dtb_u_u457) dtb_u_u462) dtb_u_u467) in (let dtb_u_u480 = ((Loader_dFingerprint.v_compilerIdOf dtb_u_u470) (v_depIdentitiesHash dtb_u_u478)) in dtb_u_u480)) else ((Obj.magic ((Loader_dFingerprint.v_compilerTagEff dtb_u_u455) dtb_u_u456)) dtb_u_u467)))))))

# 431 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildIdForEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u470 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources nFs)) (v_ownRootsOf ctx)) _u_ueffTok) in (if ((B_dData_dList.v_memName v_compilerClosureModule) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb_u_u470)) then (let dtb_u_u478 = (((((v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u480 = ((Loader_dFingerprint.v_compilerIdOf dtb_u_u470) (v_depIdentitiesHash dtb_u_u478)) in dtb_u_u480)) else ((Obj.magic ((Loader_dFingerprint.v_compilerTagEff nFs) nEnv)) _u_ueffTok))))

# 262 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u482 : string) (dtb_u_u483 : string) (dtb_u_u484 : string) (dtb_u_u489 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u490 : string) (dtb_u_u491 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u496 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u499 = ((((v_ensureDirPath_u_udirect dtb_u_u482) dtb_u_u484) dtb_u_u490) dtb_u_u496) in (let dtb_u_u507 = (((((v_buildIdForEff_u_udirect dtb_u_u482) dtb_u_u483) dtb_u_u484) dtb_u_u489) dtb_u_u496) in (let dtb_u_u515 = ((((v_writeFileIfChanged_u_udirect dtb_u_u482) (String.concat "" [dtb_u_u490; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u507 ^ "\n")) dtb_u_u496) in (let dtb_u_u516 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u524 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u482) dtb_u_u490) dtb_u_u491) dtb_u_u496) in (match dtb_u_u524 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u525) -> (let dtb_u_u527 = (Base_dDiag.C_Check_ErrC (dtb_u_u525)) in dtb_u_u527)
  | Base_dDiag.C_Check_OkC (dtb_u_u529) -> (let dtb_u_u530 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u531 = (Driver_dSplit.v_splitGraph dtb_u_u491) in (let dtb_u_u532 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u540 = (((((v_copyFfiFiles_u_udirect dtb_u_u482) dtb_u_u484) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u489)) dtb_u_u490) dtb_u_u496) in (let dtb_u_u548 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u482) (dtb_u_u490 ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u531) dtb_u_u540)) dtb_u_u496) in (let dtb_u_u549 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u551 = (Base_dDiag.C_Check_OkC (dtb_u_u529)) in dtb_u_u551)))))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 262 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u499 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u507 = (((((v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u515 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u507 ^ "\n")) _u_ueffTok) in (let dtb_u_u516 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u524 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u524 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u525) -> (let dtb_u_u527 = (Base_dDiag.C_Check_ErrC (dtb_u_u525)) in dtb_u_u527)
  | Base_dDiag.C_Check_OkC (dtb_u_u529) -> (let dtb_u_u530 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u531 = (Driver_dSplit.v_splitGraph files) in (let dtb_u_u532 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u540 = (((((v_copyFfiFiles_u_udirect nFs) nProcess) (Frontend_dPackages_dPkg.v_contextDir ctx)) outDir) _u_ueffTok) in (let dtb_u_u548 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u531) dtb_u_u540)) _u_ueffTok) in (let dtb_u_u549 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u551 = (Base_dDiag.C_Check_OkC (dtb_u_u529)) in dtb_u_u551)))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 495 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildMetaText = (fun (dtb_u_u553 : string) (dtb_u_u554 : string) (dtb_u_u558 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u559 : string) (dtb_u_u560 : bool) -> (Obj.repr ((fun (dtb_u_u565 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u568 = ((((v_contextSources_u_udirect dtb_u_u553) dtb_u_u558) dtb_u_u559) dtb_u_u565) in (let dtb_u_u576 = (((v_dependencyHashes_u_udirect dtb_u_u553) dtb_u_u558) dtb_u_u565) in (let dtb_u_u584 = (((Loader_dFingerprint.v_cacheTagEff_u_udirect dtb_u_u553) dtb_u_u554) dtb_u_u565) in (let dtb_u_u585 = (v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u558).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u586 = (Base_dSource.v_baseName dtb_u_u559) in (let dtb_u_u587 = (if dtb_u_u560 then "true" else "false") in (let dtb_u_u589 = (String.concat "" ["{\"schema\":"; (string_of_int v_metaSchema); ",\"compiler\":\""; dtb_u_u584; "\",\"package\":\""; (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u558); "\",\"entry\":\""; dtb_u_u586; "\",\"linked\":"; dtb_u_u587; ",\"closure\":"; (string_of_int ((v_closureHashOf dtb_u_u568) 0)); ",\"manifest\":"; (string_of_int dtb_u_u585); ",\"sources\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u568)); "],\"dependencies\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u576)); "]}\n"]) in dtb_u_u589)))))))))))

# 495 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildMetaText_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (linked : bool) _u_ueffTok -> (let dtb_u_u568 = ((((v_contextSources_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u576 = (((v_dependencyHashes_u_udirect nFs) ctx) _u_ueffTok) in (let dtb_u_u584 = (((Loader_dFingerprint.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u585 = (v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u586 = (Base_dSource.v_baseName entry) in (let dtb_u_u587 = (if linked then "true" else "false") in (let dtb_u_u589 = (String.concat "" ["{\"schema\":"; (string_of_int v_metaSchema); ",\"compiler\":\""; dtb_u_u584; "\",\"package\":\""; (Frontend_dPackages_dPkg.v_contextPackageName ctx); "\",\"entry\":\""; dtb_u_u586; "\",\"linked\":"; dtb_u_u587; ",\"closure\":"; (string_of_int ((v_closureHashOf dtb_u_u568) 0)); ",\"manifest\":"; (string_of_int dtb_u_u585); ",\"sources\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u568)); "],\"dependencies\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u576)); "]}\n"]) in dtb_u_u589))))))))

# 511 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeBuildMeta = (fun (dtb_u_u591 : string) (dtb_u_u592 : string) (dtb_u_u596 : string) (dtb_u_u597 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u598 : string) (dtb_u_u599 : bool) -> (Obj.repr ((fun (dtb_u_u604 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u607 = ((((((v_buildMetaText_u_udirect dtb_u_u591) dtb_u_u592) dtb_u_u597) dtb_u_u598) dtb_u_u599) dtb_u_u604) in (let dtb_u_u615 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u591) (v_metaPathOf dtb_u_u596)) dtb_u_u607) dtb_u_u604) in (let dtb_u_u617 = dtb_u_u615 in dtb_u_u617)))))))

# 511 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeBuildMeta_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (linked : bool) _u_ueffTok -> (let dtb_u_u607 = ((((((v_buildMetaText_u_udirect nFs) nEnv) ctx) entry) linked) _u_ueffTok) in (let dtb_u_u615 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (v_metaPathOf outDir)) dtb_u_u607) _u_ueffTok) in (let dtb_u_u617 = dtb_u_u615 in dtb_u_u617))))

# 519 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaUpToDate = (fun (dtb_u_u619 : string) (dtb_u_u620 : string) (dtb_u_u624 : string) (dtb_u_u625 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u626 : string) (dtb_u_u627 : string) -> (let dtb_u_u628 = (v_metaPathOf dtb_u_u624) in (Obj.repr ((fun (dtb_u_u633 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u636 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u619) dtb_u_u628) dtb_u_u633) in (let dtb_u_u642 = Obj.obj ((if dtb_u_u636 then ((B_dEffect_dFs.v_fsFileExists dtb_u_u619) dtb_u_u627) else (let dtb_u_u645 = false in (Obj.repr ((fun (dtb_u_u646 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u645)))))) in (let dtb_u_u647 = (dtb_u_u642 dtb_u_u633) in (if (if dtb_u_u636 then dtb_u_u647 else false) then (let dtb_u_u655 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u619) dtb_u_u628) dtb_u_u633) in (let dtb_u_u663 = ((((((v_buildMetaText_u_udirect dtb_u_u619) dtb_u_u620) dtb_u_u625) dtb_u_u626) true) dtb_u_u633) in (let dtb_u_u665 = (dtb_u_u655 = dtb_u_u663) in dtb_u_u665))) else (let dtb_u_u668 = false in dtb_u_u668))))))))))

# 519 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaUpToDate_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (binPath : string) _u_ueffTok -> (let dtb_u_u628 = (v_metaPathOf outDir) in (let dtb_u_u636 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u628) _u_ueffTok) in (let dtb_u_u642 = Obj.obj ((if dtb_u_u636 then ((B_dEffect_dFs.v_fsFileExists nFs) binPath) else (let dtb_u_u645 = false in (Obj.repr ((fun (dtb_u_u646 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u645)))))) in (let dtb_u_u647 = (dtb_u_u642 _u_ueffTok) in (if (if dtb_u_u636 then dtb_u_u647 else false) then (let dtb_u_u655 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u628) _u_ueffTok) in (let dtb_u_u663 = ((((((v_buildMetaText_u_udirect nFs) nEnv) ctx) entry) true) _u_ueffTok) in (let dtb_u_u665 = (dtb_u_u655 = dtb_u_u663) in dtb_u_u665))) else (let dtb_u_u668 = false in dtb_u_u668)))))))

# 655 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModsEff = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextRoots ctx)) pkgs))

# 655 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModsEff_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextRoots ctx)) pkgs)) _u_ueffTok))

# 663 "Vuna/Compiler/Driver/Compile.vuna"
let v_appendPrelude = (fun (preludeByPkg : (string, bool) B_dContainer_dHashMap.t_HashMap) (hasPrelude : bool) (m : Loader_dClosure.t_ClosureMod) -> (let enabled = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (m).Loader_dClosure.f_ClosureMod_cmPkg) preludeByPkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__107) -> dtb__107
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if (if (if (if hasPrelude then enabled else false) then ((m).Loader_dClosure.f_ClosureMod_cmName <> "Prelude") else false) then (B_dData_dBool.v_not ((B_dData_dList.v_memName "Prelude") (m).Loader_dClosure.f_ClosureMod_cmImports)) else false) then { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosure.f_ClosureMod_cmImports) (B_dData_dList.C_List__x58__x58_ ("Prelude", B_dData_dList.C_List_Nil))); Loader_dClosure.f_ClosureMod_cmAddr = "" } else m)))

# 684 "Vuna/Compiler/Driver/Compile.vuna"
let v_modNameOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 687 "Vuna/Compiler/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 690 "Vuna/Compiler/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 702 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__108) -> dtb__108
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 712 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (v_modNameOf m); B_dData_dPair.f_Pair_second = (String.concat "" [(m).Loader_dClosure.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosure.f_ClosureMod_cmSrc]) })

# 709 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 716 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAddrOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> (Loader_dAddr.v_addrOf ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("module-iface", (B_dData_dList.C_List__x58__x58_ (v_ifaceObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgKey, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmName, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmSrc, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgEnv, B_dData_dList.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosure.f_ClosureMod_cmImports))))

# 721 "Vuna/Compiler/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = (m).Loader_dClosure.f_ClosureMod_cmImports; Loader_dClosure.f_ClosureMod_cmAddr = ((v_ifaceAddrOf srcTbl) m) })

# 741 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u694 : string) (dtb_u_u695 : string) (dtb_u_u696 : string) (dtb_u_u697 : string) (dtb_u_u703 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u704 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u709 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u712 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u709) in (let dtb_u_u720 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u695) dtb_u_u709) in (let dtb_u_u728 = ((((v_closureModsEff_u_udirect dtb_u_u694) dtb_u_u703) dtb_u_u704) dtb_u_u709) in (let dtb_u_u736 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u695) dtb_u_u709) in (let dtb_u_u737 = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map v_modNameOf) dtb_u_u728)) in (let dtb_u_u738 = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) dtb_u_u704)) in (let dtb_u_u739 = ((B_dData_dList.v_map ((v_appendPrelude dtb_u_u738) dtb_u_u737)) dtb_u_u728) in (let dtb_u_u740 = (v_srcTblOf dtb_u_u739) in (let dtb_u_u741 = ((B_dData_dList.v_map (v_withAddr dtb_u_u740)) dtb_u_u739) in (let dtb_u_u747 = Obj.obj ((let dtb_u_u750 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u739)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u736 - dtb_u_u720) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u751 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u750))))) in (let dtb_u_u752 = (dtb_u_u747 dtb_u_u709) in (let dtb_u_u760 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u709) in (let dtb_u_u761 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u741) in (let dtb_u_u762 = (Driver_dGraph.v_graphStats dtb_u_u761) in (let dtb_u_u763 = (match (Driver_dGraph.v_graphLayers dtb_u_u761) with
  | Base_dDiag.C_Check_OkC (dtb_u_u768) -> (string_of_int (B_dData_dList.v_length dtb_u_u768))
  | Base_dDiag.C_Check_ErrC (dtb_u_u769) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u764 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u762).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u762).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u762).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u763])) else 0) in (let dtb_u_u766 = dtb_u_u741 in dtb_u_u766)))))))))))))))))))))

# 741 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u712 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u720 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u728 = ((((v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u736 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u737 = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map v_modNameOf) dtb_u_u728)) in (let dtb_u_u738 = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) pkgs)) in (let dtb_u_u739 = ((B_dData_dList.v_map ((v_appendPrelude dtb_u_u738) dtb_u_u737)) dtb_u_u728) in (let dtb_u_u740 = (v_srcTblOf dtb_u_u739) in (let dtb_u_u741 = ((B_dData_dList.v_map (v_withAddr dtb_u_u740)) dtb_u_u739) in (let dtb_u_u747 = Obj.obj ((let dtb_u_u750 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u739)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u736 - dtb_u_u720) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u751 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u750))))) in (let dtb_u_u752 = (dtb_u_u747 _u_ueffTok) in (let dtb_u_u760 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u761 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u741) in (let dtb_u_u762 = (Driver_dGraph.v_graphStats dtb_u_u761) in (let dtb_u_u763 = (match (Driver_dGraph.v_graphLayers dtb_u_u761) with
  | Base_dDiag.C_Check_OkC (dtb_u_u768) -> (string_of_int (B_dData_dList.v_length dtb_u_u768))
  | Base_dDiag.C_Check_ErrC (dtb_u_u769) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u764 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u762).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u762).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u762).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u763])) else 0) in (let dtb_u_u766 = dtb_u_u741 in dtb_u_u766))))))))))))))))))

# 833 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleStateDirEff = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__123) -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb__123))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))
  | _ -> failwith "DT: impossible branch"
))

# 833 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleStateDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u775) -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb_u_u775))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 840 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleIfaceDirEff = (fun (dtb_u_u776 : string) (dtb_u_u779 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u780 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u785 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u788 = ((((v_moduleStateDirEff_u_udirect dtb_u_u776) dtb_u_u779) dtb_u_u780) dtb_u_u785) in (let dtb_u_u790 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u788) in dtb_u_u790))))))

# 840 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleIfaceDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u788 = ((((v_moduleStateDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u790 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u788) in dtb_u_u790)))

# 847 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownIfaceDirEff = (fun (dtb_u_u792 : string) (dtb_u_u793 : string) (dtb_u_u797 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u802 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u805 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u792) dtb_u_u793) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u797)) dtb_u_u802) in (let dtb_u_u806 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u805) in (let dtb_u_u814 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u792) dtb_u_u806) dtb_u_u802) in (let dtb_u_u816 = dtb_u_u806 in dtb_u_u816))))))))

# 847 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownIfaceDirEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u805 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u806 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u805) in (let dtb_u_u814 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) dtb_u_u806) _u_ueffTok) in (let dtb_u_u816 = dtb_u_u806 in dtb_u_u816)))))

# 858 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceInEff = (fun (dtb_u_u818 : string) (dtb_u_u821 : string) (dtb_u_u822 : string) -> (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u827 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u830 = (((((Base_dStore.v_storeReadEff_u_udirect dtb_u_u818) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u821; "/"; dtb_u_u822])) dtb_u_u827) in (let dtb_u_u832 = (match dtb_u_u830 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u834) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u834)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u832)))))))

# 858 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceInEff_u_udirect = (fun (nFs : string) (dir : string) (a : string) _u_ueffTok -> ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u827 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u830 = (((((Base_dStore.v_storeReadEff_u_udirect nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dir; "/"; a])) dtb_u_u827) in (let dtb_u_u832 = (match dtb_u_u830 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u834) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u834)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u832))))))) _u_ueffTok))

# 870 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceOfModEff = (fun (dtb_u_u835 : string) (dtb_u_u836 : string) (dtb_u_u840 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u841 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u846 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u849 = ((((v_moduleIfaceDirEff_u_udirect dtb_u_u836) dtb_u_u840) dtb_u_u841) dtb_u_u846) in ((Obj.magic (((v_readIfaceInEff dtb_u_u835) dtb_u_u849) (dtb_u_u841).Loader_dClosure.f_ClosureMod_cmAddr)) dtb_u_u846))))))

# 870 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u849 = ((((v_moduleIfaceDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in ((Obj.magic (((v_readIfaceInEff nFs) dtb_u_u849) (m).Loader_dClosure.f_ClosureMod_cmAddr)) _u_ueffTok)))

# 892 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_readIfaceListPartialSeq = (fun (dtb_u_u850 : string) (dtb_u_u851 : string) (dtb_u_u855 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u856 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u856 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u857, dtb_u_u858) -> (Obj.repr ((fun (dtb_u_u863 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u866 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u850) dtb_u_u851) dtb_u_u855) dtb_u_u857) dtb_u_u863) in (let dtb_u_u874 = (((((v_readIfaceListPartialSeq_u_udirect dtb_u_u850) dtb_u_u851) dtb_u_u855) dtb_u_u858) dtb_u_u863) in (let dtb_u_u876 = (match dtb_u_u866 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u874
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u878) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u878, dtb_u_u874))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u876))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u880 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u881 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u880))))
  | _ -> failwith "DT: impossible branch"
))
# 892 "Vuna/Compiler/Driver/Compile.vuna"
and v_readIfaceListPartialSeq_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u857, dtb_u_u858) -> (let dtb_u_u866 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u857) _u_ueffTok) in (let dtb_u_u874 = (((((v_readIfaceListPartialSeq_u_udirect nFs) nEnv) mc0) dtb_u_u858) _u_ueffTok) in (let dtb_u_u876 = (match dtb_u_u866 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u874
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u878) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u878, dtb_u_u874))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u876)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u880 = B_dData_dList.C_List_Nil in dtb_u_u880)
  | _ -> failwith "DT: impossible branch"
))

# 904 "Vuna/Compiler/Driver/Compile.vuna"
let v_modImportsOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 907 "Vuna/Compiler/Driver/Compile.vuna"
let v_modPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = m })

# 910 "Vuna/Compiler/Driver/Compile.vuna"
let v_readPlannedIface = (fun (dtb_u_u884 : string) (dtb_u_u885 : string) (dtb_u_u889 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u890 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u895 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u898 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u884) dtb_u_u885) dtb_u_u889) dtb_u_u890) dtb_u_u895) in (let dtb_u_u900 = { B_dData_dPair.f_Pair_first = (dtb_u_u890).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u898 } in dtb_u_u900))))))

# 910 "Vuna/Compiler/Driver/Compile.vuna"
let v_readPlannedIface_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u898 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u900 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u898 } in dtb_u_u900)))

# 920 "Vuna/Compiler/Driver/Compile.vuna"
let v_countIfaceHit = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__144; B_dData_dPair.f_Pair_second = dtb__145 } -> (match dtb__145 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__146) -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 916 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_countIfaceHits = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__147, dtb__148) -> ((v_countIfaceHit dtb__147) + (v_countIfaceHits dtb__148))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 931 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_lookupPlanned = (fun (mc0 : string) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (match dtb__149 with
  | { B_dData_dPair.f_Pair_first = dtb__151; B_dData_dPair.f_Pair_second = dtb__152 } -> (if (dtb__151 = mc0) then dtb__152 else ((v_lookupPlanned mc0) dtb__150))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 924 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_collectPlanned = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (match ((v_lookupPlanned (dtb__153).Loader_dClosure.f_ClosureMod_cmName) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> (B_dData_dList.C_List__x58__x58_ (dtb__155, ((v_collectPlanned dtb__154) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_collectPlanned dtb__154) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 879 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceListPartialEff = (fun (dtb_u_u920 : string) (dtb_u_u921 : string) (dtb_u_u925 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u926 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) dtb_u_u926) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u927) -> ((((v_readIfaceListPartialSeq dtb_u_u920) dtb_u_u921) dtb_u_u925) dtb_u_u926)
  | Base_dDiag.C_Check_OkC (dtb_u_u928) -> (let dtb_u_u929 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u928) in (Obj.repr ((fun (dtb_u_u934 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u938 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u937 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface dtb_u_u920) dtb_u_u921) dtb_u_u925) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u937))))) dtb_u_u929) dtb_u_u934) in (let dtb_u_u944 = Obj.obj ((let dtb_u_u947 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length dtb_u_u926)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u938)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u938) - (v_countIfaceHits dtb_u_u938)))])) else 0) in (Obj.repr ((fun (dtb_u_u948 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u947))))) in (let dtb_u_u949 = (dtb_u_u944 dtb_u_u934) in (let dtb_u_u951 = ((v_collectPlanned dtb_u_u926) dtb_u_u938) in dtb_u_u951))))))))
  | _ -> failwith "DT: impossible branch"
))

# 879 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceListPartialEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) mods) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u927) -> ((Obj.magic ((((v_readIfaceListPartialSeq nFs) nEnv) ctx) mods)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u928) -> (let dtb_u_u929 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u928) in (let dtb_u_u938 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u937 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface nFs) nEnv) ctx) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u937))))) dtb_u_u929) _u_ueffTok) in (let dtb_u_u944 = Obj.obj ((let dtb_u_u947 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length mods)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u938)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u938) - (v_countIfaceHits dtb_u_u938)))])) else 0) in (Obj.repr ((fun (dtb_u_u948 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u947))))) in (let dtb_u_u949 = (dtb_u_u944 _u_ueffTok) in (let dtb_u_u951 = ((v_collectPlanned mods) dtb_u_u938) in dtb_u_u951)))))
  | _ -> failwith "DT: impossible branch"
))

# 935 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_readIfaceListInEff = (fun (dtb_u_u953 : string) (dtb_u_u954 : string) (dtb_u_u958 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u959 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u959 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u960, dtb_u_u961) -> (Obj.repr ((fun (dtb_u_u966 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u969 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u953) dtb_u_u954) dtb_u_u958) dtb_u_u960) dtb_u_u966) in (match dtb_u_u969 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u970 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-miss "; (dtb_u_u960).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u960).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u960).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u960).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u971 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u960).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u960).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u979 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u966) in (let dtb_u_u981 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u981))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u983) -> (let dtb_u_u991 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u966) in (let dtb_u_u999 = (((((v_readIfaceListInEff_u_udirect dtb_u_u953) dtb_u_u954) dtb_u_u958) dtb_u_u961) dtb_u_u966) in (let dtb_u_u1001 = (match dtb_u_u999 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1003) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u983, dtb_u_u1003))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1001)))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1005 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1006 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1005))))
  | _ -> failwith "DT: impossible branch"
))
# 935 "Vuna/Compiler/Driver/Compile.vuna"
and v_readIfaceListInEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u960, dtb_u_u961) -> (let dtb_u_u969 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u960) _u_ueffTok) in (match dtb_u_u969 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u970 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-miss "; (dtb_u_u960).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u960).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u960).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u960).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u971 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u960).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u960).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u979 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u981 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u981))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u983) -> (let dtb_u_u991 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u999 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) mc0) dtb_u_u961) _u_ueffTok) in (let dtb_u_u1001 = (match dtb_u_u999 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1003) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u983, dtb_u_u1003))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1001)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1005 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in dtb_u_u1005)
  | _ -> failwith "DT: impossible branch"
))

# 959 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 962 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 992 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 995 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosure.t_ClosureMod) (b : Loader_dClosure.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 1002 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) (b : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> ((v_closureOrderLess (B_dData_dPair.v_firstOf a)) (B_dData_dPair.v_firstOf b)))

# 1005 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 1008 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = p))

# 1011 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (if ((B_dData_dList.v_memName (dtb__174).Loader_dClosure.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__175) mc1) else ((v_distinctPkgs dtb__175) (B_dData_dList.C_List__x58__x58_ ((dtb__174).Loader_dClosure.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1017 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u1025 : string) (dtb_u_u1026 : string) (dtb_u_u1030 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1031 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u1031 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1032, dtb_u_u1033) -> (Obj.repr ((fun (dtb_u_u1038 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1041 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u1025) dtb_u_u1026) dtb_u_u1030) dtb_u_u1032) dtb_u_u1038) in (let dtb_u_u1049 = (((((v_probePairs_u_udirect dtb_u_u1025) dtb_u_u1026) dtb_u_u1030) dtb_u_u1033) dtb_u_u1038) in (match dtb_u_u1041 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1057 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u1038) in (let dtb_u_u1059 = dtb_u_u1049 in dtb_u_u1059))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1061) -> (let dtb_u_u1069 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u1038) in (let dtb_u_u1071 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u1032; B_dData_dPair.f_Pair_second = dtb_u_u1061 }, dtb_u_u1049)) in dtb_u_u1071))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1074 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1075 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1074))))
  | _ -> failwith "DT: impossible branch"
))
# 1017 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1032, dtb_u_u1033) -> (let dtb_u_u1041 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u1032) _u_ueffTok) in (let dtb_u_u1049 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u1033) _u_ueffTok) in (match dtb_u_u1041 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1057 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u1059 = dtb_u_u1049 in dtb_u_u1059))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1061) -> (let dtb_u_u1069 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u1071 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u1032; B_dData_dPair.f_Pair_second = dtb_u_u1061 }, dtb_u_u1049)) in dtb_u_u1071))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1074 = B_dData_dList.C_List_Nil in dtb_u_u1074)
  | _ -> failwith "DT: impossible branch"
))

# 1034 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__187, dtb__188) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__187) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__187)) else ((v_findDepPackage mc0) dtb__188))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1100 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (if ((B_dData_dList.v_memName dtb__189) dtb__190) then true else (v_duplicateNamesOf dtb__190))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1097 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic pair))))) pairs)))

# 1114 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__191, dtb__192) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__191) = mc0) then (dtb__191).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__192))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1130 "Vuna/Compiler/Driver/Compile.vuna"
let v_importNameStr = (fun (mc0 : Frontend_dAst.t_Import) -> (match mc0 with
  | { Frontend_dAst.f_Import_importName = dtb__193; Frontend_dAst.f_Import_importIsQualified = dtb__194; Frontend_dAst.f_Import_importAlias = dtb__195; Frontend_dAst.f_Import_importRef = dtb__196 } -> dtb__193
  | _ -> failwith "DT: impossible branch"
))

# 1148 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf = (fun (dtb_u_u1094 : string) (dtb_u_u1097 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1098 : string) (dtb_u_u1099 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1104 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1107 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect dtb_u_u1094) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1097)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1097)) dtb_u_u1098) dtb_u_u1099) dtb_u_u1104) in (let dtb_u_u1109 = (match dtb_u_u1107 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1111) -> ((B_dData_dList.v_map v_importNameStr) dtb_u_u1099)
  | Base_dDiag.C_Check_OkC (dtb_u_u1112) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append dtb_u_u1099) dtb_u_u1112))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1109))))))

# 1148 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (current : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1107 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) current) imports) _u_ueffTok) in (let dtb_u_u1109 = (match dtb_u_u1107 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1111) -> ((B_dData_dList.v_map v_importNameStr) imports)
  | Base_dDiag.C_Check_OkC (dtb_u_u1112) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append imports) dtb_u_u1112))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1109)))

# 1133 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource = (fun (dtb_u_u1113 : string) (dtb_u_u1114 : string) (dtb_u_u1115 : string) (dtb_u_u1120 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1121 : string) (dtb_u_u1122 : string) -> (Obj.repr ((fun (dtb_u_u1127 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1130 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect dtb_u_u1113) dtb_u_u1121) dtb_u_u1122) dtb_u_u1127) in (match dtb_u_u1130 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1131) -> (let dtb_u_u1133 = B_dData_dList.C_List_Nil in dtb_u_u1133)
  | Base_dDiag.C_Check_OkC (dtb_u_u1135) -> (let dtb_u_u1136 = (B_dData_dPair.v_firstOf dtb_u_u1135) in (let dtb_u_u1137 = (dtb_u_u1136).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1138 = (dtb_u_u1136).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1139 = dtb_u_u1137 in (match dtb_u_u1139 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u1113) dtb_u_u1120) "") dtb_u_u1138)) dtb_u_u1127)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1140) -> (match dtb_u_u1140 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1141; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1142; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1143; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1144; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1145; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1146; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1147 } -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u1113) dtb_u_u1120) dtb_u_u1141) dtb_u_u1138)) dtb_u_u1127)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1133 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1130 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect nFs) label) source) _u_ueffTok) in (match dtb_u_u1130 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1131) -> (let dtb_u_u1133 = B_dData_dList.C_List_Nil in dtb_u_u1133)
  | Base_dDiag.C_Check_OkC (dtb_u_u1135) -> (let dtb_u_u1136 = (B_dData_dPair.v_firstOf dtb_u_u1135) in (let dtb_u_u1137 = (dtb_u_u1136).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1138 = (dtb_u_u1136).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1139 = dtb_u_u1137 in (match dtb_u_u1139 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) "") dtb_u_u1138)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1140) -> (match dtb_u_u1140 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1141; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1142; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1143; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1144; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1145; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1146; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1147 } -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) dtb_u_u1141) dtb_u_u1138)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1163 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled = (fun (dtb_u_u1148 : string) -> (Obj.repr ((fun (dtb_u_u1155 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1158 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1148) "VUNA_IFACE_TOOL") dtb_u_u1155) in (let dtb_u_u1160 = (dtb_u_u1158 <> "0") in dtb_u_u1160))))))

# 1163 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1158 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_TOOL") _u_ueffTok) in (let dtb_u_u1160 = (dtb_u_u1158 <> "0") in dtb_u_u1160)))

# 1174 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 1177 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModImports = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 1171 "Vuna/Compiler/Driver/Compile.vuna"
let v_importClosureOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((Loader_dClosure.v_reachableFrom v_closureModName) v_closureModImports) starts) mods))

# 1180 "Vuna/Compiler/Driver/Compile.vuna"
let v_isNeededMod = (fun (needed : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed))

# 1184 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (needed : string B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isNeededMod needed)) ((v_depModsOf ctx) mods)))

# 1249 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolTextHash = Driver_dIface.v_payloadDigest

# 1252 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath = (fun (dtb_u_u1171 : string) (dtb_u_u1174 : string) -> (Obj.repr ((fun (dtb_u_u1179 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1182 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1171) dtb_u_u1174) dtb_u_u1179) in (let dtb_u_u1188 = Obj.obj ((((fun dtb_u_u1192 dtb_u_u1193 -> (Obj.repr ((fun (dtb_u_u1194 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1195 = Obj.obj (dtb_u_u1193) in (dtb_u_u1192 (dtb_u_u1195 dtb_u_u1194))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1171) dtb_u_u1174))) in (let dtb_u_u1196 = (dtb_u_u1188 dtb_u_u1179) in (let dtb_u_u1202 = Obj.obj ((((fun dtb_u_u1206 dtb_u_u1207 -> (Obj.repr ((fun (dtb_u_u1208 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1209 = Obj.obj (dtb_u_u1207) in (dtb_u_u1206 (dtb_u_u1209 dtb_u_u1208))))))) (fun (dtb_u_u1210 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1210))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1171) dtb_u_u1174))) in (let dtb_u_u1211 = (dtb_u_u1202 dtb_u_u1179) in (let dtb_u_u1213 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1174; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u1182); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1196; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1211 } in dtb_u_u1213))))))))))

# 1252 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u1182 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1188 = Obj.obj ((((fun dtb_u_u1192 dtb_u_u1193 -> (Obj.repr ((fun (dtb_u_u1194 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1195 = Obj.obj (dtb_u_u1193) in (dtb_u_u1192 (dtb_u_u1195 dtb_u_u1194))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) path))) in (let dtb_u_u1196 = (dtb_u_u1188 _u_ueffTok) in (let dtb_u_u1202 = Obj.obj ((((fun dtb_u_u1206 dtb_u_u1207 -> (Obj.repr ((fun (dtb_u_u1208 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1209 = Obj.obj (dtb_u_u1207) in (dtb_u_u1206 (dtb_u_u1209 dtb_u_u1208))))))) (fun (dtb_u_u1210 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1210))) ((B_dEffect_dFs.v_fsFileSize nFs) path))) in (let dtb_u_u1211 = (dtb_u_u1202 _u_ueffTok) in (let dtb_u_u1213 = { Driver_dIface.f_SourceInfo_siPath = path; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u1182); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1196; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1211 } in dtb_u_u1213)))))))

# 1260 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec = (fun (dtb_u_u1215 : string) -> (Obj.repr ((fun (dtb_u_u1222 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1225 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1215) dtb_u_u1222) in (let dtb_u_u1227 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u1225 / 1000000) in dtb_u_u1227))))))

# 1260 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec_u_udirect = (fun (nClock : string) _u_ueffTok -> (let dtb_u_u1225 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1227 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u1225 / 1000000) in dtb_u_u1227)))

# 1268 "Vuna/Compiler/Driver/Compile.vuna"
let v_mtimeSafetyWindowSec = 5

# 1273 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh = (fun (dtb_u_u1229 : string) (dtb_u_u1232 : int) (dtb_u_u1233 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u1234 = (Driver_dIface.v_siPathOf dtb_u_u1233) in (Obj.repr ((fun (dtb_u_u1239 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1242 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1229) dtb_u_u1234) dtb_u_u1239) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u1242) false) then (let dtb_u_u1244 = false in dtb_u_u1244) else (let dtb_u_u1251 = Obj.obj ((((fun dtb_u_u1255 dtb_u_u1256 -> (Obj.repr ((fun (dtb_u_u1257 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1258 = Obj.obj (dtb_u_u1256) in (dtb_u_u1255 (dtb_u_u1258 dtb_u_u1257))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1229) dtb_u_u1234))) in (let dtb_u_u1259 = (dtb_u_u1251 dtb_u_u1239) in (let dtb_u_u1265 = Obj.obj ((((fun dtb_u_u1269 dtb_u_u1270 -> (Obj.repr ((fun (dtb_u_u1271 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1272 = Obj.obj (dtb_u_u1270) in (dtb_u_u1269 (dtb_u_u1272 dtb_u_u1271))))))) (fun (dtb_u_u1273 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1273))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1229) dtb_u_u1234))) in (let dtb_u_u1274 = (dtb_u_u1265 dtb_u_u1239) in (if (if (if (dtb_u_u1259 = (Driver_dIface.v_siMtimeOf dtb_u_u1233)) then (dtb_u_u1274 = (Driver_dIface.v_siSizeOf dtb_u_u1233)) else false) then (((Driver_dIface.v_siMtimeOf dtb_u_u1233) + v_mtimeSafetyWindowSec) <= dtb_u_u1232) else false) then (let dtb_u_u1276 = true in dtb_u_u1276) else (let dtb_u_u1285 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1229) dtb_u_u1234) dtb_u_u1239) in (let dtb_u_u1287 = ((Driver_dIface.v_payloadDigest dtb_u_u1285) = (Driver_dIface.v_siHashOf dtb_u_u1233)) in dtb_u_u1287))))))))))))))

# 1273 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh_u_udirect = (fun (nFs : string) (builtSec : int) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1234 = (Driver_dIface.v_siPathOf si) in (let dtb_u_u1242 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1234) _u_ueffTok) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u1242) false) then (let dtb_u_u1244 = false in dtb_u_u1244) else (let dtb_u_u1251 = Obj.obj ((((fun dtb_u_u1255 dtb_u_u1256 -> (Obj.repr ((fun (dtb_u_u1257 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1258 = Obj.obj (dtb_u_u1256) in (dtb_u_u1255 (dtb_u_u1258 dtb_u_u1257))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u1234))) in (let dtb_u_u1259 = (dtb_u_u1251 _u_ueffTok) in (let dtb_u_u1265 = Obj.obj ((((fun dtb_u_u1269 dtb_u_u1270 -> (Obj.repr ((fun (dtb_u_u1271 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1272 = Obj.obj (dtb_u_u1270) in (dtb_u_u1269 (dtb_u_u1272 dtb_u_u1271))))))) (fun (dtb_u_u1273 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1273))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u1234))) in (let dtb_u_u1274 = (dtb_u_u1265 _u_ueffTok) in (if (if (if (dtb_u_u1259 = (Driver_dIface.v_siMtimeOf si)) then (dtb_u_u1274 = (Driver_dIface.v_siSizeOf si)) else false) then (((Driver_dIface.v_siMtimeOf si) + v_mtimeSafetyWindowSec) <= builtSec) else false) then (let dtb_u_u1276 = true in dtb_u_u1276) else (let dtb_u_u1285 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u1234) _u_ueffTok) in (let dtb_u_u1287 = ((Driver_dIface.v_payloadDigest dtb_u_u1285) = (Driver_dIface.v_siHashOf si)) in dtb_u_u1287)))))))))))

# 1293 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_toolSessionFresh = (fun (dtb_u_u1289 : string) (dtb_u_u1292 : int) (dtb_u_u1293 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) -> (match dtb_u_u1293 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1294, dtb_u_u1295) -> (Obj.repr ((fun (dtb_u_u1300 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1303 = ((((v_sourceFresh_u_udirect dtb_u_u1289) dtb_u_u1292) dtb_u_u1294) dtb_u_u1300) in (if dtb_u_u1303 then ((Obj.magic (((v_toolSessionFresh dtb_u_u1289) dtb_u_u1292) dtb_u_u1295)) dtb_u_u1300) else (let dtb_u_u1305 = false in dtb_u_u1305))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1308 = true in (Obj.repr ((fun (dtb_u_u1309 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1308))))
  | _ -> failwith "DT: impossible branch"
))
# 1293 "Vuna/Compiler/Driver/Compile.vuna"
and v_toolSessionFresh_u_udirect = (fun (nFs : string) (mc0 : int) (mc1 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1294, dtb_u_u1295) -> (let dtb_u_u1303 = ((((v_sourceFresh_u_udirect nFs) mc0) dtb_u_u1294) _u_ueffTok) in (if dtb_u_u1303 then ((Obj.magic (((v_toolSessionFresh nFs) mc0) dtb_u_u1295)) _u_ueffTok) else (let dtb_u_u1305 = false in dtb_u_u1305)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1308 = true in dtb_u_u1308)
  | _ -> failwith "DT: impossible branch"
))

# 1342 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod = (fun (dtb_u_u1310 : string) (dtb_u_u1313 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1318 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1319 = Obj.obj ((((fun dtb_u_u1323 dtb_u_u1324 -> (Obj.repr ((fun (dtb_u_u1325 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1326 = Obj.obj (dtb_u_u1324) in (dtb_u_u1323 (dtb_u_u1326 dtb_u_u1325))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1310) (dtb_u_u1313).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1327 = (dtb_u_u1319 dtb_u_u1318) in (let dtb_u_u1333 = Obj.obj ((((fun dtb_u_u1337 dtb_u_u1338 -> (Obj.repr ((fun (dtb_u_u1339 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1340 = Obj.obj (dtb_u_u1338) in (dtb_u_u1337 (dtb_u_u1340 dtb_u_u1339))))))) (fun (dtb_u_u1341 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1341))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1310) (dtb_u_u1313).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1342 = (dtb_u_u1333 dtb_u_u1318) in (let dtb_u_u1344 = { Driver_dIface.f_SourceInfo_siPath = (dtb_u_u1313).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u1313).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1327; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1342 } in dtb_u_u1344)))))))))

# 1342 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod_u_udirect = (fun (nFs : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1319 = Obj.obj ((((fun dtb_u_u1323 dtb_u_u1324 -> (Obj.repr ((fun (dtb_u_u1325 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1326 = Obj.obj (dtb_u_u1324) in (dtb_u_u1323 (dtb_u_u1326 dtb_u_u1325))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1327 = (dtb_u_u1319 _u_ueffTok) in (let dtb_u_u1333 = Obj.obj ((((fun dtb_u_u1337 dtb_u_u1338 -> (Obj.repr ((fun (dtb_u_u1339 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1340 = Obj.obj (dtb_u_u1338) in (dtb_u_u1337 (dtb_u_u1340 dtb_u_u1339))))))) (fun (dtb_u_u1341 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1341))) ((B_dEffect_dFs.v_fsFileSize nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1342 = (dtb_u_u1333 _u_ueffTok) in (let dtb_u_u1344 = { Driver_dIface.f_SourceInfo_siPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1327; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1342 } in dtb_u_u1344))))))

# 1367 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanWanted = (fun (needed : string B_dData_dList.t_List) (exclude : string B_dData_dMaybe.t_Maybe) (m : Loader_dClosure.t_ClosureMod) -> (if ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed) then (match exclude with
  | B_dData_dMaybe.C_Maybe_Just (dtb__245) -> ((m).Loader_dClosure.f_ClosureMod_cmName <> dtb__245)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) else false))

# 1436 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dSource.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 1489 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCompilerFingerprint = (fun (nFs : string) (nEnv : string) -> ((v_compilerFingerprint nFs) nEnv))

# 1489 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCompilerFingerprint_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> ((Obj.magic ((v_compilerFingerprint nFs) nEnv)) _u_ueffTok))

# 1569 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u1356 : string) -> (Obj.repr ((fun (dtb_u_u1363 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1366 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1356) "VUNA_ELAB_FULL") dtb_u_u1363) in (let dtb_u_u1368 = (dtb_u_u1366 = "1") in dtb_u_u1368))))))

# 1569 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1366 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u1368 = (dtb_u_u1366 = "1") in dtb_u_u1368)))

# 1577 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u1370 : string) -> (Obj.repr ((fun (dtb_u_u1377 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1380 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1370) "VUNA_IFACE_AUDIT") dtb_u_u1377) in (let dtb_u_u1382 = (dtb_u_u1380 = "1") in dtb_u_u1382))))))

# 1577 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1380 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u1382 = (dtb_u_u1380 = "1") in dtb_u_u1382)))

# 1587 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__250) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__250))
  | Base_dDiag.C_Check_OkC (dtb__251) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 1593 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__252) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__252))
  | Base_dDiag.C_Check_OkC (dtb__253) -> ("ok\n" ^ ((Base_dBytes.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dPair.v_firstOf dtb__253)))
  | _ -> failwith "DT: impossible branch"
))

# 1597 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__254, dtb__255) -> (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) dtb__255) B_dData_dList.C_List_Nil) then dtb__254 else (String.concat "" [dtb__254; "\n"; (v_joinLines dtb__255)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1603 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 1650 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface = (fun (dtb_u_u1397 : string) (dtb_u_u1398 : string) (dtb_u_u1399 : string) (dtb_u_u1404 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1405 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1410 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1413 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u1397) dtb_u_u1398) dtb_u_u1404) dtb_u_u1405) dtb_u_u1410) in (let dtb_u_u1415 = { B_dData_dPair.f_Pair_first = dtb_u_u1405; B_dData_dPair.f_Pair_second = dtb_u_u1413 } in dtb_u_u1415))))))

# 1650 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1413 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u1415 = { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = dtb_u_u1413 } in dtb_u_u1415)))

# 1676 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readIfaces = (fun (mc0 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__258, dtb__259) -> (match (B_dData_dPair.v_secondOf dtb__258) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readIfaces dtb__259)
  | B_dData_dMaybe.C_Maybe_Just (dtb__260) -> (B_dData_dList.C_List__x58__x58_ (dtb__260, (v_readIfaces dtb__259)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1694 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__261, dtb__262) -> (if ((B_dData_dString.v_startsWith (dtb__261 ^ ".")) mc1) then true else ((v_fromDirty dtb__262) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1689 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__263, dtb__264) -> (if ((v_fromDirty mc0) (dtb__263).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__264))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1686 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleIface) -> ((v_anyExportFrom dirty) (Driver_dIface.v_miExportsOf mi)))

# 1701 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1710 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)))) cands)))

# 1663 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u1440 : string) (dtb_u_u1441 : string) (dtb_u_u1442 : string) (dtb_u_u1447 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1448 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1453 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1456 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u1440) dtb_u_u1441) dtb_u_u1442) dtb_u_u1447)) ((v_selfModsOf dtb_u_u1447) dtb_u_u1448)) dtb_u_u1453) in (let dtb_u_u1457 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf dtb_u_u1447) dtb_u_u1448)) in (let dtb_u_u1458 = (v_readIfaces dtb_u_u1456) in (let dtb_u_u1459 = ((B_dData_dList.v_filter (fun (dtb_u_u1464 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1464) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1458))))) dtb_u_u1457) in (let dtb_u_u1460 = ((v_collectClean dtb_u_u1459) dtb_u_u1458) in (let dtb_u_u1462 = (if ((B_dData_dList.v_length dtb_u_u1460) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1460))) in dtb_u_u1462))))))))))

# 1663 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1456 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u1457 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u1458 = (v_readIfaces dtb_u_u1456) in (let dtb_u_u1459 = ((B_dData_dList.v_filter (fun (dtb_u_u1464 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1464) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1458))))) dtb_u_u1457) in (let dtb_u_u1460 = ((v_collectClean dtb_u_u1459) dtb_u_u1458) in (let dtb_u_u1462 = (if ((B_dData_dList.v_length dtb_u_u1460) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1460))) in dtb_u_u1462)))))))

# 221 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u1465 : string) (dtb_u_u1466 : string) (dtb_u_u1467 : string) (dtb_u_u1468 : string) (dtb_u_u1474 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1475 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u1480 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1483 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u1465) dtb_u_u1467) dtb_u_u1468) dtb_u_u1474) (dtb_u_u1475).f_SplitInputs_siClosure) dtb_u_u1480) in (let dtb_u_u1485 = (match dtb_u_u1483 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1487) -> dtb_u_u1487
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1485))))))

# 221 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u1483 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u1485 = (match dtb_u_u1483 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1487) -> dtb_u_u1487
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1485)))

# 1750 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1750 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 1788 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanHashOf = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__270, dtb__271) -> (if ((Driver_dIface.v_miNameOf dtb__270) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Driver_dIface.v_miIfaceHashOf dtb__270))) else ((v_cleanHashOf dtb__271) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1775 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_moduleDepsOk = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__272, dtb__273) -> (match dtb__272 with
  | { B_dData_dPair.f_Pair_first = dtb__274; B_dData_dPair.f_Pair_second = dtb__275 } -> (if (dtb__275 = Driver_dIface.v_depMissingHash) then (((v_moduleDepsOk mc0) mc1) dtb__273) else (match ((B_dData_dList.v_lookupPair dtb__274) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__276) -> (if (dtb__276 = dtb__275) then (((v_moduleDepsOk mc0) mc1) dtb__273) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_cleanHashOf mc1) dtb__274) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__277) -> (if (dtb__277 = dtb__275) then (((v_moduleDepsOk mc0) mc1) dtb__273) else false)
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

# 1423 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanPass = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (if (((v_moduleDepsOk mc0) mc2) (Driver_dIface.v_miDepHashesOf dtb__278)) then ((((v_cleanPass mc0) dtb__279) (B_dData_dList.C_List__x58__x58_ (dtb__278, mc2))) (B_dData_dList.C_List__x58__x58_ (dtb__278, mc3))) else (let p = ((((v_cleanPass mc0) dtb__279) mc2) mc3) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__278, (B_dData_dPair.v_firstOf p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse mc3) }
  | _ -> failwith "DT: impossible branch"
))

# 1408 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanFixpoint = (fun (fuel : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (pending : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then ((B_dData_dList.v_append (B_dData_dList.v_reverse pending)) cleanRev) else (let nd_uscrut4 = ((((v_cleanPass depTbl) pending) cleanRev) B_dData_dList.C_List_Nil) in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__280; B_dData_dPair.f_Pair_second = dtb__281 } -> (match dtb__280 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__281)) cleanRev)
  | _ -> (if ((B_dData_dList.v_length dtb__281) = 0) then cleanRev else (let _u = ((Base_dObs.v_obsCounter "vuna.tool.clean.kept") (B_dData_dList.v_length dtb__281)) in ((((v_cleanFixpoint (fuel - 1)) depTbl) dtb__280) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__281)) cleanRev))))
)
  | _ -> failwith "DT: impossible branch"
))))

# 1800 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceCompilerTag = (fun (nFs : string) (nEnv : string) -> ((Loader_dFingerprint.v_compilerTagEff nFs) nEnv))

# 1800 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceCompilerTag_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> ((Obj.magic ((Loader_dFingerprint.v_compilerTagEff nFs) nEnv)) _u_ueffTok))

# 791 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootEnvHashOf = (fun (dtb_u_u1530 : string) (dtb_u_u1531 : string) (dtb_u_u1535 : string) -> (Obj.repr ((fun (dtb_u_u1540 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1541 = Obj.obj ((let dtb_u_u1544 = (dtb_u_u1535 ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u1545 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1544))))) in (let dtb_u_u1546 = (dtb_u_u1541 dtb_u_u1540) in (let dtb_u_u1554 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1530) dtb_u_u1546) dtb_u_u1540) in (let dtb_u_u1560 = Obj.obj ((if dtb_u_u1554 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u1530) dtb_u_u1546) else (let dtb_u_u1563 = "" in (Obj.repr ((fun (dtb_u_u1564 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1563)))))) in (let dtb_u_u1565 = (dtb_u_u1560 dtb_u_u1540) in (let dtb_u_u1573 = (((v_ifaceCompilerTag_u_udirect dtb_u_u1530) dtb_u_u1531) dtb_u_u1540) in (let dtb_u_u1575 = (v_textHash (String.concat "" [(string_of_int (v_textHash dtb_u_u1565)); "|"; dtb_u_u1573; "|"])) in dtb_u_u1575)))))))))))

# 791 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootEnvHashOf_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (let dtb_u_u1541 = Obj.obj ((let dtb_u_u1544 = (dir ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u1545 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1544))))) in (let dtb_u_u1546 = (dtb_u_u1541 _u_ueffTok) in (let dtb_u_u1554 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1546) _u_ueffTok) in (let dtb_u_u1560 = Obj.obj ((if dtb_u_u1554 then ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u1546) else (let dtb_u_u1563 = "" in (Obj.repr ((fun (dtb_u_u1564 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1563)))))) in (let dtb_u_u1565 = (dtb_u_u1560 _u_ueffTok) in (let dtb_u_u1573 = (((v_ifaceCompilerTag_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u1575 = (v_textHash (String.concat "" [(string_of_int (v_textHash dtb_u_u1565)); "|"; dtb_u_u1573; "|"])) in dtb_u_u1575))))))))

# 800 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootPkgTableEff = (fun (dtb_u_u1577 : string) (dtb_u_u1578 : string) (dtb_u_u1582 : Frontend_dPackages_dPkg.t_PackageContext) -> ((Base_dWalk.v_mapEff (fun (dtb_u_u1583 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u1588 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1591 = ((((v_rootEnvHashOf_u_udirect dtb_u_u1577) dtb_u_u1578) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u1583)) dtb_u_u1588) in (let dtb_u_u1593 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1583); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir dtb_u_u1583); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_rootName dtb_u_u1583)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1591); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_rootImplicitPrelude dtb_u_u1583) } in dtb_u_u1593))))))) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1582)))

# 800 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootPkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff (fun (dtb_u_u1583 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u1588 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1591 = ((((v_rootEnvHashOf_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u1583)) dtb_u_u1588) in (let dtb_u_u1593 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1583); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir dtb_u_u1583); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_rootName dtb_u_u1583)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1591); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_rootImplicitPrelude dtb_u_u1583) } in dtb_u_u1593))))))) (Frontend_dPackages_dPkg.v_contextRoots ctx))) _u_ueffTok))

# 817 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff = (fun (dtb_u_u1595 : string) (dtb_u_u1596 : string) (dtb_u_u1597 : string) (dtb_u_u1598 : string) (dtb_u_u1604 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1609 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1612 = ((((v_rootPkgTableEff_u_udirect dtb_u_u1595) dtb_u_u1597) dtb_u_u1604) dtb_u_u1609) in (let dtb_u_u1620 = (((((((v_ifaceModsWithEff_u_udirect dtb_u_u1595) dtb_u_u1596) dtb_u_u1597) dtb_u_u1598) dtb_u_u1604) dtb_u_u1612) dtb_u_u1609) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1595) dtb_u_u1597) dtb_u_u1604) dtb_u_u1620)) dtb_u_u1609)))))))

# 817 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1612 = ((((v_rootPkgTableEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u1620 = (((((((v_ifaceModsWithEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1612) _u_ueffTok) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1620)) _u_ueffTok))))

# 1218 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf = (fun (dtb_u_u1621 : string) (dtb_u_u1622 : string) (dtb_u_u1623 : string) (dtb_u_u1624 : string) (dtb_u_u1630 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u1630).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1631) -> (let dtb_u_u1633 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1634 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1633))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifacesForRootsEff dtb_u_u1621) dtb_u_u1622) dtb_u_u1623) dtb_u_u1624) dtb_u_u1630)
  | _ -> failwith "DT: impossible branch"
))

# 1218 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1631) -> (let dtb_u_u1633 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1633)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_ifacesForRootsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1624 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u1635 : string) (dtb_u_u1636 : string) (dtb_u_u1637 : string) (dtb_u_u1642 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u1643 = (v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u1642).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u1648 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1651 = (((((v_depIdentitiesEff_u_udirect dtb_u_u1635) dtb_u_u1636) dtb_u_u1637) dtb_u_u1642) dtb_u_u1648) in (let dtb_u_u1659 = (((v_ifaceCompilerTag_u_udirect dtb_u_u1635) dtb_u_u1636) dtb_u_u1648) in (let dtb_u_u1661 = (v_textHash (String.concat "" [(string_of_int dtb_u_u1643); "|"; dtb_u_u1659; "|"; (v_joinLines ((B_dData_dList.v_map v_pairText) dtb_u_u1651))])) in dtb_u_u1661))))))))

# 1624 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1643 = (v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u1651 = (((((v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1659 = (((v_ifaceCompilerTag_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u1661 = (v_textHash (String.concat "" [(string_of_int dtb_u_u1643); "|"; dtb_u_u1659; "|"; (v_joinLines ((B_dData_dList.v_map v_pairText) dtb_u_u1651))])) in dtb_u_u1661)))))

# 564 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u1663 : string) (dtb_u_u1664 : string) (dtb_u_u1665 : string) (dtb_u_u1670 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1675 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1678 = (((((v_packageEnvHash_u_udirect dtb_u_u1663) dtb_u_u1664) dtb_u_u1665) dtb_u_u1670) dtb_u_u1675) in (let dtb_u_u1679 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1670); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1670); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1670)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1678); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u1670) } in (let dtb_u_u1699 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1687 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1692 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1695 = (((((v_packageEnvHash_u_udirect dtb_u_u1663) dtb_u_u1664) dtb_u_u1665) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1687)) dtb_u_u1692) in (let dtb_u_u1697 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1687); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1687); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u1687)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1695); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u1687) } in dtb_u_u1697))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1670)) dtb_u_u1675) in (let dtb_u_u1701 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u1679, dtb_u_u1699)) in dtb_u_u1701))))))))

# 564 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1678 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1679 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1678); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u1699 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1687 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1692 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1695 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1687)) dtb_u_u1692) in (let dtb_u_u1697 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1687); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1687); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u1687)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1695); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u1687) } in dtb_u_u1697))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u1701 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u1679, dtb_u_u1699)) in dtb_u_u1701)))))

# 735 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u1703 : string) (dtb_u_u1704 : string) (dtb_u_u1705 : string) (dtb_u_u1706 : string) (dtb_u_u1712 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1717 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1720 = (((((v_pkgTableEff_u_udirect dtb_u_u1703) dtb_u_u1705) dtb_u_u1706) dtb_u_u1712) dtb_u_u1717) in ((Obj.magic ((((((v_ifaceModsWithEff dtb_u_u1703) dtb_u_u1704) dtb_u_u1705) dtb_u_u1706) dtb_u_u1712) dtb_u_u1720)) dtb_u_u1717))))))

# 735 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1720 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_ifaceModsWithEff nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1720)) _u_ueffTok)))

# 771 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u1721 : string) (dtb_u_u1722 : string) (dtb_u_u1723 : string) (dtb_u_u1724 : string) (dtb_u_u1730 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u1730).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1732 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1733 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1732))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1734) -> (((((v_ifaceModsEff dtb_u_u1721) dtb_u_u1722) dtb_u_u1723) dtb_u_u1724) dtb_u_u1730)
  | _ -> failwith "DT: impossible branch"
))

# 771 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1732 = B_dData_dList.C_List_Nil in dtb_u_u1732)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1734) -> ((Obj.magic (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 810 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u1735 : string) (dtb_u_u1736 : string) (dtb_u_u1737 : string) (dtb_u_u1738 : string) (dtb_u_u1744 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1749 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1752 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1735) dtb_u_u1736) dtb_u_u1737) dtb_u_u1738) dtb_u_u1744) dtb_u_u1749) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1735) dtb_u_u1737) dtb_u_u1744) dtb_u_u1752)) dtb_u_u1749))))))

# 810 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1752 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1752)) _u_ueffTok)))

# 1187 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource = (fun (dtb_u_u1753 : string) (dtb_u_u1754 : string) (dtb_u_u1755 : string) (dtb_u_u1756 : string) (dtb_u_u1762 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1763 : string) (dtb_u_u1764 : string) -> (Obj.repr ((fun (dtb_u_u1769 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1772 = ((v_toolEnabled_u_udirect dtb_u_u1755) dtb_u_u1769) in (if dtb_u_u1772 then (let dtb_u_u1780 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1753) dtb_u_u1754) dtb_u_u1755) dtb_u_u1756) dtb_u_u1762) dtb_u_u1769) in (let dtb_u_u1788 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1753) dtb_u_u1755) dtb_u_u1756) dtb_u_u1762) dtb_u_u1763) dtb_u_u1764) dtb_u_u1769) in (let dtb_u_u1789 = ((v_importClosureOf dtb_u_u1780) dtb_u_u1788) in (let dtb_u_u1790 = (((v_toolDepModsOf dtb_u_u1762) dtb_u_u1780) dtb_u_u1789) in (let dtb_u_u1791 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1790)))) else 0) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1753) dtb_u_u1755) dtb_u_u1762) dtb_u_u1790)) dtb_u_u1769)))))) else (let dtb_u_u1793 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1793)))))))

# 1187 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1772 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1772 then (let dtb_u_u1780 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1788 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u1789 = ((v_importClosureOf dtb_u_u1780) dtb_u_u1788) in (let dtb_u_u1790 = (((v_toolDepModsOf ctx) dtb_u_u1780) dtb_u_u1789) in (let dtb_u_u1791 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1790)))) else 0) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1790)) _u_ueffTok)))))) else (let dtb_u_u1793 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1793))))

# 1205 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) -> (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program))

# 1205 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> ((Obj.magic (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program)) _u_ueffTok))

# 1301 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports = (fun (dtb_u_u1806 : string) (dtb_u_u1807 : string) (dtb_u_u1808 : string) (dtb_u_u1809 : string) (dtb_u_u1815 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1816 : t_ToolContext) (dtb_u_u1817 : string) (dtb_u_u1818 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1823 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1826 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1806) dtb_u_u1807) dtb_u_u1808) dtb_u_u1809) dtb_u_u1815) dtb_u_u1823) in (let dtb_u_u1834 = (((((v_toolImportNamesOf_u_udirect dtb_u_u1806) dtb_u_u1815) dtb_u_u1817) dtb_u_u1818) dtb_u_u1823) in (let dtb_u_u1836 = ((v_importClosureOf dtb_u_u1826) dtb_u_u1834) in dtb_u_u1836)))))))

# 1301 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1826 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1834 = (((((v_toolImportNamesOf_u_udirect nFs) ctx) currentName) imports) _u_ueffTok) in (let dtb_u_u1836 = ((v_importClosureOf dtb_u_u1826) dtb_u_u1834) in dtb_u_u1836))))

# 1310 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed = (fun (dtb_u_u1838 : string) (dtb_u_u1839 : string) (dtb_u_u1840 : string) (dtb_u_u1841 : string) (dtb_u_u1847 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1848 : string) (dtb_u_u1849 : string) -> (Obj.repr ((fun (dtb_u_u1854 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1857 = ((v_toolEnabled_u_udirect dtb_u_u1840) dtb_u_u1854) in (if dtb_u_u1857 then (let dtb_u_u1865 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") dtb_u_u1854) in (let dtb_u_u1873 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1838) dtb_u_u1839) dtb_u_u1840) dtb_u_u1841) dtb_u_u1847) dtb_u_u1854) in (let dtb_u_u1881 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1838) dtb_u_u1840) dtb_u_u1841) dtb_u_u1847) dtb_u_u1848) dtb_u_u1849) dtb_u_u1854) in (let dtb_u_u1882 = ((v_importClosureOf dtb_u_u1873) dtb_u_u1881) in (let dtb_u_u1883 = (((v_toolDepModsOf dtb_u_u1847) dtb_u_u1873) dtb_u_u1882) in (let dtb_u_u1884 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u1883) in (let dtb_u_u1885 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf dtb_u_u1847) dtb_u_u1873)) in (let dtb_u_u1886 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1883)))) else 0) in (let dtb_u_u1894 = (((((v_readIfaceListInEff_u_udirect dtb_u_u1838) dtb_u_u1840) dtb_u_u1847) dtb_u_u1883) dtb_u_u1854) in (match dtb_u_u1894 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1902 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") dtb_u_u1854) in (let dtb_u_u1904 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1904))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1906) -> (let dtb_u_u1914 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") dtb_u_u1854) in (let dtb_u_u1922 = (((Base_dWalk.v_mapEff_u_udirect (v_statOfClosureMod dtb_u_u1838)) dtb_u_u1883) dtb_u_u1854) in (let dtb_u_u1924 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u1906; f_ToolContext_tcDepHashes = dtb_u_u1884; f_ToolContext_tcNeeded = dtb_u_u1882; f_ToolContext_tcOwnNames = dtb_u_u1885; f_ToolContext_tcStats = dtb_u_u1922 })) in dtb_u_u1924)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u1933 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") dtb_u_u1854) in (let dtb_u_u1935 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1935))))))))

# 1310 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1857 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1857 then (let dtb_u_u1865 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") _u_ueffTok) in (let dtb_u_u1873 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1881 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u1882 = ((v_importClosureOf dtb_u_u1873) dtb_u_u1881) in (let dtb_u_u1883 = (((v_toolDepModsOf ctx) dtb_u_u1873) dtb_u_u1882) in (let dtb_u_u1884 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u1883) in (let dtb_u_u1885 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf ctx) dtb_u_u1873)) in (let dtb_u_u1886 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1883)))) else 0) in (let dtb_u_u1894 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) ctx) dtb_u_u1883) _u_ueffTok) in (match dtb_u_u1894 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1902 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") _u_ueffTok) in (let dtb_u_u1904 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1904))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1906) -> (let dtb_u_u1914 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") _u_ueffTok) in (let dtb_u_u1922 = (((Base_dWalk.v_mapEff_u_udirect (v_statOfClosureMod nFs)) dtb_u_u1883) _u_ueffTok) in (let dtb_u_u1924 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u1906; f_ToolContext_tcDepHashes = dtb_u_u1884; f_ToolContext_tcNeeded = dtb_u_u1882; f_ToolContext_tcOwnNames = dtb_u_u1885; f_ToolContext_tcStats = dtb_u_u1922 })) in dtb_u_u1924)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u1933 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") _u_ueffTok) in (let dtb_u_u1935 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1935)))))

# 1456 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded = (fun (dtb_u_u1937 : string) (dtb_u_u1938 : string) (dtb_u_u1939 : string) (dtb_u_u1940 : string) (dtb_u_u1946 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1947 : Driver_dIface.t_ModuleIface) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1946) = "") then (let dtb_u_u1949 = 0 in (Obj.repr ((fun (dtb_u_u1950 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1949)))) else (Obj.repr ((fun (dtb_u_u1955 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1958 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1937) dtb_u_u1938) dtb_u_u1939) dtb_u_u1940) dtb_u_u1946) dtb_u_u1955) in (match ((v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u1947)) dtb_u_u1958) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1960 = 0 in dtb_u_u1960)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1962) -> (let dtb_u_u1970 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u1937) dtb_u_u1939) dtb_u_u1946) dtb_u_u1955) in (let dtb_u_u1978 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u1937) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u1970; "/"; (dtb_u_u1962).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u1947))) dtb_u_u1955) in (let dtb_u_u1980 = 0 in dtb_u_u1980)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1456 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mi : Driver_dIface.t_ModuleIface) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1949 = 0 in dtb_u_u1949) else (let dtb_u_u1958 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (match ((v_findClosureMod (Driver_dIface.v_miNameOf mi)) dtb_u_u1958) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1960 = 0 in dtb_u_u1960)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1962) -> (let dtb_u_u1970 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u1978 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u1970; "/"; (dtb_u_u1962).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface mi))) _u_ueffTok) in (let dtb_u_u1980 = 0 in dtb_u_u1980)))
  | _ -> failwith "DT: impossible branch"
))))

# 1441 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface = (fun (dtb_u_u1982 : string) (dtb_u_u1983 : string) (dtb_u_u1984 : string) (dtb_u_u1985 : string) (dtb_u_u1991 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1992 : t_ToolContext) (dtb_u_u1993 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1994 : Driver_dDt.t_CheckedPackage) (dtb_u_u1995 : string) (dtb_u_u1996 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u1997 = (v_ifaceLocNorm dtb_u_u1991) in (let dtb_u_u1998 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1991)) dtb_u_u1996) (dtb_u_u1992).f_ToolContext_tcDepHashes) (dtb_u_u1994).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1993) (dtb_u_u1994).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1994).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1994).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1997) dtb_u_u1995) in (match dtb_u_u1998 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1999) -> (let dtb_u_u2001 = (Base_dDiag.C_Check_ErrC (dtb_u_u1999)) in (Obj.repr ((fun (dtb_u_u2002 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2001))))
  | Base_dDiag.C_Check_OkC (dtb_u_u2003) -> (Obj.repr ((fun (dtb_u_u2008 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2011 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u1982) dtb_u_u1983) dtb_u_u1984) dtb_u_u1985) dtb_u_u1991) dtb_u_u2003) dtb_u_u2008) in (let dtb_u_u2013 = (Base_dDiag.C_Check_OkC (dtb_u_u2003)) in dtb_u_u2013)))))
  | _ -> failwith "DT: impossible branch"
))))

# 1441 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1997 = (v_ifaceLocNorm ctx) in (let dtb_u_u1998 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) (tool).f_ToolContext_tcDepHashes) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1997) name) in (match dtb_u_u1998 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1999) -> (let dtb_u_u2001 = (Base_dDiag.C_Check_ErrC (dtb_u_u1999)) in dtb_u_u2001)
  | Base_dDiag.C_Check_OkC (dtb_u_u2003) -> (let dtb_u_u2011 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2003) _u_ueffTok) in (let dtb_u_u2013 = (Base_dDiag.C_Check_OkC (dtb_u_u2003)) in dtb_u_u2013))
  | _ -> failwith "DT: impossible branch"
))))

# 1613 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable = (fun (dtb_u_u2015 : string) (dtb_u_u2016 : string) (dtb_u_u2017 : string) (dtb_u_u2018 : string) (dtb_u_u2024 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2029 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2032 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2015) dtb_u_u2016) dtb_u_u2017) dtb_u_u2018) dtb_u_u2024) dtb_u_u2029) in (let dtb_u_u2034 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u2024) dtb_u_u2032)) in dtb_u_u2034))))))

# 1613 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2032 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2034 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u2032)) in dtb_u_u2034)))

# 1656 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u2036 : string) (dtb_u_u2037 : string) (dtb_u_u2038 : string) (dtb_u_u2039 : string) (dtb_u_u2045 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2050 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2053 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2036) dtb_u_u2037) dtb_u_u2038) dtb_u_u2039) dtb_u_u2045) dtb_u_u2050) in ((Obj.magic (((((v_ownCleanInfoWith dtb_u_u2036) dtb_u_u2038) dtb_u_u2039) dtb_u_u2045) dtb_u_u2053)) dtb_u_u2050))))))

# 1656 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2053 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) dtb_u_u2053)) _u_ueffTok)))

# 1722 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u2054 : string) (dtb_u_u2055 : string) (dtb_u_u2056 : string) (dtb_u_u2057 : string) (dtb_u_u2063 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2068 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2071 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2054) dtb_u_u2055) dtb_u_u2056) dtb_u_u2057) dtb_u_u2063) dtb_u_u2068) in (let dtb_u_u2079 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u2054) dtb_u_u2056) dtb_u_u2057) dtb_u_u2063)) ((v_selfModsOf dtb_u_u2063) dtb_u_u2071)) dtb_u_u2068) in (let dtb_u_u2080 = ((v_selfModsOf dtb_u_u2063) dtb_u_u2071) in (let dtb_u_u2081 = ((B_dData_dList.v_map v_modNameOf) dtb_u_u2080) in (let dtb_u_u2082 = (v_readIfaces dtb_u_u2079) in (let dtb_u_u2083 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2082) in (let dtb_u_u2084 = ((B_dData_dList.v_filter (fun (dtb_u_u2098 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2098) dtb_u_u2083)))) dtb_u_u2081) in (let dtb_u_u2085 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u2082) + 1)) B_dData_dList.C_List_Nil) dtb_u_u2082) in (let dtb_u_u2086 = ((B_dData_dList.v_filter (fun (dtb_u_u2097 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2097) dtb_u_u2084)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2097) dtb_u_u2085)) else false))) dtb_u_u2081) in (let dtb_u_u2087 = ((B_dData_dList.v_filter (fun (dtb_u_u2096 : string) -> ((B_dData_dList.v_memName dtb_u_u2096) dtb_u_u2085))) dtb_u_u2081) in (let dtb_u_u2088 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2063) in (let dtb_u_u2089 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u2093 : string) -> (String.concat "" ["explain "; dtb_u_u2088; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2093)); " hit"]))) dtb_u_u2086)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u2094 : string) -> (String.concat "" ["explain "; dtb_u_u2088; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2094)); " stale:no-iface"]))) dtb_u_u2084)) ((B_dData_dList.v_map (fun (dtb_u_u2095 : string) -> (String.concat "" ["explain "; dtb_u_u2088; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2095)); " stale:reexport-dirty"]))) dtb_u_u2087))) in (let dtb_u_u2091 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u2089) in dtb_u_u2091)))))))))))))))))

# 1722 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2071 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2079 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u2071)) _u_ueffTok) in (let dtb_u_u2080 = ((v_selfModsOf ctx) dtb_u_u2071) in (let dtb_u_u2081 = ((B_dData_dList.v_map v_modNameOf) dtb_u_u2080) in (let dtb_u_u2082 = (v_readIfaces dtb_u_u2079) in (let dtb_u_u2083 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2082) in (let dtb_u_u2084 = ((B_dData_dList.v_filter (fun (dtb_u_u2098 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2098) dtb_u_u2083)))) dtb_u_u2081) in (let dtb_u_u2085 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u2082) + 1)) B_dData_dList.C_List_Nil) dtb_u_u2082) in (let dtb_u_u2086 = ((B_dData_dList.v_filter (fun (dtb_u_u2097 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2097) dtb_u_u2084)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u2097) dtb_u_u2085)) else false))) dtb_u_u2081) in (let dtb_u_u2087 = ((B_dData_dList.v_filter (fun (dtb_u_u2096 : string) -> ((B_dData_dList.v_memName dtb_u_u2096) dtb_u_u2085))) dtb_u_u2081) in (let dtb_u_u2088 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u2089 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u2093 : string) -> (String.concat "" ["explain "; dtb_u_u2088; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2093)); " hit"]))) dtb_u_u2086)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u2094 : string) -> (String.concat "" ["explain "; dtb_u_u2088; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2094)); " stale:no-iface"]))) dtb_u_u2084)) ((B_dData_dList.v_map (fun (dtb_u_u2095 : string) -> (String.concat "" ["explain "; dtb_u_u2088; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u2095)); " stale:reexport-dirty"]))) dtb_u_u2087))) in (let dtb_u_u2091 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u2089) in dtb_u_u2091))))))))))))))

# 1740 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1740 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 1743 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModules = (fun (dtb_u_u2109 : string) (dtb_u_u2110 : string) (dtb_u_u2111 : string) (dtb_u_u2112 : string) (dtb_u_u2118 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2123 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2126 = ((((((v_ownCleanInfo_u_udirect dtb_u_u2109) dtb_u_u2110) dtb_u_u2111) dtb_u_u2112) dtb_u_u2118) dtb_u_u2123) in (let dtb_u_u2128 = dtb_u_u2126 in dtb_u_u2128))))))

# 1743 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModules_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2126 = ((((((v_ownCleanInfo_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2128 = dtb_u_u2126 in dtb_u_u2128)))

# 1756 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty = (fun (dtb_u_u2130 : string) (dtb_u_u2131 : string) (dtb_u_u2132 : string) (dtb_u_u2133 : string) (dtb_u_u2139 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2144 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2147 = ((((((v_ownCleanModules_u_udirect dtb_u_u2130) dtb_u_u2131) dtb_u_u2132) dtb_u_u2133) dtb_u_u2139) dtb_u_u2144) in (let dtb_u_u2149 = (match dtb_u_u2147 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2151) -> dtb_u_u2151
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2149))))))

# 1756 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2147 = ((((((v_ownCleanModules_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2149 = (match dtb_u_u2147 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2151) -> dtb_u_u2151
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2149)))

# 1473 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold = (fun (dtb_u_u2152 : string) (dtb_u_u2153 : string) (dtb_u_u2154 : string) (dtb_u_u2155 : string) (dtb_u_u2161 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2162 : Driver_dDt.t_CheckedPackage) (dtb_u_u2163 : string) (dtb_u_u2164 : Driver_dIface.t_SourceInfo) -> (Obj.repr ((fun (dtb_u_u2169 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2172 = ((((((v_cleanIfacesOrEmpty_u_udirect dtb_u_u2152) dtb_u_u2153) dtb_u_u2154) dtb_u_u2155) dtb_u_u2161) dtb_u_u2169) in (let dtb_u_u2180 = ((((((v_depIfaceHashTable_u_udirect dtb_u_u2152) dtb_u_u2153) dtb_u_u2154) dtb_u_u2155) dtb_u_u2161) dtb_u_u2169) in (let dtb_u_u2181 = (v_ifaceLocNorm dtb_u_u2161) in (let dtb_u_u2182 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2161)) dtb_u_u2164) dtb_u_u2180) (dtb_u_u2162).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2172) (dtb_u_u2162).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u2162).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u2162).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u2181) dtb_u_u2163) in (match dtb_u_u2182 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2183) -> (let dtb_u_u2185 = (Base_dDiag.C_Check_ErrC (dtb_u_u2183)) in dtb_u_u2185)
  | Base_dDiag.C_Check_OkC (dtb_u_u2187) -> (let dtb_u_u2195 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u2152) dtb_u_u2153) dtb_u_u2154) dtb_u_u2155) dtb_u_u2161) dtb_u_u2187) dtb_u_u2169) in (let dtb_u_u2197 = (Base_dDiag.C_Check_OkC (dtb_u_u2187)) in dtb_u_u2197))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1473 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u2172 = ((((((v_cleanIfacesOrEmpty_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2180 = ((((((v_depIfaceHashTable_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2181 = (v_ifaceLocNorm ctx) in (let dtb_u_u2182 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) dtb_u_u2180) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2172) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u2181) name) in (match dtb_u_u2182 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2183) -> (let dtb_u_u2185 = (Base_dDiag.C_Check_ErrC (dtb_u_u2183)) in dtb_u_u2185)
  | Base_dDiag.C_Check_OkC (dtb_u_u2187) -> (let dtb_u_u2195 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2187) _u_ueffTok) in (let dtb_u_u2197 = (Base_dDiag.C_Check_OkC (dtb_u_u2187)) in dtb_u_u2197))
  | _ -> failwith "DT: impossible branch"
))))))

# 1811 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u2199 : string) (dtb_u_u2200 : string) (dtb_u_u2204 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u2209 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2212 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u2200) (dtb_u_u2204).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u2209) in (let dtb_u_u2218 = Obj.obj ((((fun dtb_u_u2222 dtb_u_u2223 -> (Obj.repr ((fun (dtb_u_u2224 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2225 = Obj.obj (dtb_u_u2223) in (dtb_u_u2222 (dtb_u_u2225 dtb_u_u2224))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u2199) dtb_u_u2212))) in (let dtb_u_u2226 = (dtb_u_u2218 dtb_u_u2209) in (let dtb_u_u2232 = Obj.obj ((((fun dtb_u_u2236 dtb_u_u2237 -> (Obj.repr ((fun (dtb_u_u2238 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2239 = Obj.obj (dtb_u_u2237) in (dtb_u_u2236 (dtb_u_u2239 dtb_u_u2238))))))) (fun (dtb_u_u2240 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u2240))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u2199) dtb_u_u2212))) in (let dtb_u_u2241 = (dtb_u_u2232 dtb_u_u2209) in (let dtb_u_u2243 = { B_dData_dPair.f_Pair_first = (dtb_u_u2204).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u2212; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u2204).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u2226; Driver_dIface.f_SourceInfo_siSize = dtb_u_u2241 } } in dtb_u_u2243))))))))))

# 1811 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u2212 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u2218 = Obj.obj ((((fun dtb_u_u2222 dtb_u_u2223 -> (Obj.repr ((fun (dtb_u_u2224 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2225 = Obj.obj (dtb_u_u2223) in (dtb_u_u2222 (dtb_u_u2225 dtb_u_u2224))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u2212))) in (let dtb_u_u2226 = (dtb_u_u2218 _u_ueffTok) in (let dtb_u_u2232 = Obj.obj ((((fun dtb_u_u2236 dtb_u_u2237 -> (Obj.repr ((fun (dtb_u_u2238 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2239 = Obj.obj (dtb_u_u2237) in (dtb_u_u2236 (dtb_u_u2239 dtb_u_u2238))))))) (fun (dtb_u_u2240 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u2240))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u2212))) in (let dtb_u_u2241 = (dtb_u_u2232 _u_ueffTok) in (let dtb_u_u2243 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u2212; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u2226; Driver_dIface.f_SourceInfo_siSize = dtb_u_u2241 } } in dtb_u_u2243)))))))

# 1808 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1808 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 1826 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__381) -> true
  | _ -> failwith "DT: impossible branch"
))

# 778 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u2254 : string) (dtb_u_u2255 : string) (dtb_u_u2256 : string) (dtb_u_u2257 : string) (dtb_u_u2263 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2263) = "") then (let dtb_u_u2265 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2266 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2265)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u2263)) then (let dtb_u_u2268 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2269 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2268)))) else (Obj.repr ((fun (dtb_u_u2274 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2277 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2254) dtb_u_u2255) dtb_u_u2256) dtb_u_u2257) dtb_u_u2263) dtb_u_u2274) in (let dtb_u_u2279 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2277)) in dtb_u_u2279))))))))

# 778 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u2265 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2265) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u2268 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2268) else (let dtb_u_u2277 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2279 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2277)) in dtb_u_u2279)))))

# 1833 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 1105 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__384) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__384)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 1069 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u2288 : string) (dtb_u_u2289 : string) (dtb_u_u2293 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2294 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2295 : string) -> (Obj.repr ((fun (dtb_u_u2300 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2303 = (((((v_probePairs_u_udirect dtb_u_u2288) dtb_u_u2289) dtb_u_u2293) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u2295)) dtb_u_u2294)) dtb_u_u2300) in (let dtb_u_u2304 = ((B_dData_dList.v_map (fun (dtb_u_u2309 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u2309))))) dtb_u_u2303) in (let dtb_u_u2305 = ((B_dData_dList.v_map v_modNameOf) (((v_exportedDepModsOf dtb_u_u2293) dtb_u_u2295) dtb_u_u2294)) in (let dtb_u_u2307 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2305) dtb_u_u2304) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u2303))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u2307))))))))

# 1069 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u2303 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u2304 = ((B_dData_dList.v_map (fun (dtb_u_u2309 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u2309))))) dtb_u_u2303) in (let dtb_u_u2305 = ((B_dData_dList.v_map v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u2307 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2305) dtb_u_u2304) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u2303))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u2307)))))

# 1842 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__387) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__387) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__388)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1856 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u2314 : string) -> (Obj.repr ((fun (dtb_u_u2321 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2324 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2314) "VUNA_IFACE_WRITE") dtb_u_u2321) in (let dtb_u_u2326 = (dtb_u_u2324 <> "0") in dtb_u_u2326))))))

# 1856 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u2324 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u2326 = (dtb_u_u2324 <> "0") in dtb_u_u2326)))

# 1960 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__391, dtb__392) -> (if ((B_dData_dList.v_memName (dtb__391).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__392) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__391).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__392) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1977 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__393, dtb__394) -> (let h = (Driver_dIface.v_miIfaceHashOf dtb__393) in (let h2 = (Driver_dIface.v_hashOfIface dtb__393) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_miNameOf dtb__393); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__394) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1994 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_writeIfaceObjects = (fun (dtb_u_u2339 : string) (dtb_u_u2340 : string) (dtb_u_u2341 : string) (dtb_u_u2346 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2347 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2348 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u2348 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2349, dtb_u_u2350) -> (match ((v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u2349)) dtb_u_u2347) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_writeIfaceObjects dtb_u_u2339) dtb_u_u2340) dtb_u_u2341) dtb_u_u2346) dtb_u_u2347) dtb_u_u2350)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2351) -> (Obj.repr ((fun (dtb_u_u2356 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2359 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u2339) dtb_u_u2340) dtb_u_u2346) dtb_u_u2356) in (let dtb_u_u2367 = ((((v_readIfaceInEff_u_udirect dtb_u_u2339) dtb_u_u2359) (dtb_u_u2351).Loader_dClosure.f_ClosureMod_cmAddr) dtb_u_u2356) in (let dtb_u_u2368 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u2367) dtb_u_u2349) in (let dtb_u_u2376 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u2339) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2359; "/"; (dtb_u_u2351).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2368))) dtb_u_u2356) in (let dtb_u_u2384 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u2339) dtb_u_u2340) dtb_u_u2341) dtb_u_u2346) dtb_u_u2347) dtb_u_u2350) dtb_u_u2356) in (let dtb_u_u2386 = (if (dtb_u_u2376 > 0) then (dtb_u_u2384 + 1) else dtb_u_u2384) in dtb_u_u2386)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2389 = 0 in (Obj.repr ((fun (dtb_u_u2390 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2389))))
  | _ -> failwith "DT: impossible branch"
))
# 1994 "Vuna/Compiler/Driver/Compile.vuna"
and v_writeIfaceObjects_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2349, dtb_u_u2350) -> (match ((v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u2349)) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((v_writeIfaceObjects nFs) nEnv) nProcess) mc0) mc1) dtb_u_u2350)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2351) -> (let dtb_u_u2359 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) mc0) _u_ueffTok) in (let dtb_u_u2367 = ((((v_readIfaceInEff_u_udirect nFs) dtb_u_u2359) (dtb_u_u2351).Loader_dClosure.f_ClosureMod_cmAddr) _u_ueffTok) in (let dtb_u_u2368 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u2367) dtb_u_u2349) in (let dtb_u_u2376 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2359; "/"; (dtb_u_u2351).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2368))) _u_ueffTok) in (let dtb_u_u2384 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) mc0) mc1) dtb_u_u2350) _u_ueffTok) in (let dtb_u_u2386 = (if (dtb_u_u2376 > 0) then (dtb_u_u2384 + 1) else dtb_u_u2384) in dtb_u_u2386))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2389 = 0 in dtb_u_u2389)
  | _ -> failwith "DT: impossible branch"
))

# 2018 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u2391 : string) -> (Obj.repr ((fun (dtb_u_u2398 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2401 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2391) "VUNA_IFACE_SELFTEST") dtb_u_u2398) in (let dtb_u_u2403 = (dtb_u_u2401 = "1") in dtb_u_u2403))))))

# 2018 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u2401 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u2403 = (dtb_u_u2401 = "1") in dtb_u_u2403)))

# 1769 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u2405 : string) (dtb_u_u2408 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u2413 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2416 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u2405) dtb_u_u2413) in (let dtb_u_u2418 = (if dtb_u_u2416 then ((Driver_dIface.v_hashOfIface dtb_u_u2408) = (Driver_dIface.v_miIfaceHashOf dtb_u_u2408)) else true) in dtb_u_u2418))))))

# 1769 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u2416 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2418 = (if dtb_u_u2416 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_miIfaceHashOf m)) else true) in dtb_u_u2418)))

# 1386 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanSelfOk = (fun (dtb_u_u2420 : string) (dtb_u_u2421 : string) (dtb_u_u2425 : int) (dtb_u_u2426 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2427 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u2426 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2428, dtb_u_u2429) -> (Obj.repr ((fun (dtb_u_u2434 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2437 = (((v_payloadSelfOk_u_udirect dtb_u_u2421) dtb_u_u2428) dtb_u_u2434) in (let dtb_u_u2438 = (if dtb_u_u2437 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u2428))) else 0)) in (let dtb_u_u2446 = ((((v_sourceFresh_u_udirect dtb_u_u2420) dtb_u_u2425) (Driver_dIface.v_miSourceOf dtb_u_u2428)) dtb_u_u2434) in (let dtb_u_u2447 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u2428)) in (let dtb_u_u2448 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u2428)) in (let dtb_u_u2449 = (if (if (if dtb_u_u2446 then dtb_u_u2447 else false) then dtb_u_u2437 else false) then (B_dData_dBool.v_not dtb_u_u2448) else false) in (let dtb_u_u2450 = (if dtb_u_u2437 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u2451 = (if dtb_u_u2446 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u2452 = (if dtb_u_u2447 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u2453 = (if dtb_u_u2448 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk dtb_u_u2420) dtb_u_u2421) dtb_u_u2425) dtb_u_u2429) (if dtb_u_u2449 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u2428, dtb_u_u2427)) else dtb_u_u2427))) dtb_u_u2434))))))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2455 = (B_dData_dList.v_reverse dtb_u_u2427) in (Obj.repr ((fun (dtb_u_u2456 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2455))))
  | _ -> failwith "DT: impossible branch"
))
# 1386 "Vuna/Compiler/Driver/Compile.vuna"
and v_cleanSelfOk_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : int) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2428, dtb_u_u2429) -> (let dtb_u_u2437 = (((v_payloadSelfOk_u_udirect nEnv) dtb_u_u2428) _u_ueffTok) in (let dtb_u_u2438 = (if dtb_u_u2437 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u2428))) else 0)) in (let dtb_u_u2446 = ((((v_sourceFresh_u_udirect nFs) mc0) (Driver_dIface.v_miSourceOf dtb_u_u2428)) _u_ueffTok) in (let dtb_u_u2447 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u2428)) in (let dtb_u_u2448 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u2428)) in (let dtb_u_u2449 = (if (if (if dtb_u_u2446 then dtb_u_u2447 else false) then dtb_u_u2437 else false) then (B_dData_dBool.v_not dtb_u_u2448) else false) in (let dtb_u_u2450 = (if dtb_u_u2437 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u2451 = (if dtb_u_u2446 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u2452 = (if dtb_u_u2447 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u2453 = (if dtb_u_u2448 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk nFs) nEnv) mc0) dtb_u_u2429) (if dtb_u_u2449 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u2428, mc2)) else mc2))) _u_ueffTok)))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2455 = (B_dData_dList.v_reverse mc2) in dtb_u_u2455)
  | _ -> failwith "DT: impossible branch"
))

# 1380 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo = (fun (dtb_u_u2457 : string) (dtb_u_u2458 : string) (dtb_u_u2462 : int) (dtb_u_u2463 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u2464 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2465 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2470 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2473 = ((((((v_cleanSelfOk_u_udirect dtb_u_u2457) dtb_u_u2458) dtb_u_u2462) dtb_u_u2464) B_dData_dList.C_List_Nil) dtb_u_u2470) in (let dtb_u_u2475 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u2473) + 1)) dtb_u_u2463) dtb_u_u2473) dtb_u_u2465) in dtb_u_u2475))))))

# 1380 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo_u_udirect = (fun (nFs : string) (nEnv : string) (builtSec : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2473 = ((((((v_cleanSelfOk_u_udirect nFs) nEnv) builtSec) cands) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u2475 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u2473) + 1)) depTbl) dtb_u_u2473) cleanRev) in dtb_u_u2475)))

# 1352 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules = (fun (dtb_u_u2477 : string) (dtb_u_u2478 : string) (dtb_u_u2479 : string) (dtb_u_u2480 : string) (dtb_u_u2486 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2487 : t_ToolContext) (dtb_u_u2488 : int) (dtb_u_u2489 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2490 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2495 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2498 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2477) dtb_u_u2478) dtb_u_u2479) dtb_u_u2480) dtb_u_u2486) dtb_u_u2495) in (let dtb_u_u2499 = ((B_dData_dList.v_filter ((v_ownCleanWanted dtb_u_u2490) dtb_u_u2489)) ((v_selfModsOf dtb_u_u2486) dtb_u_u2498)) in (let dtb_u_u2500 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u2499)) in (let dtb_u_u2508 = (((((v_readIfaceListPartialEff_u_udirect dtb_u_u2477) dtb_u_u2479) dtb_u_u2486) dtb_u_u2499) dtb_u_u2495) in (let dtb_u_u2509 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u2508)) in ((Obj.magic ((((((v_toolCleanGo dtb_u_u2477) dtb_u_u2479) dtb_u_u2488) (dtb_u_u2487).f_ToolContext_tcDepHashes) dtb_u_u2508) B_dData_dList.C_List_Nil)) dtb_u_u2495))))))))))

# 1352 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (builtSec : int) (exclude : string B_dData_dMaybe.t_Maybe) (needed : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2498 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2499 = ((B_dData_dList.v_filter ((v_ownCleanWanted needed) exclude)) ((v_selfModsOf ctx) dtb_u_u2498)) in (let dtb_u_u2500 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u2499)) in (let dtb_u_u2508 = (((((v_readIfaceListPartialEff_u_udirect nFs) nEnv) ctx) dtb_u_u2499) _u_ueffTok) in (let dtb_u_u2509 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u2508)) in ((Obj.magic ((((((v_toolCleanGo nFs) nEnv) builtSec) (tool).f_ToolContext_tcDepHashes) dtb_u_u2508) B_dData_dList.C_List_Nil)) _u_ueffTok)))))))

# 1971 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u2510 : string) (dtb_u_u2513 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2518 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2521 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u2510) dtb_u_u2518) in (let dtb_u_u2523 = (if dtb_u_u2521 then (v_ifaceSelfCheckGo dtb_u_u2513) else true) in dtb_u_u2523))))))

# 1971 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2521 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2523 = (if dtb_u_u2521 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u2523)))

# 1874 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u2525 : string) (dtb_u_u2526 : string) (dtb_u_u2527 : string) (dtb_u_u2528 : string) (dtb_u_u2534 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2535 : Driver_dDt.t_CheckedPackage) (dtb_u_u2536 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2537 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2534) = "") then (let dtb_u_u2539 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2540 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2539)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u2534)) then (let dtb_u_u2542 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2543 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2542)))) else (Obj.repr ((fun (dtb_u_u2548 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2551 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u2525) dtb_u_u2527) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u2534)) dtb_u_u2548) in (let dtb_u_u2552 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u2560 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2526) dtb_u_u2548) in (let dtb_u_u2566 = Obj.obj ((match dtb_u_u2536 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2568) -> (let dtb_u_u2570 = dtb_u_u2568 in (Obj.repr ((fun (dtb_u_u2571 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2570))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u2525) dtb_u_u2526) dtb_u_u2527) dtb_u_u2528) dtb_u_u2534)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2572 = (dtb_u_u2566 dtb_u_u2548) in (let dtb_u_u2580 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2526) dtb_u_u2548) in (let dtb_u_u2588 = (((((v_ownSourceInfos_u_udirect dtb_u_u2525) dtb_u_u2527) dtb_u_u2534) dtb_u_u2572) dtb_u_u2548) in (let dtb_u_u2596 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2526) dtb_u_u2548) in (let dtb_u_u2597 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u2534) dtb_u_u2572)) in (let dtb_u_u2598 = ((v_selfModsOf dtb_u_u2534) dtb_u_u2572) in (let dtb_u_u2599 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2537) in (let dtb_u_u2600 = ((v_exportedOwnOf dtb_u_u2534) dtb_u_u2598) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2534)) dtb_u_u2588) dtb_u_u2597) (dtb_u_u2535).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2537) (dtb_u_u2535).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u2535).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u2535).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u2534)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2601) -> (let dtb_u_u2602 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u2601))) else 0) in (let dtb_u_u2604 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2604))
  | Base_dDiag.C_Check_OkC (dtb_u_u2606) -> (let dtb_u_u2614 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2526) dtb_u_u2548) in (let dtb_u_u2615 = ((v_missingNamesOf dtb_u_u2600) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2606)) in (let dtb_u_u2616 = ((B_dData_dList.v_filter (fun (dtb_u_u2661 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u2661)) dtb_u_u2599)))) dtb_u_u2606) in (if ((B_dData_dList.v_length dtb_u_u2615) > 0) then (let dtb_u_u2617 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2598)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u2600)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u2606)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u2615)])) else 0) in (let dtb_u_u2619 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2619)) else (let dtb_u_u2628 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u2527) dtb_u_u2616) dtb_u_u2548) in (if (B_dData_dBool.v_not dtb_u_u2628) then (let dtb_u_u2629 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u2616)))) else 0) in (let dtb_u_u2631 = (Base_dDiag.C_Check_OkC (dtb_u_u2606)) in dtb_u_u2631)) else (let dtb_u_u2640 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u2548) in (let dtb_u_u2648 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u2525) dtb_u_u2527) dtb_u_u2528) dtb_u_u2534) dtb_u_u2598) dtb_u_u2616) dtb_u_u2548) in (let dtb_u_u2656 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2526) dtb_u_u2548) in (let dtb_u_u2657 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u2648); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u2606)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2598)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2580 - dtb_u_u2560) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2596 - dtb_u_u2580) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2614 - dtb_u_u2596) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2656 - dtb_u_u2614) / 1000)); "ms"])) else 0) in (let dtb_u_u2659 = (Base_dDiag.C_Check_OkC (dtb_u_u2606)) in dtb_u_u2659)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1874 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u2539 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2539) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u2542 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2542) else (let dtb_u_u2551 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u2552 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u2560 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2566 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2568) -> (let dtb_u_u2570 = dtb_u_u2568 in (Obj.repr ((fun (dtb_u_u2571 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2570))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2572 = (dtb_u_u2566 _u_ueffTok) in (let dtb_u_u2580 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2588 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u2572) _u_ueffTok) in (let dtb_u_u2596 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2597 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u2572)) in (let dtb_u_u2598 = ((v_selfModsOf ctx) dtb_u_u2572) in (let dtb_u_u2599 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) clean) in (let dtb_u_u2600 = ((v_exportedOwnOf ctx) dtb_u_u2598) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u2588) dtb_u_u2597) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2601) -> (let dtb_u_u2602 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u2601))) else 0) in (let dtb_u_u2604 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2604))
  | Base_dDiag.C_Check_OkC (dtb_u_u2606) -> (let dtb_u_u2614 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2615 = ((v_missingNamesOf dtb_u_u2600) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2606)) in (let dtb_u_u2616 = ((B_dData_dList.v_filter (fun (dtb_u_u2661 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u2661)) dtb_u_u2599)))) dtb_u_u2606) in (if ((B_dData_dList.v_length dtb_u_u2615) > 0) then (let dtb_u_u2617 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2598)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u2600)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u2606)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u2615)])) else 0) in (let dtb_u_u2619 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2619)) else (let dtb_u_u2628 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u2616) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u2628) then (let dtb_u_u2629 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u2616)))) else 0) in (let dtb_u_u2631 = (Base_dDiag.C_Check_OkC (dtb_u_u2606)) in dtb_u_u2631)) else (let dtb_u_u2640 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u2648 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u2598) dtb_u_u2616) _u_ueffTok) in (let dtb_u_u2656 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2657 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u2648); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u2606)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2598)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2580 - dtb_u_u2560) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2596 - dtb_u_u2580) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2614 - dtb_u_u2596) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2656 - dtb_u_u2614) / 1000)); "ms"])) else 0) in (let dtb_u_u2659 = (Base_dDiag.C_Check_OkC (dtb_u_u2606)) in dtb_u_u2659)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1868 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u2662 : string) (dtb_u_u2663 : string) (dtb_u_u2664 : string) (dtb_u_u2665 : string) (dtb_u_u2671 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2672 : Driver_dDt.t_CheckedPackage) (dtb_u_u2673 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2674 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2679 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2682 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u2664) dtb_u_u2679) in (if (B_dData_dBool.v_not dtb_u_u2682) then (let dtb_u_u2684 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2684) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u2662) dtb_u_u2663) dtb_u_u2664) dtb_u_u2665) dtb_u_u2671) dtb_u_u2672) dtb_u_u2673) dtb_u_u2674)) dtb_u_u2679)))))))

# 1868 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2682 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u2682) then (let dtb_u_u2684 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2684) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 204 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u2686 : string) (dtb_u_u2687 : string) (dtb_u_u2688 : string) (dtb_u_u2689 : string) (dtb_u_u2695 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2696 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2697 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2698 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (dtb_u_u2699 : string) -> (match dtb_u_u2698 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2700) -> (match dtb_u_u2700 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2701; B_dData_dPair.f_Pair_second = dtb_u_u2702 } -> (Obj.repr ((fun (dtb_u_u2707 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2710 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u2686) dtb_u_u2687) dtb_u_u2688) dtb_u_u2689) dtb_u_u2695) dtb_u_u2702) dtb_u_u2696) dtb_u_u2697) dtb_u_u2707) in (match dtb_u_u2710 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2711) -> (let dtb_u_u2713 = (Base_dDiag.C_Check_ErrC (dtb_u_u2711)) in dtb_u_u2713)
  | Base_dDiag.C_Check_OkC (dtb_u_u2715) -> (let dtb_u_u2723 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u2686) dtb_u_u2688) dtb_u_u2689) dtb_u_u2695) dtb_u_u2699) (Driver_dSplit.v_canonicalTopo dtb_u_u2701)) dtb_u_u2707) in (let dtb_u_u2725 = (match dtb_u_u2723 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2727) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2727))
  | Base_dDiag.C_Check_OkC (dtb_u_u2728) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2728; B_dData_dPair.f_Pair_second = (dtb_u_u2702).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2725))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2729) -> (let dtb_u_u2731 = (Base_dDiag.C_Check_ErrC (dtb_u_u2729)) in (Obj.repr ((fun (dtb_u_u2732 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2731))))
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2700) -> (match dtb_u_u2700 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2701; B_dData_dPair.f_Pair_second = dtb_u_u2702 } -> (let dtb_u_u2710 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u2702) mc1) mc2) _u_ueffTok) in (match dtb_u_u2710 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2711) -> (let dtb_u_u2713 = (Base_dDiag.C_Check_ErrC (dtb_u_u2711)) in dtb_u_u2713)
  | Base_dDiag.C_Check_OkC (dtb_u_u2715) -> (let dtb_u_u2723 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u2701)) _u_ueffTok) in (let dtb_u_u2725 = (match dtb_u_u2723 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2727) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2727))
  | Base_dDiag.C_Check_OkC (dtb_u_u2728) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2728; B_dData_dPair.f_Pair_second = (dtb_u_u2702).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2725))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2729) -> (let dtb_u_u2731 = (Base_dDiag.C_Check_ErrC (dtb_u_u2729)) in dtb_u_u2731)
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u2733 : string) (dtb_u_u2734 : string) (dtb_u_u2735 : string) (dtb_u_u2736 : string) (dtb_u_u2737 : string) (dtb_u_u2744 : t_SplitInputs) (dtb_u_u2745 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2746 : string) (dtb_u_u2747 : bool) (dtb_u_u2748 : string) -> (Obj.repr ((fun (dtb_u_u2753 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2756 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u2733) dtb_u_u2735) dtb_u_u2736) dtb_u_u2737) dtb_u_u2745) dtb_u_u2744) dtb_u_u2753) in (let dtb_u_u2764 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2733) dtb_u_u2734) dtb_u_u2735) dtb_u_u2736) dtb_u_u2737) dtb_u_u2745) (dtb_u_u2744).f_SplitInputs_siDepIfaces) dtb_u_u2746) dtb_u_u2747) dtb_u_u2753) in ((Obj.magic (((((((((v_publishChecked dtb_u_u2733) dtb_u_u2735) dtb_u_u2736) dtb_u_u2737) dtb_u_u2745) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2744).f_SplitInputs_siClosure))) dtb_u_u2756) dtb_u_u2764) dtb_u_u2748)) dtb_u_u2753)))))))

# 193 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2756 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u2764 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u2756) dtb_u_u2764) outDir)) _u_ueffTok))))

# 189 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 189 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 233 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u2781 : string) (dtb_u_u2782 : string) (dtb_u_u2783 : string) (dtb_u_u2784 : string) (dtb_u_u2785 : string) (dtb_u_u2792 : t_SplitInputs) (dtb_u_u2793 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2794 : string) (dtb_u_u2795 : bool) (dtb_u_u2796 : string) -> (Obj.repr ((fun (dtb_u_u2801 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2804 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2781) dtb_u_u2782) dtb_u_u2783) dtb_u_u2784) dtb_u_u2785) dtb_u_u2793) (dtb_u_u2792).f_SplitInputs_siDepIfaces) dtb_u_u2794) dtb_u_u2795) dtb_u_u2801) in (let dtb_u_u2812 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u2781) dtb_u_u2782) dtb_u_u2784) dtb_u_u2785) dtb_u_u2793) dtb_u_u2794) dtb_u_u2795) dtb_u_u2801) in (let dtb_u_u2813 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u2794)) else 0) in (let dtb_u_u2819 = Obj.obj ((let dtb_u_u2822 = ((((v_auditCompare "compile") dtb_u_u2794) (v_splitSignatureOf dtb_u_u2804)) (v_splitSignatureOf dtb_u_u2812)) in (Obj.repr ((fun (dtb_u_u2823 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2822))))) in (let dtb_u_u2824 = (dtb_u_u2819 dtb_u_u2801) in (match dtb_u_u2824 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2825) -> (let dtb_u_u2827 = (Base_dDiag.C_Check_ErrC (dtb_u_u2825)) in dtb_u_u2827)
  | Base_dDiag.C_Check_OkC (dtb_u_u2829) -> ((Obj.magic (((((((((v_publishChecked dtb_u_u2781) dtb_u_u2783) dtb_u_u2784) dtb_u_u2785) dtb_u_u2793) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2792).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u2804) dtb_u_u2796)) dtb_u_u2801)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 233 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2804 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u2812 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u2813 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u2819 = Obj.obj ((let dtb_u_u2822 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u2804)) (v_splitSignatureOf dtb_u_u2812)) in (Obj.repr ((fun (dtb_u_u2823 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2822))))) in (let dtb_u_u2824 = (dtb_u_u2819 _u_ueffTok) in (match dtb_u_u2824 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2825) -> (let dtb_u_u2827 = (Base_dDiag.C_Check_ErrC (dtb_u_u2825)) in dtb_u_u2827)
  | Base_dDiag.C_Check_OkC (dtb_u_u2829) -> ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u2804) outDir)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 158 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u2830 : string) (dtb_u_u2831 : string) (dtb_u_u2832 : string) (dtb_u_u2833 : string) (dtb_u_u2834 : string) (dtb_u_u2841 : t_SplitInputs) (dtb_u_u2842 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2843 : string) (dtb_u_u2844 : bool) (dtb_u_u2845 : string) -> (Obj.repr ((fun (dtb_u_u2850 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2853 = ((v_ifaceAuditRequested_u_udirect dtb_u_u2833) dtb_u_u2850) in (if dtb_u_u2853 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u2830) dtb_u_u2831) dtb_u_u2832) dtb_u_u2833) dtb_u_u2834) dtb_u_u2841) dtb_u_u2842) dtb_u_u2843) dtb_u_u2844) dtb_u_u2845)) dtb_u_u2850) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u2830) dtb_u_u2831) dtb_u_u2832) dtb_u_u2833) dtb_u_u2834) dtb_u_u2841) dtb_u_u2842) dtb_u_u2843) dtb_u_u2844) dtb_u_u2845)) dtb_u_u2850)))))))

# 158 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2853 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2853 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 1864 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil))

# 1864 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1851 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) -> (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing))

# 1851 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) _u_ueffTok -> ((Obj.magic (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 2034 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u2877 : string) (dtb_u_u2878 : string) (dtb_u_u2879 : string) (dtb_u_u2880 : string) (dtb_u_u2886 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2887 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2888 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2889 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u2894 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2895 = Obj.obj (dtb_u_u2889) in (let dtb_u_u2897 = (dtb_u_u2895 dtb_u_u2894) in (match dtb_u_u2897 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2898) -> (let dtb_u_u2900 = (Base_dDiag.C_Check_ErrC (dtb_u_u2898)) in dtb_u_u2900)
  | Base_dDiag.C_Check_OkC (dtb_u_u2902) -> (let dtb_u_u2910 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u2877) dtb_u_u2878) dtb_u_u2879) dtb_u_u2880) dtb_u_u2886) (B_dData_dPair.v_secondOf dtb_u_u2902)) dtb_u_u2887) dtb_u_u2888) dtb_u_u2894) in (match dtb_u_u2910 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2911) -> (let dtb_u_u2913 = (Base_dDiag.C_Check_ErrC (dtb_u_u2911)) in dtb_u_u2913)
  | Base_dDiag.C_Check_OkC (dtb_u_u2915) -> (let dtb_u_u2917 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u2902); B_dData_dPair.f_Pair_second = dtb_u_u2915 })) in dtb_u_u2917)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 2034 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u2895 = Obj.obj (checked) in (let dtb_u_u2897 = (dtb_u_u2895 _u_ueffTok) in (match dtb_u_u2897 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2898) -> (let dtb_u_u2900 = (Base_dDiag.C_Check_ErrC (dtb_u_u2898)) in dtb_u_u2900)
  | Base_dDiag.C_Check_OkC (dtb_u_u2902) -> (let dtb_u_u2910 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dPair.v_secondOf dtb_u_u2902)) pre) clean) _u_ueffTok) in (match dtb_u_u2910 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2911) -> (let dtb_u_u2913 = (Base_dDiag.C_Check_ErrC (dtb_u_u2911)) in dtb_u_u2913)
  | Base_dDiag.C_Check_OkC (dtb_u_u2915) -> (let dtb_u_u2917 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u2902); B_dData_dPair.f_Pair_second = dtb_u_u2915 })) in dtb_u_u2917)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 2028 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 2028 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked)) _u_ueffTok))

# 1545 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe = (fun (dtb_u_u2931 : string) (dtb_u_u2932 : string) (dtb_u_u2933 : string) (dtb_u_u2934 : string) (dtb_u_u2940 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2941 : string) -> (let dtb_u_u2942 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u2947 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2950 = ((((((v_shadowClosureMods_u_udirect dtb_u_u2931) dtb_u_u2932) dtb_u_u2933) dtb_u_u2934) dtb_u_u2940) dtb_u_u2947) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u2931) dtb_u_u2932) dtb_u_u2933) dtb_u_u2934) dtb_u_u2940) dtb_u_u2950) (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u2931) dtb_u_u2933) dtb_u_u2934) dtb_u_u2940) dtb_u_u2941))) dtb_u_u2947)))))))

# 1545 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u2942 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u2950 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2950) (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry))) _u_ueffTok))))

# 2025 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked))

# 2025 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked)) _u_ueffTok))

# 2048 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u2962 : string) (dtb_u_u2963 : string) (dtb_u_u2964 : string) (dtb_u_u2969 : bool) (dtb_u_u2970 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2971 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u2969 then (let dtb_u_u2973 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u2974 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2973)))) else (Obj.repr ((fun (dtb_u_u2979 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2982 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2962) dtb_u_u2963) dtb_u_u2964) dtb_u_u2970) dtb_u_u2971) dtb_u_u2979) in (let dtb_u_u2984 = (match dtb_u_u2982 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2986) -> dtb_u_u2986
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2984)))))))

# 2048 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u2973 = B_dData_dList.C_List_Nil in dtb_u_u2973) else (let dtb_u_u2982 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u2984 = (match dtb_u_u2982 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2986) -> dtb_u_u2986
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2984))))

# 2110 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib = (fun (dtb_u_u2987 : string) (dtb_u_u2988 : string) (dtb_u_u2989 : string) (dtb_u_u2990 : string) (dtb_u_u2996 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2997 : string B_dData_dList.t_List) -> (let dtb_u_u2998 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u3003 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3006 = ((((((v_shadowClosureMods_u_udirect dtb_u_u2987) dtb_u_u2988) dtb_u_u2989) dtb_u_u2990) dtb_u_u2996) dtb_u_u3003) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u2987) dtb_u_u2988) dtb_u_u2989) dtb_u_u2990) dtb_u_u2996) dtb_u_u3006) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u2987) dtb_u_u2989) dtb_u_u2990) dtb_u_u2996) dtb_u_u2997))) dtb_u_u3003)))))))

# 2110 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2998 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u3006 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3006) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names))) _u_ueffTok))))

# 72 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u3007 : string) (dtb_u_u3008 : string) (dtb_u_u3009 : string) (dtb_u_u3010 : string) (dtb_u_u3016 : int) (dtb_u_u3017 : bool) (dtb_u_u3018 : bool) (dtb_u_u3019 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u3020 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u3017) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u3019)) in (Obj.repr ((fun (dtb_u_u3025 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3028 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u3007) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u3019)) dtb_u_u3025) in (if dtb_u_u3028 then (let dtb_u_u3036 = (((((((((v_checkUncachedExeAt_u_udirect dtb_u_u3007) dtb_u_u3008) dtb_u_u3009) dtb_u_u3010) dtb_u_u3016) dtb_u_u3018) dtb_u_u3020) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u3019)) dtb_u_u3025) in (let dtb_u_u3037 = dtb_u_u3036 in (match dtb_u_u3037 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3038) -> (match dtb_u_u3038 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3039; B_dData_dPair.f_Pair_second = dtb_u_u3040 } -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u3019) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3042 = (Base_dDiag.C_Check_OkC (dtb_u_u3039)) in dtb_u_u3042)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3044) -> (let dtb_u_u3052 = ((v_elabFullRequested_u_udirect dtb_u_u3009) dtb_u_u3025) in (let dtb_u_u3053 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u3044) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u3040)) in (if (if (B_dData_dBool.v_not dtb_u_u3052) then dtb_u_u3053 else false) then (let dtb_u_u3054 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3044)))) else 0) in (let dtb_u_u3056 = (Base_dDiag.C_Check_OkC (dtb_u_u3039)) in dtb_u_u3056)) else (let dtb_u_u3065 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u3007) dtb_u_u3008) dtb_u_u3009) dtb_u_u3010) dtb_u_u3016) false) dtb_u_u3020) dtb_u_u3044) dtb_u_u3025) in (let dtb_u_u3066 = dtb_u_u3065 in (match dtb_u_u3066 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3067) -> (match dtb_u_u3067 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3068; B_dData_dPair.f_Pair_second = dtb_u_u3069 } -> (let dtb_u_u3071 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u3039) dtb_u_u3068))) in dtb_u_u3071)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3073) -> (let dtb_u_u3075 = (Base_dDiag.C_Check_ErrC (dtb_u_u3073)) in dtb_u_u3075)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3077) -> (let dtb_u_u3079 = (Base_dDiag.C_Check_ErrC (dtb_u_u3077)) in dtb_u_u3079)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u3019) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3082 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u3019) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u3019)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u3019)) in dtb_u_u3082)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3084) -> (let dtb_u_u3092 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u3007) dtb_u_u3008) dtb_u_u3009) dtb_u_u3010) dtb_u_u3016) dtb_u_u3018) dtb_u_u3020) dtb_u_u3084) dtb_u_u3025) in (let dtb_u_u3093 = dtb_u_u3092 in (match dtb_u_u3093 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3094) -> (match dtb_u_u3094 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3095; B_dData_dPair.f_Pair_second = dtb_u_u3096 } -> (let dtb_u_u3098 = (Base_dDiag.C_Check_OkC (dtb_u_u3095)) in dtb_u_u3098)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3100) -> (let dtb_u_u3102 = (Base_dDiag.C_Check_ErrC (dtb_u_u3100)) in dtb_u_u3102)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
# 976 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u3104 : string) (dtb_u_u3105 : string) (dtb_u_u3106 : string) (dtb_u_u3107 : string) (dtb_u_u3113 : int) (dtb_u_u3114 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3115 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u3114).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3117 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u3118 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3117))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3119) -> (Obj.repr ((fun (dtb_u_u3124 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3127 = ((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u3104) dtb_u_u3105) dtb_u_u3106) dtb_u_u3107) dtb_u_u3113) dtb_u_u3114) dtb_u_u3115) dtb_u_u3124) in (match dtb_u_u3127 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3128 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u3130 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3130))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3132) -> (let dtb_u_u3134 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u3132))) in dtb_u_u3134)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 1040 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u3136 : string) (dtb_u_u3137 : string) (dtb_u_u3138 : string) (dtb_u_u3139 : string) (dtb_u_u3145 : int) (dtb_u_u3146 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3147 : string) -> (if (dtb_u_u3145 <= 0) then (let dtb_u_u3149 = false in (Obj.repr ((fun (dtb_u_u3150 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3149)))) else (match ((v_findDepPackage dtb_u_u3147) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u3146)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3152 = false in (Obj.repr ((fun (dtb_u_u3153 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3152))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3154) -> (let dtb_u_u3155 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u3147)) else 0) in (Obj.repr ((fun (dtb_u_u3160 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3163 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u3160) in (let dtb_u_u3171 = (((((((((v_checkPackageAt_u_udirect dtb_u_u3136) dtb_u_u3137) dtb_u_u3138) dtb_u_u3139) (dtb_u_u3145 - 1)) false) false) dtb_u_u3154) dtb_u_u3160) in (let dtb_u_u3173 = (match dtb_u_u3171 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3175) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u3176) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u3173)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 1058 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u3177 : string) (dtb_u_u3178 : string) (dtb_u_u3179 : string) (dtb_u_u3180 : string) (dtb_u_u3186 : int) (dtb_u_u3187 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3188 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3189 : string) -> (Obj.repr ((fun (dtb_u_u3194 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3197 = ((((((v_probeRequired_u_udirect dtb_u_u3177) dtb_u_u3179) dtb_u_u3187) dtb_u_u3188) dtb_u_u3189) dtb_u_u3194) in (match dtb_u_u3197 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3198) -> (let dtb_u_u3200 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3198)) in dtb_u_u3200)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3209 = ((((((((v_buildDepEffAt_u_udirect dtb_u_u3177) dtb_u_u3178) dtb_u_u3179) dtb_u_u3180) dtb_u_u3186) dtb_u_u3187) dtb_u_u3189) dtb_u_u3194) in (if dtb_u_u3209 then ((Obj.magic (((((v_probeRequired dtb_u_u3177) dtb_u_u3179) dtb_u_u3187) dtb_u_u3188) dtb_u_u3189)) dtb_u_u3194) else (let dtb_u_u3211 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3211)))
  | _ -> failwith "DT: impossible branch"
))))))
# 1078 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u3213 : string) (dtb_u_u3214 : string) (dtb_u_u3215 : string) (dtb_u_u3216 : string) (dtb_u_u3222 : int) (dtb_u_u3223 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3224 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3225 : string B_dData_dList.t_List) (dtb_u_u3226 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match dtb_u_u3225 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u3227, dtb_u_u3228) -> (Obj.repr ((fun (dtb_u_u3233 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3236 = (((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u3213) dtb_u_u3214) dtb_u_u3215) dtb_u_u3216) dtb_u_u3222) dtb_u_u3223) dtb_u_u3224) dtb_u_u3227) dtb_u_u3233) in (match dtb_u_u3236 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3238 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3238)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3240) -> ((Obj.magic (((((((((v_goPkgsAt dtb_u_u3213) dtb_u_u3214) dtb_u_u3215) dtb_u_u3216) dtb_u_u3222) dtb_u_u3223) dtb_u_u3224) dtb_u_u3228) ((B_dData_dList.v_append dtb_u_u3226) dtb_u_u3240))) dtb_u_u3233)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u3226) then (let dtb_u_u3241 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u3243 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u3244 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3243))))) else (let dtb_u_u3246 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3226)) in (Obj.repr ((fun (dtb_u_u3247 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3246)))))
  | _ -> failwith "DT: impossible branch"
))
# 1119 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 1493 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt = (fun (dtb_u_u3260 : string) (dtb_u_u3261 : string) (dtb_u_u3262 : string) (dtb_u_u3263 : string) (dtb_u_u3269 : int) (dtb_u_u3270 : bool) (dtb_u_u3271 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3272 : string) -> (Obj.repr ((fun (dtb_u_u3277 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3280 = ((v_elabFullRequested_u_udirect dtb_u_u3262) dtb_u_u3277) in (if dtb_u_u3280 then ((Obj.magic ((((((v_fullCheckExe dtb_u_u3260) dtb_u_u3261) dtb_u_u3262) dtb_u_u3263) dtb_u_u3271) dtb_u_u3272)) dtb_u_u3277) else (let dtb_u_u3288 = ((((((v_summaryClosureMods_u_udirect dtb_u_u3260) dtb_u_u3261) dtb_u_u3262) dtb_u_u3263) dtb_u_u3271) dtb_u_u3277) in (let dtb_u_u3296 = ((v_ifaceAuditRequested_u_udirect dtb_u_u3262) dtb_u_u3277) in (if dtb_u_u3296 then ((Obj.magic (((((((((v_auditCheckExeAt dtb_u_u3260) dtb_u_u3261) dtb_u_u3262) dtb_u_u3263) dtb_u_u3269) dtb_u_u3270) dtb_u_u3271) dtb_u_u3288) dtb_u_u3272)) dtb_u_u3277) else (let dtb_u_u3304 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u3260) dtb_u_u3261) dtb_u_u3262) dtb_u_u3263) dtb_u_u3269) dtb_u_u3270) dtb_u_u3271) dtb_u_u3288) dtb_u_u3272) dtb_u_u3277) in (let dtb_u_u3312 = (((((((v_cleanForWrite_u_udirect dtb_u_u3260) dtb_u_u3262) dtb_u_u3263) dtb_u_u3270) dtb_u_u3271) dtb_u_u3288) dtb_u_u3277) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u3260) dtb_u_u3261) dtb_u_u3262) dtb_u_u3263) dtb_u_u3271) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3288))) dtb_u_u3312) (let dtb_u_u3314 = dtb_u_u3304 in (Obj.repr ((fun (dtb_u_u3315 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3314)))))) dtb_u_u3277))))))))))))
# 1513 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt = (fun (dtb_u_u3316 : string) (dtb_u_u3317 : string) (dtb_u_u3318 : string) (dtb_u_u3319 : string) (dtb_u_u3325 : int) (dtb_u_u3326 : bool) (dtb_u_u3327 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3328 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3329 : string) -> (Obj.repr ((fun (dtb_u_u3334 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3337 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u3316) dtb_u_u3317) dtb_u_u3318) dtb_u_u3319) dtb_u_u3325) dtb_u_u3327) dtb_u_u3328) dtb_u_u3334) in (match dtb_u_u3337 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3338 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u3316) dtb_u_u3318) dtb_u_u3319) dtb_u_u3327) dtb_u_u3329)) dtb_u_u3334))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3339) -> (let dtb_u_u3347 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u3316) dtb_u_u3318) dtb_u_u3319) dtb_u_u3327) dtb_u_u3328) dtb_u_u3334) in (match dtb_u_u3347 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3348) -> (let dtb_u_u3349 = (if dtb_u_u3326 then B_dData_dList.C_List_Nil else dtb_u_u3348) in (let dtb_u_u3350 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3327)))) else 0) in (let dtb_u_u3351 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3349)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts dtb_u_u3316) dtb_u_u3318) dtb_u_u3319) dtb_u_u3327) dtb_u_u3329) dtb_u_u3339) dtb_u_u3349)) dtb_u_u3334))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3352 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3327)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts dtb_u_u3316) dtb_u_u3318) dtb_u_u3319) dtb_u_u3327) dtb_u_u3329) dtb_u_u3339)) dtb_u_u3334))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1555 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt = (fun (dtb_u_u3353 : string) (dtb_u_u3354 : string) (dtb_u_u3355 : string) (dtb_u_u3356 : string) (dtb_u_u3362 : int) (dtb_u_u3363 : bool) (dtb_u_u3364 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3365 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3366 : string) -> (Obj.repr ((fun (dtb_u_u3371 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3374 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u3353) dtb_u_u3354) dtb_u_u3355) dtb_u_u3356) dtb_u_u3362) dtb_u_u3363) dtb_u_u3364) dtb_u_u3365) dtb_u_u3366) dtb_u_u3371) in (let dtb_u_u3382 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect dtb_u_u3353) dtb_u_u3355) dtb_u_u3356) dtb_u_u3364) dtb_u_u3366) dtb_u_u3371) in (let dtb_u_u3383 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ dtb_u_u3366)) else 0) in (let dtb_u_u3389 = Obj.obj ((let dtb_u_u3392 = ((((v_auditCompare "check") dtb_u_u3366) (v_checkSignatureOf dtb_u_u3374)) (v_checkSignatureOf dtb_u_u3382)) in (Obj.repr ((fun (dtb_u_u3393 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3392))))) in (let dtb_u_u3394 = (dtb_u_u3389 dtb_u_u3371) in (match dtb_u_u3394 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3395) -> (let dtb_u_u3397 = (Base_dDiag.C_Check_ErrC (dtb_u_u3395)) in dtb_u_u3397)
  | Base_dDiag.C_Check_OkC (dtb_u_u3399) -> ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u3353) dtb_u_u3354) dtb_u_u3355) dtb_u_u3356) dtb_u_u3364) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3365))) (let dtb_u_u3401 = dtb_u_u3374 in (Obj.repr ((fun (dtb_u_u3402 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3401)))))) dtb_u_u3371)
  | _ -> failwith "DT: impossible branch"
))))))))))
# 2061 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt = (fun (dtb_u_u3403 : string) (dtb_u_u3404 : string) (dtb_u_u3405 : string) (dtb_u_u3406 : string) (dtb_u_u3412 : int) (dtb_u_u3413 : bool) (dtb_u_u3414 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3415 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3420 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3423 = ((v_elabFullRequested_u_udirect dtb_u_u3405) dtb_u_u3420) in (if dtb_u_u3423 then ((Obj.magic ((((((v_fullCheckLib dtb_u_u3403) dtb_u_u3404) dtb_u_u3405) dtb_u_u3406) dtb_u_u3414) dtb_u_u3415)) dtb_u_u3420) else (let dtb_u_u3431 = ((((((v_summaryClosureMods_u_udirect dtb_u_u3403) dtb_u_u3404) dtb_u_u3405) dtb_u_u3406) dtb_u_u3414) dtb_u_u3420) in (let dtb_u_u3439 = ((v_ifaceAuditRequested_u_udirect dtb_u_u3405) dtb_u_u3420) in (if dtb_u_u3439 then ((Obj.magic (((((((((v_auditCheckLibAt dtb_u_u3403) dtb_u_u3404) dtb_u_u3405) dtb_u_u3406) dtb_u_u3412) dtb_u_u3413) dtb_u_u3414) dtb_u_u3431) dtb_u_u3415)) dtb_u_u3420) else (let dtb_u_u3447 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u3403) dtb_u_u3404) dtb_u_u3405) dtb_u_u3406) dtb_u_u3412) dtb_u_u3413) dtb_u_u3414) dtb_u_u3431) dtb_u_u3415) dtb_u_u3420) in (let dtb_u_u3455 = (((((((v_cleanForWrite_u_udirect dtb_u_u3403) dtb_u_u3405) dtb_u_u3406) dtb_u_u3413) dtb_u_u3414) dtb_u_u3431) dtb_u_u3420) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u3403) dtb_u_u3404) dtb_u_u3405) dtb_u_u3406) dtb_u_u3414) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3431))) dtb_u_u3455) (let dtb_u_u3457 = dtb_u_u3447 in (Obj.repr ((fun (dtb_u_u3458 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3457)))))) dtb_u_u3420))))))))))))
# 2079 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt = (fun (dtb_u_u3459 : string) (dtb_u_u3460 : string) (dtb_u_u3461 : string) (dtb_u_u3462 : string) (dtb_u_u3468 : int) (dtb_u_u3469 : bool) (dtb_u_u3470 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3471 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3472 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3477 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3480 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u3459) dtb_u_u3460) dtb_u_u3461) dtb_u_u3462) dtb_u_u3468) dtb_u_u3470) dtb_u_u3471) dtb_u_u3477) in (match dtb_u_u3480 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3481 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u3459) dtb_u_u3461) dtb_u_u3462) dtb_u_u3470) dtb_u_u3472)) dtb_u_u3477))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3482) -> (let dtb_u_u3490 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u3459) dtb_u_u3461) dtb_u_u3462) dtb_u_u3470) dtb_u_u3471) dtb_u_u3477) in (match dtb_u_u3490 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3491) -> (let dtb_u_u3492 = (if dtb_u_u3469 then B_dData_dList.C_List_Nil else dtb_u_u3491) in (let dtb_u_u3493 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3470)))) else 0) in (let dtb_u_u3494 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3492)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts dtb_u_u3459) dtb_u_u3461) dtb_u_u3462) dtb_u_u3470) dtb_u_u3472) dtb_u_u3482) dtb_u_u3492)) dtb_u_u3477))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3495 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3470)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts dtb_u_u3459) dtb_u_u3461) dtb_u_u3462) dtb_u_u3470) dtb_u_u3472) dtb_u_u3482)) dtb_u_u3477))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 2118 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt = (fun (dtb_u_u3496 : string) (dtb_u_u3497 : string) (dtb_u_u3498 : string) (dtb_u_u3499 : string) (dtb_u_u3505 : int) (dtb_u_u3506 : bool) (dtb_u_u3507 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3508 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3509 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3514 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3517 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u3496) dtb_u_u3497) dtb_u_u3498) dtb_u_u3499) dtb_u_u3505) dtb_u_u3506) dtb_u_u3507) dtb_u_u3508) dtb_u_u3509) dtb_u_u3514) in (let dtb_u_u3525 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect dtb_u_u3496) dtb_u_u3498) dtb_u_u3499) dtb_u_u3507) dtb_u_u3509) dtb_u_u3514) in (let dtb_u_u3526 = (v_joinLines dtb_u_u3509) in (let dtb_u_u3527 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u3526)) else 0) in (let dtb_u_u3533 = Obj.obj ((let dtb_u_u3536 = ((((v_auditCompare "check-lib") dtb_u_u3526) (v_checkSignatureOf dtb_u_u3517)) (v_checkSignatureOf dtb_u_u3525)) in (Obj.repr ((fun (dtb_u_u3537 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3536))))) in (let dtb_u_u3538 = (dtb_u_u3533 dtb_u_u3514) in (match dtb_u_u3538 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3539) -> (let dtb_u_u3541 = (Base_dDiag.C_Check_ErrC (dtb_u_u3539)) in dtb_u_u3541)
  | Base_dDiag.C_Check_OkC (dtb_u_u3543) -> ((Obj.magic ((((((v_checkAndShadow dtb_u_u3496) dtb_u_u3497) dtb_u_u3498) dtb_u_u3499) dtb_u_u3507) (let dtb_u_u3545 = dtb_u_u3517 in (Obj.repr ((fun (dtb_u_u3546 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3545)))))) dtb_u_u3514)
  | _ -> failwith "DT: impossible branch"
)))))))))))
# 72 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (release : bool) (wantWarnings : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u3020 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u3028 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u3028 then (let dtb_u_u3036 = (((((((((v_checkUncachedExeAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u3020) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (let dtb_u_u3037 = dtb_u_u3036 in (match dtb_u_u3037 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3038) -> (match dtb_u_u3038 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3039; B_dData_dPair.f_Pair_second = dtb_u_u3040 } -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3042 = (Base_dDiag.C_Check_OkC (dtb_u_u3039)) in dtb_u_u3042)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3044) -> (let dtb_u_u3052 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u3053 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u3044) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u3040)) in (if (if (B_dData_dBool.v_not dtb_u_u3052) then dtb_u_u3053 else false) then (let dtb_u_u3054 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3044)))) else 0) in (let dtb_u_u3056 = (Base_dDiag.C_Check_OkC (dtb_u_u3039)) in dtb_u_u3056)) else (let dtb_u_u3065 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) false) dtb_u_u3020) dtb_u_u3044) _u_ueffTok) in (let dtb_u_u3066 = dtb_u_u3065 in (match dtb_u_u3066 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3067) -> (match dtb_u_u3067 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3068; B_dData_dPair.f_Pair_second = dtb_u_u3069 } -> (let dtb_u_u3071 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u3039) dtb_u_u3068))) in dtb_u_u3071)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3073) -> (let dtb_u_u3075 = (Base_dDiag.C_Check_ErrC (dtb_u_u3073)) in dtb_u_u3075)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3077) -> (let dtb_u_u3079 = (Base_dDiag.C_Check_ErrC (dtb_u_u3077)) in dtb_u_u3079)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3082 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u3082)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3084) -> (let dtb_u_u3092 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u3020) dtb_u_u3084) _u_ueffTok) in (let dtb_u_u3093 = dtb_u_u3092 in (match dtb_u_u3093 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3094) -> (match dtb_u_u3094 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u3095; B_dData_dPair.f_Pair_second = dtb_u_u3096 } -> (let dtb_u_u3098 = (Base_dDiag.C_Check_OkC (dtb_u_u3095)) in dtb_u_u3098)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u3100) -> (let dtb_u_u3102 = (Base_dDiag.C_Check_ErrC (dtb_u_u3100)) in dtb_u_u3102)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 976 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3117 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3117)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3119) -> (let dtb_u_u3127 = ((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3127 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3128 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u3130 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3130))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3132) -> (let dtb_u_u3134 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u3132))) in dtb_u_u3134)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 1040 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u3149 = false in dtb_u_u3149) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3152 = false in dtb_u_u3152)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3154) -> (let dtb_u_u3155 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u3163 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u3171 = (((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) (fuel - 1)) false) false) dtb_u_u3154) _u_ueffTok) in (let dtb_u_u3173 = (match dtb_u_u3171 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3175) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u3176) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u3173))))
  | _ -> failwith "DT: impossible branch"
)))
# 1058 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u3197 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u3197 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3198) -> (let dtb_u_u3200 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3198)) in dtb_u_u3200)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3209 = ((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u3209 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u3211 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3211)))
  | _ -> failwith "DT: impossible branch"
)))
# 1078 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : int) (mc1 : Frontend_dPackages_dPkg.t_PackageContext) (mc2 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u3227, dtb_u_u3228) -> (let dtb_u_u3236 = (((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u3227) _u_ueffTok) in (match dtb_u_u3236 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3238 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3238)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3240) -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u3228) ((B_dData_dList.v_append mc4) dtb_u_u3240))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc4) then (let dtb_u_u3241 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u3243 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3243)) else (let dtb_u_u3246 = (B_dData_dMaybe.C_Maybe_Just (mc4)) in dtb_u_u3246))
  | _ -> failwith "DT: impossible branch"
))
# 1119 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 1493 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u3280 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3280 then ((Obj.magic ((((((v_fullCheckExe nFs) nClock) nEnv) nProcess) ctx) entry)) _u_ueffTok) else (let dtb_u_u3288 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3296 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3296 then ((Obj.magic (((((((((v_auditCheckExeAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3288) entry)) _u_ueffTok) else (let dtb_u_u3304 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3288) entry) _u_ueffTok) in (let dtb_u_u3312 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u3288) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3288))) dtb_u_u3312) (let dtb_u_u3314 = dtb_u_u3304 in (Obj.repr ((fun (dtb_u_u3315 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3314)))))) _u_ueffTok)))))))))
# 1513 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u3337 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3337 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3338 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3339) -> (let dtb_u_u3347 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u3347 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3348) -> (let dtb_u_u3349 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u3348) in (let dtb_u_u3350 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u3351 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3349)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u3339) dtb_u_u3349)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3352 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u3339)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1555 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u3374 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) entry) _u_ueffTok) in (let dtb_u_u3382 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u3383 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ entry)) else 0) in (let dtb_u_u3389 = Obj.obj ((let dtb_u_u3392 = ((((v_auditCompare "check") entry) (v_checkSignatureOf dtb_u_u3374)) (v_checkSignatureOf dtb_u_u3382)) in (Obj.repr ((fun (dtb_u_u3393 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3392))))) in (let dtb_u_u3394 = (dtb_u_u3389 _u_ueffTok) in (match dtb_u_u3394 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3395) -> (let dtb_u_u3397 = (Base_dDiag.C_Check_ErrC (dtb_u_u3395)) in dtb_u_u3397)
  | Base_dDiag.C_Check_OkC (dtb_u_u3399) -> ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) (let dtb_u_u3401 = dtb_u_u3374 in (Obj.repr ((fun (dtb_u_u3402 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3401)))))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))
# 2061 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3423 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3423 then ((Obj.magic ((((((v_fullCheckLib nFs) nClock) nEnv) nProcess) ctx) names)) _u_ueffTok) else (let dtb_u_u3431 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3439 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3439 then ((Obj.magic (((((((((v_auditCheckLibAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3431) names)) _u_ueffTok) else (let dtb_u_u3447 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3431) names) _u_ueffTok) in (let dtb_u_u3455 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u3431) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3431))) dtb_u_u3455) (let dtb_u_u3457 = dtb_u_u3447 in (Obj.repr ((fun (dtb_u_u3458 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3457)))))) _u_ueffTok)))))))))
# 2079 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3480 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3480 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3481 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3482) -> (let dtb_u_u3490 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u3490 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3491) -> (let dtb_u_u3492 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u3491) in (let dtb_u_u3493 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u3494 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3492)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts nFs) nEnv) nProcess) ctx) names) dtb_u_u3482) dtb_u_u3492)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3495 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts nFs) nEnv) nProcess) ctx) names) dtb_u_u3482)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 2118 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3517 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) names) _u_ueffTok) in (let dtb_u_u3525 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) names) _u_ueffTok) in (let dtb_u_u3526 = (v_joinLines names) in (let dtb_u_u3527 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u3526)) else 0) in (let dtb_u_u3533 = Obj.obj ((let dtb_u_u3536 = ((((v_auditCompare "check-lib") dtb_u_u3526) (v_checkSignatureOf dtb_u_u3517)) (v_checkSignatureOf dtb_u_u3525)) in (Obj.repr ((fun (dtb_u_u3537 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3536))))) in (let dtb_u_u3538 = (dtb_u_u3533 _u_ueffTok) in (match dtb_u_u3538 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3539) -> (let dtb_u_u3541 = (Base_dDiag.C_Check_ErrC (dtb_u_u3539)) in dtb_u_u3541)
  | Base_dDiag.C_Check_OkC (dtb_u_u3543) -> ((Obj.magic ((((((v_checkAndShadow nFs) nClock) nEnv) nProcess) ctx) (let dtb_u_u3545 = dtb_u_u3517 in (Obj.repr ((fun (dtb_u_u3546 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3545)))))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))))

# 68 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun nFs nClock nEnv nProcess -> (((((v_checkPackageAt nFs) nClock) nEnv) nProcess) 64))

# 68 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueta6 _u_ueffTok -> ((Obj.magic (((((((v_checkPackage _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5) _u_ueta6)) _u_ueffTok))

# 973 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun nFs nClock nEnv nProcess -> (((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) 64))

# 973 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueffTok -> ((Obj.magic ((((((v_depIfacesOfWith _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5)) _u_ueffTok))

# 965 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf = (fun (dtb_u_u3565 : string) (dtb_u_u3566 : string) (dtb_u_u3567 : string) (dtb_u_u3568 : string) (dtb_u_u3574 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3579 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3582 = ((((((v_ifaceModsEff_u_udirect dtb_u_u3565) dtb_u_u3566) dtb_u_u3567) dtb_u_u3568) dtb_u_u3574) dtb_u_u3579) in ((Obj.magic ((((((v_depIfacesOfWith dtb_u_u3565) dtb_u_u3566) dtb_u_u3567) dtb_u_u3568) dtb_u_u3574) dtb_u_u3582)) dtb_u_u3579))))))

# 965 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3582 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_depIfacesOfWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3582)) _u_ueffTok)))

# 1124 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForCheck = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx))

# 1124 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForCheck_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> ((Obj.magic (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok))

# 1208 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool = (fun (dtb_u_u3593 : string) (dtb_u_u3594 : string) (dtb_u_u3595 : string) (dtb_u_u3596 : string) (dtb_u_u3602 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3607 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3610 = ((v_toolEnabled_u_udirect dtb_u_u3595) dtb_u_u3607) in (if dtb_u_u3610 then ((Obj.magic (((((v_depIfacesOf dtb_u_u3593) dtb_u_u3594) dtb_u_u3595) dtb_u_u3596) dtb_u_u3602)) dtb_u_u3607) else (let dtb_u_u3612 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3612)))))))

# 1208 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3610 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3610 then ((Obj.magic (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok) else (let dtb_u_u3612 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3612))))

# 2137 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u3614 : string) (dtb_u_u3615 : string) (dtb_u_u3616 : string) (dtb_u_u3617 : string) (dtb_u_u3623 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3628 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3631 = ((((((v_ifaceModsEff_u_udirect dtb_u_u3614) dtb_u_u3615) dtb_u_u3616) dtb_u_u3617) dtb_u_u3623) dtb_u_u3628) in (let dtb_u_u3639 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u3614) dtb_u_u3615) dtb_u_u3616) dtb_u_u3617) dtb_u_u3623) dtb_u_u3631) dtb_u_u3628) in (let dtb_u_u3641 = { f_SplitInputs_siClosure = dtb_u_u3631; f_SplitInputs_siDepIfaces = dtb_u_u3639 } in dtb_u_u3641)))))))

# 2137 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3631 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3639 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3631) _u_ueffTok) in (let dtb_u_u3641 = { f_SplitInputs_siClosure = dtb_u_u3631; f_SplitInputs_siDepIfaces = dtb_u_u3639 } in dtb_u_u3641))))

# 150 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u3643 : string) (dtb_u_u3644 : string) (dtb_u_u3645 : string) (dtb_u_u3646 : string) (dtb_u_u3647 : string) (dtb_u_u3654 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3655 : string) (dtb_u_u3656 : bool) (dtb_u_u3657 : string) -> (Obj.repr ((fun (dtb_u_u3662 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3665 = ((((((v_splitInputsOf_u_udirect dtb_u_u3643) dtb_u_u3645) dtb_u_u3646) dtb_u_u3647) dtb_u_u3654) dtb_u_u3662) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u3643) dtb_u_u3644) dtb_u_u3645) dtb_u_u3646) dtb_u_u3647) dtb_u_u3665) dtb_u_u3654) dtb_u_u3655) dtb_u_u3656) dtb_u_u3657)) dtb_u_u3662))))))

# 150 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u3665 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u3665) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 1239 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepIfaces = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__595; f_ToolContext_tcDepHashes = dtb__596; f_ToolContext_tcNeeded = dtb__597; f_ToolContext_tcOwnNames = dtb__598; f_ToolContext_tcStats = dtb__599 } -> dtb__595
  | _ -> failwith "DT: impossible branch"
))

# 1240 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepHashes = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__600; f_ToolContext_tcDepHashes = dtb__601; f_ToolContext_tcNeeded = dtb__602; f_ToolContext_tcOwnNames = dtb__603; f_ToolContext_tcStats = dtb__604 } -> dtb__601
  | _ -> failwith "DT: impossible branch"
))

# 1241 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcNeeded = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__605; f_ToolContext_tcDepHashes = dtb__606; f_ToolContext_tcNeeded = dtb__607; f_ToolContext_tcOwnNames = dtb__608; f_ToolContext_tcStats = dtb__609 } -> dtb__607
  | _ -> failwith "DT: impossible branch"
))

# 1244 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcOwnNames = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__610; f_ToolContext_tcDepHashes = dtb__611; f_ToolContext_tcNeeded = dtb__612; f_ToolContext_tcOwnNames = dtb__613; f_ToolContext_tcStats = dtb__614 } -> dtb__613
  | _ -> failwith "DT: impossible branch"
))

# 1245 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcStats = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__615; f_ToolContext_tcDepHashes = dtb__616; f_ToolContext_tcNeeded = dtb__617; f_ToolContext_tcOwnNames = dtb__618; f_ToolContext_tcStats = dtb__619 } -> dtb__619
  | _ -> failwith "DT: impossible branch"
))

# 2133 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__620; f_SplitInputs_siDepIfaces = dtb__621 } -> dtb__620
  | _ -> failwith "DT: impossible branch"
))

# 2134 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__622; f_SplitInputs_siDepIfaces = dtb__623 } -> dtb__623
  | _ -> failwith "DT: impossible branch"
))
