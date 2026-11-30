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

# 126 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadManifestAt = (fun (dtb_u_u45 : string) (dtb_u_u48 : string) -> (Obj.repr ((fun (dtb_u_u53 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u56 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u45) dtb_u_u48) dtb_u_u53) in (if dtb_u_u56 then (let dtb_u_u64 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u45) dtb_u_u48) dtb_u_u53) in (let dtb_u_u66 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u48) dtb_u_u64) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u68) -> (Base_dDiag.C_Check_ErrC (dtb_u_u68))
  | Base_dDiag.C_Check_OkC (dtb_u_u69) -> (match (Frontend_dManifest.v_validateManifest dtb_u_u69) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u70) -> (Base_dDiag.C_Check_ErrC (dtb_u_u70))
  | Base_dDiag.C_Check_OkC (dtb_u_u71) -> (Base_dDiag.C_Check_OkC (dtb_u_u71))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u66)) else (let dtb_u_u73 = (((Base_dDiagnostics_dPkg.v_pkgPath1 dtb_u_u48) (Base_dDiagnostics_dPkg.C_PkgErr_MissingManifest ((Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir dtb_u_u48))))) (Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir dtb_u_u48))) in dtb_u_u73)))))))

# 126 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadManifestAt_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u56 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u56 then (let dtb_u_u64 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u66 = (match ((Frontend_dManifest.v_parseManifest path) dtb_u_u64) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u68) -> (Base_dDiag.C_Check_ErrC (dtb_u_u68))
  | Base_dDiag.C_Check_OkC (dtb_u_u69) -> (match (Frontend_dManifest.v_validateManifest dtb_u_u69) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u70) -> (Base_dDiag.C_Check_ErrC (dtb_u_u70))
  | Base_dDiag.C_Check_OkC (dtb_u_u71) -> (Base_dDiag.C_Check_OkC (dtb_u_u71))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u66)) else (let dtb_u_u73 = (((Base_dDiagnostics_dPkg.v_pkgPath1 path) (Base_dDiagnostics_dPkg.C_PkgErr_MissingManifest ((Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir path))))) (Base_dSource.v_normalizePath (Frontend_dManifest.v_manifestDir path))) in dtb_u_u73))))

# 144 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_manifestNameString = (fun (manifest : Frontend_dManifest.t_Manifest) -> (match (manifest).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__21) -> dtb__21
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_memStackDir = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (if (((B_dTrait_dEq.v__x61__x61_ _uctx0) (B_dData_dPair.v_firstOf dtb__22)) mc0) then true else (((v_memStackDir _uctx0) mc0) dtb__23))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_cyclePrefix = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (((B_dTrait_dEq.v__x61__x61_ _uctx0) (B_dData_dPair.v_firstOf dtb__24)) mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__24, B_dData_dList.C_List_Nil)))) else (match (((v_cyclePrefix _uctx0) mc0) dtb__25) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__26))))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 166 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_cycleMessage = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__27) -> (match (((v_cyclePrefix B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) mc0) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ("pkg: dependency cycle at " ^ mc0)
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> ("pkg: dependency cycle: " ^ (Base_dSource.v_joinArrows ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_secondOf) (B_dData_dList.v_reverse dtb__28))) (B_dData_dList.C_List__x58__x58_ (dtb__27, B_dData_dList.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ("pkg: dependency cycle at " ^ mc0)
  | _ -> failwith "DT: impossible branch"
))

# 174 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_dependencyNameOk = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> (((B_dTrait_dEq.v__x61__x61_ _uctx0) dtb__29) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 178 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_mismatchMessage = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__30) -> (String.concat "" ["pkg: dependency "; dtb__30; " expects package name "; dtb__30; " but found "; mc1])
  | B_dData_dMaybe.C_Maybe_Nothing -> "pkg: package name mismatch"
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originRecordPath = (fun (dir : string) -> (dir ^ "/.origin"))

# 233 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_keepOriginLines = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> (let t = (B_dData_dString.v_trim dtb__31) in (if (t = "") then (v_keepOriginLines dtb__32) else (B_dData_dList.C_List__x58__x58_ (t, (v_keepOriginLines dtb__32)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originLines = (fun (originText : string) -> (v_keepOriginLines ((B_dData_dString.v_split "\n") originText)))

# 240 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_originHas = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (if (dtb__33 = mc0) then true else ((v_originHas mc0) dtb__34))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originDetail = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (String.concat "" ["declared "; mc0; ", store recorded no source"])
  | _ -> (String.concat "" ["declared "; mc0; ", store recorded "; ((B_dData_dString.v_join ", ") mc1)])
))

# 249 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originRecorded = (fun (dep : Frontend_dManifest.t_Dependency) (originText : string) -> ((v_originHas (Frontend_dManifest.v_depSourceText (Frontend_dManifest.v_depSourceOf dep))) (v_originLines originText)))

# 254 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_provenanceDiagnostic = (fun (dep : Frontend_dManifest.t_Dependency) (originText : string) -> (let declared = (Frontend_dManifest.v_depSourceText (Frontend_dManifest.v_depSourceOf dep)) in (let detail = ((v_originDetail declared) (v_originLines originText)) in ((Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsPackageGraph) ((Base_dDiagnostics_dPkg.v_pkgMsg (Base_dDiagnostics_dPkg.C_PkgErr_ProvenanceMismatch ((Frontend_dManifest.v_depAliasOf dep), detail))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (B_dData_dVec.C_Vec__x58__x58_ (detail, B_dData_dVec.C_Vec_Nil)))))))))

# 267 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyProvenanceEff = (fun (dtb_u_u123 : string) (dtb_u_u126 : Frontend_dManifest.t_Dependency) (dtb_u_u127 : string) -> (let dtb_u_u128 = (v_originRecordPath dtb_u_u127) in (Obj.repr ((fun (dtb_u_u133 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u136 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u123) dtb_u_u128) dtb_u_u133) in (if dtb_u_u136 then (let dtb_u_u144 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u123) dtb_u_u128) dtb_u_u133) in (if ((v_originRecorded dtb_u_u126) dtb_u_u144) then (let dtb_u_u146 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u146) else (let dtb_u_u149 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dtb_u_u126) dtb_u_u144))) in dtb_u_u149))) else (let dtb_u_u152 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dtb_u_u126) ""))) in dtb_u_u152))))))))

# 267 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyProvenanceEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) _u_ueffTok -> (let dtb_u_u128 = (v_originRecordPath dir) in (let dtb_u_u136 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u128) _u_ueffTok) in (if dtb_u_u136 then (let dtb_u_u144 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u128) _u_ueffTok) in (if ((v_originRecorded dep) dtb_u_u144) then (let dtb_u_u146 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u146) else (let dtb_u_u149 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dep) dtb_u_u144))) in dtb_u_u149))) else (let dtb_u_u152 = (Base_dDiag.C_Check_ErrC (((v_provenanceDiagnostic dep) ""))) in dtb_u_u152)))))

# 281 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyIdentityEff = (fun (dtb_u_u154 : string) (dtb_u_u157 : Frontend_dManifest.t_Dependency) (dtb_u_u158 : string) (dtb_u_u159 : Frontend_dManifest.t_Manifest) -> (match (Frontend_dManifest.v_depIdentityOf dtb_u_u157) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u161 = (Base_dDiag.C_Check_OkC (0)) in (Obj.repr ((fun (dtb_u_u162 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u161))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u163) -> (Obj.repr ((fun (dtb_u_u168 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u171 = ((((Frontend_dPackages_dSource.v_packageSourceEff_u_udirect dtb_u_u154) dtb_u_u158) dtb_u_u159) dtb_u_u168) in (match dtb_u_u171 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u172) -> (let dtb_u_u174 = (Base_dDiag.C_Check_ErrC (dtb_u_u172)) in dtb_u_u174)
  | Base_dDiag.C_Check_OkC (dtb_u_u176) -> (let dtb_u_u177 = (Frontend_dPackages_dSource.v_identityHashOf dtb_u_u176) in (if ((Frontend_dPackages_dSource.v_normalizeHash dtb_u_u163) = dtb_u_u177) then (let dtb_u_u179 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u179) else (let dtb_u_u181 = (String.concat "" ["declared "; dtb_u_u163; ", actual "; dtb_u_u177]) in (let dtb_u_u183 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_IdentityMismatch ((Frontend_dManifest.v_depAliasOf dtb_u_u157), dtb_u_u181))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dtb_u_u157), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u181, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u183))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyIdentityEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) (manifest : Frontend_dManifest.t_Manifest) _u_ueffTok -> (match (Frontend_dManifest.v_depIdentityOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u161 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u161)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u163) -> (let dtb_u_u171 = ((((Frontend_dPackages_dSource.v_packageSourceEff_u_udirect nFs) dir) manifest) _u_ueffTok) in (match dtb_u_u171 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u172) -> (let dtb_u_u174 = (Base_dDiag.C_Check_ErrC (dtb_u_u172)) in dtb_u_u174)
  | Base_dDiag.C_Check_OkC (dtb_u_u176) -> (let dtb_u_u177 = (Frontend_dPackages_dSource.v_identityHashOf dtb_u_u176) in (if ((Frontend_dPackages_dSource.v_normalizeHash dtb_u_u163) = dtb_u_u177) then (let dtb_u_u179 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u179) else (let dtb_u_u181 = (String.concat "" ["declared "; dtb_u_u163; ", actual "; dtb_u_u177]) in (let dtb_u_u183 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_IdentityMismatch ((Frontend_dManifest.v_depAliasOf dep), dtb_u_u181))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u181, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u183))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyPathHashEff = (fun (dtb_u_u185 : string) (dtb_u_u188 : Frontend_dManifest.t_Dependency) (dtb_u_u189 : string) -> (match (Frontend_dManifest.v_depHashOf dtb_u_u188) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u191 = (Base_dDiag.C_Check_OkC (0)) in (Obj.repr ((fun (dtb_u_u192 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u191))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u193) -> (Obj.repr ((fun (dtb_u_u198 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u201 = (((Frontend_dPackages_dSource.v_packageFilesEff_u_udirect dtb_u_u185) dtb_u_u189) dtb_u_u198) in (match dtb_u_u201 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u202) -> (let dtb_u_u204 = (Base_dDiag.C_Check_ErrC (dtb_u_u202)) in dtb_u_u204)
  | Base_dDiag.C_Check_OkC (dtb_u_u206) -> (let dtb_u_u207 = (Frontend_dPackages_dSource.v_contentHashOf { Frontend_dCanonical_dPkg.f_PackageSource_psName = ""; Frontend_dCanonical_dPkg.f_PackageSource_psExports = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psDeps = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psFiles = dtb_u_u206 }) in (if ((Frontend_dPackages_dSource.v_verifyHash dtb_u_u193) dtb_u_u207) then (let dtb_u_u209 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u209) else (let dtb_u_u211 = (String.concat "" ["declared "; dtb_u_u193; ", actual "; dtb_u_u207]) in (let dtb_u_u213 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_HashMismatch ((Frontend_dManifest.v_depAliasOf dtb_u_u188), dtb_u_u211))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dtb_u_u188), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u211, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u213))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyPathHashEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) _u_ueffTok -> (match (Frontend_dManifest.v_depHashOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u191 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u191)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u193) -> (let dtb_u_u201 = (((Frontend_dPackages_dSource.v_packageFilesEff_u_udirect nFs) dir) _u_ueffTok) in (match dtb_u_u201 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u202) -> (let dtb_u_u204 = (Base_dDiag.C_Check_ErrC (dtb_u_u202)) in dtb_u_u204)
  | Base_dDiag.C_Check_OkC (dtb_u_u206) -> (let dtb_u_u207 = (Frontend_dPackages_dSource.v_contentHashOf { Frontend_dCanonical_dPkg.f_PackageSource_psName = ""; Frontend_dCanonical_dPkg.f_PackageSource_psExports = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psDeps = B_dData_dList.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psFiles = dtb_u_u206 }) in (if ((Frontend_dPackages_dSource.v_verifyHash dtb_u_u193) dtb_u_u207) then (let dtb_u_u209 = (Base_dDiag.C_Check_OkC (0)) in dtb_u_u209) else (let dtb_u_u211 = (String.concat "" ["declared "; dtb_u_u193; ", actual "; dtb_u_u207]) in (let dtb_u_u213 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_HashMismatch ((Frontend_dManifest.v_depAliasOf dep), dtb_u_u211))) (B_dData_dVec.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (B_dData_dVec.C_Vec__x58__x58_ (dtb_u_u211, B_dData_dVec.C_Vec_Nil))))) in dtb_u_u213))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 372 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_emptyPackageMemo = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)

# 375 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoLookup = (fun (dtb_u_u217 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u218 : string) -> (Obj.repr ((fun (dtb_u_u223 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u226 = ((B_dContainer_dMutRef.v_read_u_udirect dtb_u_u217) dtb_u_u223) in (let dtb_u_u228 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u218) dtb_u_u226) in dtb_u_u228))))))

# 375 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoLookup_u_udirect = (fun (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dir : string) _u_ueffTok -> (let dtb_u_u226 = ((B_dContainer_dMutRef.v_read_u_udirect memo) _u_ueffTok) in (let dtb_u_u228 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dir) dtb_u_u226) in dtb_u_u228)))

# 381 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoInsert = (fun (dtb_u_u232 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u233 : string) (dtb_u_u234 : t_Package) -> (Obj.repr ((fun (dtb_u_u239 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u242 = ((B_dContainer_dMutRef.v_read_u_udirect dtb_u_u232) dtb_u_u239) in ((Obj.magic ((B_dContainer_dMutRef.v_write dtb_u_u232) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u233) dtb_u_u234) dtb_u_u242))) dtb_u_u239))))))

# 381 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoInsert_u_udirect = (fun (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dir : string) (pkg : t_Package) _u_ueffTok -> (let dtb_u_u242 = ((B_dContainer_dMutRef.v_read_u_udirect memo) _u_ueffTok) in ((Obj.magic ((B_dContainer_dMutRef.v_write memo) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dir) pkg) dtb_u_u242))) _u_ueffTok)))

# 186 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_loadStoreDependency = (fun (dtb_u_u243 : string) (dtb_u_u244 : string) (dtb_u_u249 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u250 : int) (dtb_u_u251 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u252 : Frontend_dManifest.t_Dependency) -> (match (Frontend_dManifest.v_depHashOf dtb_u_u252) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u254 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u252)))) (Frontend_dManifest.v_depAliasOf dtb_u_u252)) in (Obj.repr ((fun (dtb_u_u255 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u254))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u256) -> (Obj.repr ((fun (dtb_u_u261 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u264 = ((Base_dStore.v_storeDataRootEff_u_udirect dtb_u_u244) dtb_u_u261) in (let dtb_u_u265 = (Frontend_dPackages_dSource.v_normalizeHash dtb_u_u256) in (let dtb_u_u266 = (String.concat "" [dtb_u_u264; "/pkgs/"; dtb_u_u265]) in (let dtb_u_u274 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u243) (dtb_u_u266 ^ "/.complete")) dtb_u_u261) in (if dtb_u_u274 then (let dtb_u_u282 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u243) (dtb_u_u266 ^ "/.complete")) dtb_u_u261) in (if (dtb_u_u282 = dtb_u_u265) then (let dtb_u_u290 = ((((v_verifyProvenanceEff_u_udirect dtb_u_u243) dtb_u_u252) dtb_u_u266) dtb_u_u261) in (match dtb_u_u290 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u291) -> (let dtb_u_u293 = (Base_dDiag.C_Check_ErrC (dtb_u_u291)) in dtb_u_u293)
  | Base_dDiag.C_Check_OkC (dtb_u_u295) -> (let dtb_u_u303 = ((((((((v_loadPackageWalk_u_udirect dtb_u_u243) dtb_u_u244) dtb_u_u249) dtb_u_u250) dtb_u_u251) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dtb_u_u252)))) dtb_u_u266) dtb_u_u261) in (match dtb_u_u303 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u304) -> (let dtb_u_u306 = (Base_dDiag.C_Check_ErrC (dtb_u_u304)) in dtb_u_u306)
  | Base_dDiag.C_Check_OkC (dtb_u_u308) -> (let dtb_u_u316 = (((((v_verifyIdentityEff_u_udirect dtb_u_u243) dtb_u_u252) dtb_u_u266) (dtb_u_u308).f_Package_packageManifest) dtb_u_u261) in (match dtb_u_u316 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u317) -> (let dtb_u_u319 = (Base_dDiag.C_Check_ErrC (dtb_u_u317)) in dtb_u_u319)
  | Base_dDiag.C_Check_OkC (dtb_u_u321) -> (let dtb_u_u323 = (Base_dDiag.C_Check_OkC (dtb_u_u308)) in dtb_u_u323)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u326 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u252)))) (Frontend_dManifest.v_depAliasOf dtb_u_u252)) in dtb_u_u326))) else (let dtb_u_u329 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u252)))) (Frontend_dManifest.v_depAliasOf dtb_u_u252)) in dtb_u_u329)))))))))
  | _ -> failwith "DT: impossible branch"
))
# 322 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadDependencyList = (fun (dtb_u_u331 : string) (dtb_u_u332 : string) (dtb_u_u337 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u338 : int) (dtb_u_u339 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u340 : string) (dtb_u_u341 : Frontend_dManifest.t_Dependency B_dData_dList.t_List) -> (if (dtb_u_u338 <= 0) then (let dtb_u_u343 = (Base_dDiag.v_icFuel "pkg") in (Obj.repr ((fun (dtb_u_u344 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u343)))) else (match dtb_u_u341 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u346 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u347 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u346))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u348, dtb_u_u349) -> (Obj.repr ((fun (dtb_u_u354 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u357 = ((((((((v_loadOneDependency_u_udirect dtb_u_u331) dtb_u_u332) dtb_u_u337) (dtb_u_u338 - 1)) dtb_u_u339) dtb_u_u340) dtb_u_u348) dtb_u_u354) in (match dtb_u_u357 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u358) -> (let dtb_u_u360 = (Base_dDiag.C_Check_ErrC (dtb_u_u358)) in dtb_u_u360)
  | Base_dDiag.C_Check_OkC (dtb_u_u362) -> (let dtb_u_u370 = ((((((((v_loadDependencyList_u_udirect dtb_u_u331) dtb_u_u332) dtb_u_u337) (dtb_u_u338 - 1)) dtb_u_u339) dtb_u_u340) dtb_u_u349) dtb_u_u354) in (let dtb_u_u372 = (match dtb_u_u370 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u374) -> (Base_dDiag.C_Check_ErrC (dtb_u_u374))
  | Base_dDiag.C_Check_OkC (dtb_u_u375) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u362, dtb_u_u375))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u372))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 344 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadOneDependency = (fun (dtb_u_u376 : string) (dtb_u_u377 : string) (dtb_u_u382 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u383 : int) (dtb_u_u384 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u385 : string) (dtb_u_u386 : Frontend_dManifest.t_Dependency) -> (match (Frontend_dManifest.v_depSourceOf dtb_u_u386) with
  | Frontend_dManifest.C_DependencySource_DepPath (dtb_u_u387) -> (let dtb_u_u388 = ((Base_dSource.v_joinPath dtb_u_u385) dtb_u_u387) in (Obj.repr ((fun (dtb_u_u393 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u396 = ((((((((v_loadPackageWalk_u_udirect dtb_u_u376) dtb_u_u377) dtb_u_u382) dtb_u_u383) dtb_u_u384) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dtb_u_u386)))) dtb_u_u388) dtb_u_u393) in (match dtb_u_u396 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u397) -> (let dtb_u_u399 = (Base_dDiag.C_Check_ErrC (dtb_u_u397)) in dtb_u_u399)
  | Base_dDiag.C_Check_OkC (dtb_u_u401) -> (let dtb_u_u409 = ((((v_verifyPathHashEff_u_udirect dtb_u_u376) dtb_u_u386) dtb_u_u388) dtb_u_u393) in (match dtb_u_u409 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u410) -> (let dtb_u_u412 = (Base_dDiag.C_Check_ErrC (dtb_u_u410)) in dtb_u_u412)
  | Base_dDiag.C_Check_OkC (dtb_u_u414) -> (let dtb_u_u422 = (((((v_verifyIdentityEff_u_udirect dtb_u_u376) dtb_u_u386) dtb_u_u388) (dtb_u_u401).f_Package_packageManifest) dtb_u_u393) in (match dtb_u_u422 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u423) -> (let dtb_u_u425 = (Base_dDiag.C_Check_ErrC (dtb_u_u423)) in dtb_u_u425)
  | Base_dDiag.C_Check_OkC (dtb_u_u427) -> (let dtb_u_u429 = (Base_dDiag.C_Check_OkC (dtb_u_u401)) in dtb_u_u429)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | Frontend_dManifest.C_DependencySource_DepGit (dtb_u_u431, dtb_u_u432) -> ((((((v_loadStoreDependency dtb_u_u376) dtb_u_u377) dtb_u_u382) dtb_u_u383) dtb_u_u384) dtb_u_u386)
  | Frontend_dManifest.C_DependencySource_DepUrl (dtb_u_u433) -> ((((((v_loadStoreDependency dtb_u_u376) dtb_u_u377) dtb_u_u382) dtb_u_u383) dtb_u_u384) dtb_u_u386)
  | _ -> failwith "DT: impossible branch"
))
# 387 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadPackageWalk = (fun (dtb_u_u434 : string) (dtb_u_u435 : string) (dtb_u_u440 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u441 : int) (dtb_u_u442 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u443 : string B_dData_dMaybe.t_Maybe) (dtb_u_u444 : string) -> (if (dtb_u_u441 <= 0) then (let dtb_u_u446 = (Base_dDiag.v_icFuel "pkg") in (Obj.repr ((fun (dtb_u_u447 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u446)))) else (let dtb_u_u448 = (Base_dSource.v_normalizePath dtb_u_u444) in (if (((v_memStackDir B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u448) dtb_u_u442) then (let dtb_u_u450 = (Base_dDiagnostics_dPkg.v_pkgInvalid (((v_cycleMessage dtb_u_u448) dtb_u_u443) dtb_u_u442)) in (Obj.repr ((fun (dtb_u_u451 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u450)))) else (Obj.repr ((fun (dtb_u_u456 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u459 = (((v_memoLookup_u_udirect dtb_u_u440) dtb_u_u448) dtb_u_u456) in (match dtb_u_u459 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u460) -> (if (((v_dependencyNameOk B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u443) (v_packageName dtb_u_u460)) then (let dtb_u_u462 = (Base_dDiag.C_Check_OkC (dtb_u_u460)) in dtb_u_u462) else (let dtb_u_u465 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage dtb_u_u443) (v_packageName dtb_u_u460))) in dtb_u_u465))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u474 = (((v_loadManifestAt_u_udirect dtb_u_u434) (dtb_u_u448 ^ "/vuna.toml")) dtb_u_u456) in (match dtb_u_u474 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u475) -> (let dtb_u_u477 = (Base_dDiag.C_Check_ErrC (dtb_u_u475)) in dtb_u_u477)
  | Base_dDiag.C_Check_OkC (dtb_u_u479) -> (match (dtb_u_u479).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u481 = ((Base_dDiagnostics_dPkg.v_pkgPath0 (dtb_u_u479).Frontend_dManifest.f_Manifest_manifestPath) Base_dDiagnostics_dPkg.C_PkgErr_NotPackage) in dtb_u_u481)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u483) -> (let dtb_u_u484 = (v_manifestNameString dtb_u_u479) in (if (((v_dependencyNameOk B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u443) dtb_u_u484) then (let dtb_u_u492 = ((((((((v_loadDependencyList_u_udirect dtb_u_u434) dtb_u_u435) dtb_u_u440) (dtb_u_u441 - 1)) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u448; B_dData_dPair.f_Pair_second = dtb_u_u484 }, dtb_u_u442))) dtb_u_u448) (dtb_u_u479).Frontend_dManifest.f_Manifest_manifestDependencies) dtb_u_u456) in (match dtb_u_u492 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u493) -> (let dtb_u_u495 = (Base_dDiag.C_Check_ErrC (dtb_u_u493)) in dtb_u_u495)
  | Base_dDiag.C_Check_OkC (dtb_u_u497) -> (let dtb_u_u498 = { f_Package_packageManifest = dtb_u_u479; f_Package_packageDependencies = dtb_u_u497; f_Package_packageDir = dtb_u_u448 } in (let dtb_u_u506 = ((((v_memoInsert_u_udirect dtb_u_u440) dtb_u_u448) dtb_u_u498) dtb_u_u456) in (let dtb_u_u508 = (Base_dDiag.C_Check_OkC (dtb_u_u498)) in dtb_u_u508)))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u511 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage dtb_u_u443) dtb_u_u484)) in dtb_u_u511)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 186 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadStoreDependency_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (fuel : int) (stack : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dep : Frontend_dManifest.t_Dependency) _u_ueffTok -> (match (Frontend_dManifest.v_depHashOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u254 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u254)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u256) -> (let dtb_u_u264 = ((Base_dStore.v_storeDataRootEff_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u265 = (Frontend_dPackages_dSource.v_normalizeHash dtb_u_u256) in (let dtb_u_u266 = (String.concat "" [dtb_u_u264; "/pkgs/"; dtb_u_u265]) in (let dtb_u_u274 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dtb_u_u266 ^ "/.complete")) _u_ueffTok) in (if dtb_u_u274 then (let dtb_u_u282 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (dtb_u_u266 ^ "/.complete")) _u_ueffTok) in (if (dtb_u_u282 = dtb_u_u265) then (let dtb_u_u290 = ((((v_verifyProvenanceEff_u_udirect nFs) dep) dtb_u_u266) _u_ueffTok) in (match dtb_u_u290 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u291) -> (let dtb_u_u293 = (Base_dDiag.C_Check_ErrC (dtb_u_u291)) in dtb_u_u293)
  | Base_dDiag.C_Check_OkC (dtb_u_u295) -> (let dtb_u_u303 = ((((((((v_loadPackageWalk_u_udirect nFs) nEnv) memo) fuel) stack) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dep)))) dtb_u_u266) _u_ueffTok) in (match dtb_u_u303 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u304) -> (let dtb_u_u306 = (Base_dDiag.C_Check_ErrC (dtb_u_u304)) in dtb_u_u306)
  | Base_dDiag.C_Check_OkC (dtb_u_u308) -> (let dtb_u_u316 = (((((v_verifyIdentityEff_u_udirect nFs) dep) dtb_u_u266) (dtb_u_u308).f_Package_packageManifest) _u_ueffTok) in (match dtb_u_u316 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u317) -> (let dtb_u_u319 = (Base_dDiag.C_Check_ErrC (dtb_u_u317)) in dtb_u_u319)
  | Base_dDiag.C_Check_OkC (dtb_u_u321) -> (let dtb_u_u323 = (Base_dDiag.C_Check_OkC (dtb_u_u308)) in dtb_u_u323)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u326 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u326))) else (let dtb_u_u329 = ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u329))))))
  | _ -> failwith "DT: impossible branch"
))
# 322 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadDependencyList_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (fuel : int) (stack : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (baseDir : string) (deps : Frontend_dManifest.t_Dependency B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u343 = (Base_dDiag.v_icFuel "pkg") in dtb_u_u343) else (match deps with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u346 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u346)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u348, dtb_u_u349) -> (let dtb_u_u357 = ((((((((v_loadOneDependency_u_udirect nFs) nEnv) memo) (fuel - 1)) stack) baseDir) dtb_u_u348) _u_ueffTok) in (match dtb_u_u357 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u358) -> (let dtb_u_u360 = (Base_dDiag.C_Check_ErrC (dtb_u_u358)) in dtb_u_u360)
  | Base_dDiag.C_Check_OkC (dtb_u_u362) -> (let dtb_u_u370 = ((((((((v_loadDependencyList_u_udirect nFs) nEnv) memo) (fuel - 1)) stack) baseDir) dtb_u_u349) _u_ueffTok) in (let dtb_u_u372 = (match dtb_u_u370 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u374) -> (Base_dDiag.C_Check_ErrC (dtb_u_u374))
  | Base_dDiag.C_Check_OkC (dtb_u_u375) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u362, dtb_u_u375))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u372))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 344 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadOneDependency_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (fuel : int) (stack : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (baseDir : string) (dep : Frontend_dManifest.t_Dependency) _u_ueffTok -> (match (Frontend_dManifest.v_depSourceOf dep) with
  | Frontend_dManifest.C_DependencySource_DepPath (dtb_u_u387) -> (let dtb_u_u388 = ((Base_dSource.v_joinPath baseDir) dtb_u_u387) in (let dtb_u_u396 = ((((((((v_loadPackageWalk_u_udirect nFs) nEnv) memo) fuel) stack) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dep)))) dtb_u_u388) _u_ueffTok) in (match dtb_u_u396 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u397) -> (let dtb_u_u399 = (Base_dDiag.C_Check_ErrC (dtb_u_u397)) in dtb_u_u399)
  | Base_dDiag.C_Check_OkC (dtb_u_u401) -> (let dtb_u_u409 = ((((v_verifyPathHashEff_u_udirect nFs) dep) dtb_u_u388) _u_ueffTok) in (match dtb_u_u409 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u410) -> (let dtb_u_u412 = (Base_dDiag.C_Check_ErrC (dtb_u_u410)) in dtb_u_u412)
  | Base_dDiag.C_Check_OkC (dtb_u_u414) -> (let dtb_u_u422 = (((((v_verifyIdentityEff_u_udirect nFs) dep) dtb_u_u388) (dtb_u_u401).f_Package_packageManifest) _u_ueffTok) in (match dtb_u_u422 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u423) -> (let dtb_u_u425 = (Base_dDiag.C_Check_ErrC (dtb_u_u423)) in dtb_u_u425)
  | Base_dDiag.C_Check_OkC (dtb_u_u427) -> (let dtb_u_u429 = (Base_dDiag.C_Check_OkC (dtb_u_u401)) in dtb_u_u429)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dManifest.C_DependencySource_DepGit (dtb_u_u431, dtb_u_u432) -> ((Obj.magic ((((((v_loadStoreDependency nFs) nEnv) memo) fuel) stack) dep)) _u_ueffTok)
  | Frontend_dManifest.C_DependencySource_DepUrl (dtb_u_u433) -> ((Obj.magic ((((((v_loadStoreDependency nFs) nEnv) memo) fuel) stack) dep)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
# 387 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadPackageWalk_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (fuel : int) (stack : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (depName : string B_dData_dMaybe.t_Maybe) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u446 = (Base_dDiag.v_icFuel "pkg") in dtb_u_u446) else (let dtb_u_u448 = (Base_dSource.v_normalizePath dir) in (if (((v_memStackDir B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb_u_u448) stack) then (let dtb_u_u450 = (Base_dDiagnostics_dPkg.v_pkgInvalid (((v_cycleMessage dtb_u_u448) depName) stack)) in dtb_u_u450) else (let dtb_u_u459 = (((v_memoLookup_u_udirect memo) dtb_u_u448) _u_ueffTok) in (match dtb_u_u459 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u460) -> (if (((v_dependencyNameOk B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) depName) (v_packageName dtb_u_u460)) then (let dtb_u_u462 = (Base_dDiag.C_Check_OkC (dtb_u_u460)) in dtb_u_u462) else (let dtb_u_u465 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage depName) (v_packageName dtb_u_u460))) in dtb_u_u465))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u474 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u448 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u474 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u475) -> (let dtb_u_u477 = (Base_dDiag.C_Check_ErrC (dtb_u_u475)) in dtb_u_u477)
  | Base_dDiag.C_Check_OkC (dtb_u_u479) -> (match (dtb_u_u479).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u481 = ((Base_dDiagnostics_dPkg.v_pkgPath0 (dtb_u_u479).Frontend_dManifest.f_Manifest_manifestPath) Base_dDiagnostics_dPkg.C_PkgErr_NotPackage) in dtb_u_u481)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u483) -> (let dtb_u_u484 = (v_manifestNameString dtb_u_u479) in (if (((v_dependencyNameOk B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) depName) dtb_u_u484) then (let dtb_u_u492 = ((((((((v_loadDependencyList_u_udirect nFs) nEnv) memo) (fuel - 1)) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb_u_u448; B_dData_dPair.f_Pair_second = dtb_u_u484 }, stack))) dtb_u_u448) (dtb_u_u479).Frontend_dManifest.f_Manifest_manifestDependencies) _u_ueffTok) in (match dtb_u_u492 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u493) -> (let dtb_u_u495 = (Base_dDiag.C_Check_ErrC (dtb_u_u493)) in dtb_u_u495)
  | Base_dDiag.C_Check_OkC (dtb_u_u497) -> (let dtb_u_u498 = { f_Package_packageManifest = dtb_u_u479; f_Package_packageDependencies = dtb_u_u497; f_Package_packageDir = dtb_u_u448 } in (let dtb_u_u506 = ((((v_memoInsert_u_udirect memo) dtb_u_u448) dtb_u_u498) _u_ueffTok) in (let dtb_u_u508 = (Base_dDiag.C_Check_OkC (dtb_u_u498)) in dtb_u_u508)))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u511 = (Base_dDiagnostics_dPkg.v_pkgInvalid ((v_mismatchMessage depName) dtb_u_u484)) in dtb_u_u511)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 440 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_lookupPackageDir = (fun (mc0 : string) (mc1 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__112, dtb__113) -> (match dtb__112 with
  | { B_dData_dPair.f_Pair_first = dtb__114; B_dData_dPair.f_Pair_second = dtb__115 } -> (if (dtb__114 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__115)) else ((v_lookupPackageDir mc0) dtb__113))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 445 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_checkUniqueNamesGo = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__116, dtb__117) -> (match dtb__116 with
  | { B_dData_dPair.f_Pair_first = dtb__118; B_dData_dPair.f_Pair_second = dtb__119 } -> (match ((v_lookupPackageDir dtb__118) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkUniqueNamesGo (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__118; B_dData_dPair.f_Pair_second = dtb__119 }, mc0))) dtb__117)
  | B_dData_dMaybe.C_Maybe_Just (dtb__120) -> (if (dtb__120 = dtb__119) then ((v_checkUniqueNamesGo mc0) dtb__117) else ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_DuplicatePackageName (dtb__118, dtb__120, dtb__119))) (B_dData_dVec.C_Vec__x58__x58_ (dtb__118, (B_dData_dVec.C_Vec__x58__x58_ (dtb__120, (B_dData_dVec.C_Vec__x58__x58_ (dtb__119, B_dData_dVec.C_Vec_Nil))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 467 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_pkgFuelBound = 1048576

# 513 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceRootOf = (fun (workspace : t_Workspace) -> (workspace).f_Workspace_workspaceRoot)

# 516 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceMembersOf = (fun (workspace : t_Workspace) -> (workspace).f_Workspace_workspaceMembers)

# 520 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceAllPackages = (fun (workspace : t_Workspace) -> (match (workspace).f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Nothing -> (workspace).f_Workspace_workspaceMembers
  | B_dData_dMaybe.C_Maybe_Just (dtb__121) -> (B_dData_dList.C_List__x58__x58_ (dtb__121, (workspace).f_Workspace_workspaceMembers))
  | _ -> failwith "DT: impossible branch"
))

# 646 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_findManifestUpMaybe = (fun (dtb_u_u530 : string) (dtb_u_u533 : int) (dtb_u_u534 : string) -> (if (dtb_u_u533 <= 0) then (let dtb_u_u536 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u537 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u536)))) else (Obj.repr ((fun (dtb_u_u542 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u545 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u530) (dtb_u_u534 ^ "/vuna.toml")) dtb_u_u542) in (if dtb_u_u545 then (let dtb_u_u547 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u534)) in dtb_u_u547) else ((Obj.magic ((((v_findManifestUpMaybeStep dtb_u_u530) (dtb_u_u533 - 1)) dtb_u_u534) (Frontend_dManifest.v_manifestDir dtb_u_u534))) dtb_u_u542))))))))
# 655 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybeStep = (fun (dtb_u_u549 : string) (dtb_u_u552 : int) (dtb_u_u553 : string) (dtb_u_u554 : string) -> (if (dtb_u_u552 <= 0) then (let dtb_u_u556 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u557 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u556)))) else (if (dtb_u_u554 = dtb_u_u553) then (let dtb_u_u559 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u560 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u559)))) else (((v_findManifestUpMaybe dtb_u_u549) (dtb_u_u552 - 1)) dtb_u_u554))))
# 646 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybe_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u536 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u536) else (let dtb_u_u545 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (if dtb_u_u545 then (let dtb_u_u547 = (B_dData_dMaybe.C_Maybe_Just (dir)) in dtb_u_u547) else ((Obj.magic ((((v_findManifestUpMaybeStep nFs) (fuel - 1)) dir) (Frontend_dManifest.v_manifestDir dir))) _u_ueffTok)))))
# 655 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybeStep_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (parent : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u556 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u556) else (if (parent = dir) then (let dtb_u_u559 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u559) else ((Obj.magic (((v_findManifestUpMaybe nFs) (fuel - 1)) parent)) _u_ueffTok))))

# 666 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDirMaybe = (fun (nFs : string) (startDir : string) -> (let start = (Base_dSource.v_normalizePath startDir) in (((v_findManifestUpMaybe nFs) ((2 * (String.length start)) + 4)) start)))

# 666 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDirMaybe_u_udirect = (fun (nFs : string) (startDir : string) _u_ueffTok -> (let dtb_u_u565 = (Base_dSource.v_normalizePath startDir) in ((Obj.magic (((v_findManifestUpMaybe nFs) ((2 * (String.length dtb_u_u565)) + 4)) dtb_u_u565)) _u_ueffTok)))

# 674 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDir = (fun (dtb_u_u566 : string) (dtb_u_u569 : string) -> (Obj.repr ((fun (dtb_u_u574 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u577 = (((v_findManifestDirMaybe_u_udirect dtb_u_u566) dtb_u_u569) dtb_u_u574) in (let dtb_u_u579 = (match dtb_u_u577 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u581) -> (Base_dDiag.C_Check_OkC (dtb_u_u581))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_NoManifestUpward ((Base_dSource.v_normalizePath dtb_u_u569)))) (B_dData_dVec.C_Vec__x58__x58_ ((Base_dSource.v_normalizePath dtb_u_u569), B_dData_dVec.C_Vec_Nil)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u579))))))

# 674 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDir_u_udirect = (fun (nFs : string) (startDir : string) _u_ueffTok -> (let dtb_u_u577 = (((v_findManifestDirMaybe_u_udirect nFs) startDir) _u_ueffTok) in (let dtb_u_u579 = (match dtb_u_u577 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u581) -> (Base_dDiag.C_Check_OkC (dtb_u_u581))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dPkg.v_pkgNoLoc (Base_dDiagnostics_dPkg.C_PkgErr_NoManifestUpward ((Base_dSource.v_normalizePath startDir)))) (B_dData_dVec.C_Vec__x58__x58_ ((Base_dSource.v_normalizePath startDir), B_dData_dVec.C_Vec_Nil)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u579)))

# 688 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_hasManifest = (fun (nFs : string) (dir : string) -> ((B_dEffect_dFs.v_fsFileExists nFs) (dir ^ "/vuna.toml")))

# 688 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_hasManifest_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> ((Obj.magic ((B_dEffect_dFs.v_fsFileExists nFs) (dir ^ "/vuna.toml"))) _u_ueffTok))

# 691 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseCandidates = (fun (exeDir : string) -> (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "base"), (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "../base"), (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "../../base"), (B_dData_dList.C_List__x58__x58_ (((Base_dSource.v_joinPath exeDir) "../../../base"), B_dData_dList.C_List_Nil)))))))))

# 700 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseNotFound = (fun (tried : string B_dData_dList.t_List) -> ((Base_dDiagnostics_dPkg.v_pkgNoLoc1 (Base_dDiagnostics_dPkg.C_PkgErr_MissingBase ((v_joinPathsText tried)))) (v_joinPathsText tried)))

# 703 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_firstExistingBase = (fun (dtb_u_u589 : string) (dtb_u_u592 : string B_dData_dList.t_List) (dtb_u_u593 : string B_dData_dList.t_List) -> (match dtb_u_u593 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u594, dtb_u_u595) -> (Obj.repr ((fun (dtb_u_u600 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u603 = (((v_hasManifest_u_udirect dtb_u_u589) dtb_u_u594) dtb_u_u600) in (if dtb_u_u603 then (let dtb_u_u605 = (Base_dDiag.C_Check_OkC (dtb_u_u594)) in dtb_u_u605) else ((Obj.magic (((v_firstExistingBase dtb_u_u589) dtb_u_u592) dtb_u_u595)) dtb_u_u600))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u608 = (v_baseNotFound dtb_u_u592) in (Obj.repr ((fun (dtb_u_u609 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u608))))
  | _ -> failwith "DT: impossible branch"
))
# 703 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_firstExistingBase_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u594, dtb_u_u595) -> (let dtb_u_u603 = (((v_hasManifest_u_udirect nFs) dtb_u_u594) _u_ueffTok) in (if dtb_u_u603 then (let dtb_u_u605 = (Base_dDiag.C_Check_OkC (dtb_u_u594)) in dtb_u_u605) else ((Obj.magic (((v_firstExistingBase nFs) mc0) dtb_u_u595)) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u608 = (v_baseNotFound mc0) in dtb_u_u608)
  | _ -> failwith "DT: impossible branch"
))

# 712 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_locateBase = (fun (dtb_u_u610 : string) (dtb_u_u611 : string) (dtb_u_u615 : B_dData_dUnit.t_Unit) -> (Obj.repr ((fun (dtb_u_u620 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u623 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u611) "VUNA_BASE") dtb_u_u620) in (if (dtb_u_u623 = "") then (let dtb_u_u631 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u611) dtb_u_u620) in (let dtb_u_u639 = (((v_absolutePath_u_udirect dtb_u_u611) dtb_u_u631) dtb_u_u620) in (let dtb_u_u640 = (v_baseCandidates (Frontend_dManifest.v_manifestDir dtb_u_u639)) in ((Obj.magic (((v_firstExistingBase dtb_u_u610) dtb_u_u640) dtb_u_u640)) dtb_u_u620)))) else (let dtb_u_u648 = (((v_absolutePath_u_udirect dtb_u_u611) dtb_u_u623) dtb_u_u620) in (let dtb_u_u656 = (((v_hasManifest_u_udirect dtb_u_u610) dtb_u_u648) dtb_u_u620) in (if dtb_u_u656 then (let dtb_u_u658 = (Base_dDiag.C_Check_OkC (dtb_u_u648)) in dtb_u_u658) else (let dtb_u_u661 = (v_baseNotFound (B_dData_dList.C_List__x58__x58_ (dtb_u_u648, B_dData_dList.C_List_Nil))) in dtb_u_u661))))))))))

# 712 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_locateBase_u_udirect = (fun (nFs : string) (nEnv : string) (_u : B_dData_dUnit.t_Unit) _u_ueffTok -> (let dtb_u_u623 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_BASE") _u_ueffTok) in (if (dtb_u_u623 = "") then (let dtb_u_u631 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u639 = (((v_absolutePath_u_udirect nEnv) dtb_u_u631) _u_ueffTok) in (let dtb_u_u640 = (v_baseCandidates (Frontend_dManifest.v_manifestDir dtb_u_u639)) in ((Obj.magic (((v_firstExistingBase nFs) dtb_u_u640) dtb_u_u640)) _u_ueffTok)))) else (let dtb_u_u648 = (((v_absolutePath_u_udirect nEnv) dtb_u_u623) _u_ueffTok) in (let dtb_u_u656 = (((v_hasManifest_u_udirect nFs) dtb_u_u648) _u_ueffTok) in (if dtb_u_u656 then (let dtb_u_u658 = (Base_dDiag.C_Check_OkC (dtb_u_u648)) in dtb_u_u658) else (let dtb_u_u661 = (v_baseNotFound (B_dData_dList.C_List__x58__x58_ (dtb_u_u648, B_dData_dList.C_List_Nil))) in dtb_u_u661)))))))

# 41 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootDir = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__141; f_Root_rootPkgDir = dtb__142; f_Root_rootName = dtb__143; f_Root_rootExports = dtb__144; f_Root_rootLayerRules = dtb__145; f_Root_rootImplicitPrelude = dtb__146 } -> dtb__141
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootPkgDir = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__147; f_Root_rootPkgDir = dtb__148; f_Root_rootName = dtb__149; f_Root_rootExports = dtb__150; f_Root_rootLayerRules = dtb__151; f_Root_rootImplicitPrelude = dtb__152 } -> dtb__148
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootName = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__153; f_Root_rootPkgDir = dtb__154; f_Root_rootName = dtb__155; f_Root_rootExports = dtb__156; f_Root_rootLayerRules = dtb__157; f_Root_rootImplicitPrelude = dtb__158 } -> dtb__155
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootPackage = (fun (root : t_Root) -> (v_rootName root))

# 44 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootExports = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__159; f_Root_rootPkgDir = dtb__160; f_Root_rootName = dtb__161; f_Root_rootExports = dtb__162; f_Root_rootLayerRules = dtb__163; f_Root_rootImplicitPrelude = dtb__164 } -> dtb__162
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootLayerRules = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__165; f_Root_rootPkgDir = dtb__166; f_Root_rootName = dtb__167; f_Root_rootExports = dtb__168; f_Root_rootLayerRules = dtb__169; f_Root_rootImplicitPrelude = dtb__170 } -> dtb__169
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootImplicitPrelude = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__171; f_Root_rootPkgDir = dtb__172; f_Root_rootName = dtb__173; f_Root_rootExports = dtb__174; f_Root_rootLayerRules = dtb__175; f_Root_rootImplicitPrelude = dtb__176 } -> dtb__176
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageManifest = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__177; f_Package_packageDependencies = dtb__178; f_Package_packageDir = dtb__179 } -> dtb__177
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageDependencies = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__180; f_Package_packageDependencies = dtb__181; f_Package_packageDir = dtb__182 } -> dtb__181
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageDir = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__183; f_Package_packageDependencies = dtb__184; f_Package_packageDir = dtb__185 } -> dtb__185
  | _ -> failwith "DT: impossible branch"
))

# 431 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_collectPackageIds = (fun (package : t_Package) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (v_packageName package); B_dData_dPair.f_Pair_second = (v_packageDir package) }, (v_collectDependencyIds (v_packageDependencies package)))))
# 435 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_collectDependencyIds = (fun (mc0 : t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__186, dtb__187) -> ((B_dData_dList.v_append (v_collectPackageIds dtb__186)) (v_collectDependencyIds dtb__187))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 456 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_checkUniquePackageNames = (fun (packages : t_Package B_dData_dList.t_List) -> ((v_checkUniqueNamesGo B_dData_dList.C_List_Nil) (v_collectDependencyIds packages)))

# 471 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadPackage = (fun (dtb_u_u723 : string) (dtb_u_u724 : string) (dtb_u_u728 : string) -> ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u729 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u734 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u737 = ((((((((v_loadPackageWalk_u_udirect dtb_u_u723) dtb_u_u724) dtb_u_u729) v_pkgFuelBound) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u728) dtb_u_u734) in (let dtb_u_u739 = (match dtb_u_u737 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u741) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u741)))
  | Base_dDiag.C_Check_OkC (dtb_u_u742) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u742, B_dData_dList.C_List_Nil))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u743) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u743)))
  | Base_dDiag.C_Check_OkC (dtb_u_u744) -> (Base_dDiag.C_Check_OkC (dtb_u_u742))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u739))))))))

# 471 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadPackage_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> ((Obj.magic ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u729 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u734 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u737 = ((((((((v_loadPackageWalk_u_udirect nFs) nEnv) dtb_u_u729) v_pkgFuelBound) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dir) dtb_u_u734) in (let dtb_u_u739 = (match dtb_u_u737 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u741) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u741)))
  | Base_dDiag.C_Check_OkC (dtb_u_u742) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u742, B_dData_dList.C_List_Nil))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u743) -> (Obj.magic (Base_dDiag.C_Check_ErrC (dtb_u_u743)))
  | Base_dDiag.C_Check_OkC (dtb_u_u744) -> (Base_dDiag.C_Check_OkC (dtb_u_u742))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u739)))))))) _u_ueffTok))

# 488 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_loadMembers = (fun (dtb_u_u745 : string) (dtb_u_u746 : string) (dtb_u_u750 : string) (dtb_u_u751 : string B_dData_dList.t_List) -> (match dtb_u_u751 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u752, dtb_u_u753) -> (Obj.repr ((fun (dtb_u_u758 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u761 = ((((v_loadPackage_u_udirect dtb_u_u745) dtb_u_u746) ((Base_dSource.v_joinPath dtb_u_u750) dtb_u_u752)) dtb_u_u758) in (match dtb_u_u761 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u762) -> (let dtb_u_u764 = (Base_dDiag.C_Check_ErrC (dtb_u_u762)) in dtb_u_u764)
  | Base_dDiag.C_Check_OkC (dtb_u_u766) -> (let dtb_u_u774 = (((((v_loadMembers_u_udirect dtb_u_u745) dtb_u_u746) dtb_u_u750) dtb_u_u753) dtb_u_u758) in (let dtb_u_u776 = (match dtb_u_u774 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u778) -> (Base_dDiag.C_Check_ErrC (dtb_u_u778))
  | Base_dDiag.C_Check_OkC (dtb_u_u779) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u766, dtb_u_u779))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u776))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u781 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u782 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u781))))
  | _ -> failwith "DT: impossible branch"
))
# 488 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadMembers_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u752, dtb_u_u753) -> (let dtb_u_u761 = ((((v_loadPackage_u_udirect nFs) nEnv) ((Base_dSource.v_joinPath mc0) dtb_u_u752)) _u_ueffTok) in (match dtb_u_u761 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u762) -> (let dtb_u_u764 = (Base_dDiag.C_Check_ErrC (dtb_u_u762)) in dtb_u_u764)
  | Base_dDiag.C_Check_OkC (dtb_u_u766) -> (let dtb_u_u774 = (((((v_loadMembers_u_udirect nFs) nEnv) mc0) dtb_u_u753) _u_ueffTok) in (let dtb_u_u776 = (match dtb_u_u774 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u778) -> (Base_dDiag.C_Check_ErrC (dtb_u_u778))
  | Base_dDiag.C_Check_OkC (dtb_u_u779) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u766, dtb_u_u779))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u776))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u781 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u781)
  | _ -> failwith "DT: impossible branch"
))

# 528 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadWorkspace = (fun (dtb_u_u783 : string) (dtb_u_u784 : string) (dtb_u_u788 : string) -> (let dtb_u_u789 = (Base_dSource.v_normalizePath dtb_u_u788) in (Obj.repr ((fun (dtb_u_u794 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u797 = (((v_loadManifestAt_u_udirect dtb_u_u783) (dtb_u_u789 ^ "/vuna.toml")) dtb_u_u794) in (match dtb_u_u797 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u798) -> (let dtb_u_u800 = (Base_dDiag.C_Check_ErrC (dtb_u_u798)) in dtb_u_u800)
  | Base_dDiag.C_Check_OkC (dtb_u_u802) -> (match (dtb_u_u802).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u810 = (((((v_loadMembers_u_udirect dtb_u_u783) dtb_u_u784) dtb_u_u789) (dtb_u_u802).Frontend_dManifest.f_Manifest_manifestMembers) dtb_u_u794) in (let dtb_u_u812 = (match dtb_u_u810 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u814) -> (Base_dDiag.C_Check_ErrC (dtb_u_u814))
  | Base_dDiag.C_Check_OkC (dtb_u_u815) -> (match (v_checkUniquePackageNames dtb_u_u815) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u816) -> (Base_dDiag.C_Check_ErrC (dtb_u_u816))
  | Base_dDiag.C_Check_OkC (dtb_u_u817) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u789; f_Workspace_workspaceRoot = B_dData_dMaybe.C_Maybe_Nothing; f_Workspace_workspaceMembers = dtb_u_u815 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u812))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u818) -> (let dtb_u_u826 = ((((v_loadPackage_u_udirect dtb_u_u783) dtb_u_u784) dtb_u_u789) dtb_u_u794) in (match dtb_u_u826 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u827) -> (let dtb_u_u829 = (Base_dDiag.C_Check_ErrC (dtb_u_u827)) in dtb_u_u829)
  | Base_dDiag.C_Check_OkC (dtb_u_u831) -> (let dtb_u_u839 = (((((v_loadMembers_u_udirect dtb_u_u783) dtb_u_u784) dtb_u_u789) (dtb_u_u802).Frontend_dManifest.f_Manifest_manifestMembers) dtb_u_u794) in (let dtb_u_u841 = (match dtb_u_u839 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u843) -> (Base_dDiag.C_Check_ErrC (dtb_u_u843))
  | Base_dDiag.C_Check_OkC (dtb_u_u844) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u831, dtb_u_u844))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u845) -> (Base_dDiag.C_Check_ErrC (dtb_u_u845))
  | Base_dDiag.C_Check_OkC (dtb_u_u846) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u789; f_Workspace_workspaceRoot = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u831)); f_Workspace_workspaceMembers = dtb_u_u844 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u841))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 528 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadWorkspace_u_udirect = (fun (nFs : string) (nEnv : string) (rootBaseDir : string) _u_ueffTok -> (let dtb_u_u789 = (Base_dSource.v_normalizePath rootBaseDir) in (let dtb_u_u797 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u789 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u797 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u798) -> (let dtb_u_u800 = (Base_dDiag.C_Check_ErrC (dtb_u_u798)) in dtb_u_u800)
  | Base_dDiag.C_Check_OkC (dtb_u_u802) -> (match (dtb_u_u802).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u810 = (((((v_loadMembers_u_udirect nFs) nEnv) dtb_u_u789) (dtb_u_u802).Frontend_dManifest.f_Manifest_manifestMembers) _u_ueffTok) in (let dtb_u_u812 = (match dtb_u_u810 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u814) -> (Base_dDiag.C_Check_ErrC (dtb_u_u814))
  | Base_dDiag.C_Check_OkC (dtb_u_u815) -> (match (v_checkUniquePackageNames dtb_u_u815) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u816) -> (Base_dDiag.C_Check_ErrC (dtb_u_u816))
  | Base_dDiag.C_Check_OkC (dtb_u_u817) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u789; f_Workspace_workspaceRoot = B_dData_dMaybe.C_Maybe_Nothing; f_Workspace_workspaceMembers = dtb_u_u815 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u812))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u818) -> (let dtb_u_u826 = ((((v_loadPackage_u_udirect nFs) nEnv) dtb_u_u789) _u_ueffTok) in (match dtb_u_u826 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u827) -> (let dtb_u_u829 = (Base_dDiag.C_Check_ErrC (dtb_u_u827)) in dtb_u_u829)
  | Base_dDiag.C_Check_OkC (dtb_u_u831) -> (let dtb_u_u839 = (((((v_loadMembers_u_udirect nFs) nEnv) dtb_u_u789) (dtb_u_u802).Frontend_dManifest.f_Manifest_manifestMembers) _u_ueffTok) in (let dtb_u_u841 = (match dtb_u_u839 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u843) -> (Base_dDiag.C_Check_ErrC (dtb_u_u843))
  | Base_dDiag.C_Check_OkC (dtb_u_u844) -> (match (v_checkUniquePackageNames (B_dData_dList.C_List__x58__x58_ (dtb_u_u831, dtb_u_u844))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u845) -> (Base_dDiag.C_Check_ErrC (dtb_u_u845))
  | Base_dDiag.C_Check_OkC (dtb_u_u846) -> (Base_dDiag.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u789; f_Workspace_workspaceRoot = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u831)); f_Workspace_workspaceMembers = dtb_u_u844 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u841))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 566 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspacePackages = (fun (dtb_u_u847 : string) (dtb_u_u848 : string) (dtb_u_u852 : string) -> (Obj.repr ((fun (dtb_u_u857 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u860 = ((((v_loadWorkspace_u_udirect dtb_u_u847) dtb_u_u848) dtb_u_u852) dtb_u_u857) in (let dtb_u_u862 = (match dtb_u_u860 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u864) -> (Base_dDiag.C_Check_ErrC (dtb_u_u864))
  | Base_dDiag.C_Check_OkC (dtb_u_u865) -> (Base_dDiag.C_Check_OkC ((v_workspaceAllPackages dtb_u_u865)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u862))))))

# 566 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspacePackages_u_udirect = (fun (nFs : string) (nEnv : string) (rootBaseDir : string) _u_ueffTok -> (let dtb_u_u860 = ((((v_loadWorkspace_u_udirect nFs) nEnv) rootBaseDir) _u_ueffTok) in (let dtb_u_u862 = (match dtb_u_u860 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u864) -> (Base_dDiag.C_Check_ErrC (dtb_u_u864))
  | Base_dDiag.C_Check_OkC (dtb_u_u865) -> (Base_dDiag.C_Check_OkC ((v_workspaceAllPackages dtb_u_u865)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u862)))

# 589 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_dependencyRootOf = (fun (package : t_Package) -> { f_Root_rootDir = ((v_packageDir package) ^ "/lib"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = (v_packageName package); f_Root_rootExports = (v_packageExports package); f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitPrelude = (v_packageImplicitPrelude package) })

# 579 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceContext = (fun (workspace : t_Workspace) -> { f_PackageContext_contextDir = (workspace).f_Workspace_workspaceDir; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = ((B_dData_dList.v_map v_dependencyRootOf) (v_workspaceMembersOf workspace)); f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false })

# 603 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_dependencyRoots = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (if ((B_dData_dList.v_memName (v_packageName dtb__229)) mc0) then ((v_dependencyRoots mc0) dtb__230) else (match ((v_dependencyRoots (B_dData_dList.C_List__x58__x58_ ((v_packageName dtb__229), mc0))) (v_packageDependencies dtb__229)) with
  | { B_dData_dPair.f_Pair_first = dtb__231; B_dData_dPair.f_Pair_second = dtb__232 } -> (match ((v_dependencyRoots dtb__231) dtb__230) with
  | { B_dData_dPair.f_Pair_first = dtb__233; B_dData_dPair.f_Pair_second = dtb__234 } -> { B_dData_dPair.f_Pair_first = dtb__233; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__232) (B_dData_dList.C_List__x58__x58_ ((v_dependencyRootOf dtb__229), dtb__234))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageRoots = (fun (package : t_Package) -> (let selfName = (v_packageName package) in (let selfRoot = { f_Root_rootDir = ((v_packageDir package) ^ "/lib"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = selfName; f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitPrelude = (v_packageImplicitPrelude package) } in (match ((v_dependencyRoots (B_dData_dList.C_List__x58__x58_ (selfName, B_dData_dList.C_List_Nil))) (package).f_Package_packageDependencies) with
  | { B_dData_dPair.f_Pair_first = dtb__235; B_dData_dPair.f_Pair_second = dtb__236 } -> (B_dData_dList.C_List__x58__x58_ (selfRoot, dtb__236))
  | _ -> failwith "DT: impossible branch"
))))

# 632 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageEntry = (fun (package : t_Package) -> ((v_packageDir package) ^ "/app/Main.vuna"))

# 636 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageContext = (fun (package : t_Package) -> { f_PackageContext_contextDir = (v_packageDir package); f_PackageContext_contextPackage = (B_dData_dMaybe.C_Maybe_Just (package)); f_PackageContext_contextRoots = (v_packageRoots package); f_PackageContext_contextPackageName = (v_packageName package); f_PackageContext_contextRelease = false })

# 733 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseOnlyContext = (fun (dtb_u_u883 : string) (dtb_u_u884 : string) (dtb_u_u888 : string) -> (Obj.repr ((fun (dtb_u_u893 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u896 = ((((v_loadPackage_u_udirect dtb_u_u883) dtb_u_u884) dtb_u_u888) dtb_u_u893) in (let dtb_u_u898 = (match dtb_u_u896 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u900) -> (Base_dDiag.C_Check_ErrC (dtb_u_u900))
  | Base_dDiag.C_Check_OkC (dtb_u_u901) -> (Base_dDiag.C_Check_OkC ({ f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = (B_dData_dList.C_List__x58__x58_ ((v_dependencyRootOf dtb_u_u901), B_dData_dList.C_List_Nil)); f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u898))))))

# 733 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseOnlyContext_u_udirect = (fun (nFs : string) (nEnv : string) (base : string) _u_ueffTok -> (let dtb_u_u896 = ((((v_loadPackage_u_udirect nFs) nEnv) base) _u_ueffTok) in (let dtb_u_u898 = (match dtb_u_u896 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u900) -> (Base_dDiag.C_Check_ErrC (dtb_u_u900))
  | Base_dDiag.C_Check_OkC (dtb_u_u901) -> (Base_dDiag.C_Check_OkC ({ f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = (B_dData_dList.C_List__x58__x58_ ((v_dependencyRootOf dtb_u_u901), B_dData_dList.C_List_Nil)); f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u898)))

# 746 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextAt = (fun (dtb_u_u902 : string) (dtb_u_u903 : string) (dtb_u_u907 : string) -> (Obj.repr ((fun (dtb_u_u912 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u915 = (((v_findManifestDirMaybe_u_udirect dtb_u_u902) dtb_u_u907) dtb_u_u912) in (match dtb_u_u915 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u916) -> (let dtb_u_u924 = (((v_loadManifestAt_u_udirect dtb_u_u902) (dtb_u_u916 ^ "/vuna.toml")) dtb_u_u912) in (match dtb_u_u924 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u925) -> (let dtb_u_u927 = (Base_dDiag.C_Check_ErrC (dtb_u_u925)) in dtb_u_u927)
  | Base_dDiag.C_Check_OkC (dtb_u_u929) -> (match (dtb_u_u929).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u937 = ((((v_loadWorkspace_u_udirect dtb_u_u902) dtb_u_u903) dtb_u_u916) dtb_u_u912) in (let dtb_u_u939 = (match dtb_u_u937 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u941) -> (Base_dDiag.C_Check_ErrC (dtb_u_u941))
  | Base_dDiag.C_Check_OkC (dtb_u_u942) -> (Base_dDiag.C_Check_OkC ((v_workspaceContext dtb_u_u942)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u939))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u943) -> (let dtb_u_u951 = ((((v_loadPackage_u_udirect dtb_u_u902) dtb_u_u903) dtb_u_u916) dtb_u_u912) in (let dtb_u_u953 = (match dtb_u_u951 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u955) -> (Base_dDiag.C_Check_ErrC (dtb_u_u955))
  | Base_dDiag.C_Check_OkC (dtb_u_u956) -> (Base_dDiag.C_Check_OkC ((v_packageContext dtb_u_u956)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u953))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u964 = ((((v_locateBase_u_udirect dtb_u_u902) dtb_u_u903) B_dData_dUnit.C_Unit_MkUnit) dtb_u_u912) in (match dtb_u_u964 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u965) -> (let dtb_u_u967 = (Base_dDiag.C_Check_ErrC (dtb_u_u965)) in dtb_u_u967)
  | Base_dDiag.C_Check_OkC (dtb_u_u969) -> ((Obj.magic (((v_baseOnlyContext dtb_u_u902) dtb_u_u903) dtb_u_u969)) dtb_u_u912)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 746 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextAt_u_udirect = (fun (nFs : string) (nEnv : string) (start : string) _u_ueffTok -> (let dtb_u_u915 = (((v_findManifestDirMaybe_u_udirect nFs) start) _u_ueffTok) in (match dtb_u_u915 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u916) -> (let dtb_u_u924 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u916 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u924 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u925) -> (let dtb_u_u927 = (Base_dDiag.C_Check_ErrC (dtb_u_u925)) in dtb_u_u927)
  | Base_dDiag.C_Check_OkC (dtb_u_u929) -> (match (dtb_u_u929).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u937 = ((((v_loadWorkspace_u_udirect nFs) nEnv) dtb_u_u916) _u_ueffTok) in (let dtb_u_u939 = (match dtb_u_u937 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u941) -> (Base_dDiag.C_Check_ErrC (dtb_u_u941))
  | Base_dDiag.C_Check_OkC (dtb_u_u942) -> (Base_dDiag.C_Check_OkC ((v_workspaceContext dtb_u_u942)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u939))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u943) -> (let dtb_u_u951 = ((((v_loadPackage_u_udirect nFs) nEnv) dtb_u_u916) _u_ueffTok) in (let dtb_u_u953 = (match dtb_u_u951 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u955) -> (Base_dDiag.C_Check_ErrC (dtb_u_u955))
  | Base_dDiag.C_Check_OkC (dtb_u_u956) -> (Base_dDiag.C_Check_OkC ((v_packageContext dtb_u_u956)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u953))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u964 = ((((v_locateBase_u_udirect nFs) nEnv) B_dData_dUnit.C_Unit_MkUnit) _u_ueffTok) in (match dtb_u_u964 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u965) -> (let dtb_u_u967 = (Base_dDiag.C_Check_ErrC (dtb_u_u965)) in dtb_u_u967)
  | Base_dDiag.C_Check_OkC (dtb_u_u969) -> ((Obj.magic (((v_baseOnlyContext nFs) nEnv) dtb_u_u969)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 782 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForFile = (fun (dtb_u_u970 : string) (dtb_u_u971 : string) (dtb_u_u975 : string) -> (Obj.repr ((fun (dtb_u_u980 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u983 = (((v_absolutePath_u_udirect dtb_u_u971) dtb_u_u975) dtb_u_u980) in ((Obj.magic (((v_contextAt dtb_u_u970) dtb_u_u971) (Frontend_dManifest.v_manifestDir dtb_u_u983))) dtb_u_u980))))))

# 782 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForFile_u_udirect = (fun (nFs : string) (nEnv : string) (path : string) _u_ueffTok -> (let dtb_u_u983 = (((v_absolutePath_u_udirect nEnv) path) _u_ueffTok) in ((Obj.magic (((v_contextAt nFs) nEnv) (Frontend_dManifest.v_manifestDir dtb_u_u983))) _u_ueffTok)))

# 791 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForDir = (fun (dtb_u_u984 : string) (dtb_u_u985 : string) (dtb_u_u989 : string) -> (Obj.repr ((fun (dtb_u_u994 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u997 = (((v_absolutePath_u_udirect dtb_u_u985) dtb_u_u989) dtb_u_u994) in ((Obj.magic (((v_contextAt dtb_u_u984) dtb_u_u985) dtb_u_u997)) dtb_u_u994))))))

# 791 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForDir_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (let dtb_u_u997 = (((v_absolutePath_u_udirect nEnv) dir) _u_ueffTok) in ((Obj.magic (((v_contextAt nFs) nEnv) dtb_u_u997)) _u_ueffTok)))

# 64 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextDir = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__265; f_PackageContext_contextPackage = dtb__266; f_PackageContext_contextRoots = dtb__267; f_PackageContext_contextPackageName = dtb__268; f_PackageContext_contextRelease = dtb__269 } -> dtb__265
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackage = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__270; f_PackageContext_contextPackage = dtb__271; f_PackageContext_contextRoots = dtb__272; f_PackageContext_contextPackageName = dtb__273; f_PackageContext_contextRelease = dtb__274 } -> dtb__271
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextRoots = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__275; f_PackageContext_contextPackage = dtb__276; f_PackageContext_contextRoots = dtb__277; f_PackageContext_contextPackageName = dtb__278; f_PackageContext_contextRelease = dtb__279 } -> dtb__277
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackageName = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__280; f_PackageContext_contextPackage = dtb__281; f_PackageContext_contextRoots = dtb__282; f_PackageContext_contextPackageName = dtb__283; f_PackageContext_contextRelease = dtb__284 } -> dtb__283
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextRelease = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__285; f_PackageContext_contextPackage = dtb__286; f_PackageContext_contextRoots = dtb__287; f_PackageContext_contextPackageName = dtb__288; f_PackageContext_contextRelease = dtb__289 } -> dtb__289
  | _ -> failwith "DT: impossible branch"
))

# 508 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceDir = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__290; f_Workspace_workspaceRoot = dtb__291; f_Workspace_workspaceMembers = dtb__292 } -> dtb__290
  | _ -> failwith "DT: impossible branch"
))

# 509 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceRoot = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__293; f_Workspace_workspaceRoot = dtb__294; f_Workspace_workspaceMembers = dtb__295 } -> dtb__294
  | _ -> failwith "DT: impossible branch"
))

# 510 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceMembers = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__296; f_Workspace_workspaceRoot = dtb__297; f_Workspace_workspaceMembers = dtb__298 } -> dtb__298
  | _ -> failwith "DT: impossible branch"
))
