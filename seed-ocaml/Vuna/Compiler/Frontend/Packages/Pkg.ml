open Vuna_runtime
type t_RootKind = C_RootKind_RootLib | C_RootKind_RootApp
and t_Root = { f_Root_rootDir : string; f_Root_rootPkgDir : string; f_Root_rootName : string; f_Root_rootExports : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe; f_Root_rootLayerRules : Frontend_dManifest.t_Layer B_dData_dList.t_List; f_Root_rootImplicitPrelude : bool; f_Root_rootKind : t_RootKind }
and t_Package = { f_Package_packageManifest : Frontend_dManifest.t_Manifest; f_Package_packageDependencies : t_Package B_dData_dList.t_List; f_Package_packageTestDependencies : Frontend_dManifest.t_Dependency B_dData_dList.t_List; f_Package_packageDir : string }
and t_PackageContext = { f_PackageContext_contextDir : string; f_PackageContext_contextPackage : t_Package B_dData_dMaybe.t_Maybe; f_PackageContext_contextRoots : t_Root B_dData_dList.t_List; f_PackageContext_contextPackageName : string; f_PackageContext_contextRelease : bool }
and t_Workspace = { f_Workspace_workspaceDir : string; f_Workspace_workspaceRoot : t_Package B_dData_dMaybe.t_Maybe; f_Workspace_workspaceMembers : t_Package B_dData_dList.t_List }

# 81 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootLayers = (fun (mc0 : t_Root) -> (match mc0 with
  | { f_Root_rootDir = dtb__0; f_Root_rootPkgDir = dtb__1; f_Root_rootName = dtb__2; f_Root_rootExports = dtb__3; f_Root_rootLayerRules = dtb__4; f_Root_rootImplicitPrelude = dtb__5; f_Root_rootKind = dtb__6 } -> dtb__4
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackageOf = (fun (ctx : t_PackageContext) -> (ctx).f_PackageContext_contextPackage)

# 133 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextWithRelease = (fun (release : bool) (ctx : t_PackageContext) -> { ctx with f_PackageContext_contextRelease = release })

# 136 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageName = (fun (package : t_Package) -> (match ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> dtb__7
  | _ -> failwith "DT: impossible branch"
))

# 142 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageExports = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestExports)

# 145 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageLayers = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestLayers)

# 148 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageImplicitPrelude = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestImplicitPrelude)

# 157 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_absolutePath = (fun (dtb_u_u17 : string) (dtb_u_u20 : string) -> (Obj.repr ((fun (dtb_u_u25 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u26 = Obj.obj ((if ((B_dData_dString.v_startsWith "/") dtb_u_u20) then (let dtb_u_u29 = (Base_dSource.v_normalizePath dtb_u_u20) in (Obj.repr ((fun (dtb_u_u30 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u29)))) else (Obj.repr ((fun (dtb_u_u35 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u38 = ((B_dEffect_dEnv.v_envGetCwd_u_udirect dtb_u_u17) dtb_u_u35) in (let dtb_u_u40 = (Base_dSource.v_normalizePath (String.concat "" [dtb_u_u38; "/"; dtb_u_u20])) in dtb_u_u40))))))) in (let dtb_u_u42 = (dtb_u_u26 dtb_u_u25) in ((Obj.magic ((B_dEffect_dEnv.v_envRealPath dtb_u_u17) dtb_u_u42)) dtb_u_u25)))))))

# 157 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_absolutePath_u_udirect = (fun (nEnv : string) (path : string) _u_ueffTok -> (let dtb_u_u26 = Obj.obj ((if ((B_dData_dString.v_startsWith "/") path) then (let dtb_u_u29 = (Base_dSource.v_normalizePath path) in (Obj.repr ((fun (dtb_u_u30 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u29)))) else (Obj.repr ((fun (dtb_u_u35 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u38 = ((B_dEffect_dEnv.v_envGetCwd_u_udirect nEnv) dtb_u_u35) in (let dtb_u_u40 = (Base_dSource.v_normalizePath (String.concat "" [dtb_u_u38; "/"; path])) in dtb_u_u40))))))) in (let dtb_u_u42 = (dtb_u_u26 _u_ueffTok) in ((Obj.magic ((B_dEffect_dEnv.v_envRealPath nEnv) dtb_u_u42)) _u_ueffTok))))

# 169 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_joinPathsText = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__13 with
  | B_dData_dList.C_List_Nil -> dtb__12
  | _ -> (String.concat "" [dtb__12; ", "; (v_joinPathsText dtb__13)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 188 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_findWorkspaceUp = (fun (dtb_u_u46 : string) (dtb_u_u49 : int) (dtb_u_u50 : string) (dtb_u_u51 : string) -> (if (dtb_u_u49 <= 0) then (let dtb_u_u53 = dtb_u_u51 in (Obj.repr ((fun (dtb_u_u54 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u53)))) else (Obj.repr ((fun (dtb_u_u59 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u62 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u46) (dtb_u_u50 ^ "/vuna.toml")) dtb_u_u59) in (if dtb_u_u62 then (let dtb_u_u70 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u46) (dtb_u_u50 ^ "/vuna.toml")) dtb_u_u59) in (match ((Frontend_dManifest.v_parseManifest (dtb_u_u50 ^ "/vuna.toml")) dtb_u_u70) with
  | Base_dDiag.C_Check_OkC (dtb_u_u71) -> (if (dtb_u_u71).Frontend_dManifest.f_Manifest_manifestIsWorkspace then (let dtb_u_u73 = dtb_u_u50 in dtb_u_u73) else ((Obj.magic ((((v_workspaceUp dtb_u_u46) dtb_u_u49) dtb_u_u50) dtb_u_u51)) dtb_u_u59))
  | Base_dDiag.C_Check_ErrC (dtb_u_u75) -> ((Obj.magic ((((v_workspaceUp dtb_u_u46) dtb_u_u49) dtb_u_u50) dtb_u_u51)) dtb_u_u59)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_workspaceUp dtb_u_u46) dtb_u_u49) dtb_u_u50) dtb_u_u51)) dtb_u_u59))))))))
# 204 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_workspaceUp = (fun (dtb_u_u76 : string) (dtb_u_u79 : int) (dtb_u_u80 : string) (dtb_u_u81 : string) -> (let dtb_u_u82 = (Base_dStore.v_storeParentPathOf dtb_u_u80) in (if (dtb_u_u82 = dtb_u_u80) then (let dtb_u_u84 = dtb_u_u81 in (Obj.repr ((fun (dtb_u_u85 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u84)))) else ((((v_findWorkspaceUp dtb_u_u76) (dtb_u_u79 - 1)) dtb_u_u82) dtb_u_u81))))
# 188 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findWorkspaceUp_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (start : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u53 = start in dtb_u_u53) else (let dtb_u_u62 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (if dtb_u_u62 then (let dtb_u_u70 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (match ((Frontend_dManifest.v_parseManifest (dir ^ "/vuna.toml")) dtb_u_u70) with
  | Base_dDiag.C_Check_OkC (dtb_u_u71) -> (if (dtb_u_u71).Frontend_dManifest.f_Manifest_manifestIsWorkspace then (let dtb_u_u73 = dir in dtb_u_u73) else ((Obj.magic ((((v_workspaceUp nFs) fuel) dir) start)) _u_ueffTok))
  | Base_dDiag.C_Check_ErrC (dtb_u_u75) -> ((Obj.magic ((((v_workspaceUp nFs) fuel) dir) start)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_workspaceUp nFs) fuel) dir) start)) _u_ueffTok)))))
# 204 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_workspaceUp_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (start : string) _u_ueffTok -> (let dtb_u_u82 = (Base_dStore.v_storeParentPathOf dir) in (if (dtb_u_u82 = dir) then (let dtb_u_u84 = start in dtb_u_u84) else ((Obj.magic ((((v_findWorkspaceUp nFs) (fuel - 1)) dtb_u_u82) start)) _u_ueffTok))))

# 182 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootAbsEff = (fun (nFs : string) (start : string) -> (let base = (Base_dSource.v_normalizePath start) in ((((v_findWorkspaceUp nFs) ((2 * (String.length base)) + 4)) base) base)))

# 182 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootAbsEff_u_udirect = (fun (nFs : string) (start : string) _u_ueffTok -> (let dtb_u_u90 = (Base_dSource.v_normalizePath start) in ((Obj.magic ((((v_findWorkspaceUp nFs) ((2 * (String.length dtb_u_u90)) + 4)) dtb_u_u90) dtb_u_u90)) _u_ueffTok)))

# 176 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootEff = (fun (dtb_u_u91 : string) (dtb_u_u92 : string) (dtb_u_u96 : string) -> (Obj.repr ((fun (dtb_u_u101 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u104 = (((v_absolutePath_u_udirect dtb_u_u92) dtb_u_u96) dtb_u_u101) in ((Obj.magic ((v_projectRootAbsEff dtb_u_u91) dtb_u_u104)) dtb_u_u101))))))

# 176 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootEff_u_udirect = (fun (nFs : string) (nEnv : string) (start : string) _u_ueffTok -> (let dtb_u_u104 = (((v_absolutePath_u_udirect nEnv) start) _u_ueffTok) in ((Obj.magic ((v_projectRootAbsEff nFs) dtb_u_u104)) _u_ueffTok)))

# 211 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_pkgStoreRootOf = (fun (projectRoot : string) -> (projectRoot ^ "/.vuna/packages"))

# 216 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadManifestAt = (fun (dtb_u_u106 : string) (dtb_u_u109 : string) -> (Obj.repr ((fun (dtb_u_u114 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u117 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u106) dtb_u_u109) dtb_u_u114) in (if dtb_u_u117 then (let dtb_u_u125 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u106) dtb_u_u109) dtb_u_u114) in (let dtb_u_u127 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u109) dtb_u_u125) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u129) -> (Base_dDiag.C_Check_ErrC (dtb_u_u129))
  | Base_dDiag.C_Check_OkC (dtb_u_u130) -> (match (Frontend_dManifest.v_validateManifest dtb_u_u130) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u131) -> (Base_dDiag.C_Check_ErrC (dtb_u_u131))
  | Base_dDiag.C_Check_OkC (dtb_u_u132) -> (Base_dDiag.C_Check_OkC (dtb_u_u132))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u127)) else (let dtb_u_u134 = (((Base_dDiagnostics_dPkg.v_pkgPath1 dtb_u_u109) (Base_dDiagnostics_dPkg.C_PkgErr_MissingManifest ((Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir dtb_u_u109))))) (Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir dtb_u_u109))) in dtb_u_u134)))))))

# 216 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadManifestAt_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u117 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u117 then (let dtb_u_u125 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u127 = (match ((Frontend_dManifest.v_parseManifest path) dtb_u_u125) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u129) -> (Base_dDiag.C_Check_ErrC (dtb_u_u129))
  | Base_dDiag.C_Check_OkC (dtb_u_u130) -> (match (Frontend_dManifest.v_validateManifest dtb_u_u130) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u131) -> (Base_dDiag.C_Check_ErrC (dtb_u_u131))
  | Base_dDiag.C_Check_OkC (dtb_u_u132) -> (Base_dDiag.C_Check_OkC (dtb_u_u132))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u127)) else (let dtb_u_u134 = (((Base_dDiagnostics_dPkg.v_pkgPath1 path) (Base_dDiagnostics_dPkg.C_PkgErr_MissingManifest ((Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir path))))) (Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir path))) in dtb_u_u134))))

# 234 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_manifestNameString = (fun (manifest : Frontend_dManifest.t_Manifest) -> (match (manifest).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__30) -> dtb__30
  | _ -> failwith "DT: impossible branch"
))

# 242 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_memStackDir = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) (B_dData_dTuple_dOps.v_firstOf dtb__31)) mc0) then true else (((v_memStackDir _uctx0) mc0) dtb__32))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_cyclePrefix = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) (B_dData_dTuple_dOps.v_firstOf dtb__33)) mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__33, B_dData_dList.C_List_Nil)))) else (match (((v_cyclePrefix _uctx0) mc0) dtb__34) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__35))))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 256 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_cycleMessage = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (match (((v_cyclePrefix B_dData_dString.v_Eq_u3a1097edcb32d251_uString) mc0) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ("pkg: dependency cycle at " ^ mc0)
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> ("pkg: dependency cycle: " ^ (Base_dSource.v_joinArrows ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (B_dData_dList.v_reverse dtb__37))) (B_dData_dList.C_List__x58__x58_ (dtb__36, B_dData_dList.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ("pkg: dependency cycle at " ^ mc0)
  | _ -> failwith "DT: impossible branch"
))

# 264 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_dependencyNameOk = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> (((B_dClass_dEq.v__x61__x61_ _uctx0) dtb__38) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_mismatchMessage = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> (String.concat "" ["pkg: dependency "; dtb__39; " expects package name "; dtb__39; " but found "; mc1])
  | B_dData_dMaybe.C_Maybe_Nothing -> "pkg: package name mismatch"
  | _ -> failwith "DT: impossible branch"
))

# 315 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originRecordPath = (fun (dir : string) -> (dir ^ "/.origin"))

# 322 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_keepOriginLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (let t = (B_dData_dString.v_trim dtb__40) in (if (t = "") then (v_keepOriginLines dtb__41) else (B_dData_dList.C_List__x58__x58_ (t, (v_keepOriginLines dtb__41)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 319 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originLines = (fun (originText : string) -> (v_keepOriginLines ((B_dData_dString.v_split "\n") originText)))

# 329 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_originHas = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> (if (dtb__42 = mc0) then true else ((v_originHas mc0) dtb__43))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 333 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originDetail = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (String.concat "" ["declared "; mc0; ", store recorded no source"])
  | _ -> (String.concat "" ["declared "; mc0; ", store recorded "; ((B_dData_dString.v_join ", ") mc1)])
))

# 338 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originRecorded = (fun (dep : Frontend_dManifest.t_Dependency) (originText : string) -> ((v_originHas (Frontend_dManifest.v_depSourceText (Frontend_dManifest.v_depSourceOf dep))) (v_originLines originText)))

# 343 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_provenanceDiagnostic = (fun (dep : Frontend_dManifest.t_Dependency) (originText : string) -> (let declared = (Frontend_dManifest.v_depSourceText (Frontend_dManifest.v_depSourceOf dep)) in (let detail = ((v_originDetail declared) (v_originLines originText)) in ((Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsPackageGraph) ((Base_dDiagnostics_dPkg.v_pkgMsg (Base_dDiagnostics_dPkg.C_PkgErr_ProvenanceMismatch ((Frontend_dManifest.v_depAliasOf dep), detail))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (B_dData_dVec.C_Vec__x58__x58_ (detail, B_dData_dVec.C_Vec_Nil)))))))))

# 356 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyProvenanceEff = (fun (dtb_u_u184 : string) (dtb_u_u187 : Frontend_dManifest.t_Dependency) (dtb_u_u188 : string) -> (let dtb_u_u189 = (v_originRecordPath dtb_u_u188) in (Obj.repr ((fun (dtb_u_u194 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u197 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u184) dtb_u_u189) dtb_u_u194) in (if dtb_u_u197 then (let dtb_u_u205 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u184) dtb_u_u189) dtb_u_u194) in (if ((v_originRecorded dtb_u_u187) dtb_u_u205) then (let dtb_u_u207 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u207) else (let dtb_u_u210 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dtb_u_u187) dtb_u_u205))) in dtb_u_u210))) else (let dtb_u_u213 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dtb_u_u187) ""))) in dtb_u_u213))))))))

# 356 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyProvenanceEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) _u_ueffTok -> (let dtb_u_u189 = (v_originRecordPath dir) in (let dtb_u_u197 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u189) _u_ueffTok) in (if dtb_u_u197 then (let dtb_u_u205 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u189) _u_ueffTok) in (if ((v_originRecorded dep) dtb_u_u205) then (let dtb_u_u207 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u207) else (let dtb_u_u210 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dep) dtb_u_u205))) in dtb_u_u210))) else (let dtb_u_u213 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dep) ""))) in dtb_u_u213)))))

# 370 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyIdentityEff = (fun (dtb_u_u215 : string) (dtb_u_u218 : Frontend_dManifest.t_Dependency) (dtb_u_u219 : string) (dtb_u_u220 : Frontend_dManifest.t_Manifest) -> (match (Frontend_dManifest.v_depIdentityOf dtb_u_u218) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u222 = (Base_dDiag.C_Check_OkC (0)) in (Obj.repr ((fun (dtb_u_u223 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u222))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u224) -> (Obj.repr ((fun (dtb_u_u229 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u232 = ((((Frontend_dPackages_dSource.v_packageSourceEff_u_udirect dtb_u_u215) dtb_u_u219) dtb_u_u220) dtb_u_u229) in (match dtb_u_u232 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u233) -> (let dtb_u_u235 = (Base_dDiag.C_Check_ErrC (dtb_u_u233)) in dtb_u_u235)
  | Base_dDiag.C_Check_OkC (dtb_u_u237) -> (let dtb_u_u238 = (Frontend_dPackages_dSource.v_identityHashOf dtb_u_u237) in (if ((Frontend_dPackages_dSource.v_normalizeHash dtb_u_u224) = dtb_u_u238) then (let dtb_u_u240 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u240) else (let dtb_u_u242 = (String.concat "" ["declared "; dtb_u_u224; ", actual "; dtb_u_u238]) in (let dtb_u_u244 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_IdentityMismatch ((Frontend_dManifest.v_depAliasOf dtb_u_u218), dtb_u_u242))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dtb_u_u218), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u242, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u244))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyIdentityEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) (manifest : Frontend_dManifest.t_Manifest) _u_ueffTok -> (match (Frontend_dManifest.v_depIdentityOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u222 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u222)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u224) -> (let dtb_u_u232 = ((((Frontend_dPackages_dSource.v_packageSourceEff_u_udirect nFs) dir) manifest) _u_ueffTok) in (match dtb_u_u232 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u233) -> (let dtb_u_u235 = (Base_dDiag.C_Check_ErrC (dtb_u_u233)) in dtb_u_u235)
  | Base_dDiag.C_Check_OkC (dtb_u_u237) -> (let dtb_u_u238 = (Frontend_dPackages_dSource.v_identityHashOf dtb_u_u237) in (if ((Frontend_dPackages_dSource.v_normalizeHash dtb_u_u224) = dtb_u_u238) then (let dtb_u_u240 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u240) else (let dtb_u_u242 = (String.concat "" ["declared "; dtb_u_u224; ", actual "; dtb_u_u238]) in (let dtb_u_u244 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_IdentityMismatch ((Frontend_dManifest.v_depAliasOf dep), dtb_u_u242))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u242, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u244))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 391 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyPathHashEff = (fun (dtb_u_u246 : string) (dtb_u_u249 : Frontend_dManifest.t_Dependency) (dtb_u_u250 : string) -> (match (Frontend_dManifest.v_depHashOf dtb_u_u249) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u252 = (Base_dDiag.C_Check_OkC (0)) in (Obj.repr ((fun (dtb_u_u253 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u252))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u254) -> (Obj.repr ((fun (dtb_u_u259 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u262 = (((Frontend_dPackages_dSource.v_packageFilesEff_u_udirect dtb_u_u246) dtb_u_u250) dtb_u_u259) in (match dtb_u_u262 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u263) -> (let dtb_u_u265 = (Base_dDiag.C_Check_ErrC (dtb_u_u263)) in dtb_u_u265)
  | Base_dDiag.C_Check_OkC (dtb_u_u267) -> (let dtb_u_u268 = (Frontend_dPackages_dSource.v_contentHashOf { Frontend_dCanonical_dPkg.f_PackageSource_psName = ""; Frontend_dCanonical_dPkg.f_PackageSource_psExports = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psDeps = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psFiles = dtb_u_u267 }) in (if ((Frontend_dPackages_dSource.v_verifyHash dtb_u_u254) dtb_u_u268) then (let dtb_u_u270 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u270) else (let dtb_u_u272 = (String.concat "" ["declared "; dtb_u_u254; ", actual "; dtb_u_u268]) in (let dtb_u_u274 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_HashMismatch ((Frontend_dManifest.v_depAliasOf dtb_u_u249), dtb_u_u272))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dtb_u_u249), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u272, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u274))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 391 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyPathHashEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) _u_ueffTok -> (match (Frontend_dManifest.v_depHashOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u252 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u252)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u254) -> (let dtb_u_u262 = (((Frontend_dPackages_dSource.v_packageFilesEff_u_udirect nFs) dir) _u_ueffTok) in (match dtb_u_u262 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u263) -> (let dtb_u_u265 = (Base_dDiag.C_Check_ErrC (dtb_u_u263)) in dtb_u_u265)
  | Base_dDiag.C_Check_OkC (dtb_u_u267) -> (let dtb_u_u268 = (Frontend_dPackages_dSource.v_contentHashOf { Frontend_dCanonical_dPkg.f_PackageSource_psName = ""; Frontend_dCanonical_dPkg.f_PackageSource_psExports = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psDeps = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psFiles = dtb_u_u267 }) in (if ((Frontend_dPackages_dSource.v_verifyHash dtb_u_u254) dtb_u_u268) then (let dtb_u_u270 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u270) else (let dtb_u_u272 = (String.concat "" ["declared "; dtb_u_u254; ", actual "; dtb_u_u268]) in (let dtb_u_u274 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_HashMismatch ((Frontend_dManifest.v_depAliasOf dep), dtb_u_u272))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u272, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u274))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 461 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_emptyPackageMemo = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)

# 464 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoLookup = (fun (dtb_u_u278 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u279 : string) -> (Obj.repr ((fun (dtb_u_u284 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u287 = ((B_dContainer_dMutRef.v_read_u_udirect dtb_u_u278) dtb_u_u284) in (let dtb_u_u289 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb_u_u279) dtb_u_u287) in dtb_u_u289))))))

# 464 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoLookup_u_udirect = (fun (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dir : string) _u_ueffTok -> (let dtb_u_u287 = ((B_dContainer_dMutRef.v_read_u_udirect memo) _u_ueffTok) in (let dtb_u_u289 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dir) dtb_u_u287) in dtb_u_u289)))

# 470 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoInsert = (fun (dtb_u_u293 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u294 : string) (dtb_u_u295 : t_Package) -> (Obj.repr ((fun (dtb_u_u300 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u303 = ((B_dContainer_dMutRef.v_read_u_udirect dtb_u_u293) dtb_u_u300) in ((Obj.magic ((B_dContainer_dMutRef.v_write dtb_u_u293) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb_u_u294) dtb_u_u295) dtb_u_u303))) dtb_u_u300))))))

# 470 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoInsert_u_udirect = (fun (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dir : string) (pkg : t_Package) _u_ueffTok -> (let dtb_u_u303 = ((B_dContainer_dMutRef.v_read_u_udirect memo) _u_ueffTok) in ((Obj.magic ((B_dContainer_dMutRef.v_write memo) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dir) pkg) dtb_u_u303))) _u_ueffTok)))

# 276 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_loadStoreDependency = (fun (dtb_u_u304 : string) (dtb_u_u305 : string) (dtb_u_u310 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u311 : string) (dtb_u_u312 : int) (dtb_u_u313 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dtb_u_u314 : Frontend_dManifest.t_Dependency) -> (match (Frontend_dManifest.v_depHashOf dtb_u_u314) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u316 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u314)))) (Frontend_dManifest.v_depAliasOf dtb_u_u314)) in (Obj.repr ((fun (dtb_u_u317 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u316))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u318) -> (let dtb_u_u319 = (Frontend_dPackages_dSource.v_normalizeHash dtb_u_u318) in (let dtb_u_u320 = (String.concat "" [dtb_u_u311; "/pkgs/"; dtb_u_u319]) in (Obj.repr ((fun (dtb_u_u325 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u328 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u304) (dtb_u_u320 ^ "/.complete")) dtb_u_u325) in (if dtb_u_u328 then (let dtb_u_u336 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u304) (dtb_u_u320 ^ "/.complete")) dtb_u_u325) in (if (dtb_u_u336 = dtb_u_u319) then (let dtb_u_u344 = ((((v_verifyProvenanceEff_u_udirect dtb_u_u304) dtb_u_u314) dtb_u_u320) dtb_u_u325) in (match dtb_u_u344 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u345) -> (let dtb_u_u347 = (Base_dDiag.C_Check_ErrC (dtb_u_u345)) in dtb_u_u347)
  | Base_dDiag.C_Check_OkC (dtb_u_u349) -> (let dtb_u_u357 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u304) dtb_u_u305) dtb_u_u310) dtb_u_u311) dtb_u_u312) dtb_u_u313) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dtb_u_u314)))) dtb_u_u320) dtb_u_u325) in (match dtb_u_u357 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u358) -> (let dtb_u_u360 = (Base_dDiag.C_Check_ErrC (dtb_u_u358)) in dtb_u_u360)
  | Base_dDiag.C_Check_OkC (dtb_u_u362) -> (let dtb_u_u370 = (((((v_verifyIdentityEff_u_udirect dtb_u_u304) dtb_u_u314) dtb_u_u320) (dtb_u_u362).f_Package_packageManifest) dtb_u_u325) in (match dtb_u_u370 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u371) -> (let dtb_u_u373 = (Base_dDiag.C_Check_ErrC (dtb_u_u371)) in dtb_u_u373)
  | Base_dDiag.C_Check_OkC (dtb_u_u375) -> (let dtb_u_u377 = (Base_dDiag.C_Check_OkC (dtb_u_u362)) in dtb_u_u377)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u380 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u314)))) (Frontend_dManifest.v_depAliasOf dtb_u_u314)) in dtb_u_u380))) else (let dtb_u_u383 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u314)))) (Frontend_dManifest.v_depAliasOf dtb_u_u314)) in dtb_u_u383))))))))
  | _ -> failwith "DT: impossible branch"
))
# 411 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadDependencyList = (fun (dtb_u_u385 : string) (dtb_u_u386 : string) (dtb_u_u391 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u392 : string) (dtb_u_u393 : int) (dtb_u_u394 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dtb_u_u395 : string) (dtb_u_u396 : Frontend_dManifest.t_Dependency B_dData_dList.t_List) -> (if (dtb_u_u393 <= 0) then (let dtb_u_u398 = (Base_dDiag.v_icFuel "pkg") in (Obj.repr ((fun (dtb_u_u399 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u398)))) else (match dtb_u_u396 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u401 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u402 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u401))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u403, dtb_u_u404) -> (Obj.repr ((fun (dtb_u_u409 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u412 = (((((((((v_loadOneDependency_u_udirect dtb_u_u385) dtb_u_u386) dtb_u_u391) dtb_u_u392) (dtb_u_u393 - 1)) dtb_u_u394) dtb_u_u395) dtb_u_u403) dtb_u_u409) in (match dtb_u_u412 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u413) -> (let dtb_u_u415 = (Base_dDiag.C_Check_ErrC (dtb_u_u413)) in dtb_u_u415)
  | Base_dDiag.C_Check_OkC (dtb_u_u417) -> (let dtb_u_u425 = (((((((((v_loadDependencyList_u_udirect dtb_u_u385) dtb_u_u386) dtb_u_u391) dtb_u_u392) (dtb_u_u393 - 1)) dtb_u_u394) dtb_u_u395) dtb_u_u404) dtb_u_u409) in (let dtb_u_u427 = (match dtb_u_u425 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u429) -> (Base_dDiag.C_Check_ErrC (dtb_u_u429))
  | Base_dDiag.C_Check_OkC (dtb_u_u430) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u417, dtb_u_u430))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u427))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 433 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadOneDependency = (fun (dtb_u_u431 : string) (dtb_u_u432 : string) (dtb_u_u437 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u438 : string) (dtb_u_u439 : int) (dtb_u_u440 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dtb_u_u441 : string) (dtb_u_u442 : Frontend_dManifest.t_Dependency) -> (match (Frontend_dManifest.v_depSourceOf dtb_u_u442) with
  | Frontend_dManifest.C_DependencySource_DepPath (dtb_u_u443) -> (let dtb_u_u444 = ((Base_dSource.v_joinPath dtb_u_u441) dtb_u_u443) in (Obj.repr ((fun (dtb_u_u449 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u452 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u431) dtb_u_u432) dtb_u_u437) dtb_u_u438) dtb_u_u439) dtb_u_u440) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dtb_u_u442)))) dtb_u_u444) dtb_u_u449) in (match dtb_u_u452 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u453) -> (let dtb_u_u455 = (Base_dDiag.C_Check_ErrC (dtb_u_u453)) in dtb_u_u455)
  | Base_dDiag.C_Check_OkC (dtb_u_u457) -> (let dtb_u_u465 = ((((v_verifyPathHashEff_u_udirect dtb_u_u431) dtb_u_u442) dtb_u_u444) dtb_u_u449) in (match dtb_u_u465 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u466) -> (let dtb_u_u468 = (Base_dDiag.C_Check_ErrC (dtb_u_u466)) in dtb_u_u468)
  | Base_dDiag.C_Check_OkC (dtb_u_u470) -> (let dtb_u_u478 = (((((v_verifyIdentityEff_u_udirect dtb_u_u431) dtb_u_u442) dtb_u_u444) (dtb_u_u457).f_Package_packageManifest) dtb_u_u449) in (match dtb_u_u478 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u479) -> (let dtb_u_u481 = (Base_dDiag.C_Check_ErrC (dtb_u_u479)) in dtb_u_u481)
  | Base_dDiag.C_Check_OkC (dtb_u_u483) -> (let dtb_u_u485 = (Base_dDiag.C_Check_OkC (dtb_u_u457)) in dtb_u_u485)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | Frontend_dManifest.C_DependencySource_DepGit (dtb_u_u487, dtb_u_u488) -> (((((((v_loadStoreDependency dtb_u_u431) dtb_u_u432) dtb_u_u437) dtb_u_u438) dtb_u_u439) dtb_u_u440) dtb_u_u442)
  | Frontend_dManifest.C_DependencySource_DepUrl (dtb_u_u489) -> (((((((v_loadStoreDependency dtb_u_u431) dtb_u_u432) dtb_u_u437) dtb_u_u438) dtb_u_u439) dtb_u_u440) dtb_u_u442)
  | _ -> failwith "DT: impossible branch"
))
# 476 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadPackageWalk = (fun (dtb_u_u490 : string) (dtb_u_u491 : string) (dtb_u_u496 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u497 : string) (dtb_u_u498 : int) (dtb_u_u499 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dtb_u_u500 : string B_dData_dMaybe.t_Maybe) (dtb_u_u501 : string) -> (if (dtb_u_u498 <= 0) then (let dtb_u_u503 = (Base_dDiag.v_icFuel "pkg") in (Obj.repr ((fun (dtb_u_u504 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u503)))) else (let dtb_u_u505 = (Base_dSource.v_normalizePath dtb_u_u501) in (if (((v_memStackDir B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb_u_u505) dtb_u_u499) then (let dtb_u_u507 = (Base_dDiagnostics_dPkg.v_pkgInvalid (((v_cycleMessage dtb_u_u505) dtb_u_u500) dtb_u_u499)) in (Obj.repr ((fun (dtb_u_u508 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u507)))) else (Obj.repr ((fun (dtb_u_u513 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u516 = (((v_memoLookup_u_udirect dtb_u_u496) dtb_u_u505) dtb_u_u513) in (match dtb_u_u516 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u517) -> (if (((v_dependencyNameOk B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb_u_u500) (v_packageName dtb_u_u517)) then (let dtb_u_u519 = (Base_dDiag.C_Check_OkC (dtb_u_u517)) in dtb_u_u519) else (let dtb_u_u522 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage dtb_u_u500) (v_packageName dtb_u_u517))) in dtb_u_u522))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u531 = (((v_loadManifestAt_u_udirect dtb_u_u490) (dtb_u_u505 ^ "/vuna.toml")) dtb_u_u513) in (match dtb_u_u531 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u532) -> (let dtb_u_u534 = (Base_dDiag.C_Check_ErrC (dtb_u_u532)) in dtb_u_u534)
  | Base_dDiag.C_Check_OkC (dtb_u_u536) -> (match (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u538 = ((Base_dDiagnostics_dPkg.v_pkgPath0 (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestPath) Base_dDiagnostics_dPkg.C_PkgErr_NotPackage) in dtb_u_u538)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u540) -> (let dtb_u_u541 = (v_manifestNameString dtb_u_u536) in (if (((v_dependencyNameOk B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb_u_u500) dtb_u_u541) then (let dtb_u_u549 = (((((((((v_loadDependencyList_u_udirect dtb_u_u490) dtb_u_u491) dtb_u_u496) dtb_u_u497) (dtb_u_u498 - 1)) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u505; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u541 }, dtb_u_u499))) dtb_u_u505) (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestDependencies) dtb_u_u513) in (match dtb_u_u549 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u550) -> (let dtb_u_u552 = (Base_dDiag.C_Check_ErrC (dtb_u_u550)) in dtb_u_u552)
  | Base_dDiag.C_Check_OkC (dtb_u_u554) -> (let dtb_u_u555 = { f_Package_packageManifest = dtb_u_u536; f_Package_packageDependencies = dtb_u_u554; f_Package_packageTestDependencies = (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestTestDependencies; f_Package_packageDir = dtb_u_u505 } in (let dtb_u_u563 = ((((v_memoInsert_u_udirect dtb_u_u496) dtb_u_u505) dtb_u_u555) dtb_u_u513) in (let dtb_u_u565 = (Base_dDiag.C_Check_OkC (dtb_u_u555)) in dtb_u_u565)))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u568 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage dtb_u_u500) dtb_u_u541)) in dtb_u_u568)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 276 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadStoreDependency_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dep : Frontend_dManifest.t_Dependency) _u_ueffTok -> (match (Frontend_dManifest.v_depHashOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u316 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u316)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u318) -> (let dtb_u_u319 = (Frontend_dPackages_dSource.v_normalizeHash dtb_u_u318) in (let dtb_u_u320 = (String.concat "" [storeRoot; "/pkgs/"; dtb_u_u319]) in (let dtb_u_u328 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dtb_u_u320 ^ "/.complete")) _u_ueffTok) in (if dtb_u_u328 then (let dtb_u_u336 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (dtb_u_u320 ^ "/.complete")) _u_ueffTok) in (if (dtb_u_u336 = dtb_u_u319) then (let dtb_u_u344 = ((((v_verifyProvenanceEff_u_udirect nFs) dep) dtb_u_u320) _u_ueffTok) in (match dtb_u_u344 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u345) -> (let dtb_u_u347 = (Base_dDiag.C_Check_ErrC (dtb_u_u345)) in dtb_u_u347)
  | Base_dDiag.C_Check_OkC (dtb_u_u349) -> (let dtb_u_u357 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) memo) storeRoot) fuel) stack) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dep)))) dtb_u_u320) _u_ueffTok) in (match dtb_u_u357 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u358) -> (let dtb_u_u360 = (Base_dDiag.C_Check_ErrC (dtb_u_u358)) in dtb_u_u360)
  | Base_dDiag.C_Check_OkC (dtb_u_u362) -> (let dtb_u_u370 = (((((v_verifyIdentityEff_u_udirect nFs) dep) dtb_u_u320) (dtb_u_u362).f_Package_packageManifest) _u_ueffTok) in (match dtb_u_u370 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u371) -> (let dtb_u_u373 = (Base_dDiag.C_Check_ErrC (dtb_u_u371)) in dtb_u_u373)
  | Base_dDiag.C_Check_OkC (dtb_u_u375) -> (let dtb_u_u377 = (Base_dDiag.C_Check_OkC (dtb_u_u362)) in dtb_u_u377)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u380 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u380))) else (let dtb_u_u383 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u383)))))
  | _ -> failwith "DT: impossible branch"
))
# 411 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadDependencyList_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (baseDir : string) (deps : Frontend_dManifest.t_Dependency B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u398 = (Base_dDiag.v_icFuel "pkg") in dtb_u_u398) else (match deps with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u401 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u401)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u403, dtb_u_u404) -> (let dtb_u_u412 = (((((((((v_loadOneDependency_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) stack) baseDir) dtb_u_u403) _u_ueffTok) in (match dtb_u_u412 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u413) -> (let dtb_u_u415 = (Base_dDiag.C_Check_ErrC (dtb_u_u413)) in dtb_u_u415)
  | Base_dDiag.C_Check_OkC (dtb_u_u417) -> (let dtb_u_u425 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) stack) baseDir) dtb_u_u404) _u_ueffTok) in (let dtb_u_u427 = (match dtb_u_u425 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u429) -> (Base_dDiag.C_Check_ErrC (dtb_u_u429))
  | Base_dDiag.C_Check_OkC (dtb_u_u430) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u417, dtb_u_u430))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u427))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 433 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadOneDependency_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (baseDir : string) (dep : Frontend_dManifest.t_Dependency) _u_ueffTok -> (match (Frontend_dManifest.v_depSourceOf dep) with
  | Frontend_dManifest.C_DependencySource_DepPath (dtb_u_u443) -> (let dtb_u_u444 = ((Base_dSource.v_joinPath baseDir) dtb_u_u443) in (let dtb_u_u452 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) memo) storeRoot) fuel) stack) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dep)))) dtb_u_u444) _u_ueffTok) in (match dtb_u_u452 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u453) -> (let dtb_u_u455 = (Base_dDiag.C_Check_ErrC (dtb_u_u453)) in dtb_u_u455)
  | Base_dDiag.C_Check_OkC (dtb_u_u457) -> (let dtb_u_u465 = ((((v_verifyPathHashEff_u_udirect nFs) dep) dtb_u_u444) _u_ueffTok) in (match dtb_u_u465 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u466) -> (let dtb_u_u468 = (Base_dDiag.C_Check_ErrC (dtb_u_u466)) in dtb_u_u468)
  | Base_dDiag.C_Check_OkC (dtb_u_u470) -> (let dtb_u_u478 = (((((v_verifyIdentityEff_u_udirect nFs) dep) dtb_u_u444) (dtb_u_u457).f_Package_packageManifest) _u_ueffTok) in (match dtb_u_u478 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u479) -> (let dtb_u_u481 = (Base_dDiag.C_Check_ErrC (dtb_u_u479)) in dtb_u_u481)
  | Base_dDiag.C_Check_OkC (dtb_u_u483) -> (let dtb_u_u485 = (Base_dDiag.C_Check_OkC (dtb_u_u457)) in dtb_u_u485)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dManifest.C_DependencySource_DepGit (dtb_u_u487, dtb_u_u488) -> ((Obj.magic (((((((v_loadStoreDependency nFs) nEnv) memo) storeRoot) fuel) stack) dep)) _u_ueffTok)
  | Frontend_dManifest.C_DependencySource_DepUrl (dtb_u_u489) -> ((Obj.magic (((((((v_loadStoreDependency nFs) nEnv) memo) storeRoot) fuel) stack) dep)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
# 476 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadPackageWalk_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (depName : string B_dData_dMaybe.t_Maybe) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u503 = (Base_dDiag.v_icFuel "pkg") in dtb_u_u503) else (let dtb_u_u505 = (Base_dSource.v_normalizePath dir) in (if (((v_memStackDir B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb_u_u505) stack) then (let dtb_u_u507 = (Base_dDiagnostics_dPkg.v_pkgInvalid (((v_cycleMessage dtb_u_u505) depName) stack)) in dtb_u_u507) else (let dtb_u_u516 = (((v_memoLookup_u_udirect memo) dtb_u_u505) _u_ueffTok) in (match dtb_u_u516 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u517) -> (if (((v_dependencyNameOk B_dData_dString.v_Eq_u3a1097edcb32d251_uString) depName) (v_packageName dtb_u_u517)) then (let dtb_u_u519 = (Base_dDiag.C_Check_OkC (dtb_u_u517)) in dtb_u_u519) else (let dtb_u_u522 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage depName) (v_packageName dtb_u_u517))) in dtb_u_u522))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u531 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u505 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u531 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u532) -> (let dtb_u_u534 = (Base_dDiag.C_Check_ErrC (dtb_u_u532)) in dtb_u_u534)
  | Base_dDiag.C_Check_OkC (dtb_u_u536) -> (match (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u538 = ((Base_dDiagnostics_dPkg.v_pkgPath0 (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestPath) Base_dDiagnostics_dPkg.C_PkgErr_NotPackage) in dtb_u_u538)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u540) -> (let dtb_u_u541 = (v_manifestNameString dtb_u_u536) in (if (((v_dependencyNameOk B_dData_dString.v_Eq_u3a1097edcb32d251_uString) depName) dtb_u_u541) then (let dtb_u_u549 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u505; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u541 }, stack))) dtb_u_u505) (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestDependencies) _u_ueffTok) in (match dtb_u_u549 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u550) -> (let dtb_u_u552 = (Base_dDiag.C_Check_ErrC (dtb_u_u550)) in dtb_u_u552)
  | Base_dDiag.C_Check_OkC (dtb_u_u554) -> (let dtb_u_u555 = { f_Package_packageManifest = dtb_u_u536; f_Package_packageDependencies = dtb_u_u554; f_Package_packageTestDependencies = (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestTestDependencies; f_Package_packageDir = dtb_u_u505 } in (let dtb_u_u563 = ((((v_memoInsert_u_udirect memo) dtb_u_u505) dtb_u_u555) _u_ueffTok) in (let dtb_u_u565 = (Base_dDiag.C_Check_OkC (dtb_u_u555)) in dtb_u_u565)))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u568 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage depName) dtb_u_u541)) in dtb_u_u568)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 529 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_lookupPackageDir = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (match dtb__119 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__121; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__122 } -> (if (dtb__121 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__122)) else ((v_lookupPackageDir mc0) dtb__120))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 534 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_checkUniqueNamesGo = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (match dtb__123 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__126 } -> (match ((v_lookupPackageDir dtb__125) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkUniqueNamesGo (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__126 }, mc0))) dtb__124)
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (if (dtb__127 = dtb__126) then ((v_checkUniqueNamesGo mc0) dtb__124) else ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_DuplicatePackageName (dtb__125, dtb__127, dtb__126))) (B_dData_dVec.C_Vec__x58__x58_ (dtb__125, (B_dData_dVec.C_Vec__x58__x58_ (dtb__127, (B_dData_dVec.C_Vec__x58__x58_ (dtb__126, B_dData_dVec.C_Vec_Nil))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 556 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_pkgFuelBound = 1048576

# 604 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceRootOf = (fun (workspace : t_Workspace) -> (workspace).f_Workspace_workspaceRoot)

# 607 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceMembersOf = (fun (workspace : t_Workspace) -> (workspace).f_Workspace_workspaceMembers)

# 611 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceAllPackages = (fun (workspace : t_Workspace) -> (match (workspace).f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Nothing -> (workspace).f_Workspace_workspaceMembers
  | B_dData_dMaybe.C_Maybe_Just (dtb__128) -> (B_dData_dList.C_List__x58__x58_ (dtb__128, (workspace).f_Workspace_workspaceMembers))
  | _ -> failwith "DT: impossible branch"
))

# 752 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_findManifestUpMaybe = (fun (dtb_u_u587 : string) (dtb_u_u590 : int) (dtb_u_u591 : string) -> (if (dtb_u_u590 <= 0) then (let dtb_u_u593 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u594 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u593)))) else (Obj.repr ((fun (dtb_u_u599 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u602 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u587) (dtb_u_u591 ^ "/vuna.toml")) dtb_u_u599) in (if dtb_u_u602 then (let dtb_u_u604 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u591)) in dtb_u_u604) else ((Obj.magic ((((v_findManifestUpMaybeStep dtb_u_u587) (dtb_u_u590 - 1)) dtb_u_u591) (Frontend_dManifest.v_manifestDir dtb_u_u591))) dtb_u_u599))))))))
# 761 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybeStep = (fun (dtb_u_u606 : string) (dtb_u_u609 : int) (dtb_u_u610 : string) (dtb_u_u611 : string) -> (if (dtb_u_u609 <= 0) then (let dtb_u_u613 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u614 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u613)))) else (if (dtb_u_u611 = dtb_u_u610) then (let dtb_u_u616 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u617 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u616)))) else (((v_findManifestUpMaybe dtb_u_u606) (dtb_u_u609 - 1)) dtb_u_u611))))
# 752 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybe_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u593 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u593) else (let dtb_u_u602 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (if dtb_u_u602 then (let dtb_u_u604 = (B_dData_dMaybe.C_Maybe_Just (dir)) in dtb_u_u604) else ((Obj.magic ((((v_findManifestUpMaybeStep nFs) (fuel - 1)) dir) (Frontend_dManifest.v_manifestDir dir))) _u_ueffTok)))))
# 761 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybeStep_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (parent : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u613 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u613) else (if (parent = dir) then (let dtb_u_u616 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u616) else ((Obj.magic (((v_findManifestUpMaybe nFs) (fuel - 1)) parent)) _u_ueffTok))))

# 772 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDirMaybe = (fun (nFs : string) (startDir : string) -> (let start = (Base_dSource.v_normalizePath startDir) in (((v_findManifestUpMaybe nFs) ((2 * (String.length start)) + 4)) start)))

# 772 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDirMaybe_u_udirect = (fun (nFs : string) (startDir : string) _u_ueffTok -> (let dtb_u_u622 = (Base_dSource.v_normalizePath startDir) in ((Obj.magic (((v_findManifestUpMaybe nFs) ((2 * (String.length dtb_u_u622)) + 4)) dtb_u_u622)) _u_ueffTok)))

# 780 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDir = (fun (dtb_u_u623 : string) (dtb_u_u626 : string) -> (Obj.repr ((fun (dtb_u_u631 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u634 = (((v_findManifestDirMaybe_u_udirect dtb_u_u623) dtb_u_u626) dtb_u_u631) in (let dtb_u_u636 = (match dtb_u_u634 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u638) -> (Base_dDiag.C_Check_OkC (dtb_u_u638))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_NoManifestUpward ((Base_dSource.v_normalizePath dtb_u_u626)))) (B_dData_dVec.C_Vec__x58__x58_ ((Base_dSource.v_normalizePath dtb_u_u626), B_dData_dVec.C_Vec_Nil)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u636))))))

# 780 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDir_u_udirect = (fun (nFs : string) (startDir : string) _u_ueffTok -> (let dtb_u_u634 = (((v_findManifestDirMaybe_u_udirect nFs) startDir) _u_ueffTok) in (let dtb_u_u636 = (match dtb_u_u634 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u638) -> (Base_dDiag.C_Check_OkC (dtb_u_u638))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_NoManifestUpward ((Base_dSource.v_normalizePath startDir)))) (B_dData_dVec.C_Vec__x58__x58_ ((Base_dSource.v_normalizePath startDir), B_dData_dVec.C_Vec_Nil)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u636)))

# 794 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_hasManifest = (fun (nFs : string) (dir : string) -> ((B_dEffect_dFs.v_fsFileExists nFs) (dir ^ "/vuna.toml")))

# 794 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_hasManifest_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> ((Obj.magic ((B_dEffect_dFs.v_fsFileExists nFs) (dir ^ "/vuna.toml"))) _u_ueffTok))

# 797 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseCandidates = (fun (exeDir : string) -> (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "base"), (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "../base"), (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "../../base"), (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "../../../base"), B_dData_dList.C_List_Nil)))))))))

# 806 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseNotFound = (fun (tried : string B_dData_dList.t_List) -> ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_MissingBase ((v_joinPathsText tried)))) (v_joinPathsText tried)))

# 809 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_firstExistingBase = (fun (dtb_u_u646 : string) (dtb_u_u649 : string B_dData_dList.t_List) (dtb_u_u650 : string B_dData_dList.t_List) -> (match dtb_u_u650 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u651, dtb_u_u652) -> (Obj.repr ((fun (dtb_u_u657 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u660 = (((v_hasManifest_u_udirect dtb_u_u646) dtb_u_u651) dtb_u_u657) in (if dtb_u_u660 then (let dtb_u_u662 = (Base_dDiag.C_Check_OkC (dtb_u_u651)) in dtb_u_u662) else ((Obj.magic (((v_firstExistingBase dtb_u_u646) dtb_u_u649) dtb_u_u652)) dtb_u_u657))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u665 = (v_baseNotFound dtb_u_u649) in (Obj.repr ((fun (dtb_u_u666 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u665))))
  | _ -> failwith "DT: impossible branch"
))
# 809 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_firstExistingBase_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u651, dtb_u_u652) -> (let dtb_u_u660 = (((v_hasManifest_u_udirect nFs) dtb_u_u651) _u_ueffTok) in (if dtb_u_u660 then (let dtb_u_u662 = (Base_dDiag.C_Check_OkC (dtb_u_u651)) in dtb_u_u662) else ((Obj.magic (((v_firstExistingBase nFs) mc0) dtb_u_u652)) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u665 = (v_baseNotFound mc0) in dtb_u_u665)
  | _ -> failwith "DT: impossible branch"
))

# 818 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_locateBase = (fun (dtb_u_u667 : string) (dtb_u_u668 : string) (dtb_u_u672 : B_dData_dUnit.t_Unit) -> (Obj.repr ((fun (dtb_u_u677 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u680 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u668) "VUNA_BASE") dtb_u_u677) in (if (dtb_u_u680 = "") then (let dtb_u_u688 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u668) dtb_u_u677) in (let dtb_u_u696 = (((v_absolutePath_u_udirect dtb_u_u668) dtb_u_u688) dtb_u_u677) in (let dtb_u_u697 = (v_baseCandidates (Frontend_dManifest.v_manifestDir dtb_u_u696)) in ((Obj.magic (((v_firstExistingBase dtb_u_u667) dtb_u_u697) dtb_u_u697)) dtb_u_u677)))) else (let dtb_u_u705 = (((v_absolutePath_u_udirect dtb_u_u668) dtb_u_u680) dtb_u_u677) in (let dtb_u_u713 = (((v_hasManifest_u_udirect dtb_u_u667) dtb_u_u705) dtb_u_u677) in (if dtb_u_u713 then (let dtb_u_u715 = (Base_dDiag.C_Check_OkC (dtb_u_u705)) in dtb_u_u715) else (let dtb_u_u718 = (v_baseNotFound (B_dData_dList.C_List__x58__x58_ (dtb_u_u705, B_dData_dList.C_List_Nil))) in dtb_u_u718))))))))))

# 818 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_locateBase_u_udirect = (fun (nFs : string) (nEnv : string) (_u : B_dData_dUnit.t_Unit) _u_ueffTok -> (let dtb_u_u680 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_BASE") _u_ueffTok) in (if (dtb_u_u680 = "") then (let dtb_u_u688 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u696 = (((v_absolutePath_u_udirect nEnv) dtb_u_u688) _u_ueffTok) in (let dtb_u_u697 = (v_baseCandidates (Frontend_dManifest.v_manifestDir dtb_u_u696)) in ((Obj.magic (((v_firstExistingBase nFs) dtb_u_u697) dtb_u_u697)) _u_ueffTok)))) else (let dtb_u_u705 = (((v_absolutePath_u_udirect nEnv) dtb_u_u680) _u_ueffTok) in (let dtb_u_u713 = (((v_hasManifest_u_udirect nFs) dtb_u_u705) _u_ueffTok) in (if dtb_u_u713 then (let dtb_u_u715 = (Base_dDiag.C_Check_OkC (dtb_u_u705)) in dtb_u_u715) else (let dtb_u_u718 = (v_baseNotFound (B_dData_dList.C_List__x58__x58_ (dtb_u_u705, B_dData_dList.C_List_Nil))) in dtb_u_u718)))))))

# 47 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootDir = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__148; f_Root_rootPkgDir = dtb__149; f_Root_rootName = dtb__150; f_Root_rootExports = dtb__151; f_Root_rootLayerRules = dtb__152; f_Root_rootImplicitPrelude = dtb__153; f_Root_rootKind = dtb__154 } -> dtb__148
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootPkgDir = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__155; f_Root_rootPkgDir = dtb__156; f_Root_rootName = dtb__157; f_Root_rootExports = dtb__158; f_Root_rootLayerRules = dtb__159; f_Root_rootImplicitPrelude = dtb__160; f_Root_rootKind = dtb__161 } -> dtb__156
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootName = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__162; f_Root_rootPkgDir = dtb__163; f_Root_rootName = dtb__164; f_Root_rootExports = dtb__165; f_Root_rootLayerRules = dtb__166; f_Root_rootImplicitPrelude = dtb__167; f_Root_rootKind = dtb__168 } -> dtb__164
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootPackage = (fun (root : t_Root) -> (v_rootName root))

# 50 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootExports = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__169; f_Root_rootPkgDir = dtb__170; f_Root_rootName = dtb__171; f_Root_rootExports = dtb__172; f_Root_rootLayerRules = dtb__173; f_Root_rootImplicitPrelude = dtb__174; f_Root_rootKind = dtb__175 } -> dtb__172
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootLayerRules = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__176; f_Root_rootPkgDir = dtb__177; f_Root_rootName = dtb__178; f_Root_rootExports = dtb__179; f_Root_rootLayerRules = dtb__180; f_Root_rootImplicitPrelude = dtb__181; f_Root_rootKind = dtb__182 } -> dtb__180
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootImplicitPrelude = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__183; f_Root_rootPkgDir = dtb__184; f_Root_rootName = dtb__185; f_Root_rootExports = dtb__186; f_Root_rootLayerRules = dtb__187; f_Root_rootImplicitPrelude = dtb__188; f_Root_rootKind = dtb__189 } -> dtb__188
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootKind = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__190; f_Root_rootPkgDir = dtb__191; f_Root_rootName = dtb__192; f_Root_rootExports = dtb__193; f_Root_rootLayerRules = dtb__194; f_Root_rootImplicitPrelude = dtb__195; f_Root_rootKind = dtb__196 } -> dtb__196
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageManifest = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__197; f_Package_packageDependencies = dtb__198; f_Package_packageTestDependencies = dtb__199; f_Package_packageDir = dtb__200 } -> dtb__197
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageDependencies = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__201; f_Package_packageDependencies = dtb__202; f_Package_packageTestDependencies = dtb__203; f_Package_packageDir = dtb__204 } -> dtb__202
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageTestDependencies = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__205; f_Package_packageDependencies = dtb__206; f_Package_packageTestDependencies = dtb__207; f_Package_packageDir = dtb__208 } -> dtb__207
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageDir = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__209; f_Package_packageDependencies = dtb__210; f_Package_packageTestDependencies = dtb__211; f_Package_packageDir = dtb__212 } -> dtb__212
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_isTestPathOf = (fun (pkg : t_Package) (path : string) -> (let testDir = ((v_packageDir pkg) ^ "/test") in (if (path = testDir) then true else ((B_dData_dString.v_startsWith (testDir ^ "/")) path))))

# 520 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_collectPackageIds = (fun (package : t_Package) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_packageName package); B_dData_dTuple.f_Tuple2_t2_u1 = (v_packageDir package) }, (v_collectDependencyIds (v_packageDependencies package)))))
# 524 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_collectDependencyIds = (fun (mc0 : t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__213, dtb__214) -> ((B_dData_dList.v_append (v_collectPackageIds dtb__213)) (v_collectDependencyIds dtb__214))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 545 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_checkUniquePackageNames = (fun (packages : t_Package B_dData_dList.t_List) -> ((v_checkUniqueNamesGo B_dData_dList.C_List_Nil) (v_collectDependencyIds packages)))

# 560 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadPackage = (fun (dtb_u_u805 : string) (dtb_u_u806 : string) (dtb_u_u810 : string) -> ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u811 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u816 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u819 = (((v_absolutePath_u_udirect dtb_u_u806) dtb_u_u810) dtb_u_u816) in (let dtb_u_u827 = (((v_projectRootAbsEff_u_udirect dtb_u_u805) dtb_u_u819) dtb_u_u816) in (let dtb_u_u835 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u805) dtb_u_u806) dtb_u_u811) (v_pkgStoreRootOf dtb_u_u827)) v_pkgFuelBound) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u819) dtb_u_u816) in (let dtb_u_u837 = (match dtb_u_u835 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u839) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u839)))
  | Base_dDiag.C_Check_OkC (dtb_u_u840) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u840, B_dData_dList.C_List_Nil))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u841) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u841)))
  | Base_dDiag.C_Check_OkC (dtb_u_u842) -> (Base_dDiag.C_Check_OkC (dtb_u_u840))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u837))))))))))

# 560 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadPackage_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> ((Obj.magic ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u811 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u816 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u819 = (((v_absolutePath_u_udirect nEnv) dir) dtb_u_u816) in (let dtb_u_u827 = (((v_projectRootAbsEff_u_udirect nFs) dtb_u_u819) dtb_u_u816) in (let dtb_u_u835 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) dtb_u_u811) (v_pkgStoreRootOf dtb_u_u827)) v_pkgFuelBound) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u819) dtb_u_u816) in (let dtb_u_u837 = (match dtb_u_u835 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u839) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u839)))
  | Base_dDiag.C_Check_OkC (dtb_u_u840) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u840, B_dData_dList.C_List_Nil))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u841) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u841)))
  | Base_dDiag.C_Check_OkC (dtb_u_u842) -> (Base_dDiag.C_Check_OkC (dtb_u_u840))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u837)))))))))) _u_ueffTok))

# 579 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_loadMembers = (fun (dtb_u_u843 : string) (dtb_u_u844 : string) (dtb_u_u848 : string) (dtb_u_u849 : string B_dData_dList.t_List) -> (match dtb_u_u849 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u850, dtb_u_u851) -> (Obj.repr ((fun (dtb_u_u856 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u859 = ((((v_loadPackage_u_udirect dtb_u_u843) dtb_u_u844) ((Base_dSource.v_joinPath dtb_u_u848) dtb_u_u850)) dtb_u_u856) in (match dtb_u_u859 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u860) -> (let dtb_u_u862 = (Base_dDiag.C_Check_ErrC (dtb_u_u860)) in dtb_u_u862)
  | Base_dDiag.C_Check_OkC (dtb_u_u864) -> (let dtb_u_u872 = (((((v_loadMembers_u_udirect dtb_u_u843) dtb_u_u844) dtb_u_u848) dtb_u_u851) dtb_u_u856) in (let dtb_u_u874 = (match dtb_u_u872 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u876) -> (Base_dDiag.C_Check_ErrC (dtb_u_u876))
  | Base_dDiag.C_Check_OkC (dtb_u_u877) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u864, dtb_u_u877))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u874))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u879 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u880 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u879))))
  | _ -> failwith "DT: impossible branch"
))
# 579 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadMembers_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u850, dtb_u_u851) -> (let dtb_u_u859 = ((((v_loadPackage_u_udirect nFs) nEnv) ((Base_dSource.v_joinPath mc0) dtb_u_u850)) _u_ueffTok) in (match dtb_u_u859 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u860) -> (let dtb_u_u862 = (Base_dDiag.C_Check_ErrC (dtb_u_u860)) in dtb_u_u862)
  | Base_dDiag.C_Check_OkC (dtb_u_u864) -> (let dtb_u_u872 = (((((v_loadMembers_u_udirect nFs) nEnv) mc0) dtb_u_u851) _u_ueffTok) in (let dtb_u_u874 = (match dtb_u_u872 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u876) -> (Base_dDiag.C_Check_ErrC (dtb_u_u876))
  | Base_dDiag.C_Check_OkC (dtb_u_u877) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u864, dtb_u_u877))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u874))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u879 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u879)
  | _ -> failwith "DT: impossible branch"
))

# 619 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadWorkspace = (fun (dtb_u_u881 : string) (dtb_u_u882 : string) (dtb_u_u886 : string) -> (let dtb_u_u887 = (Base_dSource.v_normalizePath dtb_u_u886) in (Obj.repr ((fun (dtb_u_u892 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u895 = (((v_loadManifestAt_u_udirect dtb_u_u881) (dtb_u_u887 ^ "/vuna.toml")) dtb_u_u892) in (match dtb_u_u895 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u896) -> (let dtb_u_u898 = (Base_dDiag.C_Check_ErrC (dtb_u_u896)) in dtb_u_u898)
  | Base_dDiag.C_Check_OkC (dtb_u_u900) -> (match (dtb_u_u900).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u908 = (((((v_loadMembers_u_udirect dtb_u_u881) dtb_u_u882) dtb_u_u887) (dtb_u_u900).Frontend_dManifest.f_Manifest_manifestMembers) dtb_u_u892) in (let dtb_u_u910 = (match dtb_u_u908 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u912) -> (Base_dDiag.C_Check_ErrC (dtb_u_u912))
  | Base_dDiag.C_Check_OkC (dtb_u_u913) -> (match (v_checkUniquePackageNames dtb_u_u913) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u914) -> (Base_dDiag.C_Check_ErrC (dtb_u_u914))
  | Base_dDiag.C_Check_OkC (dtb_u_u915) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u887; f_Workspace_workspaceRoot = B_dData_dMaybe.C_Maybe_Nothing; f_Workspace_workspaceMembers = dtb_u_u913 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u910))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u916) -> (let dtb_u_u924 = ((((v_loadPackage_u_udirect dtb_u_u881) dtb_u_u882) dtb_u_u887) dtb_u_u892) in (match dtb_u_u924 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u925) -> (let dtb_u_u927 = (Base_dDiag.C_Check_ErrC (dtb_u_u925)) in dtb_u_u927)
  | Base_dDiag.C_Check_OkC (dtb_u_u929) -> (let dtb_u_u937 = (((((v_loadMembers_u_udirect dtb_u_u881) dtb_u_u882) dtb_u_u887) (dtb_u_u900).Frontend_dManifest.f_Manifest_manifestMembers) dtb_u_u892) in (let dtb_u_u939 = (match dtb_u_u937 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u941) -> (Base_dDiag.C_Check_ErrC (dtb_u_u941))
  | Base_dDiag.C_Check_OkC (dtb_u_u942) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u929, dtb_u_u942))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u943) -> (Base_dDiag.C_Check_ErrC (dtb_u_u943))
  | Base_dDiag.C_Check_OkC (dtb_u_u944) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u887; f_Workspace_workspaceRoot = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u929)); f_Workspace_workspaceMembers = dtb_u_u942 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u939))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 619 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadWorkspace_u_udirect = (fun (nFs : string) (nEnv : string) (rootBaseDir : string) _u_ueffTok -> (let dtb_u_u887 = (Base_dSource.v_normalizePath rootBaseDir) in (let dtb_u_u895 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u887 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u895 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u896) -> (let dtb_u_u898 = (Base_dDiag.C_Check_ErrC (dtb_u_u896)) in dtb_u_u898)
  | Base_dDiag.C_Check_OkC (dtb_u_u900) -> (match (dtb_u_u900).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u908 = (((((v_loadMembers_u_udirect nFs) nEnv) dtb_u_u887) (dtb_u_u900).Frontend_dManifest.f_Manifest_manifestMembers) _u_ueffTok) in (let dtb_u_u910 = (match dtb_u_u908 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u912) -> (Base_dDiag.C_Check_ErrC (dtb_u_u912))
  | Base_dDiag.C_Check_OkC (dtb_u_u913) -> (match (v_checkUniquePackageNames dtb_u_u913) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u914) -> (Base_dDiag.C_Check_ErrC (dtb_u_u914))
  | Base_dDiag.C_Check_OkC (dtb_u_u915) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u887; f_Workspace_workspaceRoot = B_dData_dMaybe.C_Maybe_Nothing; f_Workspace_workspaceMembers = dtb_u_u913 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u910))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u916) -> (let dtb_u_u924 = ((((v_loadPackage_u_udirect nFs) nEnv) dtb_u_u887) _u_ueffTok) in (match dtb_u_u924 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u925) -> (let dtb_u_u927 = (Base_dDiag.C_Check_ErrC (dtb_u_u925)) in dtb_u_u927)
  | Base_dDiag.C_Check_OkC (dtb_u_u929) -> (let dtb_u_u937 = (((((v_loadMembers_u_udirect nFs) nEnv) dtb_u_u887) (dtb_u_u900).Frontend_dManifest.f_Manifest_manifestMembers) _u_ueffTok) in (let dtb_u_u939 = (match dtb_u_u937 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u941) -> (Base_dDiag.C_Check_ErrC (dtb_u_u941))
  | Base_dDiag.C_Check_OkC (dtb_u_u942) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u929, dtb_u_u942))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u943) -> (Base_dDiag.C_Check_ErrC (dtb_u_u943))
  | Base_dDiag.C_Check_OkC (dtb_u_u944) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u887; f_Workspace_workspaceRoot = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u929)); f_Workspace_workspaceMembers = dtb_u_u942 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u939))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 657 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspacePackages = (fun (dtb_u_u945 : string) (dtb_u_u946 : string) (dtb_u_u950 : string) -> (Obj.repr ((fun (dtb_u_u955 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u958 = ((((v_loadWorkspace_u_udirect dtb_u_u945) dtb_u_u946) dtb_u_u950) dtb_u_u955) in (let dtb_u_u960 = (match dtb_u_u958 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u962) -> (Base_dDiag.C_Check_ErrC (dtb_u_u962))
  | Base_dDiag.C_Check_OkC (dtb_u_u963) -> (Base_dDiag.C_Check_OkC ((v_workspaceAllPackages dtb_u_u963)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u960))))))

# 657 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspacePackages_u_udirect = (fun (nFs : string) (nEnv : string) (rootBaseDir : string) _u_ueffTok -> (let dtb_u_u958 = ((((v_loadWorkspace_u_udirect nFs) nEnv) rootBaseDir) _u_ueffTok) in (let dtb_u_u960 = (match dtb_u_u958 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u962) -> (Base_dDiag.C_Check_ErrC (dtb_u_u962))
  | Base_dDiag.C_Check_OkC (dtb_u_u963) -> (Base_dDiag.C_Check_OkC ((v_workspaceAllPackages dtb_u_u963)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u960)))

# 680 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_dependencyRootOf = (fun (package : t_Package) -> { f_Root_rootDir = ((v_packageDir package) ^ "/lib"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = (v_packageName package); f_Root_rootExports = (v_packageExports package); f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitPrelude = (v_packageImplicitPrelude package); f_Root_rootKind = C_RootKind_RootLib })

# 670 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceContext = (fun (workspace : t_Workspace) -> { f_PackageContext_contextDir = (workspace).f_Workspace_workspaceDir; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = ((B_dData_dList.v_map v_dependencyRootOf) (v_workspaceMembersOf workspace)); f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false })

# 695 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_dependencyRoots = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__260, dtb__261) -> (if ((B_dData_dList.v_memName (v_packageName dtb__260)) mc0) then ((v_dependencyRoots mc0) dtb__261) else (match ((v_dependencyRoots (B_dData_dList.C_List__x58__x58_ ((v_packageName dtb__260), mc0))) (v_packageDependencies dtb__260)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__262; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__263 } -> (match ((v_dependencyRoots dtb__262) dtb__261) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__264; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__265 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__264; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__263) (B_dData_dList.C_List__x58__x58_ ((v_dependencyRootOf dtb__260), dtb__265))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 708 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageRoots = (fun (package : t_Package) -> (let selfName = (v_packageName package) in (let selfRoot = { f_Root_rootDir = ((v_packageDir package) ^ "/lib"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = selfName; f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitPrelude = (v_packageImplicitPrelude package); f_Root_rootKind = C_RootKind_RootLib } in (match ((v_dependencyRoots (B_dData_dList.C_List__x58__x58_ (selfName, B_dData_dList.C_List_Nil))) (package).f_Package_packageDependencies) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__266; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__267 } -> (B_dData_dList.C_List__x58__x58_ (selfRoot, dtb__267))
  | _ -> failwith "DT: impossible branch"
))))

# 725 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageEntry = (fun (package : t_Package) -> ((v_packageDir package) ^ "/app/Main.vuna"))

# 730 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageAppRoot = (fun (package : t_Package) -> { f_Root_rootDir = ((v_packageDir package) ^ "/app"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = (v_packageName package); f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitPrelude = (v_packageImplicitPrelude package); f_Root_rootKind = C_RootKind_RootApp })

# 742 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageContext = (fun (package : t_Package) -> { f_PackageContext_contextDir = (v_packageDir package); f_PackageContext_contextPackage = (B_dData_dMaybe.C_Maybe_Just (package)); f_PackageContext_contextRoots = (v_packageRoots package); f_PackageContext_contextPackageName = (v_packageName package); f_PackageContext_contextRelease = false })

# 115 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageTestContext = (fun (dtb_u_u982 : string) (dtb_u_u983 : string) (dtb_u_u987 : t_Package) -> ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u988 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u993 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u996 = ((((v_projectRootEff_u_udirect dtb_u_u982) dtb_u_u983) (v_packageDir dtb_u_u987)) dtb_u_u993) in (let dtb_u_u1004 = (((((((((v_loadDependencyList_u_udirect dtb_u_u982) dtb_u_u983) dtb_u_u988) (v_pkgStoreRootOf dtb_u_u996)) 64) B_dData_dList.C_List_Nil) (v_packageDir dtb_u_u987)) (dtb_u_u987).f_Package_packageTestDependencies) dtb_u_u993) in (match dtb_u_u1004 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1005) -> ((Obj.magic (Obj.magic (let dtb_u_u1007 = (Base_dDiag.C_Check_ErrC (dtb_u_u1005)) in (Obj.repr ((fun (dtb_u_u1008 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1007)))))) dtb_u_u993)
  | Base_dDiag.C_Check_OkC (dtb_u_u1009) -> (let dtb_u_u1010 = { dtb_u_u987 with f_Package_packageDependencies = ((B_dData_dList.v_append (dtb_u_u987).f_Package_packageDependencies) dtb_u_u1009) } in (let dtb_u_u1011 = (v_packageContext dtb_u_u1010) in (let dtb_u_u1012 = { f_Root_rootDir = ((v_packageDir dtb_u_u987) ^ "/test"); f_Root_rootPkgDir = (v_packageDir dtb_u_u987); f_Root_rootName = (v_packageName dtb_u_u987); f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers dtb_u_u987); f_Root_rootImplicitPrelude = false; f_Root_rootKind = C_RootKind_RootLib } in (let dtb_u_u1014 = (Base_dDiag.C_Check_OkC ({ dtb_u_u1011 with f_PackageContext_contextRoots = ((B_dData_dList.v_append (dtb_u_u1011).f_PackageContext_contextRoots) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1012, B_dData_dList.C_List_Nil))) })) in dtb_u_u1014))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 115 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageTestContext_u_udirect = (fun (nFs : string) (nEnv : string) (pkg : t_Package) _u_ueffTok -> ((Obj.magic ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u988 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u993 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u996 = ((((v_projectRootEff_u_udirect nFs) nEnv) (v_packageDir pkg)) dtb_u_u993) in (let dtb_u_u1004 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) dtb_u_u988) (v_pkgStoreRootOf dtb_u_u996)) 64) B_dData_dList.C_List_Nil) (v_packageDir pkg)) (pkg).f_Package_packageTestDependencies) dtb_u_u993) in (match dtb_u_u1004 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1005) -> ((Obj.magic (Obj.magic (let dtb_u_u1007 = (Base_dDiag.C_Check_ErrC (dtb_u_u1005)) in (Obj.repr ((fun (dtb_u_u1008 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1007)))))) dtb_u_u993)
  | Base_dDiag.C_Check_OkC (dtb_u_u1009) -> (let dtb_u_u1010 = { pkg with f_Package_packageDependencies = ((B_dData_dList.v_append (pkg).f_Package_packageDependencies) dtb_u_u1009) } in (let dtb_u_u1011 = (v_packageContext dtb_u_u1010) in (let dtb_u_u1012 = { f_Root_rootDir = ((v_packageDir pkg) ^ "/test"); f_Root_rootPkgDir = (v_packageDir pkg); f_Root_rootName = (v_packageName pkg); f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers pkg); f_Root_rootImplicitPrelude = false; f_Root_rootKind = C_RootKind_RootLib } in (let dtb_u_u1014 = (Base_dDiag.C_Check_OkC ({ dtb_u_u1011 with f_PackageContext_contextRoots = ((B_dData_dList.v_append (dtb_u_u1011).f_PackageContext_contextRoots) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1012, B_dData_dList.C_List_Nil))) })) in dtb_u_u1014))))
  | _ -> failwith "DT: impossible branch"
))))))))) _u_ueffTok))

# 108 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextWithTestIfUnder = (fun (dtb_u_u1016 : string) (dtb_u_u1017 : string) (dtb_u_u1021 : string) (dtb_u_u1022 : t_PackageContext) -> (match (v_contextPackageOf dtb_u_u1022) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1024 = (Base_dDiag.C_Check_OkC (dtb_u_u1022)) in (Obj.repr ((fun (dtb_u_u1025 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1024))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1026) -> (if ((v_isTestPathOf dtb_u_u1026) dtb_u_u1021) then (((v_packageTestContext dtb_u_u1016) dtb_u_u1017) dtb_u_u1026) else (let dtb_u_u1028 = (Base_dDiag.C_Check_OkC (dtb_u_u1022)) in (Obj.repr ((fun (dtb_u_u1029 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1028)))))
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextWithTestIfUnder_u_udirect = (fun (nFs : string) (nEnv : string) (target : string) (ctx : t_PackageContext) _u_ueffTok -> (match (v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1024 = (Base_dDiag.C_Check_OkC (ctx)) in dtb_u_u1024)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1026) -> (if ((v_isTestPathOf dtb_u_u1026) target) then ((Obj.magic (((v_packageTestContext nFs) nEnv) dtb_u_u1026)) _u_ueffTok) else (let dtb_u_u1028 = (Base_dDiag.C_Check_OkC (ctx)) in dtb_u_u1028))
  | _ -> failwith "DT: impossible branch"
))

# 839 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseOnlyContext = (fun (dtb_u_u1030 : string) (dtb_u_u1031 : string) (dtb_u_u1035 : string) -> (Obj.repr ((fun (dtb_u_u1040 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1043 = ((((v_loadPackage_u_udirect dtb_u_u1030) dtb_u_u1031) dtb_u_u1035) dtb_u_u1040) in (let dtb_u_u1045 = (match dtb_u_u1043 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1047) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1047))
  | Base_dDiag.C_Check_OkC (dtb_u_u1048) -> (Base_dDiag.C_Check_OkC ({ f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = (B_dData_dList.C_List__x58__x58_ ((v_dependencyRootOf dtb_u_u1048), B_dData_dList.C_List_Nil)); f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1045))))))

# 839 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseOnlyContext_u_udirect = (fun (nFs : string) (nEnv : string) (base : string) _u_ueffTok -> (let dtb_u_u1043 = ((((v_loadPackage_u_udirect nFs) nEnv) base) _u_ueffTok) in (let dtb_u_u1045 = (match dtb_u_u1043 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1047) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1047))
  | Base_dDiag.C_Check_OkC (dtb_u_u1048) -> (Base_dDiag.C_Check_OkC ({ f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = (B_dData_dList.C_List__x58__x58_ ((v_dependencyRootOf dtb_u_u1048), B_dData_dList.C_List_Nil)); f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1045)))

# 852 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextAt = (fun (dtb_u_u1049 : string) (dtb_u_u1050 : string) (dtb_u_u1054 : string) -> (Obj.repr ((fun (dtb_u_u1059 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1062 = (((v_findManifestDirMaybe_u_udirect dtb_u_u1049) dtb_u_u1054) dtb_u_u1059) in (match dtb_u_u1062 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1063) -> (let dtb_u_u1071 = (((v_loadManifestAt_u_udirect dtb_u_u1049) (dtb_u_u1063 ^ "/vuna.toml")) dtb_u_u1059) in (match dtb_u_u1071 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1072) -> (let dtb_u_u1074 = (Base_dDiag.C_Check_ErrC (dtb_u_u1072)) in dtb_u_u1074)
  | Base_dDiag.C_Check_OkC (dtb_u_u1076) -> (match (dtb_u_u1076).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1084 = ((((v_loadWorkspace_u_udirect dtb_u_u1049) dtb_u_u1050) dtb_u_u1063) dtb_u_u1059) in (let dtb_u_u1086 = (match dtb_u_u1084 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1088) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1088))
  | Base_dDiag.C_Check_OkC (dtb_u_u1089) -> (Base_dDiag.C_Check_OkC ((v_workspaceContext dtb_u_u1089)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1086))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1090) -> (let dtb_u_u1098 = ((((v_loadPackage_u_udirect dtb_u_u1049) dtb_u_u1050) dtb_u_u1063) dtb_u_u1059) in (let dtb_u_u1100 = (match dtb_u_u1098 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1102) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1102))
  | Base_dDiag.C_Check_OkC (dtb_u_u1103) -> (Base_dDiag.C_Check_OkC ((v_packageContext dtb_u_u1103)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1100))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1111 = ((((v_locateBase_u_udirect dtb_u_u1049) dtb_u_u1050) B_dData_dUnit.C_Unit_MkUnit) dtb_u_u1059) in (match dtb_u_u1111 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1112) -> (let dtb_u_u1114 = (Base_dDiag.C_Check_ErrC (dtb_u_u1112)) in dtb_u_u1114)
  | Base_dDiag.C_Check_OkC (dtb_u_u1116) -> ((Obj.magic (((v_baseOnlyContext dtb_u_u1049) dtb_u_u1050) dtb_u_u1116)) dtb_u_u1059)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 852 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextAt_u_udirect = (fun (nFs : string) (nEnv : string) (start : string) _u_ueffTok -> (let dtb_u_u1062 = (((v_findManifestDirMaybe_u_udirect nFs) start) _u_ueffTok) in (match dtb_u_u1062 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1063) -> (let dtb_u_u1071 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u1063 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u1071 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1072) -> (let dtb_u_u1074 = (Base_dDiag.C_Check_ErrC (dtb_u_u1072)) in dtb_u_u1074)
  | Base_dDiag.C_Check_OkC (dtb_u_u1076) -> (match (dtb_u_u1076).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1084 = ((((v_loadWorkspace_u_udirect nFs) nEnv) dtb_u_u1063) _u_ueffTok) in (let dtb_u_u1086 = (match dtb_u_u1084 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1088) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1088))
  | Base_dDiag.C_Check_OkC (dtb_u_u1089) -> (Base_dDiag.C_Check_OkC ((v_workspaceContext dtb_u_u1089)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1086))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1090) -> (let dtb_u_u1098 = ((((v_loadPackage_u_udirect nFs) nEnv) dtb_u_u1063) _u_ueffTok) in (let dtb_u_u1100 = (match dtb_u_u1098 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1102) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1102))
  | Base_dDiag.C_Check_OkC (dtb_u_u1103) -> (Base_dDiag.C_Check_OkC ((v_packageContext dtb_u_u1103)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1100))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1111 = ((((v_locateBase_u_udirect nFs) nEnv) B_dData_dUnit.C_Unit_MkUnit) _u_ueffTok) in (match dtb_u_u1111 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1112) -> (let dtb_u_u1114 = (Base_dDiag.C_Check_ErrC (dtb_u_u1112)) in dtb_u_u1114)
  | Base_dDiag.C_Check_OkC (dtb_u_u1116) -> ((Obj.magic (((v_baseOnlyContext nFs) nEnv) dtb_u_u1116)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 889 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForFile = (fun (dtb_u_u1117 : string) (dtb_u_u1118 : string) (dtb_u_u1122 : string) -> (Obj.repr ((fun (dtb_u_u1127 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1130 = (((v_absolutePath_u_udirect dtb_u_u1118) dtb_u_u1122) dtb_u_u1127) in (let dtb_u_u1138 = ((((v_contextAt_u_udirect dtb_u_u1117) dtb_u_u1118) (Frontend_dManifest.v_manifestDir dtb_u_u1130)) dtb_u_u1127) in (match dtb_u_u1138 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1139) -> (let dtb_u_u1141 = (Base_dDiag.C_Check_ErrC (dtb_u_u1139)) in dtb_u_u1141)
  | Base_dDiag.C_Check_OkC (dtb_u_u1143) -> ((Obj.magic ((((v_contextWithTestIfUnder dtb_u_u1117) dtb_u_u1118) dtb_u_u1130) dtb_u_u1143)) dtb_u_u1127)
  | _ -> failwith "DT: impossible branch"
)))))))

# 889 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForFile_u_udirect = (fun (nFs : string) (nEnv : string) (path : string) _u_ueffTok -> (let dtb_u_u1130 = (((v_absolutePath_u_udirect nEnv) path) _u_ueffTok) in (let dtb_u_u1138 = ((((v_contextAt_u_udirect nFs) nEnv) (Frontend_dManifest.v_manifestDir dtb_u_u1130)) _u_ueffTok) in (match dtb_u_u1138 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1139) -> (let dtb_u_u1141 = (Base_dDiag.C_Check_ErrC (dtb_u_u1139)) in dtb_u_u1141)
  | Base_dDiag.C_Check_OkC (dtb_u_u1143) -> ((Obj.magic ((((v_contextWithTestIfUnder nFs) nEnv) dtb_u_u1130) dtb_u_u1143)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 902 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForDir = (fun (dtb_u_u1144 : string) (dtb_u_u1145 : string) (dtb_u_u1149 : string) -> (Obj.repr ((fun (dtb_u_u1154 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1157 = (((v_absolutePath_u_udirect dtb_u_u1145) dtb_u_u1149) dtb_u_u1154) in (let dtb_u_u1165 = ((((v_contextAt_u_udirect dtb_u_u1144) dtb_u_u1145) dtb_u_u1157) dtb_u_u1154) in (match dtb_u_u1165 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1166) -> (let dtb_u_u1168 = (Base_dDiag.C_Check_ErrC (dtb_u_u1166)) in dtb_u_u1168)
  | Base_dDiag.C_Check_OkC (dtb_u_u1170) -> ((Obj.magic ((((v_contextWithTestIfUnder dtb_u_u1144) dtb_u_u1145) dtb_u_u1157) dtb_u_u1170)) dtb_u_u1154)
  | _ -> failwith "DT: impossible branch"
)))))))

# 902 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForDir_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (let dtb_u_u1157 = (((v_absolutePath_u_udirect nEnv) dir) _u_ueffTok) in (let dtb_u_u1165 = ((((v_contextAt_u_udirect nFs) nEnv) dtb_u_u1157) _u_ueffTok) in (match dtb_u_u1165 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1166) -> (let dtb_u_u1168 = (Base_dDiag.C_Check_ErrC (dtb_u_u1166)) in dtb_u_u1168)
  | Base_dDiag.C_Check_OkC (dtb_u_u1170) -> ((Obj.magic ((((v_contextWithTestIfUnder nFs) nEnv) dtb_u_u1157) dtb_u_u1170)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 74 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextDir = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__311; f_PackageContext_contextPackage = dtb__312; f_PackageContext_contextRoots = dtb__313; f_PackageContext_contextPackageName = dtb__314; f_PackageContext_contextRelease = dtb__315 } -> dtb__311
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackage = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__316; f_PackageContext_contextPackage = dtb__317; f_PackageContext_contextRoots = dtb__318; f_PackageContext_contextPackageName = dtb__319; f_PackageContext_contextRelease = dtb__320 } -> dtb__317
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextRoots = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__321; f_PackageContext_contextPackage = dtb__322; f_PackageContext_contextRoots = dtb__323; f_PackageContext_contextPackageName = dtb__324; f_PackageContext_contextRelease = dtb__325 } -> dtb__323
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextKey = (fun (ctx : t_PackageContext) -> ((B_dData_dString.v_join "|") (B_dData_dList.C_List__x58__x58_ ((v_contextDir ctx), ((B_dData_dList.v_map v_rootDir) (v_contextRoots ctx))))))

# 77 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackageName = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__326; f_PackageContext_contextPackage = dtb__327; f_PackageContext_contextRoots = dtb__328; f_PackageContext_contextPackageName = dtb__329; f_PackageContext_contextRelease = dtb__330 } -> dtb__329
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextRelease = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__331; f_PackageContext_contextPackage = dtb__332; f_PackageContext_contextRoots = dtb__333; f_PackageContext_contextPackageName = dtb__334; f_PackageContext_contextRelease = dtb__335 } -> dtb__335
  | _ -> failwith "DT: impossible branch"
))

# 599 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceDir = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__336; f_Workspace_workspaceRoot = dtb__337; f_Workspace_workspaceMembers = dtb__338 } -> dtb__336
  | _ -> failwith "DT: impossible branch"
))

# 600 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceRoot = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__339; f_Workspace_workspaceRoot = dtb__340; f_Workspace_workspaceMembers = dtb__341 } -> dtb__340
  | _ -> failwith "DT: impossible branch"
))

# 601 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceMembers = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__342; f_Workspace_workspaceRoot = dtb__343; f_Workspace_workspaceMembers = dtb__344 } -> dtb__344
  | _ -> failwith "DT: impossible branch"
))
