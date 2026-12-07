open Vuna_runtime
type t_RootKind = C_RootKind_RootLib | C_RootKind_RootApp
and t_Root = { f_Root_rootDir : string; f_Root_rootPkgDir : string; f_Root_rootName : string; f_Root_rootExports : string Core.t_List B_dData_dMaybe.t_Maybe; f_Root_rootLayerRules : Frontend_dManifest.t_Layer Core.t_List; f_Root_rootKind : t_RootKind }
and t_Package = { f_Package_packageManifest : Frontend_dManifest.t_Manifest; f_Package_packageDependencies : t_Package Core.t_List; f_Package_packageAppDependencies : Frontend_dManifest.t_Dependency Core.t_List; f_Package_packageTestDependencies : Frontend_dManifest.t_Dependency Core.t_List; f_Package_packageDir : string }
and t_PackageContext = { f_PackageContext_contextDir : string; f_PackageContext_contextPackage : t_Package B_dData_dMaybe.t_Maybe; f_PackageContext_contextRoots : t_Root Core.t_List; f_PackageContext_contextAppRoots : t_Root Core.t_List; f_PackageContext_contextPackageName : string; f_PackageContext_contextRelease : bool }
and t_Workspace = { f_Workspace_workspaceDir : string; f_Workspace_workspaceRoot : t_Package B_dData_dMaybe.t_Maybe; f_Workspace_workspaceMembers : t_Package Core.t_List }

# 84 "Vunac/Frontend/Packages/Pkg.vuna"
let v_rootLayers = (fun (mc0 : t_Root) -> (match mc0 with
  | { f_Root_rootDir = dtb__0; f_Root_rootPkgDir = dtb__1; f_Root_rootName = dtb__2; f_Root_rootExports = dtb__3; f_Root_rootLayerRules = dtb__4; f_Root_rootKind = dtb__5 } -> dtb__4
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextPackageOf = (fun (ctx : t_PackageContext) -> (ctx).f_PackageContext_contextPackage)

# 97 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextWithPackageName = (fun (pkg : string) (ctx : t_PackageContext) -> { ctx with f_PackageContext_contextPackageName = pkg })

# 158 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextWithRelease = (fun (release : bool) (ctx : t_PackageContext) -> { ctx with f_PackageContext_contextRelease = release })

# 161 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageName = (fun (package : t_Package) -> (match ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> dtb__6
  | _ -> failwith "DT: impossible branch"
))

# 167 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageExports = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestExports)

# 170 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageLayers = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestLayers)

# 179 "Vunac/Frontend/Packages/Pkg.vuna"
let v_absolutePath = (fun (dtb_u_u17 : string) (dtb_u_u20 : string) -> (Obj.repr ((fun (dtb_u_u25 : Core.t_EffUnit) -> (let dtb_u_u26 = Obj.obj ((if ((B_dData_dString.v_startsWith "/") dtb_u_u20) then (let dtb_u_u29 = (Base_dLoc.v_normalizePath dtb_u_u20) in (Obj.repr ((fun (dtb_u_u30 : Core.t_EffUnit) -> dtb_u_u29)))) else (Obj.repr ((fun (dtb_u_u35 : Core.t_EffUnit) -> (let dtb_u_u38 = ((B_dEffect_dEnv.v_envGetCwd_u_udirect dtb_u_u17) dtb_u_u35) in (let dtb_u_u40 = (Base_dLoc.v_normalizePath (String.concat "" [dtb_u_u38; "/"; dtb_u_u20])) in dtb_u_u40))))))) in (let dtb_u_u42 = (dtb_u_u26 dtb_u_u25) in (((B_dEffect_dEnv.v_envRealPath_u_udirect dtb_u_u17) dtb_u_u42) dtb_u_u25)))))))

# 179 "Vunac/Frontend/Packages/Pkg.vuna"
let v_absolutePath_u_udirect = (fun (nEnv : string) (path : string) _u_ueffTok -> (let dtb_u_u26 = Obj.obj ((if ((B_dData_dString.v_startsWith "/") path) then (let dtb_u_u29 = (Base_dLoc.v_normalizePath path) in (Obj.repr ((fun (dtb_u_u30 : Core.t_EffUnit) -> dtb_u_u29)))) else (Obj.repr ((fun (dtb_u_u35 : Core.t_EffUnit) -> (let dtb_u_u38 = ((B_dEffect_dEnv.v_envGetCwd_u_udirect nEnv) dtb_u_u35) in (let dtb_u_u40 = (Base_dLoc.v_normalizePath (String.concat "" [dtb_u_u38; "/"; path])) in dtb_u_u40))))))) in (let dtb_u_u42 = (dtb_u_u26 _u_ueffTok) in (((B_dEffect_dEnv.v_envRealPath_u_udirect nEnv) dtb_u_u42) _u_ueffTok))))

# 191 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_joinPathsText = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__11, dtb__12) -> (match dtb__12 with
  | Core.C_List_Nil -> dtb__11
  | _ -> (String.concat "" [dtb__11; ", "; (v_joinPathsText dtb__12)])
)
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_findWorkspaceUp = (fun (dtb_u_u46 : string) (dtb_u_u49 : int) (dtb_u_u50 : string) (dtb_u_u51 : string) -> (if (dtb_u_u49 <= 0) then (let dtb_u_u53 = dtb_u_u51 in (Obj.repr ((fun (dtb_u_u54 : Core.t_EffUnit) -> dtb_u_u53)))) else (Obj.repr ((fun (dtb_u_u59 : Core.t_EffUnit) -> (let dtb_u_u62 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u46) (dtb_u_u50 ^ "/vuna.toml")) dtb_u_u59) in (if dtb_u_u62 then (let dtb_u_u70 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u46) (dtb_u_u50 ^ "/vuna.toml")) dtb_u_u59) in (match ((Frontend_dManifest.v_parseManifest (dtb_u_u50 ^ "/vuna.toml")) dtb_u_u70) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u71) -> (if (dtb_u_u71).Frontend_dManifest.f_Manifest_manifestIsWorkspace then (let dtb_u_u73 = dtb_u_u50 in dtb_u_u73) else (((((v_workspaceUp_u_udirect dtb_u_u46) dtb_u_u49) dtb_u_u50) dtb_u_u51) dtb_u_u59))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u75) -> (((((v_workspaceUp_u_udirect dtb_u_u46) dtb_u_u49) dtb_u_u50) dtb_u_u51) dtb_u_u59)
  | _ -> failwith "DT: impossible branch"
)) else (((((v_workspaceUp_u_udirect dtb_u_u46) dtb_u_u49) dtb_u_u50) dtb_u_u51) dtb_u_u59))))))))
# 226 "Vunac/Frontend/Packages/Pkg.vuna"
and v_workspaceUp = (fun (dtb_u_u76 : string) (dtb_u_u79 : int) (dtb_u_u80 : string) (dtb_u_u81 : string) -> (let dtb_u_u82 = (Base_dStore.v_storeParentPathOf dtb_u_u80) in (if (dtb_u_u82 = dtb_u_u80) then (let dtb_u_u84 = dtb_u_u81 in (Obj.repr ((fun (dtb_u_u85 : Core.t_EffUnit) -> dtb_u_u84)))) else ((((v_findWorkspaceUp dtb_u_u76) (dtb_u_u79 - 1)) dtb_u_u82) dtb_u_u81))))
# 210 "Vunac/Frontend/Packages/Pkg.vuna"
and v_findWorkspaceUp_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (start : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u53 = start in dtb_u_u53) else (let dtb_u_u62 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (if dtb_u_u62 then (let dtb_u_u70 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (match ((Frontend_dManifest.v_parseManifest (dir ^ "/vuna.toml")) dtb_u_u70) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u71) -> (if (dtb_u_u71).Frontend_dManifest.f_Manifest_manifestIsWorkspace then (let dtb_u_u73 = dir in dtb_u_u73) else (((((v_workspaceUp_u_udirect nFs) fuel) dir) start) _u_ueffTok))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u75) -> (((((v_workspaceUp_u_udirect nFs) fuel) dir) start) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (((((v_workspaceUp_u_udirect nFs) fuel) dir) start) _u_ueffTok)))))
# 226 "Vunac/Frontend/Packages/Pkg.vuna"
and v_workspaceUp_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (start : string) _u_ueffTok -> (let dtb_u_u82 = (Base_dStore.v_storeParentPathOf dir) in (if (dtb_u_u82 = dir) then (let dtb_u_u84 = start in dtb_u_u84) else (((((v_findWorkspaceUp_u_udirect nFs) (fuel - 1)) dtb_u_u82) start) _u_ueffTok))))

# 204 "Vunac/Frontend/Packages/Pkg.vuna"
let v_projectRootAbsEff = (fun (nFs : string) (start : string) -> (let base = (Base_dLoc.v_normalizePath start) in ((((v_findWorkspaceUp nFs) ((2 * (String.length base)) + 4)) base) base)))

# 204 "Vunac/Frontend/Packages/Pkg.vuna"
let v_projectRootAbsEff_u_udirect = (fun (nFs : string) (start : string) _u_ueffTok -> (let dtb_u_u90 = (Base_dLoc.v_normalizePath start) in (((((v_findWorkspaceUp_u_udirect nFs) ((2 * (String.length dtb_u_u90)) + 4)) dtb_u_u90) dtb_u_u90) _u_ueffTok)))

# 198 "Vunac/Frontend/Packages/Pkg.vuna"
let v_projectRootEff = (fun (dtb_u_u91 : string) (dtb_u_u92 : string) (dtb_u_u96 : string) -> (Obj.repr ((fun (dtb_u_u101 : Core.t_EffUnit) -> (let dtb_u_u104 = (((v_absolutePath_u_udirect dtb_u_u92) dtb_u_u96) dtb_u_u101) in (((v_projectRootAbsEff_u_udirect dtb_u_u91) dtb_u_u104) dtb_u_u101))))))

# 198 "Vunac/Frontend/Packages/Pkg.vuna"
let v_projectRootEff_u_udirect = (fun (nFs : string) (nEnv : string) (start : string) _u_ueffTok -> (let dtb_u_u104 = (((v_absolutePath_u_udirect nEnv) start) _u_ueffTok) in (((v_projectRootAbsEff_u_udirect nFs) dtb_u_u104) _u_ueffTok)))

# 233 "Vunac/Frontend/Packages/Pkg.vuna"
let v_pkgStoreRootOf = (fun (projectRoot : string) -> (projectRoot ^ "/.vuna/packages"))

# 238 "Vunac/Frontend/Packages/Pkg.vuna"
let v_loadManifestAt = (fun (dtb_u_u106 : string) (dtb_u_u109 : string) -> (Obj.repr ((fun (dtb_u_u114 : Core.t_EffUnit) -> (let dtb_u_u117 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u106) dtb_u_u109) dtb_u_u114) in (if dtb_u_u117 then (let dtb_u_u125 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u106) dtb_u_u109) dtb_u_u114) in (let dtb_u_u127 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u109) dtb_u_u125) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u129) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u129))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u130) -> (match (Frontend_dManifest.v_validateManifest dtb_u_u130) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u131) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u131))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u132) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u132))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u127)) else (let dtb_u_u134 = (((Base_dErrorCatalog_dPackage.v_pkgPath1 dtb_u_u109) (Base_dErrorCatalog_dPackage.C_PkgError_MissingManifest ((Base_dLoc.v_normalizePath (Frontend_dManifest.v_manifestDir dtb_u_u109))))) (Base_dLoc.v_normalizePath (Frontend_dManifest.v_manifestDir dtb_u_u109))) in dtb_u_u134)))))))

# 238 "Vunac/Frontend/Packages/Pkg.vuna"
let v_loadManifestAt_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u117 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u117 then (let dtb_u_u125 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u127 = (match ((Frontend_dManifest.v_parseManifest path) dtb_u_u125) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u129) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u129))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u130) -> (match (Frontend_dManifest.v_validateManifest dtb_u_u130) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u131) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u131))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u132) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u132))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u127)) else (let dtb_u_u134 = (((Base_dErrorCatalog_dPackage.v_pkgPath1 path) (Base_dErrorCatalog_dPackage.C_PkgError_MissingManifest ((Base_dLoc.v_normalizePath (Frontend_dManifest.v_manifestDir path))))) (Base_dLoc.v_normalizePath (Frontend_dManifest.v_manifestDir path))) in dtb_u_u134))))

# 256 "Vunac/Frontend/Packages/Pkg.vuna"
let v_manifestNameString = (fun (manifest : Frontend_dManifest.t_Manifest) -> (match (manifest).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> dtb__29
  | _ -> failwith "DT: impossible branch"
))

# 264 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_memStackDir = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__30, dtb__31) -> (if (((Core.v__x61__x61_ _uctx0) (B_dData_dTuple_dOps.v_firstOf dtb__30)) mc0) then true else (((v_memStackDir _uctx0) mc0) dtb__31))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_cyclePrefix = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__32, dtb__33) -> (if (((Core.v__x61__x61_ _uctx0) (B_dData_dTuple_dOps.v_firstOf dtb__32)) mc0) then (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__32, Core.C_List_Nil)))) else (match (((v_cyclePrefix _uctx0) mc0) dtb__33) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__32, dtb__34))))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 278 "Vunac/Frontend/Packages/Pkg.vuna"
let v_cycleMessage = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> (match (((v_cyclePrefix B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) mc0) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ("pkg: dependency cycle at " ^ mc0)
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> ("pkg: dependency cycle: " ^ (Base_dLoc.v_joinArrows ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (B_dData_dList.v_reverse dtb__36))) (Core.C_List__x58__x58_ (dtb__35, Core.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ("pkg: dependency cycle at " ^ mc0)
  | _ -> failwith "DT: impossible branch"
))

# 286 "Vunac/Frontend/Packages/Pkg.vuna"
let v_dependencyNameOk = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (((Core.v__x61__x61_ _uctx0) dtb__37) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vunac/Frontend/Packages/Pkg.vuna"
let v_mismatchMessage = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> (String.concat "" ["pkg: dependency "; dtb__38; " expects package name "; dtb__38; " but found "; mc1])
  | B_dData_dMaybe.C_Maybe_Nothing -> "pkg: package name mismatch"
  | _ -> failwith "DT: impossible branch"
))

# 337 "Vunac/Frontend/Packages/Pkg.vuna"
let v_originRecordPath = (fun (dir : string) -> (dir ^ "/.origin"))

# 344 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_keepOriginLines = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__39, dtb__40) -> (let t = (B_dData_dString.v_trim dtb__39) in (if (t = "") then (v_keepOriginLines dtb__40) else (Core.C_List__x58__x58_ (t, (v_keepOriginLines dtb__40)))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 341 "Vunac/Frontend/Packages/Pkg.vuna"
let v_originLines = (fun (originText : string) -> (v_keepOriginLines ((B_dData_dString.v_split "\n") originText)))

# 351 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_originHas = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__41, dtb__42) -> (if (dtb__41 = mc0) then true else ((v_originHas mc0) dtb__42))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 355 "Vunac/Frontend/Packages/Pkg.vuna"
let v_originDetail = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> (String.concat "" ["declared "; mc0; ", store recorded no source"])
  | _ -> (String.concat "" ["declared "; mc0; ", store recorded "; ((B_dData_dString.v_join ", ") mc1)])
))

# 360 "Vunac/Frontend/Packages/Pkg.vuna"
let v_originRecorded = (fun (dep : Frontend_dManifest.t_Dependency) (originText : string) -> ((v_originHas (Frontend_dManifest.v_depSourceText (Frontend_dManifest.v_depSourceOf dep))) (v_originLines originText)))

# 365 "Vunac/Frontend/Packages/Pkg.vuna"
let v_provenanceDiagnostic = (fun (dep : Frontend_dManifest.t_Dependency) (originText : string) -> (let declared = (Frontend_dManifest.v_depSourceText (Frontend_dManifest.v_depSourceOf dep)) in (let detail = ((v_originDetail declared) (v_originLines originText)) in ((Base_dDiagnostic.v_withAbsent Base_dDiagnostic.C_NoSourceReason_NsPackageGraph) ((Base_dErrorCatalog_dPackage.v_pkgMsg (Base_dErrorCatalog_dPackage.C_PkgError_ProvenanceMismatch ((Frontend_dManifest.v_depAliasOf dep), detail))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) detail)) 0) (Frontend_dManifest.v_depAliasOf dep)))))))

# 378 "Vunac/Frontend/Packages/Pkg.vuna"
let v_verifyProvenanceEff = (fun (dtb_u_u184 : string) (dtb_u_u187 : Frontend_dManifest.t_Dependency) (dtb_u_u188 : string) -> (let dtb_u_u189 = (v_originRecordPath dtb_u_u188) in (Obj.repr ((fun (dtb_u_u194 : Core.t_EffUnit) -> (let dtb_u_u197 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u184) dtb_u_u189) dtb_u_u194) in (if dtb_u_u197 then (let dtb_u_u205 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u184) dtb_u_u189) dtb_u_u194) in (if ((v_originRecorded dtb_u_u187) dtb_u_u205) then (let dtb_u_u207 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u207) else (let dtb_u_u210 = (Base_dDiagnostic.C_Check_ErrC (((v_provenanceDiagnostic dtb_u_u187) dtb_u_u205))) in dtb_u_u210))) else (let dtb_u_u213 = (Base_dDiagnostic.C_Check_ErrC (((v_provenanceDiagnostic dtb_u_u187) ""))) in dtb_u_u213))))))))

# 378 "Vunac/Frontend/Packages/Pkg.vuna"
let v_verifyProvenanceEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) _u_ueffTok -> (let dtb_u_u189 = (v_originRecordPath dir) in (let dtb_u_u197 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u189) _u_ueffTok) in (if dtb_u_u197 then (let dtb_u_u205 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u189) _u_ueffTok) in (if ((v_originRecorded dep) dtb_u_u205) then (let dtb_u_u207 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u207) else (let dtb_u_u210 = (Base_dDiagnostic.C_Check_ErrC (((v_provenanceDiagnostic dep) dtb_u_u205))) in dtb_u_u210))) else (let dtb_u_u213 = (Base_dDiagnostic.C_Check_ErrC (((v_provenanceDiagnostic dep) ""))) in dtb_u_u213)))))

# 392 "Vunac/Frontend/Packages/Pkg.vuna"
let v_verifyIdentityEff = (fun (dtb_u_u215 : string) (dtb_u_u218 : Frontend_dManifest.t_Dependency) (dtb_u_u219 : string) (dtb_u_u220 : Frontend_dManifest.t_Manifest) -> (match (Frontend_dManifest.v_depIdentityOf dtb_u_u218) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u222 = (Base_dDiagnostic.C_Check_OkC (0)) in (Obj.repr ((fun (dtb_u_u223 : Core.t_EffUnit) -> dtb_u_u222))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u224) -> (Obj.repr ((fun (dtb_u_u229 : Core.t_EffUnit) -> (let dtb_u_u232 = ((((Frontend_dPackages_dContent.v_packageSourceEff_u_udirect dtb_u_u215) dtb_u_u219) dtb_u_u220) dtb_u_u229) in (match dtb_u_u232 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u233) -> (let dtb_u_u235 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u233)) in dtb_u_u235)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u237) -> (let dtb_u_u238 = (Frontend_dPackages_dContent.v_identityHashOf dtb_u_u237) in (if ((Frontend_dPackages_dContent.v_normalizeHash dtb_u_u224) = dtb_u_u238) then (let dtb_u_u240 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u240) else (let dtb_u_u242 = (String.concat "" ["declared "; dtb_u_u224; ", actual "; dtb_u_u238]) in (let dtb_u_u244 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_IdentityMismatch ((Frontend_dManifest.v_depAliasOf dtb_u_u218), dtb_u_u242))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) dtb_u_u242)) 0) (Frontend_dManifest.v_depAliasOf dtb_u_u218))) in dtb_u_u244))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 392 "Vunac/Frontend/Packages/Pkg.vuna"
let v_verifyIdentityEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) (manifest : Frontend_dManifest.t_Manifest) _u_ueffTok -> (match (Frontend_dManifest.v_depIdentityOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u222 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u222)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u224) -> (let dtb_u_u232 = ((((Frontend_dPackages_dContent.v_packageSourceEff_u_udirect nFs) dir) manifest) _u_ueffTok) in (match dtb_u_u232 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u233) -> (let dtb_u_u235 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u233)) in dtb_u_u235)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u237) -> (let dtb_u_u238 = (Frontend_dPackages_dContent.v_identityHashOf dtb_u_u237) in (if ((Frontend_dPackages_dContent.v_normalizeHash dtb_u_u224) = dtb_u_u238) then (let dtb_u_u240 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u240) else (let dtb_u_u242 = (String.concat "" ["declared "; dtb_u_u224; ", actual "; dtb_u_u238]) in (let dtb_u_u244 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_IdentityMismatch ((Frontend_dManifest.v_depAliasOf dep), dtb_u_u242))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) dtb_u_u242)) 0) (Frontend_dManifest.v_depAliasOf dep))) in dtb_u_u244))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 413 "Vunac/Frontend/Packages/Pkg.vuna"
let v_verifyPathHashEff = (fun (dtb_u_u246 : string) (dtb_u_u249 : Frontend_dManifest.t_Dependency) (dtb_u_u250 : string) -> (match (Frontend_dManifest.v_depHashOf dtb_u_u249) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u252 = (Base_dDiagnostic.C_Check_OkC (0)) in (Obj.repr ((fun (dtb_u_u253 : Core.t_EffUnit) -> dtb_u_u252))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u254) -> (Obj.repr ((fun (dtb_u_u259 : Core.t_EffUnit) -> (let dtb_u_u262 = (((Frontend_dPackages_dContent.v_packageFilesEff_u_udirect dtb_u_u246) dtb_u_u250) dtb_u_u259) in (match dtb_u_u262 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u263) -> (let dtb_u_u265 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u263)) in dtb_u_u265)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u267) -> (let dtb_u_u268 = (Frontend_dPackages_dContent.v_contentHashOf { Frontend_dCanonical_dPkg.f_PackageSource_psName = ""; Frontend_dCanonical_dPkg.f_PackageSource_psExports = Core.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psDeps = Core.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psFiles = dtb_u_u267 }) in (if ((Frontend_dPackages_dContent.v_verifyHash dtb_u_u254) dtb_u_u268) then (let dtb_u_u270 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u270) else (let dtb_u_u272 = (String.concat "" ["declared "; dtb_u_u254; ", actual "; dtb_u_u268]) in (let dtb_u_u274 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_HashMismatch ((Frontend_dManifest.v_depAliasOf dtb_u_u249), dtb_u_u272))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) dtb_u_u272)) 0) (Frontend_dManifest.v_depAliasOf dtb_u_u249))) in dtb_u_u274))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 413 "Vunac/Frontend/Packages/Pkg.vuna"
let v_verifyPathHashEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) _u_ueffTok -> (match (Frontend_dManifest.v_depHashOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u252 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u252)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u254) -> (let dtb_u_u262 = (((Frontend_dPackages_dContent.v_packageFilesEff_u_udirect nFs) dir) _u_ueffTok) in (match dtb_u_u262 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u263) -> (let dtb_u_u265 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u263)) in dtb_u_u265)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u267) -> (let dtb_u_u268 = (Frontend_dPackages_dContent.v_contentHashOf { Frontend_dCanonical_dPkg.f_PackageSource_psName = ""; Frontend_dCanonical_dPkg.f_PackageSource_psExports = Core.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psDeps = Core.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psFiles = dtb_u_u267 }) in (if ((Frontend_dPackages_dContent.v_verifyHash dtb_u_u254) dtb_u_u268) then (let dtb_u_u270 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u270) else (let dtb_u_u272 = (String.concat "" ["declared "; dtb_u_u254; ", actual "; dtb_u_u268]) in (let dtb_u_u274 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_HashMismatch ((Frontend_dManifest.v_depAliasOf dep), dtb_u_u272))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) dtb_u_u272)) 0) (Frontend_dManifest.v_depAliasOf dep))) in dtb_u_u274))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 483 "Vunac/Frontend/Packages/Pkg.vuna"
let v_emptyPackageMemo = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)

# 486 "Vunac/Frontend/Packages/Pkg.vuna"
let v_memoLookup = (fun (dtb_u_u278 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u279 : string) -> (Obj.repr ((fun (dtb_u_u284 : Core.t_EffUnit) -> (let dtb_u_u287 = ((B_dContainer_dMutRef.v_read_u_udirect dtb_u_u278) dtb_u_u284) in (let dtb_u_u289 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb_u_u279) dtb_u_u287) in dtb_u_u289))))))

# 486 "Vunac/Frontend/Packages/Pkg.vuna"
let v_memoLookup_u_udirect = (fun (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dir : string) _u_ueffTok -> (let dtb_u_u287 = ((B_dContainer_dMutRef.v_read_u_udirect memo) _u_ueffTok) in (let dtb_u_u289 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dir) dtb_u_u287) in dtb_u_u289)))

# 492 "Vunac/Frontend/Packages/Pkg.vuna"
let v_memoInsert = (fun (dtb_u_u293 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u294 : string) (dtb_u_u295 : t_Package) -> (Obj.repr ((fun (dtb_u_u300 : Core.t_EffUnit) -> (let dtb_u_u303 = ((B_dContainer_dMutRef.v_read_u_udirect dtb_u_u293) dtb_u_u300) in (((B_dContainer_dMutRef.v_write_u_udirect dtb_u_u293) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb_u_u294) dtb_u_u295) dtb_u_u303)) dtb_u_u300))))))

# 492 "Vunac/Frontend/Packages/Pkg.vuna"
let v_memoInsert_u_udirect = (fun (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dir : string) (pkg : t_Package) _u_ueffTok -> (let dtb_u_u303 = ((B_dContainer_dMutRef.v_read_u_udirect memo) _u_ueffTok) in (((B_dContainer_dMutRef.v_write_u_udirect memo) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dir) pkg) dtb_u_u303)) _u_ueffTok)))

# 298 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_loadStoreDependency = (fun (dtb_u_u304 : string) (dtb_u_u305 : string) (dtb_u_u310 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u311 : string) (dtb_u_u312 : int) (dtb_u_u313 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (dtb_u_u314 : Frontend_dManifest.t_Dependency) -> (match (Frontend_dManifest.v_depHashOf dtb_u_u314) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u316 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u314)))) (Frontend_dManifest.v_depAliasOf dtb_u_u314)) in (Obj.repr ((fun (dtb_u_u317 : Core.t_EffUnit) -> dtb_u_u316))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u318) -> (let dtb_u_u319 = (Frontend_dPackages_dContent.v_normalizeHash dtb_u_u318) in (let dtb_u_u320 = (String.concat "" [dtb_u_u311; "/pkgs/"; dtb_u_u319]) in (Obj.repr ((fun (dtb_u_u325 : Core.t_EffUnit) -> (let dtb_u_u328 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u304) (dtb_u_u320 ^ "/.complete")) dtb_u_u325) in (if dtb_u_u328 then (let dtb_u_u336 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u304) (dtb_u_u320 ^ "/.complete")) dtb_u_u325) in (if (dtb_u_u336 = dtb_u_u319) then (let dtb_u_u344 = ((((v_verifyProvenanceEff_u_udirect dtb_u_u304) dtb_u_u314) dtb_u_u320) dtb_u_u325) in (match dtb_u_u344 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u345) -> (let dtb_u_u347 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u345)) in dtb_u_u347)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u349) -> (let dtb_u_u357 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u304) dtb_u_u305) dtb_u_u310) dtb_u_u311) dtb_u_u312) dtb_u_u313) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dtb_u_u314)))) dtb_u_u320) dtb_u_u325) in (match dtb_u_u357 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u358) -> (let dtb_u_u360 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u358)) in dtb_u_u360)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u362) -> (let dtb_u_u370 = (((((v_verifyIdentityEff_u_udirect dtb_u_u304) dtb_u_u314) dtb_u_u320) (dtb_u_u362).f_Package_packageManifest) dtb_u_u325) in (match dtb_u_u370 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u371) -> (let dtb_u_u373 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u371)) in dtb_u_u373)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u375) -> (let dtb_u_u377 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u362)) in dtb_u_u377)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u380 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u314)))) (Frontend_dManifest.v_depAliasOf dtb_u_u314)) in dtb_u_u380))) else (let dtb_u_u383 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u314)))) (Frontend_dManifest.v_depAliasOf dtb_u_u314)) in dtb_u_u383))))))))
  | _ -> failwith "DT: impossible branch"
))
# 433 "Vunac/Frontend/Packages/Pkg.vuna"
and v_loadDependencyList = (fun (dtb_u_u385 : string) (dtb_u_u386 : string) (dtb_u_u391 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u392 : string) (dtb_u_u393 : int) (dtb_u_u394 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (dtb_u_u395 : string) (dtb_u_u396 : Frontend_dManifest.t_Dependency Core.t_List) -> (if (dtb_u_u393 <= 0) then (let dtb_u_u398 = (Base_dDiagnostic.v_icFuel "pkg") in (Obj.repr ((fun (dtb_u_u399 : Core.t_EffUnit) -> dtb_u_u398)))) else (match dtb_u_u396 with
  | Core.C_List_Nil -> (let dtb_u_u401 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u402 : Core.t_EffUnit) -> dtb_u_u401))))
  | Core.C_List__x58__x58_ (dtb_u_u403, dtb_u_u404) -> (Obj.repr ((fun (dtb_u_u409 : Core.t_EffUnit) -> (let dtb_u_u412 = (((((((((v_loadOneDependency_u_udirect dtb_u_u385) dtb_u_u386) dtb_u_u391) dtb_u_u392) (dtb_u_u393 - 1)) dtb_u_u394) dtb_u_u395) dtb_u_u403) dtb_u_u409) in (match dtb_u_u412 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u413) -> (let dtb_u_u415 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u413)) in dtb_u_u415)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u417) -> (let dtb_u_u425 = (((((((((v_loadDependencyList_u_udirect dtb_u_u385) dtb_u_u386) dtb_u_u391) dtb_u_u392) (dtb_u_u393 - 1)) dtb_u_u394) dtb_u_u395) dtb_u_u404) dtb_u_u409) in (let dtb_u_u427 = (match dtb_u_u425 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u429) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u429))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u430) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (dtb_u_u417, dtb_u_u430))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u427))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 455 "Vunac/Frontend/Packages/Pkg.vuna"
and v_loadOneDependency = (fun (dtb_u_u431 : string) (dtb_u_u432 : string) (dtb_u_u437 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u438 : string) (dtb_u_u439 : int) (dtb_u_u440 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (dtb_u_u441 : string) (dtb_u_u442 : Frontend_dManifest.t_Dependency) -> (match (Frontend_dManifest.v_depSourceOf dtb_u_u442) with
  | Frontend_dManifest.C_DependencySource_DepPath (dtb_u_u443) -> (let dtb_u_u444 = ((Base_dLoc.v_joinPath dtb_u_u441) dtb_u_u443) in (Obj.repr ((fun (dtb_u_u449 : Core.t_EffUnit) -> (let dtb_u_u452 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u431) dtb_u_u432) dtb_u_u437) dtb_u_u438) dtb_u_u439) dtb_u_u440) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dtb_u_u442)))) dtb_u_u444) dtb_u_u449) in (match dtb_u_u452 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u453) -> (let dtb_u_u455 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u453)) in dtb_u_u455)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u457) -> (let dtb_u_u465 = ((((v_verifyPathHashEff_u_udirect dtb_u_u431) dtb_u_u442) dtb_u_u444) dtb_u_u449) in (match dtb_u_u465 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u466) -> (let dtb_u_u468 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u466)) in dtb_u_u468)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u470) -> (let dtb_u_u478 = (((((v_verifyIdentityEff_u_udirect dtb_u_u431) dtb_u_u442) dtb_u_u444) (dtb_u_u457).f_Package_packageManifest) dtb_u_u449) in (match dtb_u_u478 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u479) -> (let dtb_u_u481 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u479)) in dtb_u_u481)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u483) -> (let dtb_u_u485 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u457)) in dtb_u_u485)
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
# 498 "Vunac/Frontend/Packages/Pkg.vuna"
and v_loadPackageWalk = (fun (dtb_u_u490 : string) (dtb_u_u491 : string) (dtb_u_u496 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u497 : string) (dtb_u_u498 : int) (dtb_u_u499 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (dtb_u_u500 : string B_dData_dMaybe.t_Maybe) (dtb_u_u501 : string) -> (if (dtb_u_u498 <= 0) then (let dtb_u_u503 = (Base_dDiagnostic.v_icFuel "pkg") in (Obj.repr ((fun (dtb_u_u504 : Core.t_EffUnit) -> dtb_u_u503)))) else (let dtb_u_u505 = (Base_dLoc.v_normalizePath dtb_u_u501) in (if (((v_memStackDir B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb_u_u505) dtb_u_u499) then (let dtb_u_u507 = (Base_dErrorCatalog_dPackage.v_pkgInvalid (((v_cycleMessage dtb_u_u505) dtb_u_u500) dtb_u_u499)) in (Obj.repr ((fun (dtb_u_u508 : Core.t_EffUnit) -> dtb_u_u507)))) else (Obj.repr ((fun (dtb_u_u513 : Core.t_EffUnit) -> (let dtb_u_u516 = (((v_memoLookup_u_udirect dtb_u_u496) dtb_u_u505) dtb_u_u513) in (match dtb_u_u516 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u517) -> (if (((v_dependencyNameOk B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb_u_u500) (v_packageName dtb_u_u517)) then (let dtb_u_u519 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u517)) in dtb_u_u519) else (let dtb_u_u522 = (Base_dErrorCatalog_dPackage.v_pkgInvalid ((v_mismatchMessage dtb_u_u500) (v_packageName dtb_u_u517))) in dtb_u_u522))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u531 = (((v_loadManifestAt_u_udirect dtb_u_u490) (dtb_u_u505 ^ "/vuna.toml")) dtb_u_u513) in (match dtb_u_u531 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u532) -> (let dtb_u_u534 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u532)) in dtb_u_u534)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u536) -> (match (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u538 = ((Base_dErrorCatalog_dPackage.v_pkgPath0 (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestPath) Base_dErrorCatalog_dPackage.C_PkgError_NotPackage) in dtb_u_u538)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u540) -> (let dtb_u_u541 = (v_manifestNameString dtb_u_u536) in (if (((v_dependencyNameOk B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb_u_u500) dtb_u_u541) then (let dtb_u_u549 = (((((((((v_loadDependencyList_u_udirect dtb_u_u490) dtb_u_u491) dtb_u_u496) dtb_u_u497) (dtb_u_u498 - 1)) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u505; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u541 }, dtb_u_u499))) dtb_u_u505) (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestDependencies) dtb_u_u513) in (match dtb_u_u549 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u550) -> (let dtb_u_u552 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u550)) in dtb_u_u552)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u554) -> (let dtb_u_u555 = { f_Package_packageManifest = dtb_u_u536; f_Package_packageDependencies = dtb_u_u554; f_Package_packageAppDependencies = (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestAppDependencies; f_Package_packageTestDependencies = (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestTestDependencies; f_Package_packageDir = dtb_u_u505 } in (let dtb_u_u563 = ((((v_memoInsert_u_udirect dtb_u_u496) dtb_u_u505) dtb_u_u555) dtb_u_u513) in (let dtb_u_u565 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u555)) in dtb_u_u565)))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u568 = (Base_dErrorCatalog_dPackage.v_pkgInvalid ((v_mismatchMessage dtb_u_u500) dtb_u_u541)) in dtb_u_u568)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 298 "Vunac/Frontend/Packages/Pkg.vuna"
and v_loadStoreDependency_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (dep : Frontend_dManifest.t_Dependency) _u_ueffTok -> (match (Frontend_dManifest.v_depHashOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u316 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u316)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u318) -> (let dtb_u_u319 = (Frontend_dPackages_dContent.v_normalizeHash dtb_u_u318) in (let dtb_u_u320 = (String.concat "" [storeRoot; "/pkgs/"; dtb_u_u319]) in (let dtb_u_u328 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dtb_u_u320 ^ "/.complete")) _u_ueffTok) in (if dtb_u_u328 then (let dtb_u_u336 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (dtb_u_u320 ^ "/.complete")) _u_ueffTok) in (if (dtb_u_u336 = dtb_u_u319) then (let dtb_u_u344 = ((((v_verifyProvenanceEff_u_udirect nFs) dep) dtb_u_u320) _u_ueffTok) in (match dtb_u_u344 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u345) -> (let dtb_u_u347 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u345)) in dtb_u_u347)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u349) -> (let dtb_u_u357 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) memo) storeRoot) fuel) stack) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dep)))) dtb_u_u320) _u_ueffTok) in (match dtb_u_u357 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u358) -> (let dtb_u_u360 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u358)) in dtb_u_u360)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u362) -> (let dtb_u_u370 = (((((v_verifyIdentityEff_u_udirect nFs) dep) dtb_u_u320) (dtb_u_u362).f_Package_packageManifest) _u_ueffTok) in (match dtb_u_u370 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u371) -> (let dtb_u_u373 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u371)) in dtb_u_u373)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u375) -> (let dtb_u_u377 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u362)) in dtb_u_u377)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u380 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u380))) else (let dtb_u_u383 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u383)))))
  | _ -> failwith "DT: impossible branch"
))
# 433 "Vunac/Frontend/Packages/Pkg.vuna"
and v_loadDependencyList_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (baseDir : string) (deps : Frontend_dManifest.t_Dependency Core.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u398 = (Base_dDiagnostic.v_icFuel "pkg") in dtb_u_u398) else (match deps with
  | Core.C_List_Nil -> (let dtb_u_u401 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u401)
  | Core.C_List__x58__x58_ (dtb_u_u403, dtb_u_u404) -> (let dtb_u_u412 = (((((((((v_loadOneDependency_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) stack) baseDir) dtb_u_u403) _u_ueffTok) in (match dtb_u_u412 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u413) -> (let dtb_u_u415 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u413)) in dtb_u_u415)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u417) -> (let dtb_u_u425 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) stack) baseDir) dtb_u_u404) _u_ueffTok) in (let dtb_u_u427 = (match dtb_u_u425 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u429) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u429))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u430) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (dtb_u_u417, dtb_u_u430))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u427))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 455 "Vunac/Frontend/Packages/Pkg.vuna"
and v_loadOneDependency_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (baseDir : string) (dep : Frontend_dManifest.t_Dependency) _u_ueffTok -> (match (Frontend_dManifest.v_depSourceOf dep) with
  | Frontend_dManifest.C_DependencySource_DepPath (dtb_u_u443) -> (let dtb_u_u444 = ((Base_dLoc.v_joinPath baseDir) dtb_u_u443) in (let dtb_u_u452 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) memo) storeRoot) fuel) stack) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dep)))) dtb_u_u444) _u_ueffTok) in (match dtb_u_u452 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u453) -> (let dtb_u_u455 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u453)) in dtb_u_u455)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u457) -> (let dtb_u_u465 = ((((v_verifyPathHashEff_u_udirect nFs) dep) dtb_u_u444) _u_ueffTok) in (match dtb_u_u465 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u466) -> (let dtb_u_u468 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u466)) in dtb_u_u468)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u470) -> (let dtb_u_u478 = (((((v_verifyIdentityEff_u_udirect nFs) dep) dtb_u_u444) (dtb_u_u457).f_Package_packageManifest) _u_ueffTok) in (match dtb_u_u478 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u479) -> (let dtb_u_u481 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u479)) in dtb_u_u481)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u483) -> (let dtb_u_u485 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u457)) in dtb_u_u485)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dManifest.C_DependencySource_DepGit (dtb_u_u487, dtb_u_u488) -> ((((((((v_loadStoreDependency_u_udirect nFs) nEnv) memo) storeRoot) fuel) stack) dep) _u_ueffTok)
  | Frontend_dManifest.C_DependencySource_DepUrl (dtb_u_u489) -> ((((((((v_loadStoreDependency_u_udirect nFs) nEnv) memo) storeRoot) fuel) stack) dep) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
# 498 "Vunac/Frontend/Packages/Pkg.vuna"
and v_loadPackageWalk_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (depName : string B_dData_dMaybe.t_Maybe) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u503 = (Base_dDiagnostic.v_icFuel "pkg") in dtb_u_u503) else (let dtb_u_u505 = (Base_dLoc.v_normalizePath dir) in (if (((v_memStackDir B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb_u_u505) stack) then (let dtb_u_u507 = (Base_dErrorCatalog_dPackage.v_pkgInvalid (((v_cycleMessage dtb_u_u505) depName) stack)) in dtb_u_u507) else (let dtb_u_u516 = (((v_memoLookup_u_udirect memo) dtb_u_u505) _u_ueffTok) in (match dtb_u_u516 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u517) -> (if (((v_dependencyNameOk B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) depName) (v_packageName dtb_u_u517)) then (let dtb_u_u519 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u517)) in dtb_u_u519) else (let dtb_u_u522 = (Base_dErrorCatalog_dPackage.v_pkgInvalid ((v_mismatchMessage depName) (v_packageName dtb_u_u517))) in dtb_u_u522))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u531 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u505 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u531 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u532) -> (let dtb_u_u534 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u532)) in dtb_u_u534)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u536) -> (match (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u538 = ((Base_dErrorCatalog_dPackage.v_pkgPath0 (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestPath) Base_dErrorCatalog_dPackage.C_PkgError_NotPackage) in dtb_u_u538)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u540) -> (let dtb_u_u541 = (v_manifestNameString dtb_u_u536) in (if (((v_dependencyNameOk B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) depName) dtb_u_u541) then (let dtb_u_u549 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u505; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u541 }, stack))) dtb_u_u505) (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestDependencies) _u_ueffTok) in (match dtb_u_u549 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u550) -> (let dtb_u_u552 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u550)) in dtb_u_u552)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u554) -> (let dtb_u_u555 = { f_Package_packageManifest = dtb_u_u536; f_Package_packageDependencies = dtb_u_u554; f_Package_packageAppDependencies = (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestAppDependencies; f_Package_packageTestDependencies = (dtb_u_u536).Frontend_dManifest.f_Manifest_manifestTestDependencies; f_Package_packageDir = dtb_u_u505 } in (let dtb_u_u563 = ((((v_memoInsert_u_udirect memo) dtb_u_u505) dtb_u_u555) _u_ueffTok) in (let dtb_u_u565 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u555)) in dtb_u_u565)))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u568 = (Base_dErrorCatalog_dPackage.v_pkgInvalid ((v_mismatchMessage depName) dtb_u_u541)) in dtb_u_u568)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 551 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_lookupPackageDir = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__120; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__121 } -> (if (dtb__120 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__121)) else ((v_lookupPackageDir mc0) dtb__119))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 556 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_checkUniqueNamesGo = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__122, dtb__123) -> (match dtb__122 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__124; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__125 } -> (match ((v_lookupPackageDir dtb__124) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkUniqueNamesGo (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__124; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__125 }, mc0))) dtb__123)
  | B_dData_dMaybe.C_Maybe_Just (dtb__126) -> (if (dtb__126 = dtb__125) then ((v_checkUniqueNamesGo mc0) dtb__123) else ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_DuplicatePackageName (dtb__124, dtb__126, dtb__125))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) dtb__125)) 0) dtb__126)) 0) dtb__124)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 578 "Vunac/Frontend/Packages/Pkg.vuna"
let v_pkgFuelBound = 1048576

# 626 "Vunac/Frontend/Packages/Pkg.vuna"
let v_workspaceRootOf = (fun (workspace : t_Workspace) -> (workspace).f_Workspace_workspaceRoot)

# 629 "Vunac/Frontend/Packages/Pkg.vuna"
let v_workspaceMembersOf = (fun (workspace : t_Workspace) -> (workspace).f_Workspace_workspaceMembers)

# 633 "Vunac/Frontend/Packages/Pkg.vuna"
let v_workspaceAllPackages = (fun (workspace : t_Workspace) -> (match (workspace).f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Nothing -> (workspace).f_Workspace_workspaceMembers
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (Core.C_List__x58__x58_ (dtb__127, (workspace).f_Workspace_workspaceMembers))
  | _ -> failwith "DT: impossible branch"
))

# 773 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextAllRoots = (fun (ctx : t_PackageContext) -> ((B_dData_dList.v_append (ctx).f_PackageContext_contextRoots) (ctx).f_PackageContext_contextAppRoots))

# 791 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextForBuiltin = (fun (roots : t_Root Core.t_List) -> { f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = roots; f_PackageContext_contextAppRoots = Core.C_List_Nil; f_PackageContext_contextPackageName = "core"; f_PackageContext_contextRelease = false })

# 815 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_findManifestUpMaybe = (fun (dtb_u_u589 : string) (dtb_u_u592 : int) (dtb_u_u593 : string) -> (if (dtb_u_u592 <= 0) then (let dtb_u_u595 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u596 : Core.t_EffUnit) -> dtb_u_u595)))) else (Obj.repr ((fun (dtb_u_u601 : Core.t_EffUnit) -> (let dtb_u_u604 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u589) (dtb_u_u593 ^ "/vuna.toml")) dtb_u_u601) in (if dtb_u_u604 then (let dtb_u_u606 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u593)) in dtb_u_u606) else (((((v_findManifestUpMaybeStep_u_udirect dtb_u_u589) (dtb_u_u592 - 1)) dtb_u_u593) (Frontend_dManifest.v_manifestDir dtb_u_u593)) dtb_u_u601))))))))
# 824 "Vunac/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybeStep = (fun (dtb_u_u608 : string) (dtb_u_u611 : int) (dtb_u_u612 : string) (dtb_u_u613 : string) -> (if (dtb_u_u611 <= 0) then (let dtb_u_u615 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u616 : Core.t_EffUnit) -> dtb_u_u615)))) else (if (dtb_u_u613 = dtb_u_u612) then (let dtb_u_u618 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u619 : Core.t_EffUnit) -> dtb_u_u618)))) else (((v_findManifestUpMaybe dtb_u_u608) (dtb_u_u611 - 1)) dtb_u_u613))))
# 815 "Vunac/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybe_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u595 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u595) else (let dtb_u_u604 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (if dtb_u_u604 then (let dtb_u_u606 = (B_dData_dMaybe.C_Maybe_Just (dir)) in dtb_u_u606) else (((((v_findManifestUpMaybeStep_u_udirect nFs) (fuel - 1)) dir) (Frontend_dManifest.v_manifestDir dir)) _u_ueffTok)))))
# 824 "Vunac/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybeStep_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (parent : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u615 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u615) else (if (parent = dir) then (let dtb_u_u618 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u618) else ((((v_findManifestUpMaybe_u_udirect nFs) (fuel - 1)) parent) _u_ueffTok))))

# 835 "Vunac/Frontend/Packages/Pkg.vuna"
let v_findManifestDirMaybe = (fun (nFs : string) (startDir : string) -> (let start = (Base_dLoc.v_normalizePath startDir) in (((v_findManifestUpMaybe nFs) ((2 * (String.length start)) + 4)) start)))

# 835 "Vunac/Frontend/Packages/Pkg.vuna"
let v_findManifestDirMaybe_u_udirect = (fun (nFs : string) (startDir : string) _u_ueffTok -> (let dtb_u_u624 = (Base_dLoc.v_normalizePath startDir) in ((((v_findManifestUpMaybe_u_udirect nFs) ((2 * (String.length dtb_u_u624)) + 4)) dtb_u_u624) _u_ueffTok)))

# 843 "Vunac/Frontend/Packages/Pkg.vuna"
let v_findManifestDir = (fun (dtb_u_u625 : string) (dtb_u_u628 : string) -> (Obj.repr ((fun (dtb_u_u633 : Core.t_EffUnit) -> (let dtb_u_u636 = (((v_findManifestDirMaybe_u_udirect dtb_u_u625) dtb_u_u628) dtb_u_u633) in (let dtb_u_u638 = (match dtb_u_u636 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u640) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u640))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_NoManifestUpward ((Base_dLoc.v_normalizePath dtb_u_u628)))) (((dtp_arrayInsertAt [||]) 0) (Base_dLoc.v_normalizePath dtb_u_u628)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u638))))))

# 843 "Vunac/Frontend/Packages/Pkg.vuna"
let v_findManifestDir_u_udirect = (fun (nFs : string) (startDir : string) _u_ueffTok -> (let dtb_u_u636 = (((v_findManifestDirMaybe_u_udirect nFs) startDir) _u_ueffTok) in (let dtb_u_u638 = (match dtb_u_u636 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u640) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u640))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_NoManifestUpward ((Base_dLoc.v_normalizePath startDir)))) (((dtp_arrayInsertAt [||]) 0) (Base_dLoc.v_normalizePath startDir)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u638)))

# 857 "Vunac/Frontend/Packages/Pkg.vuna"
let v_hasManifest = (fun (nFs : string) (dir : string) -> ((B_dEffect_dFs.v_fsFileExists nFs) (dir ^ "/vuna.toml")))

# 857 "Vunac/Frontend/Packages/Pkg.vuna"
let v_hasManifest_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok))

# 860 "Vunac/Frontend/Packages/Pkg.vuna"
let v_baseCandidates = (fun (exeDir : string) -> (Core.C_List__x58__x58_ (((Base_dLoc.v_joinPath exeDir) "base"), (Core.C_List__x58__x58_ (((Base_dLoc.v_joinPath exeDir) "../base"), (Core.C_List__x58__x58_ (((Base_dLoc.v_joinPath exeDir) "../../base"), (Core.C_List__x58__x58_ (((Base_dLoc.v_joinPath exeDir) "../../../base"), Core.C_List_Nil)))))))))

# 869 "Vunac/Frontend/Packages/Pkg.vuna"
let v_baseNotFound = (fun (tried : string Core.t_List) -> ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_MissingBase ((v_joinPathsText tried)))) (v_joinPathsText tried)))

# 872 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_firstExistingBase = (fun (dtb_u_u648 : string) (dtb_u_u651 : string Core.t_List) (dtb_u_u652 : string Core.t_List) -> (match dtb_u_u652 with
  | Core.C_List__x58__x58_ (dtb_u_u653, dtb_u_u654) -> (Obj.repr ((fun (dtb_u_u659 : Core.t_EffUnit) -> (let dtb_u_u662 = (((v_hasManifest_u_udirect dtb_u_u648) dtb_u_u653) dtb_u_u659) in (if dtb_u_u662 then (let dtb_u_u664 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u653)) in dtb_u_u664) else ((((v_firstExistingBase_u_udirect dtb_u_u648) dtb_u_u651) dtb_u_u654) dtb_u_u659))))))
  | Core.C_List_Nil -> (let dtb_u_u667 = (v_baseNotFound dtb_u_u651) in (Obj.repr ((fun (dtb_u_u668 : Core.t_EffUnit) -> dtb_u_u667))))
  | _ -> failwith "DT: impossible branch"
))
# 872 "Vunac/Frontend/Packages/Pkg.vuna"
and v_firstExistingBase_u_udirect = (fun (nFs : string) (mc0 : string Core.t_List) (mc1 : string Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u653, dtb_u_u654) -> (let dtb_u_u662 = (((v_hasManifest_u_udirect nFs) dtb_u_u653) _u_ueffTok) in (if dtb_u_u662 then (let dtb_u_u664 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u653)) in dtb_u_u664) else ((((v_firstExistingBase_u_udirect nFs) mc0) dtb_u_u654) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u667 = (v_baseNotFound mc0) in dtb_u_u667)
  | _ -> failwith "DT: impossible branch"
))

# 881 "Vunac/Frontend/Packages/Pkg.vuna"
let v_locateBase = (fun (dtb_u_u669 : string) (dtb_u_u670 : string) (dtb_u_u674 : Core.t_Unit) -> (Obj.repr ((fun (dtb_u_u679 : Core.t_EffUnit) -> (let dtb_u_u682 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u670) "VUNA_BASE") dtb_u_u679) in (if (dtb_u_u682 = "") then (let dtb_u_u690 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u670) dtb_u_u679) in (let dtb_u_u698 = (((v_absolutePath_u_udirect dtb_u_u670) dtb_u_u690) dtb_u_u679) in (let dtb_u_u699 = (v_baseCandidates (Frontend_dManifest.v_manifestDir dtb_u_u698)) in ((((v_firstExistingBase_u_udirect dtb_u_u669) dtb_u_u699) dtb_u_u699) dtb_u_u679)))) else (let dtb_u_u707 = (((v_absolutePath_u_udirect dtb_u_u670) dtb_u_u682) dtb_u_u679) in (let dtb_u_u715 = (((v_hasManifest_u_udirect dtb_u_u669) dtb_u_u707) dtb_u_u679) in (if dtb_u_u715 then (let dtb_u_u717 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u707)) in dtb_u_u717) else (let dtb_u_u720 = (v_baseNotFound (Core.C_List__x58__x58_ (dtb_u_u707, Core.C_List_Nil))) in dtb_u_u720))))))))))

# 881 "Vunac/Frontend/Packages/Pkg.vuna"
let v_locateBase_u_udirect = (fun (nFs : string) (nEnv : string) (_u : Core.t_Unit) _u_ueffTok -> (let dtb_u_u682 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_BASE") _u_ueffTok) in (if (dtb_u_u682 = "") then (let dtb_u_u690 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u698 = (((v_absolutePath_u_udirect nEnv) dtb_u_u690) _u_ueffTok) in (let dtb_u_u699 = (v_baseCandidates (Frontend_dManifest.v_manifestDir dtb_u_u698)) in ((((v_firstExistingBase_u_udirect nFs) dtb_u_u699) dtb_u_u699) _u_ueffTok)))) else (let dtb_u_u707 = (((v_absolutePath_u_udirect nEnv) dtb_u_u682) _u_ueffTok) in (let dtb_u_u715 = (((v_hasManifest_u_udirect nFs) dtb_u_u707) _u_ueffTok) in (if dtb_u_u715 then (let dtb_u_u717 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u707)) in dtb_u_u717) else (let dtb_u_u720 = (v_baseNotFound (Core.C_List__x58__x58_ (dtb_u_u707, Core.C_List_Nil))) in dtb_u_u720)))))))

# 48 "Vunac/Frontend/Packages/Pkg.vuna"
let v_rootDir = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__147; f_Root_rootPkgDir = dtb__148; f_Root_rootName = dtb__149; f_Root_rootExports = dtb__150; f_Root_rootLayerRules = dtb__151; f_Root_rootKind = dtb__152 } -> dtb__147
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_hasTestRoot = (fun (mc0 : string) (mc1 : t_Root Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__153, dtb__154) -> (if ((v_rootDir dtb__153) = (mc0 ^ "/test")) then true else ((v_hasTestRoot mc0) dtb__154))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vunac/Frontend/Packages/Pkg.vuna"
let v_rootPkgDir = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__155; f_Root_rootPkgDir = dtb__156; f_Root_rootName = dtb__157; f_Root_rootExports = dtb__158; f_Root_rootLayerRules = dtb__159; f_Root_rootKind = dtb__160 } -> dtb__156
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vunac/Frontend/Packages/Pkg.vuna"
let v_rootName = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__161; f_Root_rootPkgDir = dtb__162; f_Root_rootName = dtb__163; f_Root_rootExports = dtb__164; f_Root_rootLayerRules = dtb__165; f_Root_rootKind = dtb__166 } -> dtb__163
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vunac/Frontend/Packages/Pkg.vuna"
let v_rootPackage = (fun (root : t_Root) -> (v_rootName root))

# 51 "Vunac/Frontend/Packages/Pkg.vuna"
let v_rootExports = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__167; f_Root_rootPkgDir = dtb__168; f_Root_rootName = dtb__169; f_Root_rootExports = dtb__170; f_Root_rootLayerRules = dtb__171; f_Root_rootKind = dtb__172 } -> dtb__170
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vunac/Frontend/Packages/Pkg.vuna"
let v_rootLayerRules = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__173; f_Root_rootPkgDir = dtb__174; f_Root_rootName = dtb__175; f_Root_rootExports = dtb__176; f_Root_rootLayerRules = dtb__177; f_Root_rootKind = dtb__178 } -> dtb__177
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vunac/Frontend/Packages/Pkg.vuna"
let v_rootKind = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__179; f_Root_rootPkgDir = dtb__180; f_Root_rootName = dtb__181; f_Root_rootExports = dtb__182; f_Root_rootLayerRules = dtb__183; f_Root_rootKind = dtb__184 } -> dtb__184
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageManifest = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__185; f_Package_packageDependencies = dtb__186; f_Package_packageAppDependencies = dtb__187; f_Package_packageTestDependencies = dtb__188; f_Package_packageDir = dtb__189 } -> dtb__185
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageDependencies = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__190; f_Package_packageDependencies = dtb__191; f_Package_packageAppDependencies = dtb__192; f_Package_packageTestDependencies = dtb__193; f_Package_packageDir = dtb__194 } -> dtb__191
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageAppDependencies = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__195; f_Package_packageDependencies = dtb__196; f_Package_packageAppDependencies = dtb__197; f_Package_packageTestDependencies = dtb__198; f_Package_packageDir = dtb__199 } -> dtb__197
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageTestDependencies = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__200; f_Package_packageDependencies = dtb__201; f_Package_packageAppDependencies = dtb__202; f_Package_packageTestDependencies = dtb__203; f_Package_packageDir = dtb__204 } -> dtb__203
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageDir = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__205; f_Package_packageDependencies = dtb__206; f_Package_packageAppDependencies = dtb__207; f_Package_packageTestDependencies = dtb__208; f_Package_packageDir = dtb__209 } -> dtb__209
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vunac/Frontend/Packages/Pkg.vuna"
let v_isTestPathOf = (fun (pkg : t_Package) (path : string) -> (let testDir = ((v_packageDir pkg) ^ "/test") in (if (path = testDir) then true else ((B_dData_dString.v_startsWith (testDir ^ "/")) path))))

# 542 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_collectPackageIds = (fun (package : t_Package) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_packageName package); B_dData_dTuple.f_Tuple2_t2_u1 = (v_packageDir package) }, (v_collectDependencyIds (v_packageDependencies package)))))
# 546 "Vunac/Frontend/Packages/Pkg.vuna"
and v_collectDependencyIds = (fun (mc0 : t_Package Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__210, dtb__211) -> ((B_dData_dList.v_append (v_collectPackageIds dtb__210)) (v_collectDependencyIds dtb__211))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 567 "Vunac/Frontend/Packages/Pkg.vuna"
let v_checkUniquePackageNames = (fun (packages : t_Package Core.t_List) -> ((v_checkUniqueNamesGo Core.C_List_Nil) (v_collectDependencyIds packages)))

# 582 "Vunac/Frontend/Packages/Pkg.vuna"
let v_loadPackage = (fun (dtb_u_u807 : string) (dtb_u_u808 : string) (dtb_u_u812 : string) -> ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u813 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u818 : Core.t_EffUnit) -> (let dtb_u_u821 = (((v_absolutePath_u_udirect dtb_u_u808) dtb_u_u812) dtb_u_u818) in (let dtb_u_u829 = (((v_projectRootAbsEff_u_udirect dtb_u_u807) dtb_u_u821) dtb_u_u818) in (let dtb_u_u837 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u807) dtb_u_u808) dtb_u_u813) (v_pkgStoreRootOf dtb_u_u829)) v_pkgFuelBound) Core.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u821) dtb_u_u818) in (let dtb_u_u839 = (match dtb_u_u837 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u841) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb_u_u841)))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u842) -> (match (v_checkUniquePackageNames (Core.C_List__x58__x58_ (dtb_u_u842, Core.C_List_Nil))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u843) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb_u_u843)))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u844) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u842))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u839))))))))))

# 582 "Vunac/Frontend/Packages/Pkg.vuna"
let v_loadPackage_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (((B_dContainer_dMutRef.v_withMutRef_u_udirect v_emptyPackageMemo) (fun (dtb_u_u813 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u818 : Core.t_EffUnit) -> (let dtb_u_u821 = (((v_absolutePath_u_udirect nEnv) dir) dtb_u_u818) in (let dtb_u_u829 = (((v_projectRootAbsEff_u_udirect nFs) dtb_u_u821) dtb_u_u818) in (let dtb_u_u837 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) dtb_u_u813) (v_pkgStoreRootOf dtb_u_u829)) v_pkgFuelBound) Core.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u821) dtb_u_u818) in (let dtb_u_u839 = (match dtb_u_u837 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u841) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb_u_u841)))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u842) -> (match (v_checkUniquePackageNames (Core.C_List__x58__x58_ (dtb_u_u842, Core.C_List_Nil))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u843) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb_u_u843)))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u844) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u842))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u839))))))))) _u_ueffTok))

# 601 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_loadMembers = (fun (dtb_u_u845 : string) (dtb_u_u846 : string) (dtb_u_u850 : string) (dtb_u_u851 : string Core.t_List) -> (match dtb_u_u851 with
  | Core.C_List__x58__x58_ (dtb_u_u852, dtb_u_u853) -> (Obj.repr ((fun (dtb_u_u858 : Core.t_EffUnit) -> (let dtb_u_u861 = ((((v_loadPackage_u_udirect dtb_u_u845) dtb_u_u846) ((Base_dLoc.v_joinPath dtb_u_u850) dtb_u_u852)) dtb_u_u858) in (match dtb_u_u861 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u862) -> (let dtb_u_u864 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u862)) in dtb_u_u864)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u866) -> (let dtb_u_u874 = (((((v_loadMembers_u_udirect dtb_u_u845) dtb_u_u846) dtb_u_u850) dtb_u_u853) dtb_u_u858) in (let dtb_u_u876 = (match dtb_u_u874 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u878) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u878))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u879) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (dtb_u_u866, dtb_u_u879))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u876))
  | _ -> failwith "DT: impossible branch"
)))))
  | Core.C_List_Nil -> (let dtb_u_u881 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u882 : Core.t_EffUnit) -> dtb_u_u881))))
  | _ -> failwith "DT: impossible branch"
))
# 601 "Vunac/Frontend/Packages/Pkg.vuna"
and v_loadMembers_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string) (mc1 : string Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u852, dtb_u_u853) -> (let dtb_u_u861 = ((((v_loadPackage_u_udirect nFs) nEnv) ((Base_dLoc.v_joinPath mc0) dtb_u_u852)) _u_ueffTok) in (match dtb_u_u861 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u862) -> (let dtb_u_u864 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u862)) in dtb_u_u864)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u866) -> (let dtb_u_u874 = (((((v_loadMembers_u_udirect nFs) nEnv) mc0) dtb_u_u853) _u_ueffTok) in (let dtb_u_u876 = (match dtb_u_u874 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u878) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u878))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u879) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (dtb_u_u866, dtb_u_u879))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u876))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (let dtb_u_u881 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u881)
  | _ -> failwith "DT: impossible branch"
))

# 641 "Vunac/Frontend/Packages/Pkg.vuna"
let v_loadWorkspace = (fun (dtb_u_u883 : string) (dtb_u_u884 : string) (dtb_u_u888 : string) -> (let dtb_u_u889 = (Base_dLoc.v_normalizePath dtb_u_u888) in (Obj.repr ((fun (dtb_u_u894 : Core.t_EffUnit) -> (let dtb_u_u897 = (((v_loadManifestAt_u_udirect dtb_u_u883) (dtb_u_u889 ^ "/vuna.toml")) dtb_u_u894) in (match dtb_u_u897 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u898) -> (let dtb_u_u900 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u898)) in dtb_u_u900)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u902) -> (match (dtb_u_u902).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u910 = (((((v_loadMembers_u_udirect dtb_u_u883) dtb_u_u884) dtb_u_u889) (dtb_u_u902).Frontend_dManifest.f_Manifest_manifestMembers) dtb_u_u894) in (let dtb_u_u912 = (match dtb_u_u910 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u914) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u914))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u915) -> (match (v_checkUniquePackageNames dtb_u_u915) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u916) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u916))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u917) -> (Base_dDiagnostic.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u889; f_Workspace_workspaceRoot = B_dData_dMaybe.C_Maybe_Nothing; f_Workspace_workspaceMembers = dtb_u_u915 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u912))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u918) -> (let dtb_u_u926 = ((((v_loadPackage_u_udirect dtb_u_u883) dtb_u_u884) dtb_u_u889) dtb_u_u894) in (match dtb_u_u926 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u927) -> (let dtb_u_u929 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u927)) in dtb_u_u929)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u931) -> (let dtb_u_u939 = (((((v_loadMembers_u_udirect dtb_u_u883) dtb_u_u884) dtb_u_u889) (dtb_u_u902).Frontend_dManifest.f_Manifest_manifestMembers) dtb_u_u894) in (let dtb_u_u941 = (match dtb_u_u939 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u943) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u943))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u944) -> (match (v_checkUniquePackageNames (Core.C_List__x58__x58_ (dtb_u_u931, dtb_u_u944))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u945) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u945))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u946) -> (Base_dDiagnostic.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u889; f_Workspace_workspaceRoot = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u931)); f_Workspace_workspaceMembers = dtb_u_u944 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u941))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 641 "Vunac/Frontend/Packages/Pkg.vuna"
let v_loadWorkspace_u_udirect = (fun (nFs : string) (nEnv : string) (rootBaseDir : string) _u_ueffTok -> (let dtb_u_u889 = (Base_dLoc.v_normalizePath rootBaseDir) in (let dtb_u_u897 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u889 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u897 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u898) -> (let dtb_u_u900 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u898)) in dtb_u_u900)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u902) -> (match (dtb_u_u902).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u910 = (((((v_loadMembers_u_udirect nFs) nEnv) dtb_u_u889) (dtb_u_u902).Frontend_dManifest.f_Manifest_manifestMembers) _u_ueffTok) in (let dtb_u_u912 = (match dtb_u_u910 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u914) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u914))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u915) -> (match (v_checkUniquePackageNames dtb_u_u915) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u916) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u916))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u917) -> (Base_dDiagnostic.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u889; f_Workspace_workspaceRoot = B_dData_dMaybe.C_Maybe_Nothing; f_Workspace_workspaceMembers = dtb_u_u915 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u912))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u918) -> (let dtb_u_u926 = ((((v_loadPackage_u_udirect nFs) nEnv) dtb_u_u889) _u_ueffTok) in (match dtb_u_u926 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u927) -> (let dtb_u_u929 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u927)) in dtb_u_u929)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u931) -> (let dtb_u_u939 = (((((v_loadMembers_u_udirect nFs) nEnv) dtb_u_u889) (dtb_u_u902).Frontend_dManifest.f_Manifest_manifestMembers) _u_ueffTok) in (let dtb_u_u941 = (match dtb_u_u939 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u943) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u943))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u944) -> (match (v_checkUniquePackageNames (Core.C_List__x58__x58_ (dtb_u_u931, dtb_u_u944))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u945) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u945))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u946) -> (Base_dDiagnostic.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u889; f_Workspace_workspaceRoot = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u931)); f_Workspace_workspaceMembers = dtb_u_u944 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u941))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 679 "Vunac/Frontend/Packages/Pkg.vuna"
let v_workspacePackages = (fun (dtb_u_u947 : string) (dtb_u_u948 : string) (dtb_u_u952 : string) -> (Obj.repr ((fun (dtb_u_u957 : Core.t_EffUnit) -> (let dtb_u_u960 = ((((v_loadWorkspace_u_udirect dtb_u_u947) dtb_u_u948) dtb_u_u952) dtb_u_u957) in (let dtb_u_u962 = (match dtb_u_u960 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u964) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u964))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u965) -> (Base_dDiagnostic.C_Check_OkC ((v_workspaceAllPackages dtb_u_u965)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u962))))))

# 679 "Vunac/Frontend/Packages/Pkg.vuna"
let v_workspacePackages_u_udirect = (fun (nFs : string) (nEnv : string) (rootBaseDir : string) _u_ueffTok -> (let dtb_u_u960 = ((((v_loadWorkspace_u_udirect nFs) nEnv) rootBaseDir) _u_ueffTok) in (let dtb_u_u962 = (match dtb_u_u960 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u964) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u964))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u965) -> (Base_dDiagnostic.C_Check_OkC ((v_workspaceAllPackages dtb_u_u965)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u962)))

# 703 "Vunac/Frontend/Packages/Pkg.vuna"
let v_dependencyRootOf = (fun (package : t_Package) -> { f_Root_rootDir = ((v_packageDir package) ^ "/lib"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = (v_packageName package); f_Root_rootExports = (v_packageExports package); f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootKind = C_RootKind_RootLib })

# 692 "Vunac/Frontend/Packages/Pkg.vuna"
let v_workspaceContext = (fun (workspace : t_Workspace) -> { f_PackageContext_contextDir = (workspace).f_Workspace_workspaceDir; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = ((B_dData_dList.v_map v_dependencyRootOf) (v_workspaceMembersOf workspace)); f_PackageContext_contextAppRoots = Core.C_List_Nil; f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false })

# 717 "Vunac/Frontend/Packages/Pkg.vuna"
let rec v_dependencyRoots = (fun (mc0 : string Core.t_List) (mc1 : t_Package Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__257, dtb__258) -> (if ((B_dData_dList.v_memName (v_packageName dtb__257)) mc0) then ((v_dependencyRoots mc0) dtb__258) else (match ((v_dependencyRoots (Core.C_List__x58__x58_ ((v_packageName dtb__257), mc0))) (v_packageDependencies dtb__257)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__259; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__260 } -> (match ((v_dependencyRoots dtb__259) dtb__258) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__261; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__262 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__261; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__260) (Core.C_List__x58__x58_ ((v_dependencyRootOf dtb__257), dtb__262))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 730 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageRoots = (fun (package : t_Package) -> (let selfName = (v_packageName package) in (let selfRoot = { f_Root_rootDir = ((v_packageDir package) ^ "/lib"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = selfName; f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootKind = C_RootKind_RootLib } in (match ((v_dependencyRoots (Core.C_List__x58__x58_ (selfName, Core.C_List_Nil))) (package).f_Package_packageDependencies) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__263; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__264 } -> (Core.C_List__x58__x58_ (selfRoot, dtb__264))
  | _ -> failwith "DT: impossible branch"
))))

# 746 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageEntry = (fun (package : t_Package) -> ((v_packageDir package) ^ "/app/Main.vuna"))

# 751 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageAppRoot = (fun (package : t_Package) -> { f_Root_rootDir = ((v_packageDir package) ^ "/app"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = (v_packageName package); f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootKind = C_RootKind_RootApp })

# 762 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageContext = (fun (package : t_Package) -> { f_PackageContext_contextDir = (v_packageDir package); f_PackageContext_contextPackage = (B_dData_dMaybe.C_Maybe_Just (package)); f_PackageContext_contextRoots = (v_packageRoots package); f_PackageContext_contextAppRoots = Core.C_List_Nil; f_PackageContext_contextPackageName = (v_packageName package); f_PackageContext_contextRelease = false })

# 135 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageTestContext = (fun (dtb_u_u984 : string) (dtb_u_u985 : string) (dtb_u_u989 : t_Package) -> ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u990 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u995 : Core.t_EffUnit) -> (let dtb_u_u998 = ((((v_projectRootEff_u_udirect dtb_u_u984) dtb_u_u985) (v_packageDir dtb_u_u989)) dtb_u_u995) in (let dtb_u_u1006 = (((((((((v_loadDependencyList_u_udirect dtb_u_u984) dtb_u_u985) dtb_u_u990) (v_pkgStoreRootOf dtb_u_u998)) 64) Core.C_List_Nil) (v_packageDir dtb_u_u989)) (dtb_u_u989).f_Package_packageAppDependencies) dtb_u_u995) in (match dtb_u_u1006 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1007) -> ((Obj.magic (Obj.magic (let dtb_u_u1009 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1007)) in (Obj.repr ((fun (dtb_u_u1010 : Core.t_EffUnit) -> dtb_u_u1009)))))) dtb_u_u995)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1011) -> (let dtb_u_u1019 = (((((((((v_loadDependencyList_u_udirect dtb_u_u984) dtb_u_u985) dtb_u_u990) (v_pkgStoreRootOf dtb_u_u998)) 64) Core.C_List_Nil) (v_packageDir dtb_u_u989)) (dtb_u_u989).f_Package_packageTestDependencies) dtb_u_u995) in (match dtb_u_u1019 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1020) -> ((Obj.magic (Obj.magic (let dtb_u_u1022 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1020)) in (Obj.repr ((fun (dtb_u_u1023 : Core.t_EffUnit) -> dtb_u_u1022)))))) dtb_u_u995)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1024) -> (let dtb_u_u1025 = { dtb_u_u989 with f_Package_packageDependencies = ((B_dData_dList.v_append (dtb_u_u989).f_Package_packageDependencies) ((B_dData_dList.v_append dtb_u_u1011) dtb_u_u1024)) } in (let dtb_u_u1026 = (v_packageContext dtb_u_u1025) in (let dtb_u_u1027 = { f_Root_rootDir = ((v_packageDir dtb_u_u989) ^ "/test"); f_Root_rootPkgDir = (v_packageDir dtb_u_u989); f_Root_rootName = (v_packageName dtb_u_u989); f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers dtb_u_u989); f_Root_rootKind = C_RootKind_RootLib } in (let dtb_u_u1029 = (Base_dDiagnostic.C_Check_OkC ({ dtb_u_u1026 with f_PackageContext_contextRoots = ((B_dData_dList.v_append (dtb_u_u1026).f_PackageContext_contextRoots) (Core.C_List__x58__x58_ (dtb_u_u1027, Core.C_List_Nil))) })) in dtb_u_u1029))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 135 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageTestContext_u_udirect = (fun (nFs : string) (nEnv : string) (pkg : t_Package) _u_ueffTok -> (((B_dContainer_dMutRef.v_withMutRef_u_udirect v_emptyPackageMemo) (fun (dtb_u_u990 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u995 : Core.t_EffUnit) -> (let dtb_u_u998 = ((((v_projectRootEff_u_udirect nFs) nEnv) (v_packageDir pkg)) dtb_u_u995) in (let dtb_u_u1006 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) dtb_u_u990) (v_pkgStoreRootOf dtb_u_u998)) 64) Core.C_List_Nil) (v_packageDir pkg)) (pkg).f_Package_packageAppDependencies) dtb_u_u995) in (match dtb_u_u1006 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1007) -> ((Obj.magic (Obj.magic (let dtb_u_u1009 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1007)) in (Obj.repr ((fun (dtb_u_u1010 : Core.t_EffUnit) -> dtb_u_u1009)))))) dtb_u_u995)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1011) -> (let dtb_u_u1019 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) dtb_u_u990) (v_pkgStoreRootOf dtb_u_u998)) 64) Core.C_List_Nil) (v_packageDir pkg)) (pkg).f_Package_packageTestDependencies) dtb_u_u995) in (match dtb_u_u1019 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1020) -> ((Obj.magic (Obj.magic (let dtb_u_u1022 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1020)) in (Obj.repr ((fun (dtb_u_u1023 : Core.t_EffUnit) -> dtb_u_u1022)))))) dtb_u_u995)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1024) -> (let dtb_u_u1025 = { pkg with f_Package_packageDependencies = ((B_dData_dList.v_append (pkg).f_Package_packageDependencies) ((B_dData_dList.v_append dtb_u_u1011) dtb_u_u1024)) } in (let dtb_u_u1026 = (v_packageContext dtb_u_u1025) in (let dtb_u_u1027 = { f_Root_rootDir = ((v_packageDir pkg) ^ "/test"); f_Root_rootPkgDir = (v_packageDir pkg); f_Root_rootName = (v_packageName pkg); f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers pkg); f_Root_rootKind = C_RootKind_RootLib } in (let dtb_u_u1029 = (Base_dDiagnostic.C_Check_OkC ({ dtb_u_u1026 with f_PackageContext_contextRoots = ((B_dData_dList.v_append (dtb_u_u1026).f_PackageContext_contextRoots) (Core.C_List__x58__x58_ (dtb_u_u1027, Core.C_List_Nil))) })) in dtb_u_u1029))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))) _u_ueffTok))

# 128 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextWithTestIfUnder = (fun (dtb_u_u1031 : string) (dtb_u_u1032 : string) (dtb_u_u1036 : string) (dtb_u_u1037 : t_PackageContext) -> (match (v_contextPackageOf dtb_u_u1037) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1039 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1037)) in (Obj.repr ((fun (dtb_u_u1040 : Core.t_EffUnit) -> dtb_u_u1039))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1041) -> (if ((v_isTestPathOf dtb_u_u1041) dtb_u_u1036) then (((v_packageTestContext dtb_u_u1031) dtb_u_u1032) dtb_u_u1041) else (let dtb_u_u1043 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1037)) in (Obj.repr ((fun (dtb_u_u1044 : Core.t_EffUnit) -> dtb_u_u1043)))))
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextWithTestIfUnder_u_udirect = (fun (nFs : string) (nEnv : string) (target : string) (ctx : t_PackageContext) _u_ueffTok -> (match (v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1039 = (Base_dDiagnostic.C_Check_OkC (ctx)) in dtb_u_u1039)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1041) -> (if ((v_isTestPathOf dtb_u_u1041) target) then ((((v_packageTestContext_u_udirect nFs) nEnv) dtb_u_u1041) _u_ueffTok) else (let dtb_u_u1043 = (Base_dDiagnostic.C_Check_OkC (ctx)) in dtb_u_u1043))
  | _ -> failwith "DT: impossible branch"
))

# 778 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextSelfAppRoots = (fun (ctx : t_PackageContext) -> (match (ctx).f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__276) -> (Core.C_List__x58__x58_ ((v_packageAppRoot dtb__276), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 786 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextScanRoots = (fun (ctx : t_PackageContext) -> ((B_dData_dList.v_append (v_contextAllRoots ctx)) (v_contextSelfAppRoots ctx)))

# 795 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageAppContext = (fun (dtb_u_u1048 : string) (dtb_u_u1049 : string) (dtb_u_u1053 : t_Package) -> ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u1054 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u1059 : Core.t_EffUnit) -> (let dtb_u_u1062 = ((((v_projectRootEff_u_udirect dtb_u_u1048) dtb_u_u1049) (v_packageDir dtb_u_u1053)) dtb_u_u1059) in (let dtb_u_u1070 = (((((((((v_loadDependencyList_u_udirect dtb_u_u1048) dtb_u_u1049) dtb_u_u1054) (v_pkgStoreRootOf dtb_u_u1062)) 64) Core.C_List_Nil) (v_packageDir dtb_u_u1053)) (dtb_u_u1053).f_Package_packageAppDependencies) dtb_u_u1059) in (match dtb_u_u1070 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071) -> ((Obj.magic (Obj.magic (let dtb_u_u1073 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071)) in (Obj.repr ((fun (dtb_u_u1074 : Core.t_EffUnit) -> dtb_u_u1073)))))) dtb_u_u1059)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1075) -> (let dtb_u_u1076 = { dtb_u_u1053 with f_Package_packageDependencies = ((B_dData_dList.v_append (dtb_u_u1053).f_Package_packageDependencies) dtb_u_u1075) } in (let dtb_u_u1077 = (v_packageContext dtb_u_u1053) in (let dtb_u_u1078 = ((B_dData_dList.v_map v_rootName) (dtb_u_u1077).f_PackageContext_contextRoots) in (match ((v_dependencyRoots Core.C_List_Nil) dtb_u_u1075) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1079; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1080 } -> (let dtb_u_u1081 = ((B_dData_dList.v_filter (fun (dtb_u_u1085 : t_Root) -> (Core.v_not ((B_dData_dList.v_memName (v_rootName dtb_u_u1085)) dtb_u_u1078)))) dtb_u_u1080) in (let dtb_u_u1083 = (Base_dDiagnostic.C_Check_OkC ({ dtb_u_u1077 with f_PackageContext_contextPackage = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1076)); f_PackageContext_contextAppRoots = dtb_u_u1081 })) in dtb_u_u1083))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 795 "Vunac/Frontend/Packages/Pkg.vuna"
let v_packageAppContext_u_udirect = (fun (nFs : string) (nEnv : string) (pkg : t_Package) _u_ueffTok -> (((B_dContainer_dMutRef.v_withMutRef_u_udirect v_emptyPackageMemo) (fun (dtb_u_u1054 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u1059 : Core.t_EffUnit) -> (let dtb_u_u1062 = ((((v_projectRootEff_u_udirect nFs) nEnv) (v_packageDir pkg)) dtb_u_u1059) in (let dtb_u_u1070 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) dtb_u_u1054) (v_pkgStoreRootOf dtb_u_u1062)) 64) Core.C_List_Nil) (v_packageDir pkg)) (pkg).f_Package_packageAppDependencies) dtb_u_u1059) in (match dtb_u_u1070 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071) -> ((Obj.magic (Obj.magic (let dtb_u_u1073 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071)) in (Obj.repr ((fun (dtb_u_u1074 : Core.t_EffUnit) -> dtb_u_u1073)))))) dtb_u_u1059)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1075) -> (let dtb_u_u1076 = { pkg with f_Package_packageDependencies = ((B_dData_dList.v_append (pkg).f_Package_packageDependencies) dtb_u_u1075) } in (let dtb_u_u1077 = (v_packageContext pkg) in (let dtb_u_u1078 = ((B_dData_dList.v_map v_rootName) (dtb_u_u1077).f_PackageContext_contextRoots) in (match ((v_dependencyRoots Core.C_List_Nil) dtb_u_u1075) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1079; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1080 } -> (let dtb_u_u1081 = ((B_dData_dList.v_filter (fun (dtb_u_u1085 : t_Root) -> (Core.v_not ((B_dData_dList.v_memName (v_rootName dtb_u_u1085)) dtb_u_u1078)))) dtb_u_u1080) in (let dtb_u_u1083 = (Base_dDiagnostic.C_Check_OkC ({ dtb_u_u1077 with f_PackageContext_contextPackage = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1076)); f_PackageContext_contextAppRoots = dtb_u_u1081 })) in dtb_u_u1083))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))))) _u_ueffTok))

# 902 "Vunac/Frontend/Packages/Pkg.vuna"
let v_baseOnlyContext = (fun (dtb_u_u1086 : string) (dtb_u_u1087 : string) (dtb_u_u1091 : string) -> (Obj.repr ((fun (dtb_u_u1096 : Core.t_EffUnit) -> (let dtb_u_u1099 = ((((v_loadPackage_u_udirect dtb_u_u1086) dtb_u_u1087) dtb_u_u1091) dtb_u_u1096) in (let dtb_u_u1101 = (match dtb_u_u1099 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1103) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1103))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1104) -> (Base_dDiagnostic.C_Check_OkC ({ f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = (Core.C_List__x58__x58_ ((v_dependencyRootOf dtb_u_u1104), Core.C_List_Nil)); f_PackageContext_contextAppRoots = Core.C_List_Nil; f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1101))))))

# 902 "Vunac/Frontend/Packages/Pkg.vuna"
let v_baseOnlyContext_u_udirect = (fun (nFs : string) (nEnv : string) (base : string) _u_ueffTok -> (let dtb_u_u1099 = ((((v_loadPackage_u_udirect nFs) nEnv) base) _u_ueffTok) in (let dtb_u_u1101 = (match dtb_u_u1099 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1103) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1103))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1104) -> (Base_dDiagnostic.C_Check_OkC ({ f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = (Core.C_List__x58__x58_ ((v_dependencyRootOf dtb_u_u1104), Core.C_List_Nil)); f_PackageContext_contextAppRoots = Core.C_List_Nil; f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1101)))

# 915 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextAt = (fun (dtb_u_u1105 : string) (dtb_u_u1106 : string) (dtb_u_u1110 : string) -> (Obj.repr ((fun (dtb_u_u1115 : Core.t_EffUnit) -> (let dtb_u_u1118 = (((v_findManifestDirMaybe_u_udirect dtb_u_u1105) dtb_u_u1110) dtb_u_u1115) in (match dtb_u_u1118 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1119) -> (let dtb_u_u1127 = (((v_loadManifestAt_u_udirect dtb_u_u1105) (dtb_u_u1119 ^ "/vuna.toml")) dtb_u_u1115) in (match dtb_u_u1127 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1128) -> (let dtb_u_u1130 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1128)) in dtb_u_u1130)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1132) -> (match (dtb_u_u1132).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1140 = ((((v_loadWorkspace_u_udirect dtb_u_u1105) dtb_u_u1106) dtb_u_u1119) dtb_u_u1115) in (let dtb_u_u1142 = (match dtb_u_u1140 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1144) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1144))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1145) -> (Base_dDiagnostic.C_Check_OkC ((v_workspaceContext dtb_u_u1145)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1142))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1146) -> (let dtb_u_u1154 = ((((v_loadPackage_u_udirect dtb_u_u1105) dtb_u_u1106) dtb_u_u1119) dtb_u_u1115) in (let dtb_u_u1156 = (match dtb_u_u1154 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1158) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1158))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1159) -> (Base_dDiagnostic.C_Check_OkC ((v_packageContext dtb_u_u1159)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1156))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1167 = ((((v_locateBase_u_udirect dtb_u_u1105) dtb_u_u1106) Core.C_Unit_MkUnit) dtb_u_u1115) in (match dtb_u_u1167 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1168) -> (let dtb_u_u1170 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1168)) in dtb_u_u1170)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1172) -> ((((v_baseOnlyContext_u_udirect dtb_u_u1105) dtb_u_u1106) dtb_u_u1172) dtb_u_u1115)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 915 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextAt_u_udirect = (fun (nFs : string) (nEnv : string) (start : string) _u_ueffTok -> (let dtb_u_u1118 = (((v_findManifestDirMaybe_u_udirect nFs) start) _u_ueffTok) in (match dtb_u_u1118 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1119) -> (let dtb_u_u1127 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u1119 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u1127 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1128) -> (let dtb_u_u1130 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1128)) in dtb_u_u1130)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1132) -> (match (dtb_u_u1132).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1140 = ((((v_loadWorkspace_u_udirect nFs) nEnv) dtb_u_u1119) _u_ueffTok) in (let dtb_u_u1142 = (match dtb_u_u1140 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1144) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1144))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1145) -> (Base_dDiagnostic.C_Check_OkC ((v_workspaceContext dtb_u_u1145)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1142))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1146) -> (let dtb_u_u1154 = ((((v_loadPackage_u_udirect nFs) nEnv) dtb_u_u1119) _u_ueffTok) in (let dtb_u_u1156 = (match dtb_u_u1154 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1158) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1158))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1159) -> (Base_dDiagnostic.C_Check_OkC ((v_packageContext dtb_u_u1159)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1156))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1167 = ((((v_locateBase_u_udirect nFs) nEnv) Core.C_Unit_MkUnit) _u_ueffTok) in (match dtb_u_u1167 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1168) -> (let dtb_u_u1170 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1168)) in dtb_u_u1170)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1172) -> ((((v_baseOnlyContext_u_udirect nFs) nEnv) dtb_u_u1172) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 963 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextWithAppOrTest = (fun (dtb_u_u1173 : string) (dtb_u_u1174 : string) (dtb_u_u1178 : string) (dtb_u_u1179 : t_PackageContext) -> (match (v_contextPackageOf dtb_u_u1179) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1181 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1179)) in (Obj.repr ((fun (dtb_u_u1182 : Core.t_EffUnit) -> dtb_u_u1181))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1183) -> (if ((B_dData_dString.v_startsWith ((v_packageDir dtb_u_u1183) ^ "/app/")) dtb_u_u1178) then (((v_packageAppContext dtb_u_u1173) dtb_u_u1174) dtb_u_u1183) else ((((v_contextWithTestIfUnder dtb_u_u1173) dtb_u_u1174) dtb_u_u1178) dtb_u_u1179))
  | _ -> failwith "DT: impossible branch"
))

# 963 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextWithAppOrTest_u_udirect = (fun (nFs : string) (nEnv : string) (absolute : string) (ctx : t_PackageContext) _u_ueffTok -> (match (v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1181 = (Base_dDiagnostic.C_Check_OkC (ctx)) in dtb_u_u1181)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1183) -> (if ((B_dData_dString.v_startsWith ((v_packageDir dtb_u_u1183) ^ "/app/")) absolute) then ((((v_packageAppContext_u_udirect nFs) nEnv) dtb_u_u1183) _u_ueffTok) else (((((v_contextWithTestIfUnder_u_udirect nFs) nEnv) absolute) ctx) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))

# 952 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextForFile = (fun (dtb_u_u1184 : string) (dtb_u_u1185 : string) (dtb_u_u1189 : string) -> (Obj.repr ((fun (dtb_u_u1194 : Core.t_EffUnit) -> (let dtb_u_u1197 = (((v_absolutePath_u_udirect dtb_u_u1185) dtb_u_u1189) dtb_u_u1194) in (let dtb_u_u1205 = ((((v_contextAt_u_udirect dtb_u_u1184) dtb_u_u1185) (Frontend_dManifest.v_manifestDir dtb_u_u1197)) dtb_u_u1194) in (match dtb_u_u1205 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1206) -> (let dtb_u_u1208 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1206)) in dtb_u_u1208)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1210) -> (((((v_contextWithAppOrTest_u_udirect dtb_u_u1184) dtb_u_u1185) dtb_u_u1197) dtb_u_u1210) dtb_u_u1194)
  | _ -> failwith "DT: impossible branch"
)))))))

# 952 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextForFile_u_udirect = (fun (nFs : string) (nEnv : string) (path : string) _u_ueffTok -> (let dtb_u_u1197 = (((v_absolutePath_u_udirect nEnv) path) _u_ueffTok) in (let dtb_u_u1205 = ((((v_contextAt_u_udirect nFs) nEnv) (Frontend_dManifest.v_manifestDir dtb_u_u1197)) _u_ueffTok) in (match dtb_u_u1205 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1206) -> (let dtb_u_u1208 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1206)) in dtb_u_u1208)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1210) -> (((((v_contextWithAppOrTest_u_udirect nFs) nEnv) dtb_u_u1197) dtb_u_u1210) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 977 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextForDir = (fun (dtb_u_u1211 : string) (dtb_u_u1212 : string) (dtb_u_u1216 : string) -> (Obj.repr ((fun (dtb_u_u1221 : Core.t_EffUnit) -> (let dtb_u_u1224 = (((v_absolutePath_u_udirect dtb_u_u1212) dtb_u_u1216) dtb_u_u1221) in (let dtb_u_u1232 = ((((v_contextAt_u_udirect dtb_u_u1211) dtb_u_u1212) dtb_u_u1224) dtb_u_u1221) in (match dtb_u_u1232 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1233) -> (let dtb_u_u1235 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1233)) in dtb_u_u1235)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1237) -> (((((v_contextWithTestIfUnder_u_udirect dtb_u_u1211) dtb_u_u1212) dtb_u_u1224) dtb_u_u1237) dtb_u_u1221)
  | _ -> failwith "DT: impossible branch"
)))))))

# 977 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextForDir_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (let dtb_u_u1224 = (((v_absolutePath_u_udirect nEnv) dir) _u_ueffTok) in (let dtb_u_u1232 = ((((v_contextAt_u_udirect nFs) nEnv) dtb_u_u1224) _u_ueffTok) in (match dtb_u_u1232 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1233) -> (let dtb_u_u1235 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1233)) in dtb_u_u1235)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1237) -> (((((v_contextWithTestIfUnder_u_udirect nFs) nEnv) dtb_u_u1224) dtb_u_u1237) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 75 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextDir = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__322; f_PackageContext_contextPackage = dtb__323; f_PackageContext_contextRoots = dtb__324; f_PackageContext_contextAppRoots = dtb__325; f_PackageContext_contextPackageName = dtb__326; f_PackageContext_contextRelease = dtb__327 } -> dtb__322
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextPackage = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__328; f_PackageContext_contextPackage = dtb__329; f_PackageContext_contextRoots = dtb__330; f_PackageContext_contextAppRoots = dtb__331; f_PackageContext_contextPackageName = dtb__332; f_PackageContext_contextRelease = dtb__333 } -> dtb__329
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextRoots = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__334; f_PackageContext_contextPackage = dtb__335; f_PackageContext_contextRoots = dtb__336; f_PackageContext_contextAppRoots = dtb__337; f_PackageContext_contextPackageName = dtb__338; f_PackageContext_contextRelease = dtb__339 } -> dtb__336
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextKey = (fun (ctx : t_PackageContext) -> ((B_dData_dString.v_join "|") (Core.C_List__x58__x58_ ((v_contextDir ctx), ((B_dData_dList.v_map v_rootDir) (v_contextRoots ctx))))))

# 110 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextIsTest = (fun (ctx : t_PackageContext) -> ((v_hasTestRoot (v_contextDir ctx)) (v_contextRoots ctx)))

# 79 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextAppRoots = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__340; f_PackageContext_contextPackage = dtb__341; f_PackageContext_contextRoots = dtb__342; f_PackageContext_contextAppRoots = dtb__343; f_PackageContext_contextPackageName = dtb__344; f_PackageContext_contextRelease = dtb__345 } -> dtb__343
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextPackageName = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__346; f_PackageContext_contextPackage = dtb__347; f_PackageContext_contextRoots = dtb__348; f_PackageContext_contextAppRoots = dtb__349; f_PackageContext_contextPackageName = dtb__350; f_PackageContext_contextRelease = dtb__351 } -> dtb__350
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vunac/Frontend/Packages/Pkg.vuna"
let v_contextRelease = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__352; f_PackageContext_contextPackage = dtb__353; f_PackageContext_contextRoots = dtb__354; f_PackageContext_contextAppRoots = dtb__355; f_PackageContext_contextPackageName = dtb__356; f_PackageContext_contextRelease = dtb__357 } -> dtb__357
  | _ -> failwith "DT: impossible branch"
))

# 621 "Vunac/Frontend/Packages/Pkg.vuna"
let v_workspaceDir = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__358; f_Workspace_workspaceRoot = dtb__359; f_Workspace_workspaceMembers = dtb__360 } -> dtb__358
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vunac/Frontend/Packages/Pkg.vuna"
let v_workspaceRoot = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__361; f_Workspace_workspaceRoot = dtb__362; f_Workspace_workspaceMembers = dtb__363 } -> dtb__362
  | _ -> failwith "DT: impossible branch"
))

# 623 "Vunac/Frontend/Packages/Pkg.vuna"
let v_workspaceMembers = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__364; f_Workspace_workspaceRoot = dtb__365; f_Workspace_workspaceMembers = dtb__366 } -> dtb__366
  | _ -> failwith "DT: impossible branch"
))
