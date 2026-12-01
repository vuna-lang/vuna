open Vuna_runtime
type t_RootKind = C_RootKind_RootLib | C_RootKind_RootApp
and t_Root = { f_Root_rootDir : string; f_Root_rootPkgDir : string; f_Root_rootName : string; f_Root_rootExports : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe; f_Root_rootLayerRules : Frontend_dManifest.t_Layer B_dData_dList.t_List; f_Root_rootImplicitPrelude : bool; f_Root_rootKind : t_RootKind }
and t_Package = { f_Package_packageManifest : Frontend_dManifest.t_Manifest; f_Package_packageDependencies : t_Package B_dData_dList.t_List; f_Package_packageDir : string }
and t_PackageContext = { f_PackageContext_contextDir : string; f_PackageContext_contextPackage : t_Package B_dData_dMaybe.t_Maybe; f_PackageContext_contextRoots : t_Root B_dData_dList.t_List; f_PackageContext_contextPackageName : string; f_PackageContext_contextRelease : bool }
and t_Workspace = { f_Workspace_workspaceDir : string; f_Workspace_workspaceRoot : t_Package B_dData_dMaybe.t_Maybe; f_Workspace_workspaceMembers : t_Package B_dData_dList.t_List }

# 79 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootLayers = (fun (mc0 : t_Root) -> (match mc0 with
  | { f_Root_rootDir = dtb__0; f_Root_rootPkgDir = dtb__1; f_Root_rootName = dtb__2; f_Root_rootExports = dtb__3; f_Root_rootLayerRules = dtb__4; f_Root_rootImplicitPrelude = dtb__5; f_Root_rootKind = dtb__6 } -> dtb__4
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackageOf = (fun (ctx : t_PackageContext) -> (ctx).f_PackageContext_contextPackage)

# 91 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextWithRelease = (fun (release : bool) (ctx : t_PackageContext) -> { ctx with f_PackageContext_contextRelease = release })

# 94 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageName = (fun (package : t_Package) -> (match ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> dtb__7
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageExports = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestExports)

# 103 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageLayers = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestLayers)

# 106 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageImplicitPrelude = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestImplicitPrelude)

# 115 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_absolutePath = (fun (dtb_u_u17 : string) (dtb_u_u20 : string) -> (Obj.repr ((fun (dtb_u_u25 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u26 = Obj.obj ((if ((B_dData_dString.v_startsWith "/") dtb_u_u20) then (let dtb_u_u29 = (Base_dSource.v_normalizePath dtb_u_u20) in (Obj.repr ((fun (dtb_u_u30 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u29)))) else (Obj.repr ((fun (dtb_u_u35 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u38 = ((B_dEffect_dEnv.v_envGetCwd_u_udirect dtb_u_u17) dtb_u_u35) in (let dtb_u_u40 = (Base_dSource.v_normalizePath (String.concat "" [dtb_u_u38; "/"; dtb_u_u20])) in dtb_u_u40))))))) in (let dtb_u_u42 = (dtb_u_u26 dtb_u_u25) in ((Obj.magic ((B_dEffect_dEnv.v_envRealPath dtb_u_u17) dtb_u_u42)) dtb_u_u25)))))))

# 115 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_absolutePath_u_udirect = (fun (nEnv : string) (path : string) _u_ueffTok -> (let dtb_u_u26 = Obj.obj ((if ((B_dData_dString.v_startsWith "/") path) then (let dtb_u_u29 = (Base_dSource.v_normalizePath path) in (Obj.repr ((fun (dtb_u_u30 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u29)))) else (Obj.repr ((fun (dtb_u_u35 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u38 = ((B_dEffect_dEnv.v_envGetCwd_u_udirect nEnv) dtb_u_u35) in (let dtb_u_u40 = (Base_dSource.v_normalizePath (String.concat "" [dtb_u_u38; "/"; path])) in dtb_u_u40))))))) in (let dtb_u_u42 = (dtb_u_u26 _u_ueffTok) in ((Obj.magic ((B_dEffect_dEnv.v_envRealPath nEnv) dtb_u_u42)) _u_ueffTok))))

# 127 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_joinPathsText = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__13 with
  | B_dData_dList.C_List_Nil -> dtb__12
  | _ -> (String.concat "" [dtb__12; ", "; (v_joinPathsText dtb__13)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 146 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_findWorkspaceUp = (fun (dtb_u_u46 : string) (dtb_u_u49 : int) (dtb_u_u50 : string) (dtb_u_u51 : string) -> (if (dtb_u_u49 <= 0) then (let dtb_u_u53 = dtb_u_u51 in (Obj.repr ((fun (dtb_u_u54 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u53)))) else (Obj.repr ((fun (dtb_u_u59 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u62 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u46) (dtb_u_u50 ^ "/vuna.toml")) dtb_u_u59) in (if dtb_u_u62 then (let dtb_u_u70 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u46) (dtb_u_u50 ^ "/vuna.toml")) dtb_u_u59) in (match ((Frontend_dManifest.v_parseManifest (dtb_u_u50 ^ "/vuna.toml")) dtb_u_u70) with
  | Base_dDiag.C_Check_OkC (dtb_u_u71) -> (if (dtb_u_u71).Frontend_dManifest.f_Manifest_manifestIsWorkspace then (let dtb_u_u73 = dtb_u_u50 in dtb_u_u73) else ((Obj.magic ((((v_workspaceUp dtb_u_u46) dtb_u_u49) dtb_u_u50) dtb_u_u51)) dtb_u_u59))
  | Base_dDiag.C_Check_ErrC (dtb_u_u75) -> ((Obj.magic ((((v_workspaceUp dtb_u_u46) dtb_u_u49) dtb_u_u50) dtb_u_u51)) dtb_u_u59)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_workspaceUp dtb_u_u46) dtb_u_u49) dtb_u_u50) dtb_u_u51)) dtb_u_u59))))))))
# 162 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_workspaceUp = (fun (dtb_u_u76 : string) (dtb_u_u79 : int) (dtb_u_u80 : string) (dtb_u_u81 : string) -> (let dtb_u_u82 = (Base_dStore.v_storeParentPathOf dtb_u_u80) in (if (dtb_u_u82 = dtb_u_u80) then (let dtb_u_u84 = dtb_u_u81 in (Obj.repr ((fun (dtb_u_u85 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u84)))) else ((((v_findWorkspaceUp dtb_u_u76) (dtb_u_u79 - 1)) dtb_u_u82) dtb_u_u81))))
# 146 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findWorkspaceUp_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (start : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u53 = start in dtb_u_u53) else (let dtb_u_u62 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (if dtb_u_u62 then (let dtb_u_u70 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (match ((Frontend_dManifest.v_parseManifest (dir ^ "/vuna.toml")) dtb_u_u70) with
  | Base_dDiag.C_Check_OkC (dtb_u_u71) -> (if (dtb_u_u71).Frontend_dManifest.f_Manifest_manifestIsWorkspace then (let dtb_u_u73 = dir in dtb_u_u73) else ((Obj.magic ((((v_workspaceUp nFs) fuel) dir) start)) _u_ueffTok))
  | Base_dDiag.C_Check_ErrC (dtb_u_u75) -> ((Obj.magic ((((v_workspaceUp nFs) fuel) dir) start)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_workspaceUp nFs) fuel) dir) start)) _u_ueffTok)))))
# 162 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_workspaceUp_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (start : string) _u_ueffTok -> (let dtb_u_u82 = (Base_dStore.v_storeParentPathOf dir) in (if (dtb_u_u82 = dir) then (let dtb_u_u84 = start in dtb_u_u84) else ((Obj.magic ((((v_findWorkspaceUp nFs) (fuel - 1)) dtb_u_u82) start)) _u_ueffTok))))

# 140 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootAbsEff = (fun (nFs : string) (start : string) -> (let base = (Base_dSource.v_normalizePath start) in ((((v_findWorkspaceUp nFs) ((2 * (String.length base)) + 4)) base) base)))

# 140 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootAbsEff_u_udirect = (fun (nFs : string) (start : string) _u_ueffTok -> (let dtb_u_u90 = (Base_dSource.v_normalizePath start) in ((Obj.magic ((((v_findWorkspaceUp nFs) ((2 * (String.length dtb_u_u90)) + 4)) dtb_u_u90) dtb_u_u90)) _u_ueffTok)))

# 134 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootEff = (fun (dtb_u_u91 : string) (dtb_u_u92 : string) (dtb_u_u96 : string) -> (Obj.repr ((fun (dtb_u_u101 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u104 = (((v_absolutePath_u_udirect dtb_u_u92) dtb_u_u96) dtb_u_u101) in ((Obj.magic ((v_projectRootAbsEff dtb_u_u91) dtb_u_u104)) dtb_u_u101))))))

# 134 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootEff_u_udirect = (fun (nFs : string) (nEnv : string) (start : string) _u_ueffTok -> (let dtb_u_u104 = (((v_absolutePath_u_udirect nEnv) start) _u_ueffTok) in ((Obj.magic ((v_projectRootAbsEff nFs) dtb_u_u104)) _u_ueffTok)))

# 169 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_pkgStoreRootOf = (fun (projectRoot : string) -> (projectRoot ^ "/.vuna/packages"))

# 174 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadManifestAt = (fun (dtb_u_u106 : string) (dtb_u_u109 : string) -> (Obj.repr ((fun (dtb_u_u114 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u117 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u106) dtb_u_u109) dtb_u_u114) in (if dtb_u_u117 then (let dtb_u_u125 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u106) dtb_u_u109) dtb_u_u114) in (let dtb_u_u127 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u109) dtb_u_u125) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u129) -> (Base_dDiag.C_Check_ErrC (dtb_u_u129))
  | Base_dDiag.C_Check_OkC (dtb_u_u130) -> (match (Frontend_dManifest.v_validateManifest dtb_u_u130) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u131) -> (Base_dDiag.C_Check_ErrC (dtb_u_u131))
  | Base_dDiag.C_Check_OkC (dtb_u_u132) -> (Base_dDiag.C_Check_OkC (dtb_u_u132))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u127)) else (let dtb_u_u134 = (((Base_dDiagnostics_dPkg.v_pkgPath1 dtb_u_u109) (Base_dDiagnostics_dPkg.C_PkgErr_MissingManifest ((Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir dtb_u_u109))))) (Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir dtb_u_u109))) in dtb_u_u134)))))))

# 174 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadManifestAt_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u117 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u117 then (let dtb_u_u125 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u127 = (match ((Frontend_dManifest.v_parseManifest path) dtb_u_u125) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u129) -> (Base_dDiag.C_Check_ErrC (dtb_u_u129))
  | Base_dDiag.C_Check_OkC (dtb_u_u130) -> (match (Frontend_dManifest.v_validateManifest dtb_u_u130) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u131) -> (Base_dDiag.C_Check_ErrC (dtb_u_u131))
  | Base_dDiag.C_Check_OkC (dtb_u_u132) -> (Base_dDiag.C_Check_OkC (dtb_u_u132))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u127)) else (let dtb_u_u134 = (((Base_dDiagnostics_dPkg.v_pkgPath1 path) (Base_dDiagnostics_dPkg.C_PkgErr_MissingManifest ((Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir path))))) (Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir path))) in dtb_u_u134))))

# 192 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_manifestNameString = (fun (manifest : Frontend_dManifest.t_Manifest) -> (match (manifest).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__30) -> dtb__30
  | _ -> failwith "DT: impossible branch"
))

# 200 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_memStackDir = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> (if (((B_dTrait_dEq.v__x61__x61_ _uctx0) (B_dData_dPair.v_firstOf dtb__31)) mc0) then true else (((v_memStackDir _uctx0) mc0) dtb__32))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_cyclePrefix = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (if (((B_dTrait_dEq.v__x61__x61_ _uctx0) (B_dData_dPair.v_firstOf dtb__33)) mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__33, B_dData_dList.C_List_Nil)))) else (match (((v_cyclePrefix _uctx0) mc0) dtb__34) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__35))))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 214 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_cycleMessage = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (match (((v_cyclePrefix B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) mc0) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ("pkg: dependency cycle at " ^ mc0)
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> ("pkg: dependency cycle: " ^ (Base_dSource.v_joinArrows ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_secondOf) (B_dData_dList.v_reverse dtb__37))) (B_dData_dList.C_List__x58__x58_ (dtb__36, B_dData_dList.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ("pkg: dependency cycle at " ^ mc0)
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_dependencyNameOk = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> (((B_dTrait_dEq.v__x61__x61_ _uctx0) dtb__38) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_mismatchMessage = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> (String.concat "" ["pkg: dependency "; dtb__39; " expects package name "; dtb__39; " but found "; mc1])
  | B_dData_dMaybe.C_Maybe_Nothing -> "pkg: package name mismatch"
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originRecordPath = (fun (dir : string) -> (dir ^ "/.origin"))

# 280 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_keepOriginLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (let t = (B_dData_dString.v_trim dtb__40) in (if (t = "") then (v_keepOriginLines dtb__41) else (B_dData_dList.C_List__x58__x58_ (t, (v_keepOriginLines dtb__41)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originLines = (fun (originText : string) -> (v_keepOriginLines ((B_dData_dString.v_split "\n") originText)))

# 287 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_originHas = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> (if (dtb__42 = mc0) then true else ((v_originHas mc0) dtb__43))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originDetail = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (String.concat "" ["declared "; mc0; ", store recorded no source"])
  | _ -> (String.concat "" ["declared "; mc0; ", store recorded "; ((B_dData_dString.v_join ", ") mc1)])
))

# 296 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originRecorded = (fun (dep : Frontend_dManifest.t_Dependency) (originText : string) -> ((v_originHas (Frontend_dManifest.v_depSourceText (Frontend_dManifest.v_depSourceOf dep))) (v_originLines originText)))

# 301 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_provenanceDiagnostic = (fun (dep : Frontend_dManifest.t_Dependency) (originText : string) -> (let declared = (Frontend_dManifest.v_depSourceText (Frontend_dManifest.v_depSourceOf dep)) in (let detail = ((v_originDetail declared) (v_originLines originText)) in ((Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsPackageGraph) ((Base_dDiagnostics_dPkg.v_pkgMsg (Base_dDiagnostics_dPkg.C_PkgErr_ProvenanceMismatch ((Frontend_dManifest.v_depAliasOf dep), detail))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (B_dData_dVec.C_Vec__x58__x58_ (detail, B_dData_dVec.C_Vec_Nil)))))))))

# 314 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyProvenanceEff = (fun (dtb_u_u184 : string) (dtb_u_u187 : Frontend_dManifest.t_Dependency) (dtb_u_u188 : string) -> (let dtb_u_u189 = (v_originRecordPath dtb_u_u188) in (Obj.repr ((fun (dtb_u_u194 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u197 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u184) dtb_u_u189) dtb_u_u194) in (if dtb_u_u197 then (let dtb_u_u205 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u184) dtb_u_u189) dtb_u_u194) in (if ((v_originRecorded dtb_u_u187) dtb_u_u205) then (let dtb_u_u207 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u207) else (let dtb_u_u210 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dtb_u_u187) dtb_u_u205))) in dtb_u_u210))) else (let dtb_u_u213 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dtb_u_u187) ""))) in dtb_u_u213))))))))

# 314 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyProvenanceEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) _u_ueffTok -> (let dtb_u_u189 = (v_originRecordPath dir) in (let dtb_u_u197 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u189) _u_ueffTok) in (if dtb_u_u197 then (let dtb_u_u205 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u189) _u_ueffTok) in (if ((v_originRecorded dep) dtb_u_u205) then (let dtb_u_u207 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u207) else (let dtb_u_u210 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dep) dtb_u_u205))) in dtb_u_u210))) else (let dtb_u_u213 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dep) ""))) in dtb_u_u213)))))

# 328 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyIdentityEff = (fun (dtb_u_u215 : string) (dtb_u_u218 : Frontend_dManifest.t_Dependency) (dtb_u_u219 : string) (dtb_u_u220 : Frontend_dManifest.t_Manifest) -> (match (Frontend_dManifest.v_depIdentityOf dtb_u_u218) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u222 = (Base_dDiag.C_Check_OkC (0)) in (Obj.repr ((fun (dtb_u_u223 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u222))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u224) -> (Obj.repr ((fun (dtb_u_u229 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u232 = ((((Frontend_dPackages_dSource.v_packageSourceEff_u_udirect dtb_u_u215) dtb_u_u219) dtb_u_u220) dtb_u_u229) in (match dtb_u_u232 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u233) -> (let dtb_u_u235 = (Base_dDiag.C_Check_ErrC (dtb_u_u233)) in dtb_u_u235)
  | Base_dDiag.C_Check_OkC (dtb_u_u237) -> (let dtb_u_u238 = (Frontend_dPackages_dSource.v_identityHashOf dtb_u_u237) in (if ((Frontend_dPackages_dSource.v_normalizeHash dtb_u_u224) = dtb_u_u238) then (let dtb_u_u240 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u240) else (let dtb_u_u242 = (String.concat "" ["declared "; dtb_u_u224; ", actual "; dtb_u_u238]) in (let dtb_u_u244 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_IdentityMismatch ((Frontend_dManifest.v_depAliasOf dtb_u_u218), dtb_u_u242))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dtb_u_u218), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u242, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u244))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyIdentityEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) (manifest : Frontend_dManifest.t_Manifest) _u_ueffTok -> (match (Frontend_dManifest.v_depIdentityOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u222 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u222)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u224) -> (let dtb_u_u232 = ((((Frontend_dPackages_dSource.v_packageSourceEff_u_udirect nFs) dir) manifest) _u_ueffTok) in (match dtb_u_u232 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u233) -> (let dtb_u_u235 = (Base_dDiag.C_Check_ErrC (dtb_u_u233)) in dtb_u_u235)
  | Base_dDiag.C_Check_OkC (dtb_u_u237) -> (let dtb_u_u238 = (Frontend_dPackages_dSource.v_identityHashOf dtb_u_u237) in (if ((Frontend_dPackages_dSource.v_normalizeHash dtb_u_u224) = dtb_u_u238) then (let dtb_u_u240 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u240) else (let dtb_u_u242 = (String.concat "" ["declared "; dtb_u_u224; ", actual "; dtb_u_u238]) in (let dtb_u_u244 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_IdentityMismatch ((Frontend_dManifest.v_depAliasOf dep), dtb_u_u242))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u242, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u244))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyPathHashEff = (fun (dtb_u_u246 : string) (dtb_u_u249 : Frontend_dManifest.t_Dependency) (dtb_u_u250 : string) -> (match (Frontend_dManifest.v_depHashOf dtb_u_u249) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u252 = (Base_dDiag.C_Check_OkC (0)) in (Obj.repr ((fun (dtb_u_u253 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u252))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u254) -> (Obj.repr ((fun (dtb_u_u259 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u262 = (((Frontend_dPackages_dSource.v_packageFilesEff_u_udirect dtb_u_u246) dtb_u_u250) dtb_u_u259) in (match dtb_u_u262 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u263) -> (let dtb_u_u265 = (Base_dDiag.C_Check_ErrC (dtb_u_u263)) in dtb_u_u265)
  | Base_dDiag.C_Check_OkC (dtb_u_u267) -> (let dtb_u_u268 = (Frontend_dPackages_dSource.v_contentHashOf { Frontend_dCanonical_dPkg.f_PackageSource_psName = ""; Frontend_dCanonical_dPkg.f_PackageSource_psExports = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psDeps = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psFiles = dtb_u_u267 }) in (if ((Frontend_dPackages_dSource.v_verifyHash dtb_u_u254) dtb_u_u268) then (let dtb_u_u270 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u270) else (let dtb_u_u272 = (String.concat "" ["declared "; dtb_u_u254; ", actual "; dtb_u_u268]) in (let dtb_u_u274 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_HashMismatch ((Frontend_dManifest.v_depAliasOf dtb_u_u249), dtb_u_u272))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dtb_u_u249), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u272, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u274))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyPathHashEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) _u_ueffTok -> (match (Frontend_dManifest.v_depHashOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u252 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u252)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u254) -> (let dtb_u_u262 = (((Frontend_dPackages_dSource.v_packageFilesEff_u_udirect nFs) dir) _u_ueffTok) in (match dtb_u_u262 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u263) -> (let dtb_u_u265 = (Base_dDiag.C_Check_ErrC (dtb_u_u263)) in dtb_u_u265)
  | Base_dDiag.C_Check_OkC (dtb_u_u267) -> (let dtb_u_u268 = (Frontend_dPackages_dSource.v_contentHashOf { Frontend_dCanonical_dPkg.f_PackageSource_psName = ""; Frontend_dCanonical_dPkg.f_PackageSource_psExports = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psDeps = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psFiles = dtb_u_u267 }) in (if ((Frontend_dPackages_dSource.v_verifyHash dtb_u_u254) dtb_u_u268) then (let dtb_u_u270 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u270) else (let dtb_u_u272 = (String.concat "" ["declared "; dtb_u_u254; ", actual "; dtb_u_u268]) in (let dtb_u_u274 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_HashMismatch ((Frontend_dManifest.v_depAliasOf dep), dtb_u_u272))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u272, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u274))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 419 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_emptyPackageMemo = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)

# 422 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoLookup = (fun (dtb_u_u278 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u279 : string) -> (Obj.repr ((fun (dtb_u_u284 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u287 = ((B_dContainer_dMutRef.v_read_u_udirect dtb_u_u278) dtb_u_u284) in (let dtb_u_u289 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u279) dtb_u_u287) in dtb_u_u289))))))

# 422 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoLookup_u_udirect = (fun (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dir : string) _u_ueffTok -> (let dtb_u_u287 = ((B_dContainer_dMutRef.v_read_u_udirect memo) _u_ueffTok) in (let dtb_u_u289 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dir) dtb_u_u287) in dtb_u_u289)))

# 428 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoInsert = (fun (dtb_u_u293 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u294 : string) (dtb_u_u295 : t_Package) -> (Obj.repr ((fun (dtb_u_u300 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u303 = ((B_dContainer_dMutRef.v_read_u_udirect dtb_u_u293) dtb_u_u300) in ((Obj.magic ((B_dContainer_dMutRef.v_write dtb_u_u293) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u294) dtb_u_u295) dtb_u_u303))) dtb_u_u300))))))

# 428 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoInsert_u_udirect = (fun (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dir : string) (pkg : t_Package) _u_ueffTok -> (let dtb_u_u303 = ((B_dContainer_dMutRef.v_read_u_udirect memo) _u_ueffTok) in ((Obj.magic ((B_dContainer_dMutRef.v_write memo) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dir) pkg) dtb_u_u303))) _u_ueffTok)))

# 234 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_loadStoreDependency = (fun (dtb_u_u304 : string) (dtb_u_u305 : string) (dtb_u_u310 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u311 : string) (dtb_u_u312 : int) (dtb_u_u313 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u314 : Frontend_dManifest.t_Dependency) -> (match (Frontend_dManifest.v_depHashOf dtb_u_u314) with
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
# 369 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadDependencyList = (fun (dtb_u_u385 : string) (dtb_u_u386 : string) (dtb_u_u391 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u392 : string) (dtb_u_u393 : int) (dtb_u_u394 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u395 : string) (dtb_u_u396 : Frontend_dManifest.t_Dependency B_dData_dList.t_List) -> (if (dtb_u_u393 <= 0) then (let dtb_u_u398 = (Base_dDiag.v_icFuel "pkg") in (Obj.repr ((fun (dtb_u_u399 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u398)))) else (match dtb_u_u396 with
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
# 391 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadOneDependency = (fun (dtb_u_u431 : string) (dtb_u_u432 : string) (dtb_u_u437 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u438 : string) (dtb_u_u439 : int) (dtb_u_u440 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u441 : string) (dtb_u_u442 : Frontend_dManifest.t_Dependency) -> (match (Frontend_dManifest.v_depSourceOf dtb_u_u442) with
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
# 434 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadPackageWalk = (fun (dtb_u_u490 : string) (dtb_u_u491 : string) (dtb_u_u496 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u497 : string) (dtb_u_u498 : int) (dtb_u_u499 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u500 : string B_dData_dMaybe.t_Maybe) (dtb_u_u501 : string) -> (if (dtb_u_u498 <= 0) then (let dtb_u_u503 = (Base_dDiag.v_icFuel "pkg") in (Obj.repr ((fun (dtb_u_u504 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u503)))) else (let dtb_u_u505 = (Base_dSource.v_normalizePath dtb_u_u501) in (if (((v_memStackDir B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u505) dtb_u_u499) then (let dtb_u_u507 = (Base_dDiagnostics_dPkg.v_pkgInvalid (((v_cycleMessage dtb_u_u505) dtb_u_u500) dtb_u_u499)) in (Obj.repr ((fun (dtb_u_u508 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u507)))) else (Obj.repr ((fun (dtb_u_u513 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u516 = (((v_memoLookup_u_udirect dtb_u_u496) dtb_u_u505) dtb_u_u513) in (match dtb_u_u516 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u517) -> (if (((v_dependencyNameOk B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u500) (v_packageName dtb_u_u517)) then (let dtb_u_u519 = (Base_dDiag.C_Check_OkC (dtb_u_u517)) in dtb_u_u519) else (let dtb_u_u522 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage dtb_u_u500) (v_packageName dtb_u_u517))) in dtb_u_u522))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u531 = (((v_loadManifestAt_u_udirect dtb_u_u490) (dtb_u_u505 ^ "/vuna.toml")) dtb_u_u513) in (match dtb_u_u531 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u532) -> (let dtb_u_u534 = (Base_dDiag.C_Check_ErrC (dtb_u_u532)) in dtb_u_u534)
  | Base_dDiag.C_Check_OkC (dtb_u_u536) -> (match (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u538 = ((Base_dDiagnostics_dPkg.v_pkgPath0 (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestPath) Base_dDiagnostics_dPkg.C_PkgErr_NotPackage) in dtb_u_u538)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u540) -> (let dtb_u_u541 = (v_manifestNameString dtb_u_u536) in (if (((v_dependencyNameOk B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u500) dtb_u_u541) then (let dtb_u_u549 = (((((((((v_loadDependencyList_u_udirect dtb_u_u490) dtb_u_u491) dtb_u_u496) dtb_u_u497) (dtb_u_u498 - 1)) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u505; B_dData_dPair.f_Pair_second = dtb_u_u541 }, dtb_u_u499))) dtb_u_u505) (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestDependencies) dtb_u_u513) in (match dtb_u_u549 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u550) -> (let dtb_u_u552 = (Base_dDiag.C_Check_ErrC (dtb_u_u550)) in dtb_u_u552)
  | Base_dDiag.C_Check_OkC (dtb_u_u554) -> (let dtb_u_u555 = { f_Package_packageManifest = dtb_u_u536; f_Package_packageDependencies = dtb_u_u554; f_Package_packageDir = dtb_u_u505 } in (let dtb_u_u563 = ((((v_memoInsert_u_udirect dtb_u_u496) dtb_u_u505) dtb_u_u555) dtb_u_u513) in (let dtb_u_u565 = (Base_dDiag.C_Check_OkC (dtb_u_u555)) in dtb_u_u565)))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u568 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage dtb_u_u500) dtb_u_u541)) in dtb_u_u568)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 234 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadStoreDependency_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dep : Frontend_dManifest.t_Dependency) _u_ueffTok -> (match (Frontend_dManifest.v_depHashOf dep) with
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
# 369 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadDependencyList_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (baseDir : string) (deps : Frontend_dManifest.t_Dependency B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u398 = (Base_dDiag.v_icFuel "pkg") in dtb_u_u398) else (match deps with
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
# 391 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadOneDependency_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (baseDir : string) (dep : Frontend_dManifest.t_Dependency) _u_ueffTok -> (match (Frontend_dManifest.v_depSourceOf dep) with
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
# 434 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadPackageWalk_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (depName : string B_dData_dMaybe.t_Maybe) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u503 = (Base_dDiag.v_icFuel "pkg") in dtb_u_u503) else (let dtb_u_u505 = (Base_dSource.v_normalizePath dir) in (if (((v_memStackDir B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u505) stack) then (let dtb_u_u507 = (Base_dDiagnostics_dPkg.v_pkgInvalid (((v_cycleMessage dtb_u_u505) depName) stack)) in dtb_u_u507) else (let dtb_u_u516 = (((v_memoLookup_u_udirect memo) dtb_u_u505) _u_ueffTok) in (match dtb_u_u516 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u517) -> (if (((v_dependencyNameOk B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) depName) (v_packageName dtb_u_u517)) then (let dtb_u_u519 = (Base_dDiag.C_Check_OkC (dtb_u_u517)) in dtb_u_u519) else (let dtb_u_u522 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage depName) (v_packageName dtb_u_u517))) in dtb_u_u522))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u531 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u505 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u531 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u532) -> (let dtb_u_u534 = (Base_dDiag.C_Check_ErrC (dtb_u_u532)) in dtb_u_u534)
  | Base_dDiag.C_Check_OkC (dtb_u_u536) -> (match (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u538 = ((Base_dDiagnostics_dPkg.v_pkgPath0 (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestPath) Base_dDiagnostics_dPkg.C_PkgErr_NotPackage) in dtb_u_u538)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u540) -> (let dtb_u_u541 = (v_manifestNameString dtb_u_u536) in (if (((v_dependencyNameOk B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) depName) dtb_u_u541) then (let dtb_u_u549 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u505; B_dData_dPair.f_Pair_second = dtb_u_u541 }, stack))) dtb_u_u505) (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestDependencies) _u_ueffTok) in (match dtb_u_u549 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u550) -> (let dtb_u_u552 = (Base_dDiag.C_Check_ErrC (dtb_u_u550)) in dtb_u_u552)
  | Base_dDiag.C_Check_OkC (dtb_u_u554) -> (let dtb_u_u555 = { f_Package_packageManifest = dtb_u_u536; f_Package_packageDependencies = dtb_u_u554; f_Package_packageDir = dtb_u_u505 } in (let dtb_u_u563 = ((((v_memoInsert_u_udirect memo) dtb_u_u505) dtb_u_u555) _u_ueffTok) in (let dtb_u_u565 = (Base_dDiag.C_Check_OkC (dtb_u_u555)) in dtb_u_u565)))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u568 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage depName) dtb_u_u541)) in dtb_u_u568)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 487 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_lookupPackageDir = (fun (mc0 : string) (mc1 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (match dtb__119 with
  | { B_dData_dPair.f_Pair_first = dtb__121; B_dData_dPair.f_Pair_second = dtb__122 } -> (if (dtb__121 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__122)) else ((v_lookupPackageDir mc0) dtb__120))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 492 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_checkUniqueNamesGo = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (match dtb__123 with
  | { B_dData_dPair.f_Pair_first = dtb__125; B_dData_dPair.f_Pair_second = dtb__126 } -> (match ((v_lookupPackageDir dtb__125) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkUniqueNamesGo (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__125; B_dData_dPair.f_Pair_second = dtb__126 }, mc0))) dtb__124)
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (if (dtb__127 = dtb__126) then ((v_checkUniqueNamesGo mc0) dtb__124) else ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_DuplicatePackageName (dtb__125, dtb__127, dtb__126))) (B_dData_dVec.C_Vec__x58__x58_ (dtb__125, (B_dData_dVec.C_Vec__x58__x58_ (dtb__127, (B_dData_dVec.C_Vec__x58__x58_ (dtb__126, B_dData_dVec.C_Vec_Nil))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 514 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_pkgFuelBound = 1048576

# 562 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceRootOf = (fun (workspace : t_Workspace) -> (workspace).f_Workspace_workspaceRoot)

# 565 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceMembersOf = (fun (workspace : t_Workspace) -> (workspace).f_Workspace_workspaceMembers)

# 569 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceAllPackages = (fun (workspace : t_Workspace) -> (match (workspace).f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Nothing -> (workspace).f_Workspace_workspaceMembers
  | B_dData_dMaybe.C_Maybe_Just (dtb__128) -> (B_dData_dList.C_List__x58__x58_ (dtb__128, (workspace).f_Workspace_workspaceMembers))
  | _ -> failwith "DT: impossible branch"
))

# 710 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_findManifestUpMaybe = (fun (dtb_u_u587 : string) (dtb_u_u590 : int) (dtb_u_u591 : string) -> (if (dtb_u_u590 <= 0) then (let dtb_u_u593 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u594 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u593)))) else (Obj.repr ((fun (dtb_u_u599 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u602 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u587) (dtb_u_u591 ^ "/vuna.toml")) dtb_u_u599) in (if dtb_u_u602 then (let dtb_u_u604 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u591)) in dtb_u_u604) else ((Obj.magic ((((v_findManifestUpMaybeStep dtb_u_u587) (dtb_u_u590 - 1)) dtb_u_u591) (Frontend_dManifest.v_manifestDir dtb_u_u591))) dtb_u_u599))))))))
# 719 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybeStep = (fun (dtb_u_u606 : string) (dtb_u_u609 : int) (dtb_u_u610 : string) (dtb_u_u611 : string) -> (if (dtb_u_u609 <= 0) then (let dtb_u_u613 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u614 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u613)))) else (if (dtb_u_u611 = dtb_u_u610) then (let dtb_u_u616 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u617 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u616)))) else (((v_findManifestUpMaybe dtb_u_u606) (dtb_u_u609 - 1)) dtb_u_u611))))
# 710 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybe_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u593 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u593) else (let dtb_u_u602 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (if dtb_u_u602 then (let dtb_u_u604 = (B_dData_dMaybe.C_Maybe_Just (dir)) in dtb_u_u604) else ((Obj.magic ((((v_findManifestUpMaybeStep nFs) (fuel - 1)) dir) (Frontend_dManifest.v_manifestDir dir))) _u_ueffTok)))))
# 719 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybeStep_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (parent : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u613 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u613) else (if (parent = dir) then (let dtb_u_u616 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u616) else ((Obj.magic (((v_findManifestUpMaybe nFs) (fuel - 1)) parent)) _u_ueffTok))))

# 730 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDirMaybe = (fun (nFs : string) (startDir : string) -> (let start = (Base_dSource.v_normalizePath startDir) in (((v_findManifestUpMaybe nFs) ((2 * (String.length start)) + 4)) start)))

# 730 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDirMaybe_u_udirect = (fun (nFs : string) (startDir : string) _u_ueffTok -> (let dtb_u_u622 = (Base_dSource.v_normalizePath startDir) in ((Obj.magic (((v_findManifestUpMaybe nFs) ((2 * (String.length dtb_u_u622)) + 4)) dtb_u_u622)) _u_ueffTok)))

# 738 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDir = (fun (dtb_u_u623 : string) (dtb_u_u626 : string) -> (Obj.repr ((fun (dtb_u_u631 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u634 = (((v_findManifestDirMaybe_u_udirect dtb_u_u623) dtb_u_u626) dtb_u_u631) in (let dtb_u_u636 = (match dtb_u_u634 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u638) -> (Base_dDiag.C_Check_OkC (dtb_u_u638))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_NoManifestUpward ((Base_dSource.v_normalizePath dtb_u_u626)))) (B_dData_dVec.C_Vec__x58__x58_ ((Base_dSource.v_normalizePath dtb_u_u626), B_dData_dVec.C_Vec_Nil)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u636))))))

# 738 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDir_u_udirect = (fun (nFs : string) (startDir : string) _u_ueffTok -> (let dtb_u_u634 = (((v_findManifestDirMaybe_u_udirect nFs) startDir) _u_ueffTok) in (let dtb_u_u636 = (match dtb_u_u634 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u638) -> (Base_dDiag.C_Check_OkC (dtb_u_u638))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_NoManifestUpward ((Base_dSource.v_normalizePath startDir)))) (B_dData_dVec.C_Vec__x58__x58_ ((Base_dSource.v_normalizePath startDir), B_dData_dVec.C_Vec_Nil)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u636)))

# 752 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_hasManifest = (fun (nFs : string) (dir : string) -> ((B_dEffect_dFs.v_fsFileExists nFs) (dir ^ "/vuna.toml")))

# 752 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_hasManifest_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> ((Obj.magic ((B_dEffect_dFs.v_fsFileExists nFs) (dir ^ "/vuna.toml"))) _u_ueffTok))

# 755 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseCandidates = (fun (exeDir : string) -> (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "base"), (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "../base"), (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "../../base"), (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "../../../base"), B_dData_dList.C_List_Nil)))))))))

# 764 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseNotFound = (fun (tried : string B_dData_dList.t_List) -> ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_MissingBase ((v_joinPathsText tried)))) (v_joinPathsText tried)))

# 767 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_firstExistingBase = (fun (dtb_u_u646 : string) (dtb_u_u649 : string B_dData_dList.t_List) (dtb_u_u650 : string B_dData_dList.t_List) -> (match dtb_u_u650 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u651, dtb_u_u652) -> (Obj.repr ((fun (dtb_u_u657 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u660 = (((v_hasManifest_u_udirect dtb_u_u646) dtb_u_u651) dtb_u_u657) in (if dtb_u_u660 then (let dtb_u_u662 = (Base_dDiag.C_Check_OkC (dtb_u_u651)) in dtb_u_u662) else ((Obj.magic (((v_firstExistingBase dtb_u_u646) dtb_u_u649) dtb_u_u652)) dtb_u_u657))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u665 = (v_baseNotFound dtb_u_u649) in (Obj.repr ((fun (dtb_u_u666 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u665))))
  | _ -> failwith "DT: impossible branch"
))
# 767 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_firstExistingBase_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u651, dtb_u_u652) -> (let dtb_u_u660 = (((v_hasManifest_u_udirect nFs) dtb_u_u651) _u_ueffTok) in (if dtb_u_u660 then (let dtb_u_u662 = (Base_dDiag.C_Check_OkC (dtb_u_u651)) in dtb_u_u662) else ((Obj.magic (((v_firstExistingBase nFs) mc0) dtb_u_u652)) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u665 = (v_baseNotFound mc0) in dtb_u_u665)
  | _ -> failwith "DT: impossible branch"
))

# 776 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_locateBase = (fun (dtb_u_u667 : string) (dtb_u_u668 : string) (dtb_u_u672 : B_dData_dUnit.t_Unit) -> (Obj.repr ((fun (dtb_u_u677 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u680 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u668) "VUNA_BASE") dtb_u_u677) in (if (dtb_u_u680 = "") then (let dtb_u_u688 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u668) dtb_u_u677) in (let dtb_u_u696 = (((v_absolutePath_u_udirect dtb_u_u668) dtb_u_u688) dtb_u_u677) in (let dtb_u_u697 = (v_baseCandidates (Frontend_dManifest.v_manifestDir dtb_u_u696)) in ((Obj.magic (((v_firstExistingBase dtb_u_u667) dtb_u_u697) dtb_u_u697)) dtb_u_u677)))) else (let dtb_u_u705 = (((v_absolutePath_u_udirect dtb_u_u668) dtb_u_u680) dtb_u_u677) in (let dtb_u_u713 = (((v_hasManifest_u_udirect dtb_u_u667) dtb_u_u705) dtb_u_u677) in (if dtb_u_u713 then (let dtb_u_u715 = (Base_dDiag.C_Check_OkC (dtb_u_u705)) in dtb_u_u715) else (let dtb_u_u718 = (v_baseNotFound (B_dData_dList.C_List__x58__x58_ (dtb_u_u705, B_dData_dList.C_List_Nil))) in dtb_u_u718))))))))))

# 776 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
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

# 83 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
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
  | { f_Package_packageManifest = dtb__197; f_Package_packageDependencies = dtb__198; f_Package_packageDir = dtb__199 } -> dtb__197
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageDependencies = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__200; f_Package_packageDependencies = dtb__201; f_Package_packageDir = dtb__202 } -> dtb__201
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageDir = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__203; f_Package_packageDependencies = dtb__204; f_Package_packageDir = dtb__205 } -> dtb__205
  | _ -> failwith "DT: impossible branch"
))

# 478 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_collectPackageIds = (fun (package : t_Package) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (v_packageName package); B_dData_dPair.f_Pair_second = (v_packageDir package) }, (v_collectDependencyIds (v_packageDependencies package)))))
# 482 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_collectDependencyIds = (fun (mc0 : t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__206, dtb__207) -> ((B_dData_dList.v_append (v_collectPackageIds dtb__206)) (v_collectDependencyIds dtb__207))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 503 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_checkUniquePackageNames = (fun (packages : t_Package B_dData_dList.t_List) -> ((v_checkUniqueNamesGo B_dData_dList.C_List_Nil) (v_collectDependencyIds packages)))

# 518 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadPackage = (fun (dtb_u_u794 : string) (dtb_u_u795 : string) (dtb_u_u799 : string) -> ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u800 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u805 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u808 = (((v_absolutePath_u_udirect dtb_u_u795) dtb_u_u799) dtb_u_u805) in (let dtb_u_u816 = (((v_projectRootAbsEff_u_udirect dtb_u_u794) dtb_u_u808) dtb_u_u805) in (let dtb_u_u824 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u794) dtb_u_u795) dtb_u_u800) (v_pkgStoreRootOf dtb_u_u816)) v_pkgFuelBound) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u808) dtb_u_u805) in (let dtb_u_u826 = (match dtb_u_u824 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u828) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u828)))
  | Base_dDiag.C_Check_OkC (dtb_u_u829) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u829, B_dData_dList.C_List_Nil))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u830) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u830)))
  | Base_dDiag.C_Check_OkC (dtb_u_u831) -> (Base_dDiag.C_Check_OkC (dtb_u_u829))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u826))))))))))

# 518 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadPackage_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> ((Obj.magic ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u800 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u805 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u808 = (((v_absolutePath_u_udirect nEnv) dir) dtb_u_u805) in (let dtb_u_u816 = (((v_projectRootAbsEff_u_udirect nFs) dtb_u_u808) dtb_u_u805) in (let dtb_u_u824 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) dtb_u_u800) (v_pkgStoreRootOf dtb_u_u816)) v_pkgFuelBound) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u808) dtb_u_u805) in (let dtb_u_u826 = (match dtb_u_u824 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u828) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u828)))
  | Base_dDiag.C_Check_OkC (dtb_u_u829) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u829, B_dData_dList.C_List_Nil))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u830) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u830)))
  | Base_dDiag.C_Check_OkC (dtb_u_u831) -> (Base_dDiag.C_Check_OkC (dtb_u_u829))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u826)))))))))) _u_ueffTok))

# 537 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_loadMembers = (fun (dtb_u_u832 : string) (dtb_u_u833 : string) (dtb_u_u837 : string) (dtb_u_u838 : string B_dData_dList.t_List) -> (match dtb_u_u838 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u839, dtb_u_u840) -> (Obj.repr ((fun (dtb_u_u845 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u848 = ((((v_loadPackage_u_udirect dtb_u_u832) dtb_u_u833) ((Base_dSource.v_joinPath dtb_u_u837) dtb_u_u839)) dtb_u_u845) in (match dtb_u_u848 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u849) -> (let dtb_u_u851 = (Base_dDiag.C_Check_ErrC (dtb_u_u849)) in dtb_u_u851)
  | Base_dDiag.C_Check_OkC (dtb_u_u853) -> (let dtb_u_u861 = (((((v_loadMembers_u_udirect dtb_u_u832) dtb_u_u833) dtb_u_u837) dtb_u_u840) dtb_u_u845) in (let dtb_u_u863 = (match dtb_u_u861 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u865) -> (Base_dDiag.C_Check_ErrC (dtb_u_u865))
  | Base_dDiag.C_Check_OkC (dtb_u_u866) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u853, dtb_u_u866))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u863))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u868 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u869 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u868))))
  | _ -> failwith "DT: impossible branch"
))
# 537 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadMembers_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u839, dtb_u_u840) -> (let dtb_u_u848 = ((((v_loadPackage_u_udirect nFs) nEnv) ((Base_dSource.v_joinPath mc0) dtb_u_u839)) _u_ueffTok) in (match dtb_u_u848 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u849) -> (let dtb_u_u851 = (Base_dDiag.C_Check_ErrC (dtb_u_u849)) in dtb_u_u851)
  | Base_dDiag.C_Check_OkC (dtb_u_u853) -> (let dtb_u_u861 = (((((v_loadMembers_u_udirect nFs) nEnv) mc0) dtb_u_u840) _u_ueffTok) in (let dtb_u_u863 = (match dtb_u_u861 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u865) -> (Base_dDiag.C_Check_ErrC (dtb_u_u865))
  | Base_dDiag.C_Check_OkC (dtb_u_u866) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u853, dtb_u_u866))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u863))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u868 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u868)
  | _ -> failwith "DT: impossible branch"
))

# 577 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadWorkspace = (fun (dtb_u_u870 : string) (dtb_u_u871 : string) (dtb_u_u875 : string) -> (let dtb_u_u876 = (Base_dSource.v_normalizePath dtb_u_u875) in (Obj.repr ((fun (dtb_u_u881 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u884 = (((v_loadManifestAt_u_udirect dtb_u_u870) (dtb_u_u876 ^ "/vuna.toml")) dtb_u_u881) in (match dtb_u_u884 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u885) -> (let dtb_u_u887 = (Base_dDiag.C_Check_ErrC (dtb_u_u885)) in dtb_u_u887)
  | Base_dDiag.C_Check_OkC (dtb_u_u889) -> (match (dtb_u_u889).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u897 = (((((v_loadMembers_u_udirect dtb_u_u870) dtb_u_u871) dtb_u_u876) (dtb_u_u889).Frontend_dManifest.f_Manifest_manifestMembers) dtb_u_u881) in (let dtb_u_u899 = (match dtb_u_u897 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u901) -> (Base_dDiag.C_Check_ErrC (dtb_u_u901))
  | Base_dDiag.C_Check_OkC (dtb_u_u902) -> (match (v_checkUniquePackageNames dtb_u_u902) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u903) -> (Base_dDiag.C_Check_ErrC (dtb_u_u903))
  | Base_dDiag.C_Check_OkC (dtb_u_u904) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u876; f_Workspace_workspaceRoot = B_dData_dMaybe.C_Maybe_Nothing; f_Workspace_workspaceMembers = dtb_u_u902 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u899))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u905) -> (let dtb_u_u913 = ((((v_loadPackage_u_udirect dtb_u_u870) dtb_u_u871) dtb_u_u876) dtb_u_u881) in (match dtb_u_u913 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u914) -> (let dtb_u_u916 = (Base_dDiag.C_Check_ErrC (dtb_u_u914)) in dtb_u_u916)
  | Base_dDiag.C_Check_OkC (dtb_u_u918) -> (let dtb_u_u926 = (((((v_loadMembers_u_udirect dtb_u_u870) dtb_u_u871) dtb_u_u876) (dtb_u_u889).Frontend_dManifest.f_Manifest_manifestMembers) dtb_u_u881) in (let dtb_u_u928 = (match dtb_u_u926 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u930) -> (Base_dDiag.C_Check_ErrC (dtb_u_u930))
  | Base_dDiag.C_Check_OkC (dtb_u_u931) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u918, dtb_u_u931))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u932) -> (Base_dDiag.C_Check_ErrC (dtb_u_u932))
  | Base_dDiag.C_Check_OkC (dtb_u_u933) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u876; f_Workspace_workspaceRoot = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u918)); f_Workspace_workspaceMembers = dtb_u_u931 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u928))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 577 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadWorkspace_u_udirect = (fun (nFs : string) (nEnv : string) (rootBaseDir : string) _u_ueffTok -> (let dtb_u_u876 = (Base_dSource.v_normalizePath rootBaseDir) in (let dtb_u_u884 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u876 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u884 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u885) -> (let dtb_u_u887 = (Base_dDiag.C_Check_ErrC (dtb_u_u885)) in dtb_u_u887)
  | Base_dDiag.C_Check_OkC (dtb_u_u889) -> (match (dtb_u_u889).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u897 = (((((v_loadMembers_u_udirect nFs) nEnv) dtb_u_u876) (dtb_u_u889).Frontend_dManifest.f_Manifest_manifestMembers) _u_ueffTok) in (let dtb_u_u899 = (match dtb_u_u897 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u901) -> (Base_dDiag.C_Check_ErrC (dtb_u_u901))
  | Base_dDiag.C_Check_OkC (dtb_u_u902) -> (match (v_checkUniquePackageNames dtb_u_u902) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u903) -> (Base_dDiag.C_Check_ErrC (dtb_u_u903))
  | Base_dDiag.C_Check_OkC (dtb_u_u904) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u876; f_Workspace_workspaceRoot = B_dData_dMaybe.C_Maybe_Nothing; f_Workspace_workspaceMembers = dtb_u_u902 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u899))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u905) -> (let dtb_u_u913 = ((((v_loadPackage_u_udirect nFs) nEnv) dtb_u_u876) _u_ueffTok) in (match dtb_u_u913 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u914) -> (let dtb_u_u916 = (Base_dDiag.C_Check_ErrC (dtb_u_u914)) in dtb_u_u916)
  | Base_dDiag.C_Check_OkC (dtb_u_u918) -> (let dtb_u_u926 = (((((v_loadMembers_u_udirect nFs) nEnv) dtb_u_u876) (dtb_u_u889).Frontend_dManifest.f_Manifest_manifestMembers) _u_ueffTok) in (let dtb_u_u928 = (match dtb_u_u926 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u930) -> (Base_dDiag.C_Check_ErrC (dtb_u_u930))
  | Base_dDiag.C_Check_OkC (dtb_u_u931) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u918, dtb_u_u931))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u932) -> (Base_dDiag.C_Check_ErrC (dtb_u_u932))
  | Base_dDiag.C_Check_OkC (dtb_u_u933) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u876; f_Workspace_workspaceRoot = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u918)); f_Workspace_workspaceMembers = dtb_u_u931 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u928))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 615 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspacePackages = (fun (dtb_u_u934 : string) (dtb_u_u935 : string) (dtb_u_u939 : string) -> (Obj.repr ((fun (dtb_u_u944 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u947 = ((((v_loadWorkspace_u_udirect dtb_u_u934) dtb_u_u935) dtb_u_u939) dtb_u_u944) in (let dtb_u_u949 = (match dtb_u_u947 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u951) -> (Base_dDiag.C_Check_ErrC (dtb_u_u951))
  | Base_dDiag.C_Check_OkC (dtb_u_u952) -> (Base_dDiag.C_Check_OkC ((v_workspaceAllPackages dtb_u_u952)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u949))))))

# 615 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspacePackages_u_udirect = (fun (nFs : string) (nEnv : string) (rootBaseDir : string) _u_ueffTok -> (let dtb_u_u947 = ((((v_loadWorkspace_u_udirect nFs) nEnv) rootBaseDir) _u_ueffTok) in (let dtb_u_u949 = (match dtb_u_u947 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u951) -> (Base_dDiag.C_Check_ErrC (dtb_u_u951))
  | Base_dDiag.C_Check_OkC (dtb_u_u952) -> (Base_dDiag.C_Check_OkC ((v_workspaceAllPackages dtb_u_u952)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u949)))

# 638 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_dependencyRootOf = (fun (package : t_Package) -> { f_Root_rootDir = ((v_packageDir package) ^ "/lib"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = (v_packageName package); f_Root_rootExports = (v_packageExports package); f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitPrelude = (v_packageImplicitPrelude package); f_Root_rootKind = C_RootKind_RootLib })

# 628 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceContext = (fun (workspace : t_Workspace) -> { f_PackageContext_contextDir = (workspace).f_Workspace_workspaceDir; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = ((B_dData_dList.v_map v_dependencyRootOf) (v_workspaceMembersOf workspace)); f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false })

# 653 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_dependencyRoots = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__253, dtb__254) -> (if ((B_dData_dList.v_memName (v_packageName dtb__253)) mc0) then ((v_dependencyRoots mc0) dtb__254) else (match ((v_dependencyRoots (B_dData_dList.C_List__x58__x58_ ((v_packageName dtb__253), mc0))) (v_packageDependencies dtb__253)) with
  | { B_dData_dPair.f_Pair_first = dtb__255; B_dData_dPair.f_Pair_second = dtb__256 } -> (match ((v_dependencyRoots dtb__255) dtb__254) with
  | { B_dData_dPair.f_Pair_first = dtb__257; B_dData_dPair.f_Pair_second = dtb__258 } -> { B_dData_dPair.f_Pair_first = dtb__257; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__256) (B_dData_dList.C_List__x58__x58_ ((v_dependencyRootOf dtb__253), dtb__258))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 666 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageRoots = (fun (package : t_Package) -> (let selfName = (v_packageName package) in (let selfRoot = { f_Root_rootDir = ((v_packageDir package) ^ "/lib"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = selfName; f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitPrelude = (v_packageImplicitPrelude package); f_Root_rootKind = C_RootKind_RootLib } in (match ((v_dependencyRoots (B_dData_dList.C_List__x58__x58_ (selfName, B_dData_dList.C_List_Nil))) (package).f_Package_packageDependencies) with
  | { B_dData_dPair.f_Pair_first = dtb__259; B_dData_dPair.f_Pair_second = dtb__260 } -> (B_dData_dList.C_List__x58__x58_ (selfRoot, dtb__260))
  | _ -> failwith "DT: impossible branch"
))))

# 683 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageEntry = (fun (package : t_Package) -> ((v_packageDir package) ^ "/app/Main.vuna"))

# 688 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageAppRoot = (fun (package : t_Package) -> { f_Root_rootDir = ((v_packageDir package) ^ "/app"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = (v_packageName package); f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitPrelude = (v_packageImplicitPrelude package); f_Root_rootKind = C_RootKind_RootApp })

# 700 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageContext = (fun (package : t_Package) -> { f_PackageContext_contextDir = (v_packageDir package); f_PackageContext_contextPackage = (B_dData_dMaybe.C_Maybe_Just (package)); f_PackageContext_contextRoots = (v_packageRoots package); f_PackageContext_contextPackageName = (v_packageName package); f_PackageContext_contextRelease = false })

# 797 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseOnlyContext = (fun (dtb_u_u971 : string) (dtb_u_u972 : string) (dtb_u_u976 : string) -> (Obj.repr ((fun (dtb_u_u981 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u984 = ((((v_loadPackage_u_udirect dtb_u_u971) dtb_u_u972) dtb_u_u976) dtb_u_u981) in (let dtb_u_u986 = (match dtb_u_u984 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u988) -> (Base_dDiag.C_Check_ErrC (dtb_u_u988))
  | Base_dDiag.C_Check_OkC (dtb_u_u989) -> (Base_dDiag.C_Check_OkC ({ f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = (B_dData_dList.C_List__x58__x58_ ((v_dependencyRootOf dtb_u_u989), B_dData_dList.C_List_Nil)); f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u986))))))

# 797 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseOnlyContext_u_udirect = (fun (nFs : string) (nEnv : string) (base : string) _u_ueffTok -> (let dtb_u_u984 = ((((v_loadPackage_u_udirect nFs) nEnv) base) _u_ueffTok) in (let dtb_u_u986 = (match dtb_u_u984 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u988) -> (Base_dDiag.C_Check_ErrC (dtb_u_u988))
  | Base_dDiag.C_Check_OkC (dtb_u_u989) -> (Base_dDiag.C_Check_OkC ({ f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = (B_dData_dList.C_List__x58__x58_ ((v_dependencyRootOf dtb_u_u989), B_dData_dList.C_List_Nil)); f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u986)))

# 810 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextAt = (fun (dtb_u_u990 : string) (dtb_u_u991 : string) (dtb_u_u995 : string) -> (Obj.repr ((fun (dtb_u_u1000 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1003 = (((v_findManifestDirMaybe_u_udirect dtb_u_u990) dtb_u_u995) dtb_u_u1000) in (match dtb_u_u1003 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1004) -> (let dtb_u_u1012 = (((v_loadManifestAt_u_udirect dtb_u_u990) (dtb_u_u1004 ^ "/vuna.toml")) dtb_u_u1000) in (match dtb_u_u1012 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1013) -> (let dtb_u_u1015 = (Base_dDiag.C_Check_ErrC (dtb_u_u1013)) in dtb_u_u1015)
  | Base_dDiag.C_Check_OkC (dtb_u_u1017) -> (match (dtb_u_u1017).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1025 = ((((v_loadWorkspace_u_udirect dtb_u_u990) dtb_u_u991) dtb_u_u1004) dtb_u_u1000) in (let dtb_u_u1027 = (match dtb_u_u1025 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1029) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1029))
  | Base_dDiag.C_Check_OkC (dtb_u_u1030) -> (Base_dDiag.C_Check_OkC ((v_workspaceContext dtb_u_u1030)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1027))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1031) -> (let dtb_u_u1039 = ((((v_loadPackage_u_udirect dtb_u_u990) dtb_u_u991) dtb_u_u1004) dtb_u_u1000) in (let dtb_u_u1041 = (match dtb_u_u1039 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1043) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1043))
  | Base_dDiag.C_Check_OkC (dtb_u_u1044) -> (Base_dDiag.C_Check_OkC ((v_packageContext dtb_u_u1044)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1041))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1052 = ((((v_locateBase_u_udirect dtb_u_u990) dtb_u_u991) B_dData_dUnit.C_Unit_MkUnit) dtb_u_u1000) in (match dtb_u_u1052 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1053) -> (let dtb_u_u1055 = (Base_dDiag.C_Check_ErrC (dtb_u_u1053)) in dtb_u_u1055)
  | Base_dDiag.C_Check_OkC (dtb_u_u1057) -> ((Obj.magic (((v_baseOnlyContext dtb_u_u990) dtb_u_u991) dtb_u_u1057)) dtb_u_u1000)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 810 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextAt_u_udirect = (fun (nFs : string) (nEnv : string) (start : string) _u_ueffTok -> (let dtb_u_u1003 = (((v_findManifestDirMaybe_u_udirect nFs) start) _u_ueffTok) in (match dtb_u_u1003 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1004) -> (let dtb_u_u1012 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u1004 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u1012 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1013) -> (let dtb_u_u1015 = (Base_dDiag.C_Check_ErrC (dtb_u_u1013)) in dtb_u_u1015)
  | Base_dDiag.C_Check_OkC (dtb_u_u1017) -> (match (dtb_u_u1017).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1025 = ((((v_loadWorkspace_u_udirect nFs) nEnv) dtb_u_u1004) _u_ueffTok) in (let dtb_u_u1027 = (match dtb_u_u1025 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1029) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1029))
  | Base_dDiag.C_Check_OkC (dtb_u_u1030) -> (Base_dDiag.C_Check_OkC ((v_workspaceContext dtb_u_u1030)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1027))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1031) -> (let dtb_u_u1039 = ((((v_loadPackage_u_udirect nFs) nEnv) dtb_u_u1004) _u_ueffTok) in (let dtb_u_u1041 = (match dtb_u_u1039 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1043) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1043))
  | Base_dDiag.C_Check_OkC (dtb_u_u1044) -> (Base_dDiag.C_Check_OkC ((v_packageContext dtb_u_u1044)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1041))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1052 = ((((v_locateBase_u_udirect nFs) nEnv) B_dData_dUnit.C_Unit_MkUnit) _u_ueffTok) in (match dtb_u_u1052 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1053) -> (let dtb_u_u1055 = (Base_dDiag.C_Check_ErrC (dtb_u_u1053)) in dtb_u_u1055)
  | Base_dDiag.C_Check_OkC (dtb_u_u1057) -> ((Obj.magic (((v_baseOnlyContext nFs) nEnv) dtb_u_u1057)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 846 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForFile = (fun (dtb_u_u1058 : string) (dtb_u_u1059 : string) (dtb_u_u1063 : string) -> (Obj.repr ((fun (dtb_u_u1068 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1071 = (((v_absolutePath_u_udirect dtb_u_u1059) dtb_u_u1063) dtb_u_u1068) in ((Obj.magic (((v_contextAt dtb_u_u1058) dtb_u_u1059) (Frontend_dManifest.v_manifestDir dtb_u_u1071))) dtb_u_u1068))))))

# 846 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForFile_u_udirect = (fun (nFs : string) (nEnv : string) (path : string) _u_ueffTok -> (let dtb_u_u1071 = (((v_absolutePath_u_udirect nEnv) path) _u_ueffTok) in ((Obj.magic (((v_contextAt nFs) nEnv) (Frontend_dManifest.v_manifestDir dtb_u_u1071))) _u_ueffTok)))

# 855 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForDir = (fun (dtb_u_u1072 : string) (dtb_u_u1073 : string) (dtb_u_u1077 : string) -> (Obj.repr ((fun (dtb_u_u1082 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1085 = (((v_absolutePath_u_udirect dtb_u_u1073) dtb_u_u1077) dtb_u_u1082) in ((Obj.magic (((v_contextAt dtb_u_u1072) dtb_u_u1073) dtb_u_u1085)) dtb_u_u1082))))))

# 855 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForDir_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (let dtb_u_u1085 = (((v_absolutePath_u_udirect nEnv) dir) _u_ueffTok) in ((Obj.magic (((v_contextAt nFs) nEnv) dtb_u_u1085)) _u_ueffTok)))

# 72 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextDir = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__289; f_PackageContext_contextPackage = dtb__290; f_PackageContext_contextRoots = dtb__291; f_PackageContext_contextPackageName = dtb__292; f_PackageContext_contextRelease = dtb__293 } -> dtb__289
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackage = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__294; f_PackageContext_contextPackage = dtb__295; f_PackageContext_contextRoots = dtb__296; f_PackageContext_contextPackageName = dtb__297; f_PackageContext_contextRelease = dtb__298 } -> dtb__295
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextRoots = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__299; f_PackageContext_contextPackage = dtb__300; f_PackageContext_contextRoots = dtb__301; f_PackageContext_contextPackageName = dtb__302; f_PackageContext_contextRelease = dtb__303 } -> dtb__301
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackageName = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__304; f_PackageContext_contextPackage = dtb__305; f_PackageContext_contextRoots = dtb__306; f_PackageContext_contextPackageName = dtb__307; f_PackageContext_contextRelease = dtb__308 } -> dtb__307
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextRelease = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__309; f_PackageContext_contextPackage = dtb__310; f_PackageContext_contextRoots = dtb__311; f_PackageContext_contextPackageName = dtb__312; f_PackageContext_contextRelease = dtb__313 } -> dtb__313
  | _ -> failwith "DT: impossible branch"
))

# 557 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceDir = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__314; f_Workspace_workspaceRoot = dtb__315; f_Workspace_workspaceMembers = dtb__316 } -> dtb__314
  | _ -> failwith "DT: impossible branch"
))

# 558 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceRoot = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__317; f_Workspace_workspaceRoot = dtb__318; f_Workspace_workspaceMembers = dtb__319 } -> dtb__318
  | _ -> failwith "DT: impossible branch"
))

# 559 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceMembers = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__320; f_Workspace_workspaceRoot = dtb__321; f_Workspace_workspaceMembers = dtb__322 } -> dtb__322
  | _ -> failwith "DT: impossible branch"
))
