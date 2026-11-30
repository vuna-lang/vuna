open Vuna_runtime
type t_Root = { f_Root_rootDir : string; f_Root_rootPkgDir : string; f_Root_rootName : string; f_Root_rootExports : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe; f_Root_rootLayerRules : Frontend_dManifest.t_Layer B_dData_dList.t_List; f_Root_rootImplicitPrelude : bool }
and t_Package = { f_Package_packageManifest : Frontend_dManifest.t_Manifest; f_Package_packageDependencies : t_Package B_dData_dList.t_List; f_Package_packageDir : string }
and t_PackageContext = { f_PackageContext_contextDir : string; f_PackageContext_contextPackage : t_Package B_dData_dMaybe.t_Maybe; f_PackageContext_contextRoots : t_Root B_dData_dList.t_List; f_PackageContext_contextPackageName : string; f_PackageContext_contextRelease : bool }
and t_Workspace = { f_Workspace_workspaceDir : string; f_Workspace_workspaceRoot : t_Package B_dData_dMaybe.t_Maybe; f_Workspace_workspaceMembers : t_Package B_dData_dList.t_List }

# 71 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootLayers = (fun (mc0 : t_Root) -> (match mc0 with
  | { f_Root_rootDir = dtb__0; f_Root_rootPkgDir = dtb__1; f_Root_rootName = dtb__2; f_Root_rootExports = dtb__3; f_Root_rootLayerRules = dtb__4; f_Root_rootImplicitPrelude = dtb__5 } -> dtb__4
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackageOf = (fun (ctx : t_PackageContext) -> (ctx).f_PackageContext_contextPackage)

# 83 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextWithRelease = (fun (release : bool) (ctx : t_PackageContext) -> { ctx with f_PackageContext_contextRelease = release })

# 86 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageName = (fun (package : t_Package) -> (match ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> dtb__6
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageExports = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestExports)

# 95 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageLayers = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestLayers)

# 98 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageImplicitPrelude = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestImplicitPrelude)

# 107 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_absolutePath = (fun (dtb_u_u16 : string) (dtb_u_u19 : string) -> (Obj.repr ((fun (dtb_u_u24 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u25 = Obj.obj ((if ((B_dData_dString.v_startsWith "/") dtb_u_u19) then (let dtb_u_u28 = (Base_dSource.v_normalizePath dtb_u_u19) in (Obj.repr ((fun (dtb_u_u29 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u28)))) else (Obj.repr ((fun (dtb_u_u34 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u37 = ((B_dEffect_dEnv.v_envGetCwd_u_udirect dtb_u_u16) dtb_u_u34) in (let dtb_u_u39 = (Base_dSource.v_normalizePath (String.concat "" [dtb_u_u37; "/"; dtb_u_u19])) in dtb_u_u39))))))) in (let dtb_u_u41 = (dtb_u_u25 dtb_u_u24) in ((Obj.magic ((B_dEffect_dEnv.v_envRealPath dtb_u_u16) dtb_u_u41)) dtb_u_u24)))))))

# 107 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_absolutePath_u_udirect = (fun (nEnv : string) (path : string) _u_ueffTok -> (let dtb_u_u25 = Obj.obj ((if ((B_dData_dString.v_startsWith "/") path) then (let dtb_u_u28 = (Base_dSource.v_normalizePath path) in (Obj.repr ((fun (dtb_u_u29 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u28)))) else (Obj.repr ((fun (dtb_u_u34 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u37 = ((B_dEffect_dEnv.v_envGetCwd_u_udirect nEnv) dtb_u_u34) in (let dtb_u_u39 = (Base_dSource.v_normalizePath (String.concat "" [dtb_u_u37; "/"; path])) in dtb_u_u39))))))) in (let dtb_u_u41 = (dtb_u_u25 _u_ueffTok) in ((Obj.magic ((B_dEffect_dEnv.v_envRealPath nEnv) dtb_u_u41)) _u_ueffTok))))

# 119 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_joinPathsText = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (match dtb__12 with
  | B_dData_dList.C_List_Nil -> dtb__11
  | _ -> (String.concat "" [dtb__11; ", "; (v_joinPathsText dtb__12)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_findWorkspaceUp = (fun (dtb_u_u45 : string) (dtb_u_u48 : int) (dtb_u_u49 : string) (dtb_u_u50 : string) -> (if (dtb_u_u48 <= 0) then (let dtb_u_u52 = dtb_u_u50 in (Obj.repr ((fun (dtb_u_u53 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u52)))) else (Obj.repr ((fun (dtb_u_u58 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u61 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u45) (dtb_u_u49 ^ "/vuna.toml")) dtb_u_u58) in (if dtb_u_u61 then (let dtb_u_u69 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u45) (dtb_u_u49 ^ "/vuna.toml")) dtb_u_u58) in (match ((Frontend_dManifest.v_parseManifest (dtb_u_u49 ^ "/vuna.toml")) dtb_u_u69) with
  | Base_dDiag.C_Check_OkC (dtb_u_u70) -> (if (dtb_u_u70).Frontend_dManifest.f_Manifest_manifestIsWorkspace then (let dtb_u_u72 = dtb_u_u49 in dtb_u_u72) else ((Obj.magic ((((v_workspaceUp dtb_u_u45) dtb_u_u48) dtb_u_u49) dtb_u_u50)) dtb_u_u58))
  | Base_dDiag.C_Check_ErrC (dtb_u_u74) -> ((Obj.magic ((((v_workspaceUp dtb_u_u45) dtb_u_u48) dtb_u_u49) dtb_u_u50)) dtb_u_u58)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_workspaceUp dtb_u_u45) dtb_u_u48) dtb_u_u49) dtb_u_u50)) dtb_u_u58))))))))
# 154 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_workspaceUp = (fun (dtb_u_u75 : string) (dtb_u_u78 : int) (dtb_u_u79 : string) (dtb_u_u80 : string) -> (let dtb_u_u81 = (Base_dStore.v_storeParentPathOf dtb_u_u79) in (if (dtb_u_u81 = dtb_u_u79) then (let dtb_u_u83 = dtb_u_u80 in (Obj.repr ((fun (dtb_u_u84 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u83)))) else ((((v_findWorkspaceUp dtb_u_u75) (dtb_u_u78 - 1)) dtb_u_u81) dtb_u_u80))))
# 138 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findWorkspaceUp_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (start : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u52 = start in dtb_u_u52) else (let dtb_u_u61 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (if dtb_u_u61 then (let dtb_u_u69 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (match ((Frontend_dManifest.v_parseManifest (dir ^ "/vuna.toml")) dtb_u_u69) with
  | Base_dDiag.C_Check_OkC (dtb_u_u70) -> (if (dtb_u_u70).Frontend_dManifest.f_Manifest_manifestIsWorkspace then (let dtb_u_u72 = dir in dtb_u_u72) else ((Obj.magic ((((v_workspaceUp nFs) fuel) dir) start)) _u_ueffTok))
  | Base_dDiag.C_Check_ErrC (dtb_u_u74) -> ((Obj.magic ((((v_workspaceUp nFs) fuel) dir) start)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_workspaceUp nFs) fuel) dir) start)) _u_ueffTok)))))
# 154 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_workspaceUp_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (start : string) _u_ueffTok -> (let dtb_u_u81 = (Base_dStore.v_storeParentPathOf dir) in (if (dtb_u_u81 = dir) then (let dtb_u_u83 = start in dtb_u_u83) else ((Obj.magic ((((v_findWorkspaceUp nFs) (fuel - 1)) dtb_u_u81) start)) _u_ueffTok))))

# 132 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootAbsEff = (fun (nFs : string) (start : string) -> (let base = (Base_dSource.v_normalizePath start) in ((((v_findWorkspaceUp nFs) ((2 * (String.length base)) + 4)) base) base)))

# 132 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootAbsEff_u_udirect = (fun (nFs : string) (start : string) _u_ueffTok -> (let dtb_u_u89 = (Base_dSource.v_normalizePath start) in ((Obj.magic ((((v_findWorkspaceUp nFs) ((2 * (String.length dtb_u_u89)) + 4)) dtb_u_u89) dtb_u_u89)) _u_ueffTok)))

# 126 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootEff = (fun (dtb_u_u90 : string) (dtb_u_u91 : string) (dtb_u_u95 : string) -> (Obj.repr ((fun (dtb_u_u100 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u103 = (((v_absolutePath_u_udirect dtb_u_u91) dtb_u_u95) dtb_u_u100) in ((Obj.magic ((v_projectRootAbsEff dtb_u_u90) dtb_u_u103)) dtb_u_u100))))))

# 126 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootEff_u_udirect = (fun (nFs : string) (nEnv : string) (start : string) _u_ueffTok -> (let dtb_u_u103 = (((v_absolutePath_u_udirect nEnv) start) _u_ueffTok) in ((Obj.magic ((v_projectRootAbsEff nFs) dtb_u_u103)) _u_ueffTok)))

# 161 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_pkgStoreRootOf = (fun (projectRoot : string) -> (projectRoot ^ "/.vuna/packages"))

# 166 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadManifestAt = (fun (dtb_u_u105 : string) (dtb_u_u108 : string) -> (Obj.repr ((fun (dtb_u_u113 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u116 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u105) dtb_u_u108) dtb_u_u113) in (if dtb_u_u116 then (let dtb_u_u124 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u105) dtb_u_u108) dtb_u_u113) in (let dtb_u_u126 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u108) dtb_u_u124) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u128) -> (Base_dDiag.C_Check_ErrC (dtb_u_u128))
  | Base_dDiag.C_Check_OkC (dtb_u_u129) -> (match (Frontend_dManifest.v_validateManifest dtb_u_u129) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u130) -> (Base_dDiag.C_Check_ErrC (dtb_u_u130))
  | Base_dDiag.C_Check_OkC (dtb_u_u131) -> (Base_dDiag.C_Check_OkC (dtb_u_u131))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u126)) else (let dtb_u_u133 = (((Base_dDiagnostics_dPkg.v_pkgPath1 dtb_u_u108) (Base_dDiagnostics_dPkg.C_PkgErr_MissingManifest ((Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir dtb_u_u108))))) (Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir dtb_u_u108))) in dtb_u_u133)))))))

# 166 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadManifestAt_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u116 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u116 then (let dtb_u_u124 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u126 = (match ((Frontend_dManifest.v_parseManifest path) dtb_u_u124) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u128) -> (Base_dDiag.C_Check_ErrC (dtb_u_u128))
  | Base_dDiag.C_Check_OkC (dtb_u_u129) -> (match (Frontend_dManifest.v_validateManifest dtb_u_u129) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u130) -> (Base_dDiag.C_Check_ErrC (dtb_u_u130))
  | Base_dDiag.C_Check_OkC (dtb_u_u131) -> (Base_dDiag.C_Check_OkC (dtb_u_u131))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u126)) else (let dtb_u_u133 = (((Base_dDiagnostics_dPkg.v_pkgPath1 path) (Base_dDiagnostics_dPkg.C_PkgErr_MissingManifest ((Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir path))))) (Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir path))) in dtb_u_u133))))

# 184 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_manifestNameString = (fun (manifest : Frontend_dManifest.t_Manifest) -> (match (manifest).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> dtb__29
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_memStackDir = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (if (((B_dTrait_dEq.v__x61__x61_ _uctx0) (B_dData_dPair.v_firstOf dtb__30)) mc0) then true else (((v_memStackDir _uctx0) mc0) dtb__31))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_cyclePrefix = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (if (((B_dTrait_dEq.v__x61__x61_ _uctx0) (B_dData_dPair.v_firstOf dtb__32)) mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__32, B_dData_dList.C_List_Nil)))) else (match (((v_cyclePrefix _uctx0) mc0) dtb__33) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__34))))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_cycleMessage = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> (match (((v_cyclePrefix B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) mc0) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ("pkg: dependency cycle at " ^ mc0)
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> ("pkg: dependency cycle: " ^ (Base_dSource.v_joinArrows ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_secondOf) (B_dData_dList.v_reverse dtb__36))) (B_dData_dList.C_List__x58__x58_ (dtb__35, B_dData_dList.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ("pkg: dependency cycle at " ^ mc0)
  | _ -> failwith "DT: impossible branch"
))

# 214 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_dependencyNameOk = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (((B_dTrait_dEq.v__x61__x61_ _uctx0) dtb__37) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 218 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_mismatchMessage = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> (String.concat "" ["pkg: dependency "; dtb__38; " expects package name "; dtb__38; " but found "; mc1])
  | B_dData_dMaybe.C_Maybe_Nothing -> "pkg: package name mismatch"
  | _ -> failwith "DT: impossible branch"
))

# 265 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originRecordPath = (fun (dir : string) -> (dir ^ "/.origin"))

# 272 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_keepOriginLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> (let t = (B_dData_dString.v_trim dtb__39) in (if (t = "") then (v_keepOriginLines dtb__40) else (B_dData_dList.C_List__x58__x58_ (t, (v_keepOriginLines dtb__40)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originLines = (fun (originText : string) -> (v_keepOriginLines ((B_dData_dString.v_split "\n") originText)))

# 279 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_originHas = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__41, dtb__42) -> (if (dtb__41 = mc0) then true else ((v_originHas mc0) dtb__42))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originDetail = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (String.concat "" ["declared "; mc0; ", store recorded no source"])
  | _ -> (String.concat "" ["declared "; mc0; ", store recorded "; ((B_dData_dString.v_join ", ") mc1)])
))

# 288 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originRecorded = (fun (dep : Frontend_dManifest.t_Dependency) (originText : string) -> ((v_originHas (Frontend_dManifest.v_depSourceText (Frontend_dManifest.v_depSourceOf dep))) (v_originLines originText)))

# 293 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_provenanceDiagnostic = (fun (dep : Frontend_dManifest.t_Dependency) (originText : string) -> (let declared = (Frontend_dManifest.v_depSourceText (Frontend_dManifest.v_depSourceOf dep)) in (let detail = ((v_originDetail declared) (v_originLines originText)) in ((Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsPackageGraph) ((Base_dDiagnostics_dPkg.v_pkgMsg (Base_dDiagnostics_dPkg.C_PkgErr_ProvenanceMismatch ((Frontend_dManifest.v_depAliasOf dep), detail))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (B_dData_dVec.C_Vec__x58__x58_ (detail, B_dData_dVec.C_Vec_Nil)))))))))

# 306 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyProvenanceEff = (fun (dtb_u_u183 : string) (dtb_u_u186 : Frontend_dManifest.t_Dependency) (dtb_u_u187 : string) -> (let dtb_u_u188 = (v_originRecordPath dtb_u_u187) in (Obj.repr ((fun (dtb_u_u193 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u196 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u183) dtb_u_u188) dtb_u_u193) in (if dtb_u_u196 then (let dtb_u_u204 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u183) dtb_u_u188) dtb_u_u193) in (if ((v_originRecorded dtb_u_u186) dtb_u_u204) then (let dtb_u_u206 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u206) else (let dtb_u_u209 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dtb_u_u186) dtb_u_u204))) in dtb_u_u209))) else (let dtb_u_u212 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dtb_u_u186) ""))) in dtb_u_u212))))))))

# 306 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyProvenanceEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) _u_ueffTok -> (let dtb_u_u188 = (v_originRecordPath dir) in (let dtb_u_u196 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u188) _u_ueffTok) in (if dtb_u_u196 then (let dtb_u_u204 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u188) _u_ueffTok) in (if ((v_originRecorded dep) dtb_u_u204) then (let dtb_u_u206 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u206) else (let dtb_u_u209 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dep) dtb_u_u204))) in dtb_u_u209))) else (let dtb_u_u212 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dep) ""))) in dtb_u_u212)))))

# 320 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyIdentityEff = (fun (dtb_u_u214 : string) (dtb_u_u217 : Frontend_dManifest.t_Dependency) (dtb_u_u218 : string) (dtb_u_u219 : Frontend_dManifest.t_Manifest) -> (match (Frontend_dManifest.v_depIdentityOf dtb_u_u217) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u221 = (Base_dDiag.C_Check_OkC (0)) in (Obj.repr ((fun (dtb_u_u222 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u221))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u223) -> (Obj.repr ((fun (dtb_u_u228 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u231 = ((((Frontend_dPackages_dSource.v_packageSourceEff_u_udirect dtb_u_u214) dtb_u_u218) dtb_u_u219) dtb_u_u228) in (match dtb_u_u231 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u232) -> (let dtb_u_u234 = (Base_dDiag.C_Check_ErrC (dtb_u_u232)) in dtb_u_u234)
  | Base_dDiag.C_Check_OkC (dtb_u_u236) -> (let dtb_u_u237 = (Frontend_dPackages_dSource.v_identityHashOf dtb_u_u236) in (if ((Frontend_dPackages_dSource.v_normalizeHash dtb_u_u223) = dtb_u_u237) then (let dtb_u_u239 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u239) else (let dtb_u_u241 = (String.concat "" ["declared "; dtb_u_u223; ", actual "; dtb_u_u237]) in (let dtb_u_u243 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_IdentityMismatch ((Frontend_dManifest.v_depAliasOf dtb_u_u217), dtb_u_u241))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dtb_u_u217), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u241, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u243))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 320 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyIdentityEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) (manifest : Frontend_dManifest.t_Manifest) _u_ueffTok -> (match (Frontend_dManifest.v_depIdentityOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u221 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u221)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u223) -> (let dtb_u_u231 = ((((Frontend_dPackages_dSource.v_packageSourceEff_u_udirect nFs) dir) manifest) _u_ueffTok) in (match dtb_u_u231 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u232) -> (let dtb_u_u234 = (Base_dDiag.C_Check_ErrC (dtb_u_u232)) in dtb_u_u234)
  | Base_dDiag.C_Check_OkC (dtb_u_u236) -> (let dtb_u_u237 = (Frontend_dPackages_dSource.v_identityHashOf dtb_u_u236) in (if ((Frontend_dPackages_dSource.v_normalizeHash dtb_u_u223) = dtb_u_u237) then (let dtb_u_u239 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u239) else (let dtb_u_u241 = (String.concat "" ["declared "; dtb_u_u223; ", actual "; dtb_u_u237]) in (let dtb_u_u243 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_IdentityMismatch ((Frontend_dManifest.v_depAliasOf dep), dtb_u_u241))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u241, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u243))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 341 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyPathHashEff = (fun (dtb_u_u245 : string) (dtb_u_u248 : Frontend_dManifest.t_Dependency) (dtb_u_u249 : string) -> (match (Frontend_dManifest.v_depHashOf dtb_u_u248) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u251 = (Base_dDiag.C_Check_OkC (0)) in (Obj.repr ((fun (dtb_u_u252 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u251))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u253) -> (Obj.repr ((fun (dtb_u_u258 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u261 = (((Frontend_dPackages_dSource.v_packageFilesEff_u_udirect dtb_u_u245) dtb_u_u249) dtb_u_u258) in (match dtb_u_u261 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u262) -> (let dtb_u_u264 = (Base_dDiag.C_Check_ErrC (dtb_u_u262)) in dtb_u_u264)
  | Base_dDiag.C_Check_OkC (dtb_u_u266) -> (let dtb_u_u267 = (Frontend_dPackages_dSource.v_contentHashOf { Frontend_dCanonical_dPkg.f_PackageSource_psName = ""; Frontend_dCanonical_dPkg.f_PackageSource_psExports = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psDeps = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psFiles = dtb_u_u266 }) in (if ((Frontend_dPackages_dSource.v_verifyHash dtb_u_u253) dtb_u_u267) then (let dtb_u_u269 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u269) else (let dtb_u_u271 = (String.concat "" ["declared "; dtb_u_u253; ", actual "; dtb_u_u267]) in (let dtb_u_u273 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_HashMismatch ((Frontend_dManifest.v_depAliasOf dtb_u_u248), dtb_u_u271))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dtb_u_u248), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u271, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u273))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 341 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyPathHashEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) _u_ueffTok -> (match (Frontend_dManifest.v_depHashOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u251 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u251)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u253) -> (let dtb_u_u261 = (((Frontend_dPackages_dSource.v_packageFilesEff_u_udirect nFs) dir) _u_ueffTok) in (match dtb_u_u261 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u262) -> (let dtb_u_u264 = (Base_dDiag.C_Check_ErrC (dtb_u_u262)) in dtb_u_u264)
  | Base_dDiag.C_Check_OkC (dtb_u_u266) -> (let dtb_u_u267 = (Frontend_dPackages_dSource.v_contentHashOf { Frontend_dCanonical_dPkg.f_PackageSource_psName = ""; Frontend_dCanonical_dPkg.f_PackageSource_psExports = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psDeps = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psFiles = dtb_u_u266 }) in (if ((Frontend_dPackages_dSource.v_verifyHash dtb_u_u253) dtb_u_u267) then (let dtb_u_u269 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u269) else (let dtb_u_u271 = (String.concat "" ["declared "; dtb_u_u253; ", actual "; dtb_u_u267]) in (let dtb_u_u273 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_HashMismatch ((Frontend_dManifest.v_depAliasOf dep), dtb_u_u271))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u271, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u273))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 411 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_emptyPackageMemo = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)

# 414 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoLookup = (fun (dtb_u_u277 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u278 : string) -> (Obj.repr ((fun (dtb_u_u283 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u286 = ((B_dContainer_dMutRef.v_read_u_udirect dtb_u_u277) dtb_u_u283) in (let dtb_u_u288 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u278) dtb_u_u286) in dtb_u_u288))))))

# 414 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoLookup_u_udirect = (fun (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dir : string) _u_ueffTok -> (let dtb_u_u286 = ((B_dContainer_dMutRef.v_read_u_udirect memo) _u_ueffTok) in (let dtb_u_u288 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dir) dtb_u_u286) in dtb_u_u288)))

# 420 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoInsert = (fun (dtb_u_u292 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u293 : string) (dtb_u_u294 : t_Package) -> (Obj.repr ((fun (dtb_u_u299 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u302 = ((B_dContainer_dMutRef.v_read_u_udirect dtb_u_u292) dtb_u_u299) in ((Obj.magic ((B_dContainer_dMutRef.v_write dtb_u_u292) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u293) dtb_u_u294) dtb_u_u302))) dtb_u_u299))))))

# 420 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoInsert_u_udirect = (fun (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dir : string) (pkg : t_Package) _u_ueffTok -> (let dtb_u_u302 = ((B_dContainer_dMutRef.v_read_u_udirect memo) _u_ueffTok) in ((Obj.magic ((B_dContainer_dMutRef.v_write memo) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dir) pkg) dtb_u_u302))) _u_ueffTok)))

# 226 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_loadStoreDependency = (fun (dtb_u_u303 : string) (dtb_u_u304 : string) (dtb_u_u309 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u310 : string) (dtb_u_u311 : int) (dtb_u_u312 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u313 : Frontend_dManifest.t_Dependency) -> (match (Frontend_dManifest.v_depHashOf dtb_u_u313) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u315 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u313)))) (Frontend_dManifest.v_depAliasOf dtb_u_u313)) in (Obj.repr ((fun (dtb_u_u316 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u315))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u317) -> (let dtb_u_u318 = (Frontend_dPackages_dSource.v_normalizeHash dtb_u_u317) in (let dtb_u_u319 = (String.concat "" [dtb_u_u310; "/pkgs/"; dtb_u_u318]) in (Obj.repr ((fun (dtb_u_u324 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u327 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u303) (dtb_u_u319 ^ "/.complete")) dtb_u_u324) in (if dtb_u_u327 then (let dtb_u_u335 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u303) (dtb_u_u319 ^ "/.complete")) dtb_u_u324) in (if (dtb_u_u335 = dtb_u_u318) then (let dtb_u_u343 = ((((v_verifyProvenanceEff_u_udirect dtb_u_u303) dtb_u_u313) dtb_u_u319) dtb_u_u324) in (match dtb_u_u343 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u344) -> (let dtb_u_u346 = (Base_dDiag.C_Check_ErrC (dtb_u_u344)) in dtb_u_u346)
  | Base_dDiag.C_Check_OkC (dtb_u_u348) -> (let dtb_u_u356 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u303) dtb_u_u304) dtb_u_u309) dtb_u_u310) dtb_u_u311) dtb_u_u312) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dtb_u_u313)))) dtb_u_u319) dtb_u_u324) in (match dtb_u_u356 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u357) -> (let dtb_u_u359 = (Base_dDiag.C_Check_ErrC (dtb_u_u357)) in dtb_u_u359)
  | Base_dDiag.C_Check_OkC (dtb_u_u361) -> (let dtb_u_u369 = (((((v_verifyIdentityEff_u_udirect dtb_u_u303) dtb_u_u313) dtb_u_u319) (dtb_u_u361).f_Package_packageManifest) dtb_u_u324) in (match dtb_u_u369 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u370) -> (let dtb_u_u372 = (Base_dDiag.C_Check_ErrC (dtb_u_u370)) in dtb_u_u372)
  | Base_dDiag.C_Check_OkC (dtb_u_u374) -> (let dtb_u_u376 = (Base_dDiag.C_Check_OkC (dtb_u_u361)) in dtb_u_u376)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u379 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u313)))) (Frontend_dManifest.v_depAliasOf dtb_u_u313)) in dtb_u_u379))) else (let dtb_u_u382 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u313)))) (Frontend_dManifest.v_depAliasOf dtb_u_u313)) in dtb_u_u382))))))))
  | _ -> failwith "DT: impossible branch"
))
# 361 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadDependencyList = (fun (dtb_u_u384 : string) (dtb_u_u385 : string) (dtb_u_u390 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u391 : string) (dtb_u_u392 : int) (dtb_u_u393 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u394 : string) (dtb_u_u395 : Frontend_dManifest.t_Dependency B_dData_dList.t_List) -> (if (dtb_u_u392 <= 0) then (let dtb_u_u397 = (Base_dDiag.v_icFuel "pkg") in (Obj.repr ((fun (dtb_u_u398 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u397)))) else (match dtb_u_u395 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u400 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u401 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u400))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u402, dtb_u_u403) -> (Obj.repr ((fun (dtb_u_u408 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u411 = (((((((((v_loadOneDependency_u_udirect dtb_u_u384) dtb_u_u385) dtb_u_u390) dtb_u_u391) (dtb_u_u392 - 1)) dtb_u_u393) dtb_u_u394) dtb_u_u402) dtb_u_u408) in (match dtb_u_u411 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u412) -> (let dtb_u_u414 = (Base_dDiag.C_Check_ErrC (dtb_u_u412)) in dtb_u_u414)
  | Base_dDiag.C_Check_OkC (dtb_u_u416) -> (let dtb_u_u424 = (((((((((v_loadDependencyList_u_udirect dtb_u_u384) dtb_u_u385) dtb_u_u390) dtb_u_u391) (dtb_u_u392 - 1)) dtb_u_u393) dtb_u_u394) dtb_u_u403) dtb_u_u408) in (let dtb_u_u426 = (match dtb_u_u424 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u428) -> (Base_dDiag.C_Check_ErrC (dtb_u_u428))
  | Base_dDiag.C_Check_OkC (dtb_u_u429) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u416, dtb_u_u429))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u426))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 383 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadOneDependency = (fun (dtb_u_u430 : string) (dtb_u_u431 : string) (dtb_u_u436 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u437 : string) (dtb_u_u438 : int) (dtb_u_u439 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u440 : string) (dtb_u_u441 : Frontend_dManifest.t_Dependency) -> (match (Frontend_dManifest.v_depSourceOf dtb_u_u441) with
  | Frontend_dManifest.C_DependencySource_DepPath (dtb_u_u442) -> (let dtb_u_u443 = ((Base_dSource.v_joinPath dtb_u_u440) dtb_u_u442) in (Obj.repr ((fun (dtb_u_u448 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u451 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u430) dtb_u_u431) dtb_u_u436) dtb_u_u437) dtb_u_u438) dtb_u_u439) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dtb_u_u441)))) dtb_u_u443) dtb_u_u448) in (match dtb_u_u451 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u452) -> (let dtb_u_u454 = (Base_dDiag.C_Check_ErrC (dtb_u_u452)) in dtb_u_u454)
  | Base_dDiag.C_Check_OkC (dtb_u_u456) -> (let dtb_u_u464 = ((((v_verifyPathHashEff_u_udirect dtb_u_u430) dtb_u_u441) dtb_u_u443) dtb_u_u448) in (match dtb_u_u464 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u465) -> (let dtb_u_u467 = (Base_dDiag.C_Check_ErrC (dtb_u_u465)) in dtb_u_u467)
  | Base_dDiag.C_Check_OkC (dtb_u_u469) -> (let dtb_u_u477 = (((((v_verifyIdentityEff_u_udirect dtb_u_u430) dtb_u_u441) dtb_u_u443) (dtb_u_u456).f_Package_packageManifest) dtb_u_u448) in (match dtb_u_u477 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u478) -> (let dtb_u_u480 = (Base_dDiag.C_Check_ErrC (dtb_u_u478)) in dtb_u_u480)
  | Base_dDiag.C_Check_OkC (dtb_u_u482) -> (let dtb_u_u484 = (Base_dDiag.C_Check_OkC (dtb_u_u456)) in dtb_u_u484)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | Frontend_dManifest.C_DependencySource_DepGit (dtb_u_u486, dtb_u_u487) -> (((((((v_loadStoreDependency dtb_u_u430) dtb_u_u431) dtb_u_u436) dtb_u_u437) dtb_u_u438) dtb_u_u439) dtb_u_u441)
  | Frontend_dManifest.C_DependencySource_DepUrl (dtb_u_u488) -> (((((((v_loadStoreDependency dtb_u_u430) dtb_u_u431) dtb_u_u436) dtb_u_u437) dtb_u_u438) dtb_u_u439) dtb_u_u441)
  | _ -> failwith "DT: impossible branch"
))
# 426 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadPackageWalk = (fun (dtb_u_u489 : string) (dtb_u_u490 : string) (dtb_u_u495 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u496 : string) (dtb_u_u497 : int) (dtb_u_u498 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u499 : string B_dData_dMaybe.t_Maybe) (dtb_u_u500 : string) -> (if (dtb_u_u497 <= 0) then (let dtb_u_u502 = (Base_dDiag.v_icFuel "pkg") in (Obj.repr ((fun (dtb_u_u503 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u502)))) else (let dtb_u_u504 = (Base_dSource.v_normalizePath dtb_u_u500) in (if (((v_memStackDir B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u504) dtb_u_u498) then (let dtb_u_u506 = (Base_dDiagnostics_dPkg.v_pkgInvalid (((v_cycleMessage dtb_u_u504) dtb_u_u499) dtb_u_u498)) in (Obj.repr ((fun (dtb_u_u507 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u506)))) else (Obj.repr ((fun (dtb_u_u512 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u515 = (((v_memoLookup_u_udirect dtb_u_u495) dtb_u_u504) dtb_u_u512) in (match dtb_u_u515 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u516) -> (if (((v_dependencyNameOk B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u499) (v_packageName dtb_u_u516)) then (let dtb_u_u518 = (Base_dDiag.C_Check_OkC (dtb_u_u516)) in dtb_u_u518) else (let dtb_u_u521 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage dtb_u_u499) (v_packageName dtb_u_u516))) in dtb_u_u521))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u530 = (((v_loadManifestAt_u_udirect dtb_u_u489) (dtb_u_u504 ^ "/vuna.toml")) dtb_u_u512) in (match dtb_u_u530 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u531) -> (let dtb_u_u533 = (Base_dDiag.C_Check_ErrC (dtb_u_u531)) in dtb_u_u533)
  | Base_dDiag.C_Check_OkC (dtb_u_u535) -> (match (dtb_u_u535).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u537 = ((Base_dDiagnostics_dPkg.v_pkgPath0 (dtb_u_u535).Frontend_dManifest.f_Manifest_manifestPath) Base_dDiagnostics_dPkg.C_PkgErr_NotPackage) in dtb_u_u537)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u539) -> (let dtb_u_u540 = (v_manifestNameString dtb_u_u535) in (if (((v_dependencyNameOk B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u499) dtb_u_u540) then (let dtb_u_u548 = (((((((((v_loadDependencyList_u_udirect dtb_u_u489) dtb_u_u490) dtb_u_u495) dtb_u_u496) (dtb_u_u497 - 1)) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u504; B_dData_dPair.f_Pair_second = dtb_u_u540 }, dtb_u_u498))) dtb_u_u504) (dtb_u_u535).Frontend_dManifest.f_Manifest_manifestDependencies) dtb_u_u512) in (match dtb_u_u548 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u549) -> (let dtb_u_u551 = (Base_dDiag.C_Check_ErrC (dtb_u_u549)) in dtb_u_u551)
  | Base_dDiag.C_Check_OkC (dtb_u_u553) -> (let dtb_u_u554 = { f_Package_packageManifest = dtb_u_u535; f_Package_packageDependencies = dtb_u_u553; f_Package_packageDir = dtb_u_u504 } in (let dtb_u_u562 = ((((v_memoInsert_u_udirect dtb_u_u495) dtb_u_u504) dtb_u_u554) dtb_u_u512) in (let dtb_u_u564 = (Base_dDiag.C_Check_OkC (dtb_u_u554)) in dtb_u_u564)))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u567 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage dtb_u_u499) dtb_u_u540)) in dtb_u_u567)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 226 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadStoreDependency_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dep : Frontend_dManifest.t_Dependency) _u_ueffTok -> (match (Frontend_dManifest.v_depHashOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u315 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u315)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u317) -> (let dtb_u_u318 = (Frontend_dPackages_dSource.v_normalizeHash dtb_u_u317) in (let dtb_u_u319 = (String.concat "" [storeRoot; "/pkgs/"; dtb_u_u318]) in (let dtb_u_u327 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dtb_u_u319 ^ "/.complete")) _u_ueffTok) in (if dtb_u_u327 then (let dtb_u_u335 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (dtb_u_u319 ^ "/.complete")) _u_ueffTok) in (if (dtb_u_u335 = dtb_u_u318) then (let dtb_u_u343 = ((((v_verifyProvenanceEff_u_udirect nFs) dep) dtb_u_u319) _u_ueffTok) in (match dtb_u_u343 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u344) -> (let dtb_u_u346 = (Base_dDiag.C_Check_ErrC (dtb_u_u344)) in dtb_u_u346)
  | Base_dDiag.C_Check_OkC (dtb_u_u348) -> (let dtb_u_u356 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) memo) storeRoot) fuel) stack) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dep)))) dtb_u_u319) _u_ueffTok) in (match dtb_u_u356 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u357) -> (let dtb_u_u359 = (Base_dDiag.C_Check_ErrC (dtb_u_u357)) in dtb_u_u359)
  | Base_dDiag.C_Check_OkC (dtb_u_u361) -> (let dtb_u_u369 = (((((v_verifyIdentityEff_u_udirect nFs) dep) dtb_u_u319) (dtb_u_u361).f_Package_packageManifest) _u_ueffTok) in (match dtb_u_u369 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u370) -> (let dtb_u_u372 = (Base_dDiag.C_Check_ErrC (dtb_u_u370)) in dtb_u_u372)
  | Base_dDiag.C_Check_OkC (dtb_u_u374) -> (let dtb_u_u376 = (Base_dDiag.C_Check_OkC (dtb_u_u361)) in dtb_u_u376)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u379 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u379))) else (let dtb_u_u382 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u382)))))
  | _ -> failwith "DT: impossible branch"
))
# 361 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadDependencyList_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (baseDir : string) (deps : Frontend_dManifest.t_Dependency B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u397 = (Base_dDiag.v_icFuel "pkg") in dtb_u_u397) else (match deps with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u400 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u400)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u402, dtb_u_u403) -> (let dtb_u_u411 = (((((((((v_loadOneDependency_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) stack) baseDir) dtb_u_u402) _u_ueffTok) in (match dtb_u_u411 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u412) -> (let dtb_u_u414 = (Base_dDiag.C_Check_ErrC (dtb_u_u412)) in dtb_u_u414)
  | Base_dDiag.C_Check_OkC (dtb_u_u416) -> (let dtb_u_u424 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) stack) baseDir) dtb_u_u403) _u_ueffTok) in (let dtb_u_u426 = (match dtb_u_u424 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u428) -> (Base_dDiag.C_Check_ErrC (dtb_u_u428))
  | Base_dDiag.C_Check_OkC (dtb_u_u429) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u416, dtb_u_u429))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u426))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 383 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadOneDependency_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (baseDir : string) (dep : Frontend_dManifest.t_Dependency) _u_ueffTok -> (match (Frontend_dManifest.v_depSourceOf dep) with
  | Frontend_dManifest.C_DependencySource_DepPath (dtb_u_u442) -> (let dtb_u_u443 = ((Base_dSource.v_joinPath baseDir) dtb_u_u442) in (let dtb_u_u451 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) memo) storeRoot) fuel) stack) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dep)))) dtb_u_u443) _u_ueffTok) in (match dtb_u_u451 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u452) -> (let dtb_u_u454 = (Base_dDiag.C_Check_ErrC (dtb_u_u452)) in dtb_u_u454)
  | Base_dDiag.C_Check_OkC (dtb_u_u456) -> (let dtb_u_u464 = ((((v_verifyPathHashEff_u_udirect nFs) dep) dtb_u_u443) _u_ueffTok) in (match dtb_u_u464 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u465) -> (let dtb_u_u467 = (Base_dDiag.C_Check_ErrC (dtb_u_u465)) in dtb_u_u467)
  | Base_dDiag.C_Check_OkC (dtb_u_u469) -> (let dtb_u_u477 = (((((v_verifyIdentityEff_u_udirect nFs) dep) dtb_u_u443) (dtb_u_u456).f_Package_packageManifest) _u_ueffTok) in (match dtb_u_u477 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u478) -> (let dtb_u_u480 = (Base_dDiag.C_Check_ErrC (dtb_u_u478)) in dtb_u_u480)
  | Base_dDiag.C_Check_OkC (dtb_u_u482) -> (let dtb_u_u484 = (Base_dDiag.C_Check_OkC (dtb_u_u456)) in dtb_u_u484)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dManifest.C_DependencySource_DepGit (dtb_u_u486, dtb_u_u487) -> ((Obj.magic (((((((v_loadStoreDependency nFs) nEnv) memo) storeRoot) fuel) stack) dep)) _u_ueffTok)
  | Frontend_dManifest.C_DependencySource_DepUrl (dtb_u_u488) -> ((Obj.magic (((((((v_loadStoreDependency nFs) nEnv) memo) storeRoot) fuel) stack) dep)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
# 426 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadPackageWalk_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (depName : string B_dData_dMaybe.t_Maybe) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u502 = (Base_dDiag.v_icFuel "pkg") in dtb_u_u502) else (let dtb_u_u504 = (Base_dSource.v_normalizePath dir) in (if (((v_memStackDir B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u504) stack) then (let dtb_u_u506 = (Base_dDiagnostics_dPkg.v_pkgInvalid (((v_cycleMessage dtb_u_u504) depName) stack)) in dtb_u_u506) else (let dtb_u_u515 = (((v_memoLookup_u_udirect memo) dtb_u_u504) _u_ueffTok) in (match dtb_u_u515 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u516) -> (if (((v_dependencyNameOk B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) depName) (v_packageName dtb_u_u516)) then (let dtb_u_u518 = (Base_dDiag.C_Check_OkC (dtb_u_u516)) in dtb_u_u518) else (let dtb_u_u521 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage depName) (v_packageName dtb_u_u516))) in dtb_u_u521))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u530 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u504 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u530 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u531) -> (let dtb_u_u533 = (Base_dDiag.C_Check_ErrC (dtb_u_u531)) in dtb_u_u533)
  | Base_dDiag.C_Check_OkC (dtb_u_u535) -> (match (dtb_u_u535).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u537 = ((Base_dDiagnostics_dPkg.v_pkgPath0 (dtb_u_u535).Frontend_dManifest.f_Manifest_manifestPath) Base_dDiagnostics_dPkg.C_PkgErr_NotPackage) in dtb_u_u537)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u539) -> (let dtb_u_u540 = (v_manifestNameString dtb_u_u535) in (if (((v_dependencyNameOk B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) depName) dtb_u_u540) then (let dtb_u_u548 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u504; B_dData_dPair.f_Pair_second = dtb_u_u540 }, stack))) dtb_u_u504) (dtb_u_u535).Frontend_dManifest.f_Manifest_manifestDependencies) _u_ueffTok) in (match dtb_u_u548 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u549) -> (let dtb_u_u551 = (Base_dDiag.C_Check_ErrC (dtb_u_u549)) in dtb_u_u551)
  | Base_dDiag.C_Check_OkC (dtb_u_u553) -> (let dtb_u_u554 = { f_Package_packageManifest = dtb_u_u535; f_Package_packageDependencies = dtb_u_u553; f_Package_packageDir = dtb_u_u504 } in (let dtb_u_u562 = ((((v_memoInsert_u_udirect memo) dtb_u_u504) dtb_u_u554) _u_ueffTok) in (let dtb_u_u564 = (Base_dDiag.C_Check_OkC (dtb_u_u554)) in dtb_u_u564)))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u567 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage depName) dtb_u_u540)) in dtb_u_u567)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 479 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_lookupPackageDir = (fun (mc0 : string) (mc1 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
  | { B_dData_dPair.f_Pair_first = dtb__120; B_dData_dPair.f_Pair_second = dtb__121 } -> (if (dtb__120 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__121)) else ((v_lookupPackageDir mc0) dtb__119))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 484 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_checkUniqueNamesGo = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__122, dtb__123) -> (match dtb__122 with
  | { B_dData_dPair.f_Pair_first = dtb__124; B_dData_dPair.f_Pair_second = dtb__125 } -> (match ((v_lookupPackageDir dtb__124) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkUniqueNamesGo (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__124; B_dData_dPair.f_Pair_second = dtb__125 }, mc0))) dtb__123)
  | B_dData_dMaybe.C_Maybe_Just (dtb__126) -> (if (dtb__126 = dtb__125) then ((v_checkUniqueNamesGo mc0) dtb__123) else ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_DuplicatePackageName (dtb__124, dtb__126, dtb__125))) (B_dData_dVec.C_Vec__x58__x58_ (dtb__124, (B_dData_dVec.C_Vec__x58__x58_ (dtb__126, (B_dData_dVec.C_Vec__x58__x58_ (dtb__125, B_dData_dVec.C_Vec_Nil))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 506 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_pkgFuelBound = 1048576

# 554 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceRootOf = (fun (workspace : t_Workspace) -> (workspace).f_Workspace_workspaceRoot)

# 557 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceMembersOf = (fun (workspace : t_Workspace) -> (workspace).f_Workspace_workspaceMembers)

# 561 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceAllPackages = (fun (workspace : t_Workspace) -> (match (workspace).f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Nothing -> (workspace).f_Workspace_workspaceMembers
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (B_dData_dList.C_List__x58__x58_ (dtb__127, (workspace).f_Workspace_workspaceMembers))
  | _ -> failwith "DT: impossible branch"
))

# 687 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_findManifestUpMaybe = (fun (dtb_u_u586 : string) (dtb_u_u589 : int) (dtb_u_u590 : string) -> (if (dtb_u_u589 <= 0) then (let dtb_u_u592 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u593 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u592)))) else (Obj.repr ((fun (dtb_u_u598 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u601 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u586) (dtb_u_u590 ^ "/vuna.toml")) dtb_u_u598) in (if dtb_u_u601 then (let dtb_u_u603 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u590)) in dtb_u_u603) else ((Obj.magic ((((v_findManifestUpMaybeStep dtb_u_u586) (dtb_u_u589 - 1)) dtb_u_u590) (Frontend_dManifest.v_manifestDir dtb_u_u590))) dtb_u_u598))))))))
# 696 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybeStep = (fun (dtb_u_u605 : string) (dtb_u_u608 : int) (dtb_u_u609 : string) (dtb_u_u610 : string) -> (if (dtb_u_u608 <= 0) then (let dtb_u_u612 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u613 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u612)))) else (if (dtb_u_u610 = dtb_u_u609) then (let dtb_u_u615 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u616 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u615)))) else (((v_findManifestUpMaybe dtb_u_u605) (dtb_u_u608 - 1)) dtb_u_u610))))
# 687 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybe_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u592 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u592) else (let dtb_u_u601 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (if dtb_u_u601 then (let dtb_u_u603 = (B_dData_dMaybe.C_Maybe_Just (dir)) in dtb_u_u603) else ((Obj.magic ((((v_findManifestUpMaybeStep nFs) (fuel - 1)) dir) (Frontend_dManifest.v_manifestDir dir))) _u_ueffTok)))))
# 696 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybeStep_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (parent : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u612 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u612) else (if (parent = dir) then (let dtb_u_u615 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u615) else ((Obj.magic (((v_findManifestUpMaybe nFs) (fuel - 1)) parent)) _u_ueffTok))))

# 707 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDirMaybe = (fun (nFs : string) (startDir : string) -> (let start = (Base_dSource.v_normalizePath startDir) in (((v_findManifestUpMaybe nFs) ((2 * (String.length start)) + 4)) start)))

# 707 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDirMaybe_u_udirect = (fun (nFs : string) (startDir : string) _u_ueffTok -> (let dtb_u_u621 = (Base_dSource.v_normalizePath startDir) in ((Obj.magic (((v_findManifestUpMaybe nFs) ((2 * (String.length dtb_u_u621)) + 4)) dtb_u_u621)) _u_ueffTok)))

# 715 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDir = (fun (dtb_u_u622 : string) (dtb_u_u625 : string) -> (Obj.repr ((fun (dtb_u_u630 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u633 = (((v_findManifestDirMaybe_u_udirect dtb_u_u622) dtb_u_u625) dtb_u_u630) in (let dtb_u_u635 = (match dtb_u_u633 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u637) -> (Base_dDiag.C_Check_OkC (dtb_u_u637))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_NoManifestUpward ((Base_dSource.v_normalizePath dtb_u_u625)))) (B_dData_dVec.C_Vec__x58__x58_ ((Base_dSource.v_normalizePath dtb_u_u625), B_dData_dVec.C_Vec_Nil)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u635))))))

# 715 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDir_u_udirect = (fun (nFs : string) (startDir : string) _u_ueffTok -> (let dtb_u_u633 = (((v_findManifestDirMaybe_u_udirect nFs) startDir) _u_ueffTok) in (let dtb_u_u635 = (match dtb_u_u633 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u637) -> (Base_dDiag.C_Check_OkC (dtb_u_u637))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_NoManifestUpward ((Base_dSource.v_normalizePath startDir)))) (B_dData_dVec.C_Vec__x58__x58_ ((Base_dSource.v_normalizePath startDir), B_dData_dVec.C_Vec_Nil)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u635)))

# 729 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_hasManifest = (fun (nFs : string) (dir : string) -> ((B_dEffect_dFs.v_fsFileExists nFs) (dir ^ "/vuna.toml")))

# 729 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_hasManifest_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> ((Obj.magic ((B_dEffect_dFs.v_fsFileExists nFs) (dir ^ "/vuna.toml"))) _u_ueffTok))

# 732 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseCandidates = (fun (exeDir : string) -> (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "base"), (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "../base"), (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "../../base"), (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "../../../base"), B_dData_dList.C_List_Nil)))))))))

# 741 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseNotFound = (fun (tried : string B_dData_dList.t_List) -> ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_MissingBase ((v_joinPathsText tried)))) (v_joinPathsText tried)))

# 744 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_firstExistingBase = (fun (dtb_u_u645 : string) (dtb_u_u648 : string B_dData_dList.t_List) (dtb_u_u649 : string B_dData_dList.t_List) -> (match dtb_u_u649 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u650, dtb_u_u651) -> (Obj.repr ((fun (dtb_u_u656 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u659 = (((v_hasManifest_u_udirect dtb_u_u645) dtb_u_u650) dtb_u_u656) in (if dtb_u_u659 then (let dtb_u_u661 = (Base_dDiag.C_Check_OkC (dtb_u_u650)) in dtb_u_u661) else ((Obj.magic (((v_firstExistingBase dtb_u_u645) dtb_u_u648) dtb_u_u651)) dtb_u_u656))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u664 = (v_baseNotFound dtb_u_u648) in (Obj.repr ((fun (dtb_u_u665 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u664))))
  | _ -> failwith "DT: impossible branch"
))
# 744 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_firstExistingBase_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u650, dtb_u_u651) -> (let dtb_u_u659 = (((v_hasManifest_u_udirect nFs) dtb_u_u650) _u_ueffTok) in (if dtb_u_u659 then (let dtb_u_u661 = (Base_dDiag.C_Check_OkC (dtb_u_u650)) in dtb_u_u661) else ((Obj.magic (((v_firstExistingBase nFs) mc0) dtb_u_u651)) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u664 = (v_baseNotFound mc0) in dtb_u_u664)
  | _ -> failwith "DT: impossible branch"
))

# 753 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_locateBase = (fun (dtb_u_u666 : string) (dtb_u_u667 : string) (dtb_u_u671 : B_dData_dUnit.t_Unit) -> (Obj.repr ((fun (dtb_u_u676 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u679 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u667) "VUNA_BASE") dtb_u_u676) in (if (dtb_u_u679 = "") then (let dtb_u_u687 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u667) dtb_u_u676) in (let dtb_u_u695 = (((v_absolutePath_u_udirect dtb_u_u667) dtb_u_u687) dtb_u_u676) in (let dtb_u_u696 = (v_baseCandidates (Frontend_dManifest.v_manifestDir dtb_u_u695)) in ((Obj.magic (((v_firstExistingBase dtb_u_u666) dtb_u_u696) dtb_u_u696)) dtb_u_u676)))) else (let dtb_u_u704 = (((v_absolutePath_u_udirect dtb_u_u667) dtb_u_u679) dtb_u_u676) in (let dtb_u_u712 = (((v_hasManifest_u_udirect dtb_u_u666) dtb_u_u704) dtb_u_u676) in (if dtb_u_u712 then (let dtb_u_u714 = (Base_dDiag.C_Check_OkC (dtb_u_u704)) in dtb_u_u714) else (let dtb_u_u717 = (v_baseNotFound (B_dData_dList.C_List__x58__x58_ (dtb_u_u704, B_dData_dList.C_List_Nil))) in dtb_u_u717))))))))))

# 753 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_locateBase_u_udirect = (fun (nFs : string) (nEnv : string) (_u : B_dData_dUnit.t_Unit) _u_ueffTok -> (let dtb_u_u679 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_BASE") _u_ueffTok) in (if (dtb_u_u679 = "") then (let dtb_u_u687 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u695 = (((v_absolutePath_u_udirect nEnv) dtb_u_u687) _u_ueffTok) in (let dtb_u_u696 = (v_baseCandidates (Frontend_dManifest.v_manifestDir dtb_u_u695)) in ((Obj.magic (((v_firstExistingBase nFs) dtb_u_u696) dtb_u_u696)) _u_ueffTok)))) else (let dtb_u_u704 = (((v_absolutePath_u_udirect nEnv) dtb_u_u679) _u_ueffTok) in (let dtb_u_u712 = (((v_hasManifest_u_udirect nFs) dtb_u_u704) _u_ueffTok) in (if dtb_u_u712 then (let dtb_u_u714 = (Base_dDiag.C_Check_OkC (dtb_u_u704)) in dtb_u_u714) else (let dtb_u_u717 = (v_baseNotFound (B_dData_dList.C_List__x58__x58_ (dtb_u_u704, B_dData_dList.C_List_Nil))) in dtb_u_u717)))))))

# 41 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootDir = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__147; f_Root_rootPkgDir = dtb__148; f_Root_rootName = dtb__149; f_Root_rootExports = dtb__150; f_Root_rootLayerRules = dtb__151; f_Root_rootImplicitPrelude = dtb__152 } -> dtb__147
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootPkgDir = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__153; f_Root_rootPkgDir = dtb__154; f_Root_rootName = dtb__155; f_Root_rootExports = dtb__156; f_Root_rootLayerRules = dtb__157; f_Root_rootImplicitPrelude = dtb__158 } -> dtb__154
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootName = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__159; f_Root_rootPkgDir = dtb__160; f_Root_rootName = dtb__161; f_Root_rootExports = dtb__162; f_Root_rootLayerRules = dtb__163; f_Root_rootImplicitPrelude = dtb__164 } -> dtb__161
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootPackage = (fun (root : t_Root) -> (v_rootName root))

# 44 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootExports = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__165; f_Root_rootPkgDir = dtb__166; f_Root_rootName = dtb__167; f_Root_rootExports = dtb__168; f_Root_rootLayerRules = dtb__169; f_Root_rootImplicitPrelude = dtb__170 } -> dtb__168
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootLayerRules = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__171; f_Root_rootPkgDir = dtb__172; f_Root_rootName = dtb__173; f_Root_rootExports = dtb__174; f_Root_rootLayerRules = dtb__175; f_Root_rootImplicitPrelude = dtb__176 } -> dtb__175
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootImplicitPrelude = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__177; f_Root_rootPkgDir = dtb__178; f_Root_rootName = dtb__179; f_Root_rootExports = dtb__180; f_Root_rootLayerRules = dtb__181; f_Root_rootImplicitPrelude = dtb__182 } -> dtb__182
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageManifest = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__183; f_Package_packageDependencies = dtb__184; f_Package_packageDir = dtb__185 } -> dtb__183
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageDependencies = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__186; f_Package_packageDependencies = dtb__187; f_Package_packageDir = dtb__188 } -> dtb__187
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageDir = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__189; f_Package_packageDependencies = dtb__190; f_Package_packageDir = dtb__191 } -> dtb__191
  | _ -> failwith "DT: impossible branch"
))

# 470 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_collectPackageIds = (fun (package : t_Package) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (v_packageName package); B_dData_dPair.f_Pair_second = (v_packageDir package) }, (v_collectDependencyIds (v_packageDependencies package)))))
# 474 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_collectDependencyIds = (fun (mc0 : t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__192, dtb__193) -> ((B_dData_dList.v_append (v_collectPackageIds dtb__192)) (v_collectDependencyIds dtb__193))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 495 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_checkUniquePackageNames = (fun (packages : t_Package B_dData_dList.t_List) -> ((v_checkUniqueNamesGo B_dData_dList.C_List_Nil) (v_collectDependencyIds packages)))

# 510 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadPackage = (fun (dtb_u_u779 : string) (dtb_u_u780 : string) (dtb_u_u784 : string) -> ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u785 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u790 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u793 = (((v_absolutePath_u_udirect dtb_u_u780) dtb_u_u784) dtb_u_u790) in (let dtb_u_u801 = (((v_projectRootAbsEff_u_udirect dtb_u_u779) dtb_u_u793) dtb_u_u790) in (let dtb_u_u809 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u779) dtb_u_u780) dtb_u_u785) (v_pkgStoreRootOf dtb_u_u801)) v_pkgFuelBound) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u793) dtb_u_u790) in (let dtb_u_u811 = (match dtb_u_u809 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u813) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u813)))
  | Base_dDiag.C_Check_OkC (dtb_u_u814) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u814, B_dData_dList.C_List_Nil))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u815) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u815)))
  | Base_dDiag.C_Check_OkC (dtb_u_u816) -> (Base_dDiag.C_Check_OkC (dtb_u_u814))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u811))))))))))

# 510 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadPackage_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> ((Obj.magic ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u785 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u790 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u793 = (((v_absolutePath_u_udirect nEnv) dir) dtb_u_u790) in (let dtb_u_u801 = (((v_projectRootAbsEff_u_udirect nFs) dtb_u_u793) dtb_u_u790) in (let dtb_u_u809 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) dtb_u_u785) (v_pkgStoreRootOf dtb_u_u801)) v_pkgFuelBound) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u793) dtb_u_u790) in (let dtb_u_u811 = (match dtb_u_u809 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u813) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u813)))
  | Base_dDiag.C_Check_OkC (dtb_u_u814) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u814, B_dData_dList.C_List_Nil))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u815) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u815)))
  | Base_dDiag.C_Check_OkC (dtb_u_u816) -> (Base_dDiag.C_Check_OkC (dtb_u_u814))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u811)))))))))) _u_ueffTok))

# 529 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_loadMembers = (fun (dtb_u_u817 : string) (dtb_u_u818 : string) (dtb_u_u822 : string) (dtb_u_u823 : string B_dData_dList.t_List) -> (match dtb_u_u823 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u824, dtb_u_u825) -> (Obj.repr ((fun (dtb_u_u830 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u833 = ((((v_loadPackage_u_udirect dtb_u_u817) dtb_u_u818) ((Base_dSource.v_joinPath dtb_u_u822) dtb_u_u824)) dtb_u_u830) in (match dtb_u_u833 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u834) -> (let dtb_u_u836 = (Base_dDiag.C_Check_ErrC (dtb_u_u834)) in dtb_u_u836)
  | Base_dDiag.C_Check_OkC (dtb_u_u838) -> (let dtb_u_u846 = (((((v_loadMembers_u_udirect dtb_u_u817) dtb_u_u818) dtb_u_u822) dtb_u_u825) dtb_u_u830) in (let dtb_u_u848 = (match dtb_u_u846 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u850) -> (Base_dDiag.C_Check_ErrC (dtb_u_u850))
  | Base_dDiag.C_Check_OkC (dtb_u_u851) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u838, dtb_u_u851))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u848))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u853 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u854 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u853))))
  | _ -> failwith "DT: impossible branch"
))
# 529 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadMembers_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u824, dtb_u_u825) -> (let dtb_u_u833 = ((((v_loadPackage_u_udirect nFs) nEnv) ((Base_dSource.v_joinPath mc0) dtb_u_u824)) _u_ueffTok) in (match dtb_u_u833 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u834) -> (let dtb_u_u836 = (Base_dDiag.C_Check_ErrC (dtb_u_u834)) in dtb_u_u836)
  | Base_dDiag.C_Check_OkC (dtb_u_u838) -> (let dtb_u_u846 = (((((v_loadMembers_u_udirect nFs) nEnv) mc0) dtb_u_u825) _u_ueffTok) in (let dtb_u_u848 = (match dtb_u_u846 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u850) -> (Base_dDiag.C_Check_ErrC (dtb_u_u850))
  | Base_dDiag.C_Check_OkC (dtb_u_u851) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u838, dtb_u_u851))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u848))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u853 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u853)
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadWorkspace = (fun (dtb_u_u855 : string) (dtb_u_u856 : string) (dtb_u_u860 : string) -> (let dtb_u_u861 = (Base_dSource.v_normalizePath dtb_u_u860) in (Obj.repr ((fun (dtb_u_u866 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u869 = (((v_loadManifestAt_u_udirect dtb_u_u855) (dtb_u_u861 ^ "/vuna.toml")) dtb_u_u866) in (match dtb_u_u869 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u870) -> (let dtb_u_u872 = (Base_dDiag.C_Check_ErrC (dtb_u_u870)) in dtb_u_u872)
  | Base_dDiag.C_Check_OkC (dtb_u_u874) -> (match (dtb_u_u874).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u882 = (((((v_loadMembers_u_udirect dtb_u_u855) dtb_u_u856) dtb_u_u861) (dtb_u_u874).Frontend_dManifest.f_Manifest_manifestMembers) dtb_u_u866) in (let dtb_u_u884 = (match dtb_u_u882 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u886) -> (Base_dDiag.C_Check_ErrC (dtb_u_u886))
  | Base_dDiag.C_Check_OkC (dtb_u_u887) -> (match (v_checkUniquePackageNames dtb_u_u887) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u888) -> (Base_dDiag.C_Check_ErrC (dtb_u_u888))
  | Base_dDiag.C_Check_OkC (dtb_u_u889) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u861; f_Workspace_workspaceRoot = B_dData_dMaybe.C_Maybe_Nothing; f_Workspace_workspaceMembers = dtb_u_u887 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u884))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u890) -> (let dtb_u_u898 = ((((v_loadPackage_u_udirect dtb_u_u855) dtb_u_u856) dtb_u_u861) dtb_u_u866) in (match dtb_u_u898 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u899) -> (let dtb_u_u901 = (Base_dDiag.C_Check_ErrC (dtb_u_u899)) in dtb_u_u901)
  | Base_dDiag.C_Check_OkC (dtb_u_u903) -> (let dtb_u_u911 = (((((v_loadMembers_u_udirect dtb_u_u855) dtb_u_u856) dtb_u_u861) (dtb_u_u874).Frontend_dManifest.f_Manifest_manifestMembers) dtb_u_u866) in (let dtb_u_u913 = (match dtb_u_u911 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u915) -> (Base_dDiag.C_Check_ErrC (dtb_u_u915))
  | Base_dDiag.C_Check_OkC (dtb_u_u916) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u903, dtb_u_u916))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u917) -> (Base_dDiag.C_Check_ErrC (dtb_u_u917))
  | Base_dDiag.C_Check_OkC (dtb_u_u918) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u861; f_Workspace_workspaceRoot = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u903)); f_Workspace_workspaceMembers = dtb_u_u916 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u913))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 569 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadWorkspace_u_udirect = (fun (nFs : string) (nEnv : string) (rootBaseDir : string) _u_ueffTok -> (let dtb_u_u861 = (Base_dSource.v_normalizePath rootBaseDir) in (let dtb_u_u869 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u861 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u869 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u870) -> (let dtb_u_u872 = (Base_dDiag.C_Check_ErrC (dtb_u_u870)) in dtb_u_u872)
  | Base_dDiag.C_Check_OkC (dtb_u_u874) -> (match (dtb_u_u874).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u882 = (((((v_loadMembers_u_udirect nFs) nEnv) dtb_u_u861) (dtb_u_u874).Frontend_dManifest.f_Manifest_manifestMembers) _u_ueffTok) in (let dtb_u_u884 = (match dtb_u_u882 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u886) -> (Base_dDiag.C_Check_ErrC (dtb_u_u886))
  | Base_dDiag.C_Check_OkC (dtb_u_u887) -> (match (v_checkUniquePackageNames dtb_u_u887) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u888) -> (Base_dDiag.C_Check_ErrC (dtb_u_u888))
  | Base_dDiag.C_Check_OkC (dtb_u_u889) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u861; f_Workspace_workspaceRoot = B_dData_dMaybe.C_Maybe_Nothing; f_Workspace_workspaceMembers = dtb_u_u887 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u884))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u890) -> (let dtb_u_u898 = ((((v_loadPackage_u_udirect nFs) nEnv) dtb_u_u861) _u_ueffTok) in (match dtb_u_u898 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u899) -> (let dtb_u_u901 = (Base_dDiag.C_Check_ErrC (dtb_u_u899)) in dtb_u_u901)
  | Base_dDiag.C_Check_OkC (dtb_u_u903) -> (let dtb_u_u911 = (((((v_loadMembers_u_udirect nFs) nEnv) dtb_u_u861) (dtb_u_u874).Frontend_dManifest.f_Manifest_manifestMembers) _u_ueffTok) in (let dtb_u_u913 = (match dtb_u_u911 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u915) -> (Base_dDiag.C_Check_ErrC (dtb_u_u915))
  | Base_dDiag.C_Check_OkC (dtb_u_u916) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u903, dtb_u_u916))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u917) -> (Base_dDiag.C_Check_ErrC (dtb_u_u917))
  | Base_dDiag.C_Check_OkC (dtb_u_u918) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u861; f_Workspace_workspaceRoot = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u903)); f_Workspace_workspaceMembers = dtb_u_u916 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u913))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 607 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspacePackages = (fun (dtb_u_u919 : string) (dtb_u_u920 : string) (dtb_u_u924 : string) -> (Obj.repr ((fun (dtb_u_u929 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u932 = ((((v_loadWorkspace_u_udirect dtb_u_u919) dtb_u_u920) dtb_u_u924) dtb_u_u929) in (let dtb_u_u934 = (match dtb_u_u932 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u936) -> (Base_dDiag.C_Check_ErrC (dtb_u_u936))
  | Base_dDiag.C_Check_OkC (dtb_u_u937) -> (Base_dDiag.C_Check_OkC ((v_workspaceAllPackages dtb_u_u937)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u934))))))

# 607 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspacePackages_u_udirect = (fun (nFs : string) (nEnv : string) (rootBaseDir : string) _u_ueffTok -> (let dtb_u_u932 = ((((v_loadWorkspace_u_udirect nFs) nEnv) rootBaseDir) _u_ueffTok) in (let dtb_u_u934 = (match dtb_u_u932 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u936) -> (Base_dDiag.C_Check_ErrC (dtb_u_u936))
  | Base_dDiag.C_Check_OkC (dtb_u_u937) -> (Base_dDiag.C_Check_OkC ((v_workspaceAllPackages dtb_u_u937)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u934)))

# 630 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_dependencyRootOf = (fun (package : t_Package) -> { f_Root_rootDir = ((v_packageDir package) ^ "/lib"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = (v_packageName package); f_Root_rootExports = (v_packageExports package); f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitPrelude = (v_packageImplicitPrelude package) })

# 620 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceContext = (fun (workspace : t_Workspace) -> { f_PackageContext_contextDir = (workspace).f_Workspace_workspaceDir; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = ((B_dData_dList.v_map v_dependencyRootOf) (v_workspaceMembersOf workspace)); f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false })

# 644 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_dependencyRoots = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__239, dtb__240) -> (if ((B_dData_dList.v_memName (v_packageName dtb__239)) mc0) then ((v_dependencyRoots mc0) dtb__240) else (match ((v_dependencyRoots (B_dData_dList.C_List__x58__x58_ ((v_packageName dtb__239), mc0))) (v_packageDependencies dtb__239)) with
  | { B_dData_dPair.f_Pair_first = dtb__241; B_dData_dPair.f_Pair_second = dtb__242 } -> (match ((v_dependencyRoots dtb__241) dtb__240) with
  | { B_dData_dPair.f_Pair_first = dtb__243; B_dData_dPair.f_Pair_second = dtb__244 } -> { B_dData_dPair.f_Pair_first = dtb__243; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__242) (B_dData_dList.C_List__x58__x58_ ((v_dependencyRootOf dtb__239), dtb__244))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 657 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageRoots = (fun (package : t_Package) -> (let selfName = (v_packageName package) in (let selfRoot = { f_Root_rootDir = ((v_packageDir package) ^ "/lib"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = selfName; f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitPrelude = (v_packageImplicitPrelude package) } in (match ((v_dependencyRoots (B_dData_dList.C_List__x58__x58_ (selfName, B_dData_dList.C_List_Nil))) (package).f_Package_packageDependencies) with
  | { B_dData_dPair.f_Pair_first = dtb__245; B_dData_dPair.f_Pair_second = dtb__246 } -> (B_dData_dList.C_List__x58__x58_ (selfRoot, dtb__246))
  | _ -> failwith "DT: impossible branch"
))))

# 673 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageEntry = (fun (package : t_Package) -> ((v_packageDir package) ^ "/app/Main.vuna"))

# 677 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageContext = (fun (package : t_Package) -> { f_PackageContext_contextDir = (v_packageDir package); f_PackageContext_contextPackage = (B_dData_dMaybe.C_Maybe_Just (package)); f_PackageContext_contextRoots = (v_packageRoots package); f_PackageContext_contextPackageName = (v_packageName package); f_PackageContext_contextRelease = false })

# 774 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseOnlyContext = (fun (dtb_u_u955 : string) (dtb_u_u956 : string) (dtb_u_u960 : string) -> (Obj.repr ((fun (dtb_u_u965 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u968 = ((((v_loadPackage_u_udirect dtb_u_u955) dtb_u_u956) dtb_u_u960) dtb_u_u965) in (let dtb_u_u970 = (match dtb_u_u968 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u972) -> (Base_dDiag.C_Check_ErrC (dtb_u_u972))
  | Base_dDiag.C_Check_OkC (dtb_u_u973) -> (Base_dDiag.C_Check_OkC ({ f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = (B_dData_dList.C_List__x58__x58_ ((v_dependencyRootOf dtb_u_u973), B_dData_dList.C_List_Nil)); f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u970))))))

# 774 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseOnlyContext_u_udirect = (fun (nFs : string) (nEnv : string) (base : string) _u_ueffTok -> (let dtb_u_u968 = ((((v_loadPackage_u_udirect nFs) nEnv) base) _u_ueffTok) in (let dtb_u_u970 = (match dtb_u_u968 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u972) -> (Base_dDiag.C_Check_ErrC (dtb_u_u972))
  | Base_dDiag.C_Check_OkC (dtb_u_u973) -> (Base_dDiag.C_Check_OkC ({ f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = (B_dData_dList.C_List__x58__x58_ ((v_dependencyRootOf dtb_u_u973), B_dData_dList.C_List_Nil)); f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u970)))

# 787 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextAt = (fun (dtb_u_u974 : string) (dtb_u_u975 : string) (dtb_u_u979 : string) -> (Obj.repr ((fun (dtb_u_u984 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u987 = (((v_findManifestDirMaybe_u_udirect dtb_u_u974) dtb_u_u979) dtb_u_u984) in (match dtb_u_u987 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u988) -> (let dtb_u_u996 = (((v_loadManifestAt_u_udirect dtb_u_u974) (dtb_u_u988 ^ "/vuna.toml")) dtb_u_u984) in (match dtb_u_u996 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u997) -> (let dtb_u_u999 = (Base_dDiag.C_Check_ErrC (dtb_u_u997)) in dtb_u_u999)
  | Base_dDiag.C_Check_OkC (dtb_u_u1001) -> (match (dtb_u_u1001).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1009 = ((((v_loadWorkspace_u_udirect dtb_u_u974) dtb_u_u975) dtb_u_u988) dtb_u_u984) in (let dtb_u_u1011 = (match dtb_u_u1009 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1013) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1013))
  | Base_dDiag.C_Check_OkC (dtb_u_u1014) -> (Base_dDiag.C_Check_OkC ((v_workspaceContext dtb_u_u1014)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1011))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1015) -> (let dtb_u_u1023 = ((((v_loadPackage_u_udirect dtb_u_u974) dtb_u_u975) dtb_u_u988) dtb_u_u984) in (let dtb_u_u1025 = (match dtb_u_u1023 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1027) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1027))
  | Base_dDiag.C_Check_OkC (dtb_u_u1028) -> (Base_dDiag.C_Check_OkC ((v_packageContext dtb_u_u1028)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1025))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1036 = ((((v_locateBase_u_udirect dtb_u_u974) dtb_u_u975) B_dData_dUnit.C_Unit_MkUnit) dtb_u_u984) in (match dtb_u_u1036 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1037) -> (let dtb_u_u1039 = (Base_dDiag.C_Check_ErrC (dtb_u_u1037)) in dtb_u_u1039)
  | Base_dDiag.C_Check_OkC (dtb_u_u1041) -> ((Obj.magic (((v_baseOnlyContext dtb_u_u974) dtb_u_u975) dtb_u_u1041)) dtb_u_u984)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 787 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextAt_u_udirect = (fun (nFs : string) (nEnv : string) (start : string) _u_ueffTok -> (let dtb_u_u987 = (((v_findManifestDirMaybe_u_udirect nFs) start) _u_ueffTok) in (match dtb_u_u987 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u988) -> (let dtb_u_u996 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u988 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u996 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u997) -> (let dtb_u_u999 = (Base_dDiag.C_Check_ErrC (dtb_u_u997)) in dtb_u_u999)
  | Base_dDiag.C_Check_OkC (dtb_u_u1001) -> (match (dtb_u_u1001).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1009 = ((((v_loadWorkspace_u_udirect nFs) nEnv) dtb_u_u988) _u_ueffTok) in (let dtb_u_u1011 = (match dtb_u_u1009 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1013) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1013))
  | Base_dDiag.C_Check_OkC (dtb_u_u1014) -> (Base_dDiag.C_Check_OkC ((v_workspaceContext dtb_u_u1014)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1011))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1015) -> (let dtb_u_u1023 = ((((v_loadPackage_u_udirect nFs) nEnv) dtb_u_u988) _u_ueffTok) in (let dtb_u_u1025 = (match dtb_u_u1023 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1027) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1027))
  | Base_dDiag.C_Check_OkC (dtb_u_u1028) -> (Base_dDiag.C_Check_OkC ((v_packageContext dtb_u_u1028)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1025))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1036 = ((((v_locateBase_u_udirect nFs) nEnv) B_dData_dUnit.C_Unit_MkUnit) _u_ueffTok) in (match dtb_u_u1036 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1037) -> (let dtb_u_u1039 = (Base_dDiag.C_Check_ErrC (dtb_u_u1037)) in dtb_u_u1039)
  | Base_dDiag.C_Check_OkC (dtb_u_u1041) -> ((Obj.magic (((v_baseOnlyContext nFs) nEnv) dtb_u_u1041)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 823 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForFile = (fun (dtb_u_u1042 : string) (dtb_u_u1043 : string) (dtb_u_u1047 : string) -> (Obj.repr ((fun (dtb_u_u1052 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1055 = (((v_absolutePath_u_udirect dtb_u_u1043) dtb_u_u1047) dtb_u_u1052) in ((Obj.magic (((v_contextAt dtb_u_u1042) dtb_u_u1043) (Frontend_dManifest.v_manifestDir dtb_u_u1055))) dtb_u_u1052))))))

# 823 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForFile_u_udirect = (fun (nFs : string) (nEnv : string) (path : string) _u_ueffTok -> (let dtb_u_u1055 = (((v_absolutePath_u_udirect nEnv) path) _u_ueffTok) in ((Obj.magic (((v_contextAt nFs) nEnv) (Frontend_dManifest.v_manifestDir dtb_u_u1055))) _u_ueffTok)))

# 832 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForDir = (fun (dtb_u_u1056 : string) (dtb_u_u1057 : string) (dtb_u_u1061 : string) -> (Obj.repr ((fun (dtb_u_u1066 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1069 = (((v_absolutePath_u_udirect dtb_u_u1057) dtb_u_u1061) dtb_u_u1066) in ((Obj.magic (((v_contextAt dtb_u_u1056) dtb_u_u1057) dtb_u_u1069)) dtb_u_u1066))))))

# 832 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForDir_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (let dtb_u_u1069 = (((v_absolutePath_u_udirect nEnv) dir) _u_ueffTok) in ((Obj.magic (((v_contextAt nFs) nEnv) dtb_u_u1069)) _u_ueffTok)))

# 64 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextDir = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__275; f_PackageContext_contextPackage = dtb__276; f_PackageContext_contextRoots = dtb__277; f_PackageContext_contextPackageName = dtb__278; f_PackageContext_contextRelease = dtb__279 } -> dtb__275
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackage = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__280; f_PackageContext_contextPackage = dtb__281; f_PackageContext_contextRoots = dtb__282; f_PackageContext_contextPackageName = dtb__283; f_PackageContext_contextRelease = dtb__284 } -> dtb__281
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextRoots = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__285; f_PackageContext_contextPackage = dtb__286; f_PackageContext_contextRoots = dtb__287; f_PackageContext_contextPackageName = dtb__288; f_PackageContext_contextRelease = dtb__289 } -> dtb__287
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackageName = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__290; f_PackageContext_contextPackage = dtb__291; f_PackageContext_contextRoots = dtb__292; f_PackageContext_contextPackageName = dtb__293; f_PackageContext_contextRelease = dtb__294 } -> dtb__293
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextRelease = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__295; f_PackageContext_contextPackage = dtb__296; f_PackageContext_contextRoots = dtb__297; f_PackageContext_contextPackageName = dtb__298; f_PackageContext_contextRelease = dtb__299 } -> dtb__299
  | _ -> failwith "DT: impossible branch"
))

# 549 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceDir = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__300; f_Workspace_workspaceRoot = dtb__301; f_Workspace_workspaceMembers = dtb__302 } -> dtb__300
  | _ -> failwith "DT: impossible branch"
))

# 550 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceRoot = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__303; f_Workspace_workspaceRoot = dtb__304; f_Workspace_workspaceMembers = dtb__305 } -> dtb__304
  | _ -> failwith "DT: impossible branch"
))

# 551 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceMembers = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__306; f_Workspace_workspaceRoot = dtb__307; f_Workspace_workspaceMembers = dtb__308 } -> dtb__308
  | _ -> failwith "DT: impossible branch"
))
