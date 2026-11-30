open Vuna_runtime
type t_ToolContext = { f_ToolContext_tcDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List; f_ToolContext_tcDepHashes : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_ToolContext_tcNeeded : string B_dData_dList.t_List; f_ToolContext_tcOwnNames : string B_dData_dList.t_List; f_ToolContext_tcStats : Driver_dIface.t_SourceInfo B_dData_dList.t_List }
and t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosure.t_ClosureMod B_dData_dList.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe }

# 130 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ensureDirPathFuel = (fun (dtb_u_u1 : string) (dtb_u_u2 : string) (dtb_u_u6 : int) (dtb_u_u7 : string) -> (if (dtb_u_u6 <= 0) then (let dtb_u_u9 = 0 in (Obj.repr ((fun (dtb_u_u10 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u9)))) else (if (if (if (dtb_u_u7 = "") then true else (dtb_u_u7 = ".")) then true else (dtb_u_u7 = "/")) then (let dtb_u_u12 = 0 in (Obj.repr ((fun (dtb_u_u13 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u12)))) else (Obj.repr ((fun (dtb_u_u18 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u21 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1) dtb_u_u7) dtb_u_u18) in (if dtb_u_u21 then (let dtb_u_u23 = 0 in dtb_u_u23) else (let dtb_u_u32 = (((((v_ensureDirPathFuel_u_udirect dtb_u_u1) dtb_u_u2) (dtb_u_u6 - 1)) (Base_dSource.v_parentOfPath dtb_u_u7)) dtb_u_u18) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u1) dtb_u_u7)) dtb_u_u18))))))))))
# 130 "Vuna/Compiler/Driver/Compile.vuna"
and v_ensureDirPathFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u9 = 0 in dtb_u_u9) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u12 = 0 in dtb_u_u12) else (let dtb_u_u21 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u21 then (let dtb_u_u23 = 0 in dtb_u_u23) else (let dtb_u_u32 = (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) (fuel - 1)) (Base_dSource.v_parentOfPath path)) _u_ueffTok) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))

# 127 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_ensureDirPathFuel nFs) nProcess) 256) path))

# 127 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> ((Obj.magic ((((v_ensureDirPathFuel nFs) nProcess) 256) path)) _u_ueffTok))

# 169 "Vuna/Compiler/Driver/Compile.vuna"
let v_modHashPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = (m).Loader_dClosure.f_ClosureMod_cmAddr })

# 182 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__4)
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((Driver_dDt.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u55) -> ((Obj.magic ((((((((Driver_dDt.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u55)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 250 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u56 : string) (dtb_u_u59 : string) (dtb_u_u60 : string) -> (Obj.repr ((fun (dtb_u_u65 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u56) dtb_u_u59) dtb_u_u65) in (if (dtb_u_u76 = dtb_u_u60) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u56) dtb_u_u59) dtb_u_u60)) dtb_u_u65)))))))

# 250 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u68 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u68 then (let dtb_u_u76 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u76 = content) then (let dtb_u_u78 = 0 in dtb_u_u78) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) path) content)) _u_ueffTok))))

# 291 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u85 : string) (dtb_u_u86 : string) -> (let dtb_u_u87 = (dtb_u_u85 ^ "/ffi") in (Obj.repr ((fun (dtb_u_u92 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u80) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 dtb_u_u92) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u80) dtb_u_u87) dtb_u_u92) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect dtb_u_u80) dtb_u_u81) (dtb_u_u86 ^ "/ffi")) dtb_u_u92) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u80) (String.concat "" [dtb_u_u87; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile dtb_u_u80) (String.concat "" [dtb_u_u86; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) dtb_u_u92) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147))))))))))

# 291 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u87 = (ctxDir ^ "/ffi") in (let dtb_u_u95 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u101 = Obj.obj ((if dtb_u_u95 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u87) else (let dtb_u_u104 = false in (Obj.repr ((fun (dtb_u_u105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u104)))))) in (let dtb_u_u106 = (dtb_u_u101 _u_ueffTok) in (if (if dtb_u_u95 then dtb_u_u106 else false) then (let dtb_u_u114 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u87) _u_ueffTok) in (let dtb_u_u115 = ((B_dData_dList.v_filter (fun (dtb_u_u145 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u145))) dtb_u_u114) in (let dtb_u_u123 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u140 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u131 : string) -> (Obj.repr ((fun (dtb_u_u136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u87; "/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u136) in ((Obj.magic (((B_dEffect_dFs.v_fsWriteFile nFs) (String.concat "" [outDir; "/ffi/"; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u131))])) dtb_u_u139)) dtb_u_u136))))))) dtb_u_u115) _u_ueffTok) in (let dtb_u_u142 = ((B_dData_dList.v_map (fun (dtb_u_u144 : string) -> ("ffi/" ^ ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u144))))) dtb_u_u115) in dtb_u_u142))))) else (let dtb_u_u147 = B_dData_dList.C_List_Nil in dtb_u_u147)))))))

# 325 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaSchema = 2

# 328 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaFileName = "build-meta.json"

# 339 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = (m).Loader_dClosure.f_ClosureMod_cmKey })

# 332 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootSources = (fun (dtb_u_u150 : string) (dtb_u_u153 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u158 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u161 = (((((Driver_dCompile_dScan.v_scanRootsEff_u_udirect dtb_u_u150) Driver_dCompile_dScan.C_ScanMode_ScanDigest) (B_dData_dList.C_List__x58__x58_ (dtb_u_u153, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) dtb_u_u158) in (let dtb_u_u162 = ((B_dData_dList.v_map v_closurePairOf) dtb_u_u161) in (let dtb_u_u164 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u166 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u167 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u166))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u167))))) dtb_u_u162) in dtb_u_u164)))))))

# 332 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootSources_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u161 = (((((Driver_dCompile_dScan.v_scanRootsEff_u_udirect nFs) Driver_dCompile_dScan.C_ScanMode_ScanDigest) (B_dData_dList.C_List__x58__x58_ (root, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u162 = ((B_dData_dList.v_map v_closurePairOf) dtb_u_u161) in (let dtb_u_u164 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u166 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u167 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u166))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u167))))) dtb_u_u162) in dtb_u_u164))))

# 348 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_closureHashOf = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__24) -> (match dtb__23 with
  | { B_dData_dPair.f_Pair_first = dtb__25; B_dData_dPair.f_Pair_second = dtb__26 } -> ((v_closureHashOf dtb__24) ((mc1 * 1000003) + dtb__26))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 342 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootHash = (fun (dtb_u_u174 : string) (dtb_u_u177 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u182 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u185 = (((v_rootSources_u_udirect dtb_u_u174) dtb_u_u177) dtb_u_u182) in (let dtb_u_u187 = ((v_closureHashOf dtb_u_u185) 0) in dtb_u_u187))))))

# 342 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootHash_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u185 = (((v_rootSources_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u187 = ((v_closureHashOf dtb_u_u185) 0) in dtb_u_u187)))

# 353 "Vuna/Compiler/Driver/Compile.vuna"
let v_entrySource = (fun (dtb_u_u189 : string) (dtb_u_u192 : string) -> (Obj.repr ((fun (dtb_u_u197 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u200 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u189) dtb_u_u192) dtb_u_u197) in (let dtb_u_u202 = { B_dData_dPair.f_Pair_first = "<entry>"; B_dData_dPair.f_Pair_second = (Driver_dCompile_dScan.v_textHash dtb_u_u200) } in dtb_u_u202))))))

# 353 "Vuna/Compiler/Driver/Compile.vuna"
let v_entrySource_u_udirect = (fun (nFs : string) (entry : string) _u_ueffTok -> (let dtb_u_u200 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u202 = { B_dData_dPair.f_Pair_first = "<entry>"; B_dData_dPair.f_Pair_second = (Driver_dCompile_dScan.v_textHash dtb_u_u200) } in dtb_u_u202)))

# 360 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownRootsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> ((B_dData_dList.v_filter (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((Frontend_dPackages_dPkg.v_rootName r) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))) (Frontend_dPackages_dPkg.v_contextRoots ctx)))

# 363 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextSources = (fun (dtb_u_u206 : string) (dtb_u_u209 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u210 : string) -> (Obj.repr ((fun (dtb_u_u215 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u218 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources dtb_u_u206)) (v_ownRootsOf dtb_u_u209)) dtb_u_u215) in (let dtb_u_u226 = (((v_entrySource_u_udirect dtb_u_u206) dtb_u_u210) dtb_u_u215) in (let dtb_u_u228 = ((B_dData_dList.v_append dtb_u_u218) (B_dData_dList.C_List__x58__x58_ (dtb_u_u226, B_dData_dList.C_List_Nil))) in dtb_u_u228)))))))

# 363 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextSources_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u218 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources nFs)) (v_ownRootsOf ctx)) _u_ueffTok) in (let dtb_u_u226 = (((v_entrySource_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u228 = ((B_dData_dList.v_append dtb_u_u218) (B_dData_dList.C_List__x58__x58_ (dtb_u_u226, B_dData_dList.C_List_Nil))) in dtb_u_u228))))

# 371 "Vuna/Compiler/Driver/Compile.vuna"
let v_dependencyHashes = (fun (dtb_u_u230 : string) (dtb_u_u233 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u233) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u235 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u236 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u235))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u237, dtb_u_u238) -> (Obj.repr ((fun (dtb_u_u243 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u258 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u246 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u251 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u254 = (((v_rootHash_u_udirect dtb_u_u230) dtb_u_u246) dtb_u_u251) in (let dtb_u_u256 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName dtb_u_u246); B_dData_dPair.f_Pair_second = dtb_u_u254 } in dtb_u_u256))))))) dtb_u_u238) dtb_u_u243) in (let dtb_u_u260 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u262 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u263 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u262))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u263))))) dtb_u_u258) in dtb_u_u260)))))
  | _ -> failwith "DT: impossible branch"
))

# 371 "Vuna/Compiler/Driver/Compile.vuna"
let v_dependencyHashes_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextRoots ctx) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u235 = B_dData_dList.C_List_Nil in dtb_u_u235)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u237, dtb_u_u238) -> (let dtb_u_u258 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u246 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u251 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u254 = (((v_rootHash_u_udirect nFs) dtb_u_u246) dtb_u_u251) in (let dtb_u_u256 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName dtb_u_u246); B_dData_dPair.f_Pair_second = dtb_u_u254 } in dtb_u_u256))))))) dtb_u_u238) _u_ueffTok) in (let dtb_u_u260 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u262 : (string, int) B_dData_dPair.t_Pair) (dtb_u_u263 : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u262))) (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u263))))) dtb_u_u258) in dtb_u_u260))
  | _ -> failwith "DT: impossible branch"
))

# 393 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilerClosureModule = "Vuna.Compiler.Loader.Fingerprint"

# 419 "Vuna/Compiler/Driver/Compile.vuna"
let v_manifestIdentityOf = (fun (dtb_u_u264 : string) (dtb_u_u267 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u268 : int) -> (let dtb_u_u269 = ((Frontend_dPackages_dPkg.v_rootDir dtb_u_u267) ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u274 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u277 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u264) dtb_u_u269) dtb_u_u274) in (let dtb_u_u283 = Obj.obj ((if dtb_u_u277 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u264) dtb_u_u269) else (let dtb_u_u286 = "" in (Obj.repr ((fun (dtb_u_u287 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u286)))))) in (let dtb_u_u288 = (dtb_u_u283 dtb_u_u274) in (let dtb_u_u290 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName dtb_u_u267); B_dData_dPair.f_Pair_second = (String.concat "" ["manifest:"; (string_of_int (Driver_dCompile_dScan.v_textHash dtb_u_u288)); ":"; (string_of_int dtb_u_u268)]) } in dtb_u_u290)))))))))

# 419 "Vuna/Compiler/Driver/Compile.vuna"
let v_manifestIdentityOf_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) (h : int) _u_ueffTok -> (let dtb_u_u269 = ((Frontend_dPackages_dPkg.v_rootDir root) ^ "/vuna.toml") in (let dtb_u_u277 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u269) _u_ueffTok) in (let dtb_u_u283 = Obj.obj ((if dtb_u_u277 then ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u269) else (let dtb_u_u286 = "" in (Obj.repr ((fun (dtb_u_u287 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u286)))))) in (let dtb_u_u288 = (dtb_u_u283 _u_ueffTok) in (let dtb_u_u290 = { B_dData_dPair.f_Pair_first = (Frontend_dPackages_dPkg.v_rootName root); B_dData_dPair.f_Pair_second = (String.concat "" ["manifest:"; (string_of_int (Driver_dCompile_dScan.v_textHash dtb_u_u288)); ":"; (string_of_int h)]) } in dtb_u_u290))))))

# 430 "Vuna/Compiler/Driver/Compile.vuna"
let v_depRootIdentityEff = (fun (dtb_u_u292 : string) (dtb_u_u293 : string) (dtb_u_u294 : string) (dtb_u_u299 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u304 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u307 = (((v_rootHash_u_udirect dtb_u_u292) dtb_u_u299) dtb_u_u304) in (let dtb_u_u308 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["dep-identity="; (Frontend_dPackages_dPkg.v_rootName dtb_u_u299); " verdict=manifest src="; (string_of_int dtb_u_u307)])) else 0) in ((Obj.magic (((v_manifestIdentityOf dtb_u_u292) dtb_u_u299) dtb_u_u307)) dtb_u_u304)))))))

# 430 "Vuna/Compiler/Driver/Compile.vuna"
let v_depRootIdentityEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u307 = (((v_rootHash_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u308 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["dep-identity="; (Frontend_dPackages_dPkg.v_rootName root); " verdict=manifest src="; (string_of_int dtb_u_u307)])) else 0) in ((Obj.magic (((v_manifestIdentityOf nFs) root) dtb_u_u307)) _u_ueffTok))))

# 438 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIdentitiesEff = (fun (dtb_u_u309 : string) (dtb_u_u310 : string) (dtb_u_u311 : string) (dtb_u_u316 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u316) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u318 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u319 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u318))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u320, dtb_u_u321) -> ((Base_dWalk.v_mapEff (((v_depRootIdentityEff dtb_u_u309) dtb_u_u310) dtb_u_u311)) dtb_u_u321)
  | _ -> failwith "DT: impossible branch"
))

# 438 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIdentitiesEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextRoots ctx) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u318 = B_dData_dList.C_List_Nil in dtb_u_u318)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u320, dtb_u_u321) -> ((Obj.magic ((Base_dWalk.v_mapEff (((v_depRootIdentityEff nFs) nEnv) nProcess)) dtb_u_u321)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 447 "Vuna/Compiler/Driver/Compile.vuna"
let v_pairText = (fun (p : (string, string) B_dData_dPair.t_Pair) -> (String.concat "" [(B_dData_dPair.v_firstOf p); "="; (B_dData_dPair.v_secondOf p)]))

# 444 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIdentitiesHash = (fun (pairs : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("dep-identities", ((B_dData_dList.v_map v_pairText) pairs)))))

# 397 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildIdForEff = (fun (dtb_u_u324 : string) (dtb_u_u325 : string) (dtb_u_u326 : string) (dtb_u_u331 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u336 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u339 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources dtb_u_u324)) (v_ownRootsOf dtb_u_u331)) dtb_u_u336) in (if ((B_dData_dList.v_memName v_compilerClosureModule) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb_u_u339)) then (let dtb_u_u347 = (((((v_depIdentitiesEff_u_udirect dtb_u_u324) dtb_u_u325) dtb_u_u326) dtb_u_u331) dtb_u_u336) in (let dtb_u_u349 = ((Loader_dFingerprint.v_compilerIdOf dtb_u_u339) (v_depIdentitiesHash dtb_u_u347)) in dtb_u_u349)) else ((Obj.magic ((Loader_dFingerprint.v_compilerTagEff dtb_u_u324) dtb_u_u325)) dtb_u_u336)))))))

# 397 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildIdForEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u339 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources nFs)) (v_ownRootsOf ctx)) _u_ueffTok) in (if ((B_dData_dList.v_memName v_compilerClosureModule) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb_u_u339)) then (let dtb_u_u347 = (((((v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u349 = ((Loader_dFingerprint.v_compilerIdOf dtb_u_u339) (v_depIdentitiesHash dtb_u_u347)) in dtb_u_u349)) else ((Obj.magic ((Loader_dFingerprint.v_compilerTagEff nFs) nEnv)) _u_ueffTok))))

# 263 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u351 : string) (dtb_u_u352 : string) (dtb_u_u353 : string) (dtb_u_u358 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u359 : string) (dtb_u_u360 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u365 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u368 = ((((v_ensureDirPath_u_udirect dtb_u_u351) dtb_u_u353) dtb_u_u359) dtb_u_u365) in (let dtb_u_u376 = (((((v_buildIdForEff_u_udirect dtb_u_u351) dtb_u_u352) dtb_u_u353) dtb_u_u358) dtb_u_u365) in (let dtb_u_u384 = ((((v_writeFileIfChanged_u_udirect dtb_u_u351) (String.concat "" [dtb_u_u359; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u376 ^ "\n")) dtb_u_u365) in (let dtb_u_u385 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u393 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u351) dtb_u_u359) dtb_u_u360) dtb_u_u365) in (match dtb_u_u393 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u394) -> (let dtb_u_u396 = (Base_dDiag.C_Check_ErrC (dtb_u_u394)) in dtb_u_u396)
  | Base_dDiag.C_Check_OkC (dtb_u_u398) -> (let dtb_u_u399 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u400 = (Driver_dSplit.v_splitGraph dtb_u_u360) in (let dtb_u_u401 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u409 = (((((v_copyFfiFiles_u_udirect dtb_u_u351) dtb_u_u353) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u358)) dtb_u_u359) dtb_u_u365) in (let dtb_u_u417 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u351) (dtb_u_u359 ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u400) dtb_u_u409)) dtb_u_u365) in (let dtb_u_u418 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u420 = (Base_dDiag.C_Check_OkC (dtb_u_u398)) in dtb_u_u420)))))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 263 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u368 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u376 = (((((v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u384 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dFingerprint.v_buildIdFileName])) (dtb_u_u376 ^ "\n")) _u_ueffTok) in (let dtb_u_u385 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u393 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u393 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u394) -> (let dtb_u_u396 = (Base_dDiag.C_Check_ErrC (dtb_u_u394)) in dtb_u_u396)
  | Base_dDiag.C_Check_OkC (dtb_u_u398) -> (let dtb_u_u399 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u400 = (Driver_dSplit.v_splitGraph files) in (let dtb_u_u401 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u409 = (((((v_copyFfiFiles_u_udirect nFs) nProcess) (Frontend_dPackages_dPkg.v_contextDir ctx)) outDir) _u_ueffTok) in (let dtb_u_u417 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u400) dtb_u_u409)) _u_ueffTok) in (let dtb_u_u418 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u420 = (Base_dDiag.C_Check_OkC (dtb_u_u398)) in dtb_u_u420)))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 450 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaPairText = (fun (mc0 : (string, int) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__67; B_dData_dPair.f_Pair_second = dtb__68 } -> (String.concat "" ["{\"name\":\""; dtb__67; "\",\"hash\":"; (string_of_int dtb__68); "}"])
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinJsonList = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> (match dtb__70 with
  | B_dData_dList.C_List_Nil -> dtb__69
  | _ -> (String.concat "" [dtb__69; ","; (v_joinJsonList dtb__70)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 461 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildMetaText = (fun (dtb_u_u428 : string) (dtb_u_u429 : string) (dtb_u_u433 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u434 : string) (dtb_u_u435 : bool) -> (Obj.repr ((fun (dtb_u_u440 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u443 = ((((v_contextSources_u_udirect dtb_u_u428) dtb_u_u433) dtb_u_u434) dtb_u_u440) in (let dtb_u_u451 = (((v_dependencyHashes_u_udirect dtb_u_u428) dtb_u_u433) dtb_u_u440) in (let dtb_u_u459 = (((Loader_dFingerprint.v_cacheTagEff_u_udirect dtb_u_u428) dtb_u_u429) dtb_u_u440) in (let dtb_u_u460 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u433).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u461 = (Base_dSource.v_baseName dtb_u_u434) in (let dtb_u_u462 = (if dtb_u_u435 then "true" else "false") in (let dtb_u_u464 = (String.concat "" ["{\"schema\":"; (string_of_int v_metaSchema); ",\"compiler\":\""; dtb_u_u459; "\",\"package\":\""; (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u433); "\",\"entry\":\""; dtb_u_u461; "\",\"linked\":"; dtb_u_u462; ",\"closure\":"; (string_of_int ((v_closureHashOf dtb_u_u443) 0)); ",\"manifest\":"; (string_of_int dtb_u_u460); ",\"sources\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u443)); "],\"dependencies\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u451)); "]}\n"]) in dtb_u_u464)))))))))))

# 461 "Vuna/Compiler/Driver/Compile.vuna"
let v_buildMetaText_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (linked : bool) _u_ueffTok -> (let dtb_u_u443 = ((((v_contextSources_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u451 = (((v_dependencyHashes_u_udirect nFs) ctx) _u_ueffTok) in (let dtb_u_u459 = (((Loader_dFingerprint.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u460 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u461 = (Base_dSource.v_baseName entry) in (let dtb_u_u462 = (if linked then "true" else "false") in (let dtb_u_u464 = (String.concat "" ["{\"schema\":"; (string_of_int v_metaSchema); ",\"compiler\":\""; dtb_u_u459; "\",\"package\":\""; (Frontend_dPackages_dPkg.v_contextPackageName ctx); "\",\"entry\":\""; dtb_u_u461; "\",\"linked\":"; dtb_u_u462; ",\"closure\":"; (string_of_int ((v_closureHashOf dtb_u_u443) 0)); ",\"manifest\":"; (string_of_int dtb_u_u460); ",\"sources\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u443)); "],\"dependencies\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u451)); "]}\n"]) in dtb_u_u464))))))))

# 474 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaPathOf = (fun (outDir : string) -> (String.concat "" [outDir; "/"; v_metaFileName]))

# 477 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeBuildMeta = (fun (dtb_u_u467 : string) (dtb_u_u468 : string) (dtb_u_u472 : string) (dtb_u_u473 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u474 : string) (dtb_u_u475 : bool) -> (Obj.repr ((fun (dtb_u_u480 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u483 = ((((((v_buildMetaText_u_udirect dtb_u_u467) dtb_u_u468) dtb_u_u473) dtb_u_u474) dtb_u_u475) dtb_u_u480) in (let dtb_u_u491 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u467) (v_metaPathOf dtb_u_u472)) dtb_u_u483) dtb_u_u480) in (let dtb_u_u493 = dtb_u_u491 in dtb_u_u493)))))))

# 477 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeBuildMeta_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (linked : bool) _u_ueffTok -> (let dtb_u_u483 = ((((((v_buildMetaText_u_udirect nFs) nEnv) ctx) entry) linked) _u_ueffTok) in (let dtb_u_u491 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (v_metaPathOf outDir)) dtb_u_u483) _u_ueffTok) in (let dtb_u_u493 = dtb_u_u491 in dtb_u_u493))))

# 485 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaUpToDate = (fun (dtb_u_u495 : string) (dtb_u_u496 : string) (dtb_u_u500 : string) (dtb_u_u501 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u502 : string) (dtb_u_u503 : string) -> (let dtb_u_u504 = (v_metaPathOf dtb_u_u500) in (Obj.repr ((fun (dtb_u_u509 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u512 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u495) dtb_u_u504) dtb_u_u509) in (let dtb_u_u518 = Obj.obj ((if dtb_u_u512 then ((B_dEffect_dFs.v_fsFileExists dtb_u_u495) dtb_u_u503) else (let dtb_u_u521 = false in (Obj.repr ((fun (dtb_u_u522 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u521)))))) in (let dtb_u_u523 = (dtb_u_u518 dtb_u_u509) in (if (if dtb_u_u512 then dtb_u_u523 else false) then (let dtb_u_u531 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u495) dtb_u_u504) dtb_u_u509) in (let dtb_u_u539 = ((((((v_buildMetaText_u_udirect dtb_u_u495) dtb_u_u496) dtb_u_u501) dtb_u_u502) true) dtb_u_u509) in (let dtb_u_u541 = (dtb_u_u531 = dtb_u_u539) in dtb_u_u541))) else (let dtb_u_u544 = false in dtb_u_u544))))))))))

# 485 "Vuna/Compiler/Driver/Compile.vuna"
let v_metaUpToDate_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (binPath : string) _u_ueffTok -> (let dtb_u_u504 = (v_metaPathOf outDir) in (let dtb_u_u512 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u504) _u_ueffTok) in (let dtb_u_u518 = Obj.obj ((if dtb_u_u512 then ((B_dEffect_dFs.v_fsFileExists nFs) binPath) else (let dtb_u_u521 = false in (Obj.repr ((fun (dtb_u_u522 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u521)))))) in (let dtb_u_u523 = (dtb_u_u518 _u_ueffTok) in (if (if dtb_u_u512 then dtb_u_u523 else false) then (let dtb_u_u531 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u504) _u_ueffTok) in (let dtb_u_u539 = ((((((v_buildMetaText_u_udirect nFs) nEnv) ctx) entry) true) _u_ueffTok) in (let dtb_u_u541 = (dtb_u_u531 = dtb_u_u539) in dtb_u_u541))) else (let dtb_u_u544 = false in dtb_u_u544)))))))

# 503 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u546 : string) (dtb_u_u549 : string) (dtb_u_u550 : string) (dtb_u_u551 : string) -> (Obj.repr ((fun (dtb_u_u556 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u559 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u546) dtb_u_u549) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (dtb_u_u550, B_dData_dList.C_List_Nil))))))) dtb_u_u556) in (let dtb_u_u561 = (if (dtb_u_u559 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; dtb_u_u551; ": sh build.sh "; dtb_u_u550; " failed in "; dtb_u_u549; " (exit "; (string_of_int dtb_u_u559); ")"]))) in dtb_u_u561))))))

# 503 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u559 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dir) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (out, B_dData_dList.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u561 = (if (dtb_u_u559 = 0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u559); ")"]))) in dtb_u_u561)))

# 519 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceObjectCodec = "module-iface 6"

# 527 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("pkg", (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))))))

# 547 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextImplicitPrelude = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__91) -> (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb__91)
  | _ -> failwith "DT: impossible branch"
))

# 553 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgPreludePair = (fun (entry : Loader_dClosure.t_ClosurePkg) -> { B_dData_dPair.f_Pair_first = (entry).Loader_dClosure.f_ClosurePkg_peName; B_dData_dPair.f_Pair_second = (entry).Loader_dClosure.f_ClosurePkg_peImplicitPrelude })

# 561 "Vuna/Compiler/Driver/Compile.vuna"
let v_appendPrelude = (fun (preludeByPkg : (string, bool) B_dContainer_dHashMap.t_HashMap) (hasPrelude : bool) (m : Loader_dClosure.t_ClosureMod) -> (let enabled = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (m).Loader_dClosure.f_ClosureMod_cmPkg) preludeByPkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> dtb__92
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if (if (if (if hasPrelude then enabled else false) then ((m).Loader_dClosure.f_ClosureMod_cmName <> "Prelude") else false) then (B_dData_dBool.v_not ((B_dData_dList.v_memName "Prelude") (m).Loader_dClosure.f_ClosureMod_cmImports)) else false) then { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosure.f_ClosureMod_cmImports) (B_dData_dList.C_List__x58__x58_ ("Prelude", B_dData_dList.C_List_Nil))); Loader_dClosure.f_ClosureMod_cmAddr = "" } else m)))

# 582 "Vuna/Compiler/Driver/Compile.vuna"
let v_modNameOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 585 "Vuna/Compiler/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 588 "Vuna/Compiler/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 600 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> dtb__93
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 610 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (v_modNameOf m); B_dData_dPair.f_Pair_second = (String.concat "" [(m).Loader_dClosure.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosure.f_ClosureMod_cmSrc]) })

# 607 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 614 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAddrOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> (Loader_dAddr.v_addrOf ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("module-iface", (B_dData_dList.C_List__x58__x58_ (v_ifaceObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgKey, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmName, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmSrc, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmPkgEnv, B_dData_dList.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosure.f_ClosureMod_cmImports))))

# 619 "Vuna/Compiler/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosure.t_ClosureMod) -> { Loader_dClosure.f_ClosureMod_cmPkg = (m).Loader_dClosure.f_ClosureMod_cmPkg; Loader_dClosure.f_ClosureMod_cmPkgKey = (m).Loader_dClosure.f_ClosureMod_cmPkgKey; Loader_dClosure.f_ClosureMod_cmPkgEnv = (m).Loader_dClosure.f_ClosureMod_cmPkgEnv; Loader_dClosure.f_ClosureMod_cmName = (m).Loader_dClosure.f_ClosureMod_cmName; Loader_dClosure.f_ClosureMod_cmPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Loader_dClosure.f_ClosureMod_cmSrc = (m).Loader_dClosure.f_ClosureMod_cmSrc; Loader_dClosure.f_ClosureMod_cmKey = (m).Loader_dClosure.f_ClosureMod_cmKey; Loader_dClosure.f_ClosureMod_cmImports = (m).Loader_dClosure.f_ClosureMod_cmImports; Loader_dClosure.f_ClosureMod_cmAddr = ((v_ifaceAddrOf srcTbl) m) })

# 639 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u586 : string) (dtb_u_u587 : string) (dtb_u_u588 : string) (dtb_u_u589 : string) (dtb_u_u595 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u596 : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u601 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u604 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u601) in (let dtb_u_u612 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u587) dtb_u_u601) in (let dtb_u_u620 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect dtb_u_u586) dtb_u_u595) dtb_u_u596) dtb_u_u601) in (let dtb_u_u628 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u587) dtb_u_u601) in (let dtb_u_u629 = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map v_modNameOf) dtb_u_u620)) in (let dtb_u_u630 = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) dtb_u_u596)) in (let dtb_u_u631 = ((B_dData_dList.v_map ((v_appendPrelude dtb_u_u630) dtb_u_u629)) dtb_u_u620) in (let dtb_u_u632 = (v_srcTblOf dtb_u_u631) in (let dtb_u_u633 = ((B_dData_dList.v_map (v_withAddr dtb_u_u632)) dtb_u_u631) in (let dtb_u_u639 = Obj.obj ((let dtb_u_u642 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u631)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u628 - dtb_u_u612) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u643 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u642))))) in (let dtb_u_u644 = (dtb_u_u639 dtb_u_u601) in (let dtb_u_u652 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u601) in (let dtb_u_u653 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u633) in (let dtb_u_u654 = (Driver_dGraph.v_graphStats dtb_u_u653) in (let dtb_u_u655 = (match (Driver_dGraph.v_graphLayers dtb_u_u653) with
  | Base_dDiag.C_Check_OkC (dtb_u_u660) -> (string_of_int (B_dData_dList.v_length dtb_u_u660))
  | Base_dDiag.C_Check_ErrC (dtb_u_u661) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u656 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u654).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u654).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u654).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u655])) else 0) in (let dtb_u_u658 = dtb_u_u633 in dtb_u_u658)))))))))))))))))))))

# 639 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosure.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u604 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u612 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u620 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u628 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u629 = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map v_modNameOf) dtb_u_u620)) in (let dtb_u_u630 = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_pkgPreludePair) pkgs)) in (let dtb_u_u631 = ((B_dData_dList.v_map ((v_appendPrelude dtb_u_u630) dtb_u_u629)) dtb_u_u620) in (let dtb_u_u632 = (v_srcTblOf dtb_u_u631) in (let dtb_u_u633 = ((B_dData_dList.v_map (v_withAddr dtb_u_u632)) dtb_u_u631) in (let dtb_u_u639 = Obj.obj ((let dtb_u_u642 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u631)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u628 - dtb_u_u612) / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u643 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u642))))) in (let dtb_u_u644 = (dtb_u_u639 _u_ueffTok) in (let dtb_u_u652 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u653 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u633) in (let dtb_u_u654 = (Driver_dGraph.v_graphStats dtb_u_u653) in (let dtb_u_u655 = (match (Driver_dGraph.v_graphLayers dtb_u_u653) with
  | Base_dDiag.C_Check_OkC (dtb_u_u660) -> (string_of_int (B_dData_dList.v_length dtb_u_u660))
  | Base_dDiag.C_Check_ErrC (dtb_u_u661) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u656 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u654).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u654).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u654).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u655])) else 0) in (let dtb_u_u658 = dtb_u_u633 in dtb_u_u658))))))))))))))))))

# 689 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootEnvHashOf = (fun (dtb_u_u662 : string) (dtb_u_u663 : string) (dtb_u_u667 : string) -> (Obj.repr ((fun (dtb_u_u672 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u673 = Obj.obj ((let dtb_u_u676 = (dtb_u_u667 ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u677 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u676))))) in (let dtb_u_u678 = (dtb_u_u673 dtb_u_u672) in (let dtb_u_u686 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u662) dtb_u_u678) dtb_u_u672) in (let dtb_u_u692 = Obj.obj ((if dtb_u_u686 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u662) dtb_u_u678) else (let dtb_u_u695 = "" in (Obj.repr ((fun (dtb_u_u696 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u695)))))) in (let dtb_u_u697 = (dtb_u_u692 dtb_u_u672) in (let dtb_u_u705 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect dtb_u_u662) dtb_u_u663) dtb_u_u672) in (let dtb_u_u707 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int (Driver_dCompile_dScan.v_textHash dtb_u_u697)); "|"; dtb_u_u705; "|"])) in dtb_u_u707)))))))))))

# 689 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootEnvHashOf_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (let dtb_u_u673 = Obj.obj ((let dtb_u_u676 = (dir ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u677 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u676))))) in (let dtb_u_u678 = (dtb_u_u673 _u_ueffTok) in (let dtb_u_u686 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u678) _u_ueffTok) in (let dtb_u_u692 = Obj.obj ((if dtb_u_u686 then ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u678) else (let dtb_u_u695 = "" in (Obj.repr ((fun (dtb_u_u696 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u695)))))) in (let dtb_u_u697 = (dtb_u_u692 _u_ueffTok) in (let dtb_u_u705 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u707 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int (Driver_dCompile_dScan.v_textHash dtb_u_u697)); "|"; dtb_u_u705; "|"])) in dtb_u_u707))))))))

# 698 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootPkgTableEff = (fun (dtb_u_u709 : string) (dtb_u_u710 : string) (dtb_u_u714 : Frontend_dPackages_dPkg.t_PackageContext) -> ((Base_dWalk.v_mapEff (fun (dtb_u_u715 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u720 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u723 = ((((v_rootEnvHashOf_u_udirect dtb_u_u709) dtb_u_u710) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u715)) dtb_u_u720) in (let dtb_u_u725 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName dtb_u_u715); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir dtb_u_u715); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_rootName dtb_u_u715)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u723); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_rootImplicitPrelude dtb_u_u715) } in dtb_u_u725))))))) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u714)))

# 698 "Vuna/Compiler/Driver/Compile.vuna"
let v_rootPkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff (fun (dtb_u_u715 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u720 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u723 = ((((v_rootEnvHashOf_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u715)) dtb_u_u720) in (let dtb_u_u725 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName dtb_u_u715); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir dtb_u_u715); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_rootName dtb_u_u715)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u723); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_rootImplicitPrelude dtb_u_u715) } in dtb_u_u725))))))) (Frontend_dPackages_dPkg.v_contextRoots ctx))) _u_ueffTok))

# 731 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleStateDirEff = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb__118))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))
  | _ -> failwith "DT: impossible branch"
))

# 731 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleStateDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u732) -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb_u_u732))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 738 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleIfaceDirEff = (fun (dtb_u_u733 : string) (dtb_u_u736 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u737 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u742 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u745 = ((((v_moduleStateDirEff_u_udirect dtb_u_u733) dtb_u_u736) dtb_u_u737) dtb_u_u742) in (let dtb_u_u747 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u745) in dtb_u_u747))))))

# 738 "Vuna/Compiler/Driver/Compile.vuna"
let v_moduleIfaceDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u745 = ((((v_moduleStateDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u747 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u745) in dtb_u_u747)))

# 745 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownIfaceDirEff = (fun (dtb_u_u749 : string) (dtb_u_u750 : string) (dtb_u_u754 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u759 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u762 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u749) dtb_u_u750) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u754)) dtb_u_u759) in (let dtb_u_u763 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u762) in (let dtb_u_u771 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u749) dtb_u_u763) dtb_u_u759) in (let dtb_u_u773 = dtb_u_u763 in dtb_u_u773))))))))

# 745 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownIfaceDirEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u762 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u763 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u762) in (let dtb_u_u771 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) dtb_u_u763) _u_ueffTok) in (let dtb_u_u773 = dtb_u_u763 in dtb_u_u773)))))

# 756 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceInEff = (fun (dtb_u_u775 : string) (dtb_u_u778 : string) (dtb_u_u779 : string) -> (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u784 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u787 = (((((Base_dStore.v_storeReadEff_u_udirect dtb_u_u775) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u778; "/"; dtb_u_u779])) dtb_u_u784) in (let dtb_u_u789 = (match dtb_u_u787 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u791) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u791)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u789)))))))

# 756 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceInEff_u_udirect = (fun (nFs : string) (dir : string) (a : string) _u_ueffTok -> ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u784 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u787 = (((((Base_dStore.v_storeReadEff_u_udirect nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dir; "/"; a])) dtb_u_u784) in (let dtb_u_u789 = (match dtb_u_u787 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u791) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u791)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u789))))))) _u_ueffTok))

# 768 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceOfModEff = (fun (dtb_u_u792 : string) (dtb_u_u793 : string) (dtb_u_u797 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u798 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u803 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u806 = ((((v_moduleIfaceDirEff_u_udirect dtb_u_u793) dtb_u_u797) dtb_u_u798) dtb_u_u803) in ((Obj.magic (((v_readIfaceInEff dtb_u_u792) dtb_u_u806) (dtb_u_u798).Loader_dClosure.f_ClosureMod_cmAddr)) dtb_u_u803))))))

# 768 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u806 = ((((v_moduleIfaceDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in ((Obj.magic (((v_readIfaceInEff nFs) dtb_u_u806) (m).Loader_dClosure.f_ClosureMod_cmAddr)) _u_ueffTok)))

# 790 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_readIfaceListPartialSeq = (fun (dtb_u_u807 : string) (dtb_u_u808 : string) (dtb_u_u812 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u813 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u813 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u814, dtb_u_u815) -> (Obj.repr ((fun (dtb_u_u820 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u823 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u807) dtb_u_u808) dtb_u_u812) dtb_u_u814) dtb_u_u820) in (let dtb_u_u831 = (((((v_readIfaceListPartialSeq_u_udirect dtb_u_u807) dtb_u_u808) dtb_u_u812) dtb_u_u815) dtb_u_u820) in (let dtb_u_u833 = (match dtb_u_u823 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u831
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u835) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u835, dtb_u_u831))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u833))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u837 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u838 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u837))))
  | _ -> failwith "DT: impossible branch"
))
# 790 "Vuna/Compiler/Driver/Compile.vuna"
and v_readIfaceListPartialSeq_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u814, dtb_u_u815) -> (let dtb_u_u823 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u814) _u_ueffTok) in (let dtb_u_u831 = (((((v_readIfaceListPartialSeq_u_udirect nFs) nEnv) mc0) dtb_u_u815) _u_ueffTok) in (let dtb_u_u833 = (match dtb_u_u823 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u831
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u835) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u835, dtb_u_u831))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u833)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u837 = B_dData_dList.C_List_Nil in dtb_u_u837)
  | _ -> failwith "DT: impossible branch"
))

# 802 "Vuna/Compiler/Driver/Compile.vuna"
let v_modImportsOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 805 "Vuna/Compiler/Driver/Compile.vuna"
let v_modPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = m })

# 808 "Vuna/Compiler/Driver/Compile.vuna"
let v_readPlannedIface = (fun (dtb_u_u841 : string) (dtb_u_u842 : string) (dtb_u_u846 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u847 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u852 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u855 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u841) dtb_u_u842) dtb_u_u846) dtb_u_u847) dtb_u_u852) in (let dtb_u_u857 = { B_dData_dPair.f_Pair_first = (dtb_u_u847).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u855 } in dtb_u_u857))))))

# 808 "Vuna/Compiler/Driver/Compile.vuna"
let v_readPlannedIface_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u855 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u857 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u855 } in dtb_u_u857)))

# 818 "Vuna/Compiler/Driver/Compile.vuna"
let v_countIfaceHit = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__139; B_dData_dPair.f_Pair_second = dtb__140 } -> (match dtb__140 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__141) -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 814 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_countIfaceHits = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__142, dtb__143) -> ((v_countIfaceHit dtb__142) + (v_countIfaceHits dtb__143))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 829 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_lookupPlanned = (fun (mc0 : string) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__144, dtb__145) -> (match dtb__144 with
  | { B_dData_dPair.f_Pair_first = dtb__146; B_dData_dPair.f_Pair_second = dtb__147 } -> (if (dtb__146 = mc0) then dtb__147 else ((v_lookupPlanned mc0) dtb__145))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 822 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_collectPlanned = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__148, dtb__149) -> (match ((v_lookupPlanned (dtb__148).Loader_dClosure.f_ClosureMod_cmName) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__150) -> (B_dData_dList.C_List__x58__x58_ (dtb__150, ((v_collectPlanned dtb__149) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_collectPlanned dtb__149) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 777 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceListPartialEff = (fun (dtb_u_u877 : string) (dtb_u_u878 : string) (dtb_u_u882 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u883 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) dtb_u_u883) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u884) -> ((((v_readIfaceListPartialSeq dtb_u_u877) dtb_u_u878) dtb_u_u882) dtb_u_u883)
  | Base_dDiag.C_Check_OkC (dtb_u_u885) -> (let dtb_u_u886 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u885) in (Obj.repr ((fun (dtb_u_u891 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u895 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u894 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface dtb_u_u877) dtb_u_u878) dtb_u_u882) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u894))))) dtb_u_u886) dtb_u_u891) in (let dtb_u_u901 = Obj.obj ((let dtb_u_u904 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length dtb_u_u883)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u895)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u895) - (v_countIfaceHits dtb_u_u895)))])) else 0) in (Obj.repr ((fun (dtb_u_u905 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u904))))) in (let dtb_u_u906 = (dtb_u_u901 dtb_u_u891) in (let dtb_u_u908 = ((v_collectPlanned dtb_u_u883) dtb_u_u895) in dtb_u_u908))))))))
  | _ -> failwith "DT: impossible branch"
))

# 777 "Vuna/Compiler/Driver/Compile.vuna"
let v_readIfaceListPartialEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) mods) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u884) -> ((Obj.magic ((((v_readIfaceListPartialSeq nFs) nEnv) ctx) mods)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u885) -> (let dtb_u_u886 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u885) in (let dtb_u_u895 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u894 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface nFs) nEnv) ctx) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u894))))) dtb_u_u886) _u_ueffTok) in (let dtb_u_u901 = Obj.obj ((let dtb_u_u904 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length mods)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u895)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u895) - (v_countIfaceHits dtb_u_u895)))])) else 0) in (Obj.repr ((fun (dtb_u_u905 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u904))))) in (let dtb_u_u906 = (dtb_u_u901 _u_ueffTok) in (let dtb_u_u908 = ((v_collectPlanned mods) dtb_u_u895) in dtb_u_u908)))))
  | _ -> failwith "DT: impossible branch"
))

# 833 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_readIfaceListInEff = (fun (dtb_u_u910 : string) (dtb_u_u911 : string) (dtb_u_u915 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u916 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u916 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u917, dtb_u_u918) -> (Obj.repr ((fun (dtb_u_u923 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u926 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u910) dtb_u_u911) dtb_u_u915) dtb_u_u917) dtb_u_u923) in (match dtb_u_u926 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u927 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-miss "; (dtb_u_u917).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u917).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u917).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u917).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u928 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u917).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u917).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u936 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u923) in (let dtb_u_u938 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u938))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u940) -> (let dtb_u_u948 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u923) in (let dtb_u_u956 = (((((v_readIfaceListInEff_u_udirect dtb_u_u910) dtb_u_u911) dtb_u_u915) dtb_u_u918) dtb_u_u923) in (let dtb_u_u958 = (match dtb_u_u956 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u960) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u940, dtb_u_u960))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u958)))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u962 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u963 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u962))))
  | _ -> failwith "DT: impossible branch"
))
# 833 "Vuna/Compiler/Driver/Compile.vuna"
and v_readIfaceListInEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u917, dtb_u_u918) -> (let dtb_u_u926 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u917) _u_ueffTok) in (match dtb_u_u926 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u927 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-miss "; (dtb_u_u917).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u917).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u917).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u917).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u928 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u917).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u917).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u936 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u938 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u938))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u940) -> (let dtb_u_u948 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u956 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) mc0) dtb_u_u918) _u_ueffTok) in (let dtb_u_u958 = (match dtb_u_u956 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u960) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u940, dtb_u_u960))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u958)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u962 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in dtb_u_u962)
  | _ -> failwith "DT: impossible branch"
))

# 715 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff = (fun (dtb_u_u964 : string) (dtb_u_u965 : string) (dtb_u_u966 : string) (dtb_u_u967 : string) (dtb_u_u973 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u978 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u981 = ((((v_rootPkgTableEff_u_udirect dtb_u_u964) dtb_u_u966) dtb_u_u973) dtb_u_u978) in (let dtb_u_u989 = (((((((v_ifaceModsWithEff_u_udirect dtb_u_u964) dtb_u_u965) dtb_u_u966) dtb_u_u967) dtb_u_u973) dtb_u_u981) dtb_u_u978) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u964) dtb_u_u966) dtb_u_u973) dtb_u_u989)) dtb_u_u978)))))))

# 715 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForRootsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u981 = ((((v_rootPkgTableEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u989 = (((((((v_ifaceModsWithEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u981) _u_ueffTok) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u989)) _u_ueffTok))))

# 857 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 860 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 890 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 893 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosure.t_ClosureMod) (b : Loader_dClosure.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 900 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) (b : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> ((v_closureOrderLess (B_dData_dPair.v_firstOf a)) (B_dData_dPair.v_firstOf b)))

# 903 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 906 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosure.t_ClosureMod) -> ((m).Loader_dClosure.f_ClosureMod_cmPkg = p))

# 909 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (if ((B_dData_dList.v_memName (dtb__173).Loader_dClosure.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__174) mc1) else ((v_distinctPkgs dtb__174) (B_dData_dList.C_List__x58__x58_ ((dtb__173).Loader_dClosure.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 915 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u1008 : string) (dtb_u_u1009 : string) (dtb_u_u1013 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1014 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u1014 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1015, dtb_u_u1016) -> (Obj.repr ((fun (dtb_u_u1021 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1024 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u1008) dtb_u_u1009) dtb_u_u1013) dtb_u_u1015) dtb_u_u1021) in (let dtb_u_u1032 = (((((v_probePairs_u_udirect dtb_u_u1008) dtb_u_u1009) dtb_u_u1013) dtb_u_u1016) dtb_u_u1021) in (match dtb_u_u1024 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1040 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u1021) in (let dtb_u_u1042 = dtb_u_u1032 in dtb_u_u1042))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1044) -> (let dtb_u_u1052 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u1021) in (let dtb_u_u1054 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u1015; B_dData_dPair.f_Pair_second = dtb_u_u1044 }, dtb_u_u1032)) in dtb_u_u1054))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1057 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1058 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1057))))
  | _ -> failwith "DT: impossible branch"
))
# 915 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1015, dtb_u_u1016) -> (let dtb_u_u1024 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u1015) _u_ueffTok) in (let dtb_u_u1032 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u1016) _u_ueffTok) in (match dtb_u_u1024 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1040 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u1042 = dtb_u_u1032 in dtb_u_u1042))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1044) -> (let dtb_u_u1052 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u1054 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u1015; B_dData_dPair.f_Pair_second = dtb_u_u1044 }, dtb_u_u1032)) in dtb_u_u1054))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1057 = B_dData_dList.C_List_Nil in dtb_u_u1057)
  | _ -> failwith "DT: impossible branch"
))

# 932 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__186, dtb__187) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__186) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__186)) else ((v_findDepPackage mc0) dtb__187))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 998 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__188, dtb__189) -> (if ((B_dData_dList.v_memName dtb__188) dtb__189) then true else (v_duplicateNamesOf dtb__189))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 995 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic pair))))) pairs)))

# 1012 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__190, dtb__191) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__190) = mc0) then (dtb__190).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__191))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1025 "Vuna/Compiler/Driver/Compile.vuna"
let v_importNameStr = (fun (mc0 : Frontend_dAst.t_Import) -> (match mc0 with
  | { Frontend_dAst.f_Import_importName = dtb__192; Frontend_dAst.f_Import_importIsQualified = dtb__193; Frontend_dAst.f_Import_importAlias = dtb__194; Frontend_dAst.f_Import_importRef = dtb__195 } -> dtb__192
  | _ -> failwith "DT: impossible branch"
))

# 1043 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf = (fun (dtb_u_u1077 : string) (dtb_u_u1080 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1081 : string) (dtb_u_u1082 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1087 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1090 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect dtb_u_u1077) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1080)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1080)) dtb_u_u1081) dtb_u_u1082) dtb_u_u1087) in (let dtb_u_u1092 = (match dtb_u_u1090 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1094) -> ((B_dData_dList.v_map v_importNameStr) dtb_u_u1082)
  | Base_dDiag.C_Check_OkC (dtb_u_u1095) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append dtb_u_u1082) dtb_u_u1095))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1092))))))

# 1043 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportNamesOf_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (current : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1090 = ((((((Loader_dFlatten.v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) current) imports) _u_ueffTok) in (let dtb_u_u1092 = (match dtb_u_u1090 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1094) -> ((B_dData_dList.v_map v_importNameStr) imports)
  | Base_dDiag.C_Check_OkC (dtb_u_u1095) -> ((B_dData_dList.v_map v_importNameStr) ((B_dData_dList.v_append imports) dtb_u_u1095))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1092)))

# 1028 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource = (fun (dtb_u_u1096 : string) (dtb_u_u1097 : string) (dtb_u_u1098 : string) (dtb_u_u1103 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1104 : string) (dtb_u_u1105 : string) -> (Obj.repr ((fun (dtb_u_u1110 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1113 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect dtb_u_u1096) dtb_u_u1104) dtb_u_u1105) dtb_u_u1110) in (match dtb_u_u1113 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1114) -> (let dtb_u_u1116 = B_dData_dList.C_List_Nil in dtb_u_u1116)
  | Base_dDiag.C_Check_OkC (dtb_u_u1118) -> (let dtb_u_u1119 = (B_dData_dPair.v_firstOf dtb_u_u1118) in (let dtb_u_u1120 = (dtb_u_u1119).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1121 = (dtb_u_u1119).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1122 = dtb_u_u1120 in (match dtb_u_u1122 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u1096) dtb_u_u1103) "") dtb_u_u1121)) dtb_u_u1110)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1123) -> (match dtb_u_u1123 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1124; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1125; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1126; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1127; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1128; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1129; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1130 } -> ((Obj.magic ((((v_toolImportNamesOf dtb_u_u1096) dtb_u_u1103) dtb_u_u1124) dtb_u_u1121)) dtb_u_u1110)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1028 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolImportsOfSource_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1113 = ((((Loader_dFlatten.v_parseFileWithPath_u_udirect nFs) label) source) _u_ueffTok) in (match dtb_u_u1113 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1114) -> (let dtb_u_u1116 = B_dData_dList.C_List_Nil in dtb_u_u1116)
  | Base_dDiag.C_Check_OkC (dtb_u_u1118) -> (let dtb_u_u1119 = (B_dData_dPair.v_firstOf dtb_u_u1118) in (let dtb_u_u1120 = (dtb_u_u1119).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1121 = (dtb_u_u1119).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1122 = dtb_u_u1120 in (match dtb_u_u1122 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) "") dtb_u_u1121)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1123) -> (match dtb_u_u1123 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1124; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1125; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1126; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1127; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1128; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1129; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1130 } -> ((Obj.magic ((((v_toolImportNamesOf nFs) ctx) dtb_u_u1124) dtb_u_u1121)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1058 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled = (fun (dtb_u_u1131 : string) -> (Obj.repr ((fun (dtb_u_u1138 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1141 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1131) "VUNA_IFACE_TOOL") dtb_u_u1138) in (let dtb_u_u1143 = (dtb_u_u1141 <> "0") in dtb_u_u1143))))))

# 1058 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1141 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_TOOL") _u_ueffTok) in (let dtb_u_u1143 = (dtb_u_u1141 <> "0") in dtb_u_u1143)))

# 1069 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModName = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 1072 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModImports = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 1066 "Vuna/Compiler/Driver/Compile.vuna"
let v_importClosureOf = (fun (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (starts : string B_dData_dList.t_List) -> ((((Loader_dClosure.v_reachableFrom v_closureModName) v_closureModImports) starts) mods))

# 1075 "Vuna/Compiler/Driver/Compile.vuna"
let v_isNeededMod = (fun (needed : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed))

# 1079 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (needed : string B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isNeededMod needed)) ((v_depModsOf ctx) mods)))

# 1113 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf = (fun (dtb_u_u1154 : string) (dtb_u_u1155 : string) (dtb_u_u1156 : string) (dtb_u_u1157 : string) (dtb_u_u1163 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u1163).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1164) -> (let dtb_u_u1166 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1167 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1166))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifacesForRootsEff dtb_u_u1154) dtb_u_u1155) dtb_u_u1156) dtb_u_u1157) dtb_u_u1163)
  | _ -> failwith "DT: impossible branch"
))

# 1113 "Vuna/Compiler/Driver/Compile.vuna"
let v_baseDepIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1164) -> (let dtb_u_u1166 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1166)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_ifacesForRootsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1144 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath = (fun (dtb_u_u1168 : string) (dtb_u_u1171 : string) -> (Obj.repr ((fun (dtb_u_u1176 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1179 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1168) dtb_u_u1171) dtb_u_u1176) in (let dtb_u_u1185 = Obj.obj ((((fun dtb_u_u1189 dtb_u_u1190 -> (Obj.repr ((fun (dtb_u_u1191 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1192 = Obj.obj (dtb_u_u1190) in (dtb_u_u1189 (dtb_u_u1192 dtb_u_u1191))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1168) dtb_u_u1171))) in (let dtb_u_u1193 = (dtb_u_u1185 dtb_u_u1176) in (let dtb_u_u1199 = Obj.obj ((((fun dtb_u_u1203 dtb_u_u1204 -> (Obj.repr ((fun (dtb_u_u1205 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1206 = Obj.obj (dtb_u_u1204) in (dtb_u_u1203 (dtb_u_u1206 dtb_u_u1205))))))) (fun (dtb_u_u1207 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1207))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1168) dtb_u_u1171))) in (let dtb_u_u1208 = (dtb_u_u1199 dtb_u_u1176) in (let dtb_u_u1210 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1171; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u1179); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1193; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1208 } in dtb_u_u1210))))))))))

# 1144 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceInfoForPath_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u1179 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u1185 = Obj.obj ((((fun dtb_u_u1189 dtb_u_u1190 -> (Obj.repr ((fun (dtb_u_u1191 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1192 = Obj.obj (dtb_u_u1190) in (dtb_u_u1189 (dtb_u_u1192 dtb_u_u1191))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) path))) in (let dtb_u_u1193 = (dtb_u_u1185 _u_ueffTok) in (let dtb_u_u1199 = Obj.obj ((((fun dtb_u_u1203 dtb_u_u1204 -> (Obj.repr ((fun (dtb_u_u1205 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1206 = Obj.obj (dtb_u_u1204) in (dtb_u_u1203 (dtb_u_u1206 dtb_u_u1205))))))) (fun (dtb_u_u1207 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1207))) ((B_dEffect_dFs.v_fsFileSize nFs) path))) in (let dtb_u_u1208 = (dtb_u_u1199 _u_ueffTok) in (let dtb_u_u1210 = { Driver_dIface.f_SourceInfo_siPath = path; Driver_dIface.f_SourceInfo_siHash = (Driver_dIface.v_payloadDigest dtb_u_u1179); Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1193; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1208 } in dtb_u_u1210)))))))

# 1152 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec = (fun (dtb_u_u1212 : string) -> (Obj.repr ((fun (dtb_u_u1219 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1222 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1212) dtb_u_u1219) in (let dtb_u_u1224 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u1222 / 1000000) in dtb_u_u1224))))))

# 1152 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNowSec_u_udirect = (fun (nClock : string) _u_ueffTok -> (let dtb_u_u1222 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1224 = (if 1000000 = 0 then failwith "division by zero" else dtb_u_u1222 / 1000000) in dtb_u_u1224)))

# 1160 "Vuna/Compiler/Driver/Compile.vuna"
let v_mtimeSafetyWindowSec = 5

# 1165 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh = (fun (dtb_u_u1226 : string) (dtb_u_u1229 : int) (dtb_u_u1230 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u1231 = (Driver_dIface.v_siPathOf dtb_u_u1230) in (Obj.repr ((fun (dtb_u_u1236 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1239 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1226) dtb_u_u1231) dtb_u_u1236) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u1239) false) then (let dtb_u_u1241 = false in dtb_u_u1241) else (let dtb_u_u1248 = Obj.obj ((((fun dtb_u_u1252 dtb_u_u1253 -> (Obj.repr ((fun (dtb_u_u1254 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1255 = Obj.obj (dtb_u_u1253) in (dtb_u_u1252 (dtb_u_u1255 dtb_u_u1254))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1226) dtb_u_u1231))) in (let dtb_u_u1256 = (dtb_u_u1248 dtb_u_u1236) in (let dtb_u_u1262 = Obj.obj ((((fun dtb_u_u1266 dtb_u_u1267 -> (Obj.repr ((fun (dtb_u_u1268 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1269 = Obj.obj (dtb_u_u1267) in (dtb_u_u1266 (dtb_u_u1269 dtb_u_u1268))))))) (fun (dtb_u_u1270 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1270))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1226) dtb_u_u1231))) in (let dtb_u_u1271 = (dtb_u_u1262 dtb_u_u1236) in (if (if (if (dtb_u_u1256 = (Driver_dIface.v_siMtimeOf dtb_u_u1230)) then (dtb_u_u1271 = (Driver_dIface.v_siSizeOf dtb_u_u1230)) else false) then (((Driver_dIface.v_siMtimeOf dtb_u_u1230) + v_mtimeSafetyWindowSec) <= dtb_u_u1229) else false) then (let dtb_u_u1273 = true in dtb_u_u1273) else (let dtb_u_u1282 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1226) dtb_u_u1231) dtb_u_u1236) in (let dtb_u_u1284 = ((Driver_dIface.v_payloadDigest dtb_u_u1282) = (Driver_dIface.v_siHashOf dtb_u_u1230)) in dtb_u_u1284))))))))))))))

# 1165 "Vuna/Compiler/Driver/Compile.vuna"
let v_sourceFresh_u_udirect = (fun (nFs : string) (builtSec : int) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1231 = (Driver_dIface.v_siPathOf si) in (let dtb_u_u1239 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1231) _u_ueffTok) in (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb_u_u1239) false) then (let dtb_u_u1241 = false in dtb_u_u1241) else (let dtb_u_u1248 = Obj.obj ((((fun dtb_u_u1252 dtb_u_u1253 -> (Obj.repr ((fun (dtb_u_u1254 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1255 = Obj.obj (dtb_u_u1253) in (dtb_u_u1252 (dtb_u_u1255 dtb_u_u1254))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u1231))) in (let dtb_u_u1256 = (dtb_u_u1248 _u_ueffTok) in (let dtb_u_u1262 = Obj.obj ((((fun dtb_u_u1266 dtb_u_u1267 -> (Obj.repr ((fun (dtb_u_u1268 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1269 = Obj.obj (dtb_u_u1267) in (dtb_u_u1266 (dtb_u_u1269 dtb_u_u1268))))))) (fun (dtb_u_u1270 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1270))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u1231))) in (let dtb_u_u1271 = (dtb_u_u1262 _u_ueffTok) in (if (if (if (dtb_u_u1256 = (Driver_dIface.v_siMtimeOf si)) then (dtb_u_u1271 = (Driver_dIface.v_siSizeOf si)) else false) then (((Driver_dIface.v_siMtimeOf si) + v_mtimeSafetyWindowSec) <= builtSec) else false) then (let dtb_u_u1273 = true in dtb_u_u1273) else (let dtb_u_u1282 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u1231) _u_ueffTok) in (let dtb_u_u1284 = ((Driver_dIface.v_payloadDigest dtb_u_u1282) = (Driver_dIface.v_siHashOf si)) in dtb_u_u1284)))))))))))

# 1185 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_toolSessionFresh = (fun (dtb_u_u1286 : string) (dtb_u_u1289 : int) (dtb_u_u1290 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) -> (match dtb_u_u1290 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1291, dtb_u_u1292) -> (Obj.repr ((fun (dtb_u_u1297 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1300 = ((((v_sourceFresh_u_udirect dtb_u_u1286) dtb_u_u1289) dtb_u_u1291) dtb_u_u1297) in (if dtb_u_u1300 then ((Obj.magic (((v_toolSessionFresh dtb_u_u1286) dtb_u_u1289) dtb_u_u1292)) dtb_u_u1297) else (let dtb_u_u1302 = false in dtb_u_u1302))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1305 = true in (Obj.repr ((fun (dtb_u_u1306 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1305))))
  | _ -> failwith "DT: impossible branch"
))
# 1185 "Vuna/Compiler/Driver/Compile.vuna"
and v_toolSessionFresh_u_udirect = (fun (nFs : string) (mc0 : int) (mc1 : Driver_dIface.t_SourceInfo B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1291, dtb_u_u1292) -> (let dtb_u_u1300 = ((((v_sourceFresh_u_udirect nFs) mc0) dtb_u_u1291) _u_ueffTok) in (if dtb_u_u1300 then ((Obj.magic (((v_toolSessionFresh nFs) mc0) dtb_u_u1292)) _u_ueffTok) else (let dtb_u_u1302 = false in dtb_u_u1302)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1305 = true in dtb_u_u1305)
  | _ -> failwith "DT: impossible branch"
))

# 1234 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod = (fun (dtb_u_u1307 : string) (dtb_u_u1310 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1315 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1316 = Obj.obj ((((fun dtb_u_u1320 dtb_u_u1321 -> (Obj.repr ((fun (dtb_u_u1322 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1323 = Obj.obj (dtb_u_u1321) in (dtb_u_u1320 (dtb_u_u1323 dtb_u_u1322))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1307) (dtb_u_u1310).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1324 = (dtb_u_u1316 dtb_u_u1315) in (let dtb_u_u1330 = Obj.obj ((((fun dtb_u_u1334 dtb_u_u1335 -> (Obj.repr ((fun (dtb_u_u1336 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1337 = Obj.obj (dtb_u_u1335) in (dtb_u_u1334 (dtb_u_u1337 dtb_u_u1336))))))) (fun (dtb_u_u1338 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1338))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1307) (dtb_u_u1310).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1339 = (dtb_u_u1330 dtb_u_u1315) in (let dtb_u_u1341 = { Driver_dIface.f_SourceInfo_siPath = (dtb_u_u1310).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u1310).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1324; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1339 } in dtb_u_u1341)))))))))

# 1234 "Vuna/Compiler/Driver/Compile.vuna"
let v_statOfClosureMod_u_udirect = (fun (nFs : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1316 = Obj.obj ((((fun dtb_u_u1320 dtb_u_u1321 -> (Obj.repr ((fun (dtb_u_u1322 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1323 = Obj.obj (dtb_u_u1321) in (dtb_u_u1320 (dtb_u_u1323 dtb_u_u1322))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1324 = (dtb_u_u1316 _u_ueffTok) in (let dtb_u_u1330 = Obj.obj ((((fun dtb_u_u1334 dtb_u_u1335 -> (Obj.repr ((fun (dtb_u_u1336 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1337 = Obj.obj (dtb_u_u1335) in (dtb_u_u1334 (dtb_u_u1337 dtb_u_u1336))))))) (fun (dtb_u_u1338 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1338))) ((B_dEffect_dFs.v_fsFileSize nFs) (m).Loader_dClosure.f_ClosureMod_cmPath))) in (let dtb_u_u1339 = (dtb_u_u1330 _u_ueffTok) in (let dtb_u_u1341 = { Driver_dIface.f_SourceInfo_siPath = (m).Loader_dClosure.f_ClosureMod_cmPath; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1324; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1339 } in dtb_u_u1341))))))

# 1259 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanWanted = (fun (needed : string B_dData_dList.t_List) (exclude : string B_dData_dMaybe.t_Maybe) (m : Loader_dClosure.t_ClosureMod) -> (if ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) needed) then (match exclude with
  | B_dData_dMaybe.C_Maybe_Just (dtb__245) -> ((m).Loader_dClosure.f_ClosureMod_cmName <> dtb__245)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) else false))

# 1328 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dSource.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 1458 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u1348 : string) -> (Obj.repr ((fun (dtb_u_u1355 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1358 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1348) "VUNA_ELAB_FULL") dtb_u_u1355) in (let dtb_u_u1360 = (dtb_u_u1358 = "1") in dtb_u_u1360))))))

# 1458 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1358 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u1360 = (dtb_u_u1358 = "1") in dtb_u_u1360)))

# 1466 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u1362 : string) -> (Obj.repr ((fun (dtb_u_u1369 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1372 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1362) "VUNA_IFACE_AUDIT") dtb_u_u1369) in (let dtb_u_u1374 = (dtb_u_u1372 = "1") in dtb_u_u1374))))))

# 1466 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1372 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u1374 = (dtb_u_u1372 = "1") in dtb_u_u1374)))

# 1476 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__250) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__250))
  | Base_dDiag.C_Check_OkC (dtb__251) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 1482 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) -> (match mc0 with
  | Base_dDiag.C_Check_ErrC (dtb__252) -> ("err\n" ^ (Base_dDiag.v_diagText dtb__252))
  | Base_dDiag.C_Check_OkC (dtb__253) -> ("ok\n" ^ ((Base_dBytes.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dPair.v_firstOf dtb__253)))
  | _ -> failwith "DT: impossible branch"
))

# 1486 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__254, dtb__255) -> (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) dtb__255) B_dData_dList.C_List_Nil) then dtb__254 else (String.concat "" [dtb__254; "\n"; (v_joinLines dtb__255)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1492 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 1513 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u1389 : string) (dtb_u_u1390 : string) (dtb_u_u1391 : string) (dtb_u_u1396 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u1397 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u1396).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u1402 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1405 = (((((v_depIdentitiesEff_u_udirect dtb_u_u1389) dtb_u_u1390) dtb_u_u1391) dtb_u_u1396) dtb_u_u1402) in (let dtb_u_u1413 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect dtb_u_u1389) dtb_u_u1390) dtb_u_u1402) in (let dtb_u_u1415 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u1397); "|"; dtb_u_u1413; "|"; (v_joinLines ((B_dData_dList.v_map v_pairText) dtb_u_u1405))])) in dtb_u_u1415))))))))

# 1513 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1397 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u1405 = (((((v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1413 = (((Loader_dFingerprint.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u1415 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u1397); "|"; dtb_u_u1413; "|"; (v_joinLines ((B_dData_dList.v_map v_pairText) dtb_u_u1405))])) in dtb_u_u1415)))))

# 530 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u1417 : string) (dtb_u_u1418 : string) (dtb_u_u1419 : string) (dtb_u_u1424 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1429 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1432 = (((((v_packageEnvHash_u_udirect dtb_u_u1417) dtb_u_u1418) dtb_u_u1419) dtb_u_u1424) dtb_u_u1429) in (let dtb_u_u1433 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1424); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1424); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1424)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1432); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u1424) } in (let dtb_u_u1453 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1441 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1446 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1449 = (((((v_packageEnvHash_u_udirect dtb_u_u1417) dtb_u_u1418) dtb_u_u1419) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1441)) dtb_u_u1446) in (let dtb_u_u1451 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1441); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1441); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u1441)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1449); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u1441) } in dtb_u_u1451))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1424)) dtb_u_u1429) in (let dtb_u_u1455 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u1433, dtb_u_u1453)) in dtb_u_u1455))))))))

# 530 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1432 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1433 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1432); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u1453 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1441 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1446 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1449 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1441)) dtb_u_u1446) in (let dtb_u_u1451 = { Loader_dClosure.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1441); Loader_dClosure.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1441); Loader_dClosure.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u1441)); Loader_dClosure.f_ClosurePkg_peEnv = (string_of_int dtb_u_u1449); Loader_dClosure.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u1441) } in dtb_u_u1451))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u1455 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u1433, dtb_u_u1453)) in dtb_u_u1455)))))

# 633 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u1457 : string) (dtb_u_u1458 : string) (dtb_u_u1459 : string) (dtb_u_u1460 : string) (dtb_u_u1466 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1471 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1474 = (((((v_pkgTableEff_u_udirect dtb_u_u1457) dtb_u_u1459) dtb_u_u1460) dtb_u_u1466) dtb_u_u1471) in ((Obj.magic ((((((v_ifaceModsWithEff dtb_u_u1457) dtb_u_u1458) dtb_u_u1459) dtb_u_u1460) dtb_u_u1466) dtb_u_u1474)) dtb_u_u1471))))))

# 633 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1474 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_ifaceModsWithEff nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1474)) _u_ueffTok)))

# 669 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u1475 : string) (dtb_u_u1476 : string) (dtb_u_u1477 : string) (dtb_u_u1478 : string) (dtb_u_u1484 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u1484).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1486 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1487 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1486))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1488) -> (((((v_ifaceModsEff dtb_u_u1475) dtb_u_u1476) dtb_u_u1477) dtb_u_u1478) dtb_u_u1484)
  | _ -> failwith "DT: impossible branch"
))

# 669 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1486 = B_dData_dList.C_List_Nil in dtb_u_u1486)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1488) -> ((Obj.magic (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 708 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u1489 : string) (dtb_u_u1490 : string) (dtb_u_u1491 : string) (dtb_u_u1492 : string) (dtb_u_u1498 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1503 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1506 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1489) dtb_u_u1490) dtb_u_u1491) dtb_u_u1492) dtb_u_u1498) dtb_u_u1503) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1489) dtb_u_u1491) dtb_u_u1498) dtb_u_u1506)) dtb_u_u1503))))))

# 708 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1506 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1506)) _u_ueffTok)))

# 1082 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource = (fun (dtb_u_u1507 : string) (dtb_u_u1508 : string) (dtb_u_u1509 : string) (dtb_u_u1510 : string) (dtb_u_u1516 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1517 : string) (dtb_u_u1518 : string) -> (Obj.repr ((fun (dtb_u_u1523 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1526 = ((v_toolEnabled_u_udirect dtb_u_u1509) dtb_u_u1523) in (if dtb_u_u1526 then (let dtb_u_u1534 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1507) dtb_u_u1508) dtb_u_u1509) dtb_u_u1510) dtb_u_u1516) dtb_u_u1523) in (let dtb_u_u1542 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1507) dtb_u_u1509) dtb_u_u1510) dtb_u_u1516) dtb_u_u1517) dtb_u_u1518) dtb_u_u1523) in (let dtb_u_u1543 = ((v_importClosureOf dtb_u_u1534) dtb_u_u1542) in (let dtb_u_u1544 = (((v_toolDepModsOf dtb_u_u1516) dtb_u_u1534) dtb_u_u1543) in (let dtb_u_u1545 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1544)))) else 0) in ((Obj.magic ((((v_readIfaceListInEff dtb_u_u1507) dtb_u_u1509) dtb_u_u1516) dtb_u_u1544)) dtb_u_u1523)))))) else (let dtb_u_u1547 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1547)))))))

# 1082 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSource_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1526 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1526 then (let dtb_u_u1534 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1542 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u1543 = ((v_importClosureOf dtb_u_u1534) dtb_u_u1542) in (let dtb_u_u1544 = (((v_toolDepModsOf ctx) dtb_u_u1534) dtb_u_u1543) in (let dtb_u_u1545 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1544)))) else 0) in ((Obj.magic ((((v_readIfaceListInEff nFs) nEnv) ctx) dtb_u_u1544)) _u_ueffTok)))))) else (let dtb_u_u1547 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1547))))

# 1100 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) -> (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program))

# 1100 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolProgram_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) _u_ueffTok -> ((Obj.magic (((((((v_depIfacesForToolSource nFs) nClock) nEnv) nProcess) ctx) "<repl>") program)) _u_ueffTok))

# 1193 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports = (fun (dtb_u_u1560 : string) (dtb_u_u1561 : string) (dtb_u_u1562 : string) (dtb_u_u1563 : string) (dtb_u_u1569 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1570 : t_ToolContext) (dtb_u_u1571 : string) (dtb_u_u1572 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1577 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1580 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1560) dtb_u_u1561) dtb_u_u1562) dtb_u_u1563) dtb_u_u1569) dtb_u_u1577) in (let dtb_u_u1588 = (((((v_toolImportNamesOf_u_udirect dtb_u_u1560) dtb_u_u1569) dtb_u_u1571) dtb_u_u1572) dtb_u_u1577) in (let dtb_u_u1590 = ((v_importClosureOf dtb_u_u1580) dtb_u_u1588) in dtb_u_u1590)))))))

# 1193 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolNeededOfImports_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1580 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1588 = (((((v_toolImportNamesOf_u_udirect nFs) ctx) currentName) imports) _u_ueffTok) in (let dtb_u_u1590 = ((v_importClosureOf dtb_u_u1580) dtb_u_u1588) in dtb_u_u1590))))

# 1202 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed = (fun (dtb_u_u1592 : string) (dtb_u_u1593 : string) (dtb_u_u1594 : string) (dtb_u_u1595 : string) (dtb_u_u1601 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1602 : string) (dtb_u_u1603 : string) -> (Obj.repr ((fun (dtb_u_u1608 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1611 = ((v_toolEnabled_u_udirect dtb_u_u1594) dtb_u_u1608) in (if dtb_u_u1611 then (let dtb_u_u1619 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") dtb_u_u1608) in (let dtb_u_u1627 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1592) dtb_u_u1593) dtb_u_u1594) dtb_u_u1595) dtb_u_u1601) dtb_u_u1608) in (let dtb_u_u1635 = (((((((v_toolImportsOfSource_u_udirect dtb_u_u1592) dtb_u_u1594) dtb_u_u1595) dtb_u_u1601) dtb_u_u1602) dtb_u_u1603) dtb_u_u1608) in (let dtb_u_u1636 = ((v_importClosureOf dtb_u_u1627) dtb_u_u1635) in (let dtb_u_u1637 = (((v_toolDepModsOf dtb_u_u1601) dtb_u_u1627) dtb_u_u1636) in (let dtb_u_u1638 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u1637) in (let dtb_u_u1639 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf dtb_u_u1601) dtb_u_u1627)) in (let dtb_u_u1640 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1637)))) else 0) in (let dtb_u_u1648 = (((((v_readIfaceListInEff_u_udirect dtb_u_u1592) dtb_u_u1594) dtb_u_u1601) dtb_u_u1637) dtb_u_u1608) in (match dtb_u_u1648 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1656 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") dtb_u_u1608) in (let dtb_u_u1658 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1658))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1660) -> (let dtb_u_u1668 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") dtb_u_u1608) in (let dtb_u_u1676 = (((Base_dWalk.v_mapEff_u_udirect (v_statOfClosureMod dtb_u_u1592)) dtb_u_u1637) dtb_u_u1608) in (let dtb_u_u1678 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u1660; f_ToolContext_tcDepHashes = dtb_u_u1638; f_ToolContext_tcNeeded = dtb_u_u1636; f_ToolContext_tcOwnNames = dtb_u_u1639; f_ToolContext_tcStats = dtb_u_u1676 })) in dtb_u_u1678)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u1687 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") dtb_u_u1608) in (let dtb_u_u1689 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1689))))))))

# 1202 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForToolSourceDetailed_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1611 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1611 then (let dtb_u_u1619 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.lookup") _u_ueffTok) in (let dtb_u_u1627 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1635 = (((((((v_toolImportsOfSource_u_udirect nFs) nEnv) nProcess) ctx) label) source) _u_ueffTok) in (let dtb_u_u1636 = ((v_importClosureOf dtb_u_u1627) dtb_u_u1635) in (let dtb_u_u1637 = (((v_toolDepModsOf ctx) dtb_u_u1627) dtb_u_u1636) in (let dtb_u_u1638 = ((B_dData_dList.v_map v_modHashPair) dtb_u_u1637) in (let dtb_u_u1639 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf ctx) dtb_u_u1627)) in (let dtb_u_u1640 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("tool-closure modules=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1637)))) else 0) in (let dtb_u_u1648 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) ctx) dtb_u_u1637) _u_ueffTok) in (match dtb_u_u1648 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1656 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.missing") _u_ueffTok) in (let dtb_u_u1658 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1658))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1660) -> (let dtb_u_u1668 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.ready") _u_ueffTok) in (let dtb_u_u1676 = (((Base_dWalk.v_mapEff_u_udirect (v_statOfClosureMod nFs)) dtb_u_u1637) _u_ueffTok) in (let dtb_u_u1678 = (B_dData_dMaybe.C_Maybe_Just ({ f_ToolContext_tcDepIfaces = dtb_u_u1660; f_ToolContext_tcDepHashes = dtb_u_u1638; f_ToolContext_tcNeeded = dtb_u_u1636; f_ToolContext_tcOwnNames = dtb_u_u1639; f_ToolContext_tcStats = dtb_u_u1676 })) in dtb_u_u1678)))
  | _ -> failwith "DT: impossible branch"
)))))))))) else (let dtb_u_u1687 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.tool.ifaces.disabled") _u_ueffTok) in (let dtb_u_u1689 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1689)))))

# 1348 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded = (fun (dtb_u_u1691 : string) (dtb_u_u1692 : string) (dtb_u_u1693 : string) (dtb_u_u1694 : string) (dtb_u_u1700 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1701 : Driver_dIface.t_ModuleIface) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1700) = "") then (let dtb_u_u1703 = 0 in (Obj.repr ((fun (dtb_u_u1704 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1703)))) else (Obj.repr ((fun (dtb_u_u1709 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1712 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1691) dtb_u_u1692) dtb_u_u1693) dtb_u_u1694) dtb_u_u1700) dtb_u_u1709) in (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u1701)) dtb_u_u1712) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1714 = 0 in dtb_u_u1714)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1716) -> (let dtb_u_u1724 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u1691) dtb_u_u1693) dtb_u_u1700) dtb_u_u1709) in (let dtb_u_u1732 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u1691) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u1724; "/"; (dtb_u_u1716).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u1701))) dtb_u_u1709) in (let dtb_u_u1734 = 0 in dtb_u_u1734)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1348 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeModuleIfaceGuarded_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mi : Driver_dIface.t_ModuleIface) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1703 = 0 in dtb_u_u1703) else (let dtb_u_u1712 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf mi)) dtb_u_u1712) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1714 = 0 in dtb_u_u1714)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1716) -> (let dtb_u_u1724 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in (let dtb_u_u1732 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u1724; "/"; (dtb_u_u1716).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface mi))) _u_ueffTok) in (let dtb_u_u1734 = 0 in dtb_u_u1734)))
  | _ -> failwith "DT: impossible branch"
))))

# 1333 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface = (fun (dtb_u_u1736 : string) (dtb_u_u1737 : string) (dtb_u_u1738 : string) (dtb_u_u1739 : string) (dtb_u_u1745 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1746 : t_ToolContext) (dtb_u_u1747 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u1748 : Driver_dDt.t_CheckedPackage) (dtb_u_u1749 : string) (dtb_u_u1750 : Driver_dIface.t_SourceInfo) -> (let dtb_u_u1751 = (v_ifaceLocNorm dtb_u_u1745) in (let dtb_u_u1752 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1745)) dtb_u_u1750) (dtb_u_u1746).f_ToolContext_tcDepHashes) (dtb_u_u1748).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u1747) (dtb_u_u1748).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1748).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1748).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1751) dtb_u_u1749) in (match dtb_u_u1752 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1753) -> (let dtb_u_u1755 = (Base_dDiag.C_Check_ErrC (dtb_u_u1753)) in (Obj.repr ((fun (dtb_u_u1756 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1755))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1757) -> (Obj.repr ((fun (dtb_u_u1762 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1765 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u1736) dtb_u_u1737) dtb_u_u1738) dtb_u_u1739) dtb_u_u1745) dtb_u_u1757) dtb_u_u1762) in (let dtb_u_u1767 = (Base_dDiag.C_Check_OkC (dtb_u_u1757)) in dtb_u_u1767)))))
  | _ -> failwith "DT: impossible branch"
))))

# 1333 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIface_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u1751 = (v_ifaceLocNorm ctx) in (let dtb_u_u1752 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) (tool).f_ToolContext_tcDepHashes) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u1751) name) in (match dtb_u_u1752 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1753) -> (let dtb_u_u1755 = (Base_dDiag.C_Check_ErrC (dtb_u_u1753)) in dtb_u_u1755)
  | Base_dDiag.C_Check_OkC (dtb_u_u1757) -> (let dtb_u_u1765 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1757) _u_ueffTok) in (let dtb_u_u1767 = (Base_dDiag.C_Check_OkC (dtb_u_u1757)) in dtb_u_u1767))
  | _ -> failwith "DT: impossible branch"
))))

# 1502 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable = (fun (dtb_u_u1769 : string) (dtb_u_u1770 : string) (dtb_u_u1771 : string) (dtb_u_u1772 : string) (dtb_u_u1778 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1783 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1786 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1769) dtb_u_u1770) dtb_u_u1771) dtb_u_u1772) dtb_u_u1778) dtb_u_u1783) in (let dtb_u_u1788 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1778) dtb_u_u1786)) in dtb_u_u1788))))))

# 1502 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfaceHashTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1786 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1788 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1786)) in dtb_u_u1788)))

# 1539 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface = (fun (dtb_u_u1790 : string) (dtb_u_u1791 : string) (dtb_u_u1792 : string) (dtb_u_u1797 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1798 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1803 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1806 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u1790) dtb_u_u1791) dtb_u_u1797) dtb_u_u1798) dtb_u_u1803) in (let dtb_u_u1808 = { B_dData_dPair.f_Pair_first = dtb_u_u1798; B_dData_dPair.f_Pair_second = dtb_u_u1806 } in dtb_u_u1808))))))

# 1539 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModIface_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1806 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u1808 = { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = dtb_u_u1806 } in dtb_u_u1808)))

# 1565 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readIfaces = (fun (mc0 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__315, dtb__316) -> (match (B_dData_dPair.v_secondOf dtb__315) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readIfaces dtb__316)
  | B_dData_dMaybe.C_Maybe_Just (dtb__317) -> (B_dData_dList.C_List__x58__x58_ (dtb__317, (v_readIfaces dtb__316)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1583 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__318, dtb__319) -> (if ((B_dData_dString.v_startsWith (dtb__318 ^ ".")) mc1) then true else ((v_fromDirty dtb__319) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1578 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__320, dtb__321) -> (if ((v_fromDirty mc0) (dtb__320).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__321))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1575 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleIface) -> ((v_anyExportFrom dirty) (Driver_dIface.v_miExportsOf mi)))

# 1590 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1599 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf mi)) dirty)))) cands)))

# 1552 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u1833 : string) (dtb_u_u1834 : string) (dtb_u_u1835 : string) (dtb_u_u1840 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1841 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1846 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1849 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u1833) dtb_u_u1834) dtb_u_u1835) dtb_u_u1840)) ((v_selfModsOf dtb_u_u1840) dtb_u_u1841)) dtb_u_u1846) in (let dtb_u_u1850 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf dtb_u_u1840) dtb_u_u1841)) in (let dtb_u_u1851 = (v_readIfaces dtb_u_u1849) in (let dtb_u_u1852 = ((B_dData_dList.v_filter (fun (dtb_u_u1857 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1857) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1851))))) dtb_u_u1850) in (let dtb_u_u1853 = ((v_collectClean dtb_u_u1852) dtb_u_u1851) in (let dtb_u_u1855 = (if ((B_dData_dList.v_length dtb_u_u1853) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1853))) in dtb_u_u1855))))))))))

# 1552 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1849 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u1850 = ((B_dData_dList.v_map v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u1851 = (v_readIfaces dtb_u_u1849) in (let dtb_u_u1852 = ((B_dData_dList.v_filter (fun (dtb_u_u1857 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1857) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1851))))) dtb_u_u1850) in (let dtb_u_u1853 = ((v_collectClean dtb_u_u1852) dtb_u_u1851) in (let dtb_u_u1855 = (if ((B_dData_dList.v_length dtb_u_u1853) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1853))) in dtb_u_u1855)))))))

# 222 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u1858 : string) (dtb_u_u1859 : string) (dtb_u_u1860 : string) (dtb_u_u1861 : string) (dtb_u_u1867 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1868 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u1873 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1876 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u1858) dtb_u_u1860) dtb_u_u1861) dtb_u_u1867) (dtb_u_u1868).f_SplitInputs_siClosure) dtb_u_u1873) in (let dtb_u_u1878 = (match dtb_u_u1876 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1880) -> dtb_u_u1880
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1878))))))

# 222 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u1876 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u1878 = (match dtb_u_u1876 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1880) -> dtb_u_u1880
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1878)))

# 1545 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u1881 : string) (dtb_u_u1882 : string) (dtb_u_u1883 : string) (dtb_u_u1884 : string) (dtb_u_u1890 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1895 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1898 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1881) dtb_u_u1882) dtb_u_u1883) dtb_u_u1884) dtb_u_u1890) dtb_u_u1895) in ((Obj.magic (((((v_ownCleanInfoWith dtb_u_u1881) dtb_u_u1883) dtb_u_u1884) dtb_u_u1890) dtb_u_u1898)) dtb_u_u1895))))))

# 1545 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1898 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) dtb_u_u1898)) _u_ueffTok)))

# 1611 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u1899 : string) (dtb_u_u1900 : string) (dtb_u_u1901 : string) (dtb_u_u1902 : string) (dtb_u_u1908 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1913 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1916 = ((((((v_ifaceModsEff_u_udirect dtb_u_u1899) dtb_u_u1900) dtb_u_u1901) dtb_u_u1902) dtb_u_u1908) dtb_u_u1913) in (let dtb_u_u1924 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface dtb_u_u1899) dtb_u_u1901) dtb_u_u1902) dtb_u_u1908)) ((v_selfModsOf dtb_u_u1908) dtb_u_u1916)) dtb_u_u1913) in (let dtb_u_u1925 = ((v_selfModsOf dtb_u_u1908) dtb_u_u1916) in (let dtb_u_u1926 = ((B_dData_dList.v_map v_modNameOf) dtb_u_u1925) in (let dtb_u_u1927 = (v_readIfaces dtb_u_u1924) in (let dtb_u_u1928 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1927) in (let dtb_u_u1929 = ((B_dData_dList.v_filter (fun (dtb_u_u1943 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1943) dtb_u_u1928)))) dtb_u_u1926) in (let dtb_u_u1930 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1927) + 1)) B_dData_dList.C_List_Nil) dtb_u_u1927) in (let dtb_u_u1931 = ((B_dData_dList.v_filter (fun (dtb_u_u1942 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1942) dtb_u_u1929)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1942) dtb_u_u1930)) else false))) dtb_u_u1926) in (let dtb_u_u1932 = ((B_dData_dList.v_filter (fun (dtb_u_u1941 : string) -> ((B_dData_dList.v_memName dtb_u_u1941) dtb_u_u1930))) dtb_u_u1926) in (let dtb_u_u1933 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1908) in (let dtb_u_u1934 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1938 : string) -> (String.concat "" ["explain "; dtb_u_u1933; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1938)); " hit"]))) dtb_u_u1931)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1939 : string) -> (String.concat "" ["explain "; dtb_u_u1933; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1939)); " stale:no-iface"]))) dtb_u_u1929)) ((B_dData_dList.v_map (fun (dtb_u_u1940 : string) -> (String.concat "" ["explain "; dtb_u_u1933; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1940)); " stale:reexport-dirty"]))) dtb_u_u1932))) in (let dtb_u_u1936 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u1934) in dtb_u_u1936)))))))))))))))))

# 1611 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1916 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1924 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModIface nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u1916)) _u_ueffTok) in (let dtb_u_u1925 = ((v_selfModsOf ctx) dtb_u_u1916) in (let dtb_u_u1926 = ((B_dData_dList.v_map v_modNameOf) dtb_u_u1925) in (let dtb_u_u1927 = (v_readIfaces dtb_u_u1924) in (let dtb_u_u1928 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u1927) in (let dtb_u_u1929 = ((B_dData_dList.v_filter (fun (dtb_u_u1943 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1943) dtb_u_u1928)))) dtb_u_u1926) in (let dtb_u_u1930 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1927) + 1)) B_dData_dList.C_List_Nil) dtb_u_u1927) in (let dtb_u_u1931 = ((B_dData_dList.v_filter (fun (dtb_u_u1942 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1942) dtb_u_u1929)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1942) dtb_u_u1930)) else false))) dtb_u_u1926) in (let dtb_u_u1932 = ((B_dData_dList.v_filter (fun (dtb_u_u1941 : string) -> ((B_dData_dList.v_memName dtb_u_u1941) dtb_u_u1930))) dtb_u_u1926) in (let dtb_u_u1933 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1934 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1938 : string) -> (String.concat "" ["explain "; dtb_u_u1933; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1938)); " hit"]))) dtb_u_u1931)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1939 : string) -> (String.concat "" ["explain "; dtb_u_u1933; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1939)); " stale:no-iface"]))) dtb_u_u1929)) ((B_dData_dList.v_map (fun (dtb_u_u1940 : string) -> (String.concat "" ["explain "; dtb_u_u1933; " "; ((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (Obj.magic dtb_u_u1940)); " stale:reexport-dirty"]))) dtb_u_u1932))) in (let dtb_u_u1936 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) dtb_u_u1934) in dtb_u_u1936))))))))))))))

# 1629 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1629 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((Obj.magic (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg))) _u_ueffTok))

# 1633 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1633 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods)) _u_ueffTok))

# 1639 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty = (fun (dtb_u_u1963 : string) (dtb_u_u1964 : string) (dtb_u_u1965 : string) (dtb_u_u1966 : string) (dtb_u_u1972 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1977 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1980 = ((((((v_ownCleanInfo_u_udirect dtb_u_u1963) dtb_u_u1964) dtb_u_u1965) dtb_u_u1966) dtb_u_u1972) dtb_u_u1977) in (let dtb_u_u1982 = (match dtb_u_u1980 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1984) -> dtb_u_u1984
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1982))))))

# 1639 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesOrEmpty_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1980 = ((((((v_ownCleanInfo_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1982 = (match dtb_u_u1980 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1984) -> dtb_u_u1984
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1982)))

# 1365 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold = (fun (dtb_u_u1985 : string) (dtb_u_u1986 : string) (dtb_u_u1987 : string) (dtb_u_u1988 : string) (dtb_u_u1994 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1995 : Driver_dDt.t_CheckedPackage) (dtb_u_u1996 : string) (dtb_u_u1997 : Driver_dIface.t_SourceInfo) -> (Obj.repr ((fun (dtb_u_u2002 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2005 = ((((((v_cleanIfacesOrEmpty_u_udirect dtb_u_u1985) dtb_u_u1986) dtb_u_u1987) dtb_u_u1988) dtb_u_u1994) dtb_u_u2002) in (let dtb_u_u2013 = ((((((v_depIfaceHashTable_u_udirect dtb_u_u1985) dtb_u_u1986) dtb_u_u1987) dtb_u_u1988) dtb_u_u1994) dtb_u_u2002) in (let dtb_u_u2014 = (v_ifaceLocNorm dtb_u_u1994) in (let dtb_u_u2015 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1994)) dtb_u_u1997) dtb_u_u2013) (dtb_u_u1995).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2005) (dtb_u_u1995).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u1995).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1995).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u2014) dtb_u_u1996) in (match dtb_u_u2015 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2016) -> (let dtb_u_u2018 = (Base_dDiag.C_Check_ErrC (dtb_u_u2016)) in dtb_u_u2018)
  | Base_dDiag.C_Check_OkC (dtb_u_u2020) -> (let dtb_u_u2028 = (((((((v_writeModuleIfaceGuarded_u_udirect dtb_u_u1985) dtb_u_u1986) dtb_u_u1987) dtb_u_u1988) dtb_u_u1994) dtb_u_u2020) dtb_u_u2002) in (let dtb_u_u2030 = (Base_dDiag.C_Check_OkC (dtb_u_u2020)) in dtb_u_u2030))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1365 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolWriteModuleIfaceCold_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (name : string) (si : Driver_dIface.t_SourceInfo) _u_ueffTok -> (let dtb_u_u2005 = ((((((v_cleanIfacesOrEmpty_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2013 = ((((((v_depIfaceHashTable_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2014 = (v_ifaceLocNorm ctx) in (let dtb_u_u2015 = ((((((((((Driver_dIface.v_ifaceOfModule (Frontend_dPackages_dPkg.v_contextPackageName ctx)) si) dtb_u_u2013) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2005) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) dtb_u_u2014) name) in (match dtb_u_u2015 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2016) -> (let dtb_u_u2018 = (Base_dDiag.C_Check_ErrC (dtb_u_u2016)) in dtb_u_u2018)
  | Base_dDiag.C_Check_OkC (dtb_u_u2020) -> (let dtb_u_u2028 = (((((((v_writeModuleIfaceGuarded_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2020) _u_ueffTok) in (let dtb_u_u2030 = (Base_dDiag.C_Check_OkC (dtb_u_u2020)) in dtb_u_u2030))
  | _ -> failwith "DT: impossible branch"
))))))

# 1671 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanHashOf = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__344, dtb__345) -> (if ((Driver_dIface.v_miNameOf dtb__344) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Driver_dIface.v_miIfaceHashOf dtb__344))) else ((v_cleanHashOf dtb__345) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1658 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_moduleDepsOk = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__346, dtb__347) -> (match dtb__346 with
  | { B_dData_dPair.f_Pair_first = dtb__348; B_dData_dPair.f_Pair_second = dtb__349 } -> (if (dtb__349 = Driver_dIface.v_depMissingHash) then (((v_moduleDepsOk mc0) mc1) dtb__347) else (match ((B_dData_dList.v_lookupPair dtb__348) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__350) -> (if (dtb__350 = dtb__349) then (((v_moduleDepsOk mc0) mc1) dtb__347) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_cleanHashOf mc1) dtb__348) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__351) -> (if (dtb__351 = dtb__349) then (((v_moduleDepsOk mc0) mc1) dtb__347) else false)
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

# 1315 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanPass = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__352, dtb__353) -> (if (((v_moduleDepsOk mc0) mc2) (Driver_dIface.v_miDepHashesOf dtb__352)) then ((((v_cleanPass mc0) dtb__353) (B_dData_dList.C_List__x58__x58_ (dtb__352, mc2))) (B_dData_dList.C_List__x58__x58_ (dtb__352, mc3))) else (let p = ((((v_cleanPass mc0) dtb__353) mc2) mc3) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__352, (B_dData_dPair.v_firstOf p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse mc3) }
  | _ -> failwith "DT: impossible branch"
))

# 1300 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanFixpoint = (fun (fuel : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (pending : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if (fuel <= 0) then ((B_dData_dList.v_append (B_dData_dList.v_reverse pending)) cleanRev) else (let nd_uscrut4 = ((((v_cleanPass depTbl) pending) cleanRev) B_dData_dList.C_List_Nil) in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__354; B_dData_dPair.f_Pair_second = dtb__355 } -> (match dtb__354 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__355)) cleanRev)
  | _ -> (if ((B_dData_dList.v_length dtb__355) = 0) then cleanRev else (let _u = ((Base_dObs.v_obsCounter "vuna.tool.clean.kept") (B_dData_dList.v_length dtb__355)) in ((((v_cleanFixpoint (fuel - 1)) depTbl) dtb__354) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__355)) cleanRev))))
)
  | _ -> failwith "DT: impossible branch"
))))

# 1691 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u2060 : string) (dtb_u_u2061 : string) (dtb_u_u2065 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u2070 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2073 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u2061) (dtb_u_u2065).Loader_dClosure.f_ClosureMod_cmPath) dtb_u_u2070) in (let dtb_u_u2079 = Obj.obj ((((fun dtb_u_u2083 dtb_u_u2084 -> (Obj.repr ((fun (dtb_u_u2085 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2086 = Obj.obj (dtb_u_u2084) in (dtb_u_u2083 (dtb_u_u2086 dtb_u_u2085))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u2060) dtb_u_u2073))) in (let dtb_u_u2087 = (dtb_u_u2079 dtb_u_u2070) in (let dtb_u_u2093 = Obj.obj ((((fun dtb_u_u2097 dtb_u_u2098 -> (Obj.repr ((fun (dtb_u_u2099 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2100 = Obj.obj (dtb_u_u2098) in (dtb_u_u2097 (dtb_u_u2100 dtb_u_u2099))))))) (fun (dtb_u_u2101 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u2101))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u2060) dtb_u_u2073))) in (let dtb_u_u2102 = (dtb_u_u2093 dtb_u_u2070) in (let dtb_u_u2104 = { B_dData_dPair.f_Pair_first = (dtb_u_u2065).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u2073; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u2065).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u2087; Driver_dIface.f_SourceInfo_siSize = dtb_u_u2102 } } in dtb_u_u2104))))))))))

# 1691 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u2073 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosure.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u2079 = Obj.obj ((((fun dtb_u_u2083 dtb_u_u2084 -> (Obj.repr ((fun (dtb_u_u2085 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2086 = Obj.obj (dtb_u_u2084) in (dtb_u_u2083 (dtb_u_u2086 dtb_u_u2085))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u2073))) in (let dtb_u_u2087 = (dtb_u_u2079 _u_ueffTok) in (let dtb_u_u2093 = Obj.obj ((((fun dtb_u_u2097 dtb_u_u2098 -> (Obj.repr ((fun (dtb_u_u2099 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2100 = Obj.obj (dtb_u_u2098) in (dtb_u_u2097 (dtb_u_u2100 dtb_u_u2099))))))) (fun (dtb_u_u2101 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u2101))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u2073))) in (let dtb_u_u2102 = (dtb_u_u2093 _u_ueffTok) in (let dtb_u_u2104 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u2073; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosure.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u2087; Driver_dIface.f_SourceInfo_siSize = dtb_u_u2102 } } in dtb_u_u2104)))))))

# 1688 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1688 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods))) _u_ueffTok))

# 1706 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__364) -> true
  | _ -> failwith "DT: impossible branch"
))

# 676 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u2115 : string) (dtb_u_u2116 : string) (dtb_u_u2117 : string) (dtb_u_u2118 : string) (dtb_u_u2124 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2124) = "") then (let dtb_u_u2126 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2127 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2126)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u2124)) then (let dtb_u_u2129 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2130 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2129)))) else (Obj.repr ((fun (dtb_u_u2135 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2138 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2115) dtb_u_u2116) dtb_u_u2117) dtb_u_u2118) dtb_u_u2124) dtb_u_u2135) in (let dtb_u_u2140 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2138)) in dtb_u_u2140))))))))

# 676 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u2126 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2126) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u2129 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2129) else (let dtb_u_u2138 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2140 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2138)) in dtb_u_u2140)))))

# 1713 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosure.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosure.f_ClosureMod_cmName) names))

# 1003 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__367) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__367)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 967 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u2149 : string) (dtb_u_u2150 : string) (dtb_u_u2154 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2155 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2156 : string) -> (Obj.repr ((fun (dtb_u_u2161 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2164 = (((((v_probePairs_u_udirect dtb_u_u2149) dtb_u_u2150) dtb_u_u2154) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u2156)) dtb_u_u2155)) dtb_u_u2161) in (let dtb_u_u2165 = ((B_dData_dList.v_map (fun (dtb_u_u2170 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u2170))))) dtb_u_u2164) in (let dtb_u_u2166 = ((B_dData_dList.v_map v_modNameOf) (((v_exportedDepModsOf dtb_u_u2154) dtb_u_u2156) dtb_u_u2155)) in (let dtb_u_u2168 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2166) dtb_u_u2165) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u2164))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u2168))))))))

# 967 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u2164 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u2165 = ((B_dData_dList.v_map (fun (dtb_u_u2170 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair) -> (v_modNameOf (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u2170))))) dtb_u_u2164) in (let dtb_u_u2166 = ((B_dData_dList.v_map v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u2168 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2166) dtb_u_u2165) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u2164))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u2168)))))

# 1722 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__370) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__370) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__371) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__371)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1736 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u2175 : string) -> (Obj.repr ((fun (dtb_u_u2182 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2185 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2175) "VUNA_IFACE_WRITE") dtb_u_u2182) in (let dtb_u_u2187 = (dtb_u_u2185 <> "0") in dtb_u_u2187))))))

# 1736 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u2185 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u2187 = (dtb_u_u2185 <> "0") in dtb_u_u2187)))

# 1840 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__374, dtb__375) -> (if ((B_dData_dList.v_memName (dtb__374).Loader_dClosure.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__375) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__374).Loader_dClosure.f_ClosureMod_cmName, ((v_missingNamesOf dtb__375) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1857 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__376, dtb__377) -> (let h = (Driver_dIface.v_miIfaceHashOf dtb__376) in (let h2 = (Driver_dIface.v_hashOfIface dtb__376) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_miNameOf dtb__376); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__377) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1874 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_writeIfaceObjects = (fun (dtb_u_u2200 : string) (dtb_u_u2201 : string) (dtb_u_u2202 : string) (dtb_u_u2207 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2208 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2209 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u2209 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2210, dtb_u_u2211) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u2210)) dtb_u_u2208) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_writeIfaceObjects dtb_u_u2200) dtb_u_u2201) dtb_u_u2202) dtb_u_u2207) dtb_u_u2208) dtb_u_u2211)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2212) -> (Obj.repr ((fun (dtb_u_u2217 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2220 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u2200) dtb_u_u2201) dtb_u_u2207) dtb_u_u2217) in (let dtb_u_u2228 = ((((v_readIfaceInEff_u_udirect dtb_u_u2200) dtb_u_u2220) (dtb_u_u2212).Loader_dClosure.f_ClosureMod_cmAddr) dtb_u_u2217) in (let dtb_u_u2229 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u2228) dtb_u_u2210) in (let dtb_u_u2237 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u2200) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2220; "/"; (dtb_u_u2212).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2229))) dtb_u_u2217) in (let dtb_u_u2245 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u2200) dtb_u_u2201) dtb_u_u2202) dtb_u_u2207) dtb_u_u2208) dtb_u_u2211) dtb_u_u2217) in (let dtb_u_u2247 = (if (dtb_u_u2237 > 0) then (dtb_u_u2245 + 1) else dtb_u_u2245) in dtb_u_u2247)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2250 = 0 in (Obj.repr ((fun (dtb_u_u2251 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2250))))
  | _ -> failwith "DT: impossible branch"
))
# 1874 "Vuna/Compiler/Driver/Compile.vuna"
and v_writeIfaceObjects_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2210, dtb_u_u2211) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u2210)) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((v_writeIfaceObjects nFs) nEnv) nProcess) mc0) mc1) dtb_u_u2211)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2212) -> (let dtb_u_u2220 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) mc0) _u_ueffTok) in (let dtb_u_u2228 = ((((v_readIfaceInEff_u_udirect nFs) dtb_u_u2220) (dtb_u_u2212).Loader_dClosure.f_ClosureMod_cmAddr) _u_ueffTok) in (let dtb_u_u2229 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u2228) dtb_u_u2210) in (let dtb_u_u2237 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u2220; "/"; (dtb_u_u2212).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u2229))) _u_ueffTok) in (let dtb_u_u2245 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) mc0) mc1) dtb_u_u2211) _u_ueffTok) in (let dtb_u_u2247 = (if (dtb_u_u2237 > 0) then (dtb_u_u2245 + 1) else dtb_u_u2245) in dtb_u_u2247))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2250 = 0 in dtb_u_u2250)
  | _ -> failwith "DT: impossible branch"
))

# 1898 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u2252 : string) -> (Obj.repr ((fun (dtb_u_u2259 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2262 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2252) "VUNA_IFACE_SELFTEST") dtb_u_u2259) in (let dtb_u_u2264 = (dtb_u_u2262 = "1") in dtb_u_u2264))))))

# 1898 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u2262 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u2264 = (dtb_u_u2262 = "1") in dtb_u_u2264)))

# 1652 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u2266 : string) (dtb_u_u2269 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u2274 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2277 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u2266) dtb_u_u2274) in (let dtb_u_u2279 = (if dtb_u_u2277 then ((Driver_dIface.v_hashOfIface dtb_u_u2269) = (Driver_dIface.v_miIfaceHashOf dtb_u_u2269)) else true) in dtb_u_u2279))))))

# 1652 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u2277 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2279 = (if dtb_u_u2277 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_miIfaceHashOf m)) else true) in dtb_u_u2279)))

# 1278 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_cleanSelfOk = (fun (dtb_u_u2281 : string) (dtb_u_u2282 : string) (dtb_u_u2286 : int) (dtb_u_u2287 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2288 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u2287 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2289, dtb_u_u2290) -> (Obj.repr ((fun (dtb_u_u2295 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2298 = (((v_payloadSelfOk_u_udirect dtb_u_u2282) dtb_u_u2289) dtb_u_u2295) in (let dtb_u_u2299 = (if dtb_u_u2298 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u2289))) else 0)) in (let dtb_u_u2307 = ((((v_sourceFresh_u_udirect dtb_u_u2281) dtb_u_u2286) (Driver_dIface.v_miSourceOf dtb_u_u2289)) dtb_u_u2295) in (let dtb_u_u2308 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u2289)) in (let dtb_u_u2309 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u2289)) in (let dtb_u_u2310 = (if (if (if dtb_u_u2307 then dtb_u_u2308 else false) then dtb_u_u2298 else false) then (B_dData_dBool.v_not dtb_u_u2309) else false) in (let dtb_u_u2311 = (if dtb_u_u2298 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u2312 = (if dtb_u_u2307 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u2313 = (if dtb_u_u2308 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u2314 = (if dtb_u_u2309 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk dtb_u_u2281) dtb_u_u2282) dtb_u_u2286) dtb_u_u2290) (if dtb_u_u2310 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u2289, dtb_u_u2288)) else dtb_u_u2288))) dtb_u_u2295))))))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2316 = (B_dData_dList.v_reverse dtb_u_u2288) in (Obj.repr ((fun (dtb_u_u2317 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2316))))
  | _ -> failwith "DT: impossible branch"
))
# 1278 "Vuna/Compiler/Driver/Compile.vuna"
and v_cleanSelfOk_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : int) (mc1 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2289, dtb_u_u2290) -> (let dtb_u_u2298 = (((v_payloadSelfOk_u_udirect nEnv) dtb_u_u2289) _u_ueffTok) in (let dtb_u_u2299 = (if dtb_u_u2298 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=self-hash " ^ (Driver_dIface.v_miNameOf dtb_u_u2289))) else 0)) in (let dtb_u_u2307 = ((((v_sourceFresh_u_udirect nFs) mc0) (Driver_dIface.v_miSourceOf dtb_u_u2289)) _u_ueffTok) in (let dtb_u_u2308 = (Driver_dCache.v_cachedProgramValid (Driver_dIface.v_miCachedOf dtb_u_u2289)) in (let dtb_u_u2309 = (Driver_dIface.v_hasMissingDep (Driver_dIface.v_miDepHashesOf dtb_u_u2289)) in (let dtb_u_u2310 = (if (if (if dtb_u_u2307 then dtb_u_u2308 else false) then dtb_u_u2298 else false) then (B_dData_dBool.v_not dtb_u_u2309) else false) in (let dtb_u_u2311 = (if dtb_u_u2298 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.self") 1)) in (let dtb_u_u2312 = (if dtb_u_u2307 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.fresh") 1)) in (let dtb_u_u2313 = (if dtb_u_u2308 then 0 else ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.cached") 1)) in (let dtb_u_u2314 = (if dtb_u_u2309 then ((Base_dObs.v_obsCounter "vuna.tool.clean.reject.missingdep") 1) else 0) in ((Obj.magic (((((v_cleanSelfOk nFs) nEnv) mc0) dtb_u_u2290) (if dtb_u_u2310 then (B_dData_dList.C_List__x58__x58_ (dtb_u_u2289, mc2)) else mc2))) _u_ueffTok)))))))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2316 = (B_dData_dList.v_reverse mc2) in dtb_u_u2316)
  | _ -> failwith "DT: impossible branch"
))

# 1272 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo = (fun (dtb_u_u2318 : string) (dtb_u_u2319 : string) (dtb_u_u2323 : int) (dtb_u_u2324 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u2325 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2326 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2331 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2334 = ((((((v_cleanSelfOk_u_udirect dtb_u_u2318) dtb_u_u2319) dtb_u_u2323) dtb_u_u2325) B_dData_dList.C_List_Nil) dtb_u_u2331) in (let dtb_u_u2336 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u2334) + 1)) dtb_u_u2324) dtb_u_u2334) dtb_u_u2326) in dtb_u_u2336))))))

# 1272 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanGo_u_udirect = (fun (nFs : string) (nEnv : string) (builtSec : int) (depTbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (cleanRev : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2334 = ((((((v_cleanSelfOk_u_udirect nFs) nEnv) builtSec) cands) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u2336 = ((((v_cleanFixpoint ((B_dData_dList.v_length dtb_u_u2334) + 1)) depTbl) dtb_u_u2334) cleanRev) in dtb_u_u2336)))

# 1244 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules = (fun (dtb_u_u2338 : string) (dtb_u_u2339 : string) (dtb_u_u2340 : string) (dtb_u_u2341 : string) (dtb_u_u2347 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2348 : t_ToolContext) (dtb_u_u2349 : int) (dtb_u_u2350 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2351 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2356 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2359 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2338) dtb_u_u2339) dtb_u_u2340) dtb_u_u2341) dtb_u_u2347) dtb_u_u2356) in (let dtb_u_u2360 = ((B_dData_dList.v_filter ((v_ownCleanWanted dtb_u_u2351) dtb_u_u2350)) ((v_selfModsOf dtb_u_u2347) dtb_u_u2359)) in (let dtb_u_u2361 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u2360)) in (let dtb_u_u2369 = (((((v_readIfaceListPartialEff_u_udirect dtb_u_u2338) dtb_u_u2340) dtb_u_u2347) dtb_u_u2360) dtb_u_u2356) in (let dtb_u_u2370 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u2369)) in ((Obj.magic ((((((v_toolCleanGo dtb_u_u2338) dtb_u_u2340) dtb_u_u2349) (dtb_u_u2348).f_ToolContext_tcDepHashes) dtb_u_u2369) B_dData_dList.C_List_Nil)) dtb_u_u2356))))))))))

# 1244 "Vuna/Compiler/Driver/Compile.vuna"
let v_toolCleanOwnModules_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (tool : t_ToolContext) (builtSec : int) (exclude : string B_dData_dMaybe.t_Maybe) (needed : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2359 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2360 = ((B_dData_dList.v_filter ((v_ownCleanWanted needed) exclude)) ((v_selfModsOf ctx) dtb_u_u2359)) in (let dtb_u_u2361 = ((Base_dObs.v_obsCounter "vuna.tool.clean.cands") (B_dData_dList.v_length dtb_u_u2360)) in (let dtb_u_u2369 = (((((v_readIfaceListPartialEff_u_udirect nFs) nEnv) ctx) dtb_u_u2360) _u_ueffTok) in (let dtb_u_u2370 = ((Base_dObs.v_obsCounter "vuna.tool.clean.read") (B_dData_dList.v_length dtb_u_u2369)) in ((Obj.magic ((((((v_toolCleanGo nFs) nEnv) builtSec) (tool).f_ToolContext_tcDepHashes) dtb_u_u2369) B_dData_dList.C_List_Nil)) _u_ueffTok)))))))

# 1851 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u2371 : string) (dtb_u_u2374 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2379 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2382 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u2371) dtb_u_u2379) in (let dtb_u_u2384 = (if dtb_u_u2382 then (v_ifaceSelfCheckGo dtb_u_u2374) else true) in dtb_u_u2384))))))

# 1851 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2382 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2384 = (if dtb_u_u2382 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u2384)))

# 1754 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u2386 : string) (dtb_u_u2387 : string) (dtb_u_u2388 : string) (dtb_u_u2389 : string) (dtb_u_u2395 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2396 : Driver_dDt.t_CheckedPackage) (dtb_u_u2397 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2398 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2395) = "") then (let dtb_u_u2400 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2401 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2400)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u2395)) then (let dtb_u_u2403 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2404 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2403)))) else (Obj.repr ((fun (dtb_u_u2409 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2412 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u2386) dtb_u_u2388) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u2395)) dtb_u_u2409) in (let dtb_u_u2413 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u2421 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2387) dtb_u_u2409) in (let dtb_u_u2427 = Obj.obj ((match dtb_u_u2397 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2429) -> (let dtb_u_u2431 = dtb_u_u2429 in (Obj.repr ((fun (dtb_u_u2432 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2431))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u2386) dtb_u_u2387) dtb_u_u2388) dtb_u_u2389) dtb_u_u2395)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2433 = (dtb_u_u2427 dtb_u_u2409) in (let dtb_u_u2441 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2387) dtb_u_u2409) in (let dtb_u_u2449 = (((((v_ownSourceInfos_u_udirect dtb_u_u2386) dtb_u_u2388) dtb_u_u2395) dtb_u_u2433) dtb_u_u2409) in (let dtb_u_u2457 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2387) dtb_u_u2409) in (let dtb_u_u2458 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u2395) dtb_u_u2433)) in (let dtb_u_u2459 = ((v_selfModsOf dtb_u_u2395) dtb_u_u2433) in (let dtb_u_u2460 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2398) in (let dtb_u_u2461 = ((v_exportedOwnOf dtb_u_u2395) dtb_u_u2459) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u2395)) dtb_u_u2449) dtb_u_u2458) (dtb_u_u2396).Driver_dDt.f_CheckedPackage_checkedInherited) dtb_u_u2398) (dtb_u_u2396).Driver_dDt.f_CheckedPackage_checkedModules) (dtb_u_u2396).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (dtb_u_u2396).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u2395)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2462) -> (let dtb_u_u2463 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u2462))) else 0) in (let dtb_u_u2465 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2465))
  | Base_dDiag.C_Check_OkC (dtb_u_u2467) -> (let dtb_u_u2475 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2387) dtb_u_u2409) in (let dtb_u_u2476 = ((v_missingNamesOf dtb_u_u2461) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2467)) in (let dtb_u_u2477 = ((B_dData_dList.v_filter (fun (dtb_u_u2522 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u2522)) dtb_u_u2460)))) dtb_u_u2467) in (if ((B_dData_dList.v_length dtb_u_u2476) > 0) then (let dtb_u_u2478 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2459)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u2461)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u2467)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u2476)])) else 0) in (let dtb_u_u2480 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2480)) else (let dtb_u_u2489 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u2388) dtb_u_u2477) dtb_u_u2409) in (if (B_dData_dBool.v_not dtb_u_u2489) then (let dtb_u_u2490 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u2477)))) else 0) in (let dtb_u_u2492 = (Base_dDiag.C_Check_OkC (dtb_u_u2467)) in dtb_u_u2492)) else (let dtb_u_u2501 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u2409) in (let dtb_u_u2509 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u2386) dtb_u_u2388) dtb_u_u2389) dtb_u_u2395) dtb_u_u2459) dtb_u_u2477) dtb_u_u2409) in (let dtb_u_u2517 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u2387) dtb_u_u2409) in (let dtb_u_u2518 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u2509); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u2467)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2459)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2441 - dtb_u_u2421) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2457 - dtb_u_u2441) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2475 - dtb_u_u2457) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2517 - dtb_u_u2475) / 1000)); "ms"])) else 0) in (let dtb_u_u2520 = (Base_dDiag.C_Check_OkC (dtb_u_u2467)) in dtb_u_u2520)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1754 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u2400 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2400) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u2403 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2403) else (let dtb_u_u2412 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u2413 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u2421 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2427 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2429) -> (let dtb_u_u2431 = dtb_u_u2429 in (Obj.repr ((fun (dtb_u_u2432 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2431))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2433 = (dtb_u_u2427 _u_ueffTok) in (let dtb_u_u2441 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2449 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u2433) _u_ueffTok) in (let dtb_u_u2457 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2458 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u2433)) in (let dtb_u_u2459 = ((v_selfModsOf ctx) dtb_u_u2433) in (let dtb_u_u2460 = ((B_dData_dList.v_map Driver_dIface.v_miNameOf) clean) in (let dtb_u_u2461 = ((v_exportedOwnOf ctx) dtb_u_u2459) in (match (((((((((Driver_dIface.v_ifaceOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u2449) dtb_u_u2458) (checked).Driver_dDt.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt.f_CheckedPackage_checkedModules) (checked).Driver_dDt.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2462) -> (let dtb_u_u2463 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiag.v_diagText dtb_u_u2462))) else 0) in (let dtb_u_u2465 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2465))
  | Base_dDiag.C_Check_OkC (dtb_u_u2467) -> (let dtb_u_u2475 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2476 = ((v_missingNamesOf dtb_u_u2461) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2467)) in (let dtb_u_u2477 = ((B_dData_dList.v_filter (fun (dtb_u_u2522 : Driver_dIface.t_ModuleIface) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_miNameOf dtb_u_u2522)) dtb_u_u2460)))) dtb_u_u2467) in (if ((B_dData_dList.v_length dtb_u_u2476) > 0) then (let dtb_u_u2478 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2459)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u2461)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u2467)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u2476)])) else 0) in (let dtb_u_u2480 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2480)) else (let dtb_u_u2489 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u2477) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u2489) then (let dtb_u_u2490 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u2477)))) else 0) in (let dtb_u_u2492 = (Base_dDiag.C_Check_OkC (dtb_u_u2467)) in dtb_u_u2492)) else (let dtb_u_u2501 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u2509 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u2459) dtb_u_u2477) _u_ueffTok) in (let dtb_u_u2517 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u2518 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u2509); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u2467)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u2459)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2441 - dtb_u_u2421) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2457 - dtb_u_u2441) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2475 - dtb_u_u2457) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u2517 - dtb_u_u2475) / 1000)); "ms"])) else 0) in (let dtb_u_u2520 = (Base_dDiag.C_Check_OkC (dtb_u_u2467)) in dtb_u_u2520)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1748 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u2523 : string) (dtb_u_u2524 : string) (dtb_u_u2525 : string) (dtb_u_u2526 : string) (dtb_u_u2532 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2533 : Driver_dDt.t_CheckedPackage) (dtb_u_u2534 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2535 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2540 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2543 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u2525) dtb_u_u2540) in (if (B_dData_dBool.v_not dtb_u_u2543) then (let dtb_u_u2545 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2545) else ((Obj.magic ((((((((v_writeIfaceShadowGo dtb_u_u2523) dtb_u_u2524) dtb_u_u2525) dtb_u_u2526) dtb_u_u2532) dtb_u_u2533) dtb_u_u2534) dtb_u_u2535)) dtb_u_u2540)))))))

# 1748 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2543 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u2543) then (let dtb_u_u2545 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2545) else ((Obj.magic ((((((((v_writeIfaceShadowGo nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean)) _u_ueffTok))))

# 205 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u2547 : string) (dtb_u_u2548 : string) (dtb_u_u2549 : string) (dtb_u_u2550 : string) (dtb_u_u2556 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2557 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2558 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2559 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (dtb_u_u2560 : string) -> (match dtb_u_u2559 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2561) -> (match dtb_u_u2561 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2562; B_dData_dPair.f_Pair_second = dtb_u_u2563 } -> (Obj.repr ((fun (dtb_u_u2568 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2571 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u2547) dtb_u_u2548) dtb_u_u2549) dtb_u_u2550) dtb_u_u2556) dtb_u_u2563) dtb_u_u2557) dtb_u_u2558) dtb_u_u2568) in (match dtb_u_u2571 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2572) -> (let dtb_u_u2574 = (Base_dDiag.C_Check_ErrC (dtb_u_u2572)) in dtb_u_u2574)
  | Base_dDiag.C_Check_OkC (dtb_u_u2576) -> (let dtb_u_u2584 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u2547) dtb_u_u2549) dtb_u_u2550) dtb_u_u2556) dtb_u_u2560) (Driver_dSplit.v_canonicalTopo dtb_u_u2562)) dtb_u_u2568) in (let dtb_u_u2586 = (match dtb_u_u2584 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2588) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2588))
  | Base_dDiag.C_Check_OkC (dtb_u_u2589) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2589; B_dData_dPair.f_Pair_second = (dtb_u_u2563).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2586))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2590) -> (let dtb_u_u2592 = (Base_dDiag.C_Check_ErrC (dtb_u_u2590)) in (Obj.repr ((fun (dtb_u_u2593 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2592))))
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2561) -> (match dtb_u_u2561 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2562; B_dData_dPair.f_Pair_second = dtb_u_u2563 } -> (let dtb_u_u2571 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u2563) mc1) mc2) _u_ueffTok) in (match dtb_u_u2571 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2572) -> (let dtb_u_u2574 = (Base_dDiag.C_Check_ErrC (dtb_u_u2572)) in dtb_u_u2574)
  | Base_dDiag.C_Check_OkC (dtb_u_u2576) -> (let dtb_u_u2584 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u2562)) _u_ueffTok) in (let dtb_u_u2586 = (match dtb_u_u2584 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2588) -> (Base_dDiag.C_Check_ErrC (dtb_u_u2588))
  | Base_dDiag.C_Check_OkC (dtb_u_u2589) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u2589; B_dData_dPair.f_Pair_second = (dtb_u_u2563).Driver_dDt.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2586))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2590) -> (let dtb_u_u2592 = (Base_dDiag.C_Check_ErrC (dtb_u_u2590)) in dtb_u_u2592)
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u2594 : string) (dtb_u_u2595 : string) (dtb_u_u2596 : string) (dtb_u_u2597 : string) (dtb_u_u2598 : string) (dtb_u_u2605 : t_SplitInputs) (dtb_u_u2606 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2607 : string) (dtb_u_u2608 : bool) (dtb_u_u2609 : string) -> (Obj.repr ((fun (dtb_u_u2614 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2617 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u2594) dtb_u_u2596) dtb_u_u2597) dtb_u_u2598) dtb_u_u2606) dtb_u_u2605) dtb_u_u2614) in (let dtb_u_u2625 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2594) dtb_u_u2595) dtb_u_u2596) dtb_u_u2597) dtb_u_u2598) dtb_u_u2606) (dtb_u_u2605).f_SplitInputs_siDepIfaces) dtb_u_u2607) dtb_u_u2608) dtb_u_u2614) in ((Obj.magic (((((((((v_publishChecked dtb_u_u2594) dtb_u_u2596) dtb_u_u2597) dtb_u_u2598) dtb_u_u2606) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2605).f_SplitInputs_siClosure))) dtb_u_u2617) dtb_u_u2625) dtb_u_u2609)) dtb_u_u2614)))))))

# 194 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2617 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u2625 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u2617) dtb_u_u2625) outDir)) _u_ueffTok))))

# 190 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 190 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((Obj.magic ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))

# 234 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u2642 : string) (dtb_u_u2643 : string) (dtb_u_u2644 : string) (dtb_u_u2645 : string) (dtb_u_u2646 : string) (dtb_u_u2653 : t_SplitInputs) (dtb_u_u2654 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2655 : string) (dtb_u_u2656 : bool) (dtb_u_u2657 : string) -> (Obj.repr ((fun (dtb_u_u2662 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2665 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u2642) dtb_u_u2643) dtb_u_u2644) dtb_u_u2645) dtb_u_u2646) dtb_u_u2654) (dtb_u_u2653).f_SplitInputs_siDepIfaces) dtb_u_u2655) dtb_u_u2656) dtb_u_u2662) in (let dtb_u_u2673 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect dtb_u_u2642) dtb_u_u2643) dtb_u_u2645) dtb_u_u2646) dtb_u_u2654) dtb_u_u2655) dtb_u_u2656) dtb_u_u2662) in (let dtb_u_u2674 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u2655)) else 0) in (let dtb_u_u2680 = Obj.obj ((let dtb_u_u2683 = ((((v_auditCompare "compile") dtb_u_u2655) (v_splitSignatureOf dtb_u_u2665)) (v_splitSignatureOf dtb_u_u2673)) in (Obj.repr ((fun (dtb_u_u2684 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2683))))) in (let dtb_u_u2685 = (dtb_u_u2680 dtb_u_u2662) in (match dtb_u_u2685 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2686) -> (let dtb_u_u2688 = (Base_dDiag.C_Check_ErrC (dtb_u_u2686)) in dtb_u_u2688)
  | Base_dDiag.C_Check_OkC (dtb_u_u2690) -> ((Obj.magic (((((((((v_publishChecked dtb_u_u2642) dtb_u_u2644) dtb_u_u2645) dtb_u_u2646) dtb_u_u2654) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u2653).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u2665) dtb_u_u2657)) dtb_u_u2662)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 234 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2665 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u2673 = ((((((((Driver_dDt.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u2674 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u2680 = Obj.obj ((let dtb_u_u2683 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u2665)) (v_splitSignatureOf dtb_u_u2673)) in (Obj.repr ((fun (dtb_u_u2684 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2683))))) in (let dtb_u_u2685 = (dtb_u_u2680 _u_ueffTok) in (match dtb_u_u2685 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2686) -> (let dtb_u_u2688 = (Base_dDiag.C_Check_ErrC (dtb_u_u2686)) in dtb_u_u2688)
  | Base_dDiag.C_Check_OkC (dtb_u_u2690) -> ((Obj.magic (((((((((v_publishChecked nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u2665) outDir)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 159 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u2691 : string) (dtb_u_u2692 : string) (dtb_u_u2693 : string) (dtb_u_u2694 : string) (dtb_u_u2695 : string) (dtb_u_u2702 : t_SplitInputs) (dtb_u_u2703 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2704 : string) (dtb_u_u2705 : bool) (dtb_u_u2706 : string) -> (Obj.repr ((fun (dtb_u_u2711 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2714 = ((v_ifaceAuditRequested_u_udirect dtb_u_u2694) dtb_u_u2711) in (if dtb_u_u2714 then ((Obj.magic ((((((((((v_auditCompile dtb_u_u2691) dtb_u_u2692) dtb_u_u2693) dtb_u_u2694) dtb_u_u2695) dtb_u_u2702) dtb_u_u2703) dtb_u_u2704) dtb_u_u2705) dtb_u_u2706)) dtb_u_u2711) else ((Obj.magic ((((((((((v_compileToDirNormal dtb_u_u2691) dtb_u_u2692) dtb_u_u2693) dtb_u_u2694) dtb_u_u2695) dtb_u_u2702) dtb_u_u2703) dtb_u_u2704) dtb_u_u2705) dtb_u_u2706)) dtb_u_u2711)))))))

# 159 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2714 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2714 then ((Obj.magic ((((((((((v_auditCompile nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok) else ((Obj.magic ((((((((((v_compileToDirNormal nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir)) _u_ueffTok))))

# 1744 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil))

# 1744 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> ((Obj.magic ((((((((v_writeIfaceShadowWithClean nFs) nClock) nEnv) nProcess) ctx) checked) pre) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1731 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) -> (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing))

# 1731 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt.t_CheckedPackage) _u_ueffTok -> ((Obj.magic (((((((v_writeIfaceShadowWith nFs) nClock) nEnv) nProcess) ctx) checked) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok))

# 1914 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u2738 : string) (dtb_u_u2739 : string) (dtb_u_u2740 : string) (dtb_u_u2741 : string) (dtb_u_u2747 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2748 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u2749 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (dtb_u_u2750 : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u2755 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2756 = Obj.obj (dtb_u_u2750) in (let dtb_u_u2758 = (dtb_u_u2756 dtb_u_u2755) in (match dtb_u_u2758 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2759) -> (let dtb_u_u2761 = (Base_dDiag.C_Check_ErrC (dtb_u_u2759)) in dtb_u_u2761)
  | Base_dDiag.C_Check_OkC (dtb_u_u2763) -> (let dtb_u_u2771 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u2738) dtb_u_u2739) dtb_u_u2740) dtb_u_u2741) dtb_u_u2747) (B_dData_dPair.v_secondOf dtb_u_u2763)) dtb_u_u2748) dtb_u_u2749) dtb_u_u2755) in (match dtb_u_u2771 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2772) -> (let dtb_u_u2774 = (Base_dDiag.C_Check_ErrC (dtb_u_u2772)) in dtb_u_u2774)
  | Base_dDiag.C_Check_OkC (dtb_u_u2776) -> (let dtb_u_u2778 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u2763); B_dData_dPair.f_Pair_second = dtb_u_u2776 })) in dtb_u_u2778)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1914 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleIface B_dData_dList.t_List) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u2756 = Obj.obj (checked) in (let dtb_u_u2758 = (dtb_u_u2756 _u_ueffTok) in (match dtb_u_u2758 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2759) -> (let dtb_u_u2761 = (Base_dDiag.C_Check_ErrC (dtb_u_u2759)) in dtb_u_u2761)
  | Base_dDiag.C_Check_OkC (dtb_u_u2763) -> (let dtb_u_u2771 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dPair.v_secondOf dtb_u_u2763)) pre) clean) _u_ueffTok) in (match dtb_u_u2771 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2772) -> (let dtb_u_u2774 = (Base_dDiag.C_Check_ErrC (dtb_u_u2772)) in dtb_u_u2774)
  | Base_dDiag.C_Check_OkC (dtb_u_u2776) -> (let dtb_u_u2778 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb_u_u2763); B_dData_dPair.f_Pair_second = dtb_u_u2776 })) in dtb_u_u2778)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1908 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 1908 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosure.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked)) _u_ueffTok))

# 1434 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe = (fun (dtb_u_u2792 : string) (dtb_u_u2793 : string) (dtb_u_u2794 : string) (dtb_u_u2795 : string) (dtb_u_u2801 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2802 : string) -> (let dtb_u_u2803 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u2808 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2811 = ((((((v_shadowClosureMods_u_udirect dtb_u_u2792) dtb_u_u2793) dtb_u_u2794) dtb_u_u2795) dtb_u_u2801) dtb_u_u2808) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u2792) dtb_u_u2793) dtb_u_u2794) dtb_u_u2795) dtb_u_u2801) dtb_u_u2811) (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u2792) dtb_u_u2794) dtb_u_u2795) dtb_u_u2801) dtb_u_u2802))) dtb_u_u2808)))))))

# 1434 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckExe_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u2803 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u2811 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2811) (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry))) _u_ueffTok))))

# 1905 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) -> (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked))

# 1905 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadow_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : (Base_dDiag.t_Diagnostic B_dData_dList.t_List, Driver_dDt.t_CheckedPackage) B_dData_dPair.t_Pair Base_dDiag.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) B_dData_dMaybe.C_Maybe_Nothing) checked)) _u_ueffTok))

# 1928 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u2823 : string) (dtb_u_u2824 : string) (dtb_u_u2825 : string) (dtb_u_u2830 : bool) (dtb_u_u2831 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2832 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u2830 then (let dtb_u_u2834 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u2835 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2834)))) else (Obj.repr ((fun (dtb_u_u2840 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2843 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2823) dtb_u_u2824) dtb_u_u2825) dtb_u_u2831) dtb_u_u2832) dtb_u_u2840) in (let dtb_u_u2845 = (match dtb_u_u2843 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2847) -> dtb_u_u2847
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2845)))))))

# 1928 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u2834 = B_dData_dList.C_List_Nil in dtb_u_u2834) else (let dtb_u_u2843 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u2845 = (match dtb_u_u2843 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2847) -> dtb_u_u2847
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u2845))))

# 1990 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib = (fun (dtb_u_u2848 : string) (dtb_u_u2849 : string) (dtb_u_u2850 : string) (dtb_u_u2851 : string) (dtb_u_u2857 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2858 : string B_dData_dList.t_List) -> (let dtb_u_u2859 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u2864 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2867 = ((((((v_shadowClosureMods_u_udirect dtb_u_u2848) dtb_u_u2849) dtb_u_u2850) dtb_u_u2851) dtb_u_u2857) dtb_u_u2864) in ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u2848) dtb_u_u2849) dtb_u_u2850) dtb_u_u2851) dtb_u_u2857) dtb_u_u2867) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u2848) dtb_u_u2850) dtb_u_u2851) dtb_u_u2857) dtb_u_u2858))) dtb_u_u2864)))))))

# 1990 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckLib_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2859 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u2867 = ((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2867) (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names))) _u_ueffTok))))

# 73 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u2868 : string) (dtb_u_u2869 : string) (dtb_u_u2870 : string) (dtb_u_u2871 : string) (dtb_u_u2877 : int) (dtb_u_u2878 : bool) (dtb_u_u2879 : bool) (dtb_u_u2880 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u2881 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u2878) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2880)) in (Obj.repr ((fun (dtb_u_u2886 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2889 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2868) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2880)) dtb_u_u2886) in (if dtb_u_u2889 then (let dtb_u_u2897 = (((((((((v_checkUncachedExeAt_u_udirect dtb_u_u2868) dtb_u_u2869) dtb_u_u2870) dtb_u_u2871) dtb_u_u2877) dtb_u_u2879) dtb_u_u2881) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2880)) dtb_u_u2886) in (let dtb_u_u2898 = dtb_u_u2897 in (match dtb_u_u2898 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2899) -> (match dtb_u_u2899 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2900; B_dData_dPair.f_Pair_second = dtb_u_u2901 } -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2880) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2903 = (Base_dDiag.C_Check_OkC (dtb_u_u2900)) in dtb_u_u2903)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2905) -> (let dtb_u_u2913 = ((v_elabFullRequested_u_udirect dtb_u_u2870) dtb_u_u2886) in (let dtb_u_u2914 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2905) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2901)) in (if (if (B_dData_dBool.v_not dtb_u_u2913) then dtb_u_u2914 else false) then (let dtb_u_u2915 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2905)))) else 0) in (let dtb_u_u2917 = (Base_dDiag.C_Check_OkC (dtb_u_u2900)) in dtb_u_u2917)) else (let dtb_u_u2926 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u2868) dtb_u_u2869) dtb_u_u2870) dtb_u_u2871) dtb_u_u2877) false) dtb_u_u2881) dtb_u_u2905) dtb_u_u2886) in (let dtb_u_u2927 = dtb_u_u2926 in (match dtb_u_u2927 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2928) -> (match dtb_u_u2928 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2929; B_dData_dPair.f_Pair_second = dtb_u_u2930 } -> (let dtb_u_u2932 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u2900) dtb_u_u2929))) in dtb_u_u2932)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2934) -> (let dtb_u_u2936 = (Base_dDiag.C_Check_ErrC (dtb_u_u2934)) in dtb_u_u2936)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2938) -> (let dtb_u_u2940 = (Base_dDiag.C_Check_ErrC (dtb_u_u2938)) in dtb_u_u2940)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2880) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2943 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u2880) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u2880)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u2880)) in dtb_u_u2943)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2945) -> (let dtb_u_u2953 = (((((((((v_checkUncachedLibAt_u_udirect dtb_u_u2868) dtb_u_u2869) dtb_u_u2870) dtb_u_u2871) dtb_u_u2877) dtb_u_u2879) dtb_u_u2881) dtb_u_u2945) dtb_u_u2886) in (let dtb_u_u2954 = dtb_u_u2953 in (match dtb_u_u2954 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2955) -> (match dtb_u_u2955 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2956; B_dData_dPair.f_Pair_second = dtb_u_u2957 } -> (let dtb_u_u2959 = (Base_dDiag.C_Check_OkC (dtb_u_u2956)) in dtb_u_u2959)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2961) -> (let dtb_u_u2963 = (Base_dDiag.C_Check_ErrC (dtb_u_u2961)) in dtb_u_u2963)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
# 874 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u2965 : string) (dtb_u_u2966 : string) (dtb_u_u2967 : string) (dtb_u_u2968 : string) (dtb_u_u2974 : int) (dtb_u_u2975 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2976 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u2975).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2978 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u2979 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2978))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2980) -> (Obj.repr ((fun (dtb_u_u2985 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2988 = ((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u2965) dtb_u_u2966) dtb_u_u2967) dtb_u_u2968) dtb_u_u2974) dtb_u_u2975) dtb_u_u2976) dtb_u_u2985) in (match dtb_u_u2988 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2989 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u2991 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2991))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2993) -> (let dtb_u_u2995 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u2993))) in dtb_u_u2995)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 938 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u2997 : string) (dtb_u_u2998 : string) (dtb_u_u2999 : string) (dtb_u_u3000 : string) (dtb_u_u3006 : int) (dtb_u_u3007 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3008 : string) -> (if (dtb_u_u3006 <= 0) then (let dtb_u_u3010 = false in (Obj.repr ((fun (dtb_u_u3011 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3010)))) else (match ((v_findDepPackage dtb_u_u3008) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u3007)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3013 = false in (Obj.repr ((fun (dtb_u_u3014 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3013))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3015) -> (let dtb_u_u3016 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u3008)) else 0) in (Obj.repr ((fun (dtb_u_u3021 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3024 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u3021) in (let dtb_u_u3032 = (((((((((v_checkPackageAt_u_udirect dtb_u_u2997) dtb_u_u2998) dtb_u_u2999) dtb_u_u3000) (dtb_u_u3006 - 1)) false) false) dtb_u_u3015) dtb_u_u3021) in (let dtb_u_u3034 = (match dtb_u_u3032 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3036) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u3037) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u3034)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 956 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u3038 : string) (dtb_u_u3039 : string) (dtb_u_u3040 : string) (dtb_u_u3041 : string) (dtb_u_u3047 : int) (dtb_u_u3048 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3049 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3050 : string) -> (Obj.repr ((fun (dtb_u_u3055 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3058 = ((((((v_probeRequired_u_udirect dtb_u_u3038) dtb_u_u3040) dtb_u_u3048) dtb_u_u3049) dtb_u_u3050) dtb_u_u3055) in (match dtb_u_u3058 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3059) -> (let dtb_u_u3061 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3059)) in dtb_u_u3061)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3070 = ((((((((v_buildDepEffAt_u_udirect dtb_u_u3038) dtb_u_u3039) dtb_u_u3040) dtb_u_u3041) dtb_u_u3047) dtb_u_u3048) dtb_u_u3050) dtb_u_u3055) in (if dtb_u_u3070 then ((Obj.magic (((((v_probeRequired dtb_u_u3038) dtb_u_u3040) dtb_u_u3048) dtb_u_u3049) dtb_u_u3050)) dtb_u_u3055) else (let dtb_u_u3072 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3072)))
  | _ -> failwith "DT: impossible branch"
))))))
# 976 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u3074 : string) (dtb_u_u3075 : string) (dtb_u_u3076 : string) (dtb_u_u3077 : string) (dtb_u_u3083 : int) (dtb_u_u3084 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3085 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3086 : string B_dData_dList.t_List) (dtb_u_u3087 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match dtb_u_u3086 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u3088, dtb_u_u3089) -> (Obj.repr ((fun (dtb_u_u3094 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3097 = (((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u3074) dtb_u_u3075) dtb_u_u3076) dtb_u_u3077) dtb_u_u3083) dtb_u_u3084) dtb_u_u3085) dtb_u_u3088) dtb_u_u3094) in (match dtb_u_u3097 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3099 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3099)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3101) -> ((Obj.magic (((((((((v_goPkgsAt dtb_u_u3074) dtb_u_u3075) dtb_u_u3076) dtb_u_u3077) dtb_u_u3083) dtb_u_u3084) dtb_u_u3085) dtb_u_u3089) ((B_dData_dList.v_append dtb_u_u3087) dtb_u_u3101))) dtb_u_u3094)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u3087) then (let dtb_u_u3102 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u3104 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u3105 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3104))))) else (let dtb_u_u3107 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3087)) in (Obj.repr ((fun (dtb_u_u3108 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3107)))))
  | _ -> failwith "DT: impossible branch"
))
# 1017 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 1382 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt = (fun (dtb_u_u3121 : string) (dtb_u_u3122 : string) (dtb_u_u3123 : string) (dtb_u_u3124 : string) (dtb_u_u3130 : int) (dtb_u_u3131 : bool) (dtb_u_u3132 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3133 : string) -> (Obj.repr ((fun (dtb_u_u3138 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3141 = ((v_elabFullRequested_u_udirect dtb_u_u3123) dtb_u_u3138) in (if dtb_u_u3141 then ((Obj.magic ((((((v_fullCheckExe dtb_u_u3121) dtb_u_u3122) dtb_u_u3123) dtb_u_u3124) dtb_u_u3132) dtb_u_u3133)) dtb_u_u3138) else (let dtb_u_u3149 = ((((((v_summaryClosureMods_u_udirect dtb_u_u3121) dtb_u_u3122) dtb_u_u3123) dtb_u_u3124) dtb_u_u3132) dtb_u_u3138) in (let dtb_u_u3157 = ((v_ifaceAuditRequested_u_udirect dtb_u_u3123) dtb_u_u3138) in (if dtb_u_u3157 then ((Obj.magic (((((((((v_auditCheckExeAt dtb_u_u3121) dtb_u_u3122) dtb_u_u3123) dtb_u_u3124) dtb_u_u3130) dtb_u_u3131) dtb_u_u3132) dtb_u_u3149) dtb_u_u3133)) dtb_u_u3138) else (let dtb_u_u3165 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u3121) dtb_u_u3122) dtb_u_u3123) dtb_u_u3124) dtb_u_u3130) dtb_u_u3131) dtb_u_u3132) dtb_u_u3149) dtb_u_u3133) dtb_u_u3138) in (let dtb_u_u3173 = (((((((v_cleanForWrite_u_udirect dtb_u_u3121) dtb_u_u3123) dtb_u_u3124) dtb_u_u3131) dtb_u_u3132) dtb_u_u3149) dtb_u_u3138) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u3121) dtb_u_u3122) dtb_u_u3123) dtb_u_u3124) dtb_u_u3132) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3149))) dtb_u_u3173) (let dtb_u_u3175 = dtb_u_u3165 in (Obj.repr ((fun (dtb_u_u3176 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3175)))))) dtb_u_u3138))))))))))))
# 1402 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt = (fun (dtb_u_u3177 : string) (dtb_u_u3178 : string) (dtb_u_u3179 : string) (dtb_u_u3180 : string) (dtb_u_u3186 : int) (dtb_u_u3187 : bool) (dtb_u_u3188 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3189 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3190 : string) -> (Obj.repr ((fun (dtb_u_u3195 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3198 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u3177) dtb_u_u3178) dtb_u_u3179) dtb_u_u3180) dtb_u_u3186) dtb_u_u3188) dtb_u_u3189) dtb_u_u3195) in (match dtb_u_u3198 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3199 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts dtb_u_u3177) dtb_u_u3179) dtb_u_u3180) dtb_u_u3188) dtb_u_u3190)) dtb_u_u3195))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3200) -> (let dtb_u_u3208 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u3177) dtb_u_u3179) dtb_u_u3180) dtb_u_u3188) dtb_u_u3189) dtb_u_u3195) in (match dtb_u_u3208 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3209) -> (let dtb_u_u3210 = (if dtb_u_u3187 then B_dData_dList.C_List_Nil else dtb_u_u3209) in (let dtb_u_u3211 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3188)))) else 0) in (let dtb_u_u3212 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3210)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts dtb_u_u3177) dtb_u_u3179) dtb_u_u3180) dtb_u_u3188) dtb_u_u3190) dtb_u_u3200) dtb_u_u3210)) dtb_u_u3195))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3213 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3188)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts dtb_u_u3177) dtb_u_u3179) dtb_u_u3180) dtb_u_u3188) dtb_u_u3190) dtb_u_u3200)) dtb_u_u3195))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1444 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt = (fun (dtb_u_u3214 : string) (dtb_u_u3215 : string) (dtb_u_u3216 : string) (dtb_u_u3217 : string) (dtb_u_u3223 : int) (dtb_u_u3224 : bool) (dtb_u_u3225 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3226 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3227 : string) -> (Obj.repr ((fun (dtb_u_u3232 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3235 = ((((((((((v_summaryCheckExePartsAt_u_udirect dtb_u_u3214) dtb_u_u3215) dtb_u_u3216) dtb_u_u3217) dtb_u_u3223) dtb_u_u3224) dtb_u_u3225) dtb_u_u3226) dtb_u_u3227) dtb_u_u3232) in (let dtb_u_u3243 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect dtb_u_u3214) dtb_u_u3216) dtb_u_u3217) dtb_u_u3225) dtb_u_u3227) dtb_u_u3232) in (let dtb_u_u3244 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ dtb_u_u3227)) else 0) in (let dtb_u_u3250 = Obj.obj ((let dtb_u_u3253 = ((((v_auditCompare "check") dtb_u_u3227) (v_checkSignatureOf dtb_u_u3235)) (v_checkSignatureOf dtb_u_u3243)) in (Obj.repr ((fun (dtb_u_u3254 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3253))))) in (let dtb_u_u3255 = (dtb_u_u3250 dtb_u_u3232) in (match dtb_u_u3255 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3256) -> (let dtb_u_u3258 = (Base_dDiag.C_Check_ErrC (dtb_u_u3256)) in dtb_u_u3258)
  | Base_dDiag.C_Check_OkC (dtb_u_u3260) -> ((Obj.magic (((((((v_checkAndShadowWith dtb_u_u3214) dtb_u_u3215) dtb_u_u3216) dtb_u_u3217) dtb_u_u3225) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3226))) (let dtb_u_u3262 = dtb_u_u3235 in (Obj.repr ((fun (dtb_u_u3263 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3262)))))) dtb_u_u3232)
  | _ -> failwith "DT: impossible branch"
))))))))))
# 1941 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt = (fun (dtb_u_u3264 : string) (dtb_u_u3265 : string) (dtb_u_u3266 : string) (dtb_u_u3267 : string) (dtb_u_u3273 : int) (dtb_u_u3274 : bool) (dtb_u_u3275 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3276 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3281 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3284 = ((v_elabFullRequested_u_udirect dtb_u_u3266) dtb_u_u3281) in (if dtb_u_u3284 then ((Obj.magic ((((((v_fullCheckLib dtb_u_u3264) dtb_u_u3265) dtb_u_u3266) dtb_u_u3267) dtb_u_u3275) dtb_u_u3276)) dtb_u_u3281) else (let dtb_u_u3292 = ((((((v_summaryClosureMods_u_udirect dtb_u_u3264) dtb_u_u3265) dtb_u_u3266) dtb_u_u3267) dtb_u_u3275) dtb_u_u3281) in (let dtb_u_u3300 = ((v_ifaceAuditRequested_u_udirect dtb_u_u3266) dtb_u_u3281) in (if dtb_u_u3300 then ((Obj.magic (((((((((v_auditCheckLibAt dtb_u_u3264) dtb_u_u3265) dtb_u_u3266) dtb_u_u3267) dtb_u_u3273) dtb_u_u3274) dtb_u_u3275) dtb_u_u3292) dtb_u_u3276)) dtb_u_u3281) else (let dtb_u_u3308 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u3264) dtb_u_u3265) dtb_u_u3266) dtb_u_u3267) dtb_u_u3273) dtb_u_u3274) dtb_u_u3275) dtb_u_u3292) dtb_u_u3276) dtb_u_u3281) in (let dtb_u_u3316 = (((((((v_cleanForWrite_u_udirect dtb_u_u3264) dtb_u_u3266) dtb_u_u3267) dtb_u_u3274) dtb_u_u3275) dtb_u_u3292) dtb_u_u3281) in ((Obj.magic ((((((((v_checkAndShadowWithClean dtb_u_u3264) dtb_u_u3265) dtb_u_u3266) dtb_u_u3267) dtb_u_u3275) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3292))) dtb_u_u3316) (let dtb_u_u3318 = dtb_u_u3308 in (Obj.repr ((fun (dtb_u_u3319 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3318)))))) dtb_u_u3281))))))))))))
# 1959 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt = (fun (dtb_u_u3320 : string) (dtb_u_u3321 : string) (dtb_u_u3322 : string) (dtb_u_u3323 : string) (dtb_u_u3329 : int) (dtb_u_u3330 : bool) (dtb_u_u3331 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3332 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3333 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3338 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3341 = ((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u3320) dtb_u_u3321) dtb_u_u3322) dtb_u_u3323) dtb_u_u3329) dtb_u_u3331) dtb_u_u3332) dtb_u_u3338) in (match dtb_u_u3341 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3342 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts dtb_u_u3320) dtb_u_u3322) dtb_u_u3323) dtb_u_u3331) dtb_u_u3333)) dtb_u_u3338))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3343) -> (let dtb_u_u3351 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u3320) dtb_u_u3322) dtb_u_u3323) dtb_u_u3331) dtb_u_u3332) dtb_u_u3338) in (match dtb_u_u3351 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3352) -> (let dtb_u_u3353 = (if dtb_u_u3330 then B_dData_dList.C_List_Nil else dtb_u_u3352) in (let dtb_u_u3354 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3331)))) else 0) in (let dtb_u_u3355 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3353)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts dtb_u_u3320) dtb_u_u3322) dtb_u_u3323) dtb_u_u3331) dtb_u_u3333) dtb_u_u3343) dtb_u_u3353)) dtb_u_u3338))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3356 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u3331)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts dtb_u_u3320) dtb_u_u3322) dtb_u_u3323) dtb_u_u3331) dtb_u_u3333) dtb_u_u3343)) dtb_u_u3338))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1998 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt = (fun (dtb_u_u3357 : string) (dtb_u_u3358 : string) (dtb_u_u3359 : string) (dtb_u_u3360 : string) (dtb_u_u3366 : int) (dtb_u_u3367 : bool) (dtb_u_u3368 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3369 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u3370 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u3375 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3378 = ((((((((((v_summaryCheckLibPartsAt_u_udirect dtb_u_u3357) dtb_u_u3358) dtb_u_u3359) dtb_u_u3360) dtb_u_u3366) dtb_u_u3367) dtb_u_u3368) dtb_u_u3369) dtb_u_u3370) dtb_u_u3375) in (let dtb_u_u3386 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect dtb_u_u3357) dtb_u_u3359) dtb_u_u3360) dtb_u_u3368) dtb_u_u3370) dtb_u_u3375) in (let dtb_u_u3387 = (v_joinLines dtb_u_u3370) in (let dtb_u_u3388 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u3387)) else 0) in (let dtb_u_u3394 = Obj.obj ((let dtb_u_u3397 = ((((v_auditCompare "check-lib") dtb_u_u3387) (v_checkSignatureOf dtb_u_u3378)) (v_checkSignatureOf dtb_u_u3386)) in (Obj.repr ((fun (dtb_u_u3398 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3397))))) in (let dtb_u_u3399 = (dtb_u_u3394 dtb_u_u3375) in (match dtb_u_u3399 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3400) -> (let dtb_u_u3402 = (Base_dDiag.C_Check_ErrC (dtb_u_u3400)) in dtb_u_u3402)
  | Base_dDiag.C_Check_OkC (dtb_u_u3404) -> ((Obj.magic ((((((v_checkAndShadow dtb_u_u3357) dtb_u_u3358) dtb_u_u3359) dtb_u_u3360) dtb_u_u3368) (let dtb_u_u3406 = dtb_u_u3378 in (Obj.repr ((fun (dtb_u_u3407 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3406)))))) dtb_u_u3375)
  | _ -> failwith "DT: impossible branch"
)))))))))))
# 73 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (release : bool) (wantWarnings : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u2881 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u2889 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2889 then (let dtb_u_u2897 = (((((((((v_checkUncachedExeAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u2881) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (let dtb_u_u2898 = dtb_u_u2897 in (match dtb_u_u2898 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2899) -> (match dtb_u_u2899 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2900; B_dData_dPair.f_Pair_second = dtb_u_u2901 } -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2903 = (Base_dDiag.C_Check_OkC (dtb_u_u2900)) in dtb_u_u2903)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2905) -> (let dtb_u_u2913 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u2914 = ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u2905) ((B_dData_dList.v_map Driver_dIface.v_miNameOf) dtb_u_u2901)) in (if (if (B_dData_dBool.v_not dtb_u_u2913) then dtb_u_u2914 else false) then (let dtb_u_u2915 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2905)))) else 0) in (let dtb_u_u2917 = (Base_dDiag.C_Check_OkC (dtb_u_u2900)) in dtb_u_u2917)) else (let dtb_u_u2926 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) false) dtb_u_u2881) dtb_u_u2905) _u_ueffTok) in (let dtb_u_u2927 = dtb_u_u2926 in (match dtb_u_u2927 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2928) -> (match dtb_u_u2928 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2929; B_dData_dPair.f_Pair_second = dtb_u_u2930 } -> (let dtb_u_u2932 = (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append dtb_u_u2900) dtb_u_u2929))) in dtb_u_u2932)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2934) -> (let dtb_u_u2936 = (Base_dDiag.C_Check_ErrC (dtb_u_u2934)) in dtb_u_u2936)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2938) -> (let dtb_u_u2940 = (Base_dDiag.C_Check_ErrC (dtb_u_u2938)) in dtb_u_u2940)
  | _ -> failwith "DT: impossible branch"
))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2943 = ((((Base_dDiagnostics_dPkg.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dDiagnostics_dPkg.C_PkgErr_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u2943)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2945) -> (let dtb_u_u2953 = (((((((((v_checkUncachedLibAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) dtb_u_u2881) dtb_u_u2945) _u_ueffTok) in (let dtb_u_u2954 = dtb_u_u2953 in (match dtb_u_u2954 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2955) -> (match dtb_u_u2955 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2956; B_dData_dPair.f_Pair_second = dtb_u_u2957 } -> (let dtb_u_u2959 = (Base_dDiag.C_Check_OkC (dtb_u_u2956)) in dtb_u_u2959)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2961) -> (let dtb_u_u2963 = (Base_dDiag.C_Check_ErrC (dtb_u_u2961)) in dtb_u_u2963)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 874 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2978 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2978)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2980) -> (let dtb_u_u2988 = ((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u2988 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2989 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u2991 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u2991))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2993) -> (let dtb_u_u2995 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb_u_u2993))) in dtb_u_u2995)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 938 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u3010 = false in dtb_u_u3010) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3013 = false in dtb_u_u3013)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3015) -> (let dtb_u_u3016 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u3024 = ((Base_dObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u3032 = (((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) (fuel - 1)) false) false) dtb_u_u3015) _u_ueffTok) in (let dtb_u_u3034 = (match dtb_u_u3032 with
  | Base_dDiag.C_Check_OkC (dtb_u_u3036) -> true
  | Base_dDiag.C_Check_ErrC (dtb_u_u3037) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u3034))))
  | _ -> failwith "DT: impossible branch"
)))
# 956 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u3058 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u3058 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3059) -> (let dtb_u_u3061 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3059)) in dtb_u_u3061)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3070 = ((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u3070 then ((Obj.magic (((((v_probeRequired nFs) nEnv) ctx) mods) p)) _u_ueffTok) else (let dtb_u_u3072 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3072)))
  | _ -> failwith "DT: impossible branch"
)))
# 976 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : int) (mc1 : Frontend_dPackages_dPkg.t_PackageContext) (mc2 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (Loader_dClosure.t_ClosureMod, Driver_dIface.t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u3088, dtb_u_u3089) -> (let dtb_u_u3097 = (((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u3088) _u_ueffTok) in (match dtb_u_u3097 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3099 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3099)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3101) -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u3089) ((B_dData_dList.v_append mc4) dtb_u_u3101))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc4) then (let dtb_u_u3102 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u3104 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3104)) else (let dtb_u_u3107 = (B_dData_dMaybe.C_Maybe_Just (mc4)) in dtb_u_u3107))
  | _ -> failwith "DT: impossible branch"
))
# 1017 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil)) _u_ueffTok))
# 1382 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u3141 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3141 then ((Obj.magic ((((((v_fullCheckExe nFs) nClock) nEnv) nProcess) ctx) entry)) _u_ueffTok) else (let dtb_u_u3149 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3157 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3157 then ((Obj.magic (((((((((v_auditCheckExeAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3149) entry)) _u_ueffTok) else (let dtb_u_u3165 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3149) entry) _u_ueffTok) in (let dtb_u_u3173 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u3149) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3149))) dtb_u_u3173) (let dtb_u_u3175 = dtb_u_u3165 in (Obj.repr ((fun (dtb_u_u3176 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3175)))))) _u_ueffTok)))))))))
# 1402 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckExePartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u3198 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3198 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3199 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckWithProgramParts nFs) nEnv) nProcess) ctx) entry)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3200) -> (let dtb_u_u3208 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u3208 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3209) -> (let dtb_u_u3210 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u3209) in (let dtb_u_u3211 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u3212 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3210)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckPackageIncrementalParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u3200) dtb_u_u3210)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3213 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckPackageWithIfacesParts nFs) nEnv) nProcess) ctx) entry) dtb_u_u3200)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1444 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckExeAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (entry : string) _u_ueffTok -> (let dtb_u_u3235 = ((((((((((v_summaryCheckExePartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) entry) _u_ueffTok) in (let dtb_u_u3243 = ((((((Driver_dDt.v_dtCheckWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) entry) _u_ueffTok) in (let dtb_u_u3244 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check entry=" ^ entry)) else 0) in (let dtb_u_u3250 = Obj.obj ((let dtb_u_u3253 = ((((v_auditCompare "check") entry) (v_checkSignatureOf dtb_u_u3235)) (v_checkSignatureOf dtb_u_u3243)) in (Obj.repr ((fun (dtb_u_u3254 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3253))))) in (let dtb_u_u3255 = (dtb_u_u3250 _u_ueffTok) in (match dtb_u_u3255 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3256) -> (let dtb_u_u3258 = (Base_dDiag.C_Check_ErrC (dtb_u_u3256)) in dtb_u_u3258)
  | Base_dDiag.C_Check_OkC (dtb_u_u3260) -> ((Obj.magic (((((((v_checkAndShadowWith nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) (let dtb_u_u3262 = dtb_u_u3235 in (Obj.repr ((fun (dtb_u_u3263 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3262)))))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))
# 1941 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3284 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3284 then ((Obj.magic ((((((v_fullCheckLib nFs) nClock) nEnv) nProcess) ctx) names)) _u_ueffTok) else (let dtb_u_u3292 = ((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3300 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3300 then ((Obj.magic (((((((((v_auditCheckLibAt nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3292) names)) _u_ueffTok) else (let dtb_u_u3308 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) dtb_u_u3292) names) _u_ueffTok) in (let dtb_u_u3316 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u3292) _u_ueffTok) in ((Obj.magic ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u3292))) dtb_u_u3316) (let dtb_u_u3318 = dtb_u_u3308 in (Obj.repr ((fun (dtb_u_u3319 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3318)))))) _u_ueffTok)))))))))
# 1959 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckLibPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3341 = ((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u3341 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3342 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((Obj.magic (((((Driver_dDt.v_dtCheckLibraryWithProgramParts nFs) nEnv) nProcess) ctx) names)) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3343) -> (let dtb_u_u3351 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u3351 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3352) -> (let dtb_u_u3353 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u3352) in (let dtb_u_u3354 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u3355 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u3353)))) else 0) in ((Obj.magic (((((((Driver_dDt.v_dtCheckLibraryPackageIncrementalParts nFs) nEnv) nProcess) ctx) names) dtb_u_u3343) dtb_u_u3353)) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u3356 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in ((Obj.magic ((((((Driver_dDt.v_dtCheckLibraryPackageWithIfacesParts nFs) nEnv) nProcess) ctx) names) dtb_u_u3343)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1998 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckLibAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (names : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u3378 = ((((((((((v_summaryCheckLibPartsAt_u_udirect nFs) nClock) nEnv) nProcess) fuel) wantWarnings) ctx) mods) names) _u_ueffTok) in (let dtb_u_u3386 = ((((((Driver_dDt.v_dtCheckLibraryWithProgramParts_u_udirect nFs) nEnv) nProcess) ctx) names) _u_ueffTok) in (let dtb_u_u3387 = (v_joinLines names) in (let dtb_u_u3388 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=check-lib entry=" ^ dtb_u_u3387)) else 0) in (let dtb_u_u3394 = Obj.obj ((let dtb_u_u3397 = ((((v_auditCompare "check-lib") dtb_u_u3387) (v_checkSignatureOf dtb_u_u3378)) (v_checkSignatureOf dtb_u_u3386)) in (Obj.repr ((fun (dtb_u_u3398 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3397))))) in (let dtb_u_u3399 = (dtb_u_u3394 _u_ueffTok) in (match dtb_u_u3399 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u3400) -> (let dtb_u_u3402 = (Base_dDiag.C_Check_ErrC (dtb_u_u3400)) in dtb_u_u3402)
  | Base_dDiag.C_Check_OkC (dtb_u_u3404) -> ((Obj.magic ((((((v_checkAndShadow nFs) nClock) nEnv) nProcess) ctx) (let dtb_u_u3406 = dtb_u_u3378 in (Obj.repr ((fun (dtb_u_u3407 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u3406)))))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))))

# 69 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun nFs nClock nEnv nProcess -> (((((v_checkPackageAt nFs) nClock) nEnv) nProcess) 64))

# 69 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueta6 _u_ueffTok -> ((Obj.magic (((((((v_checkPackage _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5) _u_ueta6)) _u_ueffTok))

# 871 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun nFs nClock nEnv nProcess -> (((((v_depIfacesOfWithAt nFs) nClock) nEnv) nProcess) 64))

# 871 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueta4 _u_ueta5 _u_ueffTok -> ((Obj.magic ((((((v_depIfacesOfWith _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3) _u_ueta4) _u_ueta5)) _u_ueffTok))

# 863 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf = (fun (dtb_u_u3426 : string) (dtb_u_u3427 : string) (dtb_u_u3428 : string) (dtb_u_u3429 : string) (dtb_u_u3435 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3440 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3443 = ((((((v_ifaceModsEff_u_udirect dtb_u_u3426) dtb_u_u3427) dtb_u_u3428) dtb_u_u3429) dtb_u_u3435) dtb_u_u3440) in ((Obj.magic ((((((v_depIfacesOfWith dtb_u_u3426) dtb_u_u3427) dtb_u_u3428) dtb_u_u3429) dtb_u_u3435) dtb_u_u3443)) dtb_u_u3440))))))

# 863 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3443 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((v_depIfacesOfWith nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3443)) _u_ueffTok)))

# 1103 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool = (fun (dtb_u_u3444 : string) (dtb_u_u3445 : string) (dtb_u_u3446 : string) (dtb_u_u3447 : string) (dtb_u_u3453 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3458 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3461 = ((v_toolEnabled_u_udirect dtb_u_u3446) dtb_u_u3458) in (if dtb_u_u3461 then ((Obj.magic (((((v_depIfacesOf dtb_u_u3444) dtb_u_u3445) dtb_u_u3446) dtb_u_u3447) dtb_u_u3453)) dtb_u_u3458) else (let dtb_u_u3463 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3463)))))))

# 1103 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesForTool_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3461 = ((v_toolEnabled_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u3461 then ((Obj.magic (((((v_depIfacesOf nFs) nClock) nEnv) nProcess) ctx)) _u_ueffTok) else (let dtb_u_u3463 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u3463))))

# 2017 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u3465 : string) (dtb_u_u3466 : string) (dtb_u_u3467 : string) (dtb_u_u3468 : string) (dtb_u_u3474 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u3479 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3482 = ((((((v_ifaceModsEff_u_udirect dtb_u_u3465) dtb_u_u3466) dtb_u_u3467) dtb_u_u3468) dtb_u_u3474) dtb_u_u3479) in (let dtb_u_u3490 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u3465) dtb_u_u3466) dtb_u_u3467) dtb_u_u3468) dtb_u_u3474) dtb_u_u3482) dtb_u_u3479) in (let dtb_u_u3492 = { f_SplitInputs_siClosure = dtb_u_u3482; f_SplitInputs_siDepIfaces = dtb_u_u3490 } in dtb_u_u3492)))))))

# 2017 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u3482 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u3490 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u3482) _u_ueffTok) in (let dtb_u_u3492 = { f_SplitInputs_siClosure = dtb_u_u3482; f_SplitInputs_siDepIfaces = dtb_u_u3490 } in dtb_u_u3492))))

# 151 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u3494 : string) (dtb_u_u3495 : string) (dtb_u_u3496 : string) (dtb_u_u3497 : string) (dtb_u_u3498 : string) (dtb_u_u3505 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u3506 : string) (dtb_u_u3507 : bool) (dtb_u_u3508 : string) -> (Obj.repr ((fun (dtb_u_u3513 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u3516 = ((((((v_splitInputsOf_u_udirect dtb_u_u3494) dtb_u_u3496) dtb_u_u3497) dtb_u_u3498) dtb_u_u3505) dtb_u_u3513) in ((Obj.magic ((((((((((v_compileToDirGiven dtb_u_u3494) dtb_u_u3495) dtb_u_u3496) dtb_u_u3497) dtb_u_u3498) dtb_u_u3516) dtb_u_u3505) dtb_u_u3506) dtb_u_u3507) dtb_u_u3508)) dtb_u_u3513))))))

# 151 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u3516 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((Obj.magic ((((((((((v_compileToDirGiven nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u3516) ctx) entry) printResult) outDir)) _u_ueffTok)))

# 1134 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepIfaces = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__578; f_ToolContext_tcDepHashes = dtb__579; f_ToolContext_tcNeeded = dtb__580; f_ToolContext_tcOwnNames = dtb__581; f_ToolContext_tcStats = dtb__582 } -> dtb__578
  | _ -> failwith "DT: impossible branch"
))

# 1135 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcDepHashes = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__583; f_ToolContext_tcDepHashes = dtb__584; f_ToolContext_tcNeeded = dtb__585; f_ToolContext_tcOwnNames = dtb__586; f_ToolContext_tcStats = dtb__587 } -> dtb__584
  | _ -> failwith "DT: impossible branch"
))

# 1136 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcNeeded = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__588; f_ToolContext_tcDepHashes = dtb__589; f_ToolContext_tcNeeded = dtb__590; f_ToolContext_tcOwnNames = dtb__591; f_ToolContext_tcStats = dtb__592 } -> dtb__590
  | _ -> failwith "DT: impossible branch"
))

# 1139 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcOwnNames = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__593; f_ToolContext_tcDepHashes = dtb__594; f_ToolContext_tcNeeded = dtb__595; f_ToolContext_tcOwnNames = dtb__596; f_ToolContext_tcStats = dtb__597 } -> dtb__596
  | _ -> failwith "DT: impossible branch"
))

# 1140 "Vuna/Compiler/Driver/Compile.vuna"
let v_tcStats = (fun (p : t_ToolContext) -> (match p with
  | { f_ToolContext_tcDepIfaces = dtb__598; f_ToolContext_tcDepHashes = dtb__599; f_ToolContext_tcNeeded = dtb__600; f_ToolContext_tcOwnNames = dtb__601; f_ToolContext_tcStats = dtb__602 } -> dtb__602
  | _ -> failwith "DT: impossible branch"
))

# 2013 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__603; f_SplitInputs_siDepIfaces = dtb__604 } -> dtb__603
  | _ -> failwith "DT: impossible branch"
))

# 2014 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__605; f_SplitInputs_siDepIfaces = dtb__606 } -> dtb__606
  | _ -> failwith "DT: impossible branch"
))
