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

# 657 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModsOfRoots = (fun (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((B_dData_dList.v_filter (v_closureModOfRoot (Frontend_dPackages_dPkg.v_rootName r))) raw))) roots))

# 694 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 697 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 724 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmName)

# 727 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosureGraph.t_ClosureMod) (b : Loader_dClosureGraph.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 734 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) (b : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> ((v_closureOrderLess (B_dData_dTuple_dOps.v_firstOf a)) (B_dData_dTuple_dOps.v_firstOf b)))

# 737 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 740 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = p))

# 743 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__92, dtb__93) -> (if ((B_dData_dList.v_memName (dtb__92).Loader_dClosureGraph.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__93) mc1) else ((v_distinctPkgs dtb__93) (B_dData_dList.C_List__x58__x58_ ((dtb__92).Loader_dClosureGraph.f_ClosureMod_cmPkg, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 749 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u536 : string) (dtb_u_u537 : string) (dtb_u_u541 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u542 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u542 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u543, dtb_u_u544) -> (Obj.repr ((fun (dtb_u_u549 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u552 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u536) dtb_u_u537) dtb_u_u541) dtb_u_u543) dtb_u_u549) in (let dtb_u_u560 = (((((v_probePairs_u_udirect dtb_u_u536) dtb_u_u537) dtb_u_u541) dtb_u_u544) dtb_u_u549) in (match dtb_u_u552 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u568 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u549) in (let dtb_u_u570 = dtb_u_u560 in dtb_u_u570))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u572) -> (let dtb_u_u580 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u549) in (let dtb_u_u582 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u543; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u572 }, dtb_u_u560)) in dtb_u_u582))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u585 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u586 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u585))))
  | _ -> failwith "DT: impossible branch"
))
# 749 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u543, dtb_u_u544) -> (let dtb_u_u552 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u543) _u_ueffTok) in (let dtb_u_u560 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u544) _u_ueffTok) in (match dtb_u_u552 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u568 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u570 = dtb_u_u560 in dtb_u_u570))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u572) -> (let dtb_u_u580 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u582 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u543; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u572 }, dtb_u_u560)) in dtb_u_u582))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u585 = B_dData_dList.C_List_Nil in dtb_u_u585)
  | _ -> failwith "DT: impossible branch"
))

# 766 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__105, dtb__106) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__105) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__105)) else ((v_findDepPackage mc0) dtb__106))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 831 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (if ((B_dData_dList.v_memName dtb__107) dtb__108) then true else (v_duplicateNamesOf dtb__108))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 828 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic pair))))) pairs)))

# 845 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__109, dtb__110) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__109) = mc0) then (dtb__109).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__110))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 857 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dLoc.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextAllRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 946 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u601 : string) -> (Obj.repr ((fun (dtb_u_u608 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u611 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u601) "VUNA_ELAB_FULL") dtb_u_u608) in (let dtb_u_u613 = (dtb_u_u611 = "1") in dtb_u_u613))))))

# 946 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u611 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u613 = (dtb_u_u611 = "1") in dtb_u_u613)))

# 954 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u615 : string) -> (Obj.repr ((fun (dtb_u_u622 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u625 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u615) "VUNA_IFACE_AUDIT") dtb_u_u622) in (let dtb_u_u627 = (dtb_u_u625 = "1") in dtb_u_u627))))))

# 954 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u625 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u627 = (dtb_u_u625 = "1") in dtb_u_u627)))

# 964 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__115) -> ("err\n" ^ (Base_dDiagnostic.v_diagText dtb__115))
  | Base_dDiagnostic.C_Check_OkC (dtb__116) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 970 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__117) -> ("err\n" ^ (Base_dDiagnostic.v_diagText dtb__117))
  | Base_dDiagnostic.C_Check_OkC (dtb__118) -> ("ok\n" ^ ((Base_dEncoding.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dTuple_dOps.v_firstOf dtb__118)))
  | _ -> failwith "DT: impossible branch"
))

# 974 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) dtb__120) B_dData_dList.C_List_Nil) then dtb__119 else (String.concat "" [dtb__119; "\n"; (v_joinLines dtb__120)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 980 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 1001 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u642 : string) (dtb_u_u643 : string) (dtb_u_u644 : string) (dtb_u_u649 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u650 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u649).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u655 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u658 = (((((Driver_dCompile_dBuildMeta.v_depIdentitiesEff_u_udirect dtb_u_u642) dtb_u_u643) dtb_u_u644) dtb_u_u649) dtb_u_u655) in (let dtb_u_u666 = (((Loader_dCompilerId.v_compilerTagEff_u_udirect dtb_u_u642) dtb_u_u643) dtb_u_u655) in (let dtb_u_u668 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u650); "|"; dtb_u_u666; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dBuildMeta.v_pairText) dtb_u_u658))])) in dtb_u_u668))))))))

# 1001 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u650 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u658 = (((((Driver_dCompile_dBuildMeta.v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u666 = (((Loader_dCompilerId.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u668 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u650); "|"; dtb_u_u666; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dBuildMeta.v_pairText) dtb_u_u658))])) in dtb_u_u668)))))

# 494 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u670 : string) (dtb_u_u671 : string) (dtb_u_u672 : string) (dtb_u_u677 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u682 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u685 = (((((v_packageEnvHash_u_udirect dtb_u_u670) dtb_u_u671) dtb_u_u672) dtb_u_u677) dtb_u_u682) in (let dtb_u_u686 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u677); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u677); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u677)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u685); Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude dtb_u_u677) } in (let dtb_u_u706 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u694 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u699 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u702 = (((((v_packageEnvHash_u_udirect dtb_u_u670) dtb_u_u671) dtb_u_u672) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u694)) dtb_u_u699) in (let dtb_u_u704 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u694); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u694); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u694)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u702); Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u694) } in dtb_u_u704))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u677)) dtb_u_u682) in (let dtb_u_u708 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u686, dtb_u_u706)) in dtb_u_u708))))))))

# 494 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u685 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u686 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u685); Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude = (v_contextImplicitPrelude ctx) } in (let dtb_u_u706 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u694 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u699 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u702 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u694)) dtb_u_u699) in (let dtb_u_u704 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u694); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u694); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u694)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u702); Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude = (Frontend_dPackages_dPkg.v_packageImplicitPrelude dtb_u_u694) } in dtb_u_u704))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u708 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u686, dtb_u_u706)) in dtb_u_u708)))))

# 594 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u710 : string) (dtb_u_u711 : string) (dtb_u_u712 : string) (dtb_u_u713 : string) (dtb_u_u719 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u724 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u727 = (((((v_pkgTableEff_u_udirect dtb_u_u710) dtb_u_u712) dtb_u_u713) dtb_u_u719) dtb_u_u724) in (((((((v_ifaceModsWithEff_u_udirect dtb_u_u710) dtb_u_u711) dtb_u_u712) dtb_u_u713) dtb_u_u719) dtb_u_u727) dtb_u_u724))))))

# 594 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u727 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (((((((v_ifaceModsWithEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u727) _u_ueffTok)))

# 646 "Vuna/Compiler/Driver/Compile.vuna"
let v_rawClosureModsEff = (fun (dtb_u_u728 : string) (dtb_u_u729 : string) (dtb_u_u730 : string) (dtb_u_u731 : string) (dtb_u_u737 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u742 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u745 = (((((v_pkgTableEff_u_udirect dtb_u_u728) dtb_u_u730) dtb_u_u731) dtb_u_u737) dtb_u_u742) in (let dtb_u_u753 = (((((((v_scanClosureModsEff_u_udirect dtb_u_u728) dtb_u_u729) dtb_u_u730) dtb_u_u731) dtb_u_u737) dtb_u_u745) dtb_u_u742) in (let dtb_u_u755 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u753) in dtb_u_u755)))))))

# 646 "Vuna/Compiler/Driver/Compile.vuna"
let v_rawClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u745 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u753 = (((((((v_scanClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u745) _u_ueffTok) in (let dtb_u_u755 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u753) in dtb_u_u755))))

# 661 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextIfaceModsEff = (fun (dtb_u_u757 : string) (dtb_u_u758 : string) (dtb_u_u759 : string) (dtb_u_u760 : string) (dtb_u_u766 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u767 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u772 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u775 = (((((v_pkgTableEff_u_udirect dtb_u_u757) dtb_u_u759) dtb_u_u760) dtb_u_u767) dtb_u_u772) in (let dtb_u_u777 = ((v_ifaceModsWithRaw dtb_u_u775) ((v_closureModsOfRoots dtb_u_u766) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u767))) in dtb_u_u777))))))

# 661 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextIfaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u775 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u777 = ((v_ifaceModsWithRaw dtb_u_u775) ((v_closureModsOfRoots raw) (Frontend_dPackages_dPkg.v_contextAllRoots ctx))) in dtb_u_u777)))

# 669 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u779 : string) (dtb_u_u780 : string) (dtb_u_u781 : string) (dtb_u_u782 : string) (dtb_u_u788 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u789 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u789).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u791 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u792 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u791))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u793) -> ((((((v_contextIfaceModsEff dtb_u_u779) dtb_u_u780) dtb_u_u781) dtb_u_u782) dtb_u_u788) dtb_u_u789)
  | _ -> failwith "DT: impossible branch"
))

# 669 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u791 = B_dData_dList.C_List_Nil in dtb_u_u791)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u793) -> (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 688 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u794 : string) (dtb_u_u795 : string) (dtb_u_u796 : string) (dtb_u_u797 : string) (dtb_u_u803 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u808 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u811 = ((((((v_ifaceModsEff_u_udirect dtb_u_u794) dtb_u_u795) dtb_u_u796) dtb_u_u797) dtb_u_u803) dtb_u_u808) in (((((Driver_dCompile_dIfaceStore.v_readStateListInEff_u_udirect dtb_u_u794) dtb_u_u796) dtb_u_u803) dtb_u_u811) dtb_u_u808))))))

# 688 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u811 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((Driver_dCompile_dIfaceStore.v_readStateListInEff_u_udirect nFs) nEnv) ctx) dtb_u_u811) _u_ueffTok)))

# 990 "Vuna/Compiler/Driver/Compile.vuna"
let v_depStateKeyTable = (fun (dtb_u_u812 : string) (dtb_u_u813 : string) (dtb_u_u814 : string) (dtb_u_u815 : string) (dtb_u_u821 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u826 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u829 = ((((((v_ifaceModsEff_u_udirect dtb_u_u812) dtb_u_u813) dtb_u_u814) dtb_u_u815) dtb_u_u821) dtb_u_u826) in (let dtb_u_u831 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u821) dtb_u_u829)) in dtb_u_u831))))))

# 990 "Vuna/Compiler/Driver/Compile.vuna"
let v_depStateKeyTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u829 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u831 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u829)) in dtb_u_u831)))

# 1027 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModState = (fun (dtb_u_u833 : string) (dtb_u_u834 : string) (dtb_u_u835 : string) (dtb_u_u840 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u841 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u846 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u849 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect dtb_u_u833) dtb_u_u834) dtb_u_u840) dtb_u_u841) dtb_u_u846) in (if dtb_u_u849 then (let dtb_u_u857 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u833) dtb_u_u834) dtb_u_u840) dtb_u_u841) dtb_u_u846) in (let dtb_u_u859 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u841; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u857 } in dtb_u_u859)) else (let dtb_u_u862 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u841; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u862)))))))

# 1027 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModState_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u849 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (if dtb_u_u849 then (let dtb_u_u857 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u859 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u857 } in dtb_u_u859)) else (let dtb_u_u862 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u862))))

# 1058 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readStates = (fun (mc0 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__148, dtb__149) -> (match (B_dData_dTuple_dOps.v_secondOf dtb__148) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readStates dtb__149)
  | B_dData_dMaybe.C_Maybe_Just (dtb__150) -> (B_dData_dList.C_List__x58__x58_ (dtb__150, (v_readStates dtb__149)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1076 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (if ((B_dData_dString.v_startsWith (dtb__151 ^ ".")) mc1) then true else ((v_fromDirty dtb__152) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1071 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (if ((v_fromDirty mc0) (dtb__153).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__154))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1068 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string B_dData_dList.t_List) (mi : Driver_dIface.t_ModuleState) -> ((v_anyExportFrom dirty) (Driver_dIface.v_msExportsOf mi)))

# 1083 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1092 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string B_dData_dList.t_List) (cands : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)))) cands)))

# 1045 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u887 : string) (dtb_u_u888 : string) (dtb_u_u889 : string) (dtb_u_u894 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u895 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u900 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u903 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u887) dtb_u_u888) dtb_u_u889) dtb_u_u894)) ((v_selfModsOf dtb_u_u894) dtb_u_u895)) dtb_u_u900) in (let dtb_u_u904 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf dtb_u_u894) dtb_u_u895)) in (let dtb_u_u905 = (v_readStates dtb_u_u903) in (let dtb_u_u906 = ((B_dData_dList.v_filter (fun (dtb_u_u911 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u911) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u905))))) dtb_u_u904) in (let dtb_u_u907 = ((v_collectClean dtb_u_u906) dtb_u_u905) in (let dtb_u_u909 = (if ((B_dData_dList.v_length dtb_u_u907) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u907))) in dtb_u_u909))))))))))

# 1045 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u903 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u904 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u905 = (v_readStates dtb_u_u903) in (let dtb_u_u906 = ((B_dData_dList.v_filter (fun (dtb_u_u911 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u911) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u905))))) dtb_u_u904) in (let dtb_u_u907 = ((v_collectClean dtb_u_u906) dtb_u_u905) in (let dtb_u_u909 = (if ((B_dData_dList.v_length dtb_u_u907) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u907))) in dtb_u_u909)))))))

# 383 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u912 : string) (dtb_u_u913 : string) (dtb_u_u914 : string) (dtb_u_u915 : string) (dtb_u_u921 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u922 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u927 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u930 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u912) dtb_u_u914) dtb_u_u915) dtb_u_u921) (dtb_u_u922).f_SplitInputs_siClosure) dtb_u_u927) in (let dtb_u_u932 = (match dtb_u_u930 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u934) -> dtb_u_u934
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u932))))))

# 383 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u930 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u932 = (match dtb_u_u930 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u934) -> dtb_u_u934
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u932)))

# 1038 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u935 : string) (dtb_u_u936 : string) (dtb_u_u937 : string) (dtb_u_u938 : string) (dtb_u_u944 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u949 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u952 = ((((((v_ifaceModsEff_u_udirect dtb_u_u935) dtb_u_u936) dtb_u_u937) dtb_u_u938) dtb_u_u944) dtb_u_u949) in ((((((v_ownCleanInfoWith_u_udirect dtb_u_u935) dtb_u_u937) dtb_u_u938) dtb_u_u944) dtb_u_u952) dtb_u_u949))))))

# 1038 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u952 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u952) _u_ueffTok)))

# 1099 "Vuna/Compiler/Driver/Compile.vuna"
let v_modNameIn = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosureGraph.f_ClosureMod_cmName) names))

# 1103 "Vuna/Compiler/Driver/Compile.vuna"
let v_missReasonOf = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "no-iface"
  | B_dData_dMaybe.C_Maybe_Just (dtb__162) -> dtb__162
  | _ -> failwith "DT: impossible branch"
))

# 1108 "Vuna/Compiler/Driver/Compile.vuna"
let v_missPairEff = (fun (dtb_u_u957 : string) (dtb_u_u958 : string) (dtb_u_u962 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u963 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u968 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u971 = (((((Driver_dCompile_dIfaceStore.v_stateMissReasonEff_u_udirect dtb_u_u957) dtb_u_u958) dtb_u_u962) dtb_u_u963) dtb_u_u968) in (let dtb_u_u973 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u963).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (v_missReasonOf dtb_u_u971) } in dtb_u_u973))))))

# 1108 "Vuna/Compiler/Driver/Compile.vuna"
let v_missPairEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u971 = (((((Driver_dCompile_dIfaceStore.v_stateMissReasonEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u973 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (v_missReasonOf dtb_u_u971) } in dtb_u_u973)))

# 1120 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u975 : string) (dtb_u_u976 : string) (dtb_u_u977 : string) (dtb_u_u978 : string) (dtb_u_u984 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u989 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u992 = ((((((v_ifaceModsEff_u_udirect dtb_u_u975) dtb_u_u976) dtb_u_u977) dtb_u_u978) dtb_u_u984) dtb_u_u989) in (let dtb_u_u1000 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u975) dtb_u_u977) dtb_u_u978) dtb_u_u984)) ((v_selfModsOf dtb_u_u984) dtb_u_u992)) dtb_u_u989) in (let dtb_u_u1001 = ((v_selfModsOf dtb_u_u984) dtb_u_u992) in (let dtb_u_u1002 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u1001) in (let dtb_u_u1003 = (v_readStates dtb_u_u1000) in (let dtb_u_u1004 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1003) in (let dtb_u_u1005 = ((B_dData_dList.v_filter (fun (dtb_u_u1029 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1029) dtb_u_u1004)))) dtb_u_u1002) in (let dtb_u_u1006 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1003) + 1)) B_dData_dList.C_List_Nil) dtb_u_u1003) in (let dtb_u_u1007 = ((B_dData_dList.v_filter (fun (dtb_u_u1028 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1028) dtb_u_u1005)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1028) dtb_u_u1006)) else false))) dtb_u_u1002) in (let dtb_u_u1008 = ((B_dData_dList.v_filter (fun (dtb_u_u1027 : string) -> ((B_dData_dList.v_memName dtb_u_u1027) dtb_u_u1006))) dtb_u_u1002) in (let dtb_u_u1009 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u984) in (let dtb_u_u1010 = ((B_dData_dList.v_filter (v_modNameIn dtb_u_u1005)) dtb_u_u1001) in (let dtb_u_u1018 = (((Base_dWalk.v_mapEff_u_udirect (((v_missPairEff dtb_u_u975) dtb_u_u977) dtb_u_u984)) dtb_u_u1010) dtb_u_u989) in (let dtb_u_u1019 = ((B_dData_dList.v_map (fun (dtb_u_u1026 : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" ["explain "; dtb_u_u1009; " "; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1026))); " stale:"; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1026)))]))) dtb_u_u1018) in (let dtb_u_u1020 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1024 : string) -> (String.concat "" ["explain "; dtb_u_u1009; " "; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u1024)); " hit"]))) dtb_u_u1007)) ((B_dData_dList.v_append dtb_u_u1019) ((B_dData_dList.v_map (fun (dtb_u_u1025 : string) -> (String.concat "" ["explain "; dtb_u_u1009; " "; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u1025)); " stale:reexport-dirty"]))) dtb_u_u1008))) in (let dtb_u_u1022 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) dtb_u_u1020) in dtb_u_u1022))))))))))))))))))))

# 1120 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u992 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1000 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u992)) _u_ueffTok) in (let dtb_u_u1001 = ((v_selfModsOf ctx) dtb_u_u992) in (let dtb_u_u1002 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u1001) in (let dtb_u_u1003 = (v_readStates dtb_u_u1000) in (let dtb_u_u1004 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1003) in (let dtb_u_u1005 = ((B_dData_dList.v_filter (fun (dtb_u_u1029 : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1029) dtb_u_u1004)))) dtb_u_u1002) in (let dtb_u_u1006 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1003) + 1)) B_dData_dList.C_List_Nil) dtb_u_u1003) in (let dtb_u_u1007 = ((B_dData_dList.v_filter (fun (dtb_u_u1028 : string) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1028) dtb_u_u1005)) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb_u_u1028) dtb_u_u1006)) else false))) dtb_u_u1002) in (let dtb_u_u1008 = ((B_dData_dList.v_filter (fun (dtb_u_u1027 : string) -> ((B_dData_dList.v_memName dtb_u_u1027) dtb_u_u1006))) dtb_u_u1002) in (let dtb_u_u1009 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1010 = ((B_dData_dList.v_filter (v_modNameIn dtb_u_u1005)) dtb_u_u1001) in (let dtb_u_u1018 = (((Base_dWalk.v_mapEff_u_udirect (((v_missPairEff nFs) nEnv) ctx)) dtb_u_u1010) _u_ueffTok) in (let dtb_u_u1019 = ((B_dData_dList.v_map (fun (dtb_u_u1026 : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" ["explain "; dtb_u_u1009; " "; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1026))); " stale:"; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1026)))]))) dtb_u_u1018) in (let dtb_u_u1020 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1024 : string) -> (String.concat "" ["explain "; dtb_u_u1009; " "; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u1024)); " hit"]))) dtb_u_u1007)) ((B_dData_dList.v_append dtb_u_u1019) ((B_dData_dList.v_map (fun (dtb_u_u1025 : string) -> (String.concat "" ["explain "; dtb_u_u1009; " "; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u1025)); " stale:reexport-dirty"]))) dtb_u_u1008))) in (let dtb_u_u1022 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_u771918f7a616b309_uString) dtb_u_u1020) in dtb_u_u1022)))))))))))))))))

# 1143 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1143 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((((((v_explainContextEff_u_udirect nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok))

# 1147 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1147 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok))

# 1172 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u1049 : string) (dtb_u_u1050 : string) (dtb_u_u1054 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1059 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1062 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u1050) (dtb_u_u1054).Loader_dClosureGraph.f_ClosureMod_cmPath) dtb_u_u1059) in (let dtb_u_u1068 = Obj.obj ((((fun dtb_u_u1072 dtb_u_u1073 -> (Obj.repr ((fun (dtb_u_u1074 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1075 = Obj.obj (dtb_u_u1073) in (dtb_u_u1072 (dtb_u_u1075 dtb_u_u1074))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1049) dtb_u_u1062))) in (let dtb_u_u1076 = (dtb_u_u1068 dtb_u_u1059) in (let dtb_u_u1082 = Obj.obj ((((fun dtb_u_u1086 dtb_u_u1087 -> (Obj.repr ((fun (dtb_u_u1088 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1089 = Obj.obj (dtb_u_u1087) in (dtb_u_u1086 (dtb_u_u1089 dtb_u_u1088))))))) (fun (dtb_u_u1090 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1090))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1049) dtb_u_u1062))) in (let dtb_u_u1091 = (dtb_u_u1082 dtb_u_u1059) in (let dtb_u_u1093 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1054).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1062; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u1054).Loader_dClosureGraph.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1076; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1091 } } in dtb_u_u1093))))))))))

# 1172 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1062 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosureGraph.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u1068 = Obj.obj ((((fun dtb_u_u1072 dtb_u_u1073 -> (Obj.repr ((fun (dtb_u_u1074 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1075 = Obj.obj (dtb_u_u1073) in (dtb_u_u1072 (dtb_u_u1075 dtb_u_u1074))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u1062))) in (let dtb_u_u1076 = (dtb_u_u1068 _u_ueffTok) in (let dtb_u_u1082 = Obj.obj ((((fun dtb_u_u1086 dtb_u_u1087 -> (Obj.repr ((fun (dtb_u_u1088 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1089 = Obj.obj (dtb_u_u1087) in (dtb_u_u1086 (dtb_u_u1089 dtb_u_u1088))))))) (fun (dtb_u_u1090 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1090))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u1062))) in (let dtb_u_u1091 = (dtb_u_u1082 _u_ueffTok) in (let dtb_u_u1093 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1062; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1076; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1091 } } in dtb_u_u1093)))))))

# 1169 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1169 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (((Base_dWalk.v_mapEff_u_udirect ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)) _u_ueffTok))

# 1187 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__179) -> true
  | _ -> failwith "DT: impossible branch"
))

# 676 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u1104 : string) (dtb_u_u1105 : string) (dtb_u_u1106 : string) (dtb_u_u1107 : string) (dtb_u_u1113 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1114 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1114) = "") then (let dtb_u_u1116 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1117 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1116)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u1114)) then (let dtb_u_u1119 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1120 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1119)))) else (Obj.repr ((fun (dtb_u_u1125 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1128 = (((((((v_contextIfaceModsEff_u_udirect dtb_u_u1104) dtb_u_u1105) dtb_u_u1106) dtb_u_u1107) dtb_u_u1113) dtb_u_u1114) dtb_u_u1125) in (let dtb_u_u1130 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1128)) in dtb_u_u1130))))))))

# 676 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1116 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1116) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1119 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1119) else (let dtb_u_u1128 = (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u1130 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1128)) in dtb_u_u1130)))))

# 1194 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string B_dData_dList.t_List) (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosureGraph.f_ClosureMod_cmName) names))

# 836 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__182)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 801 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u1139 : string) (dtb_u_u1140 : string) (dtb_u_u1144 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1145 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1146 : string) -> (Obj.repr ((fun (dtb_u_u1151 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1154 = (((((v_probePairs_u_udirect dtb_u_u1139) dtb_u_u1140) dtb_u_u1144) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u1146)) dtb_u_u1145)) dtb_u_u1151) in (let dtb_u_u1155 = ((B_dData_dList.v_map (fun (dtb_u_u1160 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1160))))) dtb_u_u1154) in (let dtb_u_u1156 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf dtb_u_u1144) dtb_u_u1146) dtb_u_u1145)) in (let dtb_u_u1158 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1156) dtb_u_u1155) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1154))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1158))))))))

# 801 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1154 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u1155 = ((B_dData_dList.v_map (fun (dtb_u_u1160 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1160))))) dtb_u_u1154) in (let dtb_u_u1156 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u1158 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1156) dtb_u_u1155) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1154))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1158)))))

# 1203 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (own : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__185) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__185) with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__186) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__186)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1214 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u1165 : string) -> (Obj.repr ((fun (dtb_u_u1172 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1175 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1165) "VUNA_IFACE_WRITE") dtb_u_u1172) in (let dtb_u_u1177 = (dtb_u_u1175 <> "0") in dtb_u_u1177))))))

# 1214 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1175 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u1177 = (dtb_u_u1175 <> "0") in dtb_u_u1177)))

# 1319 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (if ((B_dData_dList.v_memName (dtb__189).Loader_dClosureGraph.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__190) mc1) else (B_dData_dList.C_List__x58__x58_ ((dtb__189).Loader_dClosureGraph.f_ClosureMod_cmName, ((v_missingNamesOf dtb__190) mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1336 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__191, dtb__192) -> (let h = (Driver_dIface.v_msIfaceHashOf dtb__191) in (let h2 = (Driver_dIface.v_hashOfIface dtb__191) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_msNameOf dtb__191); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dCompilerObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__192) else false)))))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1356 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u1190 : string) -> (Obj.repr ((fun (dtb_u_u1197 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1200 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1190) "VUNA_IFACE_SELFTEST") dtb_u_u1197) in (let dtb_u_u1202 = (dtb_u_u1200 = "1") in dtb_u_u1202))))))

# 1356 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1200 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u1202 = (dtb_u_u1200 = "1") in dtb_u_u1202)))

# 1153 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u1204 : string) (dtb_u_u1207 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun (dtb_u_u1212 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1215 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1204) dtb_u_u1212) in (let dtb_u_u1217 = (if dtb_u_u1215 then ((Driver_dIface.v_hashOfIface dtb_u_u1207) = (Driver_dIface.v_msIfaceHashOf dtb_u_u1207)) else true) in dtb_u_u1217))))))

# 1153 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u1215 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1217 = (if dtb_u_u1215 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_msIfaceHashOf m)) else true) in dtb_u_u1217)))

# 1330 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u1219 : string) (dtb_u_u1222 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1227 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1230 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1219) dtb_u_u1227) in (let dtb_u_u1232 = (if dtb_u_u1230 then (v_ifaceSelfCheckGo dtb_u_u1222) else true) in dtb_u_u1232))))))

# 1330 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1230 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1232 = (if dtb_u_u1230 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u1232)))

# 1227 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u1234 : string) (dtb_u_u1235 : string) (dtb_u_u1236 : string) (dtb_u_u1237 : string) (dtb_u_u1243 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1244 : Driver_dDt_dCheck.t_CheckedPackage) (dtb_u_u1245 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1246 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1243) = "") then (let dtb_u_u1248 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1249 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1248)))) else (if (B_dData_dBool.v_not (v_shadowAllowed dtb_u_u1243)) then (let dtb_u_u1251 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1252 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1251)))) else (Obj.repr ((fun (dtb_u_u1257 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1260 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect dtb_u_u1234) dtb_u_u1236) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1243)) dtb_u_u1257) in (let dtb_u_u1261 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1269 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1235) dtb_u_u1257) in (let dtb_u_u1275 = Obj.obj ((match dtb_u_u1245 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1277) -> (let dtb_u_u1279 = dtb_u_u1277 in (Obj.repr ((fun (dtb_u_u1280 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1279))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u1234) dtb_u_u1235) dtb_u_u1236) dtb_u_u1237) dtb_u_u1243)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1281 = (dtb_u_u1275 dtb_u_u1257) in (let dtb_u_u1289 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1235) dtb_u_u1257) in (let dtb_u_u1297 = (((((v_ownSourceInfos_u_udirect dtb_u_u1234) dtb_u_u1236) dtb_u_u1243) dtb_u_u1281) dtb_u_u1257) in (let dtb_u_u1305 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1235) dtb_u_u1257) in (let dtb_u_u1306 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1243) dtb_u_u1281)) in (let dtb_u_u1307 = ((v_selfModsOf dtb_u_u1243) dtb_u_u1281) in (let dtb_u_u1308 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1246) in (let dtb_u_u1309 = ((v_exportedOwnOf dtb_u_u1243) dtb_u_u1307) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1243)) dtb_u_u1297) dtb_u_u1306) (dtb_u_u1244).Driver_dDt_dCheck.f_CheckedPackage_checkedInherited) dtb_u_u1246) (dtb_u_u1244).Driver_dDt_dCheck.f_CheckedPackage_checkedModules) (dtb_u_u1244).Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1244).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u1243)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1310) -> (let dtb_u_u1311 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiagnostic.v_diagText dtb_u_u1310))) else 0) in (let dtb_u_u1313 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1313))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1315) -> (let dtb_u_u1323 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1235) dtb_u_u1257) in (let dtb_u_u1324 = ((v_missingNamesOf dtb_u_u1309) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1315)) in (let dtb_u_u1325 = ((B_dData_dList.v_filter (fun (dtb_u_u1371 : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1371)) dtb_u_u1308)))) dtb_u_u1315) in (let dtb_u_u1326 = (Frontend_dPackages_dPkg.v_contextIsTest dtb_u_u1243) in (if (if ((B_dData_dList.v_length dtb_u_u1324) > 0) then (B_dData_dBool.v_not dtb_u_u1326) else false) then (let dtb_u_u1327 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1307)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1309)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1315)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1324)])) else 0) in (let dtb_u_u1329 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1329)) else (let dtb_u_u1338 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u1236) dtb_u_u1325) dtb_u_u1257) in (if (B_dData_dBool.v_not dtb_u_u1338) then (let dtb_u_u1339 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1325)))) else 0) in (let dtb_u_u1341 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1315)) in dtb_u_u1341)) else (let dtb_u_u1350 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u1257) in (let dtb_u_u1358 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect dtb_u_u1234) dtb_u_u1236) dtb_u_u1243) dtb_u_u1307) dtb_u_u1325) dtb_u_u1257) in (let dtb_u_u1366 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1235) dtb_u_u1257) in (let dtb_u_u1367 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1358); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1315)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1307)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1289 - dtb_u_u1269) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1305 - dtb_u_u1289) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1323 - dtb_u_u1305) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1366 - dtb_u_u1323) / 1000)); "ms"])) else 0) in (let dtb_u_u1369 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1315)) in dtb_u_u1369))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1227 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt_dCheck.t_CheckedPackage) (pre : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1248 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1248) else (if (B_dData_dBool.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1251 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1251) else (let dtb_u_u1260 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u1261 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1269 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1275 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1277) -> (let dtb_u_u1279 = dtb_u_u1277 in (Obj.repr ((fun (dtb_u_u1280 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1279))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1281 = (dtb_u_u1275 _u_ueffTok) in (let dtb_u_u1289 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1297 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u1281) _u_ueffTok) in (let dtb_u_u1305 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1306 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1281)) in (let dtb_u_u1307 = ((v_selfModsOf ctx) dtb_u_u1281) in (let dtb_u_u1308 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) clean) in (let dtb_u_u1309 = ((v_exportedOwnOf ctx) dtb_u_u1307) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1297) dtb_u_u1306) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedModules) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1310) -> (let dtb_u_u1311 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiagnostic.v_diagText dtb_u_u1310))) else 0) in (let dtb_u_u1313 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1313))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1315) -> (let dtb_u_u1323 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1324 = ((v_missingNamesOf dtb_u_u1309) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1315)) in (let dtb_u_u1325 = ((B_dData_dList.v_filter (fun (dtb_u_u1371 : Driver_dIface.t_ModuleState) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1371)) dtb_u_u1308)))) dtb_u_u1315) in (let dtb_u_u1326 = (Frontend_dPackages_dPkg.v_contextIsTest ctx) in (if (if ((B_dData_dList.v_length dtb_u_u1324) > 0) then (B_dData_dBool.v_not dtb_u_u1326) else false) then (let dtb_u_u1327 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1307)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1309)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1315)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1324)])) else 0) in (let dtb_u_u1329 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1329)) else (let dtb_u_u1338 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u1325) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1338) then (let dtb_u_u1339 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1325)))) else 0) in (let dtb_u_u1341 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1315)) in dtb_u_u1341)) else (let dtb_u_u1350 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u1358 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect nFs) nEnv) ctx) dtb_u_u1307) dtb_u_u1325) _u_ueffTok) in (let dtb_u_u1366 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1367 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1358); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1315)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1307)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1289 - dtb_u_u1269) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1305 - dtb_u_u1289) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1323 - dtb_u_u1305) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1366 - dtb_u_u1323) / 1000)); "ms"])) else 0) in (let dtb_u_u1369 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1315)) in dtb_u_u1369))))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1221 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u1372 : string) (dtb_u_u1373 : string) (dtb_u_u1374 : string) (dtb_u_u1375 : string) (dtb_u_u1381 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1382 : Driver_dDt_dCheck.t_CheckedPackage) (dtb_u_u1383 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1384 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1389 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1392 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u1374) dtb_u_u1389) in (if (B_dData_dBool.v_not dtb_u_u1392) then (let dtb_u_u1394 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1394) else (((((((((v_writeIfaceShadowGo_u_udirect dtb_u_u1372) dtb_u_u1373) dtb_u_u1374) dtb_u_u1375) dtb_u_u1381) dtb_u_u1382) dtb_u_u1383) dtb_u_u1384) dtb_u_u1389)))))))

# 1221 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt_dCheck.t_CheckedPackage) (pre : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1392 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1392) then (let dtb_u_u1394 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1394) else (((((((((v_writeIfaceShadowGo_u_udirect nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean) _u_ueffTok))))

# 285 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u1396 : string) (dtb_u_u1397 : string) (dtb_u_u1398 : string) (dtb_u_u1399 : string) (dtb_u_u1405 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1406 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1407 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1408 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (dtb_u_u1409 : string) -> (match dtb_u_u1408 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1410) -> (match dtb_u_u1410 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1411; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1412 } -> (Obj.repr ((fun (dtb_u_u1417 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1420 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1396) dtb_u_u1397) dtb_u_u1398) dtb_u_u1399) dtb_u_u1405) dtb_u_u1412) dtb_u_u1406) dtb_u_u1407) dtb_u_u1417) in (match dtb_u_u1420 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1421) -> (let dtb_u_u1423 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1421)) in dtb_u_u1423)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1425) -> (let dtb_u_u1433 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u1396) dtb_u_u1398) dtb_u_u1399) dtb_u_u1405) dtb_u_u1409) (Driver_dSplit.v_canonicalTopo dtb_u_u1411)) dtb_u_u1417) in (let dtb_u_u1435 = (match dtb_u_u1433 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1437) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1437))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1438) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1438; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1412).Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1435))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1439) -> (let dtb_u_u1441 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1439)) in (Obj.repr ((fun (dtb_u_u1442 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1441))))
  | _ -> failwith "DT: impossible branch"
))

# 285 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (mc3 : (Driver_dSplit.t_SplitFile B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1410) -> (match dtb_u_u1410 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1411; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1412 } -> (let dtb_u_u1420 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u1412) mc1) mc2) _u_ueffTok) in (match dtb_u_u1420 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1421) -> (let dtb_u_u1423 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1421)) in dtb_u_u1423)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1425) -> (let dtb_u_u1433 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u1411)) _u_ueffTok) in (let dtb_u_u1435 = (match dtb_u_u1433 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1437) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1437))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1438) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1438; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1412).Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1435))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1439) -> (let dtb_u_u1441 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1439)) in dtb_u_u1441)
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u1443 : string) (dtb_u_u1444 : string) (dtb_u_u1445 : string) (dtb_u_u1446 : string) (dtb_u_u1447 : string) (dtb_u_u1454 : t_SplitInputs) (dtb_u_u1455 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1456 : string) (dtb_u_u1457 : bool) (dtb_u_u1458 : string) -> (Obj.repr ((fun (dtb_u_u1463 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1466 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1443) dtb_u_u1445) dtb_u_u1446) dtb_u_u1447) dtb_u_u1455) dtb_u_u1454) dtb_u_u1463) in (let dtb_u_u1474 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1443) dtb_u_u1444) dtb_u_u1445) dtb_u_u1446) dtb_u_u1447) dtb_u_u1455) (dtb_u_u1454).f_SplitInputs_siDepIfaces) dtb_u_u1456) dtb_u_u1457) dtb_u_u1463) in ((((((((((v_publishChecked_u_udirect dtb_u_u1443) dtb_u_u1445) dtb_u_u1446) dtb_u_u1447) dtb_u_u1455) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1454).f_SplitInputs_siClosure))) dtb_u_u1466) dtb_u_u1474) dtb_u_u1458) dtb_u_u1463)))))))

# 274 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1466 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1474 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1466) dtb_u_u1474) outDir) _u_ueffTok))))

# 270 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 270 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((((v_rebuildSplit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok))

# 306 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilePreparedTestEntry = (fun (dtb_u_u1491 : string) (dtb_u_u1492 : string) (dtb_u_u1493 : string) (dtb_u_u1494 : string) (dtb_u_u1495 : string) (dtb_u_u1502 : t_SplitInputs) (dtb_u_u1503 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1504 : string) (dtb_u_u1505 : string) (dtb_u_u1506 : Driver_dDt_dEval.t_PreparedTestEntry) -> (Obj.repr ((fun (dtb_u_u1511 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1514 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1491) dtb_u_u1493) dtb_u_u1494) dtb_u_u1495) dtb_u_u1503) dtb_u_u1502) dtb_u_u1511) in (let dtb_u_u1522 = (((((v_codegenReuseFor_u_udirect dtb_u_u1491) dtb_u_u1494) dtb_u_u1502) dtb_u_u1505) dtb_u_u1511) in (let dtb_u_u1530 = (((((((((Driver_dDt_dEmit.v_dtSplitPrepared_u_udirect dtb_u_u1491) dtb_u_u1492) dtb_u_u1494) dtb_u_u1495) dtb_u_u1503) dtb_u_u1504) dtb_u_u1506) dtb_u_u1522) dtb_u_u1511) in (match dtb_u_u1530 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1531) -> (let dtb_u_u1533 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1531)) in dtb_u_u1533)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1535) -> (let dtb_u_u1543 = ((((((((((v_publishChecked_u_udirect dtb_u_u1491) dtb_u_u1493) dtb_u_u1494) dtb_u_u1495) dtb_u_u1503) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1502).f_SplitInputs_siClosure))) dtb_u_u1514) (Base_dDiagnostic.C_Check_OkC (dtb_u_u1535))) dtb_u_u1505) dtb_u_u1511) in (match dtb_u_u1543 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1544) -> (let dtb_u_u1546 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1544)) in dtb_u_u1546)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1548) -> (let dtb_u_u1556 = (((((v_saveCodegenReuse_u_udirect dtb_u_u1491) dtb_u_u1495) dtb_u_u1522) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1535)) dtb_u_u1511) in (let dtb_u_u1558 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1548)) in dtb_u_u1558))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 306 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilePreparedTestEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (pte : Driver_dDt_dEval.t_PreparedTestEntry) _u_ueffTok -> (let dtb_u_u1514 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1522 = (((((v_codegenReuseFor_u_udirect nFs) nEnv) inputs) outDir) _u_ueffTok) in (let dtb_u_u1530 = (((((((((Driver_dDt_dEmit.v_dtSplitPrepared_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) pte) dtb_u_u1522) _u_ueffTok) in (match dtb_u_u1530 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1531) -> (let dtb_u_u1533 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1531)) in dtb_u_u1533)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1535) -> (let dtb_u_u1543 = ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1514) (Base_dDiagnostic.C_Check_OkC (dtb_u_u1535))) outDir) _u_ueffTok) in (match dtb_u_u1543 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1544) -> (let dtb_u_u1546 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1544)) in dtb_u_u1546)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1548) -> (let dtb_u_u1556 = (((((v_saveCodegenReuse_u_udirect nFs) nProcess) dtb_u_u1522) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1535)) _u_ueffTok) in (let dtb_u_u1558 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1548)) in dtb_u_u1558))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 395 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u1560 : string) (dtb_u_u1561 : string) (dtb_u_u1562 : string) (dtb_u_u1563 : string) (dtb_u_u1564 : string) (dtb_u_u1571 : t_SplitInputs) (dtb_u_u1572 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1573 : string) (dtb_u_u1574 : bool) (dtb_u_u1575 : string) -> (Obj.repr ((fun (dtb_u_u1580 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1583 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1560) dtb_u_u1561) dtb_u_u1562) dtb_u_u1563) dtb_u_u1564) dtb_u_u1572) (dtb_u_u1571).f_SplitInputs_siDepIfaces) dtb_u_u1573) dtb_u_u1574) dtb_u_u1580) in (let dtb_u_u1591 = ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect dtb_u_u1560) dtb_u_u1561) dtb_u_u1563) dtb_u_u1564) dtb_u_u1572) dtb_u_u1573) dtb_u_u1574) dtb_u_u1580) in (let dtb_u_u1592 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u1573)) else 0) in (let dtb_u_u1598 = Obj.obj ((let dtb_u_u1601 = ((((v_auditCompare "compile") dtb_u_u1573) (v_splitSignatureOf dtb_u_u1583)) (v_splitSignatureOf dtb_u_u1591)) in (Obj.repr ((fun (dtb_u_u1602 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1601))))) in (let dtb_u_u1603 = (dtb_u_u1598 dtb_u_u1580) in (match dtb_u_u1603 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1604) -> (let dtb_u_u1606 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1604)) in dtb_u_u1606)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1608) -> ((((((((((v_publishChecked_u_udirect dtb_u_u1560) dtb_u_u1562) dtb_u_u1563) dtb_u_u1564) dtb_u_u1572) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1571).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1583) dtb_u_u1575) dtb_u_u1580)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 395 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1583 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u1591 = ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u1592 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u1598 = Obj.obj ((let dtb_u_u1601 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u1583)) (v_splitSignatureOf dtb_u_u1591)) in (Obj.repr ((fun (dtb_u_u1602 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1601))))) in (let dtb_u_u1603 = (dtb_u_u1598 _u_ueffTok) in (match dtb_u_u1603 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1604) -> (let dtb_u_u1606 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1604)) in dtb_u_u1606)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1608) -> ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) B_dData_dList.C_List_Nil) dtb_u_u1583) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 239 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u1609 : string) (dtb_u_u1610 : string) (dtb_u_u1611 : string) (dtb_u_u1612 : string) (dtb_u_u1613 : string) (dtb_u_u1620 : t_SplitInputs) (dtb_u_u1621 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1622 : string) (dtb_u_u1623 : bool) (dtb_u_u1624 : string) -> (Obj.repr ((fun (dtb_u_u1629 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1632 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1612) dtb_u_u1629) in (if dtb_u_u1632 then (((((((((((v_auditCompile_u_udirect dtb_u_u1609) dtb_u_u1610) dtb_u_u1611) dtb_u_u1612) dtb_u_u1613) dtb_u_u1620) dtb_u_u1621) dtb_u_u1622) dtb_u_u1623) dtb_u_u1624) dtb_u_u1629) else (((((((((((v_compileToDirNormal_u_udirect dtb_u_u1609) dtb_u_u1610) dtb_u_u1611) dtb_u_u1612) dtb_u_u1613) dtb_u_u1620) dtb_u_u1621) dtb_u_u1622) dtb_u_u1623) dtb_u_u1624) dtb_u_u1629)))))))

# 239 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1632 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1632 then (((((((((((v_auditCompile_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok) else (((((((((((v_compileToDirNormal_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok))))

# 1368 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u1633 : string) (dtb_u_u1634 : string) (dtb_u_u1635 : string) (dtb_u_u1636 : string) (dtb_u_u1642 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1643 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1644 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u1645 : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1650 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1651 = Obj.obj (dtb_u_u1645) in (let dtb_u_u1653 = (dtb_u_u1651 dtb_u_u1650) in (match dtb_u_u1653 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1654) -> (let dtb_u_u1656 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1654)) in dtb_u_u1656)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1658) -> (let dtb_u_u1666 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1633) dtb_u_u1634) dtb_u_u1635) dtb_u_u1636) dtb_u_u1642) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1658)) dtb_u_u1643) dtb_u_u1644) dtb_u_u1650) in (match dtb_u_u1666 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1667) -> (let dtb_u_u1669 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1667)) in dtb_u_u1669)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1671) -> (let dtb_u_u1673 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1658); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1671 })) in dtb_u_u1673)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1368 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) (checked : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1651 = Obj.obj (checked) in (let dtb_u_u1653 = (dtb_u_u1651 _u_ueffTok) in (match dtb_u_u1653 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1654) -> (let dtb_u_u1656 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1654)) in dtb_u_u1656)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1658) -> (let dtb_u_u1666 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1658)) pre) clean) _u_ueffTok) in (match dtb_u_u1666 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1667) -> (let dtb_u_u1669 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1667)) in dtb_u_u1669)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1671) -> (let dtb_u_u1673 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1658); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1671 })) in dtb_u_u1673)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1362 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check B_dEffect_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked))

# 1362 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check B_dEffect_dCore.t_Eff) _u_ueffTok -> (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) pre) B_dData_dList.C_List_Nil) checked) _u_ueffTok))

# 915 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget = (fun (dtb_u_u1687 : string) (dtb_u_u1688 : string) (dtb_u_u1689 : string) (dtb_u_u1690 : string) (dtb_u_u1696 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1697 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1698 : Driver_dDt_dLoad.t_CheckTarget) -> (let dtb_u_u1699 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u1704 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1707 = (((((((v_shadowClosureMods_u_udirect dtb_u_u1687) dtb_u_u1688) dtb_u_u1689) dtb_u_u1690) dtb_u_u1696) dtb_u_u1697) dtb_u_u1704) in ((((((((v_checkAndShadowWith_u_udirect dtb_u_u1687) dtb_u_u1688) dtb_u_u1689) dtb_u_u1690) dtb_u_u1697) dtb_u_u1707) (((((Driver_dDt_dCheck.v_dtCheckTargetParts dtb_u_u1687) dtb_u_u1689) dtb_u_u1690) dtb_u_u1697) dtb_u_u1698)) dtb_u_u1704)))))))

# 915 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1699 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u1707 = (((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in ((((((((v_checkAndShadowWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1707) (((((Driver_dDt_dCheck.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok))))

# 1382 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u1708 : string) (dtb_u_u1709 : string) (dtb_u_u1710 : string) (dtb_u_u1715 : bool) (dtb_u_u1716 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1717 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (if dtb_u_u1715 then (let dtb_u_u1719 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1720 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1719)))) else (Obj.repr ((fun (dtb_u_u1725 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1728 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1708) dtb_u_u1709) dtb_u_u1710) dtb_u_u1716) dtb_u_u1717) dtb_u_u1725) in (let dtb_u_u1730 = (match dtb_u_u1728 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1732) -> dtb_u_u1732
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1730)))))))

# 1382 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u1719 = B_dData_dList.C_List_Nil in dtb_u_u1719) else (let dtb_u_u1728 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u1730 = (match dtb_u_u1728 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1732) -> dtb_u_u1732
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1730))))

# 150 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u1733 : string) (dtb_u_u1734 : string) (dtb_u_u1735 : string) (dtb_u_u1736 : string) (dtb_u_u1742 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1743 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1744 : int) (dtb_u_u1745 : bool) (dtb_u_u1746 : t_CheckScopes) (dtb_u_u1747 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1752 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1755 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1733) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1747)) dtb_u_u1752) in (if dtb_u_u1755 then (let dtb_u_u1756 = (if (dtb_u_u1746).f_CheckScopes_csLib then (Driver_dDt_dLoad.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1747))) else (Driver_dDt_dLoad.C_CheckTarget_TargetEntryNoExports ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1747)))) in (let dtb_u_u1762 = Obj.obj ((if (dtb_u_u1746).f_CheckScopes_csApp then (((((((((v_checkUncachedAt dtb_u_u1733) dtb_u_u1734) dtb_u_u1735) dtb_u_u1736) dtb_u_u1743) dtb_u_u1744) dtb_u_u1745) dtb_u_u1742) dtb_u_u1756) else (let dtb_u_u1765 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u1766 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1765)))))) in (let dtb_u_u1767 = (dtb_u_u1762 dtb_u_u1752) in (if (B_dData_dBool.v_not (dtb_u_u1746).f_CheckScopes_csLib) then (let dtb_u_u1769 = (v_dropSecondOk dtb_u_u1767) in dtb_u_u1769) else (let dtb_u_u1771 = ((v_ownLibModuleNames dtb_u_u1743) dtb_u_u1747) in (let dtb_u_u1772 = (let dtb_u_u1800 = dtb_u_u1767 in (match dtb_u_u1800 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1801) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1802) -> (match dtb_u_u1802 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1803; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1804 } -> dtb_u_u1804
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1771) = 0) then (let dtb_u_u1774 = (v_dropSecondOk dtb_u_u1767) in dtb_u_u1774) else (let dtb_u_u1783 = ((v_elabFullRequested_u_udirect dtb_u_u1735) dtb_u_u1752) in (let dtb_u_u1784 = (if (dtb_u_u1746).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1771) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1772)) else false) in (if (if (B_dData_dBool.v_not dtb_u_u1783) then dtb_u_u1784 else false) then (let dtb_u_u1785 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1771)))) else 0) in (let dtb_u_u1787 = (v_dropSecondOk dtb_u_u1767) in dtb_u_u1787)) else (let dtb_u_u1796 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1733) dtb_u_u1734) dtb_u_u1735) dtb_u_u1736) dtb_u_u1743) dtb_u_u1744) dtb_u_u1745) dtb_u_u1742) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1771))) dtb_u_u1752) in (let dtb_u_u1798 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1767)) (v_dropSecondOk dtb_u_u1796)) in dtb_u_u1798)))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1747) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u1746).f_CheckScopes_csLib then (let dtb_u_u1806 = ((((Base_dErrorCatalog_dPackage.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1747) ^ "/vuna.toml")) 1) (Base_dErrorCatalog_dPackage.C_PkgError_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u1747)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u1747)) in dtb_u_u1806) else (let dtb_u_u1809 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1809))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1811) -> (if (B_dData_dBool.v_not (dtb_u_u1746).f_CheckScopes_csLib) then (let dtb_u_u1813 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1813) else (let dtb_u_u1822 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1733) dtb_u_u1734) dtb_u_u1735) dtb_u_u1736) dtb_u_u1743) dtb_u_u1744) dtb_u_u1745) dtb_u_u1742) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1811))) dtb_u_u1752) in (let dtb_u_u1824 = (v_dropSecondOk dtb_u_u1822) in dtb_u_u1824)))
  | _ -> failwith "DT: impossible branch"
)))))))
# 708 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u1826 : string) (dtb_u_u1827 : string) (dtb_u_u1828 : string) (dtb_u_u1829 : string) (dtb_u_u1835 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1836 : int) (dtb_u_u1837 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1838 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match (dtb_u_u1837).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1840 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1841 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1840))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1842) -> (Obj.repr ((fun (dtb_u_u1847 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1850 = (((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u1826) dtb_u_u1827) dtb_u_u1828) dtb_u_u1829) dtb_u_u1835) dtb_u_u1836) dtb_u_u1837) dtb_u_u1838) dtb_u_u1847) in (match dtb_u_u1850 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1851 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1853 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1853))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1855) -> (let dtb_u_u1857 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1855))) in dtb_u_u1857)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 772 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u1859 : string) (dtb_u_u1860 : string) (dtb_u_u1861 : string) (dtb_u_u1862 : string) (dtb_u_u1868 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1869 : int) (dtb_u_u1870 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1871 : string) -> (if (dtb_u_u1869 <= 0) then (let dtb_u_u1873 = false in (Obj.repr ((fun (dtb_u_u1874 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1873)))) else (match ((v_findDepPackage dtb_u_u1871) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1870)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1876 = false in (Obj.repr ((fun (dtb_u_u1877 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1876))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1878) -> (let dtb_u_u1879 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u1871)) else 0) in (Obj.repr ((fun (dtb_u_u1884 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1887 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u1884) in (let dtb_u_u1895 = (((((((((((v_checkPackageAt_u_udirect dtb_u_u1859) dtb_u_u1860) dtb_u_u1861) dtb_u_u1862) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1878))) dtb_u_u1868) (dtb_u_u1869 - 1)) false) v_checkScopesLib) dtb_u_u1878) dtb_u_u1884) in (let dtb_u_u1897 = (match dtb_u_u1895 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1899) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1900) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1897)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 790 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u1901 : string) (dtb_u_u1902 : string) (dtb_u_u1903 : string) (dtb_u_u1904 : string) (dtb_u_u1910 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1911 : int) (dtb_u_u1912 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1913 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1914 : string) -> (Obj.repr ((fun (dtb_u_u1919 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1922 = ((((((v_probeRequired_u_udirect dtb_u_u1901) dtb_u_u1903) dtb_u_u1912) dtb_u_u1913) dtb_u_u1914) dtb_u_u1919) in (match dtb_u_u1922 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1923) -> (let dtb_u_u1925 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1923)) in dtb_u_u1925)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1934 = (((((((((v_buildDepEffAt_u_udirect dtb_u_u1901) dtb_u_u1902) dtb_u_u1903) dtb_u_u1904) dtb_u_u1910) dtb_u_u1911) dtb_u_u1912) dtb_u_u1914) dtb_u_u1919) in (if dtb_u_u1934 then ((((((v_probeRequired_u_udirect dtb_u_u1901) dtb_u_u1903) dtb_u_u1912) dtb_u_u1913) dtb_u_u1914) dtb_u_u1919) else (let dtb_u_u1936 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1936)))
  | _ -> failwith "DT: impossible branch"
))))))
# 810 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u1938 : string) (dtb_u_u1939 : string) (dtb_u_u1940 : string) (dtb_u_u1941 : string) (dtb_u_u1947 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1948 : int) (dtb_u_u1949 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1950 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1951 : string B_dData_dList.t_List) (dtb_u_u1952 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match dtb_u_u1951 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1953, dtb_u_u1954) -> (Obj.repr ((fun (dtb_u_u1959 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1962 = ((((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u1938) dtb_u_u1939) dtb_u_u1940) dtb_u_u1941) dtb_u_u1947) dtb_u_u1948) dtb_u_u1949) dtb_u_u1950) dtb_u_u1953) dtb_u_u1959) in (match dtb_u_u1962 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1964 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1964)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1966) -> (((((((((((v_goPkgsAt_u_udirect dtb_u_u1938) dtb_u_u1939) dtb_u_u1940) dtb_u_u1941) dtb_u_u1947) dtb_u_u1948) dtb_u_u1949) dtb_u_u1950) dtb_u_u1954) ((B_dData_dList.v_append dtb_u_u1952) dtb_u_u1966)) dtb_u_u1959)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u1952) then (let dtb_u_u1967 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1969 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1970 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1969))))) else (let dtb_u_u1972 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1952)) in (Obj.repr ((fun (dtb_u_u1973 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1972)))))
  | _ -> failwith "DT: impossible branch"
))
# 850 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))
# 863 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt = (fun (dtb_u_u1987 : string) (dtb_u_u1988 : string) (dtb_u_u1989 : string) (dtb_u_u1990 : string) (dtb_u_u1996 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u1997 : int) (dtb_u_u1998 : bool) (dtb_u_u1999 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2000 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u2005 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2008 = ((v_elabFullRequested_u_udirect dtb_u_u1989) dtb_u_u2005) in (if dtb_u_u2008 then ((((((((v_fullCheckTarget_u_udirect dtb_u_u1987) dtb_u_u1988) dtb_u_u1989) dtb_u_u1990) dtb_u_u1996) dtb_u_u1999) dtb_u_u2000) dtb_u_u2005) else (let dtb_u_u2016 = (((((((v_summaryClosureMods_u_udirect dtb_u_u1987) dtb_u_u1988) dtb_u_u1989) dtb_u_u1990) dtb_u_u1996) dtb_u_u1999) dtb_u_u2005) in (let dtb_u_u2024 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1989) dtb_u_u2005) in (if dtb_u_u2024 then (((((((((((v_auditCheckAt_u_udirect dtb_u_u1987) dtb_u_u1988) dtb_u_u1989) dtb_u_u1990) dtb_u_u1996) dtb_u_u1997) dtb_u_u1998) dtb_u_u1999) dtb_u_u2016) dtb_u_u2000) dtb_u_u2005) else (let dtb_u_u2032 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u1987) dtb_u_u1988) dtb_u_u1989) dtb_u_u1990) dtb_u_u1996) dtb_u_u1997) dtb_u_u1998) dtb_u_u1999) dtb_u_u2016) dtb_u_u2000) dtb_u_u2005) in (let dtb_u_u2040 = (((((((v_cleanForWrite_u_udirect dtb_u_u1987) dtb_u_u1989) dtb_u_u1990) dtb_u_u1998) dtb_u_u1999) dtb_u_u2016) dtb_u_u2005) in (((((((((v_checkAndShadowWithClean_u_udirect dtb_u_u1987) dtb_u_u1988) dtb_u_u1989) dtb_u_u1990) dtb_u_u1999) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2016))) dtb_u_u2040) (let dtb_u_u2042 = dtb_u_u2032 in (Obj.repr ((fun (dtb_u_u2043 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2042))))) dtb_u_u2005))))))))))))
# 883 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt = (fun (dtb_u_u2044 : string) (dtb_u_u2045 : string) (dtb_u_u2046 : string) (dtb_u_u2047 : string) (dtb_u_u2053 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2054 : int) (dtb_u_u2055 : bool) (dtb_u_u2056 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2057 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2058 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u2063 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2066 = (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u2044) dtb_u_u2045) dtb_u_u2046) dtb_u_u2047) dtb_u_u2053) dtb_u_u2054) dtb_u_u2056) dtb_u_u2057) dtb_u_u2063) in (match dtb_u_u2066 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2067 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u2044) dtb_u_u2046) dtb_u_u2047) dtb_u_u2056) dtb_u_u2058) dtb_u_u2063))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2068) -> (let dtb_u_u2076 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2044) dtb_u_u2046) dtb_u_u2047) dtb_u_u2056) dtb_u_u2057) dtb_u_u2063) in (match dtb_u_u2076 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2077) -> (let dtb_u_u2078 = (if dtb_u_u2055 then B_dData_dList.C_List_Nil else dtb_u_u2077) in (let dtb_u_u2079 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2056)))) else 0) in (let dtb_u_u2080 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2078)))) else 0) in ((((((((Driver_dDt_dCheck.v_dtCheckTargetIncrementalParts_u_udirect dtb_u_u2044) dtb_u_u2046) dtb_u_u2047) dtb_u_u2056) dtb_u_u2058) dtb_u_u2068) dtb_u_u2078) dtb_u_u2063))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2081 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2056)))) else 0) in (((((((Driver_dDt_dCheck.v_dtCheckTargetWithIfacesParts_u_udirect dtb_u_u2044) dtb_u_u2046) dtb_u_u2047) dtb_u_u2056) dtb_u_u2058) dtb_u_u2068) dtb_u_u2063))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 925 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt = (fun (dtb_u_u2082 : string) (dtb_u_u2083 : string) (dtb_u_u2084 : string) (dtb_u_u2085 : string) (dtb_u_u2091 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2092 : int) (dtb_u_u2093 : bool) (dtb_u_u2094 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2095 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u2096 : Driver_dDt_dLoad.t_CheckTarget) -> (let dtb_u_u2097 = (Driver_dDt_dLoad.v_targetSubject dtb_u_u2096) in (let dtb_u_u2098 = (Driver_dDt_dLoad.v_targetSubjectKind dtb_u_u2096) in (let dtb_u_u2099 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u2098; " entry="; dtb_u_u2097])) else 0) in (Obj.repr ((fun (dtb_u_u2104 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2107 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u2082) dtb_u_u2083) dtb_u_u2084) dtb_u_u2085) dtb_u_u2091) dtb_u_u2092) dtb_u_u2093) dtb_u_u2094) dtb_u_u2095) dtb_u_u2096) dtb_u_u2104) in (let dtb_u_u2115 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u2082) dtb_u_u2084) dtb_u_u2085) dtb_u_u2094) dtb_u_u2096) dtb_u_u2104) in (let dtb_u_u2121 = Obj.obj ((let dtb_u_u2124 = ((((v_auditCompare dtb_u_u2098) dtb_u_u2097) (v_checkSignatureOf dtb_u_u2107)) (v_checkSignatureOf dtb_u_u2115)) in (Obj.repr ((fun (dtb_u_u2125 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2124))))) in (let dtb_u_u2126 = (dtb_u_u2121 dtb_u_u2104) in (match dtb_u_u2126 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2127) -> (let dtb_u_u2129 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2127)) in dtb_u_u2129)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2131) -> (let dtb_u_u2139 = (((((((v_cleanForWrite_u_udirect dtb_u_u2082) dtb_u_u2084) dtb_u_u2085) dtb_u_u2093) dtb_u_u2094) dtb_u_u2095) dtb_u_u2104) in (((((((((v_checkAndShadowWithClean_u_udirect dtb_u_u2082) dtb_u_u2083) dtb_u_u2084) dtb_u_u2085) dtb_u_u2094) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2095))) dtb_u_u2139) (let dtb_u_u2141 = dtb_u_u2107 in (Obj.repr ((fun (dtb_u_u2142 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2141))))) dtb_u_u2104))
  | _ -> failwith "DT: impossible branch"
))))))))))))
# 150 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1755 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1755 then (let dtb_u_u1756 = (if (scopes).f_CheckScopes_csLib then (Driver_dDt_dLoad.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry pkg))) else (Driver_dDt_dLoad.C_CheckTarget_TargetEntryNoExports ((Frontend_dPackages_dPkg.v_packageEntry pkg)))) in (let dtb_u_u1762 = Obj.obj ((if (scopes).f_CheckScopes_csApp then (((((((((v_checkUncachedAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1756) else (let dtb_u_u1765 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u1766 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1765)))))) in (let dtb_u_u1767 = (dtb_u_u1762 _u_ueffTok) in (if (B_dData_dBool.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1769 = (v_dropSecondOk dtb_u_u1767) in dtb_u_u1769) else (let dtb_u_u1771 = ((v_ownLibModuleNames raw) pkg) in (let dtb_u_u1772 = (let dtb_u_u1800 = dtb_u_u1767 in (match dtb_u_u1800 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1801) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1802) -> (match dtb_u_u1802 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1803; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1804 } -> dtb_u_u1804
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1771) = 0) then (let dtb_u_u1774 = (v_dropSecondOk dtb_u_u1767) in dtb_u_u1774) else (let dtb_u_u1783 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1784 = (if (scopes).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1771) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1772)) else false) in (if (if (B_dData_dBool.v_not dtb_u_u1783) then dtb_u_u1784 else false) then (let dtb_u_u1785 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1771)))) else 0) in (let dtb_u_u1787 = (v_dropSecondOk dtb_u_u1767) in dtb_u_u1787)) else (let dtb_u_u1796 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1771))) _u_ueffTok) in (let dtb_u_u1798 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1767)) (v_dropSecondOk dtb_u_u1796)) in dtb_u_u1798)))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (scopes).f_CheckScopes_csLib then (let dtb_u_u1806 = ((((Base_dErrorCatalog_dPackage.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dErrorCatalog_dPackage.C_PkgError_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u1806) else (let dtb_u_u1809 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1809))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1811) -> (if (B_dData_dBool.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1813 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u1813) else (let dtb_u_u1822 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1811))) _u_ueffTok) in (let dtb_u_u1824 = (v_dropSecondOk dtb_u_u1822) in dtb_u_u1824)))
  | _ -> failwith "DT: impossible branch"
))))
# 708 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1840 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1840)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1842) -> (let dtb_u_u1850 = (((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1850 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1851 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1853 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1853))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1855) -> (let dtb_u_u1857 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1855))) in dtb_u_u1857)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 772 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1873 = false in dtb_u_u1873) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1876 = false in dtb_u_u1876)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1878) -> (let dtb_u_u1879 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u1887 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u1895 = (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1878))) raw) (fuel - 1)) false) v_checkScopesLib) dtb_u_u1878) _u_ueffTok) in (let dtb_u_u1897 = (match dtb_u_u1895 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1899) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1900) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1897))))
  | _ -> failwith "DT: impossible branch"
)))
# 790 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1922 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u1922 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1923) -> (let dtb_u_u1925 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1923)) in dtb_u_u1925)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1934 = (((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u1934 then ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) else (let dtb_u_u1936 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1936)))
  | _ -> failwith "DT: impossible branch"
)))
# 810 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (mc1 : int) (mc2 : Frontend_dPackages_dPkg.t_PackageContext) (mc3 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) _u_ueffTok -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1953, dtb_u_u1954) -> (let dtb_u_u1962 = ((((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1953) _u_ueffTok) in (match dtb_u_u1962 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1964 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1964)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1966) -> (((((((((((v_goPkgsAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1954) ((B_dData_dList.v_append mc5) dtb_u_u1966)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (v_duplicatePairNames mc5) then (let dtb_u_u1967 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1969 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1969)) else (let dtb_u_u1972 = (B_dData_dMaybe.C_Maybe_Just (mc5)) in dtb_u_u1972))
  | _ -> failwith "DT: impossible branch"
))
# 850 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (((((((((((v_goPkgsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil) _u_ueffTok))
# 863 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2008 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2008 then ((((((((v_fullCheckTarget_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) target) _u_ueffTok) else (let dtb_u_u2016 = (((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u2024 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2024 then (((((((((((v_auditCheckAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u2016) target) _u_ueffTok) else (let dtb_u_u2032 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u2016) target) _u_ueffTok) in (let dtb_u_u2040 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u2016) _u_ueffTok) in (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2016))) dtb_u_u2040) (let dtb_u_u2042 = dtb_u_u2032 in (Obj.repr ((fun (dtb_u_u2043 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2042))))) _u_ueffTok)))))))))
# 883 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2066 = (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u2066 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2067 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2068) -> (let dtb_u_u2076 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u2076 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2077) -> (let dtb_u_u2078 = (if wantWarnings then B_dData_dList.C_List_Nil else dtb_u_u2077) in (let dtb_u_u2079 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u2080 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2078)))) else 0) in ((((((((Driver_dDt_dCheck.v_dtCheckTargetIncrementalParts_u_udirect nFs) nEnv) nProcess) ctx) target) dtb_u_u2068) dtb_u_u2078) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2081 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (((((((Driver_dDt_dCheck.v_dtCheckTargetWithIfacesParts_u_udirect nFs) nEnv) nProcess) ctx) target) dtb_u_u2068) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 925 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2097 = (Driver_dDt_dLoad.v_targetSubject target) in (let dtb_u_u2098 = (Driver_dDt_dLoad.v_targetSubjectKind target) in (let dtb_u_u2099 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u2098; " entry="; dtb_u_u2097])) else 0) in (let dtb_u_u2107 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) mods) target) _u_ueffTok) in (let dtb_u_u2115 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok) in (let dtb_u_u2121 = Obj.obj ((let dtb_u_u2124 = ((((v_auditCompare dtb_u_u2098) dtb_u_u2097) (v_checkSignatureOf dtb_u_u2107)) (v_checkSignatureOf dtb_u_u2115)) in (Obj.repr ((fun (dtb_u_u2125 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2124))))) in (let dtb_u_u2126 = (dtb_u_u2121 _u_ueffTok) in (match dtb_u_u2126 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2127) -> (let dtb_u_u2129 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2127)) in dtb_u_u2129)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2131) -> (let dtb_u_u2139 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u2139) (let dtb_u_u2141 = dtb_u_u2107 in (Obj.repr ((fun (dtb_u_u2142 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2141))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 109 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun (dtb_u_u2143 : string) (dtb_u_u2144 : string) (dtb_u_u2145 : string) (dtb_u_u2146 : string) (dtb_u_u2152 : bool) (dtb_u_u2153 : bool) (dtb_u_u2154 : t_CheckScopes) (dtb_u_u2155 : Frontend_dPackages_dPkg.t_Package) -> (if (B_dData_dBool.v_not (v_checkScopesAnyPackage dtb_u_u2154)) then (let dtb_u_u2157 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2158 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2157)))) else (Obj.repr ((fun (dtb_u_u2163 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2166 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u2143) dtb_u_u2145) dtb_u_u2155) dtb_u_u2163) in (match dtb_u_u2166 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2167) -> (let dtb_u_u2169 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2167)) in dtb_u_u2169)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2171) -> (let dtb_u_u2172 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u2152) dtb_u_u2171) in (let dtb_u_u2180 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u2143) dtb_u_u2144) dtb_u_u2145) dtb_u_u2146) dtb_u_u2172) dtb_u_u2163) in (((((((((((v_checkPackageAt_u_udirect dtb_u_u2143) dtb_u_u2144) dtb_u_u2145) dtb_u_u2146) dtb_u_u2172) dtb_u_u2180) 64) dtb_u_u2153) dtb_u_u2154) dtb_u_u2155) dtb_u_u2163)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 109 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (release : bool) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (if (B_dData_dBool.v_not (v_checkScopesAnyPackage scopes)) then (let dtb_u_u2157 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u2157) else (let dtb_u_u2166 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u2166 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2167) -> (let dtb_u_u2169 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2167)) in dtb_u_u2169)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2171) -> (let dtb_u_u2172 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u2171) in (let dtb_u_u2180 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2172) _u_ueffTok) in (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2172) dtb_u_u2180) 64) wantWarnings) scopes) pkg) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
))))

# 702 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun (dtb_u_u2181 : string) (dtb_u_u2182 : string) (dtb_u_u2183 : string) (dtb_u_u2184 : string) (dtb_u_u2190 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2191 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2196 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2199 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u2181) dtb_u_u2182) dtb_u_u2183) dtb_u_u2184) dtb_u_u2190) dtb_u_u2196) in (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u2181) dtb_u_u2182) dtb_u_u2183) dtb_u_u2184) dtb_u_u2199) 64) dtb_u_u2190) dtb_u_u2191) dtb_u_u2196))))))

# 702 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2199 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2199) 64) ctx) mods) _u_ueffTok)))

# 1400 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u2200 : string) (dtb_u_u2201 : string) (dtb_u_u2202 : string) (dtb_u_u2203 : string) (dtb_u_u2209 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2214 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2217 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2200) dtb_u_u2201) dtb_u_u2202) dtb_u_u2203) dtb_u_u2209) dtb_u_u2214) in (let dtb_u_u2225 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u2200) dtb_u_u2201) dtb_u_u2202) dtb_u_u2203) dtb_u_u2209) dtb_u_u2217) dtb_u_u2214) in (let dtb_u_u2227 = { f_SplitInputs_siClosure = dtb_u_u2217; f_SplitInputs_siDepIfaces = dtb_u_u2225 } in dtb_u_u2227)))))))

# 1400 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2217 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2225 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2217) _u_ueffTok) in (let dtb_u_u2227 = { f_SplitInputs_siClosure = dtb_u_u2217; f_SplitInputs_siDepIfaces = dtb_u_u2225 } in dtb_u_u2227))))

# 231 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u2229 : string) (dtb_u_u2230 : string) (dtb_u_u2231 : string) (dtb_u_u2232 : string) (dtb_u_u2233 : string) (dtb_u_u2240 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2241 : string) (dtb_u_u2242 : bool) (dtb_u_u2243 : string) -> (Obj.repr ((fun (dtb_u_u2248 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2251 = ((((((v_splitInputsOf_u_udirect dtb_u_u2229) dtb_u_u2231) dtb_u_u2232) dtb_u_u2233) dtb_u_u2240) dtb_u_u2248) in (((((((((((v_compileToDirGiven_u_udirect dtb_u_u2229) dtb_u_u2230) dtb_u_u2231) dtb_u_u2232) dtb_u_u2233) dtb_u_u2251) dtb_u_u2240) dtb_u_u2241) dtb_u_u2242) dtb_u_u2243) dtb_u_u2248))))))

# 231 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2251 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((((((((v_compileToDirGiven_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2251) ctx) entry) printResult) outDir) _u_ueffTok)))

# 73 "Vuna/Compiler/Driver/Compile.vuna"
let v_csLib = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__355; f_CheckScopes_csApp = dtb__356; f_CheckScopes_csTests = dtb__357 } -> dtb__355
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Driver/Compile.vuna"
let v_csApp = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__358; f_CheckScopes_csApp = dtb__359; f_CheckScopes_csTests = dtb__360 } -> dtb__359
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Driver/Compile.vuna"
let v_csTests = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__361; f_CheckScopes_csApp = dtb__362; f_CheckScopes_csTests = dtb__363 } -> dtb__363
  | _ -> failwith "DT: impossible branch"
))

# 1396 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__364; f_SplitInputs_siDepIfaces = dtb__365 } -> dtb__364
  | _ -> failwith "DT: impossible branch"
))

# 1397 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__366; f_SplitInputs_siDepIfaces = dtb__367 } -> dtb__367
  | _ -> failwith "DT: impossible branch"
))
