open Vuna_runtime
type t_CheckScopes = { f_CheckScopes_csLib : bool; f_CheckScopes_csApp : bool; f_CheckScopes_csTests : bool }
and t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe }

# 79 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesLib = { f_CheckScopes_csLib = true; f_CheckScopes_csApp = false; f_CheckScopes_csTests = false }

# 83 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesApp = { f_CheckScopes_csLib = false; f_CheckScopes_csApp = true; f_CheckScopes_csTests = false }

# 87 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesTests = { f_CheckScopes_csLib = false; f_CheckScopes_csApp = false; f_CheckScopes_csTests = true }

# 91 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesLibApp = { f_CheckScopes_csLib = true; f_CheckScopes_csApp = true; f_CheckScopes_csTests = false }

# 95 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesAll = { f_CheckScopes_csLib = true; f_CheckScopes_csApp = true; f_CheckScopes_csTests = true }

# 98 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesMerge = (fun (a : t_CheckScopes) (b : t_CheckScopes) -> { f_CheckScopes_csLib = (if (a).f_CheckScopes_csLib then true else (b).f_CheckScopes_csLib); f_CheckScopes_csApp = (if (a).f_CheckScopes_csApp then true else (b).f_CheckScopes_csApp); f_CheckScopes_csTests = (if (a).f_CheckScopes_csTests then true else (b).f_CheckScopes_csTests) })

# 102 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesAnyPackage = (fun (s : t_CheckScopes) -> (if (s).f_CheckScopes_csLib then true else (s).f_CheckScopes_csApp))

# 128 "Vuna/Compiler/Driver/Compile.vuna"
let v_isOwnLibMod = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (m : Loader_dClosureGraph.t_ClosureMod) -> (if ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_packageName pkg)) then ((B_dData_dString.v_startsWith ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib/")) (m).Loader_dClosureGraph.f_ClosureMod_cmPath) else false))

# 131 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownLibModuleNames = (fun (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (pkg : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> dtb__0
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Loader_dClosureGraph.v_cmName) ((B_dData_dList.v_filter (v_isOwnLibMod pkg)) raw))
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Compiler/Driver/Compile.vuna"
let v_combineCheckResults = (fun (mc0 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List Base_dDiagnostic.t_Check) (mc1 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List Base_dDiagnostic.t_Check) -> (match mc0 with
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

# 146 "Vuna/Compiler/Driver/Compile.vuna"
let v_dropSecondOk = (fun mc0 -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__7) -> (Base_dDiagnostic.C_Check_ErrC (dtb__7))
  | Base_dDiagnostic.C_Check_OkC (dtb__8) -> (match dtb__8 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__9; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__10 } -> (Base_dDiagnostic.C_Check_OkC (dtb__9))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ensureDirPathFuel = (fun (dtb_u_u23 : string) (dtb_u_u24 : string) (dtb_u_u28 : int) (dtb_u_u29 : string) -> (if (dtb_u_u28 <= 0) then (let dtb_u_u31 = 0 in (Obj.repr ((fun (dtb_u_u32 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u31)))) else (if (if (if (dtb_u_u29 = "") then true else (dtb_u_u29 = ".")) then true else (dtb_u_u29 = "/")) then (let dtb_u_u34 = 0 in (Obj.repr ((fun (dtb_u_u35 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u34)))) else (Obj.repr ((fun (dtb_u_u40 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u43 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u23) dtb_u_u29) dtb_u_u40) in (if dtb_u_u43 then (let dtb_u_u45 = 0 in dtb_u_u45) else (let dtb_u_u54 = (((((v_ensureDirPathFuel_u_udirect dtb_u_u23) dtb_u_u24) (dtb_u_u28 - 1)) (Base_dLoc.v_parentOfPath dtb_u_u29)) dtb_u_u40) in (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u23) dtb_u_u29) dtb_u_u40))))))))))
# 210 "Vuna/Compiler/Driver/Compile.vuna"
and v_ensureDirPathFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u31 = 0 in dtb_u_u31) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u34 = 0 in dtb_u_u34) else (let dtb_u_u43 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u43 then (let dtb_u_u45 = 0 in dtb_u_u45) else (let dtb_u_u54 = (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) (fuel - 1)) (Base_dLoc.v_parentOfPath path)) _u_ueffTok) in (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) path) _u_ueffTok)))))))

# 207 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_ensureDirPathFuel nFs) nProcess) 256) path))

# 207 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) 256) path) _u_ueffTok))

# 249 "Vuna/Compiler/Driver/Compile.vuna"
let v_modHashPair = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (m).Loader_dClosureGraph.f_ClosureMod_cmAddr })

# 262 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt_dEmit.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> ((((((((Driver_dDt_dEmit.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__15)
  | _ -> failwith "DT: impossible branch"
))

# 262 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u77) -> (((((((((Driver_dDt_dEmit.v_dtSplitProjectWithIfaces_u_udirect nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u77) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 340 "Vuna/Compiler/Driver/Compile.vuna"
let v_codegenReuseKey = (fun (tag : string) (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (Loader_dContentAddress.v_hashHex (String.concat "" ["codegen-reuse 1|"; tag; "|"; (m).Loader_dClosureGraph.f_ClosureMod_cmAddr])) })

# 327 "Vuna/Compiler/Driver/Compile.vuna"
let v_codegenReuseFor = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u85 : t_SplitInputs) (dtb_u_u86 : string) -> (Obj.repr ((fun (dtb_u_u91 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u94 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u81) "VUNA_CODEGEN_REUSE") dtb_u_u91) in (if (dtb_u_u94 = "0") then (let dtb_u_u96 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u96) else (let dtb_u_u105 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect dtb_u_u80) dtb_u_u81) dtb_u_u91) in (let dtb_u_u106 = ((B_dData_dList.v_map (v_codegenReuseKey dtb_u_u105)) (dtb_u_u85).f_SplitInputs_siClosure) in (let dtb_u_u108 = (B_dData_dMaybe.C_Maybe_Just ({ Driver_dSplit.f_SplitReuse_srDir = dtb_u_u86; Driver_dSplit.f_SplitReuse_srKeys = dtb_u_u106 })) in dtb_u_u108)))))))))

# 327 "Vuna/Compiler/Driver/Compile.vuna"
let v_codegenReuseFor_u_udirect = (fun (nFs : string) (nEnv : string) (inputs : t_SplitInputs) (outDir : string) _u_ueffTok -> (let dtb_u_u94 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CODEGEN_REUSE") _u_ueffTok) in (if (dtb_u_u94 = "0") then (let dtb_u_u96 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u96) else (let dtb_u_u105 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u106 = ((B_dData_dList.v_map (v_codegenReuseKey dtb_u_u105)) (inputs).f_SplitInputs_siClosure) in (let dtb_u_u108 = (B_dData_dMaybe.C_Maybe_Just ({ Driver_dSplit.f_SplitReuse_srDir = outDir; Driver_dSplit.f_SplitReuse_srKeys = dtb_u_u106 })) in dtb_u_u108))))))

# 377 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findSplitByUnit = (fun (mc0 : string) (mc1 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((Driver_dSplit.v_splitUnitOfFile dtb__20) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__20)) else ((v_findSplitByUnit mc0) dtb__21))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_saveCodegenReuseGo = (fun (dtb_u_u114 : string) (dtb_u_u117 : Driver_dSplit.t_SplitReuse) (dtb_u_u118 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) (dtb_u_u119 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match dtb_u_u119 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u120, dtb_u_u121) -> (match dtb_u_u120 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u123 } -> (let dtb_u_u124 = (Driver_dSplitGen.v_splitUnitOfModule dtb_u_u122) in (let dtb_u_u125 = (String.concat "" [(dtb_u_u117).Driver_dSplit.f_SplitReuse_srDir; "/.codegen-reuse/"; dtb_u_u124; ".meta"]) in (match ((v_findSplitByUnit dtb_u_u124) dtb_u_u118) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_saveCodegenReuseGo dtb_u_u114) dtb_u_u117) dtb_u_u118) dtb_u_u121)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u126) -> (let dtb_u_u127 = (String.concat "" [dtb_u_u123; "\n"; (Driver_dSplit.v_splitName dtb_u_u126); "\n"; (Driver_dSplit.v_splitPath dtb_u_u126); "\n"; ((B_dData_dString.v_join " ") (Driver_dSplit.v_splitDeps dtb_u_u126)); "\n"]) in (Obj.repr ((fun (dtb_u_u132 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u135 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u114) dtb_u_u125) dtb_u_u132) in (let dtb_u_u141 = Obj.obj ((if dtb_u_u135 then (((fun dtb_u_u145 dtb_u_u146 -> (Obj.repr ((fun (dtb_u_u147 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u148 = Obj.obj (dtb_u_u146) in (dtb_u_u145 (dtb_u_u148 dtb_u_u147))))))) (fun (dtb_u_u149 : string) -> (dtb_u_u149 = dtb_u_u127))) ((B_dEffect_dFs.v_fsReadFile dtb_u_u114) dtb_u_u125)) else (let dtb_u_u151 = false in (Obj.repr ((fun (dtb_u_u152 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u151)))))) in (let dtb_u_u153 = (dtb_u_u141 dtb_u_u132) in (let dtb_u_u159 = Obj.obj ((if dtb_u_u153 then (let dtb_u_u162 = B_dData_dUnit.C_Unit_MkUnit in (Obj.repr ((fun (dtb_u_u163 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u162)))) else (Obj.repr ((fun (dtb_u_u168 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u171 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u114) dtb_u_u125) dtb_u_u127) dtb_u_u168) in (let dtb_u_u173 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u173))))))) in (let dtb_u_u175 = (dtb_u_u159 dtb_u_u132) in (((((v_saveCodegenReuseGo_u_udirect dtb_u_u114) dtb_u_u117) dtb_u_u118) dtb_u_u121) dtb_u_u132))))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u177 = B_dData_dUnit.C_Unit_MkUnit in (Obj.repr ((fun (dtb_u_u178 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u177))))
  | _ -> failwith "DT: impossible branch"
))
# 352 "Vuna/Compiler/Driver/Compile.vuna"
and v_saveCodegenReuseGo_u_udirect = (fun (nFs : string) (mc0 : Driver_dSplit.t_SplitReuse) (mc1 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u120, dtb_u_u121) -> (match dtb_u_u120 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u123 } -> (let dtb_u_u124 = (Driver_dSplitGen.v_splitUnitOfModule dtb_u_u122) in (let dtb_u_u125 = (String.concat "" [(mc0).Driver_dSplit.f_SplitReuse_srDir; "/.codegen-reuse/"; dtb_u_u124; ".meta"]) in (match ((v_findSplitByUnit dtb_u_u124) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_saveCodegenReuseGo_u_udirect nFs) mc0) mc1) dtb_u_u121) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u126) -> (let dtb_u_u127 = (String.concat "" [dtb_u_u123; "\n"; (Driver_dSplit.v_splitName dtb_u_u126); "\n"; (Driver_dSplit.v_splitPath dtb_u_u126); "\n"; ((B_dData_dString.v_join " ") (Driver_dSplit.v_splitDeps dtb_u_u126)); "\n"]) in (let dtb_u_u135 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u125) _u_ueffTok) in (let dtb_u_u141 = Obj.obj ((if dtb_u_u135 then (((fun dtb_u_u145 dtb_u_u146 -> (Obj.repr ((fun (dtb_u_u147 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u148 = Obj.obj (dtb_u_u146) in (dtb_u_u145 (dtb_u_u148 dtb_u_u147))))))) (fun (dtb_u_u149 : string) -> (dtb_u_u149 = dtb_u_u127))) ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u125)) else (let dtb_u_u151 = false in (Obj.repr ((fun (dtb_u_u152 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u151)))))) in (let dtb_u_u153 = (dtb_u_u141 _u_ueffTok) in (let dtb_u_u159 = Obj.obj ((if dtb_u_u153 then (let dtb_u_u162 = B_dData_dUnit.C_Unit_MkUnit in (Obj.repr ((fun (dtb_u_u163 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u162)))) else (Obj.repr ((fun (dtb_u_u168 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u171 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u125) dtb_u_u127) dtb_u_u168) in (let dtb_u_u173 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u173))))))) in (let dtb_u_u175 = (dtb_u_u159 _u_ueffTok) in (((((v_saveCodegenReuseGo_u_udirect nFs) mc0) mc1) dtb_u_u121) _u_ueffTok)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u177 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u177)
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Driver/Compile.vuna"
let v_saveCodegenReuse = (fun (dtb_u_u179 : string) (dtb_u_u180 : string) (dtb_u_u184 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) (dtb_u_u185 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (match dtb_u_u184 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u186) -> (Obj.repr ((fun (dtb_u_u191 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u194 = ((((v_ensureDirPath_u_udirect dtb_u_u179) dtb_u_u180) ((dtb_u_u186).Driver_dSplit.f_SplitReuse_srDir ^ "/.codegen-reuse")) dtb_u_u191) in (let dtb_u_u202 = (((((v_saveCodegenReuseGo_u_udirect dtb_u_u179) dtb_u_u186) dtb_u_u185) (dtb_u_u186).Driver_dSplit.f_SplitReuse_srKeys) dtb_u_u191) in (let dtb_u_u204 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u204))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u207 = B_dData_dUnit.C_Unit_MkUnit in (Obj.repr ((fun (dtb_u_u208 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u207))))
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Driver/Compile.vuna"
let v_saveCodegenReuse_u_udirect = (fun (nFs : string) (nProcess : string) (mc0 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) (mc1 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u186) -> (let dtb_u_u194 = ((((v_ensureDirPath_u_udirect nFs) nProcess) ((dtb_u_u186).Driver_dSplit.f_SplitReuse_srDir ^ "/.codegen-reuse")) _u_ueffTok) in (let dtb_u_u202 = (((((v_saveCodegenReuseGo_u_udirect nFs) dtb_u_u186) mc1) (dtb_u_u186).Driver_dSplit.f_SplitReuse_srKeys) _u_ueffTok) in (let dtb_u_u204 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u204)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u207 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u207)
  | _ -> failwith "DT: impossible branch"
))

# 411 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u209 : string) (dtb_u_u212 : string) (dtb_u_u213 : string) -> (Obj.repr ((fun (dtb_u_u218 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u221 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u218) in (if dtb_u_u221 then (let dtb_u_u229 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u218) in (if (dtb_u_u229 = dtb_u_u213) then (let dtb_u_u231 = 0 in dtb_u_u231) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u213) dtb_u_u218))) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u213) dtb_u_u218)))))))

# 411 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u221 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u221 then (let dtb_u_u229 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u229 = content) then (let dtb_u_u231 = 0 in dtb_u_u231) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) path) content) _u_ueffTok))) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) path) content) _u_ueffTok))))

# 451 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u233 : string) (dtb_u_u234 : string) (dtb_u_u238 : string) (dtb_u_u239 : string) -> (let dtb_u_u240 = (dtb_u_u238 ^ "/ffi") in (Obj.repr ((fun (dtb_u_u245 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u248 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u233) dtb_u_u240) dtb_u_u245) in (let dtb_u_u254 = Obj.obj ((if dtb_u_u248 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u233) dtb_u_u240) else (let dtb_u_u257 = false in (Obj.repr ((fun (dtb_u_u258 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u257)))))) in (let dtb_u_u259 = (dtb_u_u254 dtb_u_u245) in (if (if dtb_u_u248 then dtb_u_u259 else false) then (let dtb_u_u267 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u233) dtb_u_u240) dtb_u_u245) in (let dtb_u_u268 = ((B_dData_dList.v_filter (fun (dtb_u_u298 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u298))) dtb_u_u267) in (let dtb_u_u276 = ((((v_ensureDirPath_u_udirect dtb_u_u233) dtb_u_u234) (dtb_u_u239 ^ "/ffi")) dtb_u_u245) in (let dtb_u_u293 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u284 : string) -> (Obj.repr ((fun (dtb_u_u289 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u292 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u233) (String.concat "" [dtb_u_u240; "/"; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u284))])) dtb_u_u289) in ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u233) (String.concat "" [dtb_u_u239; "/ffi/"; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u284))])) dtb_u_u292) dtb_u_u289))))))) dtb_u_u268) dtb_u_u245) in (let dtb_u_u295 = ((B_dData_dList.v_map (fun (dtb_u_u297 : string) -> ("ffi/" ^ ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u297))))) dtb_u_u268) in dtb_u_u295))))) else (let dtb_u_u300 = B_dData_dList.C_List_Nil in dtb_u_u300))))))))))

# 451 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u240 = (ctxDir ^ "/ffi") in (let dtb_u_u248 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u240) _u_ueffTok) in (let dtb_u_u254 = Obj.obj ((if dtb_u_u248 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u240) else (let dtb_u_u257 = false in (Obj.repr ((fun (dtb_u_u258 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u257)))))) in (let dtb_u_u259 = (dtb_u_u254 _u_ueffTok) in (if (if dtb_u_u248 then dtb_u_u259 else false) then (let dtb_u_u267 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u240) _u_ueffTok) in (let dtb_u_u268 = ((B_dData_dList.v_filter (fun (dtb_u_u298 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u298))) dtb_u_u267) in (let dtb_u_u276 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u293 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u284 : string) -> (Obj.repr ((fun (dtb_u_u289 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u292 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u240; "/"; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u284))])) dtb_u_u289) in ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (String.concat "" [outDir; "/ffi/"; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u284))])) dtb_u_u292) dtb_u_u289))))))) dtb_u_u268) _u_ueffTok) in (let dtb_u_u295 = ((B_dData_dList.v_map (fun (dtb_u_u297 : string) -> ("ffi/" ^ ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u297))))) dtb_u_u268) in dtb_u_u295))))) else (let dtb_u_u300 = B_dData_dList.C_List_Nil in dtb_u_u300)))))))

# 424 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u302 : string) (dtb_u_u303 : string) (dtb_u_u304 : string) (dtb_u_u309 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u310 : string) (dtb_u_u311 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u316 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u319 = ((((v_ensureDirPath_u_udirect dtb_u_u302) dtb_u_u304) dtb_u_u310) dtb_u_u316) in (let dtb_u_u327 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect dtb_u_u302) dtb_u_u303) dtb_u_u304) dtb_u_u309) dtb_u_u316) in (let dtb_u_u335 = ((((v_writeFileIfChanged_u_udirect dtb_u_u302) (String.concat "" [dtb_u_u310; "/"; Loader_dCompilerId.v_buildIdFileName])) (dtb_u_u327 ^ "\n")) dtb_u_u316) in (let dtb_u_u336 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u344 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u302) dtb_u_u310) dtb_u_u311) dtb_u_u316) in (match dtb_u_u344 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u345) -> (let dtb_u_u347 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u345)) in dtb_u_u347)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u349) -> (let dtb_u_u350 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u351 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u359 = (((((v_copyFfiFiles_u_udirect dtb_u_u302) dtb_u_u304) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u309)) dtb_u_u310) dtb_u_u316) in (let dtb_u_u367 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u302) (dtb_u_u310 ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u311) dtb_u_u359)) dtb_u_u316) in (let dtb_u_u368 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u370 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u349)) in dtb_u_u370))))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 424 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u319 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u327 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u335 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dCompilerId.v_buildIdFileName])) (dtb_u_u327 ^ "\n")) _u_ueffTok) in (let dtb_u_u336 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u344 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u344 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u345) -> (let dtb_u_u347 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u345)) in dtb_u_u347)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u349) -> (let dtb_u_u350 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u351 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u359 = (((((v_copyFfiFiles_u_udirect nFs) nProcess) (Frontend_dPackages_dPkg.v_contextDir ctx)) outDir) _u_ueffTok) in (let dtb_u_u367 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dSplit.v_buildScript files) dtb_u_u359)) _u_ueffTok) in (let dtb_u_u368 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u370 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u349)) in dtb_u_u370))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 479 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u372 : string) (dtb_u_u375 : string) (dtb_u_u376 : string) (dtb_u_u377 : string) -> (Obj.repr ((fun (dtb_u_u382 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u385 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u372) dtb_u_u375) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (dtb_u_u376, B_dData_dList.C_List_Nil))))))) dtb_u_u382) in (let dtb_u_u387 = (if (dtb_u_u385 = 0) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["build: "; dtb_u_u377; ": sh build.sh "; dtb_u_u376; " failed in "; dtb_u_u375; " (exit "; (string_of_int dtb_u_u385); ")"]))) in dtb_u_u387))))))

# 479 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u385 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dir) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", (B_dData_dList.C_List__x58__x58_ (out, B_dData_dList.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u387 = (if (dtb_u_u385 = 0) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u385); ")"]))) in dtb_u_u387)))

# 491 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dContentAddress.v_addrOf (B_dData_dList.C_List__x58__x58_ ("pkg", (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))))))

# 511 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextImplicitPrelude = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb__73)
  | _ -> failwith "DT: impossible branch"
))

# 517 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgPreludePair = (fun (entry : Loader_dClosureGraph.t_ClosurePkg) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (entry).Loader_dClosureGraph.f_ClosurePkg_peName; B_dData_dTuple.f_Tuple2_t2_u1 = (entry).Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude })

# 525 "Vuna/Compiler/Driver/Compile.vuna"
let v_appendPrelude = (fun (preludeByPkg : (string, bool) B_dContainer_dHashMap.t_HashMap) (hasPrelude : bool) (m : Loader_dClosureGraph.t_ClosureMod) -> (let enabled = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (m).Loader_dClosureGraph.f_ClosureMod_cmPkg) preludeByPkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> dtb__74
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if (if (if (if hasPrelude then enabled else false) then ((m).Loader_dClosureGraph.f_ClosureMod_cmName <> "Prelude") else false) then (B_dData_dBool.v_not ((B_dData_dList.v_memName "Prelude") (m).Loader_dClosureGraph.f_ClosureMod_cmImports)) else false) then { Loader_dClosureGraph.f_ClosureMod_cmPkg = (m).Loader_dClosureGraph.f_ClosureMod_cmPkg; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgEnv; Loader_dClosureGraph.f_ClosureMod_cmName = (m).Loader_dClosureGraph.f_ClosureMod_cmName; Loader_dClosureGraph.f_ClosureMod_cmPath = (m).Loader_dClosureGraph.f_ClosureMod_cmPath; Loader_dClosureGraph.f_ClosureMod_cmSrc = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Loader_dClosureGraph.f_ClosureMod_cmKey = (m).Loader_dClosureGraph.f_ClosureMod_cmKey; Loader_dClosureGraph.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosureGraph.f_ClosureMod_cmImports) (B_dData_dList.C_List__x58__x58_ ("Prelude", B_dData_dList.C_List_Nil))); Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } else m)))

# 546 "Vuna/Compiler/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 549 "Vuna/Compiler/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 561 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__75) -> dtb__75
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Driver_dCompile_dIfaceStore.v_modNameOf m); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" [(m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosureGraph.f_ClosureMod_cmSrc]) })

# 568 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 575 "Vuna/Compiler/Driver/Compile.vuna"
let v_stateKeyOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosureGraph.t_ClosureMod) -> (Loader_dContentAddress.v_addrOf ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("module-state", (B_dData_dList.C_List__x58__x58_ (Driver_dCompile_dIfaceStore.v_stateObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmName, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmSrc, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmPkgEnv, B_dData_dList.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosureGraph.f_ClosureMod_cmImports))))

# 580 "Vuna/Compiler/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosureGraph.t_ClosureMod) -> { Loader_dClosureGraph.f_ClosureMod_cmPkg = (m).Loader_dClosureGraph.f_ClosureMod_cmPkg; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgEnv; Loader_dClosureGraph.f_ClosureMod_cmName = (m).Loader_dClosureGraph.f_ClosureMod_cmName; Loader_dClosureGraph.f_ClosureMod_cmPath = (m).Loader_dClosureGraph.f_ClosureMod_cmPath; Loader_dClosureGraph.f_ClosureMod_cmSrc = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Loader_dClosureGraph.f_ClosureMod_cmKey = (m).Loader_dClosureGraph.f_ClosureMod_cmKey; Loader_dClosureGraph.f_ClosureMod_cmImports = (m).Loader_dClosureGraph.f_ClosureMod_cmImports; Loader_dClosureGraph.f_ClosureMod_cmAddr = ((v_stateKeyOf srcTbl) m) })

# 602 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithRaw = (fun (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) (mods0 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (let hasPrelude = ((B_dData_dList.v_memName "Prelude") ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) mods0)) in (let preludeByPkg = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map v_pkgPreludePair) pkgs)) in (let mods = ((B_dData_dList.v_map ((v_appendPrelude preludeByPkg) hasPrelude)) mods0) in (let srcTbl = (v_srcTblOf mods) in ((B_dData_dList.v_map (v_withAddr srcTbl)) mods))))))

# 614 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanClosureModsEff = (fun (dtb_u_u417 : string) (dtb_u_u418 : string) (dtb_u_u419 : string) (dtb_u_u420 : string) (dtb_u_u426 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u427 : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u432 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u435 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u432) in (let dtb_u_u443 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u418) dtb_u_u432) in (let dtb_u_u451 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect dtb_u_u417) dtb_u_u426) dtb_u_u427) dtb_u_u432) in (let dtb_u_u459 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u418) dtb_u_u432) in (let dtb_u_u467 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u432) in (let dtb_u_u469 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u451; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u459 - dtb_u_u443) } in dtb_u_u469))))))))))

# 614 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u435 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u443 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u451 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u459 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u467 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u469 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u451; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u459 - dtb_u_u443) } in dtb_u_u469)))))))

# 624 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u471 : string) (dtb_u_u472 : string) (dtb_u_u473 : string) (dtb_u_u474 : string) (dtb_u_u480 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u481 : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u486 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u489 = (((((((v_scanClosureModsEff_u_udirect dtb_u_u471) dtb_u_u472) dtb_u_u473) dtb_u_u474) dtb_u_u480) dtb_u_u481) dtb_u_u486) in (let dtb_u_u490 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u489) in (let dtb_u_u491 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u489) in (let dtb_u_u492 = ((v_ifaceModsWithRaw dtb_u_u481) dtb_u_u490) in (let dtb_u_u498 = Obj.obj ((let dtb_u_u501 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u492)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else dtb_u_u491 / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u502 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u501))))) in (let dtb_u_u503 = (dtb_u_u498 dtb_u_u486) in (let dtb_u_u504 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u492) in (let dtb_u_u505 = (Driver_dGraph.v_graphStats dtb_u_u504) in (let dtb_u_u506 = (match (Driver_dGraph.v_graphLayers dtb_u_u504) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u511) -> (string_of_int (B_dData_dList.v_length dtb_u_u511))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u512) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u507 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u505).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u505).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u505).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u506])) else 0) in (let dtb_u_u509 = dtb_u_u492 in dtb_u_u509)))))))))))))))

# 624 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u489 = (((((((v_scanClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) pkgs) _u_ueffTok) in (let dtb_u_u490 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u489) in (let dtb_u_u491 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u489) in (let dtb_u_u492 = ((v_ifaceModsWithRaw pkgs) dtb_u_u490) in (let dtb_u_u498 = Obj.obj ((let dtb_u_u501 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u492)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else dtb_u_u491 / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u502 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u501))))) in (let dtb_u_u503 = (dtb_u_u498 _u_ueffTok) in (let dtb_u_u504 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u492) in (let dtb_u_u505 = (Driver_dGraph.v_graphStats dtb_u_u504) in (let dtb_u_u506 = (match (Driver_dGraph.v_graphLayers dtb_u_u504) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u511) -> (string_of_int (B_dData_dList.v_length dtb_u_u511))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u512) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u507 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u505).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u505).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u505).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u506])) else 0) in (let dtb_u_u509 = dtb_u_u492 in dtb_u_u509))))))))))))

# 654 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModOfRoot = (fun (name : string) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = name))

# 667 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_dedupClosureModsGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__92, dtb__93) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (dtb__92).Loader_dClosureGraph.f_ClosureMod_cmPath) mc0) then ((v_dedupClosureModsGo mc0) dtb__93) else (B_dData_dList.C_List__x58__x58_ (dtb__92, ((v_dedupClosureModsGo (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (dtb__92).Loader_dClosureGraph.f_ClosureMod_cmPath) true) mc0)) dtb__93))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 664 "Vuna/Compiler/Driver/Compile.vuna"
let v_dedupClosureMods = (fun (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> ((v_dedupClosureModsGo (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) mods))

# 657 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModsOfRoots = (fun (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (v_dedupClosureMods ((B_dData_dList.v_concatMap (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((B_dData_dList.v_filter (v_closureModOfRoot (Frontend_dPackages_dPkg.v_rootName r))) raw))) roots)))

# 709 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 712 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 739 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmName)

# 742 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosureGraph.t_ClosureMod) (b : Loader_dClosureGraph.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 749 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) (b : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> ((v_closureOrderLess (B_dData_dTuple_dOps.v_firstOf a)) (B_dData_dTuple_dOps.v_firstOf b)))

# 752 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 755 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = p))

# 758 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (if ((B_dData_dList.v_memName (dtb__94).Loader_dClosureGraph.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__95) mc1) else ((v_distinctPkgs dtb__95) (B_dData_dList.C_List__x58__x58_ ((dtb__94).Loader_dClosureGraph.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 764 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u541 : string) (dtb_u_u542 : string) (dtb_u_u546 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u547 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u547 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u548, dtb_u_u549) -> (Obj.repr ((fun (dtb_u_u554 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u557 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u541) dtb_u_u542) dtb_u_u546) dtb_u_u548) dtb_u_u554) in (let dtb_u_u565 = (((((v_probePairs_u_udirect dtb_u_u541) dtb_u_u542) dtb_u_u546) dtb_u_u549) dtb_u_u554) in (match dtb_u_u557 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u573 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u554) in (let dtb_u_u575 = dtb_u_u565 in dtb_u_u575))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u577) -> (let dtb_u_u585 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u554) in (let dtb_u_u587 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u548; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u577 }, dtb_u_u565)) in dtb_u_u587))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u590 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u591 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u590))))
  | _ -> failwith "DT: impossible branch"
))
# 764 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u548, dtb_u_u549) -> (let dtb_u_u557 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u548) _u_ueffTok) in (let dtb_u_u565 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u549) _u_ueffTok) in (match dtb_u_u557 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u573 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u575 = dtb_u_u565 in dtb_u_u575))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u577) -> (let dtb_u_u585 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u587 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u548; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u577 }, dtb_u_u565)) in dtb_u_u587))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u590 = B_dData_dList.C_List_Nil in dtb_u_u590)
  | _ -> failwith "DT: impossible branch"
))

# 781 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__107) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__107)) else ((v_findDepPackage mc0) dtb__108))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 846 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__109, dtb__110) -> (if ((B_dData_dList.v_memName dtb__109) dtb__110) then true else (v_duplicateNamesOf dtb__110))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 843 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic pair))))) pairs)))

# 860 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__111) = mc0) then (dtb__111).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__112))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 872 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dLoc.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextScanRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 961 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u606 : string) -> (Obj.repr ((fun (dtb_u_u613 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u616 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u606) "VUNA_ELAB_FULL") dtb_u_u613) in (let dtb_u_u618 = (dtb_u_u616 = "1") in dtb_u_u618))))))

# 961 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u616 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u618 = (dtb_u_u616 = "1") in dtb_u_u618)))

# 969 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u620 : string) -> (Obj.repr ((fun (dtb_u_u627 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u630 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u620) "VUNA_IFACE_AUDIT") dtb_u_u627) in (let dtb_u_u632 = (dtb_u_u630 = "1") in dtb_u_u632))))))

# 969 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u630 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u632 = (dtb_u_u630 = "1") in dtb_u_u632)))

# 979 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__117) -> ("err\n" ^ (Base_dDiagnostic.v_diagText dtb__117))
  | Base_dDiagnostic.C_Check_OkC (dtb__118) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 985 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__119) -> ("err\n" ^ (Base_dDiagnostic.v_diagText dtb__119))
  | Base_dDiagnostic.C_Check_OkC (dtb__120) -> ("ok\n" ^ ((Base_dEncoding.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dTuple_dOps.v_firstOf dtb__120)))
  | _ -> failwith "DT: impossible branch"
))

# 989 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) dtb__122) B_dData_dList.C_List_Nil) then dtb__121 else (String.concat "" [dtb__121; "\n"; (v_joinLines dtb__122)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 995 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 1016 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u647 : string) (dtb_u_u648 : string) (dtb_u_u649 : string) (dtb_u_u654 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u655 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u654).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u660 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u663 = (((((Driver_dCompile_dBuildMeta.v_depIdentitiesEff_u_udirect dtb_u_u647) dtb_u_u648) dtb_u_u649) dtb_u_u654) dtb_u_u660) in (let dtb_u_u671 = (((Loader_dCompilerId.v_compilerTagEff_u_udirect dtb_u_u647) dtb_u_u648) dtb_u_u660) in (let dtb_u_u673 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u655); "|"; dtb_u_u671; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dBuildMeta.v_pairText) dtb_u_u663))])) in dtb_u_u673))))))))

# 1016 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u655 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u663 = (((((Driver_dCompile_dBuildMeta.v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u671 = (((Loader_dCompilerId.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u673 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u655); "|"; dtb_u_u671; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dBuildMeta.v_pairText) dtb_u_u663))])) in dtb_u_u673)))))

# 494 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u675 : string) (dtb_u_u676 : string) (dtb_u_u677 : string) (dtb_u_u682 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u687 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u690 = (((((v_packageEnvHash_u_udirect dtb_u_u675) dtb_u_u676) dtb_u_u677) dtb_u_u682) dtb_u_u687) in (let dtb_u_u691 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u682); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u682); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u682)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u690); Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u682) } in (let dtb_u_u711 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u699 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u704 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u707 = (((((v_packageEnvHash_u_udirect dtb_u_u675) dtb_u_u676) dtb_u_u677) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u699)) dtb_u_u704) in (let dtb_u_u709 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u699); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u699); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u699)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u707); Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u699) } in dtb_u_u709))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u682)) dtb_u_u687) in (let dtb_u_u713 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u691, dtb_u_u711)) in dtb_u_u713))))))))

# 494 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u690 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u691 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u690); Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u711 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u699 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u704 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u707 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u699)) dtb_u_u704) in (let dtb_u_u709 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u699); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u699); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u699)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u707); Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u699) } in dtb_u_u709))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u713 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u691, dtb_u_u711)) in dtb_u_u713)))))

# 594 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u715 : string) (dtb_u_u716 : string) (dtb_u_u717 : string) (dtb_u_u718 : string) (dtb_u_u724 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u729 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u732 = (((((v_pkgTableEff_u_udirect dtb_u_u715) dtb_u_u717) dtb_u_u718) dtb_u_u724) dtb_u_u729) in (((((((v_ifaceModsWithEff_u_udirect dtb_u_u715) dtb_u_u716) dtb_u_u717) dtb_u_u718) dtb_u_u724) dtb_u_u732) dtb_u_u729))))))

# 594 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u732 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (((((((v_ifaceModsWithEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u732) _u_ueffTok)))

# 646 "Vuna/Compiler/Driver/Compile.vuna"
let v_rawClosureModsEff = (fun (dtb_u_u733 : string) (dtb_u_u734 : string) (dtb_u_u735 : string) (dtb_u_u736 : string) (dtb_u_u742 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u747 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u750 = (((((v_pkgTableEff_u_udirect dtb_u_u733) dtb_u_u735) dtb_u_u736) dtb_u_u742) dtb_u_u747) in (let dtb_u_u758 = (((((((v_scanClosureModsEff_u_udirect dtb_u_u733) dtb_u_u734) dtb_u_u735) dtb_u_u736) dtb_u_u742) dtb_u_u750) dtb_u_u747) in (let dtb_u_u760 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u758) in dtb_u_u760)))))))

# 646 "Vuna/Compiler/Driver/Compile.vuna"
let v_rawClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u750 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u758 = (((((((v_scanClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u750) _u_ueffTok) in (let dtb_u_u760 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u758) in dtb_u_u760))))

# 676 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextIfaceModsEff = (fun (dtb_u_u762 : string) (dtb_u_u763 : string) (dtb_u_u764 : string) (dtb_u_u765 : string) (dtb_u_u771 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u772 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u777 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u780 = (((((v_pkgTableEff_u_udirect dtb_u_u762) dtb_u_u764) dtb_u_u765) dtb_u_u772) dtb_u_u777) in (let dtb_u_u782 = ((v_ifaceModsWithRaw dtb_u_u780) ((v_closureModsOfRoots dtb_u_u771) (Frontend_dPackages_dPkg.v_contextScanRoots dtb_u_u772))) in dtb_u_u782))))))

# 676 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextIfaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u780 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u782 = ((v_ifaceModsWithRaw dtb_u_u780) ((v_closureModsOfRoots raw) (Frontend_dPackages_dPkg.v_contextScanRoots ctx))) in dtb_u_u782)))

# 684 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u784 : string) (dtb_u_u785 : string) (dtb_u_u786 : string) (dtb_u_u787 : string) (dtb_u_u793 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u794 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u794).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u796 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u797 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u796))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u798) -> ((((((v_contextIfaceModsEff dtb_u_u784) dtb_u_u785) dtb_u_u786) dtb_u_u787) dtb_u_u793) dtb_u_u794)
  | _ -> failwith "DT: impossible branch"
))

# 684 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u796 = B_dData_dList.C_List_Nil in dtb_u_u796)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u798) -> (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 703 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u799 : string) (dtb_u_u800 : string) (dtb_u_u801 : string) (dtb_u_u802 : string) (dtb_u_u808 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u813 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u816 = ((((((v_ifaceModsEff_u_udirect dtb_u_u799) dtb_u_u800) dtb_u_u801) dtb_u_u802) dtb_u_u808) dtb_u_u813) in (((((Driver_dCompile_dIfaceStore.v_readStateListInEff_u_udirect dtb_u_u799) dtb_u_u801) dtb_u_u808) dtb_u_u816) dtb_u_u813))))))

# 703 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u816 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((Driver_dCompile_dIfaceStore.v_readStateListInEff_u_udirect nFs) nEnv) ctx) dtb_u_u816) _u_ueffTok)))

# 1005 "Vuna/Compiler/Driver/Compile.vuna"
let v_depStateKeyTable = (fun (dtb_u_u817 : string) (dtb_u_u818 : string) (dtb_u_u819 : string) (dtb_u_u820 : string) (dtb_u_u826 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u831 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u834 = ((((((v_ifaceModsEff_u_udirect dtb_u_u817) dtb_u_u818) dtb_u_u819) dtb_u_u820) dtb_u_u826) dtb_u_u831) in (let dtb_u_u836 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u826) dtb_u_u834)) in dtb_u_u836))))))

# 1005 "Vuna/Compiler/Driver/Compile.vuna"
let v_depStateKeyTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u834 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u836 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u834)) in dtb_u_u836)))

# 1042 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModState = (fun (dtb_u_u838 : string) (dtb_u_u839 : string) (dtb_u_u840 : string) (dtb_u_u845 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u846 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u851 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u854 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect dtb_u_u838) dtb_u_u839) dtb_u_u845) dtb_u_u846) dtb_u_u851) in (if dtb_u_u854 then (let dtb_u_u862 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u838) dtb_u_u839) dtb_u_u845) dtb_u_u846) dtb_u_u851) in (let dtb_u_u864 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u846; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u862 } in dtb_u_u864)) else (let dtb_u_u867 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u846; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u867)))))))

# 1042 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModState_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u854 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (if dtb_u_u854 then (let dtb_u_u862 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u864 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u862 } in dtb_u_u864)) else (let dtb_u_u867 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u867))))

# 1073 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readStates = (fun (mc0 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__150, dtb__151) -> (match (B_dData_dTuple_dOps.v_secondOf dtb__150) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readStates dtb__151)
  | B_dData_dMaybe.C_Maybe_Just (dtb__152) -> (B_dData_dList.C_List__x58__x58_ (dtb__152, (v_readStates dtb__151)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1091 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (if ((B_dData_dString.v_startsWith (dtb__153 ^ ".")) mc1) then true else ((v_fromDirty dtb__154) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1086 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (if ((v_fromDirty mc0) (dtb__155).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__156))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1083 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleState) -> ((v_anyExportFrom dirty) (Driver_dIface.v_msExportsOf mi)))

# 1098 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1107 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)))) cands)))

# 1060 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u892 : string) (dtb_u_u893 : string) (dtb_u_u894 : string) (dtb_u_u899 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u900 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u905 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u908 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u892) dtb_u_u893) dtb_u_u894) dtb_u_u899)) ((v_selfModsOf dtb_u_u899) dtb_u_u900)) dtb_u_u905) in (let dtb_u_u909 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf dtb_u_u899) dtb_u_u900)) in (let dtb_u_u910 = (v_readStates dtb_u_u908) in (let dtb_u_u911 = ((B_dData_dList.v_filter (fun (dtb_u_u916 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u916) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u910))))) dtb_u_u909) in (let dtb_u_u912 = ((v_collectClean dtb_u_u911) dtb_u_u910) in (let dtb_u_u914 = (if ((B_dData_dList.v_length dtb_u_u912) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u912))) in dtb_u_u914))))))))))

# 1060 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u908 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u909 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u910 = (v_readStates dtb_u_u908) in (let dtb_u_u911 = ((B_dData_dList.v_filter (fun (dtb_u_u916 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u916) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u910))))) dtb_u_u909) in (let dtb_u_u912 = ((v_collectClean dtb_u_u911) dtb_u_u910) in (let dtb_u_u914 = (if ((B_dData_dList.v_length dtb_u_u912) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u912))) in dtb_u_u914)))))))

# 383 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u917 : string) (dtb_u_u918 : string) (dtb_u_u919 : string) (dtb_u_u920 : string) (dtb_u_u926 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u927 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u932 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u935 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u917) dtb_u_u919) dtb_u_u920) dtb_u_u926) (dtb_u_u927).f_SplitInputs_siClosure) dtb_u_u932) in (let dtb_u_u937 = (match dtb_u_u935 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u939) -> dtb_u_u939
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u937))))))

# 383 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u935 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u937 = (match dtb_u_u935 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u939) -> dtb_u_u939
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u937)))

# 1053 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u940 : string) (dtb_u_u941 : string) (dtb_u_u942 : string) (dtb_u_u943 : string) (dtb_u_u949 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u954 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u957 = ((((((v_ifaceModsEff_u_udirect dtb_u_u940) dtb_u_u941) dtb_u_u942) dtb_u_u943) dtb_u_u949) dtb_u_u954) in ((((((v_ownCleanInfoWith_u_udirect dtb_u_u940) dtb_u_u942) dtb_u_u943) dtb_u_u949) dtb_u_u957) dtb_u_u954))))))

# 1053 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u957 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u957) _u_ueffTok)))

# 1114 "Vuna/Compiler/Driver/Compile.vuna"
let v_modNameIn = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosureGraph.f_ClosureMod_cmName) names))

# 1118 "Vuna/Compiler/Driver/Compile.vuna"
let v_missReasonOf = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "no-iface"
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> dtb__164
  | _ -> failwith "DT: impossible branch"
))

# 1123 "Vuna/Compiler/Driver/Compile.vuna"
let v_missPairEff = (fun (dtb_u_u962 : string) (dtb_u_u963 : string) (dtb_u_u967 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u968 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u973 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u976 = (((((Driver_dCompile_dIfaceStore.v_stateMissReasonEff_u_udirect dtb_u_u962) dtb_u_u963) dtb_u_u967) dtb_u_u968) dtb_u_u973) in (let dtb_u_u978 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u968).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (v_missReasonOf dtb_u_u976) } in dtb_u_u978))))))

# 1123 "Vuna/Compiler/Driver/Compile.vuna"
let v_missPairEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u976 = (((((Driver_dCompile_dIfaceStore.v_stateMissReasonEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u978 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (v_missReasonOf dtb_u_u976) } in dtb_u_u978)))

# 1135 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u980 : string) (dtb_u_u981 : string) (dtb_u_u982 : string) (dtb_u_u983 : string) (dtb_u_u989 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u994 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u997 = ((((((v_ifaceModsEff_u_udirect dtb_u_u980) dtb_u_u981) dtb_u_u982) dtb_u_u983) dtb_u_u989) dtb_u_u994) in (let dtb_u_u1005 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u980) dtb_u_u982) dtb_u_u983) dtb_u_u989)) ((v_selfModsOf dtb_u_u989) dtb_u_u997)) dtb_u_u994) in (let dtb_u_u1006 = ((v_selfModsOf dtb_u_u989) dtb_u_u997) in (let dtb_u_u1007 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u1006) in (let dtb_u_u1008 = (v_readStates dtb_u_u1005) in (let dtb_u_u1009 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1008) in (let dtb_u_u1010 = ((B_dData_dList.v_filter (fun (dtb_u_u1034 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1034) dtb_u_u1009)))) dtb_u_u1007) in (let dtb_u_u1011 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1008) + 1)) B_dData_dList.C_List_Nil) dtb_u_u1008) in (let dtb_u_u1012 = ((B_dData_dList.v_filter (fun (dtb_u_u1033 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1033) dtb_u_u1010)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1033) dtb_u_u1011)) else false))) dtb_u_u1007) in (let dtb_u_u1013 = ((B_dData_dList.v_filter (fun (dtb_u_u1032 : string) -> ((B_dData_dList.v_memName dtb_u_u1032) dtb_u_u1011))) dtb_u_u1007) in (let dtb_u_u1014 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u989) in (let dtb_u_u1015 = ((B_dData_dList.v_filter (v_modNameIn dtb_u_u1010)) dtb_u_u1006) in (let dtb_u_u1023 = (((Base_dWalk.v_mapEff_u_udirect (((v_missPairEff dtb_u_u980) dtb_u_u982) dtb_u_u989)) dtb_u_u1015) dtb_u_u994) in (let dtb_u_u1024 = ((B_dData_dList.v_map (fun (dtb_u_u1031 : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" ["explain "; dtb_u_u1014; " "; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1031))); " stale:"; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1031)))]))) dtb_u_u1023) in (let dtb_u_u1025 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1029 : string) -> (String.concat "" ["explain "; dtb_u_u1014; " "; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u1029)); " hit"]))) dtb_u_u1012)) ((B_dData_dList.v_append dtb_u_u1024) ((B_dData_dList.v_map (fun (dtb_u_u1030 : string) -> (String.concat "" ["explain "; dtb_u_u1014; " "; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u1030)); " stale:reexport-dirty"]))) dtb_u_u1013))) in (let dtb_u_u1027 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) dtb_u_u1025) in dtb_u_u1027))))))))))))))))))))

# 1135 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u997 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1005 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u997)) _u_ueffTok) in (let dtb_u_u1006 = ((v_selfModsOf ctx) dtb_u_u997) in (let dtb_u_u1007 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u1006) in (let dtb_u_u1008 = (v_readStates dtb_u_u1005) in (let dtb_u_u1009 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1008) in (let dtb_u_u1010 = ((B_dData_dList.v_filter (fun (dtb_u_u1034 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1034) dtb_u_u1009)))) dtb_u_u1007) in (let dtb_u_u1011 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1008) + 1)) B_dData_dList.C_List_Nil) dtb_u_u1008) in (let dtb_u_u1012 = ((B_dData_dList.v_filter (fun (dtb_u_u1033 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1033) dtb_u_u1010)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1033) dtb_u_u1011)) else false))) dtb_u_u1007) in (let dtb_u_u1013 = ((B_dData_dList.v_filter (fun (dtb_u_u1032 : string) -> ((B_dData_dList.v_memName dtb_u_u1032) dtb_u_u1011))) dtb_u_u1007) in (let dtb_u_u1014 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1015 = ((B_dData_dList.v_filter (v_modNameIn dtb_u_u1010)) dtb_u_u1006) in (let dtb_u_u1023 = (((Base_dWalk.v_mapEff_u_udirect (((v_missPairEff nFs) nEnv) ctx)) dtb_u_u1015) _u_ueffTok) in (let dtb_u_u1024 = ((B_dData_dList.v_map (fun (dtb_u_u1031 : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" ["explain "; dtb_u_u1014; " "; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1031))); " stale:"; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1031)))]))) dtb_u_u1023) in (let dtb_u_u1025 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1029 : string) -> (String.concat "" ["explain "; dtb_u_u1014; " "; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u1029)); " hit"]))) dtb_u_u1012)) ((B_dData_dList.v_append dtb_u_u1024) ((B_dData_dList.v_map (fun (dtb_u_u1030 : string) -> (String.concat "" ["explain "; dtb_u_u1014; " "; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u1030)); " stale:reexport-dirty"]))) dtb_u_u1013))) in (let dtb_u_u1027 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) dtb_u_u1025) in dtb_u_u1027)))))))))))))))))

# 1158 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1158 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((((((v_explainContextEff_u_udirect nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok))

# 1162 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1162 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok))

# 1187 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u1054 : string) (dtb_u_u1055 : string) (dtb_u_u1059 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1064 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1067 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u1055) (dtb_u_u1059).Loader_dClosureGraph.f_ClosureMod_cmPath) dtb_u_u1064) in (let dtb_u_u1073 = Obj.obj ((((fun dtb_u_u1077 dtb_u_u1078 -> (Obj.repr ((fun (dtb_u_u1079 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1080 = Obj.obj (dtb_u_u1078) in (dtb_u_u1077 (dtb_u_u1080 dtb_u_u1079))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1054) dtb_u_u1067))) in (let dtb_u_u1081 = (dtb_u_u1073 dtb_u_u1064) in (let dtb_u_u1087 = Obj.obj ((((fun dtb_u_u1091 dtb_u_u1092 -> (Obj.repr ((fun (dtb_u_u1093 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1094 = Obj.obj (dtb_u_u1092) in (dtb_u_u1091 (dtb_u_u1094 dtb_u_u1093))))))) (fun (dtb_u_u1095 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1095))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1054) dtb_u_u1067))) in (let dtb_u_u1096 = (dtb_u_u1087 dtb_u_u1064) in (let dtb_u_u1098 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1059).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1067; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u1059).Loader_dClosureGraph.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1081; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1096 } } in dtb_u_u1098))))))))))

# 1187 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1067 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosureGraph.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u1073 = Obj.obj ((((fun dtb_u_u1077 dtb_u_u1078 -> (Obj.repr ((fun (dtb_u_u1079 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1080 = Obj.obj (dtb_u_u1078) in (dtb_u_u1077 (dtb_u_u1080 dtb_u_u1079))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u1067))) in (let dtb_u_u1081 = (dtb_u_u1073 _u_ueffTok) in (let dtb_u_u1087 = Obj.obj ((((fun dtb_u_u1091 dtb_u_u1092 -> (Obj.repr ((fun (dtb_u_u1093 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1094 = Obj.obj (dtb_u_u1092) in (dtb_u_u1091 (dtb_u_u1094 dtb_u_u1093))))))) (fun (dtb_u_u1095 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1095))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u1067))) in (let dtb_u_u1096 = (dtb_u_u1087 _u_ueffTok) in (let dtb_u_u1098 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1067; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1081; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1096 } } in dtb_u_u1098)))))))

# 1184 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1184 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (((Base_dWalk.v_mapEff_u_udirect ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)) _u_ueffTok))

# 1200 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> true
  | _ -> failwith "DT: impossible branch"
))

# 691 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u1109 : string) (dtb_u_u1110 : string) (dtb_u_u1111 : string) (dtb_u_u1112 : string) (dtb_u_u1118 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1119 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1119) = "") then (let dtb_u_u1121 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1122 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1121)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u1119)) then (let dtb_u_u1124 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1125 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1124)))) else (Obj.repr ((fun (dtb_u_u1130 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1133 = (((((((v_contextIfaceModsEff_u_udirect dtb_u_u1109) dtb_u_u1110) dtb_u_u1111) dtb_u_u1112) dtb_u_u1118) dtb_u_u1119) dtb_u_u1130) in (let dtb_u_u1135 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1133)) in dtb_u_u1135))))))))

# 691 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1121 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1121) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1124 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1124) else (let dtb_u_u1133 = (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u1135 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1133)) in dtb_u_u1135)))))

# 1207 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosureGraph.f_ClosureMod_cmName) names))

# 851 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__184)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 816 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u1144 : string) (dtb_u_u1145 : string) (dtb_u_u1149 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1150 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1151 : string) -> (Obj.repr ((fun (dtb_u_u1156 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1159 = (((((v_probePairs_u_udirect dtb_u_u1144) dtb_u_u1145) dtb_u_u1149) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u1151)) dtb_u_u1150)) dtb_u_u1156) in (let dtb_u_u1160 = ((B_dData_dList.v_map (fun (dtb_u_u1165 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1165))))) dtb_u_u1159) in (let dtb_u_u1161 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf dtb_u_u1149) dtb_u_u1151) dtb_u_u1150)) in (let dtb_u_u1163 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1161) dtb_u_u1160) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1159))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1163))))))))

# 816 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1159 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u1160 = ((B_dData_dList.v_map (fun (dtb_u_u1165 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1165))))) dtb_u_u1159) in (let dtb_u_u1161 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u1163 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1161) dtb_u_u1160) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1159))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1163)))))

# 1219 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checkedNames : string B_dData_dList.t_List) (own : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__187) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__187) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_filter (fun (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (Driver_dCompile_dIfaceStore.v_modNameOf m)) checkedNames))) own)
  | B_dData_dMaybe.C_Maybe_Just (dtb__188) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__188)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1230 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u1172 : string) -> (Obj.repr ((fun (dtb_u_u1179 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1182 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1172) "VUNA_IFACE_WRITE") dtb_u_u1179) in (let dtb_u_u1184 = (dtb_u_u1182 <> "0") in dtb_u_u1184))))))

# 1230 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1182 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u1184 = (dtb_u_u1182 <> "0") in dtb_u_u1184)))

# 1335 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__191, dtb__192) -> (if ((B_dData_dList.v_memName (dtb__191).Loader_dClosureGraph.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__192) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__191).Loader_dClosureGraph.f_ClosureMod_cmName, ((v_missingNamesOf dtb__192) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1352 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__193, dtb__194) -> (let h = (Driver_dIface.v_msIfaceHashOf dtb__193) in (let h2 = (Driver_dIface.v_hashOfIface dtb__193) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_msNameOf dtb__193); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dCompilerObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__194) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1372 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u1197 : string) -> (Obj.repr ((fun (dtb_u_u1204 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1207 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1197) "VUNA_IFACE_SELFTEST") dtb_u_u1204) in (let dtb_u_u1209 = (dtb_u_u1207 = "1") in dtb_u_u1209))))))

# 1372 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1207 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u1209 = (dtb_u_u1207 = "1") in dtb_u_u1209)))

# 1168 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u1211 : string) (dtb_u_u1214 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun (dtb_u_u1219 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1222 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1211) dtb_u_u1219) in (let dtb_u_u1224 = (if dtb_u_u1222 then ((Driver_dIface.v_hashOfIface dtb_u_u1214) = (Driver_dIface.v_msIfaceHashOf dtb_u_u1214)) else true) in dtb_u_u1224))))))

# 1168 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u1222 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1224 = (if dtb_u_u1222 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_msIfaceHashOf m)) else true) in dtb_u_u1224)))

# 1346 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u1226 : string) (dtb_u_u1229 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1234 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1237 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1226) dtb_u_u1234) in (let dtb_u_u1239 = (if dtb_u_u1237 then (v_ifaceSelfCheckGo dtb_u_u1229) else true) in dtb_u_u1239))))))

# 1346 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1237 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1239 = (if dtb_u_u1237 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u1239)))

# 1243 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u1241 : string) (dtb_u_u1242 : string) (dtb_u_u1243 : string) (dtb_u_u1244 : string) (dtb_u_u1250 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1251 : Driver_dDt_dCheck.t_CheckedPackage) (dtb_u_u1252 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1253 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1250) = "") then (let dtb_u_u1255 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1256 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1255)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u1250)) then (let dtb_u_u1258 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1259 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1258)))) else (Obj.repr ((fun (dtb_u_u1264 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1267 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect dtb_u_u1241) dtb_u_u1243) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1250)) dtb_u_u1264) in (let dtb_u_u1268 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1276 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1242) dtb_u_u1264) in (let dtb_u_u1282 = Obj.obj ((match dtb_u_u1252 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1284) -> (let dtb_u_u1286 = dtb_u_u1284 in (Obj.repr ((fun (dtb_u_u1287 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1286))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u1241) dtb_u_u1242) dtb_u_u1243) dtb_u_u1244) dtb_u_u1250)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1288 = (dtb_u_u1282 dtb_u_u1264) in (let dtb_u_u1296 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1242) dtb_u_u1264) in (let dtb_u_u1304 = (((((v_ownSourceInfos_u_udirect dtb_u_u1241) dtb_u_u1243) dtb_u_u1250) dtb_u_u1288) dtb_u_u1264) in (let dtb_u_u1312 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1242) dtb_u_u1264) in (let dtb_u_u1313 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1250) dtb_u_u1288)) in (let dtb_u_u1314 = ((v_selfModsOf dtb_u_u1250) dtb_u_u1288) in (let dtb_u_u1315 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1253) in (let dtb_u_u1316 = (((v_exportedOwnOf dtb_u_u1250) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) (dtb_u_u1251).Driver_dDt_dCheck.f_CheckedPackage_checkedModules)) dtb_u_u1314) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1250)) dtb_u_u1304) dtb_u_u1313) (dtb_u_u1251).Driver_dDt_dCheck.f_CheckedPackage_checkedInherited) dtb_u_u1253) (dtb_u_u1251).Driver_dDt_dCheck.f_CheckedPackage_checkedModules) (dtb_u_u1251).Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1251).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u1250)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1317) -> (let dtb_u_u1318 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiagnostic.v_diagText dtb_u_u1317))) else 0) in (let dtb_u_u1320 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1320))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1322) -> (let dtb_u_u1330 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1242) dtb_u_u1264) in (let dtb_u_u1331 = ((v_missingNamesOf dtb_u_u1316) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1322)) in (let dtb_u_u1332 = ((B_dData_dList.v_filter (fun (dtb_u_u1378 : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1378)) dtb_u_u1315)))) dtb_u_u1322) in (let dtb_u_u1333 = (Frontend_dPackages_dPkg.v_contextIsTest dtb_u_u1250) in (if (if ((B_dData_dList.v_length dtb_u_u1331) > 0) then (B_dData_dBool.v_not dtb_u_u1333) else false) then (let dtb_u_u1334 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1314)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1316)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1322)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1331)])) else 0) in (let dtb_u_u1336 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1336)) else (let dtb_u_u1345 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u1243) dtb_u_u1332) dtb_u_u1264) in (if (B_dData_dBool.v_not dtb_u_u1345) then (let dtb_u_u1346 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1332)))) else 0) in (let dtb_u_u1348 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1322)) in dtb_u_u1348)) else (let dtb_u_u1357 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u1264) in (let dtb_u_u1365 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect dtb_u_u1241) dtb_u_u1243) dtb_u_u1250) dtb_u_u1314) dtb_u_u1332) dtb_u_u1264) in (let dtb_u_u1373 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1242) dtb_u_u1264) in (let dtb_u_u1374 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1365); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1322)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1314)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1296 - dtb_u_u1276) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1312 - dtb_u_u1296) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1330 - dtb_u_u1312) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1373 - dtb_u_u1330) / 1000)); "ms"])) else 0) in (let dtb_u_u1376 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1322)) in dtb_u_u1376))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1243 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt_dCheck.t_CheckedPackage) (pre : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1255 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1255) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1258 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1258) else (let dtb_u_u1267 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u1268 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1276 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1282 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1284) -> (let dtb_u_u1286 = dtb_u_u1284 in (Obj.repr ((fun (dtb_u_u1287 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1286))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1288 = (dtb_u_u1282 _u_ueffTok) in (let dtb_u_u1296 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1304 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u1288) _u_ueffTok) in (let dtb_u_u1312 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1313 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1288)) in (let dtb_u_u1314 = ((v_selfModsOf ctx) dtb_u_u1288) in (let dtb_u_u1315 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) clean) in (let dtb_u_u1316 = (((v_exportedOwnOf ctx) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedModules)) dtb_u_u1314) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1304) dtb_u_u1313) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedModules) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1317) -> (let dtb_u_u1318 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiagnostic.v_diagText dtb_u_u1317))) else 0) in (let dtb_u_u1320 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1320))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1322) -> (let dtb_u_u1330 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1331 = ((v_missingNamesOf dtb_u_u1316) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1322)) in (let dtb_u_u1332 = ((B_dData_dList.v_filter (fun (dtb_u_u1378 : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1378)) dtb_u_u1315)))) dtb_u_u1322) in (let dtb_u_u1333 = (Frontend_dPackages_dPkg.v_contextIsTest ctx) in (if (if ((B_dData_dList.v_length dtb_u_u1331) > 0) then (B_dData_dBool.v_not dtb_u_u1333) else false) then (let dtb_u_u1334 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1314)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1316)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1322)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1331)])) else 0) in (let dtb_u_u1336 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1336)) else (let dtb_u_u1345 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u1332) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1345) then (let dtb_u_u1346 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1332)))) else 0) in (let dtb_u_u1348 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1322)) in dtb_u_u1348)) else (let dtb_u_u1357 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u1365 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect nFs) nEnv) ctx) dtb_u_u1314) dtb_u_u1332) _u_ueffTok) in (let dtb_u_u1373 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1374 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1365); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1322)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1314)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1296 - dtb_u_u1276) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1312 - dtb_u_u1296) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1330 - dtb_u_u1312) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1373 - dtb_u_u1330) / 1000)); "ms"])) else 0) in (let dtb_u_u1376 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1322)) in dtb_u_u1376))))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1237 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u1379 : string) (dtb_u_u1380 : string) (dtb_u_u1381 : string) (dtb_u_u1382 : string) (dtb_u_u1388 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1389 : Driver_dDt_dCheck.t_CheckedPackage) (dtb_u_u1390 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1391 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1396 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1399 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u1381) dtb_u_u1396) in (if (B_dData_dBool.v_not dtb_u_u1399) then (let dtb_u_u1401 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1401) else (((((((((v_writeIfaceShadowGo_u_udirect dtb_u_u1379) dtb_u_u1380) dtb_u_u1381) dtb_u_u1382) dtb_u_u1388) dtb_u_u1389) dtb_u_u1390) dtb_u_u1391) dtb_u_u1396)))))))

# 1237 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt_dCheck.t_CheckedPackage) (pre : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1399 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1399) then (let dtb_u_u1401 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1401) else (((((((((v_writeIfaceShadowGo_u_udirect nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean) _u_ueffTok))))

# 285 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u1403 : string) (dtb_u_u1404 : string) (dtb_u_u1405 : string) (dtb_u_u1406 : string) (dtb_u_u1412 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1413 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1414 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1415 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (dtb_u_u1416 : string) -> (match dtb_u_u1415 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1417) -> (match dtb_u_u1417 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1418; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1419 } -> (Obj.repr ((fun (dtb_u_u1424 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1427 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1403) dtb_u_u1404) dtb_u_u1405) dtb_u_u1406) dtb_u_u1412) dtb_u_u1419) dtb_u_u1413) dtb_u_u1414) dtb_u_u1424) in (match dtb_u_u1427 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1428) -> (let dtb_u_u1430 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1428)) in dtb_u_u1430)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1432) -> (let dtb_u_u1440 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u1403) dtb_u_u1405) dtb_u_u1406) dtb_u_u1412) dtb_u_u1416) (Driver_dSplit.v_canonicalTopo dtb_u_u1418)) dtb_u_u1424) in (let dtb_u_u1442 = (match dtb_u_u1440 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1444) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1444))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1445) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1445; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1419).Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1442))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1446) -> (let dtb_u_u1448 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1446)) in (Obj.repr ((fun (dtb_u_u1449 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1448))))
  | _ -> failwith "DT: impossible branch"
))

# 285 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1417) -> (match dtb_u_u1417 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1418; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1419 } -> (let dtb_u_u1427 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u1419) mc1) mc2) _u_ueffTok) in (match dtb_u_u1427 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1428) -> (let dtb_u_u1430 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1428)) in dtb_u_u1430)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1432) -> (let dtb_u_u1440 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u1418)) _u_ueffTok) in (let dtb_u_u1442 = (match dtb_u_u1440 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1444) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1444))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1445) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1445; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1419).Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1442))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1446) -> (let dtb_u_u1448 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1446)) in dtb_u_u1448)
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u1450 : string) (dtb_u_u1451 : string) (dtb_u_u1452 : string) (dtb_u_u1453 : string) (dtb_u_u1454 : string) (dtb_u_u1461 : t_SplitInputs) (dtb_u_u1462 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1463 : string) (dtb_u_u1464 : bool) (dtb_u_u1465 : string) -> (Obj.repr ((fun (dtb_u_u1470 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1473 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1450) dtb_u_u1452) dtb_u_u1453) dtb_u_u1454) dtb_u_u1462) dtb_u_u1461) dtb_u_u1470) in (let dtb_u_u1481 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1450) dtb_u_u1451) dtb_u_u1452) dtb_u_u1453) dtb_u_u1454) dtb_u_u1462) (dtb_u_u1461).f_SplitInputs_siDepIfaces) dtb_u_u1463) dtb_u_u1464) dtb_u_u1470) in ((((((((((v_publishChecked_u_udirect dtb_u_u1450) dtb_u_u1452) dtb_u_u1453) dtb_u_u1454) dtb_u_u1462) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1461).f_SplitInputs_siClosure))) dtb_u_u1473) dtb_u_u1481) dtb_u_u1465) dtb_u_u1470)))))))

# 274 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1473 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1481 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1473) dtb_u_u1481) outDir) _u_ueffTok))))

# 270 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 270 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((((v_rebuildSplit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok))

# 306 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilePreparedTestEntry = (fun (dtb_u_u1498 : string) (dtb_u_u1499 : string) (dtb_u_u1500 : string) (dtb_u_u1501 : string) (dtb_u_u1502 : string) (dtb_u_u1509 : t_SplitInputs) (dtb_u_u1510 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1511 : string) (dtb_u_u1512 : string) (dtb_u_u1513 : Driver_dDt_dEval.t_PreparedTestEntry) -> (Obj.repr ((fun (dtb_u_u1518 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1521 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1498) dtb_u_u1500) dtb_u_u1501) dtb_u_u1502) dtb_u_u1510) dtb_u_u1509) dtb_u_u1518) in (let dtb_u_u1529 = (((((v_codegenReuseFor_u_udirect dtb_u_u1498) dtb_u_u1501) dtb_u_u1509) dtb_u_u1512) dtb_u_u1518) in (let dtb_u_u1537 = (((((((((Driver_dDt_dEmit.v_dtSplitPrepared_u_udirect dtb_u_u1498) dtb_u_u1499) dtb_u_u1501) dtb_u_u1502) dtb_u_u1510) dtb_u_u1511) dtb_u_u1513) dtb_u_u1529) dtb_u_u1518) in (match dtb_u_u1537 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1538) -> (let dtb_u_u1540 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1538)) in dtb_u_u1540)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1542) -> (let dtb_u_u1550 = ((((((((((v_publishChecked_u_udirect dtb_u_u1498) dtb_u_u1500) dtb_u_u1501) dtb_u_u1502) dtb_u_u1510) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1509).f_SplitInputs_siClosure))) dtb_u_u1521) (Base_dDiagnostic.C_Check_OkC (dtb_u_u1542))) dtb_u_u1512) dtb_u_u1518) in (match dtb_u_u1550 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1551) -> (let dtb_u_u1553 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1551)) in dtb_u_u1553)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1555) -> (let dtb_u_u1563 = (((((v_saveCodegenReuse_u_udirect dtb_u_u1498) dtb_u_u1502) dtb_u_u1529) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1542)) dtb_u_u1518) in (let dtb_u_u1565 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1555)) in dtb_u_u1565))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 306 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilePreparedTestEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (pte : Driver_dDt_dEval.t_PreparedTestEntry) _u_ueffTok -> (let dtb_u_u1521 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1529 = (((((v_codegenReuseFor_u_udirect nFs) nEnv) inputs) outDir) _u_ueffTok) in (let dtb_u_u1537 = (((((((((Driver_dDt_dEmit.v_dtSplitPrepared_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) pte) dtb_u_u1529) _u_ueffTok) in (match dtb_u_u1537 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1538) -> (let dtb_u_u1540 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1538)) in dtb_u_u1540)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1542) -> (let dtb_u_u1550 = ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1521) (Base_dDiagnostic.C_Check_OkC (dtb_u_u1542))) outDir) _u_ueffTok) in (match dtb_u_u1550 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1551) -> (let dtb_u_u1553 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1551)) in dtb_u_u1553)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1555) -> (let dtb_u_u1563 = (((((v_saveCodegenReuse_u_udirect nFs) nProcess) dtb_u_u1529) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1542)) _u_ueffTok) in (let dtb_u_u1565 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1555)) in dtb_u_u1565))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 395 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u1567 : string) (dtb_u_u1568 : string) (dtb_u_u1569 : string) (dtb_u_u1570 : string) (dtb_u_u1571 : string) (dtb_u_u1578 : t_SplitInputs) (dtb_u_u1579 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1580 : string) (dtb_u_u1581 : bool) (dtb_u_u1582 : string) -> (Obj.repr ((fun (dtb_u_u1587 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1590 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1567) dtb_u_u1568) dtb_u_u1569) dtb_u_u1570) dtb_u_u1571) dtb_u_u1579) (dtb_u_u1578).f_SplitInputs_siDepIfaces) dtb_u_u1580) dtb_u_u1581) dtb_u_u1587) in (let dtb_u_u1598 = ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect dtb_u_u1567) dtb_u_u1568) dtb_u_u1570) dtb_u_u1571) dtb_u_u1579) dtb_u_u1580) dtb_u_u1581) dtb_u_u1587) in (let dtb_u_u1599 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u1580)) else 0) in (let dtb_u_u1605 = Obj.obj ((let dtb_u_u1608 = ((((v_auditCompare "compile") dtb_u_u1580) (v_splitSignatureOf dtb_u_u1590)) (v_splitSignatureOf dtb_u_u1598)) in (Obj.repr ((fun (dtb_u_u1609 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1608))))) in (let dtb_u_u1610 = (dtb_u_u1605 dtb_u_u1587) in (match dtb_u_u1610 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1611) -> (let dtb_u_u1613 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1611)) in dtb_u_u1613)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1615) -> ((((((((((v_publishChecked_u_udirect dtb_u_u1567) dtb_u_u1569) dtb_u_u1570) dtb_u_u1571) dtb_u_u1579) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1578).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1590) dtb_u_u1582) dtb_u_u1587)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 395 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1590 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u1598 = ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u1599 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u1605 = Obj.obj ((let dtb_u_u1608 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u1590)) (v_splitSignatureOf dtb_u_u1598)) in (Obj.repr ((fun (dtb_u_u1609 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1608))))) in (let dtb_u_u1610 = (dtb_u_u1605 _u_ueffTok) in (match dtb_u_u1610 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1611) -> (let dtb_u_u1613 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1611)) in dtb_u_u1613)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1615) -> ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1590) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 239 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u1616 : string) (dtb_u_u1617 : string) (dtb_u_u1618 : string) (dtb_u_u1619 : string) (dtb_u_u1620 : string) (dtb_u_u1627 : t_SplitInputs) (dtb_u_u1628 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1629 : string) (dtb_u_u1630 : bool) (dtb_u_u1631 : string) -> (Obj.repr ((fun (dtb_u_u1636 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1639 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1619) dtb_u_u1636) in (if dtb_u_u1639 then (((((((((((v_auditCompile_u_udirect dtb_u_u1616) dtb_u_u1617) dtb_u_u1618) dtb_u_u1619) dtb_u_u1620) dtb_u_u1627) dtb_u_u1628) dtb_u_u1629) dtb_u_u1630) dtb_u_u1631) dtb_u_u1636) else (((((((((((v_compileToDirNormal_u_udirect dtb_u_u1616) dtb_u_u1617) dtb_u_u1618) dtb_u_u1619) dtb_u_u1620) dtb_u_u1627) dtb_u_u1628) dtb_u_u1629) dtb_u_u1630) dtb_u_u1631) dtb_u_u1636)))))))

# 239 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1639 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1639 then (((((((((((v_auditCompile_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok) else (((((((((((v_compileToDirNormal_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok))))

# 1384 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u1640 : string) (dtb_u_u1641 : string) (dtb_u_u1642 : string) (dtb_u_u1643 : string) (dtb_u_u1649 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1650 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1651 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1652 : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1657 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1658 = Obj.obj (dtb_u_u1652) in (let dtb_u_u1660 = (dtb_u_u1658 dtb_u_u1657) in (match dtb_u_u1660 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1661) -> (let dtb_u_u1663 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1661)) in dtb_u_u1663)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1665) -> (let dtb_u_u1673 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1640) dtb_u_u1641) dtb_u_u1642) dtb_u_u1643) dtb_u_u1649) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1665)) dtb_u_u1650) dtb_u_u1651) dtb_u_u1657) in (match dtb_u_u1673 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1674) -> (let dtb_u_u1676 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1674)) in dtb_u_u1676)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1678) -> (let dtb_u_u1680 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1665); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1678 })) in dtb_u_u1680)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1384 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1658 = Obj.obj (checked) in (let dtb_u_u1660 = (dtb_u_u1658 _u_ueffTok) in (match dtb_u_u1660 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1661) -> (let dtb_u_u1663 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1661)) in dtb_u_u1663)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1665) -> (let dtb_u_u1673 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1665)) pre) clean) _u_ueffTok) in (match dtb_u_u1673 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1674) -> (let dtb_u_u1676 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1674)) in dtb_u_u1676)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1678) -> (let dtb_u_u1680 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1665); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1678 })) in dtb_u_u1680)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1378 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 1378 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked) _u_ueffTok))

# 930 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget = (fun (dtb_u_u1694 : string) (dtb_u_u1695 : string) (dtb_u_u1696 : string) (dtb_u_u1697 : string) (dtb_u_u1703 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1704 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1705 : Driver_dDt_dLoad.t_CheckTarget) -> (let dtb_u_u1706 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u1711 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1714 = (((((((v_shadowClosureMods_u_udirect dtb_u_u1694) dtb_u_u1695) dtb_u_u1696) dtb_u_u1697) dtb_u_u1703) dtb_u_u1704) dtb_u_u1711) in ((((((((v_checkAndShadowWith_u_udirect dtb_u_u1694) dtb_u_u1695) dtb_u_u1696) dtb_u_u1697) dtb_u_u1704) dtb_u_u1714) (((((Driver_dDt_dCheck.v_dtCheckTargetParts dtb_u_u1694) dtb_u_u1696) dtb_u_u1697) dtb_u_u1704) dtb_u_u1705)) dtb_u_u1711)))))))

# 930 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1706 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u1714 = (((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in ((((((((v_checkAndShadowWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1714) (((((Driver_dDt_dCheck.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok))))

# 1398 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u1715 : string) (dtb_u_u1716 : string) (dtb_u_u1717 : string) (dtb_u_u1722 : bool) (dtb_u_u1723 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1724 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u1722 then (let dtb_u_u1726 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1727 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1726)))) else (Obj.repr ((fun (dtb_u_u1732 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1735 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1715) dtb_u_u1716) dtb_u_u1717) dtb_u_u1723) dtb_u_u1724) dtb_u_u1732) in (let dtb_u_u1737 = (match dtb_u_u1735 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1739) -> dtb_u_u1739
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1737)))))))

# 1398 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u1726 = B_dData_dList.C_List_Nil in dtb_u_u1726) else (let dtb_u_u1735 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u1737 = (match dtb_u_u1735 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1739) -> dtb_u_u1739
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1737))))

# 150 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u1740 : string) (dtb_u_u1741 : string) (dtb_u_u1742 : string) (dtb_u_u1743 : string) (dtb_u_u1749 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1750 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1751 : int) (dtb_u_u1752 : bool) (dtb_u_u1753 : t_CheckScopes) (dtb_u_u1754 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1759 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1762 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1740) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1754)) dtb_u_u1759) in (if dtb_u_u1762 then (let dtb_u_u1763 = (if (dtb_u_u1753).f_CheckScopes_csLib then (Driver_dDt_dLoad.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1754))) else (Driver_dDt_dLoad.C_CheckTarget_TargetEntryNoExports ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1754)))) in (let dtb_u_u1769 = Obj.obj ((if (dtb_u_u1753).f_CheckScopes_csApp then (((((((((v_checkUncachedAt dtb_u_u1740) dtb_u_u1741) dtb_u_u1742) dtb_u_u1743) dtb_u_u1750) dtb_u_u1751) dtb_u_u1752) dtb_u_u1749) dtb_u_u1763) else (let dtb_u_u1772 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u1773 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1772)))))) in (let dtb_u_u1774 = (dtb_u_u1769 dtb_u_u1759) in (if (B_dData_dBool.v_not (dtb_u_u1753).f_CheckScopes_csLib) then (let dtb_u_u1776 = (v_dropSecondOk dtb_u_u1774) in dtb_u_u1776) else (let dtb_u_u1778 = ((v_ownLibModuleNames dtb_u_u1750) dtb_u_u1754) in (let dtb_u_u1779 = (let dtb_u_u1807 = dtb_u_u1774 in (match dtb_u_u1807 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1808) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1809) -> (match dtb_u_u1809 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1810; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1811 } -> dtb_u_u1811
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1778) = 0) then (let dtb_u_u1781 = (v_dropSecondOk dtb_u_u1774) in dtb_u_u1781) else (let dtb_u_u1790 = ((v_elabFullRequested_u_udirect dtb_u_u1742) dtb_u_u1759) in (let dtb_u_u1791 = (if (dtb_u_u1753).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1778) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1779)) else false) in (if (if (B_dData_dBool.v_not dtb_u_u1790) then dtb_u_u1791 else false) then (let dtb_u_u1792 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1778)))) else 0) in (let dtb_u_u1794 = (v_dropSecondOk dtb_u_u1774) in dtb_u_u1794)) else (let dtb_u_u1803 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1740) dtb_u_u1741) dtb_u_u1742) dtb_u_u1743) dtb_u_u1750) dtb_u_u1751) dtb_u_u1752) dtb_u_u1749) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1778))) dtb_u_u1759) in (let dtb_u_u1805 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1774)) (v_dropSecondOk dtb_u_u1803)) in dtb_u_u1805)))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1754) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u1753).f_CheckScopes_csLib then (let dtb_u_u1813 = ((((Base_dErrorCatalog_dPackage.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1754) ^ "/vuna.toml")) 1) (Base_dErrorCatalog_dPackage.C_PkgError_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u1754)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u1754)) in dtb_u_u1813) else (let dtb_u_u1816 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1816))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1818) -> (if (B_dData_dBool.v_not (dtb_u_u1753).f_CheckScopes_csLib) then (let dtb_u_u1820 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1820) else (let dtb_u_u1829 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1740) dtb_u_u1741) dtb_u_u1742) dtb_u_u1743) dtb_u_u1750) dtb_u_u1751) dtb_u_u1752) dtb_u_u1749) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1818))) dtb_u_u1759) in (let dtb_u_u1831 = (v_dropSecondOk dtb_u_u1829) in dtb_u_u1831)))
  | _ -> failwith "DT: impossible branch"
)))))))
# 723 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u1833 : string) (dtb_u_u1834 : string) (dtb_u_u1835 : string) (dtb_u_u1836 : string) (dtb_u_u1842 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1843 : int) (dtb_u_u1844 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1845 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u1844).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1847 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1848 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1847))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1849) -> (Obj.repr ((fun (dtb_u_u1854 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1857 = (((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u1833) dtb_u_u1834) dtb_u_u1835) dtb_u_u1836) dtb_u_u1842) dtb_u_u1843) dtb_u_u1844) dtb_u_u1845) dtb_u_u1854) in (match dtb_u_u1857 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1858 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1860 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1860))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1862) -> (let dtb_u_u1864 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1862))) in dtb_u_u1864)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 787 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u1866 : string) (dtb_u_u1867 : string) (dtb_u_u1868 : string) (dtb_u_u1869 : string) (dtb_u_u1875 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1876 : int) (dtb_u_u1877 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1878 : string) -> (if (dtb_u_u1876 <= 0) then (let dtb_u_u1880 = false in (Obj.repr ((fun (dtb_u_u1881 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1880)))) else (match ((v_findDepPackage dtb_u_u1878) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1877)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1883 = false in (Obj.repr ((fun (dtb_u_u1884 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1883))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1885) -> (let dtb_u_u1886 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u1878)) else 0) in (Obj.repr ((fun (dtb_u_u1891 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1894 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u1891) in (let dtb_u_u1902 = (((((((((((v_checkPackageAt_u_udirect dtb_u_u1866) dtb_u_u1867) dtb_u_u1868) dtb_u_u1869) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1885))) dtb_u_u1875) (dtb_u_u1876 - 1)) false) v_checkScopesLib) dtb_u_u1885) dtb_u_u1891) in (let dtb_u_u1904 = (match dtb_u_u1902 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1906) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1907) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1904)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 805 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u1908 : string) (dtb_u_u1909 : string) (dtb_u_u1910 : string) (dtb_u_u1911 : string) (dtb_u_u1917 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1918 : int) (dtb_u_u1919 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1920 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1921 : string) -> (Obj.repr ((fun (dtb_u_u1926 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1929 = ((((((v_probeRequired_u_udirect dtb_u_u1908) dtb_u_u1910) dtb_u_u1919) dtb_u_u1920) dtb_u_u1921) dtb_u_u1926) in (match dtb_u_u1929 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1930) -> (let dtb_u_u1932 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1930)) in dtb_u_u1932)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1941 = (((((((((v_buildDepEffAt_u_udirect dtb_u_u1908) dtb_u_u1909) dtb_u_u1910) dtb_u_u1911) dtb_u_u1917) dtb_u_u1918) dtb_u_u1919) dtb_u_u1921) dtb_u_u1926) in (if dtb_u_u1941 then ((((((v_probeRequired_u_udirect dtb_u_u1908) dtb_u_u1910) dtb_u_u1919) dtb_u_u1920) dtb_u_u1921) dtb_u_u1926) else (let dtb_u_u1943 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1943)))
  | _ -> failwith "DT: impossible branch"
))))))
# 825 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u1945 : string) (dtb_u_u1946 : string) (dtb_u_u1947 : string) (dtb_u_u1948 : string) (dtb_u_u1954 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1955 : int) (dtb_u_u1956 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1957 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1958 : string B_dData_dList.t_List) (dtb_u_u1959 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match dtb_u_u1958 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1960, dtb_u_u1961) -> (Obj.repr ((fun (dtb_u_u1966 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1969 = ((((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u1945) dtb_u_u1946) dtb_u_u1947) dtb_u_u1948) dtb_u_u1954) dtb_u_u1955) dtb_u_u1956) dtb_u_u1957) dtb_u_u1960) dtb_u_u1966) in (match dtb_u_u1969 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1971 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1971)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1973) -> (((((((((((v_goPkgsAt_u_udirect dtb_u_u1945) dtb_u_u1946) dtb_u_u1947) dtb_u_u1948) dtb_u_u1954) dtb_u_u1955) dtb_u_u1956) dtb_u_u1957) dtb_u_u1961) ((B_dData_dList.v_append dtb_u_u1959) dtb_u_u1973)) dtb_u_u1966)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u1959) then (let dtb_u_u1974 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1976 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1977 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1976))))) else (let dtb_u_u1979 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1959)) in (Obj.repr ((fun (dtb_u_u1980 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1979)))))
  | _ -> failwith "DT: impossible branch"
))
# 865 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 878 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt = (fun (dtb_u_u1994 : string) (dtb_u_u1995 : string) (dtb_u_u1996 : string) (dtb_u_u1997 : string) (dtb_u_u2003 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2004 : int) (dtb_u_u2005 : bool) (dtb_u_u2006 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2007 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u2012 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2015 = ((v_elabFullRequested_u_udirect dtb_u_u1996) dtb_u_u2012) in (if dtb_u_u2015 then ((((((((v_fullCheckTarget_u_udirect dtb_u_u1994) dtb_u_u1995) dtb_u_u1996) dtb_u_u1997) dtb_u_u2003) dtb_u_u2006) dtb_u_u2007) dtb_u_u2012) else (let dtb_u_u2023 = (((((((v_summaryClosureMods_u_udirect dtb_u_u1994) dtb_u_u1995) dtb_u_u1996) dtb_u_u1997) dtb_u_u2003) dtb_u_u2006) dtb_u_u2012) in (let dtb_u_u2031 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1996) dtb_u_u2012) in (if dtb_u_u2031 then (((((((((((v_auditCheckAt_u_udirect dtb_u_u1994) dtb_u_u1995) dtb_u_u1996) dtb_u_u1997) dtb_u_u2003) dtb_u_u2004) dtb_u_u2005) dtb_u_u2006) dtb_u_u2023) dtb_u_u2007) dtb_u_u2012) else (let dtb_u_u2039 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1994) dtb_u_u1995) dtb_u_u1996) dtb_u_u1997) dtb_u_u2003) dtb_u_u2004) dtb_u_u2005) dtb_u_u2006) dtb_u_u2023) dtb_u_u2007) dtb_u_u2012) in (let dtb_u_u2047 = (((((((v_cleanForWrite_u_udirect dtb_u_u1994) dtb_u_u1996) dtb_u_u1997) dtb_u_u2005) dtb_u_u2006) dtb_u_u2023) dtb_u_u2012) in (((((((((v_checkAndShadowWithClean_u_udirect dtb_u_u1994) dtb_u_u1995) dtb_u_u1996) dtb_u_u1997) dtb_u_u2006) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2023))) dtb_u_u2047) (let dtb_u_u2049 = dtb_u_u2039 in (Obj.repr ((fun (dtb_u_u2050 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2049))))) dtb_u_u2012))))))))))))
# 898 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt = (fun (dtb_u_u2051 : string) (dtb_u_u2052 : string) (dtb_u_u2053 : string) (dtb_u_u2054 : string) (dtb_u_u2060 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2061 : int) (dtb_u_u2062 : bool) (dtb_u_u2063 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2064 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2065 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u2070 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2073 = (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u2051) dtb_u_u2052) dtb_u_u2053) dtb_u_u2054) dtb_u_u2060) dtb_u_u2061) dtb_u_u2063) dtb_u_u2064) dtb_u_u2070) in (match dtb_u_u2073 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2074 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u2051) dtb_u_u2053) dtb_u_u2054) dtb_u_u2063) dtb_u_u2065) dtb_u_u2070))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2075) -> (let dtb_u_u2083 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2051) dtb_u_u2053) dtb_u_u2054) dtb_u_u2063) dtb_u_u2064) dtb_u_u2070) in (match dtb_u_u2083 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2084) -> (let dtb_u_u2085 = (if dtb_u_u2062 then B_dData_dList.C_List_Nil else dtb_u_u2084) in (let dtb_u_u2086 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2063)))) else 0) in (let dtb_u_u2087 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2085)))) else 0) in ((((((((Driver_dDt_dCheck.v_dtCheckTargetIncrementalParts_u_udirect dtb_u_u2051) dtb_u_u2053) dtb_u_u2054) dtb_u_u2063) dtb_u_u2065) dtb_u_u2075) dtb_u_u2085) dtb_u_u2070))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2088 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2063)))) else 0) in (((((((Driver_dDt_dCheck.v_dtCheckTargetWithIfacesParts_u_udirect dtb_u_u2051) dtb_u_u2053) dtb_u_u2054) dtb_u_u2063) dtb_u_u2065) dtb_u_u2075) dtb_u_u2070))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 940 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt = (fun (dtb_u_u2089 : string) (dtb_u_u2090 : string) (dtb_u_u2091 : string) (dtb_u_u2092 : string) (dtb_u_u2098 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2099 : int) (dtb_u_u2100 : bool) (dtb_u_u2101 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2102 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2103 : Driver_dDt_dLoad.t_CheckTarget) -> (let dtb_u_u2104 = (Driver_dDt_dLoad.v_targetSubject dtb_u_u2103) in (let dtb_u_u2105 = (Driver_dDt_dLoad.v_targetSubjectKind dtb_u_u2103) in (let dtb_u_u2106 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u2105; " entry="; dtb_u_u2104])) else 0) in (Obj.repr ((fun (dtb_u_u2111 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2114 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u2089) dtb_u_u2090) dtb_u_u2091) dtb_u_u2092) dtb_u_u2098) dtb_u_u2099) dtb_u_u2100) dtb_u_u2101) dtb_u_u2102) dtb_u_u2103) dtb_u_u2111) in (let dtb_u_u2122 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u2089) dtb_u_u2091) dtb_u_u2092) dtb_u_u2101) dtb_u_u2103) dtb_u_u2111) in (let dtb_u_u2128 = Obj.obj ((let dtb_u_u2131 = ((((v_auditCompare dtb_u_u2105) dtb_u_u2104) (v_checkSignatureOf dtb_u_u2114)) (v_checkSignatureOf dtb_u_u2122)) in (Obj.repr ((fun (dtb_u_u2132 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2131))))) in (let dtb_u_u2133 = (dtb_u_u2128 dtb_u_u2111) in (match dtb_u_u2133 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2134) -> (let dtb_u_u2136 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2134)) in dtb_u_u2136)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2138) -> (let dtb_u_u2146 = (((((((v_cleanForWrite_u_udirect dtb_u_u2089) dtb_u_u2091) dtb_u_u2092) dtb_u_u2100) dtb_u_u2101) dtb_u_u2102) dtb_u_u2111) in (((((((((v_checkAndShadowWithClean_u_udirect dtb_u_u2089) dtb_u_u2090) dtb_u_u2091) dtb_u_u2092) dtb_u_u2101) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2102))) dtb_u_u2146) (let dtb_u_u2148 = dtb_u_u2114 in (Obj.repr ((fun (dtb_u_u2149 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2148))))) dtb_u_u2111))
  | _ -> failwith "DT: impossible branch"
))))))))))))
# 150 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1762 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1762 then (let dtb_u_u1763 = (if (scopes).f_CheckScopes_csLib then (Driver_dDt_dLoad.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry pkg))) else (Driver_dDt_dLoad.C_CheckTarget_TargetEntryNoExports ((Frontend_dPackages_dPkg.v_packageEntry pkg)))) in (let dtb_u_u1769 = Obj.obj ((if (scopes).f_CheckScopes_csApp then (((((((((v_checkUncachedAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1763) else (let dtb_u_u1772 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u1773 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1772)))))) in (let dtb_u_u1774 = (dtb_u_u1769 _u_ueffTok) in (if (B_dData_dBool.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1776 = (v_dropSecondOk dtb_u_u1774) in dtb_u_u1776) else (let dtb_u_u1778 = ((v_ownLibModuleNames raw) pkg) in (let dtb_u_u1779 = (let dtb_u_u1807 = dtb_u_u1774 in (match dtb_u_u1807 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1808) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1809) -> (match dtb_u_u1809 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1810; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1811 } -> dtb_u_u1811
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1778) = 0) then (let dtb_u_u1781 = (v_dropSecondOk dtb_u_u1774) in dtb_u_u1781) else (let dtb_u_u1790 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1791 = (if (scopes).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1778) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1779)) else false) in (if (if (B_dData_dBool.v_not dtb_u_u1790) then dtb_u_u1791 else false) then (let dtb_u_u1792 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1778)))) else 0) in (let dtb_u_u1794 = (v_dropSecondOk dtb_u_u1774) in dtb_u_u1794)) else (let dtb_u_u1803 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1778))) _u_ueffTok) in (let dtb_u_u1805 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1774)) (v_dropSecondOk dtb_u_u1803)) in dtb_u_u1805)))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (scopes).f_CheckScopes_csLib then (let dtb_u_u1813 = ((((Base_dErrorCatalog_dPackage.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dErrorCatalog_dPackage.C_PkgError_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u1813) else (let dtb_u_u1816 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1816))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1818) -> (if (B_dData_dBool.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1820 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1820) else (let dtb_u_u1829 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1818))) _u_ueffTok) in (let dtb_u_u1831 = (v_dropSecondOk dtb_u_u1829) in dtb_u_u1831)))
  | _ -> failwith "DT: impossible branch"
))))
# 723 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1847 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1847)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1849) -> (let dtb_u_u1857 = (((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1857 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1858 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1860 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1860))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1862) -> (let dtb_u_u1864 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1862))) in dtb_u_u1864)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 787 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1880 = false in dtb_u_u1880) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1883 = false in dtb_u_u1883)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1885) -> (let dtb_u_u1886 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u1894 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u1902 = (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1885))) raw) (fuel - 1)) false) v_checkScopesLib) dtb_u_u1885) _u_ueffTok) in (let dtb_u_u1904 = (match dtb_u_u1902 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1906) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1907) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1904))))
  | _ -> failwith "DT: impossible branch"
)))
# 805 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1929 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u1929 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1930) -> (let dtb_u_u1932 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1930)) in dtb_u_u1932)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1941 = (((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u1941 then ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) else (let dtb_u_u1943 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1943)))
  | _ -> failwith "DT: impossible branch"
)))
# 825 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (mc1 : int) (mc2 : Frontend_dPackages_dPkg.t_PackageContext) (mc3 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) _u_ueffTok -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1960, dtb_u_u1961) -> (let dtb_u_u1969 = ((((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1960) _u_ueffTok) in (match dtb_u_u1969 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1971 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1971)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1973) -> (((((((((((v_goPkgsAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1961) ((B_dData_dList.v_append mc5) dtb_u_u1973)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc5) then (let dtb_u_u1974 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1976 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1976)) else (let dtb_u_u1979 = (B_dData_dMaybe.C_Maybe_Just (mc5)) in dtb_u_u1979))
  | _ -> failwith "DT: impossible branch"
))
# 865 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (((((((((((v_goPkgsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil) _u_ueffTok))
# 878 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2015 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2015 then ((((((((v_fullCheckTarget_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) target) _u_ueffTok) else (let dtb_u_u2023 = (((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u2031 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2031 then (((((((((((v_auditCheckAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u2023) target) _u_ueffTok) else (let dtb_u_u2039 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u2023) target) _u_ueffTok) in (let dtb_u_u2047 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u2023) _u_ueffTok) in (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2023))) dtb_u_u2047) (let dtb_u_u2049 = dtb_u_u2039 in (Obj.repr ((fun (dtb_u_u2050 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2049))))) _u_ueffTok)))))))))
# 898 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2073 = (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u2073 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2074 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2075) -> (let dtb_u_u2083 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u2083 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2084) -> (let dtb_u_u2085 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u2084) in (let dtb_u_u2086 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u2087 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2085)))) else 0) in ((((((((Driver_dDt_dCheck.v_dtCheckTargetIncrementalParts_u_udirect nFs) nEnv) nProcess) ctx) target) dtb_u_u2075) dtb_u_u2085) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2088 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (((((((Driver_dDt_dCheck.v_dtCheckTargetWithIfacesParts_u_udirect nFs) nEnv) nProcess) ctx) target) dtb_u_u2075) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 940 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2104 = (Driver_dDt_dLoad.v_targetSubject target) in (let dtb_u_u2105 = (Driver_dDt_dLoad.v_targetSubjectKind target) in (let dtb_u_u2106 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u2105; " entry="; dtb_u_u2104])) else 0) in (let dtb_u_u2114 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) mods) target) _u_ueffTok) in (let dtb_u_u2122 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok) in (let dtb_u_u2128 = Obj.obj ((let dtb_u_u2131 = ((((v_auditCompare dtb_u_u2105) dtb_u_u2104) (v_checkSignatureOf dtb_u_u2114)) (v_checkSignatureOf dtb_u_u2122)) in (Obj.repr ((fun (dtb_u_u2132 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2131))))) in (let dtb_u_u2133 = (dtb_u_u2128 _u_ueffTok) in (match dtb_u_u2133 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2134) -> (let dtb_u_u2136 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2134)) in dtb_u_u2136)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2138) -> (let dtb_u_u2146 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u2146) (let dtb_u_u2148 = dtb_u_u2114 in (Obj.repr ((fun (dtb_u_u2149 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2148))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 109 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun (dtb_u_u2150 : string) (dtb_u_u2151 : string) (dtb_u_u2152 : string) (dtb_u_u2153 : string) (dtb_u_u2159 : bool) (dtb_u_u2160 : bool) (dtb_u_u2161 : t_CheckScopes) (dtb_u_u2162 : Frontend_dPackages_dPkg.t_Package) -> (if (B_dData_dBool.v_not (v_checkScopesAnyPackage dtb_u_u2161)) then (let dtb_u_u2164 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2165 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2164)))) else (Obj.repr ((fun (dtb_u_u2170 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2173 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u2150) dtb_u_u2152) dtb_u_u2162) dtb_u_u2170) in (match dtb_u_u2173 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2174) -> (let dtb_u_u2176 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2174)) in dtb_u_u2176)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2178) -> (let dtb_u_u2179 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u2159) dtb_u_u2178) in (let dtb_u_u2187 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u2150) dtb_u_u2151) dtb_u_u2152) dtb_u_u2153) dtb_u_u2179) dtb_u_u2170) in (((((((((((v_checkPackageAt_u_udirect dtb_u_u2150) dtb_u_u2151) dtb_u_u2152) dtb_u_u2153) dtb_u_u2179) dtb_u_u2187) 64) dtb_u_u2160) dtb_u_u2161) dtb_u_u2162) dtb_u_u2170)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 109 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (release : bool) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (if (B_dData_dBool.v_not (v_checkScopesAnyPackage scopes)) then (let dtb_u_u2164 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2164) else (let dtb_u_u2173 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u2173 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2174) -> (let dtb_u_u2176 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2174)) in dtb_u_u2176)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2178) -> (let dtb_u_u2179 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u2178) in (let dtb_u_u2187 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2179) _u_ueffTok) in (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2179) dtb_u_u2187) 64) wantWarnings) scopes) pkg) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
))))

# 717 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun (dtb_u_u2188 : string) (dtb_u_u2189 : string) (dtb_u_u2190 : string) (dtb_u_u2191 : string) (dtb_u_u2197 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2198 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2203 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2206 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u2188) dtb_u_u2189) dtb_u_u2190) dtb_u_u2191) dtb_u_u2197) dtb_u_u2203) in (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u2188) dtb_u_u2189) dtb_u_u2190) dtb_u_u2191) dtb_u_u2206) 64) dtb_u_u2197) dtb_u_u2198) dtb_u_u2203))))))

# 717 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2206 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2206) 64) ctx) mods) _u_ueffTok)))

# 1416 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u2207 : string) (dtb_u_u2208 : string) (dtb_u_u2209 : string) (dtb_u_u2210 : string) (dtb_u_u2216 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2221 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2224 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2207) dtb_u_u2208) dtb_u_u2209) dtb_u_u2210) dtb_u_u2216) dtb_u_u2221) in (let dtb_u_u2232 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u2207) dtb_u_u2208) dtb_u_u2209) dtb_u_u2210) dtb_u_u2216) dtb_u_u2224) dtb_u_u2221) in (let dtb_u_u2234 = { f_SplitInputs_siClosure = dtb_u_u2224; f_SplitInputs_siDepIfaces = dtb_u_u2232 } in dtb_u_u2234)))))))

# 1416 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2224 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2232 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2224) _u_ueffTok) in (let dtb_u_u2234 = { f_SplitInputs_siClosure = dtb_u_u2224; f_SplitInputs_siDepIfaces = dtb_u_u2232 } in dtb_u_u2234))))

# 231 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u2236 : string) (dtb_u_u2237 : string) (dtb_u_u2238 : string) (dtb_u_u2239 : string) (dtb_u_u2240 : string) (dtb_u_u2247 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2248 : string) (dtb_u_u2249 : bool) (dtb_u_u2250 : string) -> (Obj.repr ((fun (dtb_u_u2255 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2258 = ((((((v_splitInputsOf_u_udirect dtb_u_u2236) dtb_u_u2238) dtb_u_u2239) dtb_u_u2240) dtb_u_u2247) dtb_u_u2255) in (((((((((((v_compileToDirGiven_u_udirect dtb_u_u2236) dtb_u_u2237) dtb_u_u2238) dtb_u_u2239) dtb_u_u2240) dtb_u_u2258) dtb_u_u2247) dtb_u_u2248) dtb_u_u2249) dtb_u_u2250) dtb_u_u2255))))))

# 231 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2258 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((((((((v_compileToDirGiven_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2258) ctx) entry) printResult) outDir) _u_ueffTok)))

# 73 "Vuna/Compiler/Driver/Compile.vuna"
let v_csLib = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__357; f_CheckScopes_csApp = dtb__358; f_CheckScopes_csTests = dtb__359 } -> dtb__357
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Driver/Compile.vuna"
let v_csApp = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__360; f_CheckScopes_csApp = dtb__361; f_CheckScopes_csTests = dtb__362 } -> dtb__361
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Driver/Compile.vuna"
let v_csTests = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__363; f_CheckScopes_csApp = dtb__364; f_CheckScopes_csTests = dtb__365 } -> dtb__365
  | _ -> failwith "DT: impossible branch"
))

# 1412 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__366; f_SplitInputs_siDepIfaces = dtb__367 } -> dtb__366
  | _ -> failwith "DT: impossible branch"
))

# 1413 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__368; f_SplitInputs_siDepIfaces = dtb__369 } -> dtb__369
  | _ -> failwith "DT: impossible branch"
))
