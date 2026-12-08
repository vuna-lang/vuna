open Vuna_runtime
type t_CheckScopes = { f_CheckScopes_csLib : bool; f_CheckScopes_csApp : bool; f_CheckScopes_csTests : bool }
and t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosureGraph.t_ClosureMod Core.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleState Core.t_List B_dData_dMaybe.t_Maybe }

# 79 "Vunac/Driver/Compile.vuna"
let v_checkScopesLib = { f_CheckScopes_csLib = true; f_CheckScopes_csApp = false; f_CheckScopes_csTests = false }

# 83 "Vunac/Driver/Compile.vuna"
let v_checkScopesApp = { f_CheckScopes_csLib = false; f_CheckScopes_csApp = true; f_CheckScopes_csTests = false }

# 87 "Vunac/Driver/Compile.vuna"
let v_checkScopesTests = { f_CheckScopes_csLib = false; f_CheckScopes_csApp = false; f_CheckScopes_csTests = true }

# 91 "Vunac/Driver/Compile.vuna"
let v_checkScopesLibApp = { f_CheckScopes_csLib = true; f_CheckScopes_csApp = true; f_CheckScopes_csTests = false }

# 95 "Vunac/Driver/Compile.vuna"
let v_checkScopesAll = { f_CheckScopes_csLib = true; f_CheckScopes_csApp = true; f_CheckScopes_csTests = true }

# 98 "Vunac/Driver/Compile.vuna"
let v_checkScopesMerge = (fun (a : t_CheckScopes) (b : t_CheckScopes) -> { f_CheckScopes_csLib = (if (a).f_CheckScopes_csLib then true else (b).f_CheckScopes_csLib); f_CheckScopes_csApp = (if (a).f_CheckScopes_csApp then true else (b).f_CheckScopes_csApp); f_CheckScopes_csTests = (if (a).f_CheckScopes_csTests then true else (b).f_CheckScopes_csTests) })

# 102 "Vunac/Driver/Compile.vuna"
let v_checkScopesAnyPackage = (fun (s : t_CheckScopes) -> (if (s).f_CheckScopes_csLib then true else (s).f_CheckScopes_csApp))

# 128 "Vunac/Driver/Compile.vuna"
let v_isOwnLibMod = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (m : Loader_dClosureGraph.t_ClosureMod) -> (if ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_packageName pkg)) then ((B_dData_dString.v_startsWith ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib/")) (m).Loader_dClosureGraph.f_ClosureMod_cmPath) else false))

# 131 "Vunac/Driver/Compile.vuna"
let v_ownLibModuleNames = (fun (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (pkg : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> dtb__0
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Loader_dClosureGraph.v_cmName) ((B_dData_dList.v_filter (v_isOwnLibMod pkg)) raw))
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vunac/Driver/Compile.vuna"
let v_combineCheckResults = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List Base_dDiagnostic.t_Check) (mc1 : Base_dDiagnostic.t_Diagnostic Core.t_List Base_dDiagnostic.t_Check) -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__1) -> (match mc1 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__2) -> (Base_dDiagnostic.C_Check_ErrC (dtb__1))
  | Base_dDiagnostic.C_Check_OkC (dtb__3) -> (Base_dDiagnostic.C_Check_ErrC (dtb__1))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb__4) -> (match mc1 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__5) -> (Base_dDiagnostic.C_Check_ErrC (dtb__5))
  | Base_dDiagnostic.C_Check_OkC (dtb__6) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append dtb__4) dtb__6)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 146 "Vunac/Driver/Compile.vuna"
let v_dropSecondOk = (fun mc0 -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__7) -> (Base_dDiagnostic.C_Check_ErrC (dtb__7))
  | Base_dDiagnostic.C_Check_OkC (dtb__8) -> (match dtb__8 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__9; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__10 } -> (Base_dDiagnostic.C_Check_OkC (dtb__9))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vunac/Driver/Compile.vuna"
let rec v_ensureDirPathFuel = (fun (dtb_u_u23 : string) (dtb_u_u24 : string) (dtb_u_u28 : int) (dtb_u_u29 : string) -> (if (dtb_u_u28 <= 0) then (let dtb_u_u31 = 0 in (Obj.repr ((fun dtb_u_u32 -> dtb_u_u31)))) else (if (if (if (dtb_u_u29 = "") then true else (dtb_u_u29 = ".")) then true else (dtb_u_u29 = "/")) then (let dtb_u_u34 = 0 in (Obj.repr ((fun dtb_u_u35 -> dtb_u_u34)))) else (Obj.repr ((fun dtb_u_u40 -> (let dtb_u_u43 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u23) dtb_u_u29) dtb_u_u40) in (if dtb_u_u43 then (let dtb_u_u45 = 0 in dtb_u_u45) else (let dtb_u_u54 = (((((v_ensureDirPathFuel_u_udirect dtb_u_u23) dtb_u_u24) (dtb_u_u28 - 1)) (Base_dLoc.v_parentOfPath dtb_u_u29)) dtb_u_u40) in (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u23) dtb_u_u29) dtb_u_u40))))))))))
# 210 "Vunac/Driver/Compile.vuna"
and v_ensureDirPathFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u31 = 0 in dtb_u_u31) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u34 = 0 in dtb_u_u34) else (let dtb_u_u43 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u43 then (let dtb_u_u45 = 0 in dtb_u_u45) else (let dtb_u_u54 = (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) (fuel - 1)) (Base_dLoc.v_parentOfPath path)) _u_ueffTok) in (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) path) _u_ueffTok)))))))

# 207 "Vunac/Driver/Compile.vuna"
let v_ensureDirPath = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_ensureDirPathFuel nFs) nProcess) 256) path))

# 207 "Vunac/Driver/Compile.vuna"
let v_ensureDirPath_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) 256) path) _u_ueffTok))

# 248 "Vunac/Driver/Compile.vuna"
let v_modHashPair = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (m).Loader_dClosureGraph.f_ClosureMod_cmAddr })

# 261 "Vunac/Driver/Compile.vuna"
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleState Core.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt_dEmit.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> ((((((((Driver_dDt_dEmit.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__15)
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vunac/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleState Core.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u77) -> (((((((((Driver_dDt_dEmit.v_dtSplitProjectWithIfaces_u_udirect nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u77) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 339 "Vunac/Driver/Compile.vuna"
let v_codegenReuseKey = (fun (tag : string) (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (Loader_dContentAddress.v_hashHex (String.concat "" ["codegen-reuse 1|"; tag; "|"; (m).Loader_dClosureGraph.f_ClosureMod_cmAddr])) })

# 326 "Vunac/Driver/Compile.vuna"
let v_codegenReuseFor = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u85 : t_SplitInputs) (dtb_u_u86 : string) -> (Obj.repr ((fun dtb_u_u91 -> (let dtb_u_u94 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u81) "VUNA_CODEGEN_REUSE") dtb_u_u91) in (if (dtb_u_u94 = "0") then (let dtb_u_u96 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u96) else (let dtb_u_u105 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect dtb_u_u80) dtb_u_u81) dtb_u_u91) in (let dtb_u_u106 = ((B_dData_dList.v_map (v_codegenReuseKey dtb_u_u105)) (dtb_u_u85).f_SplitInputs_siClosure) in (let dtb_u_u108 = (B_dData_dMaybe.C_Maybe_Just ({ Driver_dSplit.f_SplitReuse_srDir = dtb_u_u86; Driver_dSplit.f_SplitReuse_srKeys = dtb_u_u106 })) in dtb_u_u108)))))))))

# 326 "Vunac/Driver/Compile.vuna"
let v_codegenReuseFor_u_udirect = (fun (nFs : string) (nEnv : string) (inputs : t_SplitInputs) (outDir : string) _u_ueffTok -> (let dtb_u_u94 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CODEGEN_REUSE") _u_ueffTok) in (if (dtb_u_u94 = "0") then (let dtb_u_u96 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u96) else (let dtb_u_u105 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u106 = ((B_dData_dList.v_map (v_codegenReuseKey dtb_u_u105)) (inputs).f_SplitInputs_siClosure) in (let dtb_u_u108 = (B_dData_dMaybe.C_Maybe_Just ({ Driver_dSplit.f_SplitReuse_srDir = outDir; Driver_dSplit.f_SplitReuse_srKeys = dtb_u_u106 })) in dtb_u_u108))))))

# 376 "Vunac/Driver/Compile.vuna"
let rec v_findSplitByUnit = (fun (mc0 : string) (mc1 : Driver_dSplit.t_SplitFile Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((Driver_dSplit.v_splitUnitOfFile dtb__20) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__20)) else ((v_findSplitByUnit mc0) dtb__21))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 351 "Vunac/Driver/Compile.vuna"
let rec v_saveCodegenReuseGo = (fun (dtb_u_u114 : string) (dtb_u_u117 : Driver_dSplit.t_SplitReuse) (dtb_u_u118 : Driver_dSplit.t_SplitFile Core.t_List) (dtb_u_u119 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match dtb_u_u119 with
  | Core.C_List__x58__x58_ (dtb_u_u120, dtb_u_u121) -> (match dtb_u_u120 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u123 } -> (let dtb_u_u124 = (Driver_dSplitGen.v_splitUnitOfModule dtb_u_u122) in (let dtb_u_u125 = (String.concat "" [(dtb_u_u117).Driver_dSplit.f_SplitReuse_srDir; "/.codegen-reuse/"; dtb_u_u124; ".meta"]) in (match ((v_findSplitByUnit dtb_u_u124) dtb_u_u118) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_saveCodegenReuseGo dtb_u_u114) dtb_u_u117) dtb_u_u118) dtb_u_u121)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u126) -> (let dtb_u_u127 = (String.concat "" [dtb_u_u123; "\n"; (Driver_dSplit.v_splitName dtb_u_u126); "\n"; (Driver_dSplit.v_splitPath dtb_u_u126); "\n"; ((B_dData_dString.v_join " ") (Driver_dSplit.v_splitDeps dtb_u_u126)); "\n"]) in (Obj.repr ((fun dtb_u_u132 -> (let dtb_u_u135 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u114) dtb_u_u125) dtb_u_u132) in (let dtb_u_u141 = Obj.obj ((if dtb_u_u135 then (((fun dtb_u_u145 dtb_u_u146 -> (Obj.repr ((fun dtb_u_u147 -> (let dtb_u_u148 = Obj.obj (dtb_u_u146) in (dtb_u_u145 (dtb_u_u148 dtb_u_u147))))))) (fun (dtb_u_u149 : string) -> (dtb_u_u149 = dtb_u_u127))) ((B_dEffect_dFs.v_fsReadFile dtb_u_u114) dtb_u_u125)) else (let dtb_u_u151 = false in (Obj.repr ((fun dtb_u_u152 -> dtb_u_u151)))))) in (let dtb_u_u153 = (dtb_u_u141 dtb_u_u132) in (let dtb_u_u159 = Obj.obj ((if dtb_u_u153 then (let dtb_u_u162 = Core.C_Unit_MkUnit in (Obj.repr ((fun dtb_u_u163 -> dtb_u_u162)))) else (Obj.repr ((fun dtb_u_u168 -> (let dtb_u_u171 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u114) dtb_u_u125) dtb_u_u127) dtb_u_u168) in (let dtb_u_u173 = Core.C_Unit_MkUnit in dtb_u_u173))))))) in (let dtb_u_u175 = (dtb_u_u159 dtb_u_u132) in (((((v_saveCodegenReuseGo_u_udirect dtb_u_u114) dtb_u_u117) dtb_u_u118) dtb_u_u121) dtb_u_u132))))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u177 = Core.C_Unit_MkUnit in (Obj.repr ((fun dtb_u_u178 -> dtb_u_u177))))
  | _ -> failwith "DT: impossible branch"
))
# 351 "Vunac/Driver/Compile.vuna"
and v_saveCodegenReuseGo_u_udirect = (fun (nFs : string) (mc0 : Driver_dSplit.t_SplitReuse) (mc1 : Driver_dSplit.t_SplitFile Core.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) _u_ueffTok -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb_u_u120, dtb_u_u121) -> (match dtb_u_u120 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u123 } -> (let dtb_u_u124 = (Driver_dSplitGen.v_splitUnitOfModule dtb_u_u122) in (let dtb_u_u125 = (String.concat "" [(mc0).Driver_dSplit.f_SplitReuse_srDir; "/.codegen-reuse/"; dtb_u_u124; ".meta"]) in (match ((v_findSplitByUnit dtb_u_u124) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_saveCodegenReuseGo_u_udirect nFs) mc0) mc1) dtb_u_u121) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u126) -> (let dtb_u_u127 = (String.concat "" [dtb_u_u123; "\n"; (Driver_dSplit.v_splitName dtb_u_u126); "\n"; (Driver_dSplit.v_splitPath dtb_u_u126); "\n"; ((B_dData_dString.v_join " ") (Driver_dSplit.v_splitDeps dtb_u_u126)); "\n"]) in (let dtb_u_u135 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u125) _u_ueffTok) in (let dtb_u_u141 = Obj.obj ((if dtb_u_u135 then (((fun dtb_u_u145 dtb_u_u146 -> (Obj.repr ((fun dtb_u_u147 -> (let dtb_u_u148 = Obj.obj (dtb_u_u146) in (dtb_u_u145 (dtb_u_u148 dtb_u_u147))))))) (fun (dtb_u_u149 : string) -> (dtb_u_u149 = dtb_u_u127))) ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u125)) else (let dtb_u_u151 = false in (Obj.repr ((fun dtb_u_u152 -> dtb_u_u151)))))) in (let dtb_u_u153 = (dtb_u_u141 _u_ueffTok) in (let dtb_u_u159 = Obj.obj ((if dtb_u_u153 then (let dtb_u_u162 = Core.C_Unit_MkUnit in (Obj.repr ((fun dtb_u_u163 -> dtb_u_u162)))) else (Obj.repr ((fun dtb_u_u168 -> (let dtb_u_u171 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u125) dtb_u_u127) dtb_u_u168) in (let dtb_u_u173 = Core.C_Unit_MkUnit in dtb_u_u173))))))) in (let dtb_u_u175 = (dtb_u_u159 _u_ueffTok) in (((((v_saveCodegenReuseGo_u_udirect nFs) mc0) mc1) dtb_u_u121) _u_ueffTok)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u177 = Core.C_Unit_MkUnit in dtb_u_u177)
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vunac/Driver/Compile.vuna"
let v_saveCodegenReuse = (fun (dtb_u_u179 : string) (dtb_u_u180 : string) (dtb_u_u184 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) (dtb_u_u185 : Driver_dSplit.t_SplitFile Core.t_List) -> (match dtb_u_u184 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u186) -> (Obj.repr ((fun dtb_u_u191 -> (let dtb_u_u194 = ((((v_ensureDirPath_u_udirect dtb_u_u179) dtb_u_u180) ((dtb_u_u186).Driver_dSplit.f_SplitReuse_srDir ^ "/.codegen-reuse")) dtb_u_u191) in (let dtb_u_u202 = (((((v_saveCodegenReuseGo_u_udirect dtb_u_u179) dtb_u_u186) dtb_u_u185) (dtb_u_u186).Driver_dSplit.f_SplitReuse_srKeys) dtb_u_u191) in (let dtb_u_u204 = Core.C_Unit_MkUnit in dtb_u_u204))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u207 = Core.C_Unit_MkUnit in (Obj.repr ((fun dtb_u_u208 -> dtb_u_u207))))
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vunac/Driver/Compile.vuna"
let v_saveCodegenReuse_u_udirect = (fun (nFs : string) (nProcess : string) (mc0 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) (mc1 : Driver_dSplit.t_SplitFile Core.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u186) -> (let dtb_u_u194 = ((((v_ensureDirPath_u_udirect nFs) nProcess) ((dtb_u_u186).Driver_dSplit.f_SplitReuse_srDir ^ "/.codegen-reuse")) _u_ueffTok) in (let dtb_u_u202 = (((((v_saveCodegenReuseGo_u_udirect nFs) dtb_u_u186) mc1) (dtb_u_u186).Driver_dSplit.f_SplitReuse_srKeys) _u_ueffTok) in (let dtb_u_u204 = Core.C_Unit_MkUnit in dtb_u_u204)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u207 = Core.C_Unit_MkUnit in dtb_u_u207)
  | _ -> failwith "DT: impossible branch"
))

# 410 "Vunac/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u209 : string) (dtb_u_u212 : string) (dtb_u_u213 : string) -> (Obj.repr ((fun dtb_u_u218 -> (let dtb_u_u221 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u218) in (if dtb_u_u221 then (let dtb_u_u229 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u218) in (if (dtb_u_u229 = dtb_u_u213) then (let dtb_u_u231 = 0 in dtb_u_u231) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u213) dtb_u_u218))) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u213) dtb_u_u218)))))))

# 410 "Vunac/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u221 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u221 then (let dtb_u_u229 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u229 = content) then (let dtb_u_u231 = 0 in dtb_u_u231) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) path) content) _u_ueffTok))) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) path) content) _u_ueffTok))))

# 423 "Vunac/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u233 : string) (dtb_u_u234 : string) (dtb_u_u235 : string) (dtb_u_u240 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u241 : string) (dtb_u_u242 : Driver_dSplit.t_SplitFile Core.t_List) -> (Obj.repr ((fun dtb_u_u247 -> (let dtb_u_u250 = ((((v_ensureDirPath_u_udirect dtb_u_u233) dtb_u_u235) dtb_u_u241) dtb_u_u247) in (let dtb_u_u258 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect dtb_u_u233) dtb_u_u234) dtb_u_u235) dtb_u_u240) dtb_u_u247) in (let dtb_u_u266 = ((((v_writeFileIfChanged_u_udirect dtb_u_u233) (String.concat "" [dtb_u_u241; "/"; Loader_dCompilerId.v_buildIdFileName])) (dtb_u_u258 ^ "\n")) dtb_u_u247) in (let dtb_u_u267 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u275 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u233) dtb_u_u241) dtb_u_u242) dtb_u_u247) in (match dtb_u_u275 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u276) -> (let dtb_u_u278 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u276)) in dtb_u_u278)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u280) -> (let dtb_u_u281 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u282 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u290 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u233) (dtb_u_u241 ^ "/build.sh")) (Driver_dSplit.v_buildScript dtb_u_u242)) dtb_u_u247) in (let dtb_u_u291 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u293 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u280)) in dtb_u_u293)))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 423 "Vunac/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile Core.t_List) _u_ueffTok -> (let dtb_u_u250 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u258 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u266 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dCompilerId.v_buildIdFileName])) (dtb_u_u258 ^ "\n")) _u_ueffTok) in (let dtb_u_u267 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u275 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u275 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u276) -> (let dtb_u_u278 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u276)) in dtb_u_u278)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u280) -> (let dtb_u_u281 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u282 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u290 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) (Driver_dSplit.v_buildScript files)) _u_ueffTok) in (let dtb_u_u291 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u293 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u280)) in dtb_u_u293)))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 449 "Vunac/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u295 : string) (dtb_u_u298 : string) (dtb_u_u299 : string) (dtb_u_u300 : string) -> (Obj.repr ((fun dtb_u_u305 -> (let dtb_u_u308 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u295) dtb_u_u298) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", (Core.C_List__x58__x58_ (dtb_u_u299, Core.C_List_Nil))))))) dtb_u_u305) in (let dtb_u_u310 = (if (dtb_u_u308 = 0) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["build: "; dtb_u_u300; ": sh build.sh "; dtb_u_u299; " failed in "; dtb_u_u298; " (exit "; (string_of_int dtb_u_u308); ")"]))) in dtb_u_u310))))))

# 449 "Vunac/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u308 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) dir) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", (Core.C_List__x58__x58_ (out, Core.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u310 = (if (dtb_u_u308 = 0) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u308); ")"]))) in dtb_u_u310)))

# 461 "Vunac/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dContentAddress.v_addrOf (Core.C_List__x58__x58_ ("pkg", (Core.C_List__x58__x58_ (name, Core.C_List_Nil))))))

# 483 "Vunac/Driver/Compile.vuna"
let v_needsImport = (fun (imports : string Core.t_List) (name : string) -> (Core.v_not ((B_dData_dList.v_memName name) imports)))

# 487 "Vunac/Driver/Compile.vuna"
let v_appendCoreImport = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (if (if ((m).Loader_dClosureGraph.f_ClosureMod_cmName = "Core") then true else (Core.v_not ((v_needsImport (m).Loader_dClosureGraph.f_ClosureMod_cmImports) "Core"))) then m else { Loader_dClosureGraph.f_ClosureMod_cmPkg = (m).Loader_dClosureGraph.f_ClosureMod_cmPkg; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgEnv; Loader_dClosureGraph.f_ClosureMod_cmName = (m).Loader_dClosureGraph.f_ClosureMod_cmName; Loader_dClosureGraph.f_ClosureMod_cmPath = (m).Loader_dClosureGraph.f_ClosureMod_cmPath; Loader_dClosureGraph.f_ClosureMod_cmSrc = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Loader_dClosureGraph.f_ClosureMod_cmKey = (m).Loader_dClosureGraph.f_ClosureMod_cmKey; Loader_dClosureGraph.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosureGraph.f_ClosureMod_cmImports) (Core.C_List__x58__x58_ ("Core", Core.C_List_Nil))); Loader_dClosureGraph.f_ClosureMod_cmAddr = "" }))

# 503 "Vunac/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 506 "Vunac/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 518 "Vunac/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> dtb__59
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 528 "Vunac/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Driver_dCompile_dIfaceStore.v_modNameOf m); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" [(m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosureGraph.f_ClosureMod_cmSrc]) })

# 525 "Vunac/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 532 "Vunac/Driver/Compile.vuna"
let v_stateKeyOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosureGraph.t_ClosureMod) -> (Loader_dContentAddress.v_addrOf ((B_dData_dList.v_append (Core.C_List__x58__x58_ ("module-state", (Core.C_List__x58__x58_ (Driver_dCompile_dIfaceStore.v_stateObjectCodec, (Core.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey, (Core.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmName, (Core.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmSrc, (Core.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmPkgEnv, Core.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosureGraph.f_ClosureMod_cmImports))))

# 537 "Vunac/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosureGraph.t_ClosureMod) -> { Loader_dClosureGraph.f_ClosureMod_cmPkg = (m).Loader_dClosureGraph.f_ClosureMod_cmPkg; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgEnv; Loader_dClosureGraph.f_ClosureMod_cmName = (m).Loader_dClosureGraph.f_ClosureMod_cmName; Loader_dClosureGraph.f_ClosureMod_cmPath = (m).Loader_dClosureGraph.f_ClosureMod_cmPath; Loader_dClosureGraph.f_ClosureMod_cmSrc = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Loader_dClosureGraph.f_ClosureMod_cmKey = (m).Loader_dClosureGraph.f_ClosureMod_cmKey; Loader_dClosureGraph.f_ClosureMod_cmImports = (m).Loader_dClosureGraph.f_ClosureMod_cmImports; Loader_dClosureGraph.f_ClosureMod_cmAddr = ((v_stateKeyOf srcTbl) m) })

# 559 "Vunac/Driver/Compile.vuna"
let v_ifaceModsWithRaw = (fun (_upkgs : Loader_dClosureGraph.t_ClosurePkg Core.t_List) (mods0 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (let mods = ((B_dData_dList.v_map v_appendCoreImport) mods0) in (let srcTbl = (v_srcTblOf mods) in ((B_dData_dList.v_map (v_withAddr srcTbl)) mods))))

# 569 "Vunac/Driver/Compile.vuna"
let v_scanClosureModsEff = (fun (dtb_u_u333 : string) (dtb_u_u334 : string) (dtb_u_u335 : string) (dtb_u_u336 : string) (dtb_u_u342 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u343 : Loader_dClosureGraph.t_ClosurePkg Core.t_List) -> (Obj.repr ((fun dtb_u_u348 -> (let dtb_u_u351 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u348) in (let dtb_u_u359 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u334) dtb_u_u348) in (let dtb_u_u367 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect dtb_u_u333) dtb_u_u342) dtb_u_u343) dtb_u_u348) in (let dtb_u_u375 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u334) dtb_u_u348) in (let dtb_u_u383 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u348) in (let dtb_u_u385 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u367; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u375 - dtb_u_u359) } in dtb_u_u385))))))))))

# 569 "Vunac/Driver/Compile.vuna"
let v_scanClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg Core.t_List) _u_ueffTok -> (let dtb_u_u351 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u359 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u367 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u375 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u383 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u385 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u367; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u375 - dtb_u_u359) } in dtb_u_u385)))))))

# 579 "Vunac/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u387 : string) (dtb_u_u388 : string) (dtb_u_u389 : string) (dtb_u_u390 : string) (dtb_u_u396 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u397 : Loader_dClosureGraph.t_ClosurePkg Core.t_List) -> (Obj.repr ((fun dtb_u_u402 -> (let dtb_u_u405 = (((((((v_scanClosureModsEff_u_udirect dtb_u_u387) dtb_u_u388) dtb_u_u389) dtb_u_u390) dtb_u_u396) dtb_u_u397) dtb_u_u402) in (let dtb_u_u406 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u405) in (let dtb_u_u407 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u405) in (let dtb_u_u408 = ((v_ifaceModsWithRaw dtb_u_u397) dtb_u_u406) in (let dtb_u_u414 = Obj.obj ((let dtb_u_u417 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u408)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else dtb_u_u407 / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun dtb_u_u418 -> dtb_u_u417))))) in (let dtb_u_u419 = (dtb_u_u414 dtb_u_u402) in (let dtb_u_u420 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u408) in (let dtb_u_u421 = (Driver_dGraph.v_graphStats dtb_u_u420) in (let dtb_u_u422 = (match (Driver_dGraph.v_graphLayers dtb_u_u420) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u427) -> (string_of_int (B_dData_dList.v_length dtb_u_u427))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u428) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u423 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u421).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u421).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u421).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u422])) else 0) in (let dtb_u_u425 = dtb_u_u408 in dtb_u_u425)))))))))))))))

# 579 "Vunac/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg Core.t_List) _u_ueffTok -> (let dtb_u_u405 = (((((((v_scanClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) pkgs) _u_ueffTok) in (let dtb_u_u406 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u405) in (let dtb_u_u407 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u405) in (let dtb_u_u408 = ((v_ifaceModsWithRaw pkgs) dtb_u_u406) in (let dtb_u_u414 = Obj.obj ((let dtb_u_u417 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u408)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else dtb_u_u407 / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun dtb_u_u418 -> dtb_u_u417))))) in (let dtb_u_u419 = (dtb_u_u414 _u_ueffTok) in (let dtb_u_u420 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u408) in (let dtb_u_u421 = (Driver_dGraph.v_graphStats dtb_u_u420) in (let dtb_u_u422 = (match (Driver_dGraph.v_graphLayers dtb_u_u420) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u427) -> (string_of_int (B_dData_dList.v_length dtb_u_u427))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u428) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u423 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u421).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u421).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u421).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u422])) else 0) in (let dtb_u_u425 = dtb_u_u408 in dtb_u_u425))))))))))))

# 609 "Vunac/Driver/Compile.vuna"
let v_closureModOfRoot = (fun (name : string) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = name))

# 622 "Vunac/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_dedupClosureModsGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__76, dtb__77) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (dtb__76).Loader_dClosureGraph.f_ClosureMod_cmPath) mc0) then ((v_dedupClosureModsGo mc0) dtb__77) else (Core.C_List__x58__x58_ (dtb__76, ((v_dedupClosureModsGo (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (dtb__76).Loader_dClosureGraph.f_ClosureMod_cmPath) true) mc0)) dtb__77))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 619 "Vunac/Driver/Compile.vuna"
let v_dedupClosureMods = (fun (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> ((v_dedupClosureModsGo (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) mods))

# 612 "Vunac/Driver/Compile.vuna"
let v_closureModsOfRoots = (fun (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (roots : Frontend_dPackages_dPkg.t_Root Core.t_List) -> (v_dedupClosureMods ((B_dData_dList.v_concatMap (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((B_dData_dList.v_filter (v_closureModOfRoot (Frontend_dPackages_dPkg.v_rootName r))) raw))) roots)))

# 669 "Vunac/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 672 "Vunac/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 699 "Vunac/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmName)

# 702 "Vunac/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosureGraph.t_ClosureMod) (b : Loader_dClosureGraph.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 709 "Vunac/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) (b : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> ((v_closureOrderLess (B_dData_dTuple_dOps.v_firstOf a)) (B_dData_dTuple_dOps.v_firstOf b)))

# 712 "Vunac/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 715 "Vunac/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = p))

# 718 "Vunac/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__78, dtb__79) -> (if ((B_dData_dList.v_memName (dtb__78).Loader_dClosureGraph.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__79) mc1) else ((v_distinctPkgs dtb__79) (Core.C_List__x58__x58_ ((dtb__78).Loader_dClosureGraph.f_ClosureMod_cmPkg, mc1))))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vunac/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u457 : string) (dtb_u_u458 : string) (dtb_u_u462 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u463 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match dtb_u_u463 with
  | Core.C_List__x58__x58_ (dtb_u_u464, dtb_u_u465) -> (Obj.repr ((fun dtb_u_u470 -> (let dtb_u_u473 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u457) dtb_u_u458) dtb_u_u462) dtb_u_u464) dtb_u_u470) in (let dtb_u_u481 = (((((v_probePairs_u_udirect dtb_u_u457) dtb_u_u458) dtb_u_u462) dtb_u_u465) dtb_u_u470) in (match dtb_u_u473 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u489 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u470) in (let dtb_u_u491 = dtb_u_u481 in dtb_u_u491))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u493) -> (let dtb_u_u501 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u470) in (let dtb_u_u503 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u464; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u493 }, dtb_u_u481)) in dtb_u_u503))
  | _ -> failwith "DT: impossible branch"
))))))
  | Core.C_List_Nil -> (let dtb_u_u506 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u507 -> dtb_u_u506))))
  | _ -> failwith "DT: impossible branch"
))
# 724 "Vunac/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u464, dtb_u_u465) -> (let dtb_u_u473 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u464) _u_ueffTok) in (let dtb_u_u481 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u465) _u_ueffTok) in (match dtb_u_u473 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u489 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u491 = dtb_u_u481 in dtb_u_u491))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u493) -> (let dtb_u_u501 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u503 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u464; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u493 }, dtb_u_u481)) in dtb_u_u503))
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> (let dtb_u_u506 = Core.C_List_Nil in dtb_u_u506)
  | _ -> failwith "DT: impossible branch"
))

# 741 "Vunac/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__91, dtb__92) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__91) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__91)) else ((v_findDepPackage mc0) dtb__92))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 806 "Vunac/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__93, dtb__94) -> (if ((B_dData_dList.v_memName dtb__93) dtb__94) then true else (v_duplicateNamesOf dtb__94))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 803 "Vunac/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 Core.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic pair))))) pairs)))

# 820 "Vunac/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__95, dtb__96) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__95) = mc0) then (dtb__95).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__96))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 832 "Vunac/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dLoc.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextScanRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 930 "Vunac/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u522 : string) -> (Obj.repr ((fun dtb_u_u529 -> (let dtb_u_u532 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u522) "VUNA_ELAB_FULL") dtb_u_u529) in (let dtb_u_u534 = (dtb_u_u532 = "1") in dtb_u_u534))))))

# 930 "Vunac/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u532 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u534 = (dtb_u_u532 = "1") in dtb_u_u534)))

# 938 "Vunac/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u536 : string) -> (Obj.repr ((fun dtb_u_u543 -> (let dtb_u_u546 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u536) "VUNA_IFACE_AUDIT") dtb_u_u543) in (let dtb_u_u548 = (dtb_u_u546 = "1") in dtb_u_u548))))))

# 938 "Vunac/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u546 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u548 = (dtb_u_u546 = "1") in dtb_u_u548)))

# 948 "Vunac/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiagnostic.t_Diagnostic Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__101) -> ("err\n" ^ (Base_dDiagnostic.v_diagText dtb__101))
  | Base_dDiagnostic.C_Check_OkC (dtb__102) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 954 "Vunac/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__103) -> ("err\n" ^ (Base_dDiagnostic.v_diagText dtb__103))
  | Base_dDiagnostic.C_Check_OkC (dtb__104) -> ("ok\n" ^ ((Base_dEncoding.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dTuple_dOps.v_firstOf dtb__104)))
  | _ -> failwith "DT: impossible branch"
))

# 958 "Vunac/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__105, dtb__106) -> (if (((Core.v__x61__x61_ (B_dData_dList.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_List_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) dtb__106) Core.C_List_Nil) then dtb__105 else (String.concat "" [dtb__105; "\n"; (v_joinLines dtb__106)]))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 964 "Vunac/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 985 "Vunac/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u563 : string) (dtb_u_u564 : string) (dtb_u_u565 : string) (dtb_u_u570 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u571 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u570).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun dtb_u_u576 -> (let dtb_u_u579 = (((((Driver_dCompile_dBuildMeta.v_depIdentitiesEff_u_udirect dtb_u_u563) dtb_u_u564) dtb_u_u565) dtb_u_u570) dtb_u_u576) in (let dtb_u_u587 = (((Loader_dCompilerId.v_compilerTagEff_u_udirect dtb_u_u563) dtb_u_u564) dtb_u_u576) in (let dtb_u_u589 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u571); "|"; dtb_u_u587; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dBuildMeta.v_pairText) dtb_u_u579))])) in dtb_u_u589))))))))

# 985 "Vunac/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u571 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u579 = (((((Driver_dCompile_dBuildMeta.v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u587 = (((Loader_dCompilerId.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u589 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u571); "|"; dtb_u_u587; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dBuildMeta.v_pairText) dtb_u_u579))])) in dtb_u_u589)))))

# 464 "Vunac/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u591 : string) (dtb_u_u592 : string) (dtb_u_u593 : string) (dtb_u_u598 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u603 -> (let dtb_u_u606 = (((((v_packageEnvHash_u_udirect dtb_u_u591) dtb_u_u592) dtb_u_u593) dtb_u_u598) dtb_u_u603) in (let dtb_u_u607 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u598); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u598); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u598)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u606) } in (let dtb_u_u627 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u615 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u620 -> (let dtb_u_u623 = (((((v_packageEnvHash_u_udirect dtb_u_u591) dtb_u_u592) dtb_u_u593) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u615)) dtb_u_u620) in (let dtb_u_u625 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u615); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u615); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u615)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u623) } in dtb_u_u625))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u598)) dtb_u_u603) in (let dtb_u_u629 = (Core.C_List__x58__x58_ (dtb_u_u607, dtb_u_u627)) in dtb_u_u629))))))))

# 464 "Vunac/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u606 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u607 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u606) } in (let dtb_u_u627 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u615 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u620 -> (let dtb_u_u623 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u615)) dtb_u_u620) in (let dtb_u_u625 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u615); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u615); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u615)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u623) } in dtb_u_u625))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u629 = (Core.C_List__x58__x58_ (dtb_u_u607, dtb_u_u627)) in dtb_u_u629)))))

# 551 "Vunac/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u631 : string) (dtb_u_u632 : string) (dtb_u_u633 : string) (dtb_u_u634 : string) (dtb_u_u640 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u645 -> (let dtb_u_u648 = (((((v_pkgTableEff_u_udirect dtb_u_u631) dtb_u_u633) dtb_u_u634) dtb_u_u640) dtb_u_u645) in (((((((v_ifaceModsWithEff_u_udirect dtb_u_u631) dtb_u_u632) dtb_u_u633) dtb_u_u634) dtb_u_u640) dtb_u_u648) dtb_u_u645))))))

# 551 "Vunac/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u648 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (((((((v_ifaceModsWithEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u648) _u_ueffTok)))

# 601 "Vunac/Driver/Compile.vuna"
let v_rawClosureModsEff = (fun (dtb_u_u649 : string) (dtb_u_u650 : string) (dtb_u_u651 : string) (dtb_u_u652 : string) (dtb_u_u658 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u663 -> (let dtb_u_u666 = (((((v_pkgTableEff_u_udirect dtb_u_u649) dtb_u_u651) dtb_u_u652) dtb_u_u658) dtb_u_u663) in (let dtb_u_u674 = (((((((v_scanClosureModsEff_u_udirect dtb_u_u649) dtb_u_u650) dtb_u_u651) dtb_u_u652) dtb_u_u658) dtb_u_u666) dtb_u_u663) in (let dtb_u_u676 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u674) in dtb_u_u676)))))))

# 601 "Vunac/Driver/Compile.vuna"
let v_rawClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u666 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u674 = (((((((v_scanClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u666) _u_ueffTok) in (let dtb_u_u676 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u674) in dtb_u_u676))))

# 631 "Vunac/Driver/Compile.vuna"
let v_contextIfaceModsEff = (fun (dtb_u_u678 : string) (dtb_u_u679 : string) (dtb_u_u680 : string) (dtb_u_u681 : string) (dtb_u_u687 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u688 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u693 -> (let dtb_u_u696 = (((((v_pkgTableEff_u_udirect dtb_u_u678) dtb_u_u680) dtb_u_u681) dtb_u_u688) dtb_u_u693) in (let dtb_u_u698 = ((v_ifaceModsWithRaw dtb_u_u696) ((v_closureModsOfRoots dtb_u_u687) (Frontend_dPackages_dPkg.v_contextScanRoots dtb_u_u688))) in dtb_u_u698))))))

# 631 "Vunac/Driver/Compile.vuna"
let v_contextIfaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u696 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u698 = ((v_ifaceModsWithRaw dtb_u_u696) ((v_closureModsOfRoots raw) (Frontend_dPackages_dPkg.v_contextScanRoots ctx))) in dtb_u_u698)))

# 639 "Vunac/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u700 : string) (dtb_u_u701 : string) (dtb_u_u702 : string) (dtb_u_u703 : string) (dtb_u_u709 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u710 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u710).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u712 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u713 -> dtb_u_u712))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u714) -> ((((((v_contextIfaceModsEff dtb_u_u700) dtb_u_u701) dtb_u_u702) dtb_u_u703) dtb_u_u709) dtb_u_u710)
  | _ -> failwith "DT: impossible branch"
))

# 639 "Vunac/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u712 = Core.C_List_Nil in dtb_u_u712)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u714) -> (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 658 "Vunac/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u715 : string) (dtb_u_u716 : string) (dtb_u_u717 : string) (dtb_u_u718 : string) (dtb_u_u724 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u729 -> (let dtb_u_u732 = ((((((v_ifaceModsEff_u_udirect dtb_u_u715) dtb_u_u716) dtb_u_u717) dtb_u_u718) dtb_u_u724) dtb_u_u729) in (let dtb_u_u740 = (((((Driver_dCompile_dIfaceStore.v_readStateListInEff_u_udirect dtb_u_u715) dtb_u_u717) dtb_u_u724) dtb_u_u732) dtb_u_u729) in (let dtb_u_u742 = (match dtb_u_u740 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u744) -> (B_dData_dMaybe.C_Maybe_Just (((Driver_dBuiltinState.v_withBuiltinIfaces dtb_u_u724) dtb_u_u744)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u742)))))))

# 658 "Vunac/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u732 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u740 = (((((Driver_dCompile_dIfaceStore.v_readStateListInEff_u_udirect nFs) nEnv) ctx) dtb_u_u732) _u_ueffTok) in (let dtb_u_u742 = (match dtb_u_u740 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u744) -> (B_dData_dMaybe.C_Maybe_Just (((Driver_dBuiltinState.v_withBuiltinIfaces ctx) dtb_u_u744)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u742))))

# 974 "Vunac/Driver/Compile.vuna"
let v_depStateKeyTable = (fun (dtb_u_u745 : string) (dtb_u_u746 : string) (dtb_u_u747 : string) (dtb_u_u748 : string) (dtb_u_u754 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u759 -> (let dtb_u_u762 = ((((((v_ifaceModsEff_u_udirect dtb_u_u745) dtb_u_u746) dtb_u_u747) dtb_u_u748) dtb_u_u754) dtb_u_u759) in (let dtb_u_u764 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u754) dtb_u_u762)) in dtb_u_u764))))))

# 974 "Vunac/Driver/Compile.vuna"
let v_depStateKeyTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u762 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u764 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u762)) in dtb_u_u764)))

# 1011 "Vunac/Driver/Compile.vuna"
let v_readOneModState = (fun (dtb_u_u766 : string) (dtb_u_u767 : string) (dtb_u_u768 : string) (dtb_u_u773 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u774 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u779 -> (let dtb_u_u782 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect dtb_u_u766) dtb_u_u767) dtb_u_u773) dtb_u_u774) dtb_u_u779) in (if dtb_u_u782 then (let dtb_u_u790 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u766) dtb_u_u767) dtb_u_u773) dtb_u_u774) dtb_u_u779) in (let dtb_u_u792 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u774; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u790 } in dtb_u_u792)) else (let dtb_u_u795 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u774; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u795)))))))

# 1011 "Vunac/Driver/Compile.vuna"
let v_readOneModState_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u782 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (if dtb_u_u782 then (let dtb_u_u790 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u792 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u790 } in dtb_u_u792)) else (let dtb_u_u795 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u795))))

# 1042 "Vunac/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readStates = (fun (mc0 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__137, dtb__138) -> (match (B_dData_dTuple_dOps.v_secondOf dtb__137) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readStates dtb__138)
  | B_dData_dMaybe.C_Maybe_Just (dtb__139) -> (Core.C_List__x58__x58_ (dtb__139, (v_readStates dtb__138)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1060 "Vunac/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__140, dtb__141) -> (if ((B_dData_dString.v_startsWith (dtb__140 ^ ".")) mc1) then true else ((v_fromDirty dtb__141) mc1))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1055 "Vunac/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string Core.t_List) (mc1 : Loader_dModules.t_ExportEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__142, dtb__143) -> (if ((v_fromDirty mc0) (dtb__142).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__143))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1052 "Vunac/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string Core.t_List) (mi : Driver_dIface.t_ModuleState) -> ((v_anyExportFrom dirty) (Driver_dIface.v_msExportsOf mi)))

# 1067 "Vunac/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string Core.t_List) (cands : Driver_dIface.t_ModuleState Core.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (if (Core.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1076 "Vunac/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string Core.t_List) (cands : Driver_dIface.t_ModuleState Core.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (Core.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)))) cands)))

# 1029 "Vunac/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u820 : string) (dtb_u_u821 : string) (dtb_u_u822 : string) (dtb_u_u827 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u828 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (Obj.repr ((fun dtb_u_u833 -> (let dtb_u_u836 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u820) dtb_u_u821) dtb_u_u822) dtb_u_u827)) ((v_selfModsOf dtb_u_u827) dtb_u_u828)) dtb_u_u833) in (let dtb_u_u837 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf dtb_u_u827) dtb_u_u828)) in (let dtb_u_u838 = (v_readStates dtb_u_u836) in (let dtb_u_u839 = ((B_dData_dList.v_filter (fun (dtb_u_u844 : string) -> (Core.v_not ((B_dData_dList.v_memName dtb_u_u844) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u838))))) dtb_u_u837) in (let dtb_u_u840 = ((v_collectClean dtb_u_u839) dtb_u_u838) in (let dtb_u_u842 = (if ((B_dData_dList.v_length dtb_u_u840) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u840))) in dtb_u_u842))))))))))

# 1029 "Vunac/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (let dtb_u_u836 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u837 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u838 = (v_readStates dtb_u_u836) in (let dtb_u_u839 = ((B_dData_dList.v_filter (fun (dtb_u_u844 : string) -> (Core.v_not ((B_dData_dList.v_memName dtb_u_u844) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u838))))) dtb_u_u837) in (let dtb_u_u840 = ((v_collectClean dtb_u_u839) dtb_u_u838) in (let dtb_u_u842 = (if ((B_dData_dList.v_length dtb_u_u840) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u840))) in dtb_u_u842)))))))

# 382 "Vunac/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u845 : string) (dtb_u_u846 : string) (dtb_u_u847 : string) (dtb_u_u848 : string) (dtb_u_u854 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u855 : t_SplitInputs) -> (Obj.repr ((fun dtb_u_u860 -> (let dtb_u_u863 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u845) dtb_u_u847) dtb_u_u848) dtb_u_u854) (dtb_u_u855).f_SplitInputs_siClosure) dtb_u_u860) in (let dtb_u_u865 = (match dtb_u_u863 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u867) -> dtb_u_u867
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u865))))))

# 382 "Vunac/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u863 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u865 = (match dtb_u_u863 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u867) -> dtb_u_u867
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u865)))

# 1022 "Vunac/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u868 : string) (dtb_u_u869 : string) (dtb_u_u870 : string) (dtb_u_u871 : string) (dtb_u_u877 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u882 -> (let dtb_u_u885 = ((((((v_ifaceModsEff_u_udirect dtb_u_u868) dtb_u_u869) dtb_u_u870) dtb_u_u871) dtb_u_u877) dtb_u_u882) in ((((((v_ownCleanInfoWith_u_udirect dtb_u_u868) dtb_u_u870) dtb_u_u871) dtb_u_u877) dtb_u_u885) dtb_u_u882))))))

# 1022 "Vunac/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u885 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u885) _u_ueffTok)))

# 1083 "Vunac/Driver/Compile.vuna"
let v_modNameIn = (fun (names : string Core.t_List) (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosureGraph.f_ClosureMod_cmName) names))

# 1087 "Vunac/Driver/Compile.vuna"
let v_missReasonOf = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "no-iface"
  | B_dData_dMaybe.C_Maybe_Just (dtb__151) -> dtb__151
  | _ -> failwith "DT: impossible branch"
))

# 1092 "Vunac/Driver/Compile.vuna"
let v_missPairEff = (fun (dtb_u_u890 : string) (dtb_u_u891 : string) (dtb_u_u895 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u896 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u901 -> (let dtb_u_u904 = (((((Driver_dCompile_dIfaceStore.v_stateMissReasonEff_u_udirect dtb_u_u890) dtb_u_u891) dtb_u_u895) dtb_u_u896) dtb_u_u901) in (let dtb_u_u906 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u896).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (v_missReasonOf dtb_u_u904) } in dtb_u_u906))))))

# 1092 "Vunac/Driver/Compile.vuna"
let v_missPairEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u904 = (((((Driver_dCompile_dIfaceStore.v_stateMissReasonEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u906 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (v_missReasonOf dtb_u_u904) } in dtb_u_u906)))

# 1104 "Vunac/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u908 : string) (dtb_u_u909 : string) (dtb_u_u910 : string) (dtb_u_u911 : string) (dtb_u_u917 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u922 -> (let dtb_u_u925 = ((((((v_ifaceModsEff_u_udirect dtb_u_u908) dtb_u_u909) dtb_u_u910) dtb_u_u911) dtb_u_u917) dtb_u_u922) in (let dtb_u_u933 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u908) dtb_u_u910) dtb_u_u911) dtb_u_u917)) ((v_selfModsOf dtb_u_u917) dtb_u_u925)) dtb_u_u922) in (let dtb_u_u934 = ((v_selfModsOf dtb_u_u917) dtb_u_u925) in (let dtb_u_u935 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u934) in (let dtb_u_u936 = (v_readStates dtb_u_u933) in (let dtb_u_u937 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u936) in (let dtb_u_u938 = ((B_dData_dList.v_filter (fun (dtb_u_u962 : string) -> (Core.v_not ((B_dData_dList.v_memName dtb_u_u962) dtb_u_u937)))) dtb_u_u935) in (let dtb_u_u939 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u936) + 1)) Core.C_List_Nil) dtb_u_u936) in (let dtb_u_u940 = ((B_dData_dList.v_filter (fun (dtb_u_u961 : string) -> (if (Core.v_not ((B_dData_dList.v_memName dtb_u_u961) dtb_u_u938)) then (Core.v_not ((B_dData_dList.v_memName dtb_u_u961) dtb_u_u939)) else false))) dtb_u_u935) in (let dtb_u_u941 = ((B_dData_dList.v_filter (fun (dtb_u_u960 : string) -> ((B_dData_dList.v_memName dtb_u_u960) dtb_u_u939))) dtb_u_u935) in (let dtb_u_u942 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u917) in (let dtb_u_u943 = ((B_dData_dList.v_filter (v_modNameIn dtb_u_u938)) dtb_u_u934) in (let dtb_u_u951 = (((Base_dWalk.v_mapEff_u_udirect (((v_missPairEff dtb_u_u908) dtb_u_u910) dtb_u_u917)) dtb_u_u943) dtb_u_u922) in (let dtb_u_u952 = ((B_dData_dList.v_map (fun (dtb_u_u959 : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" ["explain "; dtb_u_u942; " "; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u959))); " stale:"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u959)))]))) dtb_u_u951) in (let dtb_u_u953 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u957 : string) -> (String.concat "" ["explain "; dtb_u_u942; " "; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u957)); " hit"]))) dtb_u_u940)) ((B_dData_dList.v_append dtb_u_u952) ((B_dData_dList.v_map (fun (dtb_u_u958 : string) -> (String.concat "" ["explain "; dtb_u_u942; " "; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u958)); " stale:reexport-dirty"]))) dtb_u_u941))) in (let dtb_u_u955 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_String) dtb_u_u953) in dtb_u_u955))))))))))))))))))))

# 1104 "Vunac/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u925 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u933 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u925)) _u_ueffTok) in (let dtb_u_u934 = ((v_selfModsOf ctx) dtb_u_u925) in (let dtb_u_u935 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u934) in (let dtb_u_u936 = (v_readStates dtb_u_u933) in (let dtb_u_u937 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u936) in (let dtb_u_u938 = ((B_dData_dList.v_filter (fun (dtb_u_u962 : string) -> (Core.v_not ((B_dData_dList.v_memName dtb_u_u962) dtb_u_u937)))) dtb_u_u935) in (let dtb_u_u939 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u936) + 1)) Core.C_List_Nil) dtb_u_u936) in (let dtb_u_u940 = ((B_dData_dList.v_filter (fun (dtb_u_u961 : string) -> (if (Core.v_not ((B_dData_dList.v_memName dtb_u_u961) dtb_u_u938)) then (Core.v_not ((B_dData_dList.v_memName dtb_u_u961) dtb_u_u939)) else false))) dtb_u_u935) in (let dtb_u_u941 = ((B_dData_dList.v_filter (fun (dtb_u_u960 : string) -> ((B_dData_dList.v_memName dtb_u_u960) dtb_u_u939))) dtb_u_u935) in (let dtb_u_u942 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u943 = ((B_dData_dList.v_filter (v_modNameIn dtb_u_u938)) dtb_u_u934) in (let dtb_u_u951 = (((Base_dWalk.v_mapEff_u_udirect (((v_missPairEff nFs) nEnv) ctx)) dtb_u_u943) _u_ueffTok) in (let dtb_u_u952 = ((B_dData_dList.v_map (fun (dtb_u_u959 : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" ["explain "; dtb_u_u942; " "; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u959))); " stale:"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u959)))]))) dtb_u_u951) in (let dtb_u_u953 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u957 : string) -> (String.concat "" ["explain "; dtb_u_u942; " "; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u957)); " hit"]))) dtb_u_u940)) ((B_dData_dList.v_append dtb_u_u952) ((B_dData_dList.v_map (fun (dtb_u_u958 : string) -> (String.concat "" ["explain "; dtb_u_u942; " "; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u958)); " stale:reexport-dirty"]))) dtb_u_u941))) in (let dtb_u_u955 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_String) dtb_u_u953) in dtb_u_u955)))))))))))))))))

# 1127 "Vunac/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1127 "Vunac/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((((((v_explainContextEff_u_udirect nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok))

# 1131 "Vunac/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1131 "Vunac/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok))

# 1156 "Vunac/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u982 : string) (dtb_u_u983 : string) (dtb_u_u987 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u992 -> (let dtb_u_u995 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u983) (dtb_u_u987).Loader_dClosureGraph.f_ClosureMod_cmPath) dtb_u_u992) in (let dtb_u_u1001 = Obj.obj ((((fun dtb_u_u1005 dtb_u_u1006 -> (Obj.repr ((fun dtb_u_u1007 -> (let dtb_u_u1008 = Obj.obj (dtb_u_u1006) in (dtb_u_u1005 (dtb_u_u1008 dtb_u_u1007))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u982) dtb_u_u995))) in (let dtb_u_u1009 = (dtb_u_u1001 dtb_u_u992) in (let dtb_u_u1015 = Obj.obj ((((fun dtb_u_u1019 dtb_u_u1020 -> (Obj.repr ((fun dtb_u_u1021 -> (let dtb_u_u1022 = Obj.obj (dtb_u_u1020) in (dtb_u_u1019 (dtb_u_u1022 dtb_u_u1021))))))) (fun (dtb_u_u1023 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1023))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u982) dtb_u_u995))) in (let dtb_u_u1024 = (dtb_u_u1015 dtb_u_u992) in (let dtb_u_u1026 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u987).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u995; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u987).Loader_dClosureGraph.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1009; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1024 } } in dtb_u_u1026))))))))))

# 1156 "Vunac/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u995 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosureGraph.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u1001 = Obj.obj ((((fun dtb_u_u1005 dtb_u_u1006 -> (Obj.repr ((fun dtb_u_u1007 -> (let dtb_u_u1008 = Obj.obj (dtb_u_u1006) in (dtb_u_u1005 (dtb_u_u1008 dtb_u_u1007))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u995))) in (let dtb_u_u1009 = (dtb_u_u1001 _u_ueffTok) in (let dtb_u_u1015 = Obj.obj ((((fun dtb_u_u1019 dtb_u_u1020 -> (Obj.repr ((fun dtb_u_u1021 -> (let dtb_u_u1022 = Obj.obj (dtb_u_u1020) in (dtb_u_u1019 (dtb_u_u1022 dtb_u_u1021))))))) (fun (dtb_u_u1023 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1023))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u995))) in (let dtb_u_u1024 = (dtb_u_u1015 _u_ueffTok) in (let dtb_u_u1026 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u995; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1009; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1024 } } in dtb_u_u1026)))))))

# 1153 "Vunac/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1153 "Vunac/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (((Base_dWalk.v_mapEff_u_udirect ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)) _u_ueffTok))

# 1169 "Vunac/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> true
  | _ -> failwith "DT: impossible branch"
))

# 646 "Vunac/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u1037 : string) (dtb_u_u1038 : string) (dtb_u_u1039 : string) (dtb_u_u1040 : string) (dtb_u_u1046 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1047 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1047) = "") then (let dtb_u_u1049 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u1050 -> dtb_u_u1049)))) else (if (Core.v_not (v_shadowAllowed dtb_u_u1047)) then (let dtb_u_u1052 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u1053 -> dtb_u_u1052)))) else (Obj.repr ((fun dtb_u_u1058 -> (let dtb_u_u1061 = (((((((v_contextIfaceModsEff_u_udirect dtb_u_u1037) dtb_u_u1038) dtb_u_u1039) dtb_u_u1040) dtb_u_u1046) dtb_u_u1047) dtb_u_u1058) in (let dtb_u_u1063 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1061)) in dtb_u_u1063))))))))

# 646 "Vunac/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1049 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1049) else (if (Core.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1052 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1052) else (let dtb_u_u1061 = (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u1063 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1061)) in dtb_u_u1063)))))

# 1176 "Vunac/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string Core.t_List) (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosureGraph.f_ClosureMod_cmName) names))

# 811 "Vunac/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__171)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 776 "Vunac/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u1072 : string) (dtb_u_u1073 : string) (dtb_u_u1077 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1078 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1079 : string) -> (Obj.repr ((fun dtb_u_u1084 -> (let dtb_u_u1087 = (((((v_probePairs_u_udirect dtb_u_u1072) dtb_u_u1073) dtb_u_u1077) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u1079)) dtb_u_u1078)) dtb_u_u1084) in (let dtb_u_u1088 = ((B_dData_dList.v_map (fun (dtb_u_u1093 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1093))))) dtb_u_u1087) in (let dtb_u_u1089 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf dtb_u_u1077) dtb_u_u1079) dtb_u_u1078)) in (let dtb_u_u1091 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1089) dtb_u_u1088) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1087))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1091))))))))

# 776 "Vunac/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1087 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u1088 = ((B_dData_dList.v_map (fun (dtb_u_u1093 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1093))))) dtb_u_u1087) in (let dtb_u_u1089 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u1091 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1089) dtb_u_u1088) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1087))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1091)))))

# 1188 "Vunac/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checkedNames : string Core.t_List) (own : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__174) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__174) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_filter (fun (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (Driver_dCompile_dIfaceStore.v_modNameOf m)) checkedNames))) own)
  | B_dData_dMaybe.C_Maybe_Just (dtb__175) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__175)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1199 "Vunac/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u1100 : string) -> (Obj.repr ((fun dtb_u_u1107 -> (let dtb_u_u1110 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1100) "VUNA_IFACE_WRITE") dtb_u_u1107) in (let dtb_u_u1112 = (dtb_u_u1110 <> "0") in dtb_u_u1112))))))

# 1199 "Vunac/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1110 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u1112 = (dtb_u_u1110 <> "0") in dtb_u_u1112)))

# 1304 "Vunac/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__178, dtb__179) -> (if ((B_dData_dList.v_memName (dtb__178).Loader_dClosureGraph.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__179) mc1) else (Core.C_List__x58__x58_ ((dtb__178).Loader_dClosureGraph.f_ClosureMod_cmName, ((v_missingNamesOf dtb__179) mc1))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1321 "Vunac/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleState Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__180, dtb__181) -> (let h = (Driver_dIface.v_msIfaceHashOf dtb__180) in (let h2 = (Driver_dIface.v_hashOfIface dtb__180) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_msNameOf dtb__180); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dCompilerObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__181) else false)))))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1341 "Vunac/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u1125 : string) -> (Obj.repr ((fun dtb_u_u1132 -> (let dtb_u_u1135 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1125) "VUNA_IFACE_SELFTEST") dtb_u_u1132) in (let dtb_u_u1137 = (dtb_u_u1135 = "1") in dtb_u_u1137))))))

# 1341 "Vunac/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1135 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u1137 = (dtb_u_u1135 = "1") in dtb_u_u1137)))

# 1137 "Vunac/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u1139 : string) (dtb_u_u1142 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun dtb_u_u1147 -> (let dtb_u_u1150 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1139) dtb_u_u1147) in (let dtb_u_u1152 = (if dtb_u_u1150 then ((Driver_dIface.v_hashOfIface dtb_u_u1142) = (Driver_dIface.v_msIfaceHashOf dtb_u_u1142)) else true) in dtb_u_u1152))))))

# 1137 "Vunac/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u1150 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1152 = (if dtb_u_u1150 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_msIfaceHashOf m)) else true) in dtb_u_u1152)))

# 1315 "Vunac/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u1154 : string) (dtb_u_u1157 : Driver_dIface.t_ModuleState Core.t_List) -> (Obj.repr ((fun dtb_u_u1162 -> (let dtb_u_u1165 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1154) dtb_u_u1162) in (let dtb_u_u1167 = (if dtb_u_u1165 then (v_ifaceSelfCheckGo dtb_u_u1157) else true) in dtb_u_u1167))))))

# 1315 "Vunac/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleState Core.t_List) _u_ueffTok -> (let dtb_u_u1165 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1167 = (if dtb_u_u1165 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u1167)))

# 1212 "Vunac/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u1169 : string) (dtb_u_u1170 : string) (dtb_u_u1171 : string) (dtb_u_u1172 : string) (dtb_u_u1178 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1179 : Driver_dDt_dCheck.t_CheckedPackage) (dtb_u_u1180 : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1181 : Driver_dIface.t_ModuleState Core.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1178) = "") then (let dtb_u_u1183 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u1184 -> dtb_u_u1183)))) else (if (Core.v_not (v_shadowAllowed dtb_u_u1178)) then (let dtb_u_u1186 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u1187 -> dtb_u_u1186)))) else (Obj.repr ((fun dtb_u_u1192 -> (let dtb_u_u1195 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect dtb_u_u1169) dtb_u_u1171) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1178)) dtb_u_u1192) in (let dtb_u_u1196 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1204 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1170) dtb_u_u1192) in (let dtb_u_u1210 = Obj.obj ((match dtb_u_u1180 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1212) -> (let dtb_u_u1214 = dtb_u_u1212 in (Obj.repr ((fun dtb_u_u1215 -> dtb_u_u1214))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u1169) dtb_u_u1170) dtb_u_u1171) dtb_u_u1172) dtb_u_u1178)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1216 = (dtb_u_u1210 dtb_u_u1192) in (let dtb_u_u1224 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1170) dtb_u_u1192) in (let dtb_u_u1232 = (((((v_ownSourceInfos_u_udirect dtb_u_u1169) dtb_u_u1171) dtb_u_u1178) dtb_u_u1216) dtb_u_u1192) in (let dtb_u_u1240 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1170) dtb_u_u1192) in (let dtb_u_u1241 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1178) dtb_u_u1216)) in (let dtb_u_u1242 = ((v_selfModsOf dtb_u_u1178) dtb_u_u1216) in (let dtb_u_u1243 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1181) in (let dtb_u_u1244 = (((v_exportedOwnOf dtb_u_u1178) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) (dtb_u_u1179).Driver_dDt_dCheck.f_CheckedPackage_checkedModules)) dtb_u_u1242) in (match ((((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1178)) dtb_u_u1232) dtb_u_u1241) (dtb_u_u1179).Driver_dDt_dCheck.f_CheckedPackage_checkedInherited) dtb_u_u1181) (Driver_dBuiltinState.v_builtinIfacesFor dtb_u_u1178)) (dtb_u_u1179).Driver_dDt_dCheck.f_CheckedPackage_checkedModules) (dtb_u_u1179).Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1179).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u1178)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1245) -> (let dtb_u_u1246 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiagnostic.v_diagText dtb_u_u1245))) else 0) in (let dtb_u_u1248 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1248))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1250) -> (let dtb_u_u1258 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1170) dtb_u_u1192) in (let dtb_u_u1259 = ((v_missingNamesOf dtb_u_u1244) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1250)) in (let dtb_u_u1260 = ((B_dData_dList.v_filter (fun (dtb_u_u1306 : Driver_dIface.t_ModuleState) -> (Core.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1306)) dtb_u_u1243)))) dtb_u_u1250) in (let dtb_u_u1261 = (Frontend_dPackages_dPkg.v_contextIsTest dtb_u_u1178) in (if (if ((B_dData_dList.v_length dtb_u_u1259) > 0) then (Core.v_not dtb_u_u1261) else false) then (let dtb_u_u1262 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1242)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1244)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1250)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1259)])) else 0) in (let dtb_u_u1264 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1264)) else (let dtb_u_u1273 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u1171) dtb_u_u1260) dtb_u_u1192) in (if (Core.v_not dtb_u_u1273) then (let dtb_u_u1274 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1260)))) else 0) in (let dtb_u_u1276 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1250)) in dtb_u_u1276)) else (let dtb_u_u1285 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u1192) in (let dtb_u_u1293 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect dtb_u_u1169) dtb_u_u1171) dtb_u_u1178) dtb_u_u1242) dtb_u_u1260) dtb_u_u1192) in (let dtb_u_u1301 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1170) dtb_u_u1192) in (let dtb_u_u1302 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1293); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1250)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1242)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1224 - dtb_u_u1204) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1240 - dtb_u_u1224) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1258 - dtb_u_u1240) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1301 - dtb_u_u1258) / 1000)); "ms"])) else 0) in (let dtb_u_u1304 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1250)) in dtb_u_u1304))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1212 "Vunac/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt_dCheck.t_CheckedPackage) (pre : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState Core.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1183 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1183) else (if (Core.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1186 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1186) else (let dtb_u_u1195 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u1196 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1204 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1210 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1212) -> (let dtb_u_u1214 = dtb_u_u1212 in (Obj.repr ((fun dtb_u_u1215 -> dtb_u_u1214))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1216 = (dtb_u_u1210 _u_ueffTok) in (let dtb_u_u1224 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1232 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u1216) _u_ueffTok) in (let dtb_u_u1240 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1241 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1216)) in (let dtb_u_u1242 = ((v_selfModsOf ctx) dtb_u_u1216) in (let dtb_u_u1243 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) clean) in (let dtb_u_u1244 = (((v_exportedOwnOf ctx) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedModules)) dtb_u_u1242) in (match ((((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1232) dtb_u_u1241) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedInherited) clean) (Driver_dBuiltinState.v_builtinIfacesFor ctx)) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedModules) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1245) -> (let dtb_u_u1246 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiagnostic.v_diagText dtb_u_u1245))) else 0) in (let dtb_u_u1248 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1248))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1250) -> (let dtb_u_u1258 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1259 = ((v_missingNamesOf dtb_u_u1244) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1250)) in (let dtb_u_u1260 = ((B_dData_dList.v_filter (fun (dtb_u_u1306 : Driver_dIface.t_ModuleState) -> (Core.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1306)) dtb_u_u1243)))) dtb_u_u1250) in (let dtb_u_u1261 = (Frontend_dPackages_dPkg.v_contextIsTest ctx) in (if (if ((B_dData_dList.v_length dtb_u_u1259) > 0) then (Core.v_not dtb_u_u1261) else false) then (let dtb_u_u1262 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1242)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1244)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1250)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1259)])) else 0) in (let dtb_u_u1264 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1264)) else (let dtb_u_u1273 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u1260) _u_ueffTok) in (if (Core.v_not dtb_u_u1273) then (let dtb_u_u1274 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1260)))) else 0) in (let dtb_u_u1276 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1250)) in dtb_u_u1276)) else (let dtb_u_u1285 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u1293 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect nFs) nEnv) ctx) dtb_u_u1242) dtb_u_u1260) _u_ueffTok) in (let dtb_u_u1301 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1302 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1293); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1250)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1242)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1224 - dtb_u_u1204) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1240 - dtb_u_u1224) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1258 - dtb_u_u1240) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1301 - dtb_u_u1258) / 1000)); "ms"])) else 0) in (let dtb_u_u1304 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1250)) in dtb_u_u1304))))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1206 "Vunac/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u1307 : string) (dtb_u_u1308 : string) (dtb_u_u1309 : string) (dtb_u_u1310 : string) (dtb_u_u1316 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1317 : Driver_dDt_dCheck.t_CheckedPackage) (dtb_u_u1318 : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1319 : Driver_dIface.t_ModuleState Core.t_List) -> (Obj.repr ((fun dtb_u_u1324 -> (let dtb_u_u1327 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u1309) dtb_u_u1324) in (if (Core.v_not dtb_u_u1327) then (let dtb_u_u1329 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1329) else (((((((((v_writeIfaceShadowGo_u_udirect dtb_u_u1307) dtb_u_u1308) dtb_u_u1309) dtb_u_u1310) dtb_u_u1316) dtb_u_u1317) dtb_u_u1318) dtb_u_u1319) dtb_u_u1324)))))))

# 1206 "Vunac/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt_dCheck.t_CheckedPackage) (pre : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState Core.t_List) _u_ueffTok -> (let dtb_u_u1327 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (Core.v_not dtb_u_u1327) then (let dtb_u_u1329 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1329) else (((((((((v_writeIfaceShadowGo_u_udirect nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean) _u_ueffTok))))

# 284 "Vunac/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u1331 : string) (dtb_u_u1332 : string) (dtb_u_u1333 : string) (dtb_u_u1334 : string) (dtb_u_u1340 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1341 : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1342 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u1343 : (Driver_dSplit.t_SplitFile Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (dtb_u_u1344 : string) -> (match dtb_u_u1343 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1345) -> (match dtb_u_u1345 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1346; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1347 } -> (Obj.repr ((fun dtb_u_u1352 -> (let dtb_u_u1355 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1331) dtb_u_u1332) dtb_u_u1333) dtb_u_u1334) dtb_u_u1340) dtb_u_u1347) dtb_u_u1341) dtb_u_u1342) dtb_u_u1352) in (match dtb_u_u1355 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1356) -> (let dtb_u_u1358 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1356)) in dtb_u_u1358)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1360) -> (let dtb_u_u1368 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u1331) dtb_u_u1333) dtb_u_u1334) dtb_u_u1340) dtb_u_u1344) (Driver_dSplit.v_canonicalTopo dtb_u_u1346)) dtb_u_u1352) in (let dtb_u_u1370 = (match dtb_u_u1368 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1372) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1372))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1373) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1373; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1347).Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1370))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1374) -> (let dtb_u_u1376 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1374)) in (Obj.repr ((fun dtb_u_u1377 -> dtb_u_u1376))))
  | _ -> failwith "DT: impossible branch"
))

# 284 "Vunac/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleState Core.t_List) (mc3 : (Driver_dSplit.t_SplitFile Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1345) -> (match dtb_u_u1345 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1346; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1347 } -> (let dtb_u_u1355 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u1347) mc1) mc2) _u_ueffTok) in (match dtb_u_u1355 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1356) -> (let dtb_u_u1358 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1356)) in dtb_u_u1358)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1360) -> (let dtb_u_u1368 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u1346)) _u_ueffTok) in (let dtb_u_u1370 = (match dtb_u_u1368 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1372) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1372))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1373) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1373; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1347).Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1370))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1374) -> (let dtb_u_u1376 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1374)) in dtb_u_u1376)
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vunac/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u1378 : string) (dtb_u_u1379 : string) (dtb_u_u1380 : string) (dtb_u_u1381 : string) (dtb_u_u1382 : string) (dtb_u_u1389 : t_SplitInputs) (dtb_u_u1390 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1391 : string) (dtb_u_u1392 : bool) (dtb_u_u1393 : string) -> (Obj.repr ((fun dtb_u_u1398 -> (let dtb_u_u1401 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1378) dtb_u_u1380) dtb_u_u1381) dtb_u_u1382) dtb_u_u1390) dtb_u_u1389) dtb_u_u1398) in (let dtb_u_u1409 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1378) dtb_u_u1379) dtb_u_u1380) dtb_u_u1381) dtb_u_u1382) dtb_u_u1390) (dtb_u_u1389).f_SplitInputs_siDepIfaces) dtb_u_u1391) dtb_u_u1392) dtb_u_u1398) in ((((((((((v_publishChecked_u_udirect dtb_u_u1378) dtb_u_u1380) dtb_u_u1381) dtb_u_u1382) dtb_u_u1390) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1389).f_SplitInputs_siClosure))) dtb_u_u1401) dtb_u_u1409) dtb_u_u1393) dtb_u_u1398)))))))

# 273 "Vunac/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1401 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1409 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1401) dtb_u_u1409) outDir) _u_ueffTok))))

# 269 "Vunac/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 269 "Vunac/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((((v_rebuildSplit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok))

# 305 "Vunac/Driver/Compile.vuna"
let v_compilePreparedTestEntry = (fun (dtb_u_u1426 : string) (dtb_u_u1427 : string) (dtb_u_u1428 : string) (dtb_u_u1429 : string) (dtb_u_u1430 : string) (dtb_u_u1437 : t_SplitInputs) (dtb_u_u1438 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1439 : string) (dtb_u_u1440 : string) (dtb_u_u1441 : Driver_dDt_dEval.t_PreparedTestEntry) -> (Obj.repr ((fun dtb_u_u1446 -> (let dtb_u_u1449 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1426) dtb_u_u1428) dtb_u_u1429) dtb_u_u1430) dtb_u_u1438) dtb_u_u1437) dtb_u_u1446) in (let dtb_u_u1457 = (((((v_codegenReuseFor_u_udirect dtb_u_u1426) dtb_u_u1429) dtb_u_u1437) dtb_u_u1440) dtb_u_u1446) in (let dtb_u_u1465 = (((((((((Driver_dDt_dEmit.v_dtSplitPrepared_u_udirect dtb_u_u1426) dtb_u_u1427) dtb_u_u1429) dtb_u_u1430) dtb_u_u1438) dtb_u_u1439) dtb_u_u1441) dtb_u_u1457) dtb_u_u1446) in (match dtb_u_u1465 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1466) -> (let dtb_u_u1468 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1466)) in dtb_u_u1468)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1470) -> (let dtb_u_u1478 = ((((((((((v_publishChecked_u_udirect dtb_u_u1426) dtb_u_u1428) dtb_u_u1429) dtb_u_u1430) dtb_u_u1438) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1437).f_SplitInputs_siClosure))) dtb_u_u1449) (Base_dDiagnostic.C_Check_OkC (dtb_u_u1470))) dtb_u_u1440) dtb_u_u1446) in (match dtb_u_u1478 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1479) -> (let dtb_u_u1481 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1479)) in dtb_u_u1481)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1483) -> (let dtb_u_u1491 = (((((v_saveCodegenReuse_u_udirect dtb_u_u1426) dtb_u_u1430) dtb_u_u1457) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1470)) dtb_u_u1446) in (let dtb_u_u1493 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1483)) in dtb_u_u1493))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 305 "Vunac/Driver/Compile.vuna"
let v_compilePreparedTestEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (pte : Driver_dDt_dEval.t_PreparedTestEntry) _u_ueffTok -> (let dtb_u_u1449 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1457 = (((((v_codegenReuseFor_u_udirect nFs) nEnv) inputs) outDir) _u_ueffTok) in (let dtb_u_u1465 = (((((((((Driver_dDt_dEmit.v_dtSplitPrepared_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) pte) dtb_u_u1457) _u_ueffTok) in (match dtb_u_u1465 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1466) -> (let dtb_u_u1468 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1466)) in dtb_u_u1468)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1470) -> (let dtb_u_u1478 = ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1449) (Base_dDiagnostic.C_Check_OkC (dtb_u_u1470))) outDir) _u_ueffTok) in (match dtb_u_u1478 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1479) -> (let dtb_u_u1481 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1479)) in dtb_u_u1481)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1483) -> (let dtb_u_u1491 = (((((v_saveCodegenReuse_u_udirect nFs) nProcess) dtb_u_u1457) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1470)) _u_ueffTok) in (let dtb_u_u1493 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1483)) in dtb_u_u1493))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 394 "Vunac/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u1495 : string) (dtb_u_u1496 : string) (dtb_u_u1497 : string) (dtb_u_u1498 : string) (dtb_u_u1499 : string) (dtb_u_u1506 : t_SplitInputs) (dtb_u_u1507 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1508 : string) (dtb_u_u1509 : bool) (dtb_u_u1510 : string) -> (Obj.repr ((fun dtb_u_u1515 -> (let dtb_u_u1518 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1495) dtb_u_u1496) dtb_u_u1497) dtb_u_u1498) dtb_u_u1499) dtb_u_u1507) (dtb_u_u1506).f_SplitInputs_siDepIfaces) dtb_u_u1508) dtb_u_u1509) dtb_u_u1515) in (let dtb_u_u1526 = ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect dtb_u_u1495) dtb_u_u1496) dtb_u_u1498) dtb_u_u1499) dtb_u_u1507) dtb_u_u1508) dtb_u_u1509) dtb_u_u1515) in (let dtb_u_u1527 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u1508)) else 0) in (let dtb_u_u1533 = Obj.obj ((let dtb_u_u1536 = ((((v_auditCompare "compile") dtb_u_u1508) (v_splitSignatureOf dtb_u_u1518)) (v_splitSignatureOf dtb_u_u1526)) in (Obj.repr ((fun dtb_u_u1537 -> dtb_u_u1536))))) in (let dtb_u_u1538 = (dtb_u_u1533 dtb_u_u1515) in (match dtb_u_u1538 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1539) -> (let dtb_u_u1541 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1539)) in dtb_u_u1541)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1543) -> ((((((((((v_publishChecked_u_udirect dtb_u_u1495) dtb_u_u1497) dtb_u_u1498) dtb_u_u1499) dtb_u_u1507) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1506).f_SplitInputs_siClosure))) Core.C_List_Nil) dtb_u_u1518) dtb_u_u1510) dtb_u_u1515)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 394 "Vunac/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1518 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u1526 = ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u1527 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u1533 = Obj.obj ((let dtb_u_u1536 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u1518)) (v_splitSignatureOf dtb_u_u1526)) in (Obj.repr ((fun dtb_u_u1537 -> dtb_u_u1536))))) in (let dtb_u_u1538 = (dtb_u_u1533 _u_ueffTok) in (match dtb_u_u1538 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1539) -> (let dtb_u_u1541 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1539)) in dtb_u_u1541)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1543) -> ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) Core.C_List_Nil) dtb_u_u1518) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 238 "Vunac/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u1544 : string) (dtb_u_u1545 : string) (dtb_u_u1546 : string) (dtb_u_u1547 : string) (dtb_u_u1548 : string) (dtb_u_u1555 : t_SplitInputs) (dtb_u_u1556 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1557 : string) (dtb_u_u1558 : bool) (dtb_u_u1559 : string) -> (Obj.repr ((fun dtb_u_u1564 -> (let dtb_u_u1567 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1547) dtb_u_u1564) in (if dtb_u_u1567 then (((((((((((v_auditCompile_u_udirect dtb_u_u1544) dtb_u_u1545) dtb_u_u1546) dtb_u_u1547) dtb_u_u1548) dtb_u_u1555) dtb_u_u1556) dtb_u_u1557) dtb_u_u1558) dtb_u_u1559) dtb_u_u1564) else (((((((((((v_compileToDirNormal_u_udirect dtb_u_u1544) dtb_u_u1545) dtb_u_u1546) dtb_u_u1547) dtb_u_u1548) dtb_u_u1555) dtb_u_u1556) dtb_u_u1557) dtb_u_u1558) dtb_u_u1559) dtb_u_u1564)))))))

# 238 "Vunac/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1567 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1567 then (((((((((((v_auditCompile_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok) else (((((((((((v_compileToDirNormal_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok))))

# 1353 "Vunac/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u1568 : string) (dtb_u_u1569 : string) (dtb_u_u1570 : string) (dtb_u_u1571 : string) (dtb_u_u1577 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1578 : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1579 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u1580 : (Base_dDiagnostic.t_Diagnostic Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check Core.t_Eff) -> (Obj.repr ((fun dtb_u_u1585 -> (let dtb_u_u1586 = Obj.obj (dtb_u_u1580) in (let dtb_u_u1588 = (dtb_u_u1586 dtb_u_u1585) in (match dtb_u_u1588 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1589) -> (let dtb_u_u1591 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1589)) in dtb_u_u1591)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1593) -> (let dtb_u_u1601 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1568) dtb_u_u1569) dtb_u_u1570) dtb_u_u1571) dtb_u_u1577) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1593)) dtb_u_u1578) dtb_u_u1579) dtb_u_u1585) in (match dtb_u_u1601 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1602) -> (let dtb_u_u1604 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1602)) in dtb_u_u1604)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1606) -> (let dtb_u_u1608 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1593); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1606 })) in dtb_u_u1608)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1353 "Vunac/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState Core.t_List) (checked : (Base_dDiagnostic.t_Diagnostic Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check Core.t_Eff) _u_ueffTok -> (let dtb_u_u1586 = Obj.obj (checked) in (let dtb_u_u1588 = (dtb_u_u1586 _u_ueffTok) in (match dtb_u_u1588 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1589) -> (let dtb_u_u1591 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1589)) in dtb_u_u1591)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1593) -> (let dtb_u_u1601 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1593)) pre) clean) _u_ueffTok) in (match dtb_u_u1601 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1602) -> (let dtb_u_u1604 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1602)) in dtb_u_u1604)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1606) -> (let dtb_u_u1608 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1593); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1606 })) in dtb_u_u1608)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1347 "Vunac/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiagnostic.t_Diagnostic Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check Core.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) Core.C_List_Nil) checked))

# 1347 "Vunac/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiagnostic.t_Diagnostic Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check Core.t_Eff) _u_ueffTok -> (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) pre) Core.C_List_Nil) checked) _u_ueffTok))

# 898 "Vunac/Driver/Compile.vuna"
let v_fullCheckTarget = (fun (dtb_u_u1622 : string) (dtb_u_u1623 : string) (dtb_u_u1624 : string) (dtb_u_u1625 : string) (dtb_u_u1631 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1632 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1633 : Driver_dDt_dLoad.t_CheckTarget) -> (let dtb_u_u1634 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun dtb_u_u1639 -> (let dtb_u_u1642 = (((((((v_shadowClosureMods_u_udirect dtb_u_u1622) dtb_u_u1623) dtb_u_u1624) dtb_u_u1625) dtb_u_u1631) dtb_u_u1632) dtb_u_u1639) in ((((((((v_checkAndShadowWith_u_udirect dtb_u_u1622) dtb_u_u1623) dtb_u_u1624) dtb_u_u1625) dtb_u_u1632) dtb_u_u1642) (((((Driver_dDt_dCheck.v_dtCheckTargetParts dtb_u_u1622) dtb_u_u1624) dtb_u_u1625) dtb_u_u1632) dtb_u_u1633)) dtb_u_u1639)))))))

# 898 "Vunac/Driver/Compile.vuna"
let v_fullCheckTarget_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1634 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u1642 = (((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in ((((((((v_checkAndShadowWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1642) (((((Driver_dDt_dCheck.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok))))

# 1368 "Vunac/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u1643 : string) (dtb_u_u1644 : string) (dtb_u_u1645 : string) (dtb_u_u1650 : bool) (dtb_u_u1651 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1652 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (if dtb_u_u1650 then (let dtb_u_u1654 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u1655 -> dtb_u_u1654)))) else (Obj.repr ((fun dtb_u_u1660 -> (let dtb_u_u1663 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1643) dtb_u_u1644) dtb_u_u1645) dtb_u_u1651) dtb_u_u1652) dtb_u_u1660) in (let dtb_u_u1665 = (match dtb_u_u1663 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1667) -> dtb_u_u1667
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1665)))))))

# 1368 "Vunac/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u1654 = Core.C_List_Nil in dtb_u_u1654) else (let dtb_u_u1663 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u1665 = (match dtb_u_u1663 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1667) -> dtb_u_u1667
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1665))))

# 150 "Vunac/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u1668 : string) (dtb_u_u1669 : string) (dtb_u_u1670 : string) (dtb_u_u1671 : string) (dtb_u_u1677 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1678 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1679 : int) (dtb_u_u1680 : bool) (dtb_u_u1681 : t_CheckScopes) (dtb_u_u1682 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1687 -> (let dtb_u_u1690 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1668) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1682)) dtb_u_u1687) in (if dtb_u_u1690 then (let dtb_u_u1691 = (if (dtb_u_u1681).f_CheckScopes_csLib then (Driver_dDt_dLoad.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1682))) else (Driver_dDt_dLoad.C_CheckTarget_TargetEntryNoExports ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1682)))) in (let dtb_u_u1697 = Obj.obj ((if (dtb_u_u1681).f_CheckScopes_csApp then (((((((((v_checkUncachedAt dtb_u_u1668) dtb_u_u1669) dtb_u_u1670) dtb_u_u1671) dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) dtb_u_u1677) dtb_u_u1691) else (let dtb_u_u1700 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in (Obj.repr ((fun dtb_u_u1701 -> dtb_u_u1700)))))) in (let dtb_u_u1702 = (dtb_u_u1697 dtb_u_u1687) in (if (Core.v_not (dtb_u_u1681).f_CheckScopes_csLib) then (let dtb_u_u1704 = (v_dropSecondOk dtb_u_u1702) in dtb_u_u1704) else (let dtb_u_u1706 = ((v_ownLibModuleNames dtb_u_u1678) dtb_u_u1682) in (let dtb_u_u1707 = (let dtb_u_u1735 = dtb_u_u1702 in (match dtb_u_u1735 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1736) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1737) -> (match dtb_u_u1737 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1738; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1739 } -> dtb_u_u1739
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1706) = 0) then (let dtb_u_u1709 = (v_dropSecondOk dtb_u_u1702) in dtb_u_u1709) else (let dtb_u_u1718 = ((v_elabFullRequested_u_udirect dtb_u_u1670) dtb_u_u1687) in (let dtb_u_u1719 = (if (dtb_u_u1681).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1706) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1707)) else false) in (if (if (Core.v_not dtb_u_u1718) then dtb_u_u1719 else false) then (let dtb_u_u1720 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1706)))) else 0) in (let dtb_u_u1722 = (v_dropSecondOk dtb_u_u1702) in dtb_u_u1722)) else (let dtb_u_u1731 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1668) dtb_u_u1669) dtb_u_u1670) dtb_u_u1671) dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) dtb_u_u1677) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1706))) dtb_u_u1687) in (let dtb_u_u1733 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1702)) (v_dropSecondOk dtb_u_u1731)) in dtb_u_u1733)))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1682) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u1681).f_CheckScopes_csLib then (let dtb_u_u1741 = ((((Base_dErrorCatalog_dPackage.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1682) ^ "/vuna.toml")) 1) (Base_dErrorCatalog_dPackage.C_PkgError_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u1682)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u1682)) in dtb_u_u1741) else (let dtb_u_u1744 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1744))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1746) -> (if (Core.v_not (dtb_u_u1681).f_CheckScopes_csLib) then (let dtb_u_u1748 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1748) else (let dtb_u_u1757 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1668) dtb_u_u1669) dtb_u_u1670) dtb_u_u1671) dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) dtb_u_u1677) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1746))) dtb_u_u1687) in (let dtb_u_u1759 = (v_dropSecondOk dtb_u_u1757) in dtb_u_u1759)))
  | _ -> failwith "DT: impossible branch"
)))))))
# 683 "Vunac/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u1761 : string) (dtb_u_u1762 : string) (dtb_u_u1763 : string) (dtb_u_u1764 : string) (dtb_u_u1770 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1771 : int) (dtb_u_u1772 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1773 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match (dtb_u_u1772).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1775 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u1776 -> dtb_u_u1775))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1777) -> (Obj.repr ((fun dtb_u_u1782 -> (let dtb_u_u1785 = (((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u1761) dtb_u_u1762) dtb_u_u1763) dtb_u_u1764) dtb_u_u1770) dtb_u_u1771) dtb_u_u1772) dtb_u_u1773) dtb_u_u1782) in (match dtb_u_u1785 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1786 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1788 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1788))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1790) -> (let dtb_u_u1792 = (B_dData_dMaybe.C_Maybe_Just (((Driver_dBuiltinState.v_withBuiltinIfaces dtb_u_u1772) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1790)))) in dtb_u_u1792)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 747 "Vunac/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u1794 : string) (dtb_u_u1795 : string) (dtb_u_u1796 : string) (dtb_u_u1797 : string) (dtb_u_u1803 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1804 : int) (dtb_u_u1805 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1806 : string) -> (if (dtb_u_u1804 <= 0) then (let dtb_u_u1808 = false in (Obj.repr ((fun dtb_u_u1809 -> dtb_u_u1808)))) else (match ((v_findDepPackage dtb_u_u1806) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1805)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1811 = false in (Obj.repr ((fun dtb_u_u1812 -> dtb_u_u1811))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1813) -> (let dtb_u_u1814 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("dep-build=" ^ dtb_u_u1806)) else 0) in (Obj.repr ((fun dtb_u_u1819 -> (let dtb_u_u1822 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u1819) in (let dtb_u_u1830 = (((((((((((v_checkPackageAt_u_udirect dtb_u_u1794) dtb_u_u1795) dtb_u_u1796) dtb_u_u1797) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1813))) dtb_u_u1803) (dtb_u_u1804 - 1)) false) v_checkScopesLib) dtb_u_u1813) dtb_u_u1819) in (let dtb_u_u1832 = (match dtb_u_u1830 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1834) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1835) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1832)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 765 "Vunac/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u1836 : string) (dtb_u_u1837 : string) (dtb_u_u1838 : string) (dtb_u_u1839 : string) (dtb_u_u1845 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1846 : int) (dtb_u_u1847 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1848 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1849 : string) -> (Obj.repr ((fun dtb_u_u1854 -> (let dtb_u_u1857 = ((((((v_probeRequired_u_udirect dtb_u_u1836) dtb_u_u1838) dtb_u_u1847) dtb_u_u1848) dtb_u_u1849) dtb_u_u1854) in (match dtb_u_u1857 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1858) -> (let dtb_u_u1860 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1858)) in dtb_u_u1860)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1869 = (((((((((v_buildDepEffAt_u_udirect dtb_u_u1836) dtb_u_u1837) dtb_u_u1838) dtb_u_u1839) dtb_u_u1845) dtb_u_u1846) dtb_u_u1847) dtb_u_u1849) dtb_u_u1854) in (if dtb_u_u1869 then ((((((v_probeRequired_u_udirect dtb_u_u1836) dtb_u_u1838) dtb_u_u1847) dtb_u_u1848) dtb_u_u1849) dtb_u_u1854) else (let dtb_u_u1871 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1871)))
  | _ -> failwith "DT: impossible branch"
))))))
# 785 "Vunac/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u1873 : string) (dtb_u_u1874 : string) (dtb_u_u1875 : string) (dtb_u_u1876 : string) (dtb_u_u1882 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1883 : int) (dtb_u_u1884 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1885 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1886 : string Core.t_List) (dtb_u_u1887 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match dtb_u_u1886 with
  | Core.C_List__x58__x58_ (dtb_u_u1888, dtb_u_u1889) -> (Obj.repr ((fun dtb_u_u1894 -> (let dtb_u_u1897 = ((((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u1873) dtb_u_u1874) dtb_u_u1875) dtb_u_u1876) dtb_u_u1882) dtb_u_u1883) dtb_u_u1884) dtb_u_u1885) dtb_u_u1888) dtb_u_u1894) in (match dtb_u_u1897 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1899 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1899)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1901) -> (((((((((((v_goPkgsAt_u_udirect dtb_u_u1873) dtb_u_u1874) dtb_u_u1875) dtb_u_u1876) dtb_u_u1882) dtb_u_u1883) dtb_u_u1884) dtb_u_u1885) dtb_u_u1889) ((B_dData_dList.v_append dtb_u_u1887) dtb_u_u1901)) dtb_u_u1894)
  | _ -> failwith "DT: impossible branch"
)))))
  | Core.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u1887) then (let dtb_u_u1902 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1904 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u1905 -> dtb_u_u1904))))) else (let dtb_u_u1907 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1887)) in (Obj.repr ((fun dtb_u_u1908 -> dtb_u_u1907)))))
  | _ -> failwith "DT: impossible branch"
))
# 825 "Vunac/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) Core.C_List_Nil)) Core.C_List_Nil))
# 838 "Vunac/Driver/Compile.vuna"
and v_checkUncachedAt = (fun (dtb_u_u1922 : string) (dtb_u_u1923 : string) (dtb_u_u1924 : string) (dtb_u_u1925 : string) (dtb_u_u1931 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1932 : int) (dtb_u_u1933 : bool) (dtb_u_u1934 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1935 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun dtb_u_u1940 -> (let dtb_u_u1943 = ((v_elabFullRequested_u_udirect dtb_u_u1924) dtb_u_u1940) in (if dtb_u_u1943 then ((((((((v_fullCheckTarget_u_udirect dtb_u_u1922) dtb_u_u1923) dtb_u_u1924) dtb_u_u1925) dtb_u_u1931) dtb_u_u1934) dtb_u_u1935) dtb_u_u1940) else (let dtb_u_u1951 = (((((((v_summaryClosureMods_u_udirect dtb_u_u1922) dtb_u_u1923) dtb_u_u1924) dtb_u_u1925) dtb_u_u1931) dtb_u_u1934) dtb_u_u1940) in (let dtb_u_u1959 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1924) dtb_u_u1940) in (if dtb_u_u1959 then (((((((((((v_auditCheckAt_u_udirect dtb_u_u1922) dtb_u_u1923) dtb_u_u1924) dtb_u_u1925) dtb_u_u1931) dtb_u_u1932) dtb_u_u1933) dtb_u_u1934) dtb_u_u1951) dtb_u_u1935) dtb_u_u1940) else (let dtb_u_u1967 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1922) dtb_u_u1923) dtb_u_u1924) dtb_u_u1925) dtb_u_u1931) dtb_u_u1932) dtb_u_u1933) dtb_u_u1934) dtb_u_u1951) dtb_u_u1935) dtb_u_u1940) in (((((((((v_checkAndShadowWithClean_u_udirect dtb_u_u1922) dtb_u_u1923) dtb_u_u1924) dtb_u_u1925) dtb_u_u1934) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1951))) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1967)) (let dtb_u_u1969 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1967) in (Obj.repr ((fun dtb_u_u1970 -> dtb_u_u1969))))) dtb_u_u1940)))))))))))
# 863 "Vunac/Driver/Compile.vuna"
and v_summaryCheckPartsAt = (fun (dtb_u_u1971 : string) (dtb_u_u1972 : string) (dtb_u_u1973 : string) (dtb_u_u1974 : string) (dtb_u_u1980 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1981 : int) (dtb_u_u1982 : bool) (dtb_u_u1983 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1984 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1985 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun dtb_u_u1990 -> (let dtb_u_u1993 = (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u1971) dtb_u_u1972) dtb_u_u1973) dtb_u_u1974) dtb_u_u1980) dtb_u_u1981) dtb_u_u1983) dtb_u_u1984) dtb_u_u1990) in (match dtb_u_u1993 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1994 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u2002 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u1971) dtb_u_u1973) dtb_u_u1974) dtb_u_u1983) dtb_u_u1985) dtb_u_u1990) in (let dtb_u_u2004 = { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2002 } in dtb_u_u2004)))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2006) -> (let dtb_u_u2014 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1971) dtb_u_u1973) dtb_u_u1974) dtb_u_u1983) dtb_u_u1984) dtb_u_u1990) in (match dtb_u_u2014 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2015) -> (let dtb_u_u2016 = (if dtb_u_u1982 then Core.C_List_Nil else dtb_u_u2015) in (let dtb_u_u2017 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1983)))) else 0) in (let dtb_u_u2018 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2016)))) else 0) in (let dtb_u_u2026 = ((((((((Driver_dDt_dCheck.v_dtCheckTargetIncrementalParts_u_udirect dtb_u_u1971) dtb_u_u1973) dtb_u_u1974) dtb_u_u1983) dtb_u_u1985) dtb_u_u2006) dtb_u_u2016) dtb_u_u1990) in (let dtb_u_u2028 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2016; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2026 } in dtb_u_u2028)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2030 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u1983)))) else 0) in (let dtb_u_u2038 = (((((((Driver_dDt_dCheck.v_dtCheckTargetWithIfacesParts_u_udirect dtb_u_u1971) dtb_u_u1973) dtb_u_u1974) dtb_u_u1983) dtb_u_u1985) dtb_u_u2006) dtb_u_u1990) in (let dtb_u_u2040 = { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2038 } in dtb_u_u2040)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 908 "Vunac/Driver/Compile.vuna"
and v_auditCheckAt = (fun (dtb_u_u2042 : string) (dtb_u_u2043 : string) (dtb_u_u2044 : string) (dtb_u_u2045 : string) (dtb_u_u2051 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u2052 : int) (dtb_u_u2053 : bool) (dtb_u_u2054 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2055 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u2056 : Driver_dDt_dLoad.t_CheckTarget) -> (let dtb_u_u2057 = (Driver_dDt_dLoad.v_targetSubject dtb_u_u2056) in (let dtb_u_u2058 = (Driver_dDt_dLoad.v_targetSubjectKind dtb_u_u2056) in (let dtb_u_u2059 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u2058; " entry="; dtb_u_u2057])) else 0) in (Obj.repr ((fun dtb_u_u2064 -> (let dtb_u_u2067 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u2042) dtb_u_u2043) dtb_u_u2044) dtb_u_u2045) dtb_u_u2051) dtb_u_u2052) dtb_u_u2053) dtb_u_u2054) dtb_u_u2055) dtb_u_u2056) dtb_u_u2064) in (let dtb_u_u2068 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2067) in (let dtb_u_u2076 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u2042) dtb_u_u2044) dtb_u_u2045) dtb_u_u2054) dtb_u_u2056) dtb_u_u2064) in (let dtb_u_u2082 = Obj.obj ((let dtb_u_u2085 = ((((v_auditCompare dtb_u_u2058) dtb_u_u2057) (v_checkSignatureOf dtb_u_u2068)) (v_checkSignatureOf dtb_u_u2076)) in (Obj.repr ((fun dtb_u_u2086 -> dtb_u_u2085))))) in (let dtb_u_u2087 = (dtb_u_u2082 dtb_u_u2064) in (match dtb_u_u2087 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2088) -> (let dtb_u_u2090 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2088)) in dtb_u_u2090)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2092) -> (let dtb_u_u2100 = (((((((v_cleanForWrite_u_udirect dtb_u_u2042) dtb_u_u2044) dtb_u_u2045) dtb_u_u2053) dtb_u_u2054) dtb_u_u2055) dtb_u_u2064) in (((((((((v_checkAndShadowWithClean_u_udirect dtb_u_u2042) dtb_u_u2043) dtb_u_u2044) dtb_u_u2045) dtb_u_u2054) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2055))) dtb_u_u2100) (let dtb_u_u2102 = dtb_u_u2068 in (Obj.repr ((fun dtb_u_u2103 -> dtb_u_u2102))))) dtb_u_u2064))
  | _ -> failwith "DT: impossible branch"
)))))))))))))
# 150 "Vunac/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1690 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1690 then (let dtb_u_u1691 = (if (scopes).f_CheckScopes_csLib then (Driver_dDt_dLoad.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry pkg))) else (Driver_dDt_dLoad.C_CheckTarget_TargetEntryNoExports ((Frontend_dPackages_dPkg.v_packageEntry pkg)))) in (let dtb_u_u1697 = Obj.obj ((if (scopes).f_CheckScopes_csApp then (((((((((v_checkUncachedAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1691) else (let dtb_u_u1700 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in (Obj.repr ((fun dtb_u_u1701 -> dtb_u_u1700)))))) in (let dtb_u_u1702 = (dtb_u_u1697 _u_ueffTok) in (if (Core.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1704 = (v_dropSecondOk dtb_u_u1702) in dtb_u_u1704) else (let dtb_u_u1706 = ((v_ownLibModuleNames raw) pkg) in (let dtb_u_u1707 = (let dtb_u_u1735 = dtb_u_u1702 in (match dtb_u_u1735 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1736) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1737) -> (match dtb_u_u1737 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1738; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1739 } -> dtb_u_u1739
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1706) = 0) then (let dtb_u_u1709 = (v_dropSecondOk dtb_u_u1702) in dtb_u_u1709) else (let dtb_u_u1718 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1719 = (if (scopes).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1706) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1707)) else false) in (if (if (Core.v_not dtb_u_u1718) then dtb_u_u1719 else false) then (let dtb_u_u1720 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1706)))) else 0) in (let dtb_u_u1722 = (v_dropSecondOk dtb_u_u1702) in dtb_u_u1722)) else (let dtb_u_u1731 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1706))) _u_ueffTok) in (let dtb_u_u1733 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1702)) (v_dropSecondOk dtb_u_u1731)) in dtb_u_u1733)))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (scopes).f_CheckScopes_csLib then (let dtb_u_u1741 = ((((Base_dErrorCatalog_dPackage.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dErrorCatalog_dPackage.C_PkgError_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u1741) else (let dtb_u_u1744 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1744))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1746) -> (if (Core.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1748 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1748) else (let dtb_u_u1757 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1746))) _u_ueffTok) in (let dtb_u_u1759 = (v_dropSecondOk dtb_u_u1757) in dtb_u_u1759)))
  | _ -> failwith "DT: impossible branch"
))))
# 683 "Vunac/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1775 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1775)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1777) -> (let dtb_u_u1785 = (((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1785 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1786 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1788 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1788))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1790) -> (let dtb_u_u1792 = (B_dData_dMaybe.C_Maybe_Just (((Driver_dBuiltinState.v_withBuiltinIfaces ctx) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1790)))) in dtb_u_u1792)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 747 "Vunac/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1808 = false in dtb_u_u1808) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1811 = false in dtb_u_u1811)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1813) -> (let dtb_u_u1814 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u1822 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u1830 = (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1813))) raw) (fuel - 1)) false) v_checkScopesLib) dtb_u_u1813) _u_ueffTok) in (let dtb_u_u1832 = (match dtb_u_u1830 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1834) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1835) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1832))))
  | _ -> failwith "DT: impossible branch"
)))
# 765 "Vunac/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1857 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u1857 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1858) -> (let dtb_u_u1860 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1858)) in dtb_u_u1860)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1869 = (((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u1869 then ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) else (let dtb_u_u1871 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1871)))
  | _ -> failwith "DT: impossible branch"
)))
# 785 "Vunac/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (mc1 : int) (mc2 : Frontend_dPackages_dPkg.t_PackageContext) (mc3 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (mc4 : string Core.t_List) (mc5 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 Core.t_List) _u_ueffTok -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb_u_u1888, dtb_u_u1889) -> (let dtb_u_u1897 = ((((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1888) _u_ueffTok) in (match dtb_u_u1897 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1899 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1899)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1901) -> (((((((((((v_goPkgsAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1889) ((B_dData_dList.v_append mc5) dtb_u_u1901)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (if (v_duplicatePairNames mc5) then (let dtb_u_u1902 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1904 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1904)) else (let dtb_u_u1907 = (B_dData_dMaybe.C_Maybe_Just (mc5)) in dtb_u_u1907))
  | _ -> failwith "DT: impossible branch"
))
# 825 "Vunac/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (((((((((((v_goPkgsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) Core.C_List_Nil)) Core.C_List_Nil) _u_ueffTok))
# 838 "Vunac/Driver/Compile.vuna"
and v_checkUncachedAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1943 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1943 then ((((((((v_fullCheckTarget_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) target) _u_ueffTok) else (let dtb_u_u1951 = (((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u1959 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1959 then (((((((((((v_auditCheckAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1951) target) _u_ueffTok) else (let dtb_u_u1967 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1951) target) _u_ueffTok) in (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1951))) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1967)) (let dtb_u_u1969 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1967) in (Obj.repr ((fun dtb_u_u1970 -> dtb_u_u1969))))) _u_ueffTok))))))))
# 863 "Vunac/Driver/Compile.vuna"
and v_summaryCheckPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1993 = (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1993 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1994 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u2002 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok) in (let dtb_u_u2004 = { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2002 } in dtb_u_u2004)))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2006) -> (let dtb_u_u2014 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u2014 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2015) -> (let dtb_u_u2016 = (if wantWarnings then Core.C_List_Nil else dtb_u_u2015) in (let dtb_u_u2017 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u2018 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2016)))) else 0) in (let dtb_u_u2026 = ((((((((Driver_dDt_dCheck.v_dtCheckTargetIncrementalParts_u_udirect nFs) nEnv) nProcess) ctx) target) dtb_u_u2006) dtb_u_u2016) _u_ueffTok) in (let dtb_u_u2028 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2016; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2026 } in dtb_u_u2028)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2030 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u2038 = (((((((Driver_dDt_dCheck.v_dtCheckTargetWithIfacesParts_u_udirect nFs) nEnv) nProcess) ctx) target) dtb_u_u2006) _u_ueffTok) in (let dtb_u_u2040 = { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2038 } in dtb_u_u2040)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 908 "Vunac/Driver/Compile.vuna"
and v_auditCheckAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2057 = (Driver_dDt_dLoad.v_targetSubject target) in (let dtb_u_u2058 = (Driver_dDt_dLoad.v_targetSubjectKind target) in (let dtb_u_u2059 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u2058; " entry="; dtb_u_u2057])) else 0) in (let dtb_u_u2067 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) mods) target) _u_ueffTok) in (let dtb_u_u2068 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2067) in (let dtb_u_u2076 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok) in (let dtb_u_u2082 = Obj.obj ((let dtb_u_u2085 = ((((v_auditCompare dtb_u_u2058) dtb_u_u2057) (v_checkSignatureOf dtb_u_u2068)) (v_checkSignatureOf dtb_u_u2076)) in (Obj.repr ((fun dtb_u_u2086 -> dtb_u_u2085))))) in (let dtb_u_u2087 = (dtb_u_u2082 _u_ueffTok) in (match dtb_u_u2087 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2088) -> (let dtb_u_u2090 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2088)) in dtb_u_u2090)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2092) -> (let dtb_u_u2100 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u2100) (let dtb_u_u2102 = dtb_u_u2068 in (Obj.repr ((fun dtb_u_u2103 -> dtb_u_u2102))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 109 "Vunac/Driver/Compile.vuna"
let v_checkPackage = (fun (dtb_u_u2104 : string) (dtb_u_u2105 : string) (dtb_u_u2106 : string) (dtb_u_u2107 : string) (dtb_u_u2113 : bool) (dtb_u_u2114 : bool) (dtb_u_u2115 : t_CheckScopes) (dtb_u_u2116 : Frontend_dPackages_dPkg.t_Package) -> (if (Core.v_not (v_checkScopesAnyPackage dtb_u_u2115)) then (let dtb_u_u2118 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u2119 -> dtb_u_u2118)))) else (Obj.repr ((fun dtb_u_u2124 -> (let dtb_u_u2127 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u2104) dtb_u_u2106) dtb_u_u2116) dtb_u_u2124) in (match dtb_u_u2127 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2128) -> (let dtb_u_u2130 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2128)) in dtb_u_u2130)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2132) -> (let dtb_u_u2133 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u2113) dtb_u_u2132) in (let dtb_u_u2141 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u2104) dtb_u_u2105) dtb_u_u2106) dtb_u_u2107) dtb_u_u2133) dtb_u_u2124) in (((((((((((v_checkPackageAt_u_udirect dtb_u_u2104) dtb_u_u2105) dtb_u_u2106) dtb_u_u2107) dtb_u_u2133) dtb_u_u2141) 64) dtb_u_u2114) dtb_u_u2115) dtb_u_u2116) dtb_u_u2124)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 109 "Vunac/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (release : bool) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (if (Core.v_not (v_checkScopesAnyPackage scopes)) then (let dtb_u_u2118 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u2118) else (let dtb_u_u2127 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u2127 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2128) -> (let dtb_u_u2130 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2128)) in dtb_u_u2130)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2132) -> (let dtb_u_u2133 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u2132) in (let dtb_u_u2141 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2133) _u_ueffTok) in (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2133) dtb_u_u2141) 64) wantWarnings) scopes) pkg) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
))))

# 677 "Vunac/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun (dtb_u_u2142 : string) (dtb_u_u2143 : string) (dtb_u_u2144 : string) (dtb_u_u2145 : string) (dtb_u_u2151 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2152 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (Obj.repr ((fun dtb_u_u2157 -> (let dtb_u_u2160 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u2142) dtb_u_u2143) dtb_u_u2144) dtb_u_u2145) dtb_u_u2151) dtb_u_u2157) in (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u2142) dtb_u_u2143) dtb_u_u2144) dtb_u_u2145) dtb_u_u2160) 64) dtb_u_u2151) dtb_u_u2152) dtb_u_u2157))))))

# 677 "Vunac/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (let dtb_u_u2160 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2160) 64) ctx) mods) _u_ueffTok)))

# 1386 "Vunac/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u2161 : string) (dtb_u_u2162 : string) (dtb_u_u2163 : string) (dtb_u_u2164 : string) (dtb_u_u2170 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u2175 -> (let dtb_u_u2178 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2161) dtb_u_u2162) dtb_u_u2163) dtb_u_u2164) dtb_u_u2170) dtb_u_u2175) in (let dtb_u_u2186 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u2161) dtb_u_u2162) dtb_u_u2163) dtb_u_u2164) dtb_u_u2170) dtb_u_u2178) dtb_u_u2175) in (let dtb_u_u2188 = { f_SplitInputs_siClosure = dtb_u_u2178; f_SplitInputs_siDepIfaces = dtb_u_u2186 } in dtb_u_u2188)))))))

# 1386 "Vunac/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2178 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2186 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2178) _u_ueffTok) in (let dtb_u_u2188 = { f_SplitInputs_siClosure = dtb_u_u2178; f_SplitInputs_siDepIfaces = dtb_u_u2186 } in dtb_u_u2188))))

# 230 "Vunac/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u2190 : string) (dtb_u_u2191 : string) (dtb_u_u2192 : string) (dtb_u_u2193 : string) (dtb_u_u2194 : string) (dtb_u_u2201 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2202 : string) (dtb_u_u2203 : bool) (dtb_u_u2204 : string) -> (Obj.repr ((fun dtb_u_u2209 -> (let dtb_u_u2212 = ((((((v_splitInputsOf_u_udirect dtb_u_u2190) dtb_u_u2192) dtb_u_u2193) dtb_u_u2194) dtb_u_u2201) dtb_u_u2209) in (((((((((((v_compileToDirGiven_u_udirect dtb_u_u2190) dtb_u_u2191) dtb_u_u2192) dtb_u_u2193) dtb_u_u2194) dtb_u_u2212) dtb_u_u2201) dtb_u_u2202) dtb_u_u2203) dtb_u_u2204) dtb_u_u2209))))))

# 230 "Vunac/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2212 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((((((((v_compileToDirGiven_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2212) ctx) entry) printResult) outDir) _u_ueffTok)))

# 73 "Vunac/Driver/Compile.vuna"
let v_csLib = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__348; f_CheckScopes_csApp = dtb__349; f_CheckScopes_csTests = dtb__350 } -> dtb__348
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vunac/Driver/Compile.vuna"
let v_csApp = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__351; f_CheckScopes_csApp = dtb__352; f_CheckScopes_csTests = dtb__353 } -> dtb__352
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vunac/Driver/Compile.vuna"
let v_csTests = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__354; f_CheckScopes_csApp = dtb__355; f_CheckScopes_csTests = dtb__356 } -> dtb__356
  | _ -> failwith "DT: impossible branch"
))

# 1382 "Vunac/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__357; f_SplitInputs_siDepIfaces = dtb__358 } -> dtb__357
  | _ -> failwith "DT: impossible branch"
))

# 1383 "Vunac/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__359; f_SplitInputs_siDepIfaces = dtb__360 } -> dtb__360
  | _ -> failwith "DT: impossible branch"
))
