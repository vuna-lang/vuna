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

# 249 "Vunac/Driver/Compile.vuna"
let v_modHashPair = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (m).Loader_dClosureGraph.f_ClosureMod_cmAddr })

# 262 "Vunac/Driver/Compile.vuna"
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleState Core.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt_dEmit.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> ((((((((Driver_dDt_dEmit.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__15)
  | _ -> failwith "DT: impossible branch"
))

# 262 "Vunac/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleState Core.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u77) -> (((((((((Driver_dDt_dEmit.v_dtSplitProjectWithIfaces_u_udirect nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u77) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 340 "Vunac/Driver/Compile.vuna"
let v_codegenReuseKey = (fun (tag : string) (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (Loader_dContentAddress.v_hashHex (String.concat "" ["codegen-reuse 1|"; tag; "|"; (m).Loader_dClosureGraph.f_ClosureMod_cmAddr])) })

# 327 "Vunac/Driver/Compile.vuna"
let v_codegenReuseFor = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u85 : t_SplitInputs) (dtb_u_u86 : string) -> (Obj.repr ((fun dtb_u_u91 -> (let dtb_u_u94 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u81) "VUNA_CODEGEN_REUSE") dtb_u_u91) in (if (dtb_u_u94 = "0") then (let dtb_u_u96 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u96) else (let dtb_u_u105 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect dtb_u_u80) dtb_u_u81) dtb_u_u91) in (let dtb_u_u106 = ((B_dData_dList.v_map (v_codegenReuseKey dtb_u_u105)) (dtb_u_u85).f_SplitInputs_siClosure) in (let dtb_u_u108 = (B_dData_dMaybe.C_Maybe_Just ({ Driver_dSplit.f_SplitReuse_srDir = dtb_u_u86; Driver_dSplit.f_SplitReuse_srKeys = dtb_u_u106 })) in dtb_u_u108)))))))))

# 327 "Vunac/Driver/Compile.vuna"
let v_codegenReuseFor_u_udirect = (fun (nFs : string) (nEnv : string) (inputs : t_SplitInputs) (outDir : string) _u_ueffTok -> (let dtb_u_u94 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CODEGEN_REUSE") _u_ueffTok) in (if (dtb_u_u94 = "0") then (let dtb_u_u96 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u96) else (let dtb_u_u105 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u106 = ((B_dData_dList.v_map (v_codegenReuseKey dtb_u_u105)) (inputs).f_SplitInputs_siClosure) in (let dtb_u_u108 = (B_dData_dMaybe.C_Maybe_Just ({ Driver_dSplit.f_SplitReuse_srDir = outDir; Driver_dSplit.f_SplitReuse_srKeys = dtb_u_u106 })) in dtb_u_u108))))))

# 377 "Vunac/Driver/Compile.vuna"
let rec v_findSplitByUnit = (fun (mc0 : string) (mc1 : Driver_dSplit.t_SplitFile Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((Driver_dSplit.v_splitUnitOfFile dtb__20) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__20)) else ((v_findSplitByUnit mc0) dtb__21))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vunac/Driver/Compile.vuna"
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
# 352 "Vunac/Driver/Compile.vuna"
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

# 344 "Vunac/Driver/Compile.vuna"
let v_saveCodegenReuse = (fun (dtb_u_u179 : string) (dtb_u_u180 : string) (dtb_u_u184 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) (dtb_u_u185 : Driver_dSplit.t_SplitFile Core.t_List) -> (match dtb_u_u184 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u186) -> (Obj.repr ((fun dtb_u_u191 -> (let dtb_u_u194 = ((((v_ensureDirPath_u_udirect dtb_u_u179) dtb_u_u180) ((dtb_u_u186).Driver_dSplit.f_SplitReuse_srDir ^ "/.codegen-reuse")) dtb_u_u191) in (let dtb_u_u202 = (((((v_saveCodegenReuseGo_u_udirect dtb_u_u179) dtb_u_u186) dtb_u_u185) (dtb_u_u186).Driver_dSplit.f_SplitReuse_srKeys) dtb_u_u191) in (let dtb_u_u204 = Core.C_Unit_MkUnit in dtb_u_u204))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u207 = Core.C_Unit_MkUnit in (Obj.repr ((fun dtb_u_u208 -> dtb_u_u207))))
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vunac/Driver/Compile.vuna"
let v_saveCodegenReuse_u_udirect = (fun (nFs : string) (nProcess : string) (mc0 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) (mc1 : Driver_dSplit.t_SplitFile Core.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u186) -> (let dtb_u_u194 = ((((v_ensureDirPath_u_udirect nFs) nProcess) ((dtb_u_u186).Driver_dSplit.f_SplitReuse_srDir ^ "/.codegen-reuse")) _u_ueffTok) in (let dtb_u_u202 = (((((v_saveCodegenReuseGo_u_udirect nFs) dtb_u_u186) mc1) (dtb_u_u186).Driver_dSplit.f_SplitReuse_srKeys) _u_ueffTok) in (let dtb_u_u204 = Core.C_Unit_MkUnit in dtb_u_u204)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u207 = Core.C_Unit_MkUnit in dtb_u_u207)
  | _ -> failwith "DT: impossible branch"
))

# 411 "Vunac/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u209 : string) (dtb_u_u212 : string) (dtb_u_u213 : string) -> (Obj.repr ((fun dtb_u_u218 -> (let dtb_u_u221 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u218) in (if dtb_u_u221 then (let dtb_u_u229 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u218) in (if (dtb_u_u229 = dtb_u_u213) then (let dtb_u_u231 = 0 in dtb_u_u231) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u213) dtb_u_u218))) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u213) dtb_u_u218)))))))

# 411 "Vunac/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u221 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u221 then (let dtb_u_u229 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u229 = content) then (let dtb_u_u231 = 0 in dtb_u_u231) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) path) content) _u_ueffTok))) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) path) content) _u_ueffTok))))

# 451 "Vunac/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u233 : string) (dtb_u_u234 : string) (dtb_u_u238 : string) (dtb_u_u239 : string) -> (let dtb_u_u240 = (dtb_u_u238 ^ "/ffi") in (Obj.repr ((fun dtb_u_u245 -> (let dtb_u_u248 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u233) dtb_u_u240) dtb_u_u245) in (let dtb_u_u254 = Obj.obj ((if dtb_u_u248 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u233) dtb_u_u240) else (let dtb_u_u257 = false in (Obj.repr ((fun dtb_u_u258 -> dtb_u_u257)))))) in (let dtb_u_u259 = (dtb_u_u254 dtb_u_u245) in (if (if dtb_u_u248 then dtb_u_u259 else false) then (let dtb_u_u267 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u233) dtb_u_u240) dtb_u_u245) in (let dtb_u_u268 = ((B_dData_dList.v_filter (fun (dtb_u_u298 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u298))) dtb_u_u267) in (let dtb_u_u276 = ((((v_ensureDirPath_u_udirect dtb_u_u233) dtb_u_u234) (dtb_u_u239 ^ "/ffi")) dtb_u_u245) in (let dtb_u_u293 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u284 : string) -> (Obj.repr ((fun dtb_u_u289 -> (let dtb_u_u292 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u233) (String.concat "" [dtb_u_u240; "/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u284))])) dtb_u_u289) in ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u233) (String.concat "" [dtb_u_u239; "/ffi/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u284))])) dtb_u_u292) dtb_u_u289))))))) dtb_u_u268) dtb_u_u245) in (let dtb_u_u295 = ((B_dData_dList.v_map (fun (dtb_u_u297 : string) -> ("ffi/" ^ ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u297))))) dtb_u_u268) in dtb_u_u295))))) else (let dtb_u_u300 = Core.C_List_Nil in dtb_u_u300))))))))))

# 451 "Vunac/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u240 = (ctxDir ^ "/ffi") in (let dtb_u_u248 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u240) _u_ueffTok) in (let dtb_u_u254 = Obj.obj ((if dtb_u_u248 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u240) else (let dtb_u_u257 = false in (Obj.repr ((fun dtb_u_u258 -> dtb_u_u257)))))) in (let dtb_u_u259 = (dtb_u_u254 _u_ueffTok) in (if (if dtb_u_u248 then dtb_u_u259 else false) then (let dtb_u_u267 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u240) _u_ueffTok) in (let dtb_u_u268 = ((B_dData_dList.v_filter (fun (dtb_u_u298 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u298))) dtb_u_u267) in (let dtb_u_u276 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u293 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u284 : string) -> (Obj.repr ((fun dtb_u_u289 -> (let dtb_u_u292 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u240; "/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u284))])) dtb_u_u289) in ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (String.concat "" [outDir; "/ffi/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u284))])) dtb_u_u292) dtb_u_u289))))))) dtb_u_u268) _u_ueffTok) in (let dtb_u_u295 = ((B_dData_dList.v_map (fun (dtb_u_u297 : string) -> ("ffi/" ^ ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u297))))) dtb_u_u268) in dtb_u_u295))))) else (let dtb_u_u300 = Core.C_List_Nil in dtb_u_u300)))))))

# 424 "Vunac/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u302 : string) (dtb_u_u303 : string) (dtb_u_u304 : string) (dtb_u_u309 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u310 : string) (dtb_u_u311 : Driver_dSplit.t_SplitFile Core.t_List) -> (Obj.repr ((fun dtb_u_u316 -> (let dtb_u_u319 = ((((v_ensureDirPath_u_udirect dtb_u_u302) dtb_u_u304) dtb_u_u310) dtb_u_u316) in (let dtb_u_u327 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect dtb_u_u302) dtb_u_u303) dtb_u_u304) dtb_u_u309) dtb_u_u316) in (let dtb_u_u335 = ((((v_writeFileIfChanged_u_udirect dtb_u_u302) (String.concat "" [dtb_u_u310; "/"; Loader_dCompilerId.v_buildIdFileName])) (dtb_u_u327 ^ "\n")) dtb_u_u316) in (let dtb_u_u336 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u344 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u302) dtb_u_u310) dtb_u_u311) dtb_u_u316) in (match dtb_u_u344 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u345) -> (let dtb_u_u347 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u345)) in dtb_u_u347)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u349) -> (let dtb_u_u350 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u351 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u359 = (((((v_copyFfiFiles_u_udirect dtb_u_u302) dtb_u_u304) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u309)) dtb_u_u310) dtb_u_u316) in (let dtb_u_u367 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u302) (dtb_u_u310 ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u311) dtb_u_u359)) dtb_u_u316) in (let dtb_u_u368 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u370 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u349)) in dtb_u_u370))))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 424 "Vunac/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile Core.t_List) _u_ueffTok -> (let dtb_u_u319 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u327 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u335 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dCompilerId.v_buildIdFileName])) (dtb_u_u327 ^ "\n")) _u_ueffTok) in (let dtb_u_u336 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u344 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u344 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u345) -> (let dtb_u_u347 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u345)) in dtb_u_u347)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u349) -> (let dtb_u_u350 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u351 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u359 = (((((v_copyFfiFiles_u_udirect nFs) nProcess) (Frontend_dPackages_dPkg.v_contextDir ctx)) outDir) _u_ueffTok) in (let dtb_u_u367 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dSplit.v_buildScript files) dtb_u_u359)) _u_ueffTok) in (let dtb_u_u368 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u370 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u349)) in dtb_u_u370))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 479 "Vunac/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u372 : string) (dtb_u_u375 : string) (dtb_u_u376 : string) (dtb_u_u377 : string) -> (Obj.repr ((fun dtb_u_u382 -> (let dtb_u_u385 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u372) dtb_u_u375) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", (Core.C_List__x58__x58_ (dtb_u_u376, Core.C_List_Nil))))))) dtb_u_u382) in (let dtb_u_u387 = (if (dtb_u_u385 = 0) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["build: "; dtb_u_u377; ": sh build.sh "; dtb_u_u376; " failed in "; dtb_u_u375; " (exit "; (string_of_int dtb_u_u385); ")"]))) in dtb_u_u387))))))

# 479 "Vunac/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u385 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) dir) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", (Core.C_List__x58__x58_ (out, Core.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u387 = (if (dtb_u_u385 = 0) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u385); ")"]))) in dtb_u_u387)))

# 491 "Vunac/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dContentAddress.v_addrOf (Core.C_List__x58__x58_ ("pkg", (Core.C_List__x58__x58_ (name, Core.C_List_Nil))))))

# 513 "Vunac/Driver/Compile.vuna"
let v_needsImport = (fun (imports : string Core.t_List) (name : string) -> (Core.v_not ((B_dData_dList.v_memName name) imports)))

# 517 "Vunac/Driver/Compile.vuna"
let v_appendCoreImport = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (if (if ((m).Loader_dClosureGraph.f_ClosureMod_cmName = "Core") then true else (Core.v_not ((v_needsImport (m).Loader_dClosureGraph.f_ClosureMod_cmImports) "Core"))) then m else { Loader_dClosureGraph.f_ClosureMod_cmPkg = (m).Loader_dClosureGraph.f_ClosureMod_cmPkg; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgEnv; Loader_dClosureGraph.f_ClosureMod_cmName = (m).Loader_dClosureGraph.f_ClosureMod_cmName; Loader_dClosureGraph.f_ClosureMod_cmPath = (m).Loader_dClosureGraph.f_ClosureMod_cmPath; Loader_dClosureGraph.f_ClosureMod_cmSrc = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Loader_dClosureGraph.f_ClosureMod_cmKey = (m).Loader_dClosureGraph.f_ClosureMod_cmKey; Loader_dClosureGraph.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosureGraph.f_ClosureMod_cmImports) (Core.C_List__x58__x58_ ("Core", Core.C_List_Nil))); Loader_dClosureGraph.f_ClosureMod_cmAddr = "" }))

# 533 "Vunac/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 536 "Vunac/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 548 "Vunac/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> dtb__73
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 558 "Vunac/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Driver_dCompile_dIfaceStore.v_modNameOf m); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" [(m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosureGraph.f_ClosureMod_cmSrc]) })

# 555 "Vunac/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 562 "Vunac/Driver/Compile.vuna"
let v_stateKeyOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosureGraph.t_ClosureMod) -> (Loader_dContentAddress.v_addrOf ((B_dData_dList.v_append (Core.C_List__x58__x58_ ("module-state", (Core.C_List__x58__x58_ (Driver_dCompile_dIfaceStore.v_stateObjectCodec, (Core.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey, (Core.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmName, (Core.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmSrc, (Core.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmPkgEnv, Core.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosureGraph.f_ClosureMod_cmImports))))

# 567 "Vunac/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosureGraph.t_ClosureMod) -> { Loader_dClosureGraph.f_ClosureMod_cmPkg = (m).Loader_dClosureGraph.f_ClosureMod_cmPkg; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgEnv; Loader_dClosureGraph.f_ClosureMod_cmName = (m).Loader_dClosureGraph.f_ClosureMod_cmName; Loader_dClosureGraph.f_ClosureMod_cmPath = (m).Loader_dClosureGraph.f_ClosureMod_cmPath; Loader_dClosureGraph.f_ClosureMod_cmSrc = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Loader_dClosureGraph.f_ClosureMod_cmKey = (m).Loader_dClosureGraph.f_ClosureMod_cmKey; Loader_dClosureGraph.f_ClosureMod_cmImports = (m).Loader_dClosureGraph.f_ClosureMod_cmImports; Loader_dClosureGraph.f_ClosureMod_cmAddr = ((v_stateKeyOf srcTbl) m) })

# 589 "Vunac/Driver/Compile.vuna"
let v_ifaceModsWithRaw = (fun (_upkgs : Loader_dClosureGraph.t_ClosurePkg Core.t_List) (mods0 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (let mods = ((B_dData_dList.v_map v_appendCoreImport) mods0) in (let srcTbl = (v_srcTblOf mods) in ((B_dData_dList.v_map (v_withAddr srcTbl)) mods))))

# 599 "Vunac/Driver/Compile.vuna"
let v_scanClosureModsEff = (fun (dtb_u_u410 : string) (dtb_u_u411 : string) (dtb_u_u412 : string) (dtb_u_u413 : string) (dtb_u_u419 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u420 : Loader_dClosureGraph.t_ClosurePkg Core.t_List) -> (Obj.repr ((fun dtb_u_u425 -> (let dtb_u_u428 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u425) in (let dtb_u_u436 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u411) dtb_u_u425) in (let dtb_u_u444 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect dtb_u_u410) dtb_u_u419) dtb_u_u420) dtb_u_u425) in (let dtb_u_u452 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u411) dtb_u_u425) in (let dtb_u_u460 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u425) in (let dtb_u_u462 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u444; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u452 - dtb_u_u436) } in dtb_u_u462))))))))))

# 599 "Vunac/Driver/Compile.vuna"
let v_scanClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg Core.t_List) _u_ueffTok -> (let dtb_u_u428 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u436 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u444 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u452 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u460 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u462 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u444; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u452 - dtb_u_u436) } in dtb_u_u462)))))))

# 609 "Vunac/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u464 : string) (dtb_u_u465 : string) (dtb_u_u466 : string) (dtb_u_u467 : string) (dtb_u_u473 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u474 : Loader_dClosureGraph.t_ClosurePkg Core.t_List) -> (Obj.repr ((fun dtb_u_u479 -> (let dtb_u_u482 = (((((((v_scanClosureModsEff_u_udirect dtb_u_u464) dtb_u_u465) dtb_u_u466) dtb_u_u467) dtb_u_u473) dtb_u_u474) dtb_u_u479) in (let dtb_u_u483 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u482) in (let dtb_u_u484 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u482) in (let dtb_u_u485 = ((v_ifaceModsWithRaw dtb_u_u474) dtb_u_u483) in (let dtb_u_u491 = Obj.obj ((let dtb_u_u494 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u485)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else dtb_u_u484 / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun dtb_u_u495 -> dtb_u_u494))))) in (let dtb_u_u496 = (dtb_u_u491 dtb_u_u479) in (let dtb_u_u497 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u485) in (let dtb_u_u498 = (Driver_dGraph.v_graphStats dtb_u_u497) in (let dtb_u_u499 = (match (Driver_dGraph.v_graphLayers dtb_u_u497) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u504) -> (string_of_int (B_dData_dList.v_length dtb_u_u504))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u505) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u500 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u498).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u498).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u498).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u499])) else 0) in (let dtb_u_u502 = dtb_u_u485 in dtb_u_u502)))))))))))))))

# 609 "Vunac/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg Core.t_List) _u_ueffTok -> (let dtb_u_u482 = (((((((v_scanClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) pkgs) _u_ueffTok) in (let dtb_u_u483 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u482) in (let dtb_u_u484 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u482) in (let dtb_u_u485 = ((v_ifaceModsWithRaw pkgs) dtb_u_u483) in (let dtb_u_u491 = Obj.obj ((let dtb_u_u494 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u485)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else dtb_u_u484 / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun dtb_u_u495 -> dtb_u_u494))))) in (let dtb_u_u496 = (dtb_u_u491 _u_ueffTok) in (let dtb_u_u497 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u485) in (let dtb_u_u498 = (Driver_dGraph.v_graphStats dtb_u_u497) in (let dtb_u_u499 = (match (Driver_dGraph.v_graphLayers dtb_u_u497) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u504) -> (string_of_int (B_dData_dList.v_length dtb_u_u504))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u505) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u500 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u498).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u498).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u498).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u499])) else 0) in (let dtb_u_u502 = dtb_u_u485 in dtb_u_u502))))))))))))

# 639 "Vunac/Driver/Compile.vuna"
let v_closureModOfRoot = (fun (name : string) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = name))

# 652 "Vunac/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_dedupClosureModsGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__90, dtb__91) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (dtb__90).Loader_dClosureGraph.f_ClosureMod_cmPath) mc0) then ((v_dedupClosureModsGo mc0) dtb__91) else (Core.C_List__x58__x58_ (dtb__90, ((v_dedupClosureModsGo (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (dtb__90).Loader_dClosureGraph.f_ClosureMod_cmPath) true) mc0)) dtb__91))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 649 "Vunac/Driver/Compile.vuna"
let v_dedupClosureMods = (fun (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> ((v_dedupClosureModsGo (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) mods))

# 642 "Vunac/Driver/Compile.vuna"
let v_closureModsOfRoots = (fun (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (roots : Frontend_dPackages_dPkg.t_Root Core.t_List) -> (v_dedupClosureMods ((B_dData_dList.v_concatMap (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((B_dData_dList.v_filter (v_closureModOfRoot (Frontend_dPackages_dPkg.v_rootName r))) raw))) roots)))

# 699 "Vunac/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 702 "Vunac/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 729 "Vunac/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmName)

# 732 "Vunac/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosureGraph.t_ClosureMod) (b : Loader_dClosureGraph.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 739 "Vunac/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) (b : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> ((v_closureOrderLess (B_dData_dTuple_dOps.v_firstOf a)) (B_dData_dTuple_dOps.v_firstOf b)))

# 742 "Vunac/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 745 "Vunac/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = p))

# 748 "Vunac/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__92, dtb__93) -> (if ((B_dData_dList.v_memName (dtb__92).Loader_dClosureGraph.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__93) mc1) else ((v_distinctPkgs dtb__93) (Core.C_List__x58__x58_ ((dtb__92).Loader_dClosureGraph.f_ClosureMod_cmPkg, mc1))))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 754 "Vunac/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u534 : string) (dtb_u_u535 : string) (dtb_u_u539 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u540 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match dtb_u_u540 with
  | Core.C_List__x58__x58_ (dtb_u_u541, dtb_u_u542) -> (Obj.repr ((fun dtb_u_u547 -> (let dtb_u_u550 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u534) dtb_u_u535) dtb_u_u539) dtb_u_u541) dtb_u_u547) in (let dtb_u_u558 = (((((v_probePairs_u_udirect dtb_u_u534) dtb_u_u535) dtb_u_u539) dtb_u_u542) dtb_u_u547) in (match dtb_u_u550 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u566 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u547) in (let dtb_u_u568 = dtb_u_u558 in dtb_u_u568))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u570) -> (let dtb_u_u578 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u547) in (let dtb_u_u580 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u541; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u570 }, dtb_u_u558)) in dtb_u_u580))
  | _ -> failwith "DT: impossible branch"
))))))
  | Core.C_List_Nil -> (let dtb_u_u583 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u584 -> dtb_u_u583))))
  | _ -> failwith "DT: impossible branch"
))
# 754 "Vunac/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u541, dtb_u_u542) -> (let dtb_u_u550 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u541) _u_ueffTok) in (let dtb_u_u558 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u542) _u_ueffTok) in (match dtb_u_u550 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u566 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u568 = dtb_u_u558 in dtb_u_u568))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u570) -> (let dtb_u_u578 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u580 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u541; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u570 }, dtb_u_u558)) in dtb_u_u580))
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> (let dtb_u_u583 = Core.C_List_Nil in dtb_u_u583)
  | _ -> failwith "DT: impossible branch"
))

# 771 "Vunac/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__105, dtb__106) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__105) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__105)) else ((v_findDepPackage mc0) dtb__106))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 836 "Vunac/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__107, dtb__108) -> (if ((B_dData_dList.v_memName dtb__107) dtb__108) then true else (v_duplicateNamesOf dtb__108))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 833 "Vunac/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 Core.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic pair))))) pairs)))

# 850 "Vunac/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__109, dtb__110) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__109) = mc0) then (dtb__109).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__110))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 862 "Vunac/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dLoc.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextScanRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 951 "Vunac/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u599 : string) -> (Obj.repr ((fun dtb_u_u606 -> (let dtb_u_u609 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u599) "VUNA_ELAB_FULL") dtb_u_u606) in (let dtb_u_u611 = (dtb_u_u609 = "1") in dtb_u_u611))))))

# 951 "Vunac/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u609 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u611 = (dtb_u_u609 = "1") in dtb_u_u611)))

# 959 "Vunac/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u613 : string) -> (Obj.repr ((fun dtb_u_u620 -> (let dtb_u_u623 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u613) "VUNA_IFACE_AUDIT") dtb_u_u620) in (let dtb_u_u625 = (dtb_u_u623 = "1") in dtb_u_u625))))))

# 959 "Vunac/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u623 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u625 = (dtb_u_u623 = "1") in dtb_u_u625)))

# 969 "Vunac/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiagnostic.t_Diagnostic Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__115) -> ("err\n" ^ (Base_dDiagnostic.v_diagText dtb__115))
  | Base_dDiagnostic.C_Check_OkC (dtb__116) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 975 "Vunac/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__117) -> ("err\n" ^ (Base_dDiagnostic.v_diagText dtb__117))
  | Base_dDiagnostic.C_Check_OkC (dtb__118) -> ("ok\n" ^ ((Base_dEncoding.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dTuple_dOps.v_firstOf dtb__118)))
  | _ -> failwith "DT: impossible branch"
))

# 979 "Vunac/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__119, dtb__120) -> (if (((Core.v__x61__x61_ (B_dData_dList.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_List_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) dtb__120) Core.C_List_Nil) then dtb__119 else (String.concat "" [dtb__119; "\n"; (v_joinLines dtb__120)]))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 985 "Vunac/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 1006 "Vunac/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u640 : string) (dtb_u_u641 : string) (dtb_u_u642 : string) (dtb_u_u647 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u648 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u647).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun dtb_u_u653 -> (let dtb_u_u656 = (((((Driver_dCompile_dBuildMeta.v_depIdentitiesEff_u_udirect dtb_u_u640) dtb_u_u641) dtb_u_u642) dtb_u_u647) dtb_u_u653) in (let dtb_u_u664 = (((Loader_dCompilerId.v_compilerTagEff_u_udirect dtb_u_u640) dtb_u_u641) dtb_u_u653) in (let dtb_u_u666 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u648); "|"; dtb_u_u664; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dBuildMeta.v_pairText) dtb_u_u656))])) in dtb_u_u666))))))))

# 1006 "Vunac/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u648 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u656 = (((((Driver_dCompile_dBuildMeta.v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u664 = (((Loader_dCompilerId.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u666 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u648); "|"; dtb_u_u664; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dBuildMeta.v_pairText) dtb_u_u656))])) in dtb_u_u666)))))

# 494 "Vunac/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u668 : string) (dtb_u_u669 : string) (dtb_u_u670 : string) (dtb_u_u675 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u680 -> (let dtb_u_u683 = (((((v_packageEnvHash_u_udirect dtb_u_u668) dtb_u_u669) dtb_u_u670) dtb_u_u675) dtb_u_u680) in (let dtb_u_u684 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u675); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u675); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u675)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u683) } in (let dtb_u_u704 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u692 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u697 -> (let dtb_u_u700 = (((((v_packageEnvHash_u_udirect dtb_u_u668) dtb_u_u669) dtb_u_u670) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u692)) dtb_u_u697) in (let dtb_u_u702 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u692); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u692); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u692)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u700) } in dtb_u_u702))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u675)) dtb_u_u680) in (let dtb_u_u706 = (Core.C_List__x58__x58_ (dtb_u_u684, dtb_u_u704)) in dtb_u_u706))))))))

# 494 "Vunac/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u683 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u684 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u683) } in (let dtb_u_u704 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u692 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u697 -> (let dtb_u_u700 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u692)) dtb_u_u697) in (let dtb_u_u702 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u692); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u692); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u692)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u700) } in dtb_u_u702))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u706 = (Core.C_List__x58__x58_ (dtb_u_u684, dtb_u_u704)) in dtb_u_u706)))))

# 581 "Vunac/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u708 : string) (dtb_u_u709 : string) (dtb_u_u710 : string) (dtb_u_u711 : string) (dtb_u_u717 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u722 -> (let dtb_u_u725 = (((((v_pkgTableEff_u_udirect dtb_u_u708) dtb_u_u710) dtb_u_u711) dtb_u_u717) dtb_u_u722) in (((((((v_ifaceModsWithEff_u_udirect dtb_u_u708) dtb_u_u709) dtb_u_u710) dtb_u_u711) dtb_u_u717) dtb_u_u725) dtb_u_u722))))))

# 581 "Vunac/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u725 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (((((((v_ifaceModsWithEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u725) _u_ueffTok)))

# 631 "Vunac/Driver/Compile.vuna"
let v_rawClosureModsEff = (fun (dtb_u_u726 : string) (dtb_u_u727 : string) (dtb_u_u728 : string) (dtb_u_u729 : string) (dtb_u_u735 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u740 -> (let dtb_u_u743 = (((((v_pkgTableEff_u_udirect dtb_u_u726) dtb_u_u728) dtb_u_u729) dtb_u_u735) dtb_u_u740) in (let dtb_u_u751 = (((((((v_scanClosureModsEff_u_udirect dtb_u_u726) dtb_u_u727) dtb_u_u728) dtb_u_u729) dtb_u_u735) dtb_u_u743) dtb_u_u740) in (let dtb_u_u753 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u751) in dtb_u_u753)))))))

# 631 "Vunac/Driver/Compile.vuna"
let v_rawClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u743 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u751 = (((((((v_scanClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u743) _u_ueffTok) in (let dtb_u_u753 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u751) in dtb_u_u753))))

# 661 "Vunac/Driver/Compile.vuna"
let v_contextIfaceModsEff = (fun (dtb_u_u755 : string) (dtb_u_u756 : string) (dtb_u_u757 : string) (dtb_u_u758 : string) (dtb_u_u764 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u765 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u770 -> (let dtb_u_u773 = (((((v_pkgTableEff_u_udirect dtb_u_u755) dtb_u_u757) dtb_u_u758) dtb_u_u765) dtb_u_u770) in (let dtb_u_u775 = ((v_ifaceModsWithRaw dtb_u_u773) ((v_closureModsOfRoots dtb_u_u764) (Frontend_dPackages_dPkg.v_contextScanRoots dtb_u_u765))) in dtb_u_u775))))))

# 661 "Vunac/Driver/Compile.vuna"
let v_contextIfaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u773 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u775 = ((v_ifaceModsWithRaw dtb_u_u773) ((v_closureModsOfRoots raw) (Frontend_dPackages_dPkg.v_contextScanRoots ctx))) in dtb_u_u775)))

# 669 "Vunac/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u777 : string) (dtb_u_u778 : string) (dtb_u_u779 : string) (dtb_u_u780 : string) (dtb_u_u786 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u787 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u787).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u789 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u790 -> dtb_u_u789))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u791) -> ((((((v_contextIfaceModsEff dtb_u_u777) dtb_u_u778) dtb_u_u779) dtb_u_u780) dtb_u_u786) dtb_u_u787)
  | _ -> failwith "DT: impossible branch"
))

# 669 "Vunac/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u789 = Core.C_List_Nil in dtb_u_u789)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u791) -> (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 688 "Vunac/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u792 : string) (dtb_u_u793 : string) (dtb_u_u794 : string) (dtb_u_u795 : string) (dtb_u_u801 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u806 -> (let dtb_u_u809 = ((((((v_ifaceModsEff_u_udirect dtb_u_u792) dtb_u_u793) dtb_u_u794) dtb_u_u795) dtb_u_u801) dtb_u_u806) in (let dtb_u_u817 = (((((Driver_dCompile_dIfaceStore.v_readStateListInEff_u_udirect dtb_u_u792) dtb_u_u794) dtb_u_u801) dtb_u_u809) dtb_u_u806) in (let dtb_u_u819 = (match dtb_u_u817 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u821) -> (B_dData_dMaybe.C_Maybe_Just (((Driver_dBuiltinState.v_withBuiltinIfaces dtb_u_u801) dtb_u_u821)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u819)))))))

# 688 "Vunac/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u809 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u817 = (((((Driver_dCompile_dIfaceStore.v_readStateListInEff_u_udirect nFs) nEnv) ctx) dtb_u_u809) _u_ueffTok) in (let dtb_u_u819 = (match dtb_u_u817 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u821) -> (B_dData_dMaybe.C_Maybe_Just (((Driver_dBuiltinState.v_withBuiltinIfaces ctx) dtb_u_u821)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u819))))

# 995 "Vunac/Driver/Compile.vuna"
let v_depStateKeyTable = (fun (dtb_u_u822 : string) (dtb_u_u823 : string) (dtb_u_u824 : string) (dtb_u_u825 : string) (dtb_u_u831 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u836 -> (let dtb_u_u839 = ((((((v_ifaceModsEff_u_udirect dtb_u_u822) dtb_u_u823) dtb_u_u824) dtb_u_u825) dtb_u_u831) dtb_u_u836) in (let dtb_u_u841 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u831) dtb_u_u839)) in dtb_u_u841))))))

# 995 "Vunac/Driver/Compile.vuna"
let v_depStateKeyTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u839 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u841 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u839)) in dtb_u_u841)))

# 1032 "Vunac/Driver/Compile.vuna"
let v_readOneModState = (fun (dtb_u_u843 : string) (dtb_u_u844 : string) (dtb_u_u845 : string) (dtb_u_u850 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u851 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u856 -> (let dtb_u_u859 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect dtb_u_u843) dtb_u_u844) dtb_u_u850) dtb_u_u851) dtb_u_u856) in (if dtb_u_u859 then (let dtb_u_u867 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u843) dtb_u_u844) dtb_u_u850) dtb_u_u851) dtb_u_u856) in (let dtb_u_u869 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u851; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u867 } in dtb_u_u869)) else (let dtb_u_u872 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u851; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u872)))))))

# 1032 "Vunac/Driver/Compile.vuna"
let v_readOneModState_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u859 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (if dtb_u_u859 then (let dtb_u_u867 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u869 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u867 } in dtb_u_u869)) else (let dtb_u_u872 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u872))))

# 1063 "Vunac/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readStates = (fun (mc0 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__151, dtb__152) -> (match (B_dData_dTuple_dOps.v_secondOf dtb__151) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readStates dtb__152)
  | B_dData_dMaybe.C_Maybe_Just (dtb__153) -> (Core.C_List__x58__x58_ (dtb__153, (v_readStates dtb__152)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1081 "Vunac/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__154, dtb__155) -> (if ((B_dData_dString.v_startsWith (dtb__154 ^ ".")) mc1) then true else ((v_fromDirty dtb__155) mc1))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1076 "Vunac/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string Core.t_List) (mc1 : Loader_dModules.t_ExportEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__156, dtb__157) -> (if ((v_fromDirty mc0) (dtb__156).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__157))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1073 "Vunac/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string Core.t_List) (mi : Driver_dIface.t_ModuleState) -> ((v_anyExportFrom dirty) (Driver_dIface.v_msExportsOf mi)))

# 1088 "Vunac/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string Core.t_List) (cands : Driver_dIface.t_ModuleState Core.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (if (Core.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1097 "Vunac/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string Core.t_List) (cands : Driver_dIface.t_ModuleState Core.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (Core.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)))) cands)))

# 1050 "Vunac/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u897 : string) (dtb_u_u898 : string) (dtb_u_u899 : string) (dtb_u_u904 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u905 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (Obj.repr ((fun dtb_u_u910 -> (let dtb_u_u913 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u897) dtb_u_u898) dtb_u_u899) dtb_u_u904)) ((v_selfModsOf dtb_u_u904) dtb_u_u905)) dtb_u_u910) in (let dtb_u_u914 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf dtb_u_u904) dtb_u_u905)) in (let dtb_u_u915 = (v_readStates dtb_u_u913) in (let dtb_u_u916 = ((B_dData_dList.v_filter (fun (dtb_u_u921 : string) -> (Core.v_not ((B_dData_dList.v_memName dtb_u_u921) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u915))))) dtb_u_u914) in (let dtb_u_u917 = ((v_collectClean dtb_u_u916) dtb_u_u915) in (let dtb_u_u919 = (if ((B_dData_dList.v_length dtb_u_u917) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u917))) in dtb_u_u919))))))))))

# 1050 "Vunac/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (let dtb_u_u913 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u914 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u915 = (v_readStates dtb_u_u913) in (let dtb_u_u916 = ((B_dData_dList.v_filter (fun (dtb_u_u921 : string) -> (Core.v_not ((B_dData_dList.v_memName dtb_u_u921) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u915))))) dtb_u_u914) in (let dtb_u_u917 = ((v_collectClean dtb_u_u916) dtb_u_u915) in (let dtb_u_u919 = (if ((B_dData_dList.v_length dtb_u_u917) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u917))) in dtb_u_u919)))))))

# 383 "Vunac/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u922 : string) (dtb_u_u923 : string) (dtb_u_u924 : string) (dtb_u_u925 : string) (dtb_u_u931 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u932 : t_SplitInputs) -> (Obj.repr ((fun dtb_u_u937 -> (let dtb_u_u940 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u922) dtb_u_u924) dtb_u_u925) dtb_u_u931) (dtb_u_u932).f_SplitInputs_siClosure) dtb_u_u937) in (let dtb_u_u942 = (match dtb_u_u940 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u944) -> dtb_u_u944
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u942))))))

# 383 "Vunac/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u940 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u942 = (match dtb_u_u940 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u944) -> dtb_u_u944
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u942)))

# 1043 "Vunac/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u945 : string) (dtb_u_u946 : string) (dtb_u_u947 : string) (dtb_u_u948 : string) (dtb_u_u954 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u959 -> (let dtb_u_u962 = ((((((v_ifaceModsEff_u_udirect dtb_u_u945) dtb_u_u946) dtb_u_u947) dtb_u_u948) dtb_u_u954) dtb_u_u959) in ((((((v_ownCleanInfoWith_u_udirect dtb_u_u945) dtb_u_u947) dtb_u_u948) dtb_u_u954) dtb_u_u962) dtb_u_u959))))))

# 1043 "Vunac/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u962 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u962) _u_ueffTok)))

# 1104 "Vunac/Driver/Compile.vuna"
let v_modNameIn = (fun (names : string Core.t_List) (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosureGraph.f_ClosureMod_cmName) names))

# 1108 "Vunac/Driver/Compile.vuna"
let v_missReasonOf = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "no-iface"
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> dtb__165
  | _ -> failwith "DT: impossible branch"
))

# 1113 "Vunac/Driver/Compile.vuna"
let v_missPairEff = (fun (dtb_u_u967 : string) (dtb_u_u968 : string) (dtb_u_u972 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u973 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u978 -> (let dtb_u_u981 = (((((Driver_dCompile_dIfaceStore.v_stateMissReasonEff_u_udirect dtb_u_u967) dtb_u_u968) dtb_u_u972) dtb_u_u973) dtb_u_u978) in (let dtb_u_u983 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u973).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (v_missReasonOf dtb_u_u981) } in dtb_u_u983))))))

# 1113 "Vunac/Driver/Compile.vuna"
let v_missPairEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u981 = (((((Driver_dCompile_dIfaceStore.v_stateMissReasonEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u983 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (v_missReasonOf dtb_u_u981) } in dtb_u_u983)))

# 1125 "Vunac/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u985 : string) (dtb_u_u986 : string) (dtb_u_u987 : string) (dtb_u_u988 : string) (dtb_u_u994 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u999 -> (let dtb_u_u1002 = ((((((v_ifaceModsEff_u_udirect dtb_u_u985) dtb_u_u986) dtb_u_u987) dtb_u_u988) dtb_u_u994) dtb_u_u999) in (let dtb_u_u1010 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u985) dtb_u_u987) dtb_u_u988) dtb_u_u994)) ((v_selfModsOf dtb_u_u994) dtb_u_u1002)) dtb_u_u999) in (let dtb_u_u1011 = ((v_selfModsOf dtb_u_u994) dtb_u_u1002) in (let dtb_u_u1012 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u1011) in (let dtb_u_u1013 = (v_readStates dtb_u_u1010) in (let dtb_u_u1014 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1013) in (let dtb_u_u1015 = ((B_dData_dList.v_filter (fun (dtb_u_u1039 : string) -> (Core.v_not ((B_dData_dList.v_memName dtb_u_u1039) dtb_u_u1014)))) dtb_u_u1012) in (let dtb_u_u1016 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1013) + 1)) Core.C_List_Nil) dtb_u_u1013) in (let dtb_u_u1017 = ((B_dData_dList.v_filter (fun (dtb_u_u1038 : string) -> (if (Core.v_not ((B_dData_dList.v_memName dtb_u_u1038) dtb_u_u1015)) then (Core.v_not ((B_dData_dList.v_memName dtb_u_u1038) dtb_u_u1016)) else false))) dtb_u_u1012) in (let dtb_u_u1018 = ((B_dData_dList.v_filter (fun (dtb_u_u1037 : string) -> ((B_dData_dList.v_memName dtb_u_u1037) dtb_u_u1016))) dtb_u_u1012) in (let dtb_u_u1019 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u994) in (let dtb_u_u1020 = ((B_dData_dList.v_filter (v_modNameIn dtb_u_u1015)) dtb_u_u1011) in (let dtb_u_u1028 = (((Base_dWalk.v_mapEff_u_udirect (((v_missPairEff dtb_u_u985) dtb_u_u987) dtb_u_u994)) dtb_u_u1020) dtb_u_u999) in (let dtb_u_u1029 = ((B_dData_dList.v_map (fun (dtb_u_u1036 : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" ["explain "; dtb_u_u1019; " "; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1036))); " stale:"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1036)))]))) dtb_u_u1028) in (let dtb_u_u1030 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1034 : string) -> (String.concat "" ["explain "; dtb_u_u1019; " "; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1034)); " hit"]))) dtb_u_u1017)) ((B_dData_dList.v_append dtb_u_u1029) ((B_dData_dList.v_map (fun (dtb_u_u1035 : string) -> (String.concat "" ["explain "; dtb_u_u1019; " "; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1035)); " stale:reexport-dirty"]))) dtb_u_u1018))) in (let dtb_u_u1032 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_String) dtb_u_u1030) in dtb_u_u1032))))))))))))))))))))

# 1125 "Vunac/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1002 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1010 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u1002)) _u_ueffTok) in (let dtb_u_u1011 = ((v_selfModsOf ctx) dtb_u_u1002) in (let dtb_u_u1012 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u1011) in (let dtb_u_u1013 = (v_readStates dtb_u_u1010) in (let dtb_u_u1014 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1013) in (let dtb_u_u1015 = ((B_dData_dList.v_filter (fun (dtb_u_u1039 : string) -> (Core.v_not ((B_dData_dList.v_memName dtb_u_u1039) dtb_u_u1014)))) dtb_u_u1012) in (let dtb_u_u1016 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1013) + 1)) Core.C_List_Nil) dtb_u_u1013) in (let dtb_u_u1017 = ((B_dData_dList.v_filter (fun (dtb_u_u1038 : string) -> (if (Core.v_not ((B_dData_dList.v_memName dtb_u_u1038) dtb_u_u1015)) then (Core.v_not ((B_dData_dList.v_memName dtb_u_u1038) dtb_u_u1016)) else false))) dtb_u_u1012) in (let dtb_u_u1018 = ((B_dData_dList.v_filter (fun (dtb_u_u1037 : string) -> ((B_dData_dList.v_memName dtb_u_u1037) dtb_u_u1016))) dtb_u_u1012) in (let dtb_u_u1019 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1020 = ((B_dData_dList.v_filter (v_modNameIn dtb_u_u1015)) dtb_u_u1011) in (let dtb_u_u1028 = (((Base_dWalk.v_mapEff_u_udirect (((v_missPairEff nFs) nEnv) ctx)) dtb_u_u1020) _u_ueffTok) in (let dtb_u_u1029 = ((B_dData_dList.v_map (fun (dtb_u_u1036 : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" ["explain "; dtb_u_u1019; " "; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1036))); " stale:"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1036)))]))) dtb_u_u1028) in (let dtb_u_u1030 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1034 : string) -> (String.concat "" ["explain "; dtb_u_u1019; " "; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1034)); " hit"]))) dtb_u_u1017)) ((B_dData_dList.v_append dtb_u_u1029) ((B_dData_dList.v_map (fun (dtb_u_u1035 : string) -> (String.concat "" ["explain "; dtb_u_u1019; " "; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1035)); " stale:reexport-dirty"]))) dtb_u_u1018))) in (let dtb_u_u1032 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_String) dtb_u_u1030) in dtb_u_u1032)))))))))))))))))

# 1148 "Vunac/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1148 "Vunac/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((((((v_explainContextEff_u_udirect nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok))

# 1152 "Vunac/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1152 "Vunac/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok))

# 1177 "Vunac/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u1059 : string) (dtb_u_u1060 : string) (dtb_u_u1064 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u1069 -> (let dtb_u_u1072 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u1060) (dtb_u_u1064).Loader_dClosureGraph.f_ClosureMod_cmPath) dtb_u_u1069) in (let dtb_u_u1078 = Obj.obj ((((fun dtb_u_u1082 dtb_u_u1083 -> (Obj.repr ((fun dtb_u_u1084 -> (let dtb_u_u1085 = Obj.obj (dtb_u_u1083) in (dtb_u_u1082 (dtb_u_u1085 dtb_u_u1084))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1059) dtb_u_u1072))) in (let dtb_u_u1086 = (dtb_u_u1078 dtb_u_u1069) in (let dtb_u_u1092 = Obj.obj ((((fun dtb_u_u1096 dtb_u_u1097 -> (Obj.repr ((fun dtb_u_u1098 -> (let dtb_u_u1099 = Obj.obj (dtb_u_u1097) in (dtb_u_u1096 (dtb_u_u1099 dtb_u_u1098))))))) (fun (dtb_u_u1100 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1100))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1059) dtb_u_u1072))) in (let dtb_u_u1101 = (dtb_u_u1092 dtb_u_u1069) in (let dtb_u_u1103 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1064).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1072; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u1064).Loader_dClosureGraph.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1086; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1101 } } in dtb_u_u1103))))))))))

# 1177 "Vunac/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1072 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosureGraph.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u1078 = Obj.obj ((((fun dtb_u_u1082 dtb_u_u1083 -> (Obj.repr ((fun dtb_u_u1084 -> (let dtb_u_u1085 = Obj.obj (dtb_u_u1083) in (dtb_u_u1082 (dtb_u_u1085 dtb_u_u1084))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u1072))) in (let dtb_u_u1086 = (dtb_u_u1078 _u_ueffTok) in (let dtb_u_u1092 = Obj.obj ((((fun dtb_u_u1096 dtb_u_u1097 -> (Obj.repr ((fun dtb_u_u1098 -> (let dtb_u_u1099 = Obj.obj (dtb_u_u1097) in (dtb_u_u1096 (dtb_u_u1099 dtb_u_u1098))))))) (fun (dtb_u_u1100 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1100))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u1072))) in (let dtb_u_u1101 = (dtb_u_u1092 _u_ueffTok) in (let dtb_u_u1103 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1072; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1086; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1101 } } in dtb_u_u1103)))))))

# 1174 "Vunac/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1174 "Vunac/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (((Base_dWalk.v_mapEff_u_udirect ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)) _u_ueffTok))

# 1190 "Vunac/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> true
  | _ -> failwith "DT: impossible branch"
))

# 676 "Vunac/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u1114 : string) (dtb_u_u1115 : string) (dtb_u_u1116 : string) (dtb_u_u1117 : string) (dtb_u_u1123 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1124 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1124) = "") then (let dtb_u_u1126 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u1127 -> dtb_u_u1126)))) else (if (Core.v_not (v_shadowAllowed dtb_u_u1124)) then (let dtb_u_u1129 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u1130 -> dtb_u_u1129)))) else (Obj.repr ((fun dtb_u_u1135 -> (let dtb_u_u1138 = (((((((v_contextIfaceModsEff_u_udirect dtb_u_u1114) dtb_u_u1115) dtb_u_u1116) dtb_u_u1117) dtb_u_u1123) dtb_u_u1124) dtb_u_u1135) in (let dtb_u_u1140 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1138)) in dtb_u_u1140))))))))

# 676 "Vunac/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1126 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1126) else (if (Core.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1129 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1129) else (let dtb_u_u1138 = (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u1140 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1138)) in dtb_u_u1140)))))

# 1197 "Vunac/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string Core.t_List) (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosureGraph.f_ClosureMod_cmName) names))

# 841 "Vunac/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__185) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__185)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 806 "Vunac/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u1149 : string) (dtb_u_u1150 : string) (dtb_u_u1154 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1155 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1156 : string) -> (Obj.repr ((fun dtb_u_u1161 -> (let dtb_u_u1164 = (((((v_probePairs_u_udirect dtb_u_u1149) dtb_u_u1150) dtb_u_u1154) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u1156)) dtb_u_u1155)) dtb_u_u1161) in (let dtb_u_u1165 = ((B_dData_dList.v_map (fun (dtb_u_u1170 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1170))))) dtb_u_u1164) in (let dtb_u_u1166 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf dtb_u_u1154) dtb_u_u1156) dtb_u_u1155)) in (let dtb_u_u1168 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1166) dtb_u_u1165) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1164))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1168))))))))

# 806 "Vunac/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1164 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u1165 = ((B_dData_dList.v_map (fun (dtb_u_u1170 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1170))))) dtb_u_u1164) in (let dtb_u_u1166 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u1168 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1166) dtb_u_u1165) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1164))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1168)))))

# 1209 "Vunac/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checkedNames : string Core.t_List) (own : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__188) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__188) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_filter (fun (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (Driver_dCompile_dIfaceStore.v_modNameOf m)) checkedNames))) own)
  | B_dData_dMaybe.C_Maybe_Just (dtb__189) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__189)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1220 "Vunac/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u1177 : string) -> (Obj.repr ((fun dtb_u_u1184 -> (let dtb_u_u1187 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1177) "VUNA_IFACE_WRITE") dtb_u_u1184) in (let dtb_u_u1189 = (dtb_u_u1187 <> "0") in dtb_u_u1189))))))

# 1220 "Vunac/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1187 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u1189 = (dtb_u_u1187 <> "0") in dtb_u_u1189)))

# 1325 "Vunac/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__192, dtb__193) -> (if ((B_dData_dList.v_memName (dtb__192).Loader_dClosureGraph.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__193) mc1) else (Core.C_List__x58__x58_ ((dtb__192).Loader_dClosureGraph.f_ClosureMod_cmName, ((v_missingNamesOf dtb__193) mc1))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1342 "Vunac/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleState Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__194, dtb__195) -> (let h = (Driver_dIface.v_msIfaceHashOf dtb__194) in (let h2 = (Driver_dIface.v_hashOfIface dtb__194) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_msNameOf dtb__194); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dCompilerObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__195) else false)))))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1362 "Vunac/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u1202 : string) -> (Obj.repr ((fun dtb_u_u1209 -> (let dtb_u_u1212 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1202) "VUNA_IFACE_SELFTEST") dtb_u_u1209) in (let dtb_u_u1214 = (dtb_u_u1212 = "1") in dtb_u_u1214))))))

# 1362 "Vunac/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1212 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u1214 = (dtb_u_u1212 = "1") in dtb_u_u1214)))

# 1158 "Vunac/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u1216 : string) (dtb_u_u1219 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun dtb_u_u1224 -> (let dtb_u_u1227 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1216) dtb_u_u1224) in (let dtb_u_u1229 = (if dtb_u_u1227 then ((Driver_dIface.v_hashOfIface dtb_u_u1219) = (Driver_dIface.v_msIfaceHashOf dtb_u_u1219)) else true) in dtb_u_u1229))))))

# 1158 "Vunac/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u1227 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1229 = (if dtb_u_u1227 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_msIfaceHashOf m)) else true) in dtb_u_u1229)))

# 1336 "Vunac/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u1231 : string) (dtb_u_u1234 : Driver_dIface.t_ModuleState Core.t_List) -> (Obj.repr ((fun dtb_u_u1239 -> (let dtb_u_u1242 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1231) dtb_u_u1239) in (let dtb_u_u1244 = (if dtb_u_u1242 then (v_ifaceSelfCheckGo dtb_u_u1234) else true) in dtb_u_u1244))))))

# 1336 "Vunac/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleState Core.t_List) _u_ueffTok -> (let dtb_u_u1242 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1244 = (if dtb_u_u1242 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u1244)))

# 1233 "Vunac/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u1246 : string) (dtb_u_u1247 : string) (dtb_u_u1248 : string) (dtb_u_u1249 : string) (dtb_u_u1255 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1256 : Driver_dDt_dCheck.t_CheckedPackage) (dtb_u_u1257 : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1258 : Driver_dIface.t_ModuleState Core.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1255) = "") then (let dtb_u_u1260 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u1261 -> dtb_u_u1260)))) else (if (Core.v_not (v_shadowAllowed dtb_u_u1255)) then (let dtb_u_u1263 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u1264 -> dtb_u_u1263)))) else (Obj.repr ((fun dtb_u_u1269 -> (let dtb_u_u1272 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect dtb_u_u1246) dtb_u_u1248) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1255)) dtb_u_u1269) in (let dtb_u_u1273 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1281 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1247) dtb_u_u1269) in (let dtb_u_u1287 = Obj.obj ((match dtb_u_u1257 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1289) -> (let dtb_u_u1291 = dtb_u_u1289 in (Obj.repr ((fun dtb_u_u1292 -> dtb_u_u1291))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u1246) dtb_u_u1247) dtb_u_u1248) dtb_u_u1249) dtb_u_u1255)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1293 = (dtb_u_u1287 dtb_u_u1269) in (let dtb_u_u1301 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1247) dtb_u_u1269) in (let dtb_u_u1309 = (((((v_ownSourceInfos_u_udirect dtb_u_u1246) dtb_u_u1248) dtb_u_u1255) dtb_u_u1293) dtb_u_u1269) in (let dtb_u_u1317 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1247) dtb_u_u1269) in (let dtb_u_u1318 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1255) dtb_u_u1293)) in (let dtb_u_u1319 = ((v_selfModsOf dtb_u_u1255) dtb_u_u1293) in (let dtb_u_u1320 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1258) in (let dtb_u_u1321 = (((v_exportedOwnOf dtb_u_u1255) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) (dtb_u_u1256).Driver_dDt_dCheck.f_CheckedPackage_checkedModules)) dtb_u_u1319) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1255)) dtb_u_u1309) dtb_u_u1318) (dtb_u_u1256).Driver_dDt_dCheck.f_CheckedPackage_checkedInherited) dtb_u_u1258) (dtb_u_u1256).Driver_dDt_dCheck.f_CheckedPackage_checkedModules) (dtb_u_u1256).Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1256).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u1255)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1322) -> (let dtb_u_u1323 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiagnostic.v_diagText dtb_u_u1322))) else 0) in (let dtb_u_u1325 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1325))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1327) -> (let dtb_u_u1335 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1247) dtb_u_u1269) in (let dtb_u_u1336 = ((v_missingNamesOf dtb_u_u1321) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1327)) in (let dtb_u_u1337 = ((B_dData_dList.v_filter (fun (dtb_u_u1383 : Driver_dIface.t_ModuleState) -> (Core.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1383)) dtb_u_u1320)))) dtb_u_u1327) in (let dtb_u_u1338 = (Frontend_dPackages_dPkg.v_contextIsTest dtb_u_u1255) in (if (if ((B_dData_dList.v_length dtb_u_u1336) > 0) then (Core.v_not dtb_u_u1338) else false) then (let dtb_u_u1339 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1319)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1321)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1327)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1336)])) else 0) in (let dtb_u_u1341 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1341)) else (let dtb_u_u1350 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u1248) dtb_u_u1337) dtb_u_u1269) in (if (Core.v_not dtb_u_u1350) then (let dtb_u_u1351 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1337)))) else 0) in (let dtb_u_u1353 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1327)) in dtb_u_u1353)) else (let dtb_u_u1362 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u1269) in (let dtb_u_u1370 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect dtb_u_u1246) dtb_u_u1248) dtb_u_u1255) dtb_u_u1319) dtb_u_u1337) dtb_u_u1269) in (let dtb_u_u1378 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1247) dtb_u_u1269) in (let dtb_u_u1379 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1370); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1327)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1319)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1301 - dtb_u_u1281) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1317 - dtb_u_u1301) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1335 - dtb_u_u1317) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1378 - dtb_u_u1335) / 1000)); "ms"])) else 0) in (let dtb_u_u1381 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1327)) in dtb_u_u1381))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1233 "Vunac/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt_dCheck.t_CheckedPackage) (pre : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState Core.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1260 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1260) else (if (Core.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1263 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1263) else (let dtb_u_u1272 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u1273 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1281 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1287 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1289) -> (let dtb_u_u1291 = dtb_u_u1289 in (Obj.repr ((fun dtb_u_u1292 -> dtb_u_u1291))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1293 = (dtb_u_u1287 _u_ueffTok) in (let dtb_u_u1301 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1309 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u1293) _u_ueffTok) in (let dtb_u_u1317 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1318 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1293)) in (let dtb_u_u1319 = ((v_selfModsOf ctx) dtb_u_u1293) in (let dtb_u_u1320 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) clean) in (let dtb_u_u1321 = (((v_exportedOwnOf ctx) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedModules)) dtb_u_u1319) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1309) dtb_u_u1318) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedModules) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1322) -> (let dtb_u_u1323 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiagnostic.v_diagText dtb_u_u1322))) else 0) in (let dtb_u_u1325 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1325))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1327) -> (let dtb_u_u1335 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1336 = ((v_missingNamesOf dtb_u_u1321) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1327)) in (let dtb_u_u1337 = ((B_dData_dList.v_filter (fun (dtb_u_u1383 : Driver_dIface.t_ModuleState) -> (Core.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1383)) dtb_u_u1320)))) dtb_u_u1327) in (let dtb_u_u1338 = (Frontend_dPackages_dPkg.v_contextIsTest ctx) in (if (if ((B_dData_dList.v_length dtb_u_u1336) > 0) then (Core.v_not dtb_u_u1338) else false) then (let dtb_u_u1339 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1319)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1321)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1327)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1336)])) else 0) in (let dtb_u_u1341 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1341)) else (let dtb_u_u1350 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u1337) _u_ueffTok) in (if (Core.v_not dtb_u_u1350) then (let dtb_u_u1351 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1337)))) else 0) in (let dtb_u_u1353 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1327)) in dtb_u_u1353)) else (let dtb_u_u1362 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u1370 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect nFs) nEnv) ctx) dtb_u_u1319) dtb_u_u1337) _u_ueffTok) in (let dtb_u_u1378 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1379 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1370); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1327)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1319)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1301 - dtb_u_u1281) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1317 - dtb_u_u1301) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1335 - dtb_u_u1317) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1378 - dtb_u_u1335) / 1000)); "ms"])) else 0) in (let dtb_u_u1381 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1327)) in dtb_u_u1381))))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1227 "Vunac/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u1384 : string) (dtb_u_u1385 : string) (dtb_u_u1386 : string) (dtb_u_u1387 : string) (dtb_u_u1393 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1394 : Driver_dDt_dCheck.t_CheckedPackage) (dtb_u_u1395 : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1396 : Driver_dIface.t_ModuleState Core.t_List) -> (Obj.repr ((fun dtb_u_u1401 -> (let dtb_u_u1404 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u1386) dtb_u_u1401) in (if (Core.v_not dtb_u_u1404) then (let dtb_u_u1406 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1406) else (((((((((v_writeIfaceShadowGo_u_udirect dtb_u_u1384) dtb_u_u1385) dtb_u_u1386) dtb_u_u1387) dtb_u_u1393) dtb_u_u1394) dtb_u_u1395) dtb_u_u1396) dtb_u_u1401)))))))

# 1227 "Vunac/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt_dCheck.t_CheckedPackage) (pre : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState Core.t_List) _u_ueffTok -> (let dtb_u_u1404 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (Core.v_not dtb_u_u1404) then (let dtb_u_u1406 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1406) else (((((((((v_writeIfaceShadowGo_u_udirect nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean) _u_ueffTok))))

# 285 "Vunac/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u1408 : string) (dtb_u_u1409 : string) (dtb_u_u1410 : string) (dtb_u_u1411 : string) (dtb_u_u1417 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1418 : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1419 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u1420 : (Driver_dSplit.t_SplitFile Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (dtb_u_u1421 : string) -> (match dtb_u_u1420 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1422) -> (match dtb_u_u1422 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1423; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1424 } -> (Obj.repr ((fun dtb_u_u1429 -> (let dtb_u_u1432 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1408) dtb_u_u1409) dtb_u_u1410) dtb_u_u1411) dtb_u_u1417) dtb_u_u1424) dtb_u_u1418) dtb_u_u1419) dtb_u_u1429) in (match dtb_u_u1432 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1433) -> (let dtb_u_u1435 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1433)) in dtb_u_u1435)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1437) -> (let dtb_u_u1445 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u1408) dtb_u_u1410) dtb_u_u1411) dtb_u_u1417) dtb_u_u1421) (Driver_dSplit.v_canonicalTopo dtb_u_u1423)) dtb_u_u1429) in (let dtb_u_u1447 = (match dtb_u_u1445 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1449) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1449))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1450) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1450; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1424).Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1447))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1451) -> (let dtb_u_u1453 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1451)) in (Obj.repr ((fun dtb_u_u1454 -> dtb_u_u1453))))
  | _ -> failwith "DT: impossible branch"
))

# 285 "Vunac/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleState Core.t_List) (mc3 : (Driver_dSplit.t_SplitFile Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1422) -> (match dtb_u_u1422 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1423; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1424 } -> (let dtb_u_u1432 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u1424) mc1) mc2) _u_ueffTok) in (match dtb_u_u1432 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1433) -> (let dtb_u_u1435 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1433)) in dtb_u_u1435)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1437) -> (let dtb_u_u1445 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u1423)) _u_ueffTok) in (let dtb_u_u1447 = (match dtb_u_u1445 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1449) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1449))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1450) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1450; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1424).Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1447))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1451) -> (let dtb_u_u1453 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1451)) in dtb_u_u1453)
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vunac/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u1455 : string) (dtb_u_u1456 : string) (dtb_u_u1457 : string) (dtb_u_u1458 : string) (dtb_u_u1459 : string) (dtb_u_u1466 : t_SplitInputs) (dtb_u_u1467 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1468 : string) (dtb_u_u1469 : bool) (dtb_u_u1470 : string) -> (Obj.repr ((fun dtb_u_u1475 -> (let dtb_u_u1478 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1455) dtb_u_u1457) dtb_u_u1458) dtb_u_u1459) dtb_u_u1467) dtb_u_u1466) dtb_u_u1475) in (let dtb_u_u1486 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1455) dtb_u_u1456) dtb_u_u1457) dtb_u_u1458) dtb_u_u1459) dtb_u_u1467) (dtb_u_u1466).f_SplitInputs_siDepIfaces) dtb_u_u1468) dtb_u_u1469) dtb_u_u1475) in ((((((((((v_publishChecked_u_udirect dtb_u_u1455) dtb_u_u1457) dtb_u_u1458) dtb_u_u1459) dtb_u_u1467) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1466).f_SplitInputs_siClosure))) dtb_u_u1478) dtb_u_u1486) dtb_u_u1470) dtb_u_u1475)))))))

# 274 "Vunac/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1478 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1486 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1478) dtb_u_u1486) outDir) _u_ueffTok))))

# 270 "Vunac/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 270 "Vunac/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((((v_rebuildSplit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok))

# 306 "Vunac/Driver/Compile.vuna"
let v_compilePreparedTestEntry = (fun (dtb_u_u1503 : string) (dtb_u_u1504 : string) (dtb_u_u1505 : string) (dtb_u_u1506 : string) (dtb_u_u1507 : string) (dtb_u_u1514 : t_SplitInputs) (dtb_u_u1515 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1516 : string) (dtb_u_u1517 : string) (dtb_u_u1518 : Driver_dDt_dEval.t_PreparedTestEntry) -> (Obj.repr ((fun dtb_u_u1523 -> (let dtb_u_u1526 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1503) dtb_u_u1505) dtb_u_u1506) dtb_u_u1507) dtb_u_u1515) dtb_u_u1514) dtb_u_u1523) in (let dtb_u_u1534 = (((((v_codegenReuseFor_u_udirect dtb_u_u1503) dtb_u_u1506) dtb_u_u1514) dtb_u_u1517) dtb_u_u1523) in (let dtb_u_u1542 = (((((((((Driver_dDt_dEmit.v_dtSplitPrepared_u_udirect dtb_u_u1503) dtb_u_u1504) dtb_u_u1506) dtb_u_u1507) dtb_u_u1515) dtb_u_u1516) dtb_u_u1518) dtb_u_u1534) dtb_u_u1523) in (match dtb_u_u1542 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1543) -> (let dtb_u_u1545 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1543)) in dtb_u_u1545)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1547) -> (let dtb_u_u1555 = ((((((((((v_publishChecked_u_udirect dtb_u_u1503) dtb_u_u1505) dtb_u_u1506) dtb_u_u1507) dtb_u_u1515) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1514).f_SplitInputs_siClosure))) dtb_u_u1526) (Base_dDiagnostic.C_Check_OkC (dtb_u_u1547))) dtb_u_u1517) dtb_u_u1523) in (match dtb_u_u1555 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1556) -> (let dtb_u_u1558 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1556)) in dtb_u_u1558)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1560) -> (let dtb_u_u1568 = (((((v_saveCodegenReuse_u_udirect dtb_u_u1503) dtb_u_u1507) dtb_u_u1534) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1547)) dtb_u_u1523) in (let dtb_u_u1570 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1560)) in dtb_u_u1570))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 306 "Vunac/Driver/Compile.vuna"
let v_compilePreparedTestEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (pte : Driver_dDt_dEval.t_PreparedTestEntry) _u_ueffTok -> (let dtb_u_u1526 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1534 = (((((v_codegenReuseFor_u_udirect nFs) nEnv) inputs) outDir) _u_ueffTok) in (let dtb_u_u1542 = (((((((((Driver_dDt_dEmit.v_dtSplitPrepared_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) pte) dtb_u_u1534) _u_ueffTok) in (match dtb_u_u1542 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1543) -> (let dtb_u_u1545 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1543)) in dtb_u_u1545)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1547) -> (let dtb_u_u1555 = ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1526) (Base_dDiagnostic.C_Check_OkC (dtb_u_u1547))) outDir) _u_ueffTok) in (match dtb_u_u1555 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1556) -> (let dtb_u_u1558 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1556)) in dtb_u_u1558)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1560) -> (let dtb_u_u1568 = (((((v_saveCodegenReuse_u_udirect nFs) nProcess) dtb_u_u1534) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1547)) _u_ueffTok) in (let dtb_u_u1570 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1560)) in dtb_u_u1570))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 395 "Vunac/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u1572 : string) (dtb_u_u1573 : string) (dtb_u_u1574 : string) (dtb_u_u1575 : string) (dtb_u_u1576 : string) (dtb_u_u1583 : t_SplitInputs) (dtb_u_u1584 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1585 : string) (dtb_u_u1586 : bool) (dtb_u_u1587 : string) -> (Obj.repr ((fun dtb_u_u1592 -> (let dtb_u_u1595 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1572) dtb_u_u1573) dtb_u_u1574) dtb_u_u1575) dtb_u_u1576) dtb_u_u1584) (dtb_u_u1583).f_SplitInputs_siDepIfaces) dtb_u_u1585) dtb_u_u1586) dtb_u_u1592) in (let dtb_u_u1603 = ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect dtb_u_u1572) dtb_u_u1573) dtb_u_u1575) dtb_u_u1576) dtb_u_u1584) dtb_u_u1585) dtb_u_u1586) dtb_u_u1592) in (let dtb_u_u1604 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u1585)) else 0) in (let dtb_u_u1610 = Obj.obj ((let dtb_u_u1613 = ((((v_auditCompare "compile") dtb_u_u1585) (v_splitSignatureOf dtb_u_u1595)) (v_splitSignatureOf dtb_u_u1603)) in (Obj.repr ((fun dtb_u_u1614 -> dtb_u_u1613))))) in (let dtb_u_u1615 = (dtb_u_u1610 dtb_u_u1592) in (match dtb_u_u1615 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1616) -> (let dtb_u_u1618 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1616)) in dtb_u_u1618)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1620) -> ((((((((((v_publishChecked_u_udirect dtb_u_u1572) dtb_u_u1574) dtb_u_u1575) dtb_u_u1576) dtb_u_u1584) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1583).f_SplitInputs_siClosure))) Core.C_List_Nil) dtb_u_u1595) dtb_u_u1587) dtb_u_u1592)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 395 "Vunac/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1595 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u1603 = ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u1604 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u1610 = Obj.obj ((let dtb_u_u1613 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u1595)) (v_splitSignatureOf dtb_u_u1603)) in (Obj.repr ((fun dtb_u_u1614 -> dtb_u_u1613))))) in (let dtb_u_u1615 = (dtb_u_u1610 _u_ueffTok) in (match dtb_u_u1615 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1616) -> (let dtb_u_u1618 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1616)) in dtb_u_u1618)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1620) -> ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) Core.C_List_Nil) dtb_u_u1595) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 239 "Vunac/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u1621 : string) (dtb_u_u1622 : string) (dtb_u_u1623 : string) (dtb_u_u1624 : string) (dtb_u_u1625 : string) (dtb_u_u1632 : t_SplitInputs) (dtb_u_u1633 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1634 : string) (dtb_u_u1635 : bool) (dtb_u_u1636 : string) -> (Obj.repr ((fun dtb_u_u1641 -> (let dtb_u_u1644 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1624) dtb_u_u1641) in (if dtb_u_u1644 then (((((((((((v_auditCompile_u_udirect dtb_u_u1621) dtb_u_u1622) dtb_u_u1623) dtb_u_u1624) dtb_u_u1625) dtb_u_u1632) dtb_u_u1633) dtb_u_u1634) dtb_u_u1635) dtb_u_u1636) dtb_u_u1641) else (((((((((((v_compileToDirNormal_u_udirect dtb_u_u1621) dtb_u_u1622) dtb_u_u1623) dtb_u_u1624) dtb_u_u1625) dtb_u_u1632) dtb_u_u1633) dtb_u_u1634) dtb_u_u1635) dtb_u_u1636) dtb_u_u1641)))))))

# 239 "Vunac/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1644 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1644 then (((((((((((v_auditCompile_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok) else (((((((((((v_compileToDirNormal_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok))))

# 1374 "Vunac/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u1645 : string) (dtb_u_u1646 : string) (dtb_u_u1647 : string) (dtb_u_u1648 : string) (dtb_u_u1654 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1655 : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1656 : Driver_dIface.t_ModuleState Core.t_List) (dtb_u_u1657 : (Base_dDiagnostic.t_Diagnostic Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check Core.t_Eff) -> (Obj.repr ((fun dtb_u_u1662 -> (let dtb_u_u1663 = Obj.obj (dtb_u_u1657) in (let dtb_u_u1665 = (dtb_u_u1663 dtb_u_u1662) in (match dtb_u_u1665 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1666) -> (let dtb_u_u1668 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1666)) in dtb_u_u1668)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1670) -> (let dtb_u_u1678 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1645) dtb_u_u1646) dtb_u_u1647) dtb_u_u1648) dtb_u_u1654) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1670)) dtb_u_u1655) dtb_u_u1656) dtb_u_u1662) in (match dtb_u_u1678 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1679) -> (let dtb_u_u1681 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1679)) in dtb_u_u1681)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1683) -> (let dtb_u_u1685 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1670); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1683 })) in dtb_u_u1685)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1374 "Vunac/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState Core.t_List) (checked : (Base_dDiagnostic.t_Diagnostic Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check Core.t_Eff) _u_ueffTok -> (let dtb_u_u1663 = Obj.obj (checked) in (let dtb_u_u1665 = (dtb_u_u1663 _u_ueffTok) in (match dtb_u_u1665 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1666) -> (let dtb_u_u1668 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1666)) in dtb_u_u1668)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1670) -> (let dtb_u_u1678 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1670)) pre) clean) _u_ueffTok) in (match dtb_u_u1678 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1679) -> (let dtb_u_u1681 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1679)) in dtb_u_u1681)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1683) -> (let dtb_u_u1685 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1670); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1683 })) in dtb_u_u1685)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1368 "Vunac/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiagnostic.t_Diagnostic Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check Core.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) Core.C_List_Nil) checked))

# 1368 "Vunac/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod Core.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiagnostic.t_Diagnostic Core.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check Core.t_Eff) _u_ueffTok -> (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) pre) Core.C_List_Nil) checked) _u_ueffTok))

# 920 "Vunac/Driver/Compile.vuna"
let v_fullCheckTarget = (fun (dtb_u_u1699 : string) (dtb_u_u1700 : string) (dtb_u_u1701 : string) (dtb_u_u1702 : string) (dtb_u_u1708 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1709 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1710 : Driver_dDt_dLoad.t_CheckTarget) -> (let dtb_u_u1711 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun dtb_u_u1716 -> (let dtb_u_u1719 = (((((((v_shadowClosureMods_u_udirect dtb_u_u1699) dtb_u_u1700) dtb_u_u1701) dtb_u_u1702) dtb_u_u1708) dtb_u_u1709) dtb_u_u1716) in ((((((((v_checkAndShadowWith_u_udirect dtb_u_u1699) dtb_u_u1700) dtb_u_u1701) dtb_u_u1702) dtb_u_u1709) dtb_u_u1719) (((((Driver_dDt_dCheck.v_dtCheckTargetParts dtb_u_u1699) dtb_u_u1701) dtb_u_u1702) dtb_u_u1709) dtb_u_u1710)) dtb_u_u1716)))))))

# 920 "Vunac/Driver/Compile.vuna"
let v_fullCheckTarget_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1711 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u1719 = (((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in ((((((((v_checkAndShadowWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1719) (((((Driver_dDt_dCheck.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok))))

# 1388 "Vunac/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u1720 : string) (dtb_u_u1721 : string) (dtb_u_u1722 : string) (dtb_u_u1727 : bool) (dtb_u_u1728 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1729 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (if dtb_u_u1727 then (let dtb_u_u1731 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u1732 -> dtb_u_u1731)))) else (Obj.repr ((fun dtb_u_u1737 -> (let dtb_u_u1740 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1720) dtb_u_u1721) dtb_u_u1722) dtb_u_u1728) dtb_u_u1729) dtb_u_u1737) in (let dtb_u_u1742 = (match dtb_u_u1740 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1744) -> dtb_u_u1744
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1742)))))))

# 1388 "Vunac/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u1731 = Core.C_List_Nil in dtb_u_u1731) else (let dtb_u_u1740 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u1742 = (match dtb_u_u1740 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1744) -> dtb_u_u1744
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1742))))

# 150 "Vunac/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u1745 : string) (dtb_u_u1746 : string) (dtb_u_u1747 : string) (dtb_u_u1748 : string) (dtb_u_u1754 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1755 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1756 : int) (dtb_u_u1757 : bool) (dtb_u_u1758 : t_CheckScopes) (dtb_u_u1759 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1764 -> (let dtb_u_u1767 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1745) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1759)) dtb_u_u1764) in (if dtb_u_u1767 then (let dtb_u_u1768 = (if (dtb_u_u1758).f_CheckScopes_csLib then (Driver_dDt_dLoad.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1759))) else (Driver_dDt_dLoad.C_CheckTarget_TargetEntryNoExports ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1759)))) in (let dtb_u_u1774 = Obj.obj ((if (dtb_u_u1758).f_CheckScopes_csApp then (((((((((v_checkUncachedAt dtb_u_u1745) dtb_u_u1746) dtb_u_u1747) dtb_u_u1748) dtb_u_u1755) dtb_u_u1756) dtb_u_u1757) dtb_u_u1754) dtb_u_u1768) else (let dtb_u_u1777 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in (Obj.repr ((fun dtb_u_u1778 -> dtb_u_u1777)))))) in (let dtb_u_u1779 = (dtb_u_u1774 dtb_u_u1764) in (if (Core.v_not (dtb_u_u1758).f_CheckScopes_csLib) then (let dtb_u_u1781 = (v_dropSecondOk dtb_u_u1779) in dtb_u_u1781) else (let dtb_u_u1783 = ((v_ownLibModuleNames dtb_u_u1755) dtb_u_u1759) in (let dtb_u_u1784 = (let dtb_u_u1812 = dtb_u_u1779 in (match dtb_u_u1812 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1813) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1814) -> (match dtb_u_u1814 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1815; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1816 } -> dtb_u_u1816
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1783) = 0) then (let dtb_u_u1786 = (v_dropSecondOk dtb_u_u1779) in dtb_u_u1786) else (let dtb_u_u1795 = ((v_elabFullRequested_u_udirect dtb_u_u1747) dtb_u_u1764) in (let dtb_u_u1796 = (if (dtb_u_u1758).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1783) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1784)) else false) in (if (if (Core.v_not dtb_u_u1795) then dtb_u_u1796 else false) then (let dtb_u_u1797 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1783)))) else 0) in (let dtb_u_u1799 = (v_dropSecondOk dtb_u_u1779) in dtb_u_u1799)) else (let dtb_u_u1808 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1745) dtb_u_u1746) dtb_u_u1747) dtb_u_u1748) dtb_u_u1755) dtb_u_u1756) dtb_u_u1757) dtb_u_u1754) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1783))) dtb_u_u1764) in (let dtb_u_u1810 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1779)) (v_dropSecondOk dtb_u_u1808)) in dtb_u_u1810)))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1759) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u1758).f_CheckScopes_csLib then (let dtb_u_u1818 = ((((Base_dErrorCatalog_dPackage.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1759) ^ "/vuna.toml")) 1) (Base_dErrorCatalog_dPackage.C_PkgError_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u1759)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u1759)) in dtb_u_u1818) else (let dtb_u_u1821 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1821))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1823) -> (if (Core.v_not (dtb_u_u1758).f_CheckScopes_csLib) then (let dtb_u_u1825 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1825) else (let dtb_u_u1834 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1745) dtb_u_u1746) dtb_u_u1747) dtb_u_u1748) dtb_u_u1755) dtb_u_u1756) dtb_u_u1757) dtb_u_u1754) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1823))) dtb_u_u1764) in (let dtb_u_u1836 = (v_dropSecondOk dtb_u_u1834) in dtb_u_u1836)))
  | _ -> failwith "DT: impossible branch"
)))))))
# 713 "Vunac/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u1838 : string) (dtb_u_u1839 : string) (dtb_u_u1840 : string) (dtb_u_u1841 : string) (dtb_u_u1847 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1848 : int) (dtb_u_u1849 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1850 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match (dtb_u_u1849).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1852 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u1853 -> dtb_u_u1852))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1854) -> (Obj.repr ((fun dtb_u_u1859 -> (let dtb_u_u1862 = (((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u1838) dtb_u_u1839) dtb_u_u1840) dtb_u_u1841) dtb_u_u1847) dtb_u_u1848) dtb_u_u1849) dtb_u_u1850) dtb_u_u1859) in (match dtb_u_u1862 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1863 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1865 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1865))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1867) -> (let dtb_u_u1869 = (B_dData_dMaybe.C_Maybe_Just (((Driver_dBuiltinState.v_withBuiltinIfaces dtb_u_u1849) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1867)))) in dtb_u_u1869)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 777 "Vunac/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u1871 : string) (dtb_u_u1872 : string) (dtb_u_u1873 : string) (dtb_u_u1874 : string) (dtb_u_u1880 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1881 : int) (dtb_u_u1882 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1883 : string) -> (if (dtb_u_u1881 <= 0) then (let dtb_u_u1885 = false in (Obj.repr ((fun dtb_u_u1886 -> dtb_u_u1885)))) else (match ((v_findDepPackage dtb_u_u1883) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1882)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1888 = false in (Obj.repr ((fun dtb_u_u1889 -> dtb_u_u1888))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1890) -> (let dtb_u_u1891 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("dep-build=" ^ dtb_u_u1883)) else 0) in (Obj.repr ((fun dtb_u_u1896 -> (let dtb_u_u1899 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u1896) in (let dtb_u_u1907 = (((((((((((v_checkPackageAt_u_udirect dtb_u_u1871) dtb_u_u1872) dtb_u_u1873) dtb_u_u1874) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1890))) dtb_u_u1880) (dtb_u_u1881 - 1)) false) v_checkScopesLib) dtb_u_u1890) dtb_u_u1896) in (let dtb_u_u1909 = (match dtb_u_u1907 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1911) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1912) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1909)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 795 "Vunac/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u1913 : string) (dtb_u_u1914 : string) (dtb_u_u1915 : string) (dtb_u_u1916 : string) (dtb_u_u1922 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1923 : int) (dtb_u_u1924 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1925 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1926 : string) -> (Obj.repr ((fun dtb_u_u1931 -> (let dtb_u_u1934 = ((((((v_probeRequired_u_udirect dtb_u_u1913) dtb_u_u1915) dtb_u_u1924) dtb_u_u1925) dtb_u_u1926) dtb_u_u1931) in (match dtb_u_u1934 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1935) -> (let dtb_u_u1937 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1935)) in dtb_u_u1937)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1946 = (((((((((v_buildDepEffAt_u_udirect dtb_u_u1913) dtb_u_u1914) dtb_u_u1915) dtb_u_u1916) dtb_u_u1922) dtb_u_u1923) dtb_u_u1924) dtb_u_u1926) dtb_u_u1931) in (if dtb_u_u1946 then ((((((v_probeRequired_u_udirect dtb_u_u1913) dtb_u_u1915) dtb_u_u1924) dtb_u_u1925) dtb_u_u1926) dtb_u_u1931) else (let dtb_u_u1948 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1948)))
  | _ -> failwith "DT: impossible branch"
))))))
# 815 "Vunac/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u1950 : string) (dtb_u_u1951 : string) (dtb_u_u1952 : string) (dtb_u_u1953 : string) (dtb_u_u1959 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1960 : int) (dtb_u_u1961 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1962 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u1963 : string Core.t_List) (dtb_u_u1964 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match dtb_u_u1963 with
  | Core.C_List__x58__x58_ (dtb_u_u1965, dtb_u_u1966) -> (Obj.repr ((fun dtb_u_u1971 -> (let dtb_u_u1974 = ((((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u1950) dtb_u_u1951) dtb_u_u1952) dtb_u_u1953) dtb_u_u1959) dtb_u_u1960) dtb_u_u1961) dtb_u_u1962) dtb_u_u1965) dtb_u_u1971) in (match dtb_u_u1974 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1976 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1976)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1978) -> (((((((((((v_goPkgsAt_u_udirect dtb_u_u1950) dtb_u_u1951) dtb_u_u1952) dtb_u_u1953) dtb_u_u1959) dtb_u_u1960) dtb_u_u1961) dtb_u_u1962) dtb_u_u1966) ((B_dData_dList.v_append dtb_u_u1964) dtb_u_u1978)) dtb_u_u1971)
  | _ -> failwith "DT: impossible branch"
)))))
  | Core.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u1964) then (let dtb_u_u1979 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1981 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u1982 -> dtb_u_u1981))))) else (let dtb_u_u1984 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1964)) in (Obj.repr ((fun dtb_u_u1985 -> dtb_u_u1984)))))
  | _ -> failwith "DT: impossible branch"
))
# 855 "Vunac/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) Core.C_List_Nil)) Core.C_List_Nil))
# 868 "Vunac/Driver/Compile.vuna"
and v_checkUncachedAt = (fun (dtb_u_u1999 : string) (dtb_u_u2000 : string) (dtb_u_u2001 : string) (dtb_u_u2002 : string) (dtb_u_u2008 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u2009 : int) (dtb_u_u2010 : bool) (dtb_u_u2011 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2012 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun dtb_u_u2017 -> (let dtb_u_u2020 = ((v_elabFullRequested_u_udirect dtb_u_u2001) dtb_u_u2017) in (if dtb_u_u2020 then ((((((((v_fullCheckTarget_u_udirect dtb_u_u1999) dtb_u_u2000) dtb_u_u2001) dtb_u_u2002) dtb_u_u2008) dtb_u_u2011) dtb_u_u2012) dtb_u_u2017) else (let dtb_u_u2028 = (((((((v_summaryClosureMods_u_udirect dtb_u_u1999) dtb_u_u2000) dtb_u_u2001) dtb_u_u2002) dtb_u_u2008) dtb_u_u2011) dtb_u_u2017) in (let dtb_u_u2036 = ((v_ifaceAuditRequested_u_udirect dtb_u_u2001) dtb_u_u2017) in (if dtb_u_u2036 then (((((((((((v_auditCheckAt_u_udirect dtb_u_u1999) dtb_u_u2000) dtb_u_u2001) dtb_u_u2002) dtb_u_u2008) dtb_u_u2009) dtb_u_u2010) dtb_u_u2011) dtb_u_u2028) dtb_u_u2012) dtb_u_u2017) else (let dtb_u_u2044 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1999) dtb_u_u2000) dtb_u_u2001) dtb_u_u2002) dtb_u_u2008) dtb_u_u2009) dtb_u_u2010) dtb_u_u2011) dtb_u_u2028) dtb_u_u2012) dtb_u_u2017) in (let dtb_u_u2052 = (((((((v_cleanForWrite_u_udirect dtb_u_u1999) dtb_u_u2001) dtb_u_u2002) dtb_u_u2010) dtb_u_u2011) dtb_u_u2028) dtb_u_u2017) in (((((((((v_checkAndShadowWithClean_u_udirect dtb_u_u1999) dtb_u_u2000) dtb_u_u2001) dtb_u_u2002) dtb_u_u2011) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2028))) dtb_u_u2052) (let dtb_u_u2054 = dtb_u_u2044 in (Obj.repr ((fun dtb_u_u2055 -> dtb_u_u2054))))) dtb_u_u2017))))))))))))
# 888 "Vunac/Driver/Compile.vuna"
and v_summaryCheckPartsAt = (fun (dtb_u_u2056 : string) (dtb_u_u2057 : string) (dtb_u_u2058 : string) (dtb_u_u2059 : string) (dtb_u_u2065 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u2066 : int) (dtb_u_u2067 : bool) (dtb_u_u2068 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2069 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u2070 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun dtb_u_u2075 -> (let dtb_u_u2078 = (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u2056) dtb_u_u2057) dtb_u_u2058) dtb_u_u2059) dtb_u_u2065) dtb_u_u2066) dtb_u_u2068) dtb_u_u2069) dtb_u_u2075) in (match dtb_u_u2078 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2079 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "cache-path=full") else 0) in ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u2056) dtb_u_u2058) dtb_u_u2059) dtb_u_u2068) dtb_u_u2070) dtb_u_u2075))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2080) -> (let dtb_u_u2088 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2056) dtb_u_u2058) dtb_u_u2059) dtb_u_u2068) dtb_u_u2069) dtb_u_u2075) in (match dtb_u_u2088 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2089) -> (let dtb_u_u2090 = (if dtb_u_u2067 then Core.C_List_Nil else dtb_u_u2089) in (let dtb_u_u2091 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2068)))) else 0) in (let dtb_u_u2092 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2090)))) else 0) in ((((((((Driver_dDt_dCheck.v_dtCheckTargetIncrementalParts_u_udirect dtb_u_u2056) dtb_u_u2058) dtb_u_u2059) dtb_u_u2068) dtb_u_u2070) dtb_u_u2080) dtb_u_u2090) dtb_u_u2075))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2093 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2068)))) else 0) in (((((((Driver_dDt_dCheck.v_dtCheckTargetWithIfacesParts_u_udirect dtb_u_u2056) dtb_u_u2058) dtb_u_u2059) dtb_u_u2068) dtb_u_u2070) dtb_u_u2080) dtb_u_u2075))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 930 "Vunac/Driver/Compile.vuna"
and v_auditCheckAt = (fun (dtb_u_u2094 : string) (dtb_u_u2095 : string) (dtb_u_u2096 : string) (dtb_u_u2097 : string) (dtb_u_u2103 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u2104 : int) (dtb_u_u2105 : bool) (dtb_u_u2106 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2107 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u2108 : Driver_dDt_dLoad.t_CheckTarget) -> (let dtb_u_u2109 = (Driver_dDt_dLoad.v_targetSubject dtb_u_u2108) in (let dtb_u_u2110 = (Driver_dDt_dLoad.v_targetSubjectKind dtb_u_u2108) in (let dtb_u_u2111 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u2110; " entry="; dtb_u_u2109])) else 0) in (Obj.repr ((fun dtb_u_u2116 -> (let dtb_u_u2119 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u2094) dtb_u_u2095) dtb_u_u2096) dtb_u_u2097) dtb_u_u2103) dtb_u_u2104) dtb_u_u2105) dtb_u_u2106) dtb_u_u2107) dtb_u_u2108) dtb_u_u2116) in (let dtb_u_u2127 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u2094) dtb_u_u2096) dtb_u_u2097) dtb_u_u2106) dtb_u_u2108) dtb_u_u2116) in (let dtb_u_u2133 = Obj.obj ((let dtb_u_u2136 = ((((v_auditCompare dtb_u_u2110) dtb_u_u2109) (v_checkSignatureOf dtb_u_u2119)) (v_checkSignatureOf dtb_u_u2127)) in (Obj.repr ((fun dtb_u_u2137 -> dtb_u_u2136))))) in (let dtb_u_u2138 = (dtb_u_u2133 dtb_u_u2116) in (match dtb_u_u2138 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2139) -> (let dtb_u_u2141 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2139)) in dtb_u_u2141)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2143) -> (let dtb_u_u2151 = (((((((v_cleanForWrite_u_udirect dtb_u_u2094) dtb_u_u2096) dtb_u_u2097) dtb_u_u2105) dtb_u_u2106) dtb_u_u2107) dtb_u_u2116) in (((((((((v_checkAndShadowWithClean_u_udirect dtb_u_u2094) dtb_u_u2095) dtb_u_u2096) dtb_u_u2097) dtb_u_u2106) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2107))) dtb_u_u2151) (let dtb_u_u2153 = dtb_u_u2119 in (Obj.repr ((fun dtb_u_u2154 -> dtb_u_u2153))))) dtb_u_u2116))
  | _ -> failwith "DT: impossible branch"
))))))))))))
# 150 "Vunac/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1767 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1767 then (let dtb_u_u1768 = (if (scopes).f_CheckScopes_csLib then (Driver_dDt_dLoad.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry pkg))) else (Driver_dDt_dLoad.C_CheckTarget_TargetEntryNoExports ((Frontend_dPackages_dPkg.v_packageEntry pkg)))) in (let dtb_u_u1774 = Obj.obj ((if (scopes).f_CheckScopes_csApp then (((((((((v_checkUncachedAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1768) else (let dtb_u_u1777 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in (Obj.repr ((fun dtb_u_u1778 -> dtb_u_u1777)))))) in (let dtb_u_u1779 = (dtb_u_u1774 _u_ueffTok) in (if (Core.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1781 = (v_dropSecondOk dtb_u_u1779) in dtb_u_u1781) else (let dtb_u_u1783 = ((v_ownLibModuleNames raw) pkg) in (let dtb_u_u1784 = (let dtb_u_u1812 = dtb_u_u1779 in (match dtb_u_u1812 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1813) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1814) -> (match dtb_u_u1814 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1815; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1816 } -> dtb_u_u1816
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1783) = 0) then (let dtb_u_u1786 = (v_dropSecondOk dtb_u_u1779) in dtb_u_u1786) else (let dtb_u_u1795 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1796 = (if (scopes).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1783) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1784)) else false) in (if (if (Core.v_not dtb_u_u1795) then dtb_u_u1796 else false) then (let dtb_u_u1797 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1783)))) else 0) in (let dtb_u_u1799 = (v_dropSecondOk dtb_u_u1779) in dtb_u_u1799)) else (let dtb_u_u1808 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1783))) _u_ueffTok) in (let dtb_u_u1810 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1779)) (v_dropSecondOk dtb_u_u1808)) in dtb_u_u1810)))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (scopes).f_CheckScopes_csLib then (let dtb_u_u1818 = ((((Base_dErrorCatalog_dPackage.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dErrorCatalog_dPackage.C_PkgError_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u1818) else (let dtb_u_u1821 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1821))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1823) -> (if (Core.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1825 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u1825) else (let dtb_u_u1834 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1823))) _u_ueffTok) in (let dtb_u_u1836 = (v_dropSecondOk dtb_u_u1834) in dtb_u_u1836)))
  | _ -> failwith "DT: impossible branch"
))))
# 713 "Vunac/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1852 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1852)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1854) -> (let dtb_u_u1862 = (((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1862 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1863 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1865 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1865))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1867) -> (let dtb_u_u1869 = (B_dData_dMaybe.C_Maybe_Just (((Driver_dBuiltinState.v_withBuiltinIfaces ctx) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1867)))) in dtb_u_u1869)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 777 "Vunac/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1885 = false in dtb_u_u1885) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1888 = false in dtb_u_u1888)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1890) -> (let dtb_u_u1891 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u1899 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u1907 = (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1890))) raw) (fuel - 1)) false) v_checkScopesLib) dtb_u_u1890) _u_ueffTok) in (let dtb_u_u1909 = (match dtb_u_u1907 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1911) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1912) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1909))))
  | _ -> failwith "DT: impossible branch"
)))
# 795 "Vunac/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1934 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u1934 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1935) -> (let dtb_u_u1937 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1935)) in dtb_u_u1937)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1946 = (((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u1946 then ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) else (let dtb_u_u1948 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1948)))
  | _ -> failwith "DT: impossible branch"
)))
# 815 "Vunac/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (mc1 : int) (mc2 : Frontend_dPackages_dPkg.t_PackageContext) (mc3 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (mc4 : string Core.t_List) (mc5 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 Core.t_List) _u_ueffTok -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb_u_u1965, dtb_u_u1966) -> (let dtb_u_u1974 = ((((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1965) _u_ueffTok) in (match dtb_u_u1974 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1976 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1976)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1978) -> (((((((((((v_goPkgsAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1966) ((B_dData_dList.v_append mc5) dtb_u_u1978)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (if (v_duplicatePairNames mc5) then (let dtb_u_u1979 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1981 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1981)) else (let dtb_u_u1984 = (B_dData_dMaybe.C_Maybe_Just (mc5)) in dtb_u_u1984))
  | _ -> failwith "DT: impossible branch"
))
# 855 "Vunac/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (((((((((((v_goPkgsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) Core.C_List_Nil)) Core.C_List_Nil) _u_ueffTok))
# 868 "Vunac/Driver/Compile.vuna"
and v_checkUncachedAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2020 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2020 then ((((((((v_fullCheckTarget_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) target) _u_ueffTok) else (let dtb_u_u2028 = (((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u2036 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2036 then (((((((((((v_auditCheckAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u2028) target) _u_ueffTok) else (let dtb_u_u2044 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u2028) target) _u_ueffTok) in (let dtb_u_u2052 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u2028) _u_ueffTok) in (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2028))) dtb_u_u2052) (let dtb_u_u2054 = dtb_u_u2044 in (Obj.repr ((fun dtb_u_u2055 -> dtb_u_u2054))))) _u_ueffTok)))))))))
# 888 "Vunac/Driver/Compile.vuna"
and v_summaryCheckPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2078 = (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u2078 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2079 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") "cache-path=full") else 0) in ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2080) -> (let dtb_u_u2088 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u2088 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2089) -> (let dtb_u_u2090 = (if wantWarnings then Core.C_List_Nil else dtb_u_u2089) in (let dtb_u_u2091 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u2092 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2090)))) else 0) in ((((((((Driver_dDt_dCheck.v_dtCheckTargetIncrementalParts_u_udirect nFs) nEnv) nProcess) ctx) target) dtb_u_u2080) dtb_u_u2090) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2093 = (if ((dtp_log_on 3) "Vunac.Driver.Compile") then (((dtp_log_emit 3) "Vunac.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (((((((Driver_dDt_dCheck.v_dtCheckTargetWithIfacesParts_u_udirect nFs) nEnv) nProcess) ctx) target) dtb_u_u2080) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 930 "Vunac/Driver/Compile.vuna"
and v_auditCheckAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Core.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2109 = (Driver_dDt_dLoad.v_targetSubject target) in (let dtb_u_u2110 = (Driver_dDt_dLoad.v_targetSubjectKind target) in (let dtb_u_u2111 = (if ((dtp_log_on 2) "Vunac.Driver.Compile") then (((dtp_log_emit 2) "Vunac.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u2110; " entry="; dtb_u_u2109])) else 0) in (let dtb_u_u2119 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) mods) target) _u_ueffTok) in (let dtb_u_u2127 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok) in (let dtb_u_u2133 = Obj.obj ((let dtb_u_u2136 = ((((v_auditCompare dtb_u_u2110) dtb_u_u2109) (v_checkSignatureOf dtb_u_u2119)) (v_checkSignatureOf dtb_u_u2127)) in (Obj.repr ((fun dtb_u_u2137 -> dtb_u_u2136))))) in (let dtb_u_u2138 = (dtb_u_u2133 _u_ueffTok) in (match dtb_u_u2138 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2139) -> (let dtb_u_u2141 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2139)) in dtb_u_u2141)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2143) -> (let dtb_u_u2151 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u2151) (let dtb_u_u2153 = dtb_u_u2119 in (Obj.repr ((fun dtb_u_u2154 -> dtb_u_u2153))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 109 "Vunac/Driver/Compile.vuna"
let v_checkPackage = (fun (dtb_u_u2155 : string) (dtb_u_u2156 : string) (dtb_u_u2157 : string) (dtb_u_u2158 : string) (dtb_u_u2164 : bool) (dtb_u_u2165 : bool) (dtb_u_u2166 : t_CheckScopes) (dtb_u_u2167 : Frontend_dPackages_dPkg.t_Package) -> (if (Core.v_not (v_checkScopesAnyPackage dtb_u_u2166)) then (let dtb_u_u2169 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u2170 -> dtb_u_u2169)))) else (Obj.repr ((fun dtb_u_u2175 -> (let dtb_u_u2178 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u2155) dtb_u_u2157) dtb_u_u2167) dtb_u_u2175) in (match dtb_u_u2178 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2179) -> (let dtb_u_u2181 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2179)) in dtb_u_u2181)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2183) -> (let dtb_u_u2184 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u2164) dtb_u_u2183) in (let dtb_u_u2192 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u2155) dtb_u_u2156) dtb_u_u2157) dtb_u_u2158) dtb_u_u2184) dtb_u_u2175) in (((((((((((v_checkPackageAt_u_udirect dtb_u_u2155) dtb_u_u2156) dtb_u_u2157) dtb_u_u2158) dtb_u_u2184) dtb_u_u2192) 64) dtb_u_u2165) dtb_u_u2166) dtb_u_u2167) dtb_u_u2175)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 109 "Vunac/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (release : bool) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (if (Core.v_not (v_checkScopesAnyPackage scopes)) then (let dtb_u_u2169 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u2169) else (let dtb_u_u2178 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u2178 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2179) -> (let dtb_u_u2181 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2179)) in dtb_u_u2181)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2183) -> (let dtb_u_u2184 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u2183) in (let dtb_u_u2192 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2184) _u_ueffTok) in (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2184) dtb_u_u2192) 64) wantWarnings) scopes) pkg) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
))))

# 707 "Vunac/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun (dtb_u_u2193 : string) (dtb_u_u2194 : string) (dtb_u_u2195 : string) (dtb_u_u2196 : string) (dtb_u_u2202 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2203 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (Obj.repr ((fun dtb_u_u2208 -> (let dtb_u_u2211 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u2193) dtb_u_u2194) dtb_u_u2195) dtb_u_u2196) dtb_u_u2202) dtb_u_u2208) in (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u2193) dtb_u_u2194) dtb_u_u2195) dtb_u_u2196) dtb_u_u2211) 64) dtb_u_u2202) dtb_u_u2203) dtb_u_u2208))))))

# 707 "Vunac/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (let dtb_u_u2211 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2211) 64) ctx) mods) _u_ueffTok)))

# 1406 "Vunac/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u2212 : string) (dtb_u_u2213 : string) (dtb_u_u2214 : string) (dtb_u_u2215 : string) (dtb_u_u2221 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun dtb_u_u2226 -> (let dtb_u_u2229 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2212) dtb_u_u2213) dtb_u_u2214) dtb_u_u2215) dtb_u_u2221) dtb_u_u2226) in (let dtb_u_u2237 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u2212) dtb_u_u2213) dtb_u_u2214) dtb_u_u2215) dtb_u_u2221) dtb_u_u2229) dtb_u_u2226) in (let dtb_u_u2239 = { f_SplitInputs_siClosure = dtb_u_u2229; f_SplitInputs_siDepIfaces = dtb_u_u2237 } in dtb_u_u2239)))))))

# 1406 "Vunac/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2229 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2237 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2229) _u_ueffTok) in (let dtb_u_u2239 = { f_SplitInputs_siClosure = dtb_u_u2229; f_SplitInputs_siDepIfaces = dtb_u_u2237 } in dtb_u_u2239))))

# 231 "Vunac/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u2241 : string) (dtb_u_u2242 : string) (dtb_u_u2243 : string) (dtb_u_u2244 : string) (dtb_u_u2245 : string) (dtb_u_u2252 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2253 : string) (dtb_u_u2254 : bool) (dtb_u_u2255 : string) -> (Obj.repr ((fun dtb_u_u2260 -> (let dtb_u_u2263 = ((((((v_splitInputsOf_u_udirect dtb_u_u2241) dtb_u_u2243) dtb_u_u2244) dtb_u_u2245) dtb_u_u2252) dtb_u_u2260) in (((((((((((v_compileToDirGiven_u_udirect dtb_u_u2241) dtb_u_u2242) dtb_u_u2243) dtb_u_u2244) dtb_u_u2245) dtb_u_u2263) dtb_u_u2252) dtb_u_u2253) dtb_u_u2254) dtb_u_u2255) dtb_u_u2260))))))

# 231 "Vunac/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2263 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((((((((v_compileToDirGiven_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2263) ctx) entry) printResult) outDir) _u_ueffTok)))

# 73 "Vunac/Driver/Compile.vuna"
let v_csLib = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__358; f_CheckScopes_csApp = dtb__359; f_CheckScopes_csTests = dtb__360 } -> dtb__358
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vunac/Driver/Compile.vuna"
let v_csApp = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__361; f_CheckScopes_csApp = dtb__362; f_CheckScopes_csTests = dtb__363 } -> dtb__362
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vunac/Driver/Compile.vuna"
let v_csTests = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__364; f_CheckScopes_csApp = dtb__365; f_CheckScopes_csTests = dtb__366 } -> dtb__366
  | _ -> failwith "DT: impossible branch"
))

# 1402 "Vunac/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__367; f_SplitInputs_siDepIfaces = dtb__368 } -> dtb__367
  | _ -> failwith "DT: impossible branch"
))

# 1403 "Vunac/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__369; f_SplitInputs_siDepIfaces = dtb__370 } -> dtb__370
  | _ -> failwith "DT: impossible branch"
))
