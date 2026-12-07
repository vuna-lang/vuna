open Vuna_runtime
type t_CheckScopes = { f_CheckScopes_csLib : bool; f_CheckScopes_csApp : bool; f_CheckScopes_csTests : bool }
and t_SplitInputs = { f_SplitInputs_siClosure : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List; f_SplitInputs_siDepIfaces : Driver_dIface.t_ModuleState Vuna_dCore.t_List B_dData_dMaybe.t_Maybe }

# 77 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesLib = { f_CheckScopes_csLib = true; f_CheckScopes_csApp = false; f_CheckScopes_csTests = false }

# 81 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesApp = { f_CheckScopes_csLib = false; f_CheckScopes_csApp = true; f_CheckScopes_csTests = false }

# 85 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesTests = { f_CheckScopes_csLib = false; f_CheckScopes_csApp = false; f_CheckScopes_csTests = true }

# 89 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesLibApp = { f_CheckScopes_csLib = true; f_CheckScopes_csApp = true; f_CheckScopes_csTests = false }

# 93 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesAll = { f_CheckScopes_csLib = true; f_CheckScopes_csApp = true; f_CheckScopes_csTests = true }

# 96 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesMerge = (fun (a : t_CheckScopes) (b : t_CheckScopes) -> { f_CheckScopes_csLib = (if (a).f_CheckScopes_csLib then true else (b).f_CheckScopes_csLib); f_CheckScopes_csApp = (if (a).f_CheckScopes_csApp then true else (b).f_CheckScopes_csApp); f_CheckScopes_csTests = (if (a).f_CheckScopes_csTests then true else (b).f_CheckScopes_csTests) })

# 100 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkScopesAnyPackage = (fun (s : t_CheckScopes) -> (if (s).f_CheckScopes_csLib then true else (s).f_CheckScopes_csApp))

# 126 "Vuna/Compiler/Driver/Compile.vuna"
let v_isOwnLibMod = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (m : Loader_dClosureGraph.t_ClosureMod) -> (if ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_packageName pkg)) then ((B_dData_dString.v_startsWith ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib/")) (m).Loader_dClosureGraph.f_ClosureMod_cmPath) else false))

# 129 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownLibModuleNames = (fun (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (pkg : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> dtb__0
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Loader_dClosureGraph.v_cmName) ((B_dData_dList.v_filter (v_isOwnLibMod pkg)) raw))
  | _ -> failwith "DT: impossible branch"
))

# 137 "Vuna/Compiler/Driver/Compile.vuna"
let v_combineCheckResults = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List Base_dDiagnostic.t_Check) (mc1 : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List Base_dDiagnostic.t_Check) -> (match mc0 with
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

# 144 "Vuna/Compiler/Driver/Compile.vuna"
let v_dropSecondOk = (fun mc0 -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__7) -> (Base_dDiagnostic.C_Check_ErrC (dtb__7))
  | Base_dDiagnostic.C_Check_OkC (dtb__8) -> (match dtb__8 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__9; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__10 } -> (Base_dDiagnostic.C_Check_OkC (dtb__9))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 208 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ensureDirPathFuel = (fun (dtb_u_u23 : string) (dtb_u_u24 : string) (dtb_u_u28 : int) (dtb_u_u29 : string) -> (if (dtb_u_u28 <= 0) then (let dtb_u_u31 = 0 in (Obj.repr ((fun (dtb_u_u32 : Vuna_dCore.t_EffUnit) -> dtb_u_u31)))) else (if (if (if (dtb_u_u29 = "") then true else (dtb_u_u29 = ".")) then true else (dtb_u_u29 = "/")) then (let dtb_u_u34 = 0 in (Obj.repr ((fun (dtb_u_u35 : Vuna_dCore.t_EffUnit) -> dtb_u_u34)))) else (Obj.repr ((fun (dtb_u_u40 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u43 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u23) dtb_u_u29) dtb_u_u40) in (if dtb_u_u43 then (let dtb_u_u45 = 0 in dtb_u_u45) else (let dtb_u_u54 = (((((v_ensureDirPathFuel_u_udirect dtb_u_u23) dtb_u_u24) (dtb_u_u28 - 1)) (Base_dLoc.v_parentOfPath dtb_u_u29)) dtb_u_u40) in (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u23) dtb_u_u29) dtb_u_u40))))))))))
# 208 "Vuna/Compiler/Driver/Compile.vuna"
and v_ensureDirPathFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u31 = 0 in dtb_u_u31) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u34 = 0 in dtb_u_u34) else (let dtb_u_u43 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u43 then (let dtb_u_u45 = 0 in dtb_u_u45) else (let dtb_u_u54 = (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) (fuel - 1)) (Base_dLoc.v_parentOfPath path)) _u_ueffTok) in (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) path) _u_ueffTok)))))))

# 205 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_ensureDirPathFuel nFs) nProcess) 256) path))

# 205 "Vuna/Compiler/Driver/Compile.vuna"
let v_ensureDirPath_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> (((((v_ensureDirPathFuel_u_udirect nFs) nProcess) 256) path) _u_ueffTok))

# 247 "Vuna/Compiler/Driver/Compile.vuna"
let v_modHashPair = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (m).Loader_dClosureGraph.f_ClosureMod_cmAddr })

# 260 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleState Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((Driver_dDt_dEmit.v_dtSplitProjectParts nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> ((((((((Driver_dDt_dEmit.v_dtSplitProjectWithIfaces nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb__15)
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Compiler/Driver/Compile.vuna"
let v_summarySplitParts_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Driver_dIface.t_ModuleState Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (mc2 : string) (mc3 : bool) _u_ueffTok -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u77) -> (((((((((Driver_dDt_dEmit.v_dtSplitProjectWithIfaces_u_udirect nFs) nConsole) nEnv) nProcess) mc0) mc2) mc3) dtb_u_u77) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 338 "Vuna/Compiler/Driver/Compile.vuna"
let v_codegenReuseKey = (fun (tag : string) (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (Loader_dContentAddress.v_hashHex (String.concat "" ["codegen-reuse 1|"; tag; "|"; (m).Loader_dClosureGraph.f_ClosureMod_cmAddr])) })

# 325 "Vuna/Compiler/Driver/Compile.vuna"
let v_codegenReuseFor = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u85 : t_SplitInputs) (dtb_u_u86 : string) -> (Obj.repr ((fun (dtb_u_u91 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u94 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u81) "VUNA_CODEGEN_REUSE") dtb_u_u91) in (if (dtb_u_u94 = "0") then (let dtb_u_u96 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u96) else (let dtb_u_u105 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect dtb_u_u80) dtb_u_u81) dtb_u_u91) in (let dtb_u_u106 = ((B_dData_dList.v_map (v_codegenReuseKey dtb_u_u105)) (dtb_u_u85).f_SplitInputs_siClosure) in (let dtb_u_u108 = (B_dData_dMaybe.C_Maybe_Just ({ Driver_dSplit.f_SplitReuse_srDir = dtb_u_u86; Driver_dSplit.f_SplitReuse_srKeys = dtb_u_u106 })) in dtb_u_u108)))))))))

# 325 "Vuna/Compiler/Driver/Compile.vuna"
let v_codegenReuseFor_u_udirect = (fun (nFs : string) (nEnv : string) (inputs : t_SplitInputs) (outDir : string) _u_ueffTok -> (let dtb_u_u94 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CODEGEN_REUSE") _u_ueffTok) in (if (dtb_u_u94 = "0") then (let dtb_u_u96 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u96) else (let dtb_u_u105 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u106 = ((B_dData_dList.v_map (v_codegenReuseKey dtb_u_u105)) (inputs).f_SplitInputs_siClosure) in (let dtb_u_u108 = (B_dData_dMaybe.C_Maybe_Just ({ Driver_dSplit.f_SplitReuse_srDir = outDir; Driver_dSplit.f_SplitReuse_srKeys = dtb_u_u106 })) in dtb_u_u108))))))

# 375 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findSplitByUnit = (fun (mc0 : string) (mc1 : Driver_dSplit.t_SplitFile Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((Driver_dSplit.v_splitUnitOfFile dtb__20) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__20)) else ((v_findSplitByUnit mc0) dtb__21))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 350 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_saveCodegenReuseGo = (fun (dtb_u_u114 : string) (dtb_u_u117 : Driver_dSplit.t_SplitReuse) (dtb_u_u118 : Driver_dSplit.t_SplitFile Vuna_dCore.t_List) (dtb_u_u119 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match dtb_u_u119 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u120, dtb_u_u121) -> (match dtb_u_u120 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u123 } -> (let dtb_u_u124 = (Driver_dSplitGen.v_splitUnitOfModule dtb_u_u122) in (let dtb_u_u125 = (String.concat "" [(dtb_u_u117).Driver_dSplit.f_SplitReuse_srDir; "/.codegen-reuse/"; dtb_u_u124; ".meta"]) in (match ((v_findSplitByUnit dtb_u_u124) dtb_u_u118) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_saveCodegenReuseGo dtb_u_u114) dtb_u_u117) dtb_u_u118) dtb_u_u121)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u126) -> (let dtb_u_u127 = (String.concat "" [dtb_u_u123; "\n"; (Driver_dSplit.v_splitName dtb_u_u126); "\n"; (Driver_dSplit.v_splitPath dtb_u_u126); "\n"; ((B_dData_dString.v_join " ") (Driver_dSplit.v_splitDeps dtb_u_u126)); "\n"]) in (Obj.repr ((fun (dtb_u_u132 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u135 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u114) dtb_u_u125) dtb_u_u132) in (let dtb_u_u141 = Obj.obj ((if dtb_u_u135 then (((fun dtb_u_u145 dtb_u_u146 -> (Obj.repr ((fun (dtb_u_u147 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u148 = Obj.obj (dtb_u_u146) in (dtb_u_u145 (dtb_u_u148 dtb_u_u147))))))) (fun (dtb_u_u149 : string) -> (dtb_u_u149 = dtb_u_u127))) ((B_dEffect_dFs.v_fsReadFile dtb_u_u114) dtb_u_u125)) else (let dtb_u_u151 = false in (Obj.repr ((fun (dtb_u_u152 : Vuna_dCore.t_EffUnit) -> dtb_u_u151)))))) in (let dtb_u_u153 = (dtb_u_u141 dtb_u_u132) in (let dtb_u_u159 = Obj.obj ((if dtb_u_u153 then (let dtb_u_u162 = Vuna_dCore.C_Unit_MkUnit in (Obj.repr ((fun (dtb_u_u163 : Vuna_dCore.t_EffUnit) -> dtb_u_u162)))) else (Obj.repr ((fun (dtb_u_u168 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u171 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u114) dtb_u_u125) dtb_u_u127) dtb_u_u168) in (let dtb_u_u173 = Vuna_dCore.C_Unit_MkUnit in dtb_u_u173))))))) in (let dtb_u_u175 = (dtb_u_u159 dtb_u_u132) in (((((v_saveCodegenReuseGo_u_udirect dtb_u_u114) dtb_u_u117) dtb_u_u118) dtb_u_u121) dtb_u_u132))))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u177 = Vuna_dCore.C_Unit_MkUnit in (Obj.repr ((fun (dtb_u_u178 : Vuna_dCore.t_EffUnit) -> dtb_u_u177))))
  | _ -> failwith "DT: impossible branch"
))
# 350 "Vuna/Compiler/Driver/Compile.vuna"
and v_saveCodegenReuseGo_u_udirect = (fun (nFs : string) (mc0 : Driver_dSplit.t_SplitReuse) (mc1 : Driver_dSplit.t_SplitFile Vuna_dCore.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) _u_ueffTok -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u120, dtb_u_u121) -> (match dtb_u_u120 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u123 } -> (let dtb_u_u124 = (Driver_dSplitGen.v_splitUnitOfModule dtb_u_u122) in (let dtb_u_u125 = (String.concat "" [(mc0).Driver_dSplit.f_SplitReuse_srDir; "/.codegen-reuse/"; dtb_u_u124; ".meta"]) in (match ((v_findSplitByUnit dtb_u_u124) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_saveCodegenReuseGo_u_udirect nFs) mc0) mc1) dtb_u_u121) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u126) -> (let dtb_u_u127 = (String.concat "" [dtb_u_u123; "\n"; (Driver_dSplit.v_splitName dtb_u_u126); "\n"; (Driver_dSplit.v_splitPath dtb_u_u126); "\n"; ((B_dData_dString.v_join " ") (Driver_dSplit.v_splitDeps dtb_u_u126)); "\n"]) in (let dtb_u_u135 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u125) _u_ueffTok) in (let dtb_u_u141 = Obj.obj ((if dtb_u_u135 then (((fun dtb_u_u145 dtb_u_u146 -> (Obj.repr ((fun (dtb_u_u147 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u148 = Obj.obj (dtb_u_u146) in (dtb_u_u145 (dtb_u_u148 dtb_u_u147))))))) (fun (dtb_u_u149 : string) -> (dtb_u_u149 = dtb_u_u127))) ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u125)) else (let dtb_u_u151 = false in (Obj.repr ((fun (dtb_u_u152 : Vuna_dCore.t_EffUnit) -> dtb_u_u151)))))) in (let dtb_u_u153 = (dtb_u_u141 _u_ueffTok) in (let dtb_u_u159 = Obj.obj ((if dtb_u_u153 then (let dtb_u_u162 = Vuna_dCore.C_Unit_MkUnit in (Obj.repr ((fun (dtb_u_u163 : Vuna_dCore.t_EffUnit) -> dtb_u_u162)))) else (Obj.repr ((fun (dtb_u_u168 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u171 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u125) dtb_u_u127) dtb_u_u168) in (let dtb_u_u173 = Vuna_dCore.C_Unit_MkUnit in dtb_u_u173))))))) in (let dtb_u_u175 = (dtb_u_u159 _u_ueffTok) in (((((v_saveCodegenReuseGo_u_udirect nFs) mc0) mc1) dtb_u_u121) _u_ueffTok)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u177 = Vuna_dCore.C_Unit_MkUnit in dtb_u_u177)
  | _ -> failwith "DT: impossible branch"
))

# 342 "Vuna/Compiler/Driver/Compile.vuna"
let v_saveCodegenReuse = (fun (dtb_u_u179 : string) (dtb_u_u180 : string) (dtb_u_u184 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) (dtb_u_u185 : Driver_dSplit.t_SplitFile Vuna_dCore.t_List) -> (match dtb_u_u184 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u186) -> (Obj.repr ((fun (dtb_u_u191 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u194 = ((((v_ensureDirPath_u_udirect dtb_u_u179) dtb_u_u180) ((dtb_u_u186).Driver_dSplit.f_SplitReuse_srDir ^ "/.codegen-reuse")) dtb_u_u191) in (let dtb_u_u202 = (((((v_saveCodegenReuseGo_u_udirect dtb_u_u179) dtb_u_u186) dtb_u_u185) (dtb_u_u186).Driver_dSplit.f_SplitReuse_srKeys) dtb_u_u191) in (let dtb_u_u204 = Vuna_dCore.C_Unit_MkUnit in dtb_u_u204))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u207 = Vuna_dCore.C_Unit_MkUnit in (Obj.repr ((fun (dtb_u_u208 : Vuna_dCore.t_EffUnit) -> dtb_u_u207))))
  | _ -> failwith "DT: impossible branch"
))

# 342 "Vuna/Compiler/Driver/Compile.vuna"
let v_saveCodegenReuse_u_udirect = (fun (nFs : string) (nProcess : string) (mc0 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) (mc1 : Driver_dSplit.t_SplitFile Vuna_dCore.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u186) -> (let dtb_u_u194 = ((((v_ensureDirPath_u_udirect nFs) nProcess) ((dtb_u_u186).Driver_dSplit.f_SplitReuse_srDir ^ "/.codegen-reuse")) _u_ueffTok) in (let dtb_u_u202 = (((((v_saveCodegenReuseGo_u_udirect nFs) dtb_u_u186) mc1) (dtb_u_u186).Driver_dSplit.f_SplitReuse_srKeys) _u_ueffTok) in (let dtb_u_u204 = Vuna_dCore.C_Unit_MkUnit in dtb_u_u204)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u207 = Vuna_dCore.C_Unit_MkUnit in dtb_u_u207)
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged = (fun (dtb_u_u209 : string) (dtb_u_u212 : string) (dtb_u_u213 : string) -> (Obj.repr ((fun (dtb_u_u218 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u221 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u218) in (if dtb_u_u221 then (let dtb_u_u229 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u218) in (if (dtb_u_u229 = dtb_u_u213) then (let dtb_u_u231 = 0 in dtb_u_u231) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u213) dtb_u_u218))) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u209) dtb_u_u212) dtb_u_u213) dtb_u_u218)))))))

# 409 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeFileIfChanged_u_udirect = (fun (nFs : string) (path : string) (content : string) _u_ueffTok -> (let dtb_u_u221 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u221 then (let dtb_u_u229 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u229 = content) then (let dtb_u_u231 = 0 in dtb_u_u231) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) path) content) _u_ueffTok))) else ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) path) content) _u_ueffTok))))

# 449 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles = (fun (dtb_u_u233 : string) (dtb_u_u234 : string) (dtb_u_u238 : string) (dtb_u_u239 : string) -> (let dtb_u_u240 = (dtb_u_u238 ^ "/ffi") in (Obj.repr ((fun (dtb_u_u245 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u248 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u233) dtb_u_u240) dtb_u_u245) in (let dtb_u_u254 = Obj.obj ((if dtb_u_u248 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u233) dtb_u_u240) else (let dtb_u_u257 = false in (Obj.repr ((fun (dtb_u_u258 : Vuna_dCore.t_EffUnit) -> dtb_u_u257)))))) in (let dtb_u_u259 = (dtb_u_u254 dtb_u_u245) in (if (if dtb_u_u248 then dtb_u_u259 else false) then (let dtb_u_u267 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u233) dtb_u_u240) dtb_u_u245) in (let dtb_u_u268 = ((B_dData_dList.v_filter (fun (dtb_u_u298 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u298))) dtb_u_u267) in (let dtb_u_u276 = ((((v_ensureDirPath_u_udirect dtb_u_u233) dtb_u_u234) (dtb_u_u239 ^ "/ffi")) dtb_u_u245) in (let dtb_u_u293 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u284 : string) -> (Obj.repr ((fun (dtb_u_u289 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u292 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u233) (String.concat "" [dtb_u_u240; "/"; ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (Obj.magic dtb_u_u284))])) dtb_u_u289) in ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u233) (String.concat "" [dtb_u_u239; "/ffi/"; ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (Obj.magic dtb_u_u284))])) dtb_u_u292) dtb_u_u289))))))) dtb_u_u268) dtb_u_u245) in (let dtb_u_u295 = ((B_dData_dList.v_map (fun (dtb_u_u297 : string) -> ("ffi/" ^ ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (Obj.magic dtb_u_u297))))) dtb_u_u268) in dtb_u_u295))))) else (let dtb_u_u300 = Vuna_dCore.C_List_Nil in dtb_u_u300))))))))))

# 449 "Vuna/Compiler/Driver/Compile.vuna"
let v_copyFfiFiles_u_udirect = (fun (nFs : string) (nProcess : string) (ctxDir : string) (outDir : string) _u_ueffTok -> (let dtb_u_u240 = (ctxDir ^ "/ffi") in (let dtb_u_u248 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u240) _u_ueffTok) in (let dtb_u_u254 = Obj.obj ((if dtb_u_u248 then ((B_dEffect_dFs.v_fsIsDirectory nFs) dtb_u_u240) else (let dtb_u_u257 = false in (Obj.repr ((fun (dtb_u_u258 : Vuna_dCore.t_EffUnit) -> dtb_u_u257)))))) in (let dtb_u_u259 = (dtb_u_u254 _u_ueffTok) in (if (if dtb_u_u248 then dtb_u_u259 else false) then (let dtb_u_u267 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u240) _u_ueffTok) in (let dtb_u_u268 = ((B_dData_dList.v_filter (fun (dtb_u_u298 : string) -> ((B_dData_dString.v_endsWith ".c") dtb_u_u298))) dtb_u_u267) in (let dtb_u_u276 = ((((v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/ffi")) _u_ueffTok) in (let dtb_u_u293 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u284 : string) -> (Obj.repr ((fun (dtb_u_u289 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u292 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [dtb_u_u240; "/"; ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (Obj.magic dtb_u_u284))])) dtb_u_u289) in ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (String.concat "" [outDir; "/ffi/"; ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (Obj.magic dtb_u_u284))])) dtb_u_u292) dtb_u_u289))))))) dtb_u_u268) _u_ueffTok) in (let dtb_u_u295 = ((B_dData_dList.v_map (fun (dtb_u_u297 : string) -> ("ffi/" ^ ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (Obj.magic dtb_u_u297))))) dtb_u_u268) in dtb_u_u295))))) else (let dtb_u_u300 = Vuna_dCore.C_List_Nil in dtb_u_u300)))))))

# 422 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized = (fun (dtb_u_u302 : string) (dtb_u_u303 : string) (dtb_u_u304 : string) (dtb_u_u309 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u310 : string) (dtb_u_u311 : Driver_dSplit.t_SplitFile Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u316 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u319 = ((((v_ensureDirPath_u_udirect dtb_u_u302) dtb_u_u304) dtb_u_u310) dtb_u_u316) in (let dtb_u_u327 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect dtb_u_u302) dtb_u_u303) dtb_u_u304) dtb_u_u309) dtb_u_u316) in (let dtb_u_u335 = ((((v_writeFileIfChanged_u_udirect dtb_u_u302) (String.concat "" [dtb_u_u310; "/"; Loader_dCompilerId.v_buildIdFileName])) (dtb_u_u327 ^ "\n")) dtb_u_u316) in (let dtb_u_u336 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u344 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect dtb_u_u302) dtb_u_u310) dtb_u_u311) dtb_u_u316) in (match dtb_u_u344 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u345) -> (let dtb_u_u347 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u345)) in dtb_u_u347)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u349) -> (let dtb_u_u350 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u351 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u359 = (((((v_copyFfiFiles_u_udirect dtb_u_u302) dtb_u_u304) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u309)) dtb_u_u310) dtb_u_u316) in (let dtb_u_u367 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u302) (dtb_u_u310 ^ "/build.sh")) ((Driver_dSplit.v_buildScript dtb_u_u311) dtb_u_u359)) dtb_u_u316) in (let dtb_u_u368 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u370 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u349)) in dtb_u_u370))))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 422 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeCompiledNormalized_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (outDir : string) (files : Driver_dSplit.t_SplitFile Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u319 = ((((v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u327 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u335 = ((((v_writeFileIfChanged_u_udirect nFs) (String.concat "" [outDir; "/"; Loader_dCompilerId.v_buildIdFileName])) (dtb_u_u327 ^ "\n")) _u_ueffTok) in (let dtb_u_u336 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-compiled-start") else 0) in (let dtb_u_u344 = ((((Driver_dSplit.v_writeSplitFilesIfChanged_u_udirect nFs) outDir) files) _u_ueffTok) in (match dtb_u_u344 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u345) -> (let dtb_u_u347 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u345)) in dtb_u_u347)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u349) -> (let dtb_u_u350 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "write-split-files-done") else 0) in (let dtb_u_u351 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "split-graph-done") else 0) in (let dtb_u_u359 = (((((v_copyFfiFiles_u_udirect nFs) nProcess) (Frontend_dPackages_dPkg.v_contextDir ctx)) outDir) _u_ueffTok) in (let dtb_u_u367 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dSplit.v_buildScript files) dtb_u_u359)) _u_ueffTok) in (let dtb_u_u368 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "build-script-done") else 0) in (let dtb_u_u370 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u349)) in dtb_u_u370))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 477 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript = (fun (dtb_u_u372 : string) (dtb_u_u375 : string) (dtb_u_u376 : string) (dtb_u_u377 : string) -> (Obj.repr ((fun (dtb_u_u382 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u385 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u372) dtb_u_u375) (Vuna_dCore.C_List__x58__x58_ ("sh", (Vuna_dCore.C_List__x58__x58_ ("build.sh", (Vuna_dCore.C_List__x58__x58_ (dtb_u_u376, Vuna_dCore.C_List_Nil))))))) dtb_u_u382) in (let dtb_u_u387 = (if (dtb_u_u385 = 0) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["build: "; dtb_u_u377; ": sh build.sh "; dtb_u_u376; " failed in "; dtb_u_u375; " (exit "; (string_of_int dtb_u_u385); ")"]))) in dtb_u_u387))))))

# 477 "Vuna/Compiler/Driver/Compile.vuna"
let v_runBuildScript_u_udirect = (fun (nProcess : string) (dir : string) (out : string) (name : string) _u_ueffTok -> (let dtb_u_u385 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) dir) (Vuna_dCore.C_List__x58__x58_ ("sh", (Vuna_dCore.C_List__x58__x58_ ("build.sh", (Vuna_dCore.C_List__x58__x58_ (out, Vuna_dCore.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u387 = (if (dtb_u_u385 = 0) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["build: "; name; ": sh build.sh "; out; " failed in "; dir; " (exit "; (string_of_int dtb_u_u385); ")"]))) in dtb_u_u387)))

# 489 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgKeyOf = (fun (name : string) -> (Loader_dContentAddress.v_addrOf (Vuna_dCore.C_List__x58__x58_ ("pkg", (Vuna_dCore.C_List__x58__x58_ (name, Vuna_dCore.C_List_Nil))))))

# 509 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextImplicitImports = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (Frontend_dPackages_dPkg.v_packageImplicitImports dtb__73)
  | _ -> failwith "DT: impossible branch"
))

# 515 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgImplicitPair = (fun (entry : Loader_dClosureGraph.t_ClosurePkg) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (entry).Loader_dClosureGraph.f_ClosurePkg_peName; B_dData_dTuple.f_Tuple2_t2_u1 = (entry).Loader_dClosureGraph.f_ClosurePkg_peImplicitImports })

# 521 "Vuna/Compiler/Driver/Compile.vuna"
let v_needsImport = (fun (imports : string Vuna_dCore.t_List) (name : string) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName name) imports)))

# 524 "Vuna/Compiler/Driver/Compile.vuna"
let v_appendImplicit = (fun (implicitByPkg : (string, bool) B_dContainer_dHashMap.t_HashMap) (hasBase : bool) (m : Loader_dClosureGraph.t_ClosureMod) -> (let enabled = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (m).Loader_dClosureGraph.f_ClosureMod_cmPkg) implicitByPkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> dtb__74
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (let needs = (v_needsImport (m).Loader_dClosureGraph.f_ClosureMod_cmImports) in (let coreImport = (if (if ((m).Loader_dClosureGraph.f_ClosureMod_cmName = "Vuna.Core") then true else (Vuna_dCore.v_not (needs "Vuna.Core"))) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ ("Vuna.Core", Vuna_dCore.C_List_Nil))) in (let baseImport = (if (if (if (if (if hasBase then enabled else false) then ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg <> "vuna-core") else false) then ((m).Loader_dClosureGraph.f_ClosureMod_cmName <> "Base") else false) then (needs "Base") else false) then (Vuna_dCore.C_List__x58__x58_ ("Base", Vuna_dCore.C_List_Nil)) else Vuna_dCore.C_List_Nil) in (let extra = ((B_dData_dList.v_append coreImport) baseImport) in (match extra with
  | Vuna_dCore.C_List_Nil -> m
  | _ -> { Loader_dClosureGraph.f_ClosureMod_cmPkg = (m).Loader_dClosureGraph.f_ClosureMod_cmPkg; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgEnv; Loader_dClosureGraph.f_ClosureMod_cmName = (m).Loader_dClosureGraph.f_ClosureMod_cmName; Loader_dClosureGraph.f_ClosureMod_cmPath = (m).Loader_dClosureGraph.f_ClosureMod_cmPath; Loader_dClosureGraph.f_ClosureMod_cmSrc = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Loader_dClosureGraph.f_ClosureMod_cmKey = (m).Loader_dClosureGraph.f_ClosureMod_cmKey; Loader_dClosureGraph.f_ClosureMod_cmImports = ((B_dData_dList.v_append (m).Loader_dClosureGraph.f_ClosureMod_cmImports) extra); Loader_dClosureGraph.f_ClosureMod_cmAddr = "" }
)))))))

# 553 "Vuna/Compiler/Driver/Compile.vuna"
let v_isDepModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg <> (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 556 "Vuna/Compiler/Driver/Compile.vuna"
let v_isSelfModOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))

# 568 "Vuna/Compiler/Driver/Compile.vuna"
let v_depSrcOf = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__75) -> dtb__75
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 578 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcPairOf = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Driver_dCompile_dIfaceStore.v_modNameOf m); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" [(m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey; "|"; (m).Loader_dClosureGraph.f_ClosureMod_cmSrc]) })

# 575 "Vuna/Compiler/Driver/Compile.vuna"
let v_srcTblOf = (fun (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map v_srcPairOf) mods)))

# 582 "Vuna/Compiler/Driver/Compile.vuna"
let v_stateKeyOf = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosureGraph.t_ClosureMod) -> (Loader_dContentAddress.v_addrOf ((B_dData_dList.v_append (Vuna_dCore.C_List__x58__x58_ ("module-state", (Vuna_dCore.C_List__x58__x58_ (Driver_dCompile_dIfaceStore.v_stateObjectCodec, (Vuna_dCore.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey, (Vuna_dCore.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmName, (Vuna_dCore.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmSrc, (Vuna_dCore.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmPkgEnv, Vuna_dCore.C_List_Nil))))))))))))) ((B_dData_dList.v_map (v_depSrcOf srcTbl)) (m).Loader_dClosureGraph.f_ClosureMod_cmImports))))

# 587 "Vuna/Compiler/Driver/Compile.vuna"
let v_withAddr = (fun (srcTbl : (string, string) B_dContainer_dHashMap.t_HashMap) (m : Loader_dClosureGraph.t_ClosureMod) -> { Loader_dClosureGraph.f_ClosureMod_cmPkg = (m).Loader_dClosureGraph.f_ClosureMod_cmPkg; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (m).Loader_dClosureGraph.f_ClosureMod_cmPkgEnv; Loader_dClosureGraph.f_ClosureMod_cmName = (m).Loader_dClosureGraph.f_ClosureMod_cmName; Loader_dClosureGraph.f_ClosureMod_cmPath = (m).Loader_dClosureGraph.f_ClosureMod_cmPath; Loader_dClosureGraph.f_ClosureMod_cmSrc = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Loader_dClosureGraph.f_ClosureMod_cmKey = (m).Loader_dClosureGraph.f_ClosureMod_cmKey; Loader_dClosureGraph.f_ClosureMod_cmImports = (m).Loader_dClosureGraph.f_ClosureMod_cmImports; Loader_dClosureGraph.f_ClosureMod_cmAddr = ((v_stateKeyOf srcTbl) m) })

# 609 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithRaw = (fun (pkgs : Loader_dClosureGraph.t_ClosurePkg Vuna_dCore.t_List) (mods0 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (let hasBase = ((B_dData_dList.v_memName "Base") ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) mods0)) in (let implicitByPkg = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map v_pkgImplicitPair) pkgs)) in (let mods = ((B_dData_dList.v_map ((v_appendImplicit implicitByPkg) hasBase)) mods0) in (let srcTbl = (v_srcTblOf mods) in ((B_dData_dList.v_map (v_withAddr srcTbl)) mods))))))

# 621 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanClosureModsEff = (fun (dtb_u_u423 : string) (dtb_u_u424 : string) (dtb_u_u425 : string) (dtb_u_u426 : string) (dtb_u_u432 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u433 : Loader_dClosureGraph.t_ClosurePkg Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u438 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u441 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u438) in (let dtb_u_u449 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u424) dtb_u_u438) in (let dtb_u_u457 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect dtb_u_u423) dtb_u_u432) dtb_u_u433) dtb_u_u438) in (let dtb_u_u465 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u424) dtb_u_u438) in (let dtb_u_u473 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") dtb_u_u438) in (let dtb_u_u475 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u457; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u465 - dtb_u_u449) } in dtb_u_u475))))))))))

# 621 "Vuna/Compiler/Driver/Compile.vuna"
let v_scanClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u441 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u449 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u457 = ((((Driver_dCompile_dScan.v_closureModsEff_u_udirect nFs) ctx) pkgs) _u_ueffTok) in (let dtb_u_u465 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u473 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.compute") _u_ueffTok) in (let dtb_u_u475 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u457; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u465 - dtb_u_u449) } in dtb_u_u475)))))))

# 631 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff = (fun (dtb_u_u477 : string) (dtb_u_u478 : string) (dtb_u_u479 : string) (dtb_u_u480 : string) (dtb_u_u486 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u487 : Loader_dClosureGraph.t_ClosurePkg Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u492 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u495 = (((((((v_scanClosureModsEff_u_udirect dtb_u_u477) dtb_u_u478) dtb_u_u479) dtb_u_u480) dtb_u_u486) dtb_u_u487) dtb_u_u492) in (let dtb_u_u496 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u495) in (let dtb_u_u497 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u495) in (let dtb_u_u498 = ((v_ifaceModsWithRaw dtb_u_u487) dtb_u_u496) in (let dtb_u_u504 = Obj.obj ((let dtb_u_u507 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u498)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else dtb_u_u497 / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u508 : Vuna_dCore.t_EffUnit) -> dtb_u_u507))))) in (let dtb_u_u509 = (dtb_u_u504 dtb_u_u492) in (let dtb_u_u510 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u498) in (let dtb_u_u511 = (Driver_dGraph.v_graphStats dtb_u_u510) in (let dtb_u_u512 = (match (Driver_dGraph.v_graphLayers dtb_u_u510) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u517) -> (string_of_int (B_dData_dList.v_length dtb_u_u517))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u518) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u513 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u511).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u511).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u511).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u512])) else 0) in (let dtb_u_u515 = dtb_u_u498 in dtb_u_u515)))))))))))))))

# 631 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsWithEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u495 = (((((((v_scanClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) pkgs) _u_ueffTok) in (let dtb_u_u496 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u495) in (let dtb_u_u497 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u495) in (let dtb_u_u498 = ((v_ifaceModsWithRaw pkgs) dtb_u_u496) in (let dtb_u_u504 = Obj.obj ((let dtb_u_u507 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-mods-phases n="; (string_of_int (B_dData_dList.v_length dtb_u_u498)); " closure="; (string_of_int (if 1000 = 0 then failwith "division by zero" else dtb_u_u497 / 1000)); "ms assign=direct"])) else 0) in (Obj.repr ((fun (dtb_u_u508 : Vuna_dCore.t_EffUnit) -> dtb_u_u507))))) in (let dtb_u_u509 = (dtb_u_u504 _u_ueffTok) in (let dtb_u_u510 = (Driver_dGraph.v_ifaceGraphOf dtb_u_u498) in (let dtb_u_u511 = (Driver_dGraph.v_graphStats dtb_u_u510) in (let dtb_u_u512 = (match (Driver_dGraph.v_graphLayers dtb_u_u510) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u517) -> (string_of_int (B_dData_dList.v_length dtb_u_u517))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u518) -> "cycle"
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u513 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-graph nodes="; (string_of_int (dtb_u_u511).Driver_dGraph.f_GraphStats_gsNodes); " edges="; (string_of_int (dtb_u_u511).Driver_dGraph.f_GraphStats_gsEdges); " ext="; (string_of_int (dtb_u_u511).Driver_dGraph.f_GraphStats_gsExternal); " layers="; dtb_u_u512])) else 0) in (let dtb_u_u515 = dtb_u_u498 in dtb_u_u515))))))))))))

# 661 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModOfRoot = (fun (name : string) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = name))

# 674 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_dedupClosureModsGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__92, dtb__93) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (dtb__92).Loader_dClosureGraph.f_ClosureMod_cmPath) mc0) then ((v_dedupClosureModsGo mc0) dtb__93) else (Vuna_dCore.C_List__x58__x58_ (dtb__92, ((v_dedupClosureModsGo (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (dtb__92).Loader_dClosureGraph.f_ClosureMod_cmPath) true) mc0)) dtb__93))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 671 "Vuna/Compiler/Driver/Compile.vuna"
let v_dedupClosureMods = (fun (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> ((v_dedupClosureModsGo (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) mods))

# 664 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureModsOfRoots = (fun (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (roots : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) -> (v_dedupClosureMods ((B_dData_dList.v_concatMap (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((B_dData_dList.v_filter (v_closureModOfRoot (Frontend_dPackages_dPkg.v_rootName r))) raw))) roots)))

# 716 "Vuna/Compiler/Driver/Compile.vuna"
let v_depModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> ((B_dData_dList.v_filter (v_isDepModOf ctx)) mods))

# 719 "Vuna/Compiler/Driver/Compile.vuna"
let v_selfModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> ((B_dData_dList.v_filter (v_isSelfModOf ctx)) mods))

# 746 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureName = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmName)

# 749 "Vuna/Compiler/Driver/Compile.vuna"
let v_closureOrderLess = (fun (a : Loader_dClosureGraph.t_ClosureMod) (b : Loader_dClosureGraph.t_ClosureMod) -> (let ka = (Base_dHash.v_contentKey (v_closureName a)) in (let kb = (Base_dHash.v_contentKey (v_closureName b)) in (if (ka <> kb) then (ka < kb) else ((v_closureName a) <= (v_closureName b))))))

# 756 "Vuna/Compiler/Driver/Compile.vuna"
let v_closurePairLess = (fun (a : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) (b : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> ((v_closureOrderLess (B_dData_dTuple_dOps.v_firstOf a)) (B_dData_dTuple_dOps.v_firstOf b)))

# 759 "Vuna/Compiler/Driver/Compile.vuna"
let v_orderClosurePairs = (fun (pairs : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((B_dData_dSort.v_sortBy v_closurePairLess) pairs))

# 762 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgEq = (fun (p : string) (m : Loader_dClosureGraph.t_ClosureMod) -> ((m).Loader_dClosureGraph.f_ClosureMod_cmPkg = p))

# 765 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_distinctPkgs = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__94, dtb__95) -> (if ((B_dData_dList.v_memName (dtb__94).Loader_dClosureGraph.f_ClosureMod_cmPkg) mc1) then ((v_distinctPkgs dtb__95) mc1) else ((v_distinctPkgs dtb__95) (Vuna_dCore.C_List__x58__x58_ ((dtb__94).Loader_dClosureGraph.f_ClosureMod_cmPkg, mc1))))
  | Vuna_dCore.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 771 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_probePairs = (fun (dtb_u_u547 : string) (dtb_u_u548 : string) (dtb_u_u552 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u553 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (match dtb_u_u553 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u554, dtb_u_u555) -> (Obj.repr ((fun (dtb_u_u560 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u563 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u547) dtb_u_u548) dtb_u_u552) dtb_u_u554) dtb_u_u560) in (let dtb_u_u571 = (((((v_probePairs_u_udirect dtb_u_u547) dtb_u_u548) dtb_u_u552) dtb_u_u555) dtb_u_u560) in (match dtb_u_u563 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u579 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u560) in (let dtb_u_u581 = dtb_u_u571 in dtb_u_u581))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u583) -> (let dtb_u_u591 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u560) in (let dtb_u_u593 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u554; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u583 }, dtb_u_u571)) in dtb_u_u593))
  | _ -> failwith "DT: impossible branch"
))))))
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u596 = Vuna_dCore.C_List_Nil in (Obj.repr ((fun (dtb_u_u597 : Vuna_dCore.t_EffUnit) -> dtb_u_u596))))
  | _ -> failwith "DT: impossible branch"
))
# 771 "Vuna/Compiler/Driver/Compile.vuna"
and v_probePairs_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) _u_ueffTok -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u554, dtb_u_u555) -> (let dtb_u_u563 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u554) _u_ueffTok) in (let dtb_u_u571 = (((((v_probePairs_u_udirect nFs) nEnv) mc0) dtb_u_u555) _u_ueffTok) in (match dtb_u_u563 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u579 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u581 = dtb_u_u571 in dtb_u_u581))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u583) -> (let dtb_u_u591 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u593 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u554; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u583 }, dtb_u_u571)) in dtb_u_u593))
  | _ -> failwith "DT: impossible branch"
)))
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u596 = Vuna_dCore.C_List_Nil in dtb_u_u596)
  | _ -> failwith "DT: impossible branch"
))

# 788 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_findDepPackage = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__107, dtb__108) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__107) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__107)) else ((v_findDepPackage mc0) dtb__108))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 853 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_duplicateNamesOf = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__109, dtb__110) -> (if ((B_dData_dList.v_memName dtb__109) dtb__110) then true else (v_duplicateNamesOf dtb__110))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 850 "Vuna/Compiler/Driver/Compile.vuna"
let v_duplicatePairNames = (fun (pairs : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (v_duplicateNamesOf ((B_dData_dList.v_map (fun (pair : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic pair))))) pairs)))

# 867 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_rootExportsOf = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__111, dtb__112) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__111) = mc0) then (dtb__111).Frontend_dPackages_dPkg.f_Root_rootExports else ((v_rootExportsOf mc0) dtb__112))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 879 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceLocNorm = (fun ctx -> ((Base_dLoc.v_locationPathUnder ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_rootDir) (Frontend_dPackages_dPkg.v_contextScanRoots ctx))) (Frontend_dPackages_dPkg.v_contextDir ctx)))

# 968 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested = (fun (dtb_u_u612 : string) -> (Obj.repr ((fun (dtb_u_u619 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u622 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u612) "VUNA_ELAB_FULL") dtb_u_u619) in (let dtb_u_u624 = (dtb_u_u622 = "1") in dtb_u_u624))))))

# 968 "Vuna/Compiler/Driver/Compile.vuna"
let v_elabFullRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u622 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_ELAB_FULL") _u_ueffTok) in (let dtb_u_u624 = (dtb_u_u622 = "1") in dtb_u_u624)))

# 976 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested = (fun (dtb_u_u626 : string) -> (Obj.repr ((fun (dtb_u_u633 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u636 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u626) "VUNA_IFACE_AUDIT") dtb_u_u633) in (let dtb_u_u638 = (dtb_u_u636 = "1") in dtb_u_u638))))))

# 976 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u636 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_AUDIT") _u_ueffTok) in (let dtb_u_u638 = (dtb_u_u636 = "1") in dtb_u_u638)))

# 986 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkSignatureOf = (fun (mc0 : (Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__117) -> ("err\n" ^ (Base_dDiagnostic.v_diagText dtb__117))
  | Base_dDiagnostic.C_Check_OkC (dtb__118) -> "ok\n"
  | _ -> failwith "DT: impossible branch"
))

# 992 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitSignatureOf = (fun (mc0 : (Driver_dSplit.t_SplitFile Vuna_dCore.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) -> (match mc0 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__119) -> ("err\n" ^ (Base_dDiagnostic.v_diagText dtb__119))
  | Base_dDiagnostic.C_Check_OkC (dtb__120) -> ("ok\n" ^ ((Base_dEncoding.v_encTop Driver_dSplit.v_encSplitFiles) (B_dData_dTuple_dOps.v_firstOf dtb__120)))
  | _ -> failwith "DT: impossible branch"
))

# 996 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_joinLines = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__121, dtb__122) -> (if (((Vuna_dCore.v__x61__x61_ (B_dData_dList.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_List_ua B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String)) dtb__122) Vuna_dCore.C_List_Nil) then dtb__121 else (String.concat "" [dtb__121; "\n"; (v_joinLines dtb__122)]))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1002 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompare = (fun (subject : string) (at : string) (s : string) (f : string) -> (if (s = f) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_err (String.concat "" ["iface-audit-mismatch subject="; subject; " at="; at; " summary="; (string_of_int (Driver_dCompile_dScan.v_textHash s)); "/"; (string_of_int (String.length s)); " full="; (string_of_int (Driver_dCompile_dScan.v_textHash f)); "/"; (string_of_int (String.length f))]))))

# 1023 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash = (fun (dtb_u_u653 : string) (dtb_u_u654 : string) (dtb_u_u655 : string) (dtb_u_u660 : Frontend_dPackages_dPkg.t_PackageContext) -> (let dtb_u_u661 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u660).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (Obj.repr ((fun (dtb_u_u666 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u669 = (((((Driver_dCompile_dBuildMeta.v_depIdentitiesEff_u_udirect dtb_u_u653) dtb_u_u654) dtb_u_u655) dtb_u_u660) dtb_u_u666) in (let dtb_u_u677 = (((Loader_dCompilerId.v_compilerTagEff_u_udirect dtb_u_u653) dtb_u_u654) dtb_u_u666) in (let dtb_u_u679 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u661); "|"; dtb_u_u677; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dBuildMeta.v_pairText) dtb_u_u669))])) in dtb_u_u679))))))))

# 1023 "Vuna/Compiler/Driver/Compile.vuna"
let v_packageEnvHash_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u661 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u669 = (((((Driver_dCompile_dBuildMeta.v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u677 = (((Loader_dCompilerId.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u679 = (Driver_dCompile_dScan.v_textHash (String.concat "" [(string_of_int dtb_u_u661); "|"; dtb_u_u677; "|"; (v_joinLines ((B_dData_dList.v_map Driver_dCompile_dBuildMeta.v_pairText) dtb_u_u669))])) in dtb_u_u679)))))

# 492 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff = (fun (dtb_u_u681 : string) (dtb_u_u682 : string) (dtb_u_u683 : string) (dtb_u_u688 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u693 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u696 = (((((v_packageEnvHash_u_udirect dtb_u_u681) dtb_u_u682) dtb_u_u683) dtb_u_u688) dtb_u_u693) in (let dtb_u_u697 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u688); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir dtb_u_u688); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u688)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u696); Loader_dClosureGraph.f_ClosurePkg_peImplicitImports = (v_contextImplicitImports dtb_u_u688) } in (let dtb_u_u717 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u705 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u710 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u713 = (((((v_packageEnvHash_u_udirect dtb_u_u681) dtb_u_u682) dtb_u_u683) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u705)) dtb_u_u710) in (let dtb_u_u715 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u705); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u705); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u705)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u713); Loader_dClosureGraph.f_ClosurePkg_peImplicitImports = (Frontend_dPackages_dPkg.v_packageImplicitImports dtb_u_u705) } in dtb_u_u715))))))) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u688)) dtb_u_u693) in (let dtb_u_u719 = (Vuna_dCore.C_List__x58__x58_ (dtb_u_u697, dtb_u_u717)) in dtb_u_u719))))))))

# 492 "Vuna/Compiler/Driver/Compile.vuna"
let v_pkgTableEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u696 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u697 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_contextDir ctx); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u696); Loader_dClosureGraph.f_ClosurePkg_peImplicitImports = (v_contextImplicitImports ctx) } in (let dtb_u_u717 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u705 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u710 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u713 = (((((v_packageEnvHash_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u705)) dtb_u_u710) in (let dtb_u_u715 = { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_packageName dtb_u_u705); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_packageDir dtb_u_u705); Loader_dClosureGraph.f_ClosurePkg_peKey = (v_pkgKeyOf (Frontend_dPackages_dPkg.v_packageName dtb_u_u705)); Loader_dClosureGraph.f_ClosurePkg_peEnv = (string_of_int dtb_u_u713); Loader_dClosureGraph.f_ClosurePkg_peImplicitImports = (Frontend_dPackages_dPkg.v_packageImplicitImports dtb_u_u705) } in dtb_u_u715))))))) (Driver_dCompile_dSemantics.v_depPackageList ctx)) _u_ueffTok) in (let dtb_u_u719 = (Vuna_dCore.C_List__x58__x58_ (dtb_u_u697, dtb_u_u717)) in dtb_u_u719)))))

# 601 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff = (fun (dtb_u_u721 : string) (dtb_u_u722 : string) (dtb_u_u723 : string) (dtb_u_u724 : string) (dtb_u_u730 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u735 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u738 = (((((v_pkgTableEff_u_udirect dtb_u_u721) dtb_u_u723) dtb_u_u724) dtb_u_u730) dtb_u_u735) in (((((((v_ifaceModsWithEff_u_udirect dtb_u_u721) dtb_u_u722) dtb_u_u723) dtb_u_u724) dtb_u_u730) dtb_u_u738) dtb_u_u735))))))

# 601 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u738 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (((((((v_ifaceModsWithEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u738) _u_ueffTok)))

# 653 "Vuna/Compiler/Driver/Compile.vuna"
let v_rawClosureModsEff = (fun (dtb_u_u739 : string) (dtb_u_u740 : string) (dtb_u_u741 : string) (dtb_u_u742 : string) (dtb_u_u748 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u753 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u756 = (((((v_pkgTableEff_u_udirect dtb_u_u739) dtb_u_u741) dtb_u_u742) dtb_u_u748) dtb_u_u753) in (let dtb_u_u764 = (((((((v_scanClosureModsEff_u_udirect dtb_u_u739) dtb_u_u740) dtb_u_u741) dtb_u_u742) dtb_u_u748) dtb_u_u756) dtb_u_u753) in (let dtb_u_u766 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u764) in dtb_u_u766)))))))

# 653 "Vuna/Compiler/Driver/Compile.vuna"
let v_rawClosureModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u756 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u764 = (((((((v_scanClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u756) _u_ueffTok) in (let dtb_u_u766 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u764) in dtb_u_u766))))

# 683 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextIfaceModsEff = (fun (dtb_u_u768 : string) (dtb_u_u769 : string) (dtb_u_u770 : string) (dtb_u_u771 : string) (dtb_u_u777 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u778 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u783 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u786 = (((((v_pkgTableEff_u_udirect dtb_u_u768) dtb_u_u770) dtb_u_u771) dtb_u_u778) dtb_u_u783) in (let dtb_u_u788 = ((v_ifaceModsWithRaw dtb_u_u786) ((v_closureModsOfRoots dtb_u_u777) (Frontend_dPackages_dPkg.v_contextScanRoots dtb_u_u778))) in dtb_u_u788))))))

# 683 "Vuna/Compiler/Driver/Compile.vuna"
let v_contextIfaceModsEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u786 = (((((v_pkgTableEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u788 = ((v_ifaceModsWithRaw dtb_u_u786) ((v_closureModsOfRoots raw) (Frontend_dPackages_dPkg.v_contextScanRoots ctx))) in dtb_u_u788)))

# 691 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods = (fun (dtb_u_u790 : string) (dtb_u_u791 : string) (dtb_u_u792 : string) (dtb_u_u793 : string) (dtb_u_u799 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u800 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (dtb_u_u800).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u802 = Vuna_dCore.C_List_Nil in (Obj.repr ((fun (dtb_u_u803 : Vuna_dCore.t_EffUnit) -> dtb_u_u802))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u804) -> ((((((v_contextIfaceModsEff dtb_u_u790) dtb_u_u791) dtb_u_u792) dtb_u_u793) dtb_u_u799) dtb_u_u800)
  | _ -> failwith "DT: impossible branch"
))

# 691 "Vuna/Compiler/Driver/Compile.vuna"
let v_summaryClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u802 = Vuna_dCore.C_List_Nil in dtb_u_u802)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u804) -> (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 710 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff = (fun (dtb_u_u805 : string) (dtb_u_u806 : string) (dtb_u_u807 : string) (dtb_u_u808 : string) (dtb_u_u814 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u819 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u822 = ((((((v_ifaceModsEff_u_udirect dtb_u_u805) dtb_u_u806) dtb_u_u807) dtb_u_u808) dtb_u_u814) dtb_u_u819) in (((((Driver_dCompile_dIfaceStore.v_readStateListInEff_u_udirect dtb_u_u805) dtb_u_u807) dtb_u_u814) dtb_u_u822) dtb_u_u819))))))

# 710 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifacesForContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u822 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((Driver_dCompile_dIfaceStore.v_readStateListInEff_u_udirect nFs) nEnv) ctx) dtb_u_u822) _u_ueffTok)))

# 1012 "Vuna/Compiler/Driver/Compile.vuna"
let v_depStateKeyTable = (fun (dtb_u_u823 : string) (dtb_u_u824 : string) (dtb_u_u825 : string) (dtb_u_u826 : string) (dtb_u_u832 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u837 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u840 = ((((((v_ifaceModsEff_u_udirect dtb_u_u823) dtb_u_u824) dtb_u_u825) dtb_u_u826) dtb_u_u832) dtb_u_u837) in (let dtb_u_u842 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u832) dtb_u_u840)) in dtb_u_u842))))))

# 1012 "Vuna/Compiler/Driver/Compile.vuna"
let v_depStateKeyTable_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u840 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u842 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u840)) in dtb_u_u842)))

# 1049 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModState = (fun (dtb_u_u844 : string) (dtb_u_u845 : string) (dtb_u_u846 : string) (dtb_u_u851 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u852 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u857 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u860 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect dtb_u_u844) dtb_u_u845) dtb_u_u851) dtb_u_u852) dtb_u_u857) in (if dtb_u_u860 then (let dtb_u_u868 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect dtb_u_u844) dtb_u_u845) dtb_u_u851) dtb_u_u852) dtb_u_u857) in (let dtb_u_u870 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u852; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u868 } in dtb_u_u870)) else (let dtb_u_u873 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u852; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u873)))))))

# 1049 "Vuna/Compiler/Driver/Compile.vuna"
let v_readOneModState_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u860 = (((((Driver_dCompile_dIfaceStore.v_stateHeaderMatchesEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (if dtb_u_u860 then (let dtb_u_u868 = (((((Driver_dCompile_dIfaceStore.v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u870 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u868 } in dtb_u_u870)) else (let dtb_u_u873 = { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u873))))

# 1080 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_readStates = (fun (mc0 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__150, dtb__151) -> (match (B_dData_dTuple_dOps.v_secondOf dtb__150) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_readStates dtb__151)
  | B_dData_dMaybe.C_Maybe_Just (dtb__152) -> (Vuna_dCore.C_List__x58__x58_ (dtb__152, (v_readStates dtb__151)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1098 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_fromDirty = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__153, dtb__154) -> (if ((B_dData_dString.v_startsWith (dtb__153 ^ ".")) mc1) then true else ((v_fromDirty dtb__154) mc1))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1093 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_anyExportFrom = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__155, dtb__156) -> (if ((v_fromDirty mc0) (dtb__155).Loader_dModules.f_ExportEntry_target) then true else ((v_anyExportFrom mc0) dtb__156))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1090 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportsFromDirty = (fun (dirty : string Vuna_dCore.t_List) (mi : Driver_dIface.t_ModuleState) -> ((v_anyExportFrom dirty) (Driver_dIface.v_msExportsOf mi)))

# 1105 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_dirtyFix = (fun (fuel : int) (dirty : string Vuna_dCore.t_List) (cands : Driver_dIface.t_ModuleState Vuna_dCore.t_List) -> (if (fuel <= 0) then dirty else (let added = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (if (Vuna_dCore.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)) then ((v_exportsFromDirty dirty) mi) else false))) cands)) in (if ((B_dData_dList.v_length added) = 0) then dirty else (((v_dirtyFix (fuel - 1)) ((B_dData_dList.v_append added) dirty)) cands)))))

# 1114 "Vuna/Compiler/Driver/Compile.vuna"
let v_collectClean = (fun (dirty0 : string Vuna_dCore.t_List) (cands : Driver_dIface.t_ModuleState Vuna_dCore.t_List) -> (let dirty = (((v_dirtyFix ((B_dData_dList.v_length cands) + 1)) dirty0) cands) in ((B_dData_dList.v_filter (fun (mi : Driver_dIface.t_ModuleState) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf mi)) dirty)))) cands)))

# 1067 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith = (fun (dtb_u_u898 : string) (dtb_u_u899 : string) (dtb_u_u900 : string) (dtb_u_u905 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u906 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u911 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u914 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u898) dtb_u_u899) dtb_u_u900) dtb_u_u905)) ((v_selfModsOf dtb_u_u905) dtb_u_u906)) dtb_u_u911) in (let dtb_u_u915 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf dtb_u_u905) dtb_u_u906)) in (let dtb_u_u916 = (v_readStates dtb_u_u914) in (let dtb_u_u917 = ((B_dData_dList.v_filter (fun (dtb_u_u922 : string) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName dtb_u_u922) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u916))))) dtb_u_u915) in (let dtb_u_u918 = ((v_collectClean dtb_u_u917) dtb_u_u916) in (let dtb_u_u920 = (if ((B_dData_dList.v_length dtb_u_u918) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u918))) in dtb_u_u920))))))))))

# 1067 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfoWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u914 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) mods)) _u_ueffTok) in (let dtb_u_u915 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) ((v_selfModsOf ctx) mods)) in (let dtb_u_u916 = (v_readStates dtb_u_u914) in (let dtb_u_u917 = ((B_dData_dList.v_filter (fun (dtb_u_u922 : string) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName dtb_u_u922) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u916))))) dtb_u_u915) in (let dtb_u_u918 = ((v_collectClean dtb_u_u917) dtb_u_u916) in (let dtb_u_u920 = (if ((B_dData_dList.v_length dtb_u_u918) = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb_u_u918))) in dtb_u_u920)))))))

# 381 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild = (fun (dtb_u_u923 : string) (dtb_u_u924 : string) (dtb_u_u925 : string) (dtb_u_u926 : string) (dtb_u_u932 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u933 : t_SplitInputs) -> (Obj.repr ((fun (dtb_u_u938 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u941 = ((((((v_ownCleanInfoWith_u_udirect dtb_u_u923) dtb_u_u925) dtb_u_u926) dtb_u_u932) (dtb_u_u933).f_SplitInputs_siClosure) dtb_u_u938) in (let dtb_u_u943 = (match dtb_u_u941 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u945) -> dtb_u_u945
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u943))))))

# 381 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanIfacesForBuild_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (inputs : t_SplitInputs) _u_ueffTok -> (let dtb_u_u941 = ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siClosure) _u_ueffTok) in (let dtb_u_u943 = (match dtb_u_u941 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u945) -> dtb_u_u945
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u943)))

# 1060 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo = (fun (dtb_u_u946 : string) (dtb_u_u947 : string) (dtb_u_u948 : string) (dtb_u_u949 : string) (dtb_u_u955 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u960 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u963 = ((((((v_ifaceModsEff_u_udirect dtb_u_u946) dtb_u_u947) dtb_u_u948) dtb_u_u949) dtb_u_u955) dtb_u_u960) in ((((((v_ownCleanInfoWith_u_udirect dtb_u_u946) dtb_u_u948) dtb_u_u949) dtb_u_u955) dtb_u_u963) dtb_u_u960))))))

# 1060 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanInfo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u963 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) dtb_u_u963) _u_ueffTok)))

# 1121 "Vuna/Compiler/Driver/Compile.vuna"
let v_modNameIn = (fun (names : string Vuna_dCore.t_List) (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosureGraph.f_ClosureMod_cmName) names))

# 1125 "Vuna/Compiler/Driver/Compile.vuna"
let v_missReasonOf = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "no-iface"
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> dtb__164
  | _ -> failwith "DT: impossible branch"
))

# 1130 "Vuna/Compiler/Driver/Compile.vuna"
let v_missPairEff = (fun (dtb_u_u968 : string) (dtb_u_u969 : string) (dtb_u_u973 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u974 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u979 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u982 = (((((Driver_dCompile_dIfaceStore.v_stateMissReasonEff_u_udirect dtb_u_u968) dtb_u_u969) dtb_u_u973) dtb_u_u974) dtb_u_u979) in (let dtb_u_u984 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u974).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (v_missReasonOf dtb_u_u982) } in dtb_u_u984))))))

# 1130 "Vuna/Compiler/Driver/Compile.vuna"
let v_missPairEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u982 = (((((Driver_dCompile_dIfaceStore.v_stateMissReasonEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u984 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (v_missReasonOf dtb_u_u982) } in dtb_u_u984)))

# 1142 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff = (fun (dtb_u_u986 : string) (dtb_u_u987 : string) (dtb_u_u988 : string) (dtb_u_u989 : string) (dtb_u_u995 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u1000 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1003 = ((((((v_ifaceModsEff_u_udirect dtb_u_u986) dtb_u_u987) dtb_u_u988) dtb_u_u989) dtb_u_u995) dtb_u_u1000) in (let dtb_u_u1011 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState dtb_u_u986) dtb_u_u988) dtb_u_u989) dtb_u_u995)) ((v_selfModsOf dtb_u_u995) dtb_u_u1003)) dtb_u_u1000) in (let dtb_u_u1012 = ((v_selfModsOf dtb_u_u995) dtb_u_u1003) in (let dtb_u_u1013 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u1012) in (let dtb_u_u1014 = (v_readStates dtb_u_u1011) in (let dtb_u_u1015 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1014) in (let dtb_u_u1016 = ((B_dData_dList.v_filter (fun (dtb_u_u1040 : string) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName dtb_u_u1040) dtb_u_u1015)))) dtb_u_u1013) in (let dtb_u_u1017 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1014) + 1)) Vuna_dCore.C_List_Nil) dtb_u_u1014) in (let dtb_u_u1018 = ((B_dData_dList.v_filter (fun (dtb_u_u1039 : string) -> (if (Vuna_dCore.v_not ((B_dData_dList.v_memName dtb_u_u1039) dtb_u_u1016)) then (Vuna_dCore.v_not ((B_dData_dList.v_memName dtb_u_u1039) dtb_u_u1017)) else false))) dtb_u_u1013) in (let dtb_u_u1019 = ((B_dData_dList.v_filter (fun (dtb_u_u1038 : string) -> ((B_dData_dList.v_memName dtb_u_u1038) dtb_u_u1017))) dtb_u_u1013) in (let dtb_u_u1020 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u995) in (let dtb_u_u1021 = ((B_dData_dList.v_filter (v_modNameIn dtb_u_u1016)) dtb_u_u1012) in (let dtb_u_u1029 = (((Base_dWalk.v_mapEff_u_udirect (((v_missPairEff dtb_u_u986) dtb_u_u988) dtb_u_u995)) dtb_u_u1021) dtb_u_u1000) in (let dtb_u_u1030 = ((B_dData_dList.v_map (fun (dtb_u_u1037 : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" ["explain "; dtb_u_u1020; " "; ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1037))); " stale:"; ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1037)))]))) dtb_u_u1029) in (let dtb_u_u1031 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1035 : string) -> (String.concat "" ["explain "; dtb_u_u1020; " "; ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (Obj.magic dtb_u_u1035)); " hit"]))) dtb_u_u1018)) ((B_dData_dList.v_append dtb_u_u1030) ((B_dData_dList.v_map (fun (dtb_u_u1036 : string) -> (String.concat "" ["explain "; dtb_u_u1020; " "; ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (Obj.magic dtb_u_u1036)); " stale:reexport-dirty"]))) dtb_u_u1019))) in (let dtb_u_u1033 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb_u_u1031) in dtb_u_u1033))))))))))))))))))))

# 1142 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainContextEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u1003 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u1011 = (((Base_dWalk.v_mapEff_u_udirect ((((v_readOneModState nFs) nEnv) nProcess) ctx)) ((v_selfModsOf ctx) dtb_u_u1003)) _u_ueffTok) in (let dtb_u_u1012 = ((v_selfModsOf ctx) dtb_u_u1003) in (let dtb_u_u1013 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) dtb_u_u1012) in (let dtb_u_u1014 = (v_readStates dtb_u_u1011) in (let dtb_u_u1015 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1014) in (let dtb_u_u1016 = ((B_dData_dList.v_filter (fun (dtb_u_u1040 : string) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName dtb_u_u1040) dtb_u_u1015)))) dtb_u_u1013) in (let dtb_u_u1017 = (((v_dirtyFix ((B_dData_dList.v_length dtb_u_u1014) + 1)) Vuna_dCore.C_List_Nil) dtb_u_u1014) in (let dtb_u_u1018 = ((B_dData_dList.v_filter (fun (dtb_u_u1039 : string) -> (if (Vuna_dCore.v_not ((B_dData_dList.v_memName dtb_u_u1039) dtb_u_u1016)) then (Vuna_dCore.v_not ((B_dData_dList.v_memName dtb_u_u1039) dtb_u_u1017)) else false))) dtb_u_u1013) in (let dtb_u_u1019 = ((B_dData_dList.v_filter (fun (dtb_u_u1038 : string) -> ((B_dData_dList.v_memName dtb_u_u1038) dtb_u_u1017))) dtb_u_u1013) in (let dtb_u_u1020 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1021 = ((B_dData_dList.v_filter (v_modNameIn dtb_u_u1016)) dtb_u_u1012) in (let dtb_u_u1029 = (((Base_dWalk.v_mapEff_u_udirect (((v_missPairEff nFs) nEnv) ctx)) dtb_u_u1021) _u_ueffTok) in (let dtb_u_u1030 = ((B_dData_dList.v_map (fun (dtb_u_u1037 : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" ["explain "; dtb_u_u1020; " "; ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1037))); " stale:"; ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1037)))]))) dtb_u_u1029) in (let dtb_u_u1031 = ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (dtb_u_u1035 : string) -> (String.concat "" ["explain "; dtb_u_u1020; " "; ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (Obj.magic dtb_u_u1035)); " hit"]))) dtb_u_u1018)) ((B_dData_dList.v_append dtb_u_u1030) ((B_dData_dList.v_map (fun (dtb_u_u1036 : string) -> (String.concat "" ["explain "; dtb_u_u1020; " "; ((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (Obj.magic dtb_u_u1036)); " stale:reexport-dirty"]))) dtb_u_u1019))) in (let dtb_u_u1033 = ((B_dData_dSort.v_mergeSort B_dData_dString.v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb_u_u1031) in dtb_u_u1033)))))))))))))))))

# 1165 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) -> (((((v_explainContextEff nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)))

# 1165 "Vuna/Compiler/Driver/Compile.vuna"
let v_explainPackageEff_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> ((((((v_explainContextEff_u_udirect nFs) nClock) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok))

# 1169 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (((((v_ownCleanInfoWith nFs) nEnv) nProcess) ctx) mods))

# 1169 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownCleanModulesWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) _u_ueffTok -> ((((((v_ownCleanInfoWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok))

# 1194 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf = (fun (dtb_u_u1060 : string) (dtb_u_u1061 : string) (dtb_u_u1065 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u1070 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1073 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u1061) (dtb_u_u1065).Loader_dClosureGraph.f_ClosureMod_cmPath) dtb_u_u1070) in (let dtb_u_u1079 = Obj.obj ((((fun dtb_u_u1083 dtb_u_u1084 -> (Obj.repr ((fun (dtb_u_u1085 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1086 = Obj.obj (dtb_u_u1084) in (dtb_u_u1083 (dtb_u_u1086 dtb_u_u1085))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u1060) dtb_u_u1073))) in (let dtb_u_u1087 = (dtb_u_u1079 dtb_u_u1070) in (let dtb_u_u1093 = Obj.obj ((((fun dtb_u_u1097 dtb_u_u1098 -> (Obj.repr ((fun (dtb_u_u1099 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1100 = Obj.obj (dtb_u_u1098) in (dtb_u_u1097 (dtb_u_u1100 dtb_u_u1099))))))) (fun (dtb_u_u1101 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1101))) ((B_dEffect_dFs.v_fsFileSize dtb_u_u1060) dtb_u_u1073))) in (let dtb_u_u1102 = (dtb_u_u1093 dtb_u_u1070) in (let dtb_u_u1104 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u1065).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1073; Driver_dIface.f_SourceInfo_siHash = (dtb_u_u1065).Loader_dClosureGraph.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1087; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1102 } } in dtb_u_u1104))))))))))

# 1194 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownInfoOf_u_udirect = (fun (nFs : string) (nEnv : string) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u1073 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) (m).Loader_dClosureGraph.f_ClosureMod_cmPath) _u_ueffTok) in (let dtb_u_u1079 = Obj.obj ((((fun dtb_u_u1083 dtb_u_u1084 -> (Obj.repr ((fun (dtb_u_u1085 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1086 = Obj.obj (dtb_u_u1084) in (dtb_u_u1083 (dtb_u_u1086 dtb_u_u1085))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u1073))) in (let dtb_u_u1087 = (dtb_u_u1079 _u_ueffTok) in (let dtb_u_u1093 = Obj.obj ((((fun dtb_u_u1097 dtb_u_u1098 -> (Obj.repr ((fun (dtb_u_u1099 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1100 = Obj.obj (dtb_u_u1098) in (dtb_u_u1097 (dtb_u_u1100 dtb_u_u1099))))))) (fun (dtb_u_u1101 : int B_dData_dMaybe.t_Maybe) -> ((B_dData_dMaybe.v_fromMaybe 0) dtb_u_u1101))) ((B_dEffect_dFs.v_fsFileSize nFs) dtb_u_u1073))) in (let dtb_u_u1102 = (dtb_u_u1093 _u_ueffTok) in (let dtb_u_u1104 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = { Driver_dIface.f_SourceInfo_siPath = dtb_u_u1073; Driver_dIface.f_SourceInfo_siHash = (m).Loader_dClosureGraph.f_ClosureMod_cmSrc; Driver_dIface.f_SourceInfo_siMtime = dtb_u_u1087; Driver_dIface.f_SourceInfo_siSize = dtb_u_u1102 } } in dtb_u_u1104)))))))

# 1191 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> ((Base_dWalk.v_mapEff ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)))

# 1191 "Vuna/Compiler/Driver/Compile.vuna"
let v_ownSourceInfos_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) _u_ueffTok -> (((Base_dWalk.v_mapEff_u_udirect ((v_ownInfoOf nFs) nEnv)) ((v_selfModsOf ctx) mods)) _u_ueffTok))

# 1207 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowAllowed = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> true
  | _ -> failwith "DT: impossible branch"
))

# 698 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods = (fun (dtb_u_u1115 : string) (dtb_u_u1116 : string) (dtb_u_u1117 : string) (dtb_u_u1118 : string) (dtb_u_u1124 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u1125 : Frontend_dPackages_dPkg.t_PackageContext) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1125) = "") then (let dtb_u_u1127 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1128 : Vuna_dCore.t_EffUnit) -> dtb_u_u1127)))) else (if (Vuna_dCore.v_not (v_shadowAllowed dtb_u_u1125)) then (let dtb_u_u1130 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1131 : Vuna_dCore.t_EffUnit) -> dtb_u_u1130)))) else (Obj.repr ((fun (dtb_u_u1136 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1139 = (((((((v_contextIfaceModsEff_u_udirect dtb_u_u1115) dtb_u_u1116) dtb_u_u1117) dtb_u_u1118) dtb_u_u1124) dtb_u_u1125) dtb_u_u1136) in (let dtb_u_u1141 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1139)) in dtb_u_u1141))))))))

# 698 "Vuna/Compiler/Driver/Compile.vuna"
let v_shadowClosureMods_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1127 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1127) else (if (Vuna_dCore.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1130 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1130) else (let dtb_u_u1139 = (((((((v_contextIfaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u1141 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1139)) in dtb_u_u1141)))))

# 1214 "Vuna/Compiler/Driver/Compile.vuna"
let v_nameExportedBy = (fun (names : string Vuna_dCore.t_List) (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (m).Loader_dClosureGraph.f_ClosureMod_cmName) names))

# 858 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedDepModsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (let inPkg = ((B_dData_dList.v_filter (v_pkgEq p)) mods) in (match ((v_rootExportsOf p) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> inPkg
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__184)) inPkg)
  | _ -> failwith "DT: impossible branch"
)))

# 823 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired = (fun (dtb_u_u1150 : string) (dtb_u_u1151 : string) (dtb_u_u1155 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1156 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u1157 : string) -> (Obj.repr ((fun (dtb_u_u1162 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1165 = (((((v_probePairs_u_udirect dtb_u_u1150) dtb_u_u1151) dtb_u_u1155) ((B_dData_dList.v_filter (v_pkgEq dtb_u_u1157)) dtb_u_u1156)) dtb_u_u1162) in (let dtb_u_u1166 = ((B_dData_dList.v_map (fun (dtb_u_u1171 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1171))))) dtb_u_u1165) in (let dtb_u_u1167 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf dtb_u_u1155) dtb_u_u1157) dtb_u_u1156)) in (let dtb_u_u1169 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1167) dtb_u_u1166) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1165))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1169))))))))

# 823 "Vuna/Compiler/Driver/Compile.vuna"
let v_probeRequired_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1165 = (((((v_probePairs_u_udirect nFs) nEnv) ctx) ((B_dData_dList.v_filter (v_pkgEq p)) mods)) _u_ueffTok) in (let dtb_u_u1166 = ((B_dData_dList.v_map (fun (dtb_u_u1171 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2) -> (Driver_dCompile_dIfaceStore.v_modNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u1171))))) dtb_u_u1165) in (let dtb_u_u1167 = ((B_dData_dList.v_map Driver_dCompile_dIfaceStore.v_modNameOf) (((v_exportedDepModsOf ctx) p) mods)) in (let dtb_u_u1169 = (if ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1167) dtb_u_u1166) then (B_dData_dMaybe.C_Maybe_Just ((v_orderClosurePairs dtb_u_u1165))) else B_dData_dMaybe.C_Maybe_Nothing) in dtb_u_u1169)))))

# 1226 "Vuna/Compiler/Driver/Compile.vuna"
let v_exportedOwnOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checkedNames : string Vuna_dCore.t_List) (own : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> own
  | B_dData_dMaybe.C_Maybe_Just (dtb__187) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__187) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_filter (fun (m : Loader_dClosureGraph.t_ClosureMod) -> ((B_dData_dList.v_memName (Driver_dCompile_dIfaceStore.v_modNameOf m)) checkedNames))) own)
  | B_dData_dMaybe.C_Maybe_Just (dtb__188) -> ((B_dData_dList.v_filter (v_nameExportedBy dtb__188)) own)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1237 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled = (fun (dtb_u_u1178 : string) -> (Obj.repr ((fun (dtb_u_u1185 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1188 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1178) "VUNA_IFACE_WRITE") dtb_u_u1185) in (let dtb_u_u1190 = (dtb_u_u1188 <> "0") in dtb_u_u1190))))))

# 1237 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1188 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_WRITE") _u_ueffTok) in (let dtb_u_u1190 = (dtb_u_u1188 <> "0") in dtb_u_u1190)))

# 1342 "Vuna/Compiler/Driver/Compile.vuna"
let[@tail_mod_cons] rec v_missingNamesOf = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__191, dtb__192) -> (if ((B_dData_dList.v_memName (dtb__191).Loader_dClosureGraph.f_ClosureMod_cmName) mc1) then ((v_missingNamesOf dtb__192) mc1) else (Vuna_dCore.C_List__x58__x58_ ((dtb__191).Loader_dClosureGraph.f_ClosureMod_cmName, ((v_missingNamesOf dtb__192) mc1))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1359 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_ifaceSelfCheckGo = (fun (mc0 : Driver_dIface.t_ModuleState Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__193, dtb__194) -> (let h = (Driver_dIface.v_msIfaceHashOf dtb__193) in (let h2 = (Driver_dIface.v_hashOfIface dtb__193) in (let _u = (if (h = h2) then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-hash-mismatch "; (Driver_dIface.v_msNameOf dtb__193); " stored="; h; " recomputed="; h2])) else 0)) in (let _u = (if (h = h2) then 0 else ((Base_dCompilerObs.v_obsCounter "vuna.counter.iface.hash.mismatch") 1)) in (if (h = h2) then (v_ifaceSelfCheckGo dtb__194) else false)))))
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1379 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested = (fun (dtb_u_u1203 : string) -> (Obj.repr ((fun (dtb_u_u1210 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1213 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u1203) "VUNA_IFACE_SELFTEST") dtb_u_u1210) in (let dtb_u_u1215 = (dtb_u_u1213 = "1") in dtb_u_u1215))))))

# 1379 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u1213 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_IFACE_SELFTEST") _u_ueffTok) in (let dtb_u_u1215 = (dtb_u_u1213 = "1") in dtb_u_u1215)))

# 1175 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk = (fun (dtb_u_u1217 : string) (dtb_u_u1220 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun (dtb_u_u1225 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1228 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1217) dtb_u_u1225) in (let dtb_u_u1230 = (if dtb_u_u1228 then ((Driver_dIface.v_hashOfIface dtb_u_u1220) = (Driver_dIface.v_msIfaceHashOf dtb_u_u1220)) else true) in dtb_u_u1230))))))

# 1175 "Vuna/Compiler/Driver/Compile.vuna"
let v_payloadSelfOk_u_udirect = (fun (nEnv : string) (m : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u1228 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1230 = (if dtb_u_u1228 then ((Driver_dIface.v_hashOfIface m) = (Driver_dIface.v_msIfaceHashOf m)) else true) in dtb_u_u1230)))

# 1353 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff = (fun (dtb_u_u1232 : string) (dtb_u_u1235 : Driver_dIface.t_ModuleState Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u1240 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1243 = ((v_ifaceSelfTestRequested_u_udirect dtb_u_u1232) dtb_u_u1240) in (let dtb_u_u1245 = (if dtb_u_u1243 then (v_ifaceSelfCheckGo dtb_u_u1235) else true) in dtb_u_u1245))))))

# 1353 "Vuna/Compiler/Driver/Compile.vuna"
let v_ifaceSelfCheckEff_u_udirect = (fun (nEnv : string) (mods : Driver_dIface.t_ModuleState Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u1243 = ((v_ifaceSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1245 = (if dtb_u_u1243 then (v_ifaceSelfCheckGo mods) else true) in dtb_u_u1245)))

# 1250 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo = (fun (dtb_u_u1247 : string) (dtb_u_u1248 : string) (dtb_u_u1249 : string) (dtb_u_u1250 : string) (dtb_u_u1256 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1257 : Driver_dDt_dCheck.t_CheckedPackage) (dtb_u_u1258 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1259 : Driver_dIface.t_ModuleState Vuna_dCore.t_List) -> (if ((Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1256) = "") then (let dtb_u_u1261 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1262 : Vuna_dCore.t_EffUnit) -> dtb_u_u1261)))) else (if (Vuna_dCore.v_not (v_shadowAllowed dtb_u_u1256)) then (let dtb_u_u1264 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1265 : Vuna_dCore.t_EffUnit) -> dtb_u_u1264)))) else (Obj.repr ((fun (dtb_u_u1270 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1273 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect dtb_u_u1247) dtb_u_u1249) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u1256)) dtb_u_u1270) in (let dtb_u_u1274 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1282 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1248) dtb_u_u1270) in (let dtb_u_u1288 = Obj.obj ((match dtb_u_u1258 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1290) -> (let dtb_u_u1292 = dtb_u_u1290 in (Obj.repr ((fun (dtb_u_u1293 : Vuna_dCore.t_EffUnit) -> dtb_u_u1292))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff dtb_u_u1247) dtb_u_u1248) dtb_u_u1249) dtb_u_u1250) dtb_u_u1256)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1294 = (dtb_u_u1288 dtb_u_u1270) in (let dtb_u_u1302 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1248) dtb_u_u1270) in (let dtb_u_u1310 = (((((v_ownSourceInfos_u_udirect dtb_u_u1247) dtb_u_u1249) dtb_u_u1256) dtb_u_u1294) dtb_u_u1270) in (let dtb_u_u1318 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1248) dtb_u_u1270) in (let dtb_u_u1319 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf dtb_u_u1256) dtb_u_u1294)) in (let dtb_u_u1320 = ((v_selfModsOf dtb_u_u1256) dtb_u_u1294) in (let dtb_u_u1321 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1259) in (let dtb_u_u1322 = (((v_exportedOwnOf dtb_u_u1256) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) (dtb_u_u1257).Driver_dDt_dCheck.f_CheckedPackage_checkedModules)) dtb_u_u1320) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1256)) dtb_u_u1310) dtb_u_u1319) (dtb_u_u1257).Driver_dDt_dCheck.f_CheckedPackage_checkedInherited) dtb_u_u1259) (dtb_u_u1257).Driver_dDt_dCheck.f_CheckedPackage_checkedModules) (dtb_u_u1257).Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls) (dtb_u_u1257).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm dtb_u_u1256)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1323) -> (let dtb_u_u1324 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiagnostic.v_diagText dtb_u_u1323))) else 0) in (let dtb_u_u1326 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u1326))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1328) -> (let dtb_u_u1336 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1248) dtb_u_u1270) in (let dtb_u_u1337 = ((v_missingNamesOf dtb_u_u1322) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1328)) in (let dtb_u_u1338 = ((B_dData_dList.v_filter (fun (dtb_u_u1384 : Driver_dIface.t_ModuleState) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1384)) dtb_u_u1321)))) dtb_u_u1328) in (let dtb_u_u1339 = (Frontend_dPackages_dPkg.v_contextIsTest dtb_u_u1256) in (if (if ((B_dData_dList.v_length dtb_u_u1337) > 0) then (Vuna_dCore.v_not dtb_u_u1339) else false) then (let dtb_u_u1340 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1320)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1322)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1328)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1337)])) else 0) in (let dtb_u_u1342 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u1342)) else (let dtb_u_u1351 = (((v_ifaceSelfCheckEff_u_udirect dtb_u_u1249) dtb_u_u1338) dtb_u_u1270) in (if (Vuna_dCore.v_not dtb_u_u1351) then (let dtb_u_u1352 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1338)))) else 0) in (let dtb_u_u1354 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1328)) in dtb_u_u1354)) else (let dtb_u_u1363 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.write") dtb_u_u1270) in (let dtb_u_u1371 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect dtb_u_u1247) dtb_u_u1249) dtb_u_u1256) dtb_u_u1320) dtb_u_u1338) dtb_u_u1270) in (let dtb_u_u1379 = ((B_dEffect_dClock.v_clockNow_u_udirect dtb_u_u1248) dtb_u_u1270) in (let dtb_u_u1380 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1371); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1328)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1320)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1302 - dtb_u_u1282) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1318 - dtb_u_u1302) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1336 - dtb_u_u1318) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1379 - dtb_u_u1336) / 1000)); "ms"])) else 0) in (let dtb_u_u1382 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1328)) in dtb_u_u1382))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))

# 1250 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowGo_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt_dCheck.t_CheckedPackage) (pre : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState Vuna_dCore.t_List) _u_ueffTok -> (if ((Frontend_dPackages_dPkg.v_contextPackageName ctx) = "") then (let dtb_u_u1261 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u1261) else (if (Vuna_dCore.v_not (v_shadowAllowed ctx)) then (let dtb_u_u1264 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u1264) else (let dtb_u_u1273 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u1274 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") "iface-shadow-start") else 0) in (let dtb_u_u1282 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1288 = Obj.obj ((match pre with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1290) -> (let dtb_u_u1292 = dtb_u_u1290 in (Obj.repr ((fun (dtb_u_u1293 : Vuna_dCore.t_EffUnit) -> dtb_u_u1292))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ifaceModsEff nFs) nClock) nEnv) nProcess) ctx)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1294 = (dtb_u_u1288 _u_ueffTok) in (let dtb_u_u1302 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1310 = (((((v_ownSourceInfos_u_udirect nFs) nEnv) ctx) dtb_u_u1294) _u_ueffTok) in (let dtb_u_u1318 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1319 = ((B_dData_dList.v_map v_modHashPair) ((v_depModsOf ctx) dtb_u_u1294)) in (let dtb_u_u1320 = ((v_selfModsOf ctx) dtb_u_u1294) in (let dtb_u_u1321 = ((B_dData_dList.v_map Driver_dIface.v_msNameOf) clean) in (let dtb_u_u1322 = (((v_exportedOwnOf ctx) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedModules)) dtb_u_u1320) in (match (((((((((Driver_dIface.v_stateOfPackage (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1310) dtb_u_u1319) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedInherited) clean) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedModules) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls) (checked).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) (v_ifaceLocNorm ctx)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1323) -> (let dtb_u_u1324 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-reject=compute iface-skip " ^ (Base_dDiagnostic.v_diagText dtb_u_u1323))) else 0) in (let dtb_u_u1326 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u1326))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1328) -> (let dtb_u_u1336 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1337 = ((v_missingNamesOf dtb_u_u1322) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1328)) in (let dtb_u_u1338 = ((B_dData_dList.v_filter (fun (dtb_u_u1384 : Driver_dIface.t_ModuleState) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName (Driver_dIface.v_msNameOf dtb_u_u1384)) dtb_u_u1321)))) dtb_u_u1328) in (let dtb_u_u1339 = (Frontend_dPackages_dPkg.v_contextIsTest ctx) in (if (if ((B_dData_dList.v_length dtb_u_u1337) > 0) then (Vuna_dCore.v_not dtb_u_u1339) else false) then (let dtb_u_u1340 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-skip partial closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1320)); " required="; (string_of_int (B_dData_dList.v_length dtb_u_u1322)); " covered="; (string_of_int (B_dData_dList.v_length dtb_u_u1328)); " missing="; ((B_dData_dString.v_join ",") dtb_u_u1337)])) else 0) in (let dtb_u_u1342 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u1342)) else (let dtb_u_u1351 = (((v_ifaceSelfCheckEff_u_udirect nEnv) dtb_u_u1338) _u_ueffTok) in (if (Vuna_dCore.v_not dtb_u_u1351) then (let dtb_u_u1352 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("iface-selftest=skip-write " ^ (string_of_int (B_dData_dList.v_length dtb_u_u1338)))) else 0) in (let dtb_u_u1354 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1328)) in dtb_u_u1354)) else (let dtb_u_u1363 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.write") _u_ueffTok) in (let dtb_u_u1371 = ((((((Driver_dCompile_dIfaceStore.v_writeStates_u_udirect nFs) nEnv) ctx) dtb_u_u1320) dtb_u_u1338) _u_ueffTok) in (let dtb_u_u1379 = ((B_dEffect_dClock.v_clockNow_u_udirect nClock) _u_ueffTok) in (let dtb_u_u1380 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-write="; (string_of_int dtb_u_u1371); "/"; (string_of_int (B_dData_dList.v_length dtb_u_u1328)); " closure="; (string_of_int (B_dData_dList.v_length dtb_u_u1320)); " phases mods="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1302 - dtb_u_u1282) / 1000)); "ms sources="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1318 - dtb_u_u1302) / 1000)); "ms compute="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1336 - dtb_u_u1318) / 1000)); "ms write="; (string_of_int (if 1000 = 0 then failwith "division by zero" else (dtb_u_u1379 - dtb_u_u1336) / 1000)); "ms"])) else 0) in (let dtb_u_u1382 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1328)) in dtb_u_u1382))))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))

# 1244 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean = (fun (dtb_u_u1385 : string) (dtb_u_u1386 : string) (dtb_u_u1387 : string) (dtb_u_u1388 : string) (dtb_u_u1394 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1395 : Driver_dDt_dCheck.t_CheckedPackage) (dtb_u_u1396 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1397 : Driver_dIface.t_ModuleState Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u1402 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1405 = ((v_ifaceWriteEnabled_u_udirect dtb_u_u1387) dtb_u_u1402) in (if (Vuna_dCore.v_not dtb_u_u1405) then (let dtb_u_u1407 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u1407) else (((((((((v_writeIfaceShadowGo_u_udirect dtb_u_u1385) dtb_u_u1386) dtb_u_u1387) dtb_u_u1388) dtb_u_u1394) dtb_u_u1395) dtb_u_u1396) dtb_u_u1397) dtb_u_u1402)))))))

# 1244 "Vuna/Compiler/Driver/Compile.vuna"
let v_writeIfaceShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (checked : Driver_dDt_dCheck.t_CheckedPackage) (pre : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u1405 = ((v_ifaceWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (Vuna_dCore.v_not dtb_u_u1405) then (let dtb_u_u1407 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u1407) else (((((((((v_writeIfaceShadowGo_u_udirect nFs) nClock) nEnv) nProcess) ctx) checked) pre) clean) _u_ueffTok))))

# 283 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked = (fun (dtb_u_u1409 : string) (dtb_u_u1410 : string) (dtb_u_u1411 : string) (dtb_u_u1412 : string) (dtb_u_u1418 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1419 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1420 : Driver_dIface.t_ModuleState Vuna_dCore.t_List) (dtb_u_u1421 : (Driver_dSplit.t_SplitFile Vuna_dCore.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (dtb_u_u1422 : string) -> (match dtb_u_u1421 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1423) -> (match dtb_u_u1423 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1424; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1425 } -> (Obj.repr ((fun (dtb_u_u1430 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1433 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1409) dtb_u_u1410) dtb_u_u1411) dtb_u_u1412) dtb_u_u1418) dtb_u_u1425) dtb_u_u1419) dtb_u_u1420) dtb_u_u1430) in (match dtb_u_u1433 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1434) -> (let dtb_u_u1436 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1434)) in dtb_u_u1436)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1438) -> (let dtb_u_u1446 = (((((((v_writeCompiledNormalized_u_udirect dtb_u_u1409) dtb_u_u1411) dtb_u_u1412) dtb_u_u1418) dtb_u_u1422) (Driver_dSplit.v_canonicalTopo dtb_u_u1424)) dtb_u_u1430) in (let dtb_u_u1448 = (match dtb_u_u1446 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1450) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1450))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1451) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1451; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1425).Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1448))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1452) -> (let dtb_u_u1454 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1452)) in (Obj.repr ((fun (dtb_u_u1455 : Vuna_dCore.t_EffUnit) -> dtb_u_u1454))))
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Driver/Compile.vuna"
let v_publishChecked_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (mc2 : Driver_dIface.t_ModuleState Vuna_dCore.t_List) (mc3 : (Driver_dSplit.t_SplitFile Vuna_dCore.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check) (mc4 : string) _u_ueffTok -> (match mc3 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1423) -> (match dtb_u_u1423 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1424; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1425 } -> (let dtb_u_u1433 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) mc0) dtb_u_u1425) mc1) mc2) _u_ueffTok) in (match dtb_u_u1433 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1434) -> (let dtb_u_u1436 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1434)) in dtb_u_u1436)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1438) -> (let dtb_u_u1446 = (((((((v_writeCompiledNormalized_u_udirect nFs) nEnv) nProcess) mc0) mc4) (Driver_dSplit.v_canonicalTopo dtb_u_u1424)) _u_ueffTok) in (let dtb_u_u1448 = (match dtb_u_u1446 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1450) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1450))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1451) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1451; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb_u_u1425).Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1448))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1452) -> (let dtb_u_u1454 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1452)) in dtb_u_u1454)
  | _ -> failwith "DT: impossible branch"
))

# 272 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit = (fun (dtb_u_u1456 : string) (dtb_u_u1457 : string) (dtb_u_u1458 : string) (dtb_u_u1459 : string) (dtb_u_u1460 : string) (dtb_u_u1467 : t_SplitInputs) (dtb_u_u1468 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1469 : string) (dtb_u_u1470 : bool) (dtb_u_u1471 : string) -> (Obj.repr ((fun (dtb_u_u1476 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1479 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1456) dtb_u_u1458) dtb_u_u1459) dtb_u_u1460) dtb_u_u1468) dtb_u_u1467) dtb_u_u1476) in (let dtb_u_u1487 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1456) dtb_u_u1457) dtb_u_u1458) dtb_u_u1459) dtb_u_u1460) dtb_u_u1468) (dtb_u_u1467).f_SplitInputs_siDepIfaces) dtb_u_u1469) dtb_u_u1470) dtb_u_u1476) in ((((((((((v_publishChecked_u_udirect dtb_u_u1456) dtb_u_u1458) dtb_u_u1459) dtb_u_u1460) dtb_u_u1468) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1467).f_SplitInputs_siClosure))) dtb_u_u1479) dtb_u_u1487) dtb_u_u1471) dtb_u_u1476)))))))

# 272 "Vuna/Compiler/Driver/Compile.vuna"
let v_rebuildSplit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1479 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1487 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1479) dtb_u_u1487) outDir) _u_ueffTok))))

# 268 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_rebuildSplit nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir))

# 268 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirNormal_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((((v_rebuildSplit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok))

# 304 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilePreparedTestEntry = (fun (dtb_u_u1504 : string) (dtb_u_u1505 : string) (dtb_u_u1506 : string) (dtb_u_u1507 : string) (dtb_u_u1508 : string) (dtb_u_u1515 : t_SplitInputs) (dtb_u_u1516 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1517 : string) (dtb_u_u1518 : string) (dtb_u_u1519 : Driver_dDt_dEval.t_PreparedTestEntry) -> (Obj.repr ((fun (dtb_u_u1524 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1527 = (((((((v_cleanIfacesForBuild_u_udirect dtb_u_u1504) dtb_u_u1506) dtb_u_u1507) dtb_u_u1508) dtb_u_u1516) dtb_u_u1515) dtb_u_u1524) in (let dtb_u_u1535 = (((((v_codegenReuseFor_u_udirect dtb_u_u1504) dtb_u_u1507) dtb_u_u1515) dtb_u_u1518) dtb_u_u1524) in (let dtb_u_u1543 = (((((((((Driver_dDt_dEmit.v_dtSplitPrepared_u_udirect dtb_u_u1504) dtb_u_u1505) dtb_u_u1507) dtb_u_u1508) dtb_u_u1516) dtb_u_u1517) dtb_u_u1519) dtb_u_u1535) dtb_u_u1524) in (match dtb_u_u1543 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1544) -> (let dtb_u_u1546 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1544)) in dtb_u_u1546)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1548) -> (let dtb_u_u1556 = ((((((((((v_publishChecked_u_udirect dtb_u_u1504) dtb_u_u1506) dtb_u_u1507) dtb_u_u1508) dtb_u_u1516) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1515).f_SplitInputs_siClosure))) dtb_u_u1527) (Base_dDiagnostic.C_Check_OkC (dtb_u_u1548))) dtb_u_u1518) dtb_u_u1524) in (match dtb_u_u1556 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1557) -> (let dtb_u_u1559 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1557)) in dtb_u_u1559)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1561) -> (let dtb_u_u1569 = (((((v_saveCodegenReuse_u_udirect dtb_u_u1504) dtb_u_u1508) dtb_u_u1535) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1548)) dtb_u_u1524) in (let dtb_u_u1571 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1561)) in dtb_u_u1571))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 304 "Vuna/Compiler/Driver/Compile.vuna"
let v_compilePreparedTestEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (pte : Driver_dDt_dEval.t_PreparedTestEntry) _u_ueffTok -> (let dtb_u_u1527 = (((((((v_cleanIfacesForBuild_u_udirect nFs) nClock) nEnv) nProcess) ctx) inputs) _u_ueffTok) in (let dtb_u_u1535 = (((((v_codegenReuseFor_u_udirect nFs) nEnv) inputs) outDir) _u_ueffTok) in (let dtb_u_u1543 = (((((((((Driver_dDt_dEmit.v_dtSplitPrepared_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) pte) dtb_u_u1535) _u_ueffTok) in (match dtb_u_u1543 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1544) -> (let dtb_u_u1546 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1544)) in dtb_u_u1546)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1548) -> (let dtb_u_u1556 = ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) dtb_u_u1527) (Base_dDiagnostic.C_Check_OkC (dtb_u_u1548))) outDir) _u_ueffTok) in (match dtb_u_u1556 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1557) -> (let dtb_u_u1559 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1557)) in dtb_u_u1559)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1561) -> (let dtb_u_u1569 = (((((v_saveCodegenReuse_u_udirect nFs) nProcess) dtb_u_u1535) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1548)) _u_ueffTok) in (let dtb_u_u1571 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1561)) in dtb_u_u1571))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 393 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile = (fun (dtb_u_u1573 : string) (dtb_u_u1574 : string) (dtb_u_u1575 : string) (dtb_u_u1576 : string) (dtb_u_u1577 : string) (dtb_u_u1584 : t_SplitInputs) (dtb_u_u1585 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1586 : string) (dtb_u_u1587 : bool) (dtb_u_u1588 : string) -> (Obj.repr ((fun (dtb_u_u1593 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1596 = ((((((((((v_summarySplitParts_u_udirect dtb_u_u1573) dtb_u_u1574) dtb_u_u1575) dtb_u_u1576) dtb_u_u1577) dtb_u_u1585) (dtb_u_u1584).f_SplitInputs_siDepIfaces) dtb_u_u1586) dtb_u_u1587) dtb_u_u1593) in (let dtb_u_u1604 = ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect dtb_u_u1573) dtb_u_u1574) dtb_u_u1576) dtb_u_u1577) dtb_u_u1585) dtb_u_u1586) dtb_u_u1587) dtb_u_u1593) in (let dtb_u_u1605 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ dtb_u_u1586)) else 0) in (let dtb_u_u1611 = Obj.obj ((let dtb_u_u1614 = ((((v_auditCompare "compile") dtb_u_u1586) (v_splitSignatureOf dtb_u_u1596)) (v_splitSignatureOf dtb_u_u1604)) in (Obj.repr ((fun (dtb_u_u1615 : Vuna_dCore.t_EffUnit) -> dtb_u_u1614))))) in (let dtb_u_u1616 = (dtb_u_u1611 dtb_u_u1593) in (match dtb_u_u1616 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1617) -> (let dtb_u_u1619 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1617)) in dtb_u_u1619)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1621) -> ((((((((((v_publishChecked_u_udirect dtb_u_u1573) dtb_u_u1575) dtb_u_u1576) dtb_u_u1577) dtb_u_u1585) (B_dData_dMaybe.C_Maybe_Just ((dtb_u_u1584).f_SplitInputs_siClosure))) Vuna_dCore.C_List_Nil) dtb_u_u1596) dtb_u_u1588) dtb_u_u1593)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 393 "Vuna/Compiler/Driver/Compile.vuna"
let v_auditCompile_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1596 = ((((((((((v_summarySplitParts_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) (inputs).f_SplitInputs_siDepIfaces) entry) printResult) _u_ueffTok) in (let dtb_u_u1604 = ((((((((Driver_dDt_dEmit.v_dtSplitProjectParts_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) _u_ueffTok) in (let dtb_u_u1605 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") ("iface-audit subject=compile entry=" ^ entry)) else 0) in (let dtb_u_u1611 = Obj.obj ((let dtb_u_u1614 = ((((v_auditCompare "compile") entry) (v_splitSignatureOf dtb_u_u1596)) (v_splitSignatureOf dtb_u_u1604)) in (Obj.repr ((fun (dtb_u_u1615 : Vuna_dCore.t_EffUnit) -> dtb_u_u1614))))) in (let dtb_u_u1616 = (dtb_u_u1611 _u_ueffTok) in (match dtb_u_u1616 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1617) -> (let dtb_u_u1619 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1617)) in dtb_u_u1619)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1621) -> ((((((((((v_publishChecked_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just ((inputs).f_SplitInputs_siClosure))) Vuna_dCore.C_List_Nil) dtb_u_u1596) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))

# 237 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven = (fun (dtb_u_u1622 : string) (dtb_u_u1623 : string) (dtb_u_u1624 : string) (dtb_u_u1625 : string) (dtb_u_u1626 : string) (dtb_u_u1633 : t_SplitInputs) (dtb_u_u1634 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1635 : string) (dtb_u_u1636 : bool) (dtb_u_u1637 : string) -> (Obj.repr ((fun (dtb_u_u1642 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1645 = ((v_ifaceAuditRequested_u_udirect dtb_u_u1625) dtb_u_u1642) in (if dtb_u_u1645 then (((((((((((v_auditCompile_u_udirect dtb_u_u1622) dtb_u_u1623) dtb_u_u1624) dtb_u_u1625) dtb_u_u1626) dtb_u_u1633) dtb_u_u1634) dtb_u_u1635) dtb_u_u1636) dtb_u_u1637) dtb_u_u1642) else (((((((((((v_compileToDirNormal_u_udirect dtb_u_u1622) dtb_u_u1623) dtb_u_u1624) dtb_u_u1625) dtb_u_u1626) dtb_u_u1633) dtb_u_u1634) dtb_u_u1635) dtb_u_u1636) dtb_u_u1637) dtb_u_u1642)))))))

# 237 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDirGiven_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (inputs : t_SplitInputs) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u1645 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u1645 then (((((((((((v_auditCompile_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok) else (((((((((((v_compileToDirNormal_u_udirect nFs) nConsole) nClock) nEnv) nProcess) inputs) ctx) entry) printResult) outDir) _u_ueffTok))))

# 1391 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean = (fun (dtb_u_u1646 : string) (dtb_u_u1647 : string) (dtb_u_u1648 : string) (dtb_u_u1649 : string) (dtb_u_u1655 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1656 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u1657 : Driver_dIface.t_ModuleState Vuna_dCore.t_List) (dtb_u_u1658 : (Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check Vuna_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u1663 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1664 = Obj.obj (dtb_u_u1658) in (let dtb_u_u1666 = (dtb_u_u1664 dtb_u_u1663) in (match dtb_u_u1666 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1667) -> (let dtb_u_u1669 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1667)) in dtb_u_u1669)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1671) -> (let dtb_u_u1679 = (((((((((v_writeIfaceShadowWithClean_u_udirect dtb_u_u1646) dtb_u_u1647) dtb_u_u1648) dtb_u_u1649) dtb_u_u1655) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1671)) dtb_u_u1656) dtb_u_u1657) dtb_u_u1663) in (match dtb_u_u1679 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1680) -> (let dtb_u_u1682 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1680)) in dtb_u_u1682)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1684) -> (let dtb_u_u1686 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1671); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1684 })) in dtb_u_u1686)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1391 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWithClean_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (clean : Driver_dIface.t_ModuleState Vuna_dCore.t_List) (checked : (Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check Vuna_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u1664 = Obj.obj (checked) in (let dtb_u_u1666 = (dtb_u_u1664 _u_ueffTok) in (match dtb_u_u1666 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1667) -> (let dtb_u_u1669 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1667)) in dtb_u_u1669)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1671) -> (let dtb_u_u1679 = (((((((((v_writeIfaceShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1671)) pre) clean) _u_ueffTok) in (match dtb_u_u1679 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1680) -> (let dtb_u_u1682 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1680)) in dtb_u_u1682)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1684) -> (let dtb_u_u1686 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1671); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1684 })) in dtb_u_u1686)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 1385 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check Vuna_dCore.t_Eff) -> ((((((((v_checkAndShadowWithClean nFs) nClock) nEnv) nProcess) ctx) pre) Vuna_dCore.C_List_Nil) checked))

# 1385 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkAndShadowWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pre : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (checked : (Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List, Driver_dDt_dCheck.t_CheckedPackage) B_dData_dTuple.t_Tuple2 Base_dDiagnostic.t_Check Vuna_dCore.t_Eff) _u_ueffTok -> (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) pre) Vuna_dCore.C_List_Nil) checked) _u_ueffTok))

# 937 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget = (fun (dtb_u_u1700 : string) (dtb_u_u1701 : string) (dtb_u_u1702 : string) (dtb_u_u1703 : string) (dtb_u_u1709 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u1710 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1711 : Driver_dDt_dLoad.t_CheckTarget) -> (let dtb_u_u1712 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (Obj.repr ((fun (dtb_u_u1717 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1720 = (((((((v_shadowClosureMods_u_udirect dtb_u_u1700) dtb_u_u1701) dtb_u_u1702) dtb_u_u1703) dtb_u_u1709) dtb_u_u1710) dtb_u_u1717) in ((((((((v_checkAndShadowWith_u_udirect dtb_u_u1700) dtb_u_u1701) dtb_u_u1702) dtb_u_u1703) dtb_u_u1710) dtb_u_u1720) (((((Driver_dDt_dCheck.v_dtCheckTargetParts dtb_u_u1700) dtb_u_u1702) dtb_u_u1703) dtb_u_u1710) dtb_u_u1711)) dtb_u_u1717)))))))

# 937 "Vuna/Compiler/Driver/Compile.vuna"
let v_fullCheckTarget_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u1712 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in (let dtb_u_u1720 = (((((((v_shadowClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in ((((((((v_checkAndShadowWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u1720) (((((Driver_dDt_dCheck.v_dtCheckTargetParts nFs) nEnv) nProcess) ctx) target)) _u_ueffTok))))

# 1405 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite = (fun (dtb_u_u1721 : string) (dtb_u_u1722 : string) (dtb_u_u1723 : string) (dtb_u_u1728 : bool) (dtb_u_u1729 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1730 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (if dtb_u_u1728 then (let dtb_u_u1732 = Vuna_dCore.C_List_Nil in (Obj.repr ((fun (dtb_u_u1733 : Vuna_dCore.t_EffUnit) -> dtb_u_u1732)))) else (Obj.repr ((fun (dtb_u_u1738 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1741 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u1721) dtb_u_u1722) dtb_u_u1723) dtb_u_u1729) dtb_u_u1730) dtb_u_u1738) in (let dtb_u_u1743 = (match dtb_u_u1741 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1745) -> dtb_u_u1745
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1743)))))))

# 1405 "Vuna/Compiler/Driver/Compile.vuna"
let v_cleanForWrite_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) _u_ueffTok -> (if wantWarnings then (let dtb_u_u1732 = Vuna_dCore.C_List_Nil in dtb_u_u1732) else (let dtb_u_u1741 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (let dtb_u_u1743 = (match dtb_u_u1741 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1745) -> dtb_u_u1745
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1743))))

# 148 "Vuna/Compiler/Driver/Compile.vuna"
let rec v_checkPackageAt = (fun (dtb_u_u1746 : string) (dtb_u_u1747 : string) (dtb_u_u1748 : string) (dtb_u_u1749 : string) (dtb_u_u1755 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1756 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u1757 : int) (dtb_u_u1758 : bool) (dtb_u_u1759 : t_CheckScopes) (dtb_u_u1760 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1765 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1768 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1746) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1760)) dtb_u_u1765) in (if dtb_u_u1768 then (let dtb_u_u1769 = (if (dtb_u_u1759).f_CheckScopes_csLib then (Driver_dDt_dLoad.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1760))) else (Driver_dDt_dLoad.C_CheckTarget_TargetEntryNoExports ((Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1760)))) in (let dtb_u_u1775 = Obj.obj ((if (dtb_u_u1759).f_CheckScopes_csApp then (((((((((v_checkUncachedAt dtb_u_u1746) dtb_u_u1747) dtb_u_u1748) dtb_u_u1749) dtb_u_u1756) dtb_u_u1757) dtb_u_u1758) dtb_u_u1755) dtb_u_u1769) else (let dtb_u_u1778 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u1779 : Vuna_dCore.t_EffUnit) -> dtb_u_u1778)))))) in (let dtb_u_u1780 = (dtb_u_u1775 dtb_u_u1765) in (if (Vuna_dCore.v_not (dtb_u_u1759).f_CheckScopes_csLib) then (let dtb_u_u1782 = (v_dropSecondOk dtb_u_u1780) in dtb_u_u1782) else (let dtb_u_u1784 = ((v_ownLibModuleNames dtb_u_u1756) dtb_u_u1760) in (let dtb_u_u1785 = (let dtb_u_u1813 = dtb_u_u1780 in (match dtb_u_u1813 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1814) -> (Obj.magic Vuna_dCore.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1815) -> (match dtb_u_u1815 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1816; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1817 } -> dtb_u_u1817
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1784) = 0) then (let dtb_u_u1787 = (v_dropSecondOk dtb_u_u1780) in dtb_u_u1787) else (let dtb_u_u1796 = ((v_elabFullRequested_u_udirect dtb_u_u1748) dtb_u_u1765) in (let dtb_u_u1797 = (if (dtb_u_u1759).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1784) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1785)) else false) in (if (if (Vuna_dCore.v_not dtb_u_u1796) then dtb_u_u1797 else false) then (let dtb_u_u1798 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1784)))) else 0) in (let dtb_u_u1800 = (v_dropSecondOk dtb_u_u1780) in dtb_u_u1800)) else (let dtb_u_u1809 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1746) dtb_u_u1747) dtb_u_u1748) dtb_u_u1749) dtb_u_u1756) dtb_u_u1757) dtb_u_u1758) dtb_u_u1755) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1784))) dtb_u_u1765) in (let dtb_u_u1811 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1780)) (v_dropSecondOk dtb_u_u1809)) in dtb_u_u1811)))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1760) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u1759).f_CheckScopes_csLib then (let dtb_u_u1819 = ((((Base_dErrorCatalog_dPackage.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1760) ^ "/vuna.toml")) 1) (Base_dErrorCatalog_dPackage.C_PkgError_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName dtb_u_u1760)))) (Frontend_dPackages_dPkg.v_packageName dtb_u_u1760)) in dtb_u_u1819) else (let dtb_u_u1822 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u1822))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1824) -> (if (Vuna_dCore.v_not (dtb_u_u1759).f_CheckScopes_csLib) then (let dtb_u_u1826 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u1826) else (let dtb_u_u1835 = ((((((((((v_checkUncachedAt_u_udirect dtb_u_u1746) dtb_u_u1747) dtb_u_u1748) dtb_u_u1749) dtb_u_u1756) dtb_u_u1757) dtb_u_u1758) dtb_u_u1755) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1824))) dtb_u_u1765) in (let dtb_u_u1837 = (v_dropSecondOk dtb_u_u1835) in dtb_u_u1837)))
  | _ -> failwith "DT: impossible branch"
)))))))
# 730 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt = (fun (dtb_u_u1839 : string) (dtb_u_u1840 : string) (dtb_u_u1841 : string) (dtb_u_u1842 : string) (dtb_u_u1848 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u1849 : int) (dtb_u_u1850 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1851 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (match (dtb_u_u1850).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1853 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1854 : Vuna_dCore.t_EffUnit) -> dtb_u_u1853))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1855) -> (Obj.repr ((fun (dtb_u_u1860 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1863 = (((((((((v_depIfacePairsEffAt_u_udirect dtb_u_u1839) dtb_u_u1840) dtb_u_u1841) dtb_u_u1842) dtb_u_u1848) dtb_u_u1849) dtb_u_u1850) dtb_u_u1851) dtb_u_u1860) in (match dtb_u_u1863 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1864 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1866 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1866))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1868) -> (let dtb_u_u1870 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1868))) in dtb_u_u1870)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 794 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt = (fun (dtb_u_u1872 : string) (dtb_u_u1873 : string) (dtb_u_u1874 : string) (dtb_u_u1875 : string) (dtb_u_u1881 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u1882 : int) (dtb_u_u1883 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1884 : string) -> (if (dtb_u_u1882 <= 0) then (let dtb_u_u1886 = false in (Obj.repr ((fun (dtb_u_u1887 : Vuna_dCore.t_EffUnit) -> dtb_u_u1886)))) else (match ((v_findDepPackage dtb_u_u1884) (Driver_dCompile_dSemantics.v_depPackageList dtb_u_u1883)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1889 = false in (Obj.repr ((fun (dtb_u_u1890 : Vuna_dCore.t_EffUnit) -> dtb_u_u1889))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1891) -> (let dtb_u_u1892 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ dtb_u_u1884)) else 0) in (Obj.repr ((fun (dtb_u_u1897 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1900 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") dtb_u_u1897) in (let dtb_u_u1908 = (((((((((((v_checkPackageAt_u_udirect dtb_u_u1872) dtb_u_u1873) dtb_u_u1874) dtb_u_u1875) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1891))) dtb_u_u1881) (dtb_u_u1882 - 1)) false) v_checkScopesLib) dtb_u_u1891) dtb_u_u1897) in (let dtb_u_u1910 = (match dtb_u_u1908 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1912) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1913) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1910)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 812 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt = (fun (dtb_u_u1914 : string) (dtb_u_u1915 : string) (dtb_u_u1916 : string) (dtb_u_u1917 : string) (dtb_u_u1923 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u1924 : int) (dtb_u_u1925 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1926 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u1927 : string) -> (Obj.repr ((fun (dtb_u_u1932 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1935 = ((((((v_probeRequired_u_udirect dtb_u_u1914) dtb_u_u1916) dtb_u_u1925) dtb_u_u1926) dtb_u_u1927) dtb_u_u1932) in (match dtb_u_u1935 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1936) -> (let dtb_u_u1938 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1936)) in dtb_u_u1938)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1947 = (((((((((v_buildDepEffAt_u_udirect dtb_u_u1914) dtb_u_u1915) dtb_u_u1916) dtb_u_u1917) dtb_u_u1923) dtb_u_u1924) dtb_u_u1925) dtb_u_u1927) dtb_u_u1932) in (if dtb_u_u1947 then ((((((v_probeRequired_u_udirect dtb_u_u1914) dtb_u_u1916) dtb_u_u1925) dtb_u_u1926) dtb_u_u1927) dtb_u_u1932) else (let dtb_u_u1949 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1949)))
  | _ -> failwith "DT: impossible branch"
))))))
# 832 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt = (fun (dtb_u_u1951 : string) (dtb_u_u1952 : string) (dtb_u_u1953 : string) (dtb_u_u1954 : string) (dtb_u_u1960 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u1961 : int) (dtb_u_u1962 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1963 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u1964 : string Vuna_dCore.t_List) (dtb_u_u1965 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match dtb_u_u1964 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u1966, dtb_u_u1967) -> (Obj.repr ((fun (dtb_u_u1972 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1975 = ((((((((((v_depPairsOfPkgAt_u_udirect dtb_u_u1951) dtb_u_u1952) dtb_u_u1953) dtb_u_u1954) dtb_u_u1960) dtb_u_u1961) dtb_u_u1962) dtb_u_u1963) dtb_u_u1966) dtb_u_u1972) in (match dtb_u_u1975 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1977 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1977)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1979) -> (((((((((((v_goPkgsAt_u_udirect dtb_u_u1951) dtb_u_u1952) dtb_u_u1953) dtb_u_u1954) dtb_u_u1960) dtb_u_u1961) dtb_u_u1962) dtb_u_u1963) dtb_u_u1967) ((B_dData_dList.v_append dtb_u_u1965) dtb_u_u1979)) dtb_u_u1972)
  | _ -> failwith "DT: impossible branch"
)))))
  | Vuna_dCore.C_List_Nil -> (if (v_duplicatePairNames dtb_u_u1965) then (let dtb_u_u1980 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1982 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u1983 : Vuna_dCore.t_EffUnit) -> dtb_u_u1982))))) else (let dtb_u_u1985 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1965)) in (Obj.repr ((fun (dtb_u_u1986 : Vuna_dCore.t_EffUnit) -> dtb_u_u1985)))))
  | _ -> failwith "DT: impossible branch"
))
# 872 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> ((((((((((v_goPkgsAt nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) Vuna_dCore.C_List_Nil)) Vuna_dCore.C_List_Nil))
# 885 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt = (fun (dtb_u_u2000 : string) (dtb_u_u2001 : string) (dtb_u_u2002 : string) (dtb_u_u2003 : string) (dtb_u_u2009 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u2010 : int) (dtb_u_u2011 : bool) (dtb_u_u2012 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2013 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u2018 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u2021 = ((v_elabFullRequested_u_udirect dtb_u_u2002) dtb_u_u2018) in (if dtb_u_u2021 then ((((((((v_fullCheckTarget_u_udirect dtb_u_u2000) dtb_u_u2001) dtb_u_u2002) dtb_u_u2003) dtb_u_u2009) dtb_u_u2012) dtb_u_u2013) dtb_u_u2018) else (let dtb_u_u2029 = (((((((v_summaryClosureMods_u_udirect dtb_u_u2000) dtb_u_u2001) dtb_u_u2002) dtb_u_u2003) dtb_u_u2009) dtb_u_u2012) dtb_u_u2018) in (let dtb_u_u2037 = ((v_ifaceAuditRequested_u_udirect dtb_u_u2002) dtb_u_u2018) in (if dtb_u_u2037 then (((((((((((v_auditCheckAt_u_udirect dtb_u_u2000) dtb_u_u2001) dtb_u_u2002) dtb_u_u2003) dtb_u_u2009) dtb_u_u2010) dtb_u_u2011) dtb_u_u2012) dtb_u_u2029) dtb_u_u2013) dtb_u_u2018) else (let dtb_u_u2045 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u2000) dtb_u_u2001) dtb_u_u2002) dtb_u_u2003) dtb_u_u2009) dtb_u_u2010) dtb_u_u2011) dtb_u_u2012) dtb_u_u2029) dtb_u_u2013) dtb_u_u2018) in (let dtb_u_u2053 = (((((((v_cleanForWrite_u_udirect dtb_u_u2000) dtb_u_u2002) dtb_u_u2003) dtb_u_u2011) dtb_u_u2012) dtb_u_u2029) dtb_u_u2018) in (((((((((v_checkAndShadowWithClean_u_udirect dtb_u_u2000) dtb_u_u2001) dtb_u_u2002) dtb_u_u2003) dtb_u_u2012) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2029))) dtb_u_u2053) (let dtb_u_u2055 = dtb_u_u2045 in (Obj.repr ((fun (dtb_u_u2056 : Vuna_dCore.t_EffUnit) -> dtb_u_u2055))))) dtb_u_u2018))))))))))))
# 905 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt = (fun (dtb_u_u2057 : string) (dtb_u_u2058 : string) (dtb_u_u2059 : string) (dtb_u_u2060 : string) (dtb_u_u2066 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u2067 : int) (dtb_u_u2068 : bool) (dtb_u_u2069 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2070 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u2071 : Driver_dDt_dLoad.t_CheckTarget) -> (Obj.repr ((fun (dtb_u_u2076 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u2079 = (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u2057) dtb_u_u2058) dtb_u_u2059) dtb_u_u2060) dtb_u_u2066) dtb_u_u2067) dtb_u_u2069) dtb_u_u2070) dtb_u_u2076) in (match dtb_u_u2079 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2080 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u2057) dtb_u_u2059) dtb_u_u2060) dtb_u_u2069) dtb_u_u2071) dtb_u_u2076))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2081) -> (let dtb_u_u2089 = ((((((v_ownCleanModulesWith_u_udirect dtb_u_u2057) dtb_u_u2059) dtb_u_u2060) dtb_u_u2069) dtb_u_u2070) dtb_u_u2076) in (match dtb_u_u2089 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2090) -> (let dtb_u_u2091 = (if dtb_u_u2068 then Vuna_dCore.C_List_Nil else dtb_u_u2090) in (let dtb_u_u2092 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2069)))) else 0) in (let dtb_u_u2093 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2091)))) else 0) in ((((((((Driver_dDt_dCheck.v_dtCheckTargetIncrementalParts_u_udirect dtb_u_u2057) dtb_u_u2059) dtb_u_u2060) dtb_u_u2069) dtb_u_u2071) dtb_u_u2081) dtb_u_u2091) dtb_u_u2076))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2094 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount dtb_u_u2069)))) else 0) in (((((((Driver_dDt_dCheck.v_dtCheckTargetWithIfacesParts_u_udirect dtb_u_u2057) dtb_u_u2059) dtb_u_u2060) dtb_u_u2069) dtb_u_u2071) dtb_u_u2081) dtb_u_u2076))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 947 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt = (fun (dtb_u_u2095 : string) (dtb_u_u2096 : string) (dtb_u_u2097 : string) (dtb_u_u2098 : string) (dtb_u_u2104 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u2105 : int) (dtb_u_u2106 : bool) (dtb_u_u2107 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2108 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (dtb_u_u2109 : Driver_dDt_dLoad.t_CheckTarget) -> (let dtb_u_u2110 = (Driver_dDt_dLoad.v_targetSubject dtb_u_u2109) in (let dtb_u_u2111 = (Driver_dDt_dLoad.v_targetSubjectKind dtb_u_u2109) in (let dtb_u_u2112 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u2111; " entry="; dtb_u_u2110])) else 0) in (Obj.repr ((fun (dtb_u_u2117 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u2120 = (((((((((((v_summaryCheckPartsAt_u_udirect dtb_u_u2095) dtb_u_u2096) dtb_u_u2097) dtb_u_u2098) dtb_u_u2104) dtb_u_u2105) dtb_u_u2106) dtb_u_u2107) dtb_u_u2108) dtb_u_u2109) dtb_u_u2117) in (let dtb_u_u2128 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u2095) dtb_u_u2097) dtb_u_u2098) dtb_u_u2107) dtb_u_u2109) dtb_u_u2117) in (let dtb_u_u2134 = Obj.obj ((let dtb_u_u2137 = ((((v_auditCompare dtb_u_u2111) dtb_u_u2110) (v_checkSignatureOf dtb_u_u2120)) (v_checkSignatureOf dtb_u_u2128)) in (Obj.repr ((fun (dtb_u_u2138 : Vuna_dCore.t_EffUnit) -> dtb_u_u2137))))) in (let dtb_u_u2139 = (dtb_u_u2134 dtb_u_u2117) in (match dtb_u_u2139 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2140) -> (let dtb_u_u2142 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2140)) in dtb_u_u2142)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2144) -> (let dtb_u_u2152 = (((((((v_cleanForWrite_u_udirect dtb_u_u2095) dtb_u_u2097) dtb_u_u2098) dtb_u_u2106) dtb_u_u2107) dtb_u_u2108) dtb_u_u2117) in (((((((((v_checkAndShadowWithClean_u_udirect dtb_u_u2095) dtb_u_u2096) dtb_u_u2097) dtb_u_u2098) dtb_u_u2107) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2108))) dtb_u_u2152) (let dtb_u_u2154 = dtb_u_u2120 in (Obj.repr ((fun (dtb_u_u2155 : Vuna_dCore.t_EffUnit) -> dtb_u_u2154))))) dtb_u_u2117))
  | _ -> failwith "DT: impossible branch"
))))))))))))
# 148 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkPackageAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (fuel : int) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1768 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1768 then (let dtb_u_u1769 = (if (scopes).f_CheckScopes_csLib then (Driver_dDt_dLoad.C_CheckTarget_TargetEntry ((Frontend_dPackages_dPkg.v_packageEntry pkg))) else (Driver_dDt_dLoad.C_CheckTarget_TargetEntryNoExports ((Frontend_dPackages_dPkg.v_packageEntry pkg)))) in (let dtb_u_u1775 = Obj.obj ((if (scopes).f_CheckScopes_csApp then (((((((((v_checkUncachedAt nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u1769) else (let dtb_u_u1778 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u1779 : Vuna_dCore.t_EffUnit) -> dtb_u_u1778)))))) in (let dtb_u_u1780 = (dtb_u_u1775 _u_ueffTok) in (if (Vuna_dCore.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1782 = (v_dropSecondOk dtb_u_u1780) in dtb_u_u1782) else (let dtb_u_u1784 = ((v_ownLibModuleNames raw) pkg) in (let dtb_u_u1785 = (let dtb_u_u1813 = dtb_u_u1780 in (match dtb_u_u1813 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1814) -> (Obj.magic Vuna_dCore.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1815) -> (match dtb_u_u1815 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1816; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1817 } -> dtb_u_u1817
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (if ((B_dData_dList.v_length dtb_u_u1784) = 0) then (let dtb_u_u1787 = (v_dropSecondOk dtb_u_u1780) in dtb_u_u1787) else (let dtb_u_u1796 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u1797 = (if (scopes).f_CheckScopes_csApp then ((Driver_dCompile_dSemantics.v_allNamesIn dtb_u_u1784) ((B_dData_dList.v_map Driver_dIface.v_msNameOf) dtb_u_u1785)) else false) in (if (if (Vuna_dCore.v_not dtb_u_u1796) then dtb_u_u1797 else false) then (let dtb_u_u1798 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("check-lib-skip covered=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u1784)))) else 0) in (let dtb_u_u1800 = (v_dropSecondOk dtb_u_u1780) in dtb_u_u1800)) else (let dtb_u_u1809 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1784))) _u_ueffTok) in (let dtb_u_u1811 = ((v_combineCheckResults (v_dropSecondOk dtb_u_u1780)) (v_dropSecondOk dtb_u_u1809)) in dtb_u_u1811)))))))))))) else (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (scopes).f_CheckScopes_csLib then (let dtb_u_u1819 = ((((Base_dErrorCatalog_dPackage.v_pkgAt1 ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/vuna.toml")) 1) (Base_dErrorCatalog_dPackage.C_PkgError_LibraryWithoutEntry ((Frontend_dPackages_dPkg.v_packageName pkg)))) (Frontend_dPackages_dPkg.v_packageName pkg)) in dtb_u_u1819) else (let dtb_u_u1822 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u1822))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1824) -> (if (Vuna_dCore.v_not (scopes).f_CheckScopes_csLib) then (let dtb_u_u1826 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u1826) else (let dtb_u_u1835 = ((((((((((v_checkUncachedAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetModules (dtb_u_u1824))) _u_ueffTok) in (let dtb_u_u1837 = (v_dropSecondOk dtb_u_u1835) in dtb_u_u1837)))
  | _ -> failwith "DT: impossible branch"
))))
# 730 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacesOfWithAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) _u_ueffTok -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1853 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1853)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1855) -> (let dtb_u_u1863 = (((((((((v_depIfacePairsEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u1863 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1864 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-iface-missing") else 0) in (let dtb_u_u1866 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1866))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1868) -> (let dtb_u_u1870 = (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb_u_u1868))) in dtb_u_u1870)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 794 "Vuna/Compiler/Driver/Compile.vuna"
and v_buildDepEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (p : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1886 = false in dtb_u_u1886) else (match ((v_findDepPackage p) (Driver_dCompile_dSemantics.v_depPackageList ctx)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1889 = false in dtb_u_u1889)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1891) -> (let dtb_u_u1892 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("dep-build=" ^ p)) else 0) in (let dtb_u_u1900 = ((Base_dCompilerObs.v_obsMarkEff_u_udirect "vuna.iface.dep-build") _u_ueffTok) in (let dtb_u_u1908 = (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease false) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1891))) raw) (fuel - 1)) false) v_checkScopesLib) dtb_u_u1891) _u_ueffTok) in (let dtb_u_u1910 = (match dtb_u_u1908 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1912) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1913) -> false
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1910))))
  | _ -> failwith "DT: impossible branch"
)))
# 812 "Vuna/Compiler/Driver/Compile.vuna"
and v_depPairsOfPkgAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (p : string) _u_ueffTok -> (let dtb_u_u1935 = ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) in (match dtb_u_u1935 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1936) -> (let dtb_u_u1938 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1936)) in dtb_u_u1938)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1947 = (((((((((v_buildDepEffAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) p) _u_ueffTok) in (if dtb_u_u1947 then ((((((v_probeRequired_u_udirect nFs) nEnv) ctx) mods) p) _u_ueffTok) else (let dtb_u_u1949 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1949)))
  | _ -> failwith "DT: impossible branch"
)))
# 832 "Vuna/Compiler/Driver/Compile.vuna"
and v_goPkgsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (mc1 : int) (mc2 : Frontend_dPackages_dPkg.t_PackageContext) (mc3 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (mc4 : string Vuna_dCore.t_List) (mc5 : (Loader_dClosureGraph.t_ClosureMod, Driver_dIface.t_ModuleState) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) _u_ueffTok -> (match mc4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u1966, dtb_u_u1967) -> (let dtb_u_u1975 = ((((((((((v_depPairsOfPkgAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1966) _u_ueffTok) in (match dtb_u_u1975 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1977 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1977)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1979) -> (((((((((((v_goPkgsAt_u_udirect nFs) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u1967) ((B_dData_dList.v_append mc5) dtb_u_u1979)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> (if (v_duplicatePairNames mc5) then (let dtb_u_u1980 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "iface-reject=dep-module-duplicate") else 0) in (let dtb_u_u1982 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u1982)) else (let dtb_u_u1985 = (B_dData_dMaybe.C_Maybe_Just (mc5)) in dtb_u_u1985))
  | _ -> failwith "DT: impossible branch"
))
# 872 "Vuna/Compiler/Driver/Compile.vuna"
and v_depIfacePairsEffAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (fuel : int) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) _u_ueffTok -> (((((((((((v_goPkgsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) ((v_distinctPkgs ((v_depModsOf ctx) mods)) Vuna_dCore.C_List_Nil)) Vuna_dCore.C_List_Nil) _u_ueffTok))
# 885 "Vuna/Compiler/Driver/Compile.vuna"
and v_checkUncachedAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2021 = ((v_elabFullRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2021 then ((((((((v_fullCheckTarget_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) target) _u_ueffTok) else (let dtb_u_u2029 = (((((((v_summaryClosureMods_u_udirect nFs) nClock) nEnv) nProcess) raw) ctx) _u_ueffTok) in (let dtb_u_u2037 = ((v_ifaceAuditRequested_u_udirect nEnv) _u_ueffTok) in (if dtb_u_u2037 then (((((((((((v_auditCheckAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u2029) target) _u_ueffTok) else (let dtb_u_u2045 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) dtb_u_u2029) target) _u_ueffTok) in (let dtb_u_u2053 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) dtb_u_u2029) _u_ueffTok) in (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2029))) dtb_u_u2053) (let dtb_u_u2055 = dtb_u_u2045 in (Obj.repr ((fun (dtb_u_u2056 : Vuna_dCore.t_EffUnit) -> dtb_u_u2055))))) _u_ueffTok)))))))))
# 905 "Vuna/Compiler/Driver/Compile.vuna"
and v_summaryCheckPartsAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2079 = (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) ctx) mods) _u_ueffTok) in (match dtb_u_u2079 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2080 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") "cache-path=full") else 0) in ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2081) -> (let dtb_u_u2089 = ((((((v_ownCleanModulesWith_u_udirect nFs) nEnv) nProcess) ctx) mods) _u_ueffTok) in (match dtb_u_u2089 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2090) -> (let dtb_u_u2091 = (if wantWarnings then Vuna_dCore.C_List_Nil else dtb_u_u2090) in (let dtb_u_u2092 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (let dtb_u_u2093 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-own-clean=" ^ (string_of_int (B_dData_dList.v_length dtb_u_u2091)))) else 0) in ((((((((Driver_dDt_dCheck.v_dtCheckTargetIncrementalParts_u_udirect nFs) nEnv) nProcess) ctx) target) dtb_u_u2081) dtb_u_u2091) _u_ueffTok))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2094 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile") ("cache-path=summary deps=" ^ (string_of_int (Driver_dCompile_dSemantics.v_depPackageCount ctx)))) else 0) in (((((((Driver_dDt_dCheck.v_dtCheckTargetWithIfacesParts_u_udirect nFs) nEnv) nProcess) ctx) target) dtb_u_u2081) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 947 "Vuna/Compiler/Driver/Compile.vuna"
and v_auditCheckAt_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (raw : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (fuel : int) (wantWarnings : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) (target : Driver_dDt_dLoad.t_CheckTarget) _u_ueffTok -> (let dtb_u_u2110 = (Driver_dDt_dLoad.v_targetSubject target) in (let dtb_u_u2111 = (Driver_dDt_dLoad.v_targetSubjectKind target) in (let dtb_u_u2112 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile") (String.concat "" ["iface-audit subject="; dtb_u_u2111; " entry="; dtb_u_u2110])) else 0) in (let dtb_u_u2120 = (((((((((((v_summaryCheckPartsAt_u_udirect nFs) nClock) nEnv) nProcess) raw) fuel) wantWarnings) ctx) mods) target) _u_ueffTok) in (let dtb_u_u2128 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) target) _u_ueffTok) in (let dtb_u_u2134 = Obj.obj ((let dtb_u_u2137 = ((((v_auditCompare dtb_u_u2111) dtb_u_u2110) (v_checkSignatureOf dtb_u_u2120)) (v_checkSignatureOf dtb_u_u2128)) in (Obj.repr ((fun (dtb_u_u2138 : Vuna_dCore.t_EffUnit) -> dtb_u_u2137))))) in (let dtb_u_u2139 = (dtb_u_u2134 _u_ueffTok) in (match dtb_u_u2139 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2140) -> (let dtb_u_u2142 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2140)) in dtb_u_u2142)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2144) -> (let dtb_u_u2152 = (((((((v_cleanForWrite_u_udirect nFs) nEnv) nProcess) wantWarnings) ctx) mods) _u_ueffTok) in (((((((((v_checkAndShadowWithClean_u_udirect nFs) nClock) nEnv) nProcess) ctx) (B_dData_dMaybe.C_Maybe_Just (mods))) dtb_u_u2152) (let dtb_u_u2154 = dtb_u_u2120 in (Obj.repr ((fun (dtb_u_u2155 : Vuna_dCore.t_EffUnit) -> dtb_u_u2154))))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 107 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage = (fun (dtb_u_u2156 : string) (dtb_u_u2157 : string) (dtb_u_u2158 : string) (dtb_u_u2159 : string) (dtb_u_u2165 : bool) (dtb_u_u2166 : bool) (dtb_u_u2167 : t_CheckScopes) (dtb_u_u2168 : Frontend_dPackages_dPkg.t_Package) -> (if (Vuna_dCore.v_not (v_checkScopesAnyPackage dtb_u_u2167)) then (let dtb_u_u2170 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u2171 : Vuna_dCore.t_EffUnit) -> dtb_u_u2170)))) else (Obj.repr ((fun (dtb_u_u2176 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u2179 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u2156) dtb_u_u2158) dtb_u_u2168) dtb_u_u2176) in (match dtb_u_u2179 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2180) -> (let dtb_u_u2182 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2180)) in dtb_u_u2182)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2184) -> (let dtb_u_u2185 = ((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u2165) dtb_u_u2184) in (let dtb_u_u2193 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u2156) dtb_u_u2157) dtb_u_u2158) dtb_u_u2159) dtb_u_u2185) dtb_u_u2176) in (((((((((((v_checkPackageAt_u_udirect dtb_u_u2156) dtb_u_u2157) dtb_u_u2158) dtb_u_u2159) dtb_u_u2185) dtb_u_u2193) 64) dtb_u_u2166) dtb_u_u2167) dtb_u_u2168) dtb_u_u2176)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 107 "Vuna/Compiler/Driver/Compile.vuna"
let v_checkPackage_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (release : bool) (wantWarnings : bool) (scopes : t_CheckScopes) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (if (Vuna_dCore.v_not (v_checkScopesAnyPackage scopes)) then (let dtb_u_u2170 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u2170) else (let dtb_u_u2179 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u2179 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2180) -> (let dtb_u_u2182 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u2180)) in dtb_u_u2182)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2184) -> (let dtb_u_u2185 = ((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u2184) in (let dtb_u_u2193 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2185) _u_ueffTok) in (((((((((((v_checkPackageAt_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2185) dtb_u_u2193) 64) wantWarnings) scopes) pkg) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
))))

# 724 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith = (fun (dtb_u_u2194 : string) (dtb_u_u2195 : string) (dtb_u_u2196 : string) (dtb_u_u2197 : string) (dtb_u_u2203 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2204 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u2209 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u2212 = ((((((v_rawClosureModsEff_u_udirect dtb_u_u2194) dtb_u_u2195) dtb_u_u2196) dtb_u_u2197) dtb_u_u2203) dtb_u_u2209) in (((((((((v_depIfacesOfWithAt_u_udirect dtb_u_u2194) dtb_u_u2195) dtb_u_u2196) dtb_u_u2197) dtb_u_u2212) 64) dtb_u_u2203) dtb_u_u2204) dtb_u_u2209))))))

# 724 "Vuna/Compiler/Driver/Compile.vuna"
let v_depIfacesOfWith_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u2212 = ((((((v_rawClosureModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((((((v_depIfacesOfWithAt_u_udirect nFs) nClock) nEnv) nProcess) dtb_u_u2212) 64) ctx) mods) _u_ueffTok)))

# 1423 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf = (fun (dtb_u_u2213 : string) (dtb_u_u2214 : string) (dtb_u_u2215 : string) (dtb_u_u2216 : string) (dtb_u_u2222 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u2227 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u2230 = ((((((v_ifaceModsEff_u_udirect dtb_u_u2213) dtb_u_u2214) dtb_u_u2215) dtb_u_u2216) dtb_u_u2222) dtb_u_u2227) in (let dtb_u_u2238 = (((((((v_depIfacesOfWith_u_udirect dtb_u_u2213) dtb_u_u2214) dtb_u_u2215) dtb_u_u2216) dtb_u_u2222) dtb_u_u2230) dtb_u_u2227) in (let dtb_u_u2240 = { f_SplitInputs_siClosure = dtb_u_u2230; f_SplitInputs_siDepIfaces = dtb_u_u2238 } in dtb_u_u2240)))))))

# 1423 "Vuna/Compiler/Driver/Compile.vuna"
let v_splitInputsOf_u_udirect = (fun (nFs : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u2230 = ((((((v_ifaceModsEff_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u2238 = (((((((v_depIfacesOfWith_u_udirect nFs) nClock) nEnv) nProcess) ctx) dtb_u_u2230) _u_ueffTok) in (let dtb_u_u2240 = { f_SplitInputs_siClosure = dtb_u_u2230; f_SplitInputs_siDepIfaces = dtb_u_u2238 } in dtb_u_u2240))))

# 229 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir = (fun (dtb_u_u2242 : string) (dtb_u_u2243 : string) (dtb_u_u2244 : string) (dtb_u_u2245 : string) (dtb_u_u2246 : string) (dtb_u_u2253 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2254 : string) (dtb_u_u2255 : bool) (dtb_u_u2256 : string) -> (Obj.repr ((fun (dtb_u_u2261 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u2264 = ((((((v_splitInputsOf_u_udirect dtb_u_u2242) dtb_u_u2244) dtb_u_u2245) dtb_u_u2246) dtb_u_u2253) dtb_u_u2261) in (((((((((((v_compileToDirGiven_u_udirect dtb_u_u2242) dtb_u_u2243) dtb_u_u2244) dtb_u_u2245) dtb_u_u2246) dtb_u_u2264) dtb_u_u2253) dtb_u_u2254) dtb_u_u2255) dtb_u_u2256) dtb_u_u2261))))))

# 229 "Vuna/Compiler/Driver/Compile.vuna"
let v_compileToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u2264 = ((((((v_splitInputsOf_u_udirect nFs) nClock) nEnv) nProcess) ctx) _u_ueffTok) in (((((((((((v_compileToDirGiven_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2264) ctx) entry) printResult) outDir) _u_ueffTok)))

# 71 "Vuna/Compiler/Driver/Compile.vuna"
let v_csLib = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__357; f_CheckScopes_csApp = dtb__358; f_CheckScopes_csTests = dtb__359 } -> dtb__357
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Driver/Compile.vuna"
let v_csApp = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__360; f_CheckScopes_csApp = dtb__361; f_CheckScopes_csTests = dtb__362 } -> dtb__361
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Driver/Compile.vuna"
let v_csTests = (fun (p : t_CheckScopes) -> (match p with
  | { f_CheckScopes_csLib = dtb__363; f_CheckScopes_csApp = dtb__364; f_CheckScopes_csTests = dtb__365 } -> dtb__365
  | _ -> failwith "DT: impossible branch"
))

# 1419 "Vuna/Compiler/Driver/Compile.vuna"
let v_siClosure = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__366; f_SplitInputs_siDepIfaces = dtb__367 } -> dtb__366
  | _ -> failwith "DT: impossible branch"
))

# 1420 "Vuna/Compiler/Driver/Compile.vuna"
let v_siDepIfaces = (fun (p : t_SplitInputs) -> (match p with
  | { f_SplitInputs_siClosure = dtb__368; f_SplitInputs_siDepIfaces = dtb__369 } -> dtb__369
  | _ -> failwith "DT: impossible branch"
))
