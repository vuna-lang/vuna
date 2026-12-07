open Vuna_runtime
type t_RootKind = C_RootKind_RootLib | C_RootKind_RootApp
and t_Root = { f_Root_rootDir : string; f_Root_rootPkgDir : string; f_Root_rootName : string; f_Root_rootExports : string Vuna_dCore.t_List B_dData_dMaybe.t_Maybe; f_Root_rootLayerRules : Frontend_dManifest.t_Layer Vuna_dCore.t_List; f_Root_rootImplicitImports : bool; f_Root_rootKind : t_RootKind }
and t_Package = { f_Package_packageManifest : Frontend_dManifest.t_Manifest; f_Package_packageDependencies : t_Package Vuna_dCore.t_List; f_Package_packageAppDependencies : Frontend_dManifest.t_Dependency Vuna_dCore.t_List; f_Package_packageTestDependencies : Frontend_dManifest.t_Dependency Vuna_dCore.t_List; f_Package_packageDir : string }
and t_PackageContext = { f_PackageContext_contextDir : string; f_PackageContext_contextPackage : t_Package B_dData_dMaybe.t_Maybe; f_PackageContext_contextRoots : t_Root Vuna_dCore.t_List; f_PackageContext_contextAppRoots : t_Root Vuna_dCore.t_List; f_PackageContext_contextPackageName : string; f_PackageContext_contextRelease : bool }
and t_Workspace = { f_Workspace_workspaceDir : string; f_Workspace_workspaceRoot : t_Package B_dData_dMaybe.t_Maybe; f_Workspace_workspaceMembers : t_Package Vuna_dCore.t_List }

# 85 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootLayers = (fun (mc0 : t_Root) -> (match mc0 with
  | { f_Root_rootDir = dtb__0; f_Root_rootPkgDir = dtb__1; f_Root_rootName = dtb__2; f_Root_rootExports = dtb__3; f_Root_rootLayerRules = dtb__4; f_Root_rootImplicitImports = dtb__5; f_Root_rootKind = dtb__6 } -> dtb__4
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackageOf = (fun (ctx : t_PackageContext) -> (ctx).f_PackageContext_contextPackage)

# 98 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextWithPackageName = (fun (pkg : string) (ctx : t_PackageContext) -> { ctx with f_PackageContext_contextPackageName = pkg })

# 111 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_clearImplicitImportsRoot = (fun (r : t_Root) -> { r with f_Root_rootImplicitImports = false })

# 103 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextWithoutImplicitImports = (fun (ctx : t_PackageContext) -> { ctx with f_PackageContext_contextRoots = ((B_dData_dList.v_map v_clearImplicitImportsRoot) (ctx).f_PackageContext_contextRoots); f_PackageContext_contextAppRoots = ((B_dData_dList.v_map v_clearImplicitImportsRoot) (ctx).f_PackageContext_contextAppRoots) })

# 172 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextWithRelease = (fun (release : bool) (ctx : t_PackageContext) -> { ctx with f_PackageContext_contextRelease = release })

# 175 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageName = (fun (package : t_Package) -> (match ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> dtb__7
  | _ -> failwith "DT: impossible branch"
))

# 181 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageExports = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestExports)

# 184 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageLayers = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestLayers)

# 187 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageImplicitImports = (fun (package : t_Package) -> ((package).f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestImplicitImports)

# 196 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_absolutePath = (fun (dtb_u_u21 : string) (dtb_u_u24 : string) -> (Obj.repr ((fun (dtb_u_u29 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u30 = Obj.obj ((if ((B_dData_dString.v_startsWith "/") dtb_u_u24) then (let dtb_u_u33 = (Base_dLoc.v_normalizePath dtb_u_u24) in (Obj.repr ((fun (dtb_u_u34 : Vuna_dCore.t_EffUnit) -> dtb_u_u33)))) else (Obj.repr ((fun (dtb_u_u39 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u42 = ((B_dEffect_dEnv.v_envGetCwd_u_udirect dtb_u_u21) dtb_u_u39) in (let dtb_u_u44 = (Base_dLoc.v_normalizePath (String.concat "" [dtb_u_u42; "/"; dtb_u_u24])) in dtb_u_u44))))))) in (let dtb_u_u46 = (dtb_u_u30 dtb_u_u29) in (((B_dEffect_dEnv.v_envRealPath_u_udirect dtb_u_u21) dtb_u_u46) dtb_u_u29)))))))

# 196 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_absolutePath_u_udirect = (fun (nEnv : string) (path : string) _u_ueffTok -> (let dtb_u_u30 = Obj.obj ((if ((B_dData_dString.v_startsWith "/") path) then (let dtb_u_u33 = (Base_dLoc.v_normalizePath path) in (Obj.repr ((fun (dtb_u_u34 : Vuna_dCore.t_EffUnit) -> dtb_u_u33)))) else (Obj.repr ((fun (dtb_u_u39 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u42 = ((B_dEffect_dEnv.v_envGetCwd_u_udirect nEnv) dtb_u_u39) in (let dtb_u_u44 = (Base_dLoc.v_normalizePath (String.concat "" [dtb_u_u42; "/"; path])) in dtb_u_u44))))))) in (let dtb_u_u46 = (dtb_u_u30 _u_ueffTok) in (((B_dEffect_dEnv.v_envRealPath_u_udirect nEnv) dtb_u_u46) _u_ueffTok))))

# 208 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_joinPathsText = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__13 with
  | Vuna_dCore.C_List_Nil -> dtb__12
  | _ -> (String.concat "" [dtb__12; ", "; (v_joinPathsText dtb__13)])
)
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_findWorkspaceUp = (fun (dtb_u_u50 : string) (dtb_u_u53 : int) (dtb_u_u54 : string) (dtb_u_u55 : string) -> (if (dtb_u_u53 <= 0) then (let dtb_u_u57 = dtb_u_u55 in (Obj.repr ((fun (dtb_u_u58 : Vuna_dCore.t_EffUnit) -> dtb_u_u57)))) else (Obj.repr ((fun (dtb_u_u63 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u66 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u50) (dtb_u_u54 ^ "/vuna.toml")) dtb_u_u63) in (if dtb_u_u66 then (let dtb_u_u74 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u50) (dtb_u_u54 ^ "/vuna.toml")) dtb_u_u63) in (match ((Frontend_dManifest.v_parseManifest (dtb_u_u54 ^ "/vuna.toml")) dtb_u_u74) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u75) -> (if (dtb_u_u75).Frontend_dManifest.f_Manifest_manifestIsWorkspace then (let dtb_u_u77 = dtb_u_u54 in dtb_u_u77) else (((((v_workspaceUp_u_udirect dtb_u_u50) dtb_u_u53) dtb_u_u54) dtb_u_u55) dtb_u_u63))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u79) -> (((((v_workspaceUp_u_udirect dtb_u_u50) dtb_u_u53) dtb_u_u54) dtb_u_u55) dtb_u_u63)
  | _ -> failwith "DT: impossible branch"
)) else (((((v_workspaceUp_u_udirect dtb_u_u50) dtb_u_u53) dtb_u_u54) dtb_u_u55) dtb_u_u63))))))))
# 243 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_workspaceUp = (fun (dtb_u_u80 : string) (dtb_u_u83 : int) (dtb_u_u84 : string) (dtb_u_u85 : string) -> (let dtb_u_u86 = (Base_dStore.v_storeParentPathOf dtb_u_u84) in (if (dtb_u_u86 = dtb_u_u84) then (let dtb_u_u88 = dtb_u_u85 in (Obj.repr ((fun (dtb_u_u89 : Vuna_dCore.t_EffUnit) -> dtb_u_u88)))) else ((((v_findWorkspaceUp dtb_u_u80) (dtb_u_u83 - 1)) dtb_u_u86) dtb_u_u85))))
# 227 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findWorkspaceUp_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (start : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u57 = start in dtb_u_u57) else (let dtb_u_u66 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (if dtb_u_u66 then (let dtb_u_u74 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (match ((Frontend_dManifest.v_parseManifest (dir ^ "/vuna.toml")) dtb_u_u74) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u75) -> (if (dtb_u_u75).Frontend_dManifest.f_Manifest_manifestIsWorkspace then (let dtb_u_u77 = dir in dtb_u_u77) else (((((v_workspaceUp_u_udirect nFs) fuel) dir) start) _u_ueffTok))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u79) -> (((((v_workspaceUp_u_udirect nFs) fuel) dir) start) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (((((v_workspaceUp_u_udirect nFs) fuel) dir) start) _u_ueffTok)))))
# 243 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_workspaceUp_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (start : string) _u_ueffTok -> (let dtb_u_u86 = (Base_dStore.v_storeParentPathOf dir) in (if (dtb_u_u86 = dir) then (let dtb_u_u88 = start in dtb_u_u88) else (((((v_findWorkspaceUp_u_udirect nFs) (fuel - 1)) dtb_u_u86) start) _u_ueffTok))))

# 221 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootAbsEff = (fun (nFs : string) (start : string) -> (let base = (Base_dLoc.v_normalizePath start) in ((((v_findWorkspaceUp nFs) ((2 * (String.length base)) + 4)) base) base)))

# 221 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootAbsEff_u_udirect = (fun (nFs : string) (start : string) _u_ueffTok -> (let dtb_u_u94 = (Base_dLoc.v_normalizePath start) in (((((v_findWorkspaceUp_u_udirect nFs) ((2 * (String.length dtb_u_u94)) + 4)) dtb_u_u94) dtb_u_u94) _u_ueffTok)))

# 215 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootEff = (fun (dtb_u_u95 : string) (dtb_u_u96 : string) (dtb_u_u100 : string) -> (Obj.repr ((fun (dtb_u_u105 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u108 = (((v_absolutePath_u_udirect dtb_u_u96) dtb_u_u100) dtb_u_u105) in (((v_projectRootAbsEff_u_udirect dtb_u_u95) dtb_u_u108) dtb_u_u105))))))

# 215 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_projectRootEff_u_udirect = (fun (nFs : string) (nEnv : string) (start : string) _u_ueffTok -> (let dtb_u_u108 = (((v_absolutePath_u_udirect nEnv) start) _u_ueffTok) in (((v_projectRootAbsEff_u_udirect nFs) dtb_u_u108) _u_ueffTok)))

# 250 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_pkgStoreRootOf = (fun (projectRoot : string) -> (projectRoot ^ "/.vuna/packages"))

# 255 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadManifestAt = (fun (dtb_u_u110 : string) (dtb_u_u113 : string) -> (Obj.repr ((fun (dtb_u_u118 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u121 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u110) dtb_u_u113) dtb_u_u118) in (if dtb_u_u121 then (let dtb_u_u129 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u110) dtb_u_u113) dtb_u_u118) in (let dtb_u_u131 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u113) dtb_u_u129) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u133) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u133))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u134) -> (match (Frontend_dManifest.v_validateManifest dtb_u_u134) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u135) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u135))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u136) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u136))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u131)) else (let dtb_u_u138 = (((Base_dErrorCatalog_dPackage.v_pkgPath1 dtb_u_u113) (Base_dErrorCatalog_dPackage.C_PkgError_MissingManifest ((Base_dLoc.v_normalizePath (Frontend_dManifest.v_manifestDir dtb_u_u113))))) (Base_dLoc.v_normalizePath (Frontend_dManifest.v_manifestDir dtb_u_u113))) in dtb_u_u138)))))))

# 255 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadManifestAt_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u121 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u121 then (let dtb_u_u129 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u131 = (match ((Frontend_dManifest.v_parseManifest path) dtb_u_u129) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u133) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u133))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u134) -> (match (Frontend_dManifest.v_validateManifest dtb_u_u134) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u135) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u135))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u136) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u136))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u131)) else (let dtb_u_u138 = (((Base_dErrorCatalog_dPackage.v_pkgPath1 path) (Base_dErrorCatalog_dPackage.C_PkgError_MissingManifest ((Base_dLoc.v_normalizePath (Frontend_dManifest.v_manifestDir path))))) (Base_dLoc.v_normalizePath (Frontend_dManifest.v_manifestDir path))) in dtb_u_u138))))

# 273 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_manifestNameString = (fun (manifest : Frontend_dManifest.t_Manifest) -> (match (manifest).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__30) -> dtb__30
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_memStackDir = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__31, dtb__32) -> (if (((Vuna_dCore.v__x61__x61_ _uctx0) (B_dData_dTuple_dOps.v_firstOf dtb__31)) mc0) then true else (((v_memStackDir _uctx0) mc0) dtb__32))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 285 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_cyclePrefix = (fun _uctx0 mc0 mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__33, dtb__34) -> (if (((Vuna_dCore.v__x61__x61_ _uctx0) (B_dData_dTuple_dOps.v_firstOf dtb__33)) mc0) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dCore.C_List__x58__x58_ (dtb__33, Vuna_dCore.C_List_Nil)))) else (match (((v_cyclePrefix _uctx0) mc0) dtb__34) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dCore.C_List__x58__x58_ (dtb__33, dtb__35))))
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 295 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_cycleMessage = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (match (((v_cyclePrefix B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) mc0) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ("pkg: dependency cycle at " ^ mc0)
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> ("pkg: dependency cycle: " ^ (Base_dLoc.v_joinArrows ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (B_dData_dList.v_reverse dtb__37))) (Vuna_dCore.C_List__x58__x58_ (dtb__36, Vuna_dCore.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ("pkg: dependency cycle at " ^ mc0)
  | _ -> failwith "DT: impossible branch"
))

# 303 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_dependencyNameOk = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> (((Vuna_dCore.v__x61__x61_ _uctx0) dtb__38) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_mismatchMessage = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> (String.concat "" ["pkg: dependency "; dtb__39; " expects package name "; dtb__39; " but found "; mc1])
  | B_dData_dMaybe.C_Maybe_Nothing -> "pkg: package name mismatch"
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originRecordPath = (fun (dir : string) -> (dir ^ "/.origin"))

# 361 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_keepOriginLines = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__40, dtb__41) -> (let t = (B_dData_dString.v_trim dtb__40) in (if (t = "") then (v_keepOriginLines dtb__41) else (Vuna_dCore.C_List__x58__x58_ (t, (v_keepOriginLines dtb__41)))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 358 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originLines = (fun (originText : string) -> (v_keepOriginLines ((B_dData_dString.v_split "\n") originText)))

# 368 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_originHas = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__42, dtb__43) -> (if (dtb__42 = mc0) then true else ((v_originHas mc0) dtb__43))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 372 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originDetail = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List_Nil -> (String.concat "" ["declared "; mc0; ", store recorded no source"])
  | _ -> (String.concat "" ["declared "; mc0; ", store recorded "; ((B_dData_dString.v_join ", ") mc1)])
))

# 377 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_originRecorded = (fun (dep : Frontend_dManifest.t_Dependency) (originText : string) -> ((v_originHas (Frontend_dManifest.v_depSourceText (Frontend_dManifest.v_depSourceOf dep))) (v_originLines originText)))

# 382 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_provenanceDiagnostic = (fun (dep : Frontend_dManifest.t_Dependency) (originText : string) -> (let declared = (Frontend_dManifest.v_depSourceText (Frontend_dManifest.v_depSourceOf dep)) in (let detail = ((v_originDetail declared) (v_originLines originText)) in ((Base_dDiagnostic.v_withAbsent Base_dDiagnostic.C_NoSourceReason_NsPackageGraph) ((Base_dErrorCatalog_dPackage.v_pkgMsg (Base_dErrorCatalog_dPackage.C_PkgError_ProvenanceMismatch ((Frontend_dManifest.v_depAliasOf dep), detail))) (Vuna_dCore.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (Vuna_dCore.C_Vec__x58__x58_ (detail, Vuna_dCore.C_Vec_Nil)))))))))

# 395 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyProvenanceEff = (fun (dtb_u_u188 : string) (dtb_u_u191 : Frontend_dManifest.t_Dependency) (dtb_u_u192 : string) -> (let dtb_u_u193 = (v_originRecordPath dtb_u_u192) in (Obj.repr ((fun (dtb_u_u198 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u201 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u188) dtb_u_u193) dtb_u_u198) in (if dtb_u_u201 then (let dtb_u_u209 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u188) dtb_u_u193) dtb_u_u198) in (if ((v_originRecorded dtb_u_u191) dtb_u_u209) then (let dtb_u_u211 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u211) else (let dtb_u_u214 = (Base_dDiagnostic.C_Check_ErrC (((v_provenanceDiagnostic dtb_u_u191) dtb_u_u209))) in dtb_u_u214))) else (let dtb_u_u217 = (Base_dDiagnostic.C_Check_ErrC (((v_provenanceDiagnostic dtb_u_u191) ""))) in dtb_u_u217))))))))

# 395 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyProvenanceEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) _u_ueffTok -> (let dtb_u_u193 = (v_originRecordPath dir) in (let dtb_u_u201 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u193) _u_ueffTok) in (if dtb_u_u201 then (let dtb_u_u209 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u193) _u_ueffTok) in (if ((v_originRecorded dep) dtb_u_u209) then (let dtb_u_u211 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u211) else (let dtb_u_u214 = (Base_dDiagnostic.C_Check_ErrC (((v_provenanceDiagnostic dep) dtb_u_u209))) in dtb_u_u214))) else (let dtb_u_u217 = (Base_dDiagnostic.C_Check_ErrC (((v_provenanceDiagnostic dep) ""))) in dtb_u_u217)))))

# 409 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyIdentityEff = (fun (dtb_u_u219 : string) (dtb_u_u222 : Frontend_dManifest.t_Dependency) (dtb_u_u223 : string) (dtb_u_u224 : Frontend_dManifest.t_Manifest) -> (match (Frontend_dManifest.v_depIdentityOf dtb_u_u222) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u226 = (Base_dDiagnostic.C_Check_OkC (0)) in (Obj.repr ((fun (dtb_u_u227 : Vuna_dCore.t_EffUnit) -> dtb_u_u226))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u228) -> (Obj.repr ((fun (dtb_u_u233 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u236 = ((((Frontend_dPackages_dContent.v_packageSourceEff_u_udirect dtb_u_u219) dtb_u_u223) dtb_u_u224) dtb_u_u233) in (match dtb_u_u236 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u237) -> (let dtb_u_u239 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u237)) in dtb_u_u239)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u241) -> (let dtb_u_u242 = (Frontend_dPackages_dContent.v_identityHashOf dtb_u_u241) in (if ((Frontend_dPackages_dContent.v_normalizeHash dtb_u_u228) = dtb_u_u242) then (let dtb_u_u244 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u244) else (let dtb_u_u246 = (String.concat "" ["declared "; dtb_u_u228; ", actual "; dtb_u_u242]) in (let dtb_u_u248 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_IdentityMismatch ((Frontend_dManifest.v_depAliasOf dtb_u_u222), dtb_u_u246))) (Vuna_dCore.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dtb_u_u222), (Vuna_dCore.C_Vec__x58__x58_ (dtb_u_u246, Vuna_dCore.C_Vec_Nil))))) in dtb_u_u248))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyIdentityEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) (manifest : Frontend_dManifest.t_Manifest) _u_ueffTok -> (match (Frontend_dManifest.v_depIdentityOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u226 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u226)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u228) -> (let dtb_u_u236 = ((((Frontend_dPackages_dContent.v_packageSourceEff_u_udirect nFs) dir) manifest) _u_ueffTok) in (match dtb_u_u236 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u237) -> (let dtb_u_u239 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u237)) in dtb_u_u239)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u241) -> (let dtb_u_u242 = (Frontend_dPackages_dContent.v_identityHashOf dtb_u_u241) in (if ((Frontend_dPackages_dContent.v_normalizeHash dtb_u_u228) = dtb_u_u242) then (let dtb_u_u244 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u244) else (let dtb_u_u246 = (String.concat "" ["declared "; dtb_u_u228; ", actual "; dtb_u_u242]) in (let dtb_u_u248 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_IdentityMismatch ((Frontend_dManifest.v_depAliasOf dep), dtb_u_u246))) (Vuna_dCore.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (Vuna_dCore.C_Vec__x58__x58_ (dtb_u_u246, Vuna_dCore.C_Vec_Nil))))) in dtb_u_u248))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 430 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyPathHashEff = (fun (dtb_u_u250 : string) (dtb_u_u253 : Frontend_dManifest.t_Dependency) (dtb_u_u254 : string) -> (match (Frontend_dManifest.v_depHashOf dtb_u_u253) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u256 = (Base_dDiagnostic.C_Check_OkC (0)) in (Obj.repr ((fun (dtb_u_u257 : Vuna_dCore.t_EffUnit) -> dtb_u_u256))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u258) -> (Obj.repr ((fun (dtb_u_u263 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u266 = (((Frontend_dPackages_dContent.v_packageFilesEff_u_udirect dtb_u_u250) dtb_u_u254) dtb_u_u263) in (match dtb_u_u266 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u267) -> (let dtb_u_u269 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u267)) in dtb_u_u269)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u271) -> (let dtb_u_u272 = (Frontend_dPackages_dContent.v_contentHashOf { Frontend_dCanonical_dPkg.f_PackageSource_psName = ""; Frontend_dCanonical_dPkg.f_PackageSource_psExports = Vuna_dCore.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psDeps = Vuna_dCore.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psFiles = dtb_u_u271 }) in (if ((Frontend_dPackages_dContent.v_verifyHash dtb_u_u258) dtb_u_u272) then (let dtb_u_u274 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u274) else (let dtb_u_u276 = (String.concat "" ["declared "; dtb_u_u258; ", actual "; dtb_u_u272]) in (let dtb_u_u278 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_HashMismatch ((Frontend_dManifest.v_depAliasOf dtb_u_u253), dtb_u_u276))) (Vuna_dCore.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dtb_u_u253), (Vuna_dCore.C_Vec__x58__x58_ (dtb_u_u276, Vuna_dCore.C_Vec_Nil))))) in dtb_u_u278))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 430 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_verifyPathHashEff_u_udirect = (fun (nFs : string) (dep : Frontend_dManifest.t_Dependency) (dir : string) _u_ueffTok -> (match (Frontend_dManifest.v_depHashOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u256 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u256)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u258) -> (let dtb_u_u266 = (((Frontend_dPackages_dContent.v_packageFilesEff_u_udirect nFs) dir) _u_ueffTok) in (match dtb_u_u266 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u267) -> (let dtb_u_u269 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u267)) in dtb_u_u269)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u271) -> (let dtb_u_u272 = (Frontend_dPackages_dContent.v_contentHashOf { Frontend_dCanonical_dPkg.f_PackageSource_psName = ""; Frontend_dCanonical_dPkg.f_PackageSource_psExports = Vuna_dCore.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psDeps = Vuna_dCore.C_List_Nil; Frontend_dCanonical_dPkg.f_PackageSource_psFiles = dtb_u_u271 }) in (if ((Frontend_dPackages_dContent.v_verifyHash dtb_u_u258) dtb_u_u272) then (let dtb_u_u274 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u274) else (let dtb_u_u276 = (String.concat "" ["declared "; dtb_u_u258; ", actual "; dtb_u_u272]) in (let dtb_u_u278 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_HashMismatch ((Frontend_dManifest.v_depAliasOf dep), dtb_u_u276))) (Vuna_dCore.C_Vec__x58__x58_ ((Frontend_dManifest.v_depAliasOf dep), (Vuna_dCore.C_Vec__x58__x58_ (dtb_u_u276, Vuna_dCore.C_Vec_Nil))))) in dtb_u_u278))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 500 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_emptyPackageMemo = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)

# 503 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoLookup = (fun (dtb_u_u282 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u283 : string) -> (Obj.repr ((fun (dtb_u_u288 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u291 = ((B_dContainer_dMutRef.v_read_u_udirect dtb_u_u282) dtb_u_u288) in (let dtb_u_u293 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb_u_u283) dtb_u_u291) in dtb_u_u293))))))

# 503 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoLookup_u_udirect = (fun (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dir : string) _u_ueffTok -> (let dtb_u_u291 = ((B_dContainer_dMutRef.v_read_u_udirect memo) _u_ueffTok) in (let dtb_u_u293 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dir) dtb_u_u291) in dtb_u_u293)))

# 509 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoInsert = (fun (dtb_u_u297 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u298 : string) (dtb_u_u299 : t_Package) -> (Obj.repr ((fun (dtb_u_u304 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u307 = ((B_dContainer_dMutRef.v_read_u_udirect dtb_u_u297) dtb_u_u304) in (((B_dContainer_dMutRef.v_write_u_udirect dtb_u_u297) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb_u_u298) dtb_u_u299) dtb_u_u307)) dtb_u_u304))))))

# 509 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_memoInsert_u_udirect = (fun (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dir : string) (pkg : t_Package) _u_ueffTok -> (let dtb_u_u307 = ((B_dContainer_dMutRef.v_read_u_udirect memo) _u_ueffTok) in (((B_dContainer_dMutRef.v_write_u_udirect memo) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dir) pkg) dtb_u_u307)) _u_ueffTok)))

# 315 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_loadStoreDependency = (fun (dtb_u_u308 : string) (dtb_u_u309 : string) (dtb_u_u314 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u315 : string) (dtb_u_u316 : int) (dtb_u_u317 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (dtb_u_u318 : Frontend_dManifest.t_Dependency) -> (match (Frontend_dManifest.v_depHashOf dtb_u_u318) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u320 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u318)))) (Frontend_dManifest.v_depAliasOf dtb_u_u318)) in (Obj.repr ((fun (dtb_u_u321 : Vuna_dCore.t_EffUnit) -> dtb_u_u320))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u322) -> (let dtb_u_u323 = (Frontend_dPackages_dContent.v_normalizeHash dtb_u_u322) in (let dtb_u_u324 = (String.concat "" [dtb_u_u315; "/pkgs/"; dtb_u_u323]) in (Obj.repr ((fun (dtb_u_u329 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u332 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u308) (dtb_u_u324 ^ "/.complete")) dtb_u_u329) in (if dtb_u_u332 then (let dtb_u_u340 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u308) (dtb_u_u324 ^ "/.complete")) dtb_u_u329) in (if (dtb_u_u340 = dtb_u_u323) then (let dtb_u_u348 = ((((v_verifyProvenanceEff_u_udirect dtb_u_u308) dtb_u_u318) dtb_u_u324) dtb_u_u329) in (match dtb_u_u348 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u349) -> (let dtb_u_u351 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u349)) in dtb_u_u351)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u353) -> (let dtb_u_u361 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u308) dtb_u_u309) dtb_u_u314) dtb_u_u315) dtb_u_u316) dtb_u_u317) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dtb_u_u318)))) dtb_u_u324) dtb_u_u329) in (match dtb_u_u361 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u362) -> (let dtb_u_u364 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u362)) in dtb_u_u364)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u366) -> (let dtb_u_u374 = (((((v_verifyIdentityEff_u_udirect dtb_u_u308) dtb_u_u318) dtb_u_u324) (dtb_u_u366).f_Package_packageManifest) dtb_u_u329) in (match dtb_u_u374 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u375) -> (let dtb_u_u377 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u375)) in dtb_u_u377)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u379) -> (let dtb_u_u381 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u366)) in dtb_u_u381)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u384 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u318)))) (Frontend_dManifest.v_depAliasOf dtb_u_u318)) in dtb_u_u384))) else (let dtb_u_u387 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_NotMaterialized ((Frontend_dManifest.v_depAliasOf dtb_u_u318)))) (Frontend_dManifest.v_depAliasOf dtb_u_u318)) in dtb_u_u387))))))))
  | _ -> failwith "DT: impossible branch"
))
# 450 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadDependencyList = (fun (dtb_u_u389 : string) (dtb_u_u390 : string) (dtb_u_u395 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u396 : string) (dtb_u_u397 : int) (dtb_u_u398 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (dtb_u_u399 : string) (dtb_u_u400 : Frontend_dManifest.t_Dependency Vuna_dCore.t_List) -> (if (dtb_u_u397 <= 0) then (let dtb_u_u402 = (Base_dDiagnostic.v_icFuel "pkg") in (Obj.repr ((fun (dtb_u_u403 : Vuna_dCore.t_EffUnit) -> dtb_u_u402)))) else (match dtb_u_u400 with
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u405 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u406 : Vuna_dCore.t_EffUnit) -> dtb_u_u405))))
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u407, dtb_u_u408) -> (Obj.repr ((fun (dtb_u_u413 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u416 = (((((((((v_loadOneDependency_u_udirect dtb_u_u389) dtb_u_u390) dtb_u_u395) dtb_u_u396) (dtb_u_u397 - 1)) dtb_u_u398) dtb_u_u399) dtb_u_u407) dtb_u_u413) in (match dtb_u_u416 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u417) -> (let dtb_u_u419 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u417)) in dtb_u_u419)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u421) -> (let dtb_u_u429 = (((((((((v_loadDependencyList_u_udirect dtb_u_u389) dtb_u_u390) dtb_u_u395) dtb_u_u396) (dtb_u_u397 - 1)) dtb_u_u398) dtb_u_u399) dtb_u_u408) dtb_u_u413) in (let dtb_u_u431 = (match dtb_u_u429 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u433) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u433))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u434) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (dtb_u_u421, dtb_u_u434))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u431))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 472 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadOneDependency = (fun (dtb_u_u435 : string) (dtb_u_u436 : string) (dtb_u_u441 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u442 : string) (dtb_u_u443 : int) (dtb_u_u444 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (dtb_u_u445 : string) (dtb_u_u446 : Frontend_dManifest.t_Dependency) -> (match (Frontend_dManifest.v_depSourceOf dtb_u_u446) with
  | Frontend_dManifest.C_DependencySource_DepPath (dtb_u_u447) -> (let dtb_u_u448 = ((Base_dLoc.v_joinPath dtb_u_u445) dtb_u_u447) in (Obj.repr ((fun (dtb_u_u453 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u456 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u435) dtb_u_u436) dtb_u_u441) dtb_u_u442) dtb_u_u443) dtb_u_u444) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dtb_u_u446)))) dtb_u_u448) dtb_u_u453) in (match dtb_u_u456 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u457) -> (let dtb_u_u459 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u457)) in dtb_u_u459)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u461) -> (let dtb_u_u469 = ((((v_verifyPathHashEff_u_udirect dtb_u_u435) dtb_u_u446) dtb_u_u448) dtb_u_u453) in (match dtb_u_u469 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u470) -> (let dtb_u_u472 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u470)) in dtb_u_u472)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u474) -> (let dtb_u_u482 = (((((v_verifyIdentityEff_u_udirect dtb_u_u435) dtb_u_u446) dtb_u_u448) (dtb_u_u461).f_Package_packageManifest) dtb_u_u453) in (match dtb_u_u482 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u483) -> (let dtb_u_u485 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u483)) in dtb_u_u485)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u487) -> (let dtb_u_u489 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u461)) in dtb_u_u489)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | Frontend_dManifest.C_DependencySource_DepGit (dtb_u_u491, dtb_u_u492) -> (((((((v_loadStoreDependency dtb_u_u435) dtb_u_u436) dtb_u_u441) dtb_u_u442) dtb_u_u443) dtb_u_u444) dtb_u_u446)
  | Frontend_dManifest.C_DependencySource_DepUrl (dtb_u_u493) -> (((((((v_loadStoreDependency dtb_u_u435) dtb_u_u436) dtb_u_u441) dtb_u_u442) dtb_u_u443) dtb_u_u444) dtb_u_u446)
  | _ -> failwith "DT: impossible branch"
))
# 515 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadPackageWalk = (fun (dtb_u_u494 : string) (dtb_u_u495 : string) (dtb_u_u500 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (dtb_u_u501 : string) (dtb_u_u502 : int) (dtb_u_u503 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (dtb_u_u504 : string B_dData_dMaybe.t_Maybe) (dtb_u_u505 : string) -> (if (dtb_u_u502 <= 0) then (let dtb_u_u507 = (Base_dDiagnostic.v_icFuel "pkg") in (Obj.repr ((fun (dtb_u_u508 : Vuna_dCore.t_EffUnit) -> dtb_u_u507)))) else (let dtb_u_u509 = (Base_dLoc.v_normalizePath dtb_u_u505) in (if (((v_memStackDir B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb_u_u509) dtb_u_u503) then (let dtb_u_u511 = (Base_dErrorCatalog_dPackage.v_pkgInvalid (((v_cycleMessage dtb_u_u509) dtb_u_u504) dtb_u_u503)) in (Obj.repr ((fun (dtb_u_u512 : Vuna_dCore.t_EffUnit) -> dtb_u_u511)))) else (Obj.repr ((fun (dtb_u_u517 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u520 = (((v_memoLookup_u_udirect dtb_u_u500) dtb_u_u509) dtb_u_u517) in (match dtb_u_u520 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u521) -> (if (((v_dependencyNameOk B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb_u_u504) (v_packageName dtb_u_u521)) then (let dtb_u_u523 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u521)) in dtb_u_u523) else (let dtb_u_u526 = (Base_dErrorCatalog_dPackage.v_pkgInvalid ((v_mismatchMessage dtb_u_u504) (v_packageName dtb_u_u521))) in dtb_u_u526))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u535 = (((v_loadManifestAt_u_udirect dtb_u_u494) (dtb_u_u509 ^ "/vuna.toml")) dtb_u_u517) in (match dtb_u_u535 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u536) -> (let dtb_u_u538 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u536)) in dtb_u_u538)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u540) -> (match (dtb_u_u540).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u542 = ((Base_dErrorCatalog_dPackage.v_pkgPath0 (dtb_u_u540).Frontend_dManifest.f_Manifest_manifestPath) Base_dErrorCatalog_dPackage.C_PkgError_NotPackage) in dtb_u_u542)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u544) -> (let dtb_u_u545 = (v_manifestNameString dtb_u_u540) in (if (((v_dependencyNameOk B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb_u_u504) dtb_u_u545) then (let dtb_u_u553 = (((((((((v_loadDependencyList_u_udirect dtb_u_u494) dtb_u_u495) dtb_u_u500) dtb_u_u501) (dtb_u_u502 - 1)) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u509; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u545 }, dtb_u_u503))) dtb_u_u509) (dtb_u_u540).Frontend_dManifest.f_Manifest_manifestDependencies) dtb_u_u517) in (match dtb_u_u553 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u554) -> (let dtb_u_u556 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u554)) in dtb_u_u556)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u558) -> (let dtb_u_u559 = { f_Package_packageManifest = dtb_u_u540; f_Package_packageDependencies = dtb_u_u558; f_Package_packageAppDependencies = (dtb_u_u540).Frontend_dManifest.f_Manifest_manifestAppDependencies; f_Package_packageTestDependencies = (dtb_u_u540).Frontend_dManifest.f_Manifest_manifestTestDependencies; f_Package_packageDir = dtb_u_u509 } in (let dtb_u_u567 = ((((v_memoInsert_u_udirect dtb_u_u500) dtb_u_u509) dtb_u_u559) dtb_u_u517) in (let dtb_u_u569 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u559)) in dtb_u_u569)))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u572 = (Base_dErrorCatalog_dPackage.v_pkgInvalid ((v_mismatchMessage dtb_u_u504) dtb_u_u545)) in dtb_u_u572)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 315 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadStoreDependency_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (dep : Frontend_dManifest.t_Dependency) _u_ueffTok -> (match (Frontend_dManifest.v_depHashOf dep) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u320 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u320)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u322) -> (let dtb_u_u323 = (Frontend_dPackages_dContent.v_normalizeHash dtb_u_u322) in (let dtb_u_u324 = (String.concat "" [storeRoot; "/pkgs/"; dtb_u_u323]) in (let dtb_u_u332 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dtb_u_u324 ^ "/.complete")) _u_ueffTok) in (if dtb_u_u332 then (let dtb_u_u340 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (dtb_u_u324 ^ "/.complete")) _u_ueffTok) in (if (dtb_u_u340 = dtb_u_u323) then (let dtb_u_u348 = ((((v_verifyProvenanceEff_u_udirect nFs) dep) dtb_u_u324) _u_ueffTok) in (match dtb_u_u348 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u349) -> (let dtb_u_u351 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u349)) in dtb_u_u351)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u353) -> (let dtb_u_u361 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) memo) storeRoot) fuel) stack) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dep)))) dtb_u_u324) _u_ueffTok) in (match dtb_u_u361 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u362) -> (let dtb_u_u364 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u362)) in dtb_u_u364)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u366) -> (let dtb_u_u374 = (((((v_verifyIdentityEff_u_udirect nFs) dep) dtb_u_u324) (dtb_u_u366).f_Package_packageManifest) _u_ueffTok) in (match dtb_u_u374 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u375) -> (let dtb_u_u377 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u375)) in dtb_u_u377)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u379) -> (let dtb_u_u381 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u366)) in dtb_u_u381)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u384 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u384))) else (let dtb_u_u387 = ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_NotMaterialized ((Frontend_dManifest.v_depAliasOf dep)))) (Frontend_dManifest.v_depAliasOf dep)) in dtb_u_u387)))))
  | _ -> failwith "DT: impossible branch"
))
# 450 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadDependencyList_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (baseDir : string) (deps : Frontend_dManifest.t_Dependency Vuna_dCore.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u402 = (Base_dDiagnostic.v_icFuel "pkg") in dtb_u_u402) else (match deps with
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u405 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u405)
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u407, dtb_u_u408) -> (let dtb_u_u416 = (((((((((v_loadOneDependency_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) stack) baseDir) dtb_u_u407) _u_ueffTok) in (match dtb_u_u416 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u417) -> (let dtb_u_u419 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u417)) in dtb_u_u419)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u421) -> (let dtb_u_u429 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) stack) baseDir) dtb_u_u408) _u_ueffTok) in (let dtb_u_u431 = (match dtb_u_u429 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u433) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u433))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u434) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (dtb_u_u421, dtb_u_u434))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u431))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 472 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadOneDependency_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (baseDir : string) (dep : Frontend_dManifest.t_Dependency) _u_ueffTok -> (match (Frontend_dManifest.v_depSourceOf dep) with
  | Frontend_dManifest.C_DependencySource_DepPath (dtb_u_u447) -> (let dtb_u_u448 = ((Base_dLoc.v_joinPath baseDir) dtb_u_u447) in (let dtb_u_u456 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) memo) storeRoot) fuel) stack) (B_dData_dMaybe.C_Maybe_Just ((Frontend_dManifest.v_depAliasOf dep)))) dtb_u_u448) _u_ueffTok) in (match dtb_u_u456 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u457) -> (let dtb_u_u459 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u457)) in dtb_u_u459)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u461) -> (let dtb_u_u469 = ((((v_verifyPathHashEff_u_udirect nFs) dep) dtb_u_u448) _u_ueffTok) in (match dtb_u_u469 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u470) -> (let dtb_u_u472 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u470)) in dtb_u_u472)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u474) -> (let dtb_u_u482 = (((((v_verifyIdentityEff_u_udirect nFs) dep) dtb_u_u448) (dtb_u_u461).f_Package_packageManifest) _u_ueffTok) in (match dtb_u_u482 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u483) -> (let dtb_u_u485 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u483)) in dtb_u_u485)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u487) -> (let dtb_u_u489 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u461)) in dtb_u_u489)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dManifest.C_DependencySource_DepGit (dtb_u_u491, dtb_u_u492) -> ((((((((v_loadStoreDependency_u_udirect nFs) nEnv) memo) storeRoot) fuel) stack) dep) _u_ueffTok)
  | Frontend_dManifest.C_DependencySource_DepUrl (dtb_u_u493) -> ((((((((v_loadStoreDependency_u_udirect nFs) nEnv) memo) storeRoot) fuel) stack) dep) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
# 515 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadPackageWalk_u_udirect = (fun (nFs : string) (nEnv : string) (memo : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) (storeRoot : string) (fuel : int) (stack : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (depName : string B_dData_dMaybe.t_Maybe) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u507 = (Base_dDiagnostic.v_icFuel "pkg") in dtb_u_u507) else (let dtb_u_u509 = (Base_dLoc.v_normalizePath dir) in (if (((v_memStackDir B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb_u_u509) stack) then (let dtb_u_u511 = (Base_dErrorCatalog_dPackage.v_pkgInvalid (((v_cycleMessage dtb_u_u509) depName) stack)) in dtb_u_u511) else (let dtb_u_u520 = (((v_memoLookup_u_udirect memo) dtb_u_u509) _u_ueffTok) in (match dtb_u_u520 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u521) -> (if (((v_dependencyNameOk B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) depName) (v_packageName dtb_u_u521)) then (let dtb_u_u523 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u521)) in dtb_u_u523) else (let dtb_u_u526 = (Base_dErrorCatalog_dPackage.v_pkgInvalid ((v_mismatchMessage depName) (v_packageName dtb_u_u521))) in dtb_u_u526))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u535 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u509 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u535 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u536) -> (let dtb_u_u538 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u536)) in dtb_u_u538)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u540) -> (match (dtb_u_u540).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u542 = ((Base_dErrorCatalog_dPackage.v_pkgPath0 (dtb_u_u540).Frontend_dManifest.f_Manifest_manifestPath) Base_dErrorCatalog_dPackage.C_PkgError_NotPackage) in dtb_u_u542)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u544) -> (let dtb_u_u545 = (v_manifestNameString dtb_u_u540) in (if (((v_dependencyNameOk B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) depName) dtb_u_u545) then (let dtb_u_u553 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) memo) storeRoot) (fuel - 1)) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u509; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u545 }, stack))) dtb_u_u509) (dtb_u_u540).Frontend_dManifest.f_Manifest_manifestDependencies) _u_ueffTok) in (match dtb_u_u553 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u554) -> (let dtb_u_u556 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u554)) in dtb_u_u556)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u558) -> (let dtb_u_u559 = { f_Package_packageManifest = dtb_u_u540; f_Package_packageDependencies = dtb_u_u558; f_Package_packageAppDependencies = (dtb_u_u540).Frontend_dManifest.f_Manifest_manifestAppDependencies; f_Package_packageTestDependencies = (dtb_u_u540).Frontend_dManifest.f_Manifest_manifestTestDependencies; f_Package_packageDir = dtb_u_u509 } in (let dtb_u_u567 = ((((v_memoInsert_u_udirect memo) dtb_u_u509) dtb_u_u559) _u_ueffTok) in (let dtb_u_u569 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u559)) in dtb_u_u569)))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u572 = (Base_dErrorCatalog_dPackage.v_pkgInvalid ((v_mismatchMessage depName) dtb_u_u545)) in dtb_u_u572)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 568 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_lookupPackageDir = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__119, dtb__120) -> (match dtb__119 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__121; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__122 } -> (if (dtb__121 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__122)) else ((v_lookupPackageDir mc0) dtb__120))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_checkUniqueNamesGo = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__123, dtb__124) -> (match dtb__123 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__126 } -> (match ((v_lookupPackageDir dtb__125) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkUniqueNamesGo (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__126 }, mc0))) dtb__124)
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (if (dtb__127 = dtb__126) then ((v_checkUniqueNamesGo mc0) dtb__124) else ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_DuplicatePackageName (dtb__125, dtb__127, dtb__126))) (Vuna_dCore.C_Vec__x58__x58_ (dtb__125, (Vuna_dCore.C_Vec__x58__x58_ (dtb__127, (Vuna_dCore.C_Vec__x58__x58_ (dtb__126, Vuna_dCore.C_Vec_Nil))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 595 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_pkgFuelBound = 1048576

# 643 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceRootOf = (fun (workspace : t_Workspace) -> (workspace).f_Workspace_workspaceRoot)

# 646 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceMembersOf = (fun (workspace : t_Workspace) -> (workspace).f_Workspace_workspaceMembers)

# 650 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceAllPackages = (fun (workspace : t_Workspace) -> (match (workspace).f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Nothing -> (workspace).f_Workspace_workspaceMembers
  | B_dData_dMaybe.C_Maybe_Just (dtb__128) -> (Vuna_dCore.C_List__x58__x58_ (dtb__128, (workspace).f_Workspace_workspaceMembers))
  | _ -> failwith "DT: impossible branch"
))

# 793 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextAllRoots = (fun (ctx : t_PackageContext) -> ((B_dData_dList.v_append (ctx).f_PackageContext_contextRoots) (ctx).f_PackageContext_contextAppRoots))

# 811 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForBuiltin = (fun (roots : t_Root Vuna_dCore.t_List) -> { f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = roots; f_PackageContext_contextAppRoots = Vuna_dCore.C_List_Nil; f_PackageContext_contextPackageName = "vuna-core"; f_PackageContext_contextRelease = false })

# 835 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_findManifestUpMaybe = (fun (dtb_u_u593 : string) (dtb_u_u596 : int) (dtb_u_u597 : string) -> (if (dtb_u_u596 <= 0) then (let dtb_u_u599 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u600 : Vuna_dCore.t_EffUnit) -> dtb_u_u599)))) else (Obj.repr ((fun (dtb_u_u605 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u608 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u593) (dtb_u_u597 ^ "/vuna.toml")) dtb_u_u605) in (if dtb_u_u608 then (let dtb_u_u610 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u597)) in dtb_u_u610) else (((((v_findManifestUpMaybeStep_u_udirect dtb_u_u593) (dtb_u_u596 - 1)) dtb_u_u597) (Frontend_dManifest.v_manifestDir dtb_u_u597)) dtb_u_u605))))))))
# 844 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybeStep = (fun (dtb_u_u612 : string) (dtb_u_u615 : int) (dtb_u_u616 : string) (dtb_u_u617 : string) -> (if (dtb_u_u615 <= 0) then (let dtb_u_u619 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u620 : Vuna_dCore.t_EffUnit) -> dtb_u_u619)))) else (if (dtb_u_u617 = dtb_u_u616) then (let dtb_u_u622 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u623 : Vuna_dCore.t_EffUnit) -> dtb_u_u622)))) else (((v_findManifestUpMaybe dtb_u_u612) (dtb_u_u615 - 1)) dtb_u_u617))))
# 835 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybe_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u599 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u599) else (let dtb_u_u608 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok) in (if dtb_u_u608 then (let dtb_u_u610 = (B_dData_dMaybe.C_Maybe_Just (dir)) in dtb_u_u610) else (((((v_findManifestUpMaybeStep_u_udirect nFs) (fuel - 1)) dir) (Frontend_dManifest.v_manifestDir dir)) _u_ueffTok)))))
# 844 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_findManifestUpMaybeStep_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) (parent : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u619 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u619) else (if (parent = dir) then (let dtb_u_u622 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u622) else ((((v_findManifestUpMaybe_u_udirect nFs) (fuel - 1)) parent) _u_ueffTok))))

# 855 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDirMaybe = (fun (nFs : string) (startDir : string) -> (let start = (Base_dLoc.v_normalizePath startDir) in (((v_findManifestUpMaybe nFs) ((2 * (String.length start)) + 4)) start)))

# 855 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDirMaybe_u_udirect = (fun (nFs : string) (startDir : string) _u_ueffTok -> (let dtb_u_u628 = (Base_dLoc.v_normalizePath startDir) in ((((v_findManifestUpMaybe_u_udirect nFs) ((2 * (String.length dtb_u_u628)) + 4)) dtb_u_u628) _u_ueffTok)))

# 863 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDir = (fun (dtb_u_u629 : string) (dtb_u_u632 : string) -> (Obj.repr ((fun (dtb_u_u637 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u640 = (((v_findManifestDirMaybe_u_udirect dtb_u_u629) dtb_u_u632) dtb_u_u637) in (let dtb_u_u642 = (match dtb_u_u640 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u644) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u644))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_NoManifestUpward ((Base_dLoc.v_normalizePath dtb_u_u632)))) (Vuna_dCore.C_Vec__x58__x58_ ((Base_dLoc.v_normalizePath dtb_u_u632), Vuna_dCore.C_Vec_Nil)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u642))))))

# 863 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_findManifestDir_u_udirect = (fun (nFs : string) (startDir : string) _u_ueffTok -> (let dtb_u_u640 = (((v_findManifestDirMaybe_u_udirect nFs) startDir) _u_ueffTok) in (let dtb_u_u642 = (match dtb_u_u640 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u644) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u644))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dPackage.v_pkgNoLoc (Base_dErrorCatalog_dPackage.C_PkgError_NoManifestUpward ((Base_dLoc.v_normalizePath startDir)))) (Vuna_dCore.C_Vec__x58__x58_ ((Base_dLoc.v_normalizePath startDir), Vuna_dCore.C_Vec_Nil)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u642)))

# 877 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_hasManifest = (fun (nFs : string) (dir : string) -> ((B_dEffect_dFs.v_fsFileExists nFs) (dir ^ "/vuna.toml")))

# 877 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_hasManifest_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (dir ^ "/vuna.toml")) _u_ueffTok))

# 880 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseCandidates = (fun (exeDir : string) -> (Vuna_dCore.C_List__x58__x58_ (((Base_dLoc.v_joinPath exeDir) "base"), (Vuna_dCore.C_List__x58__x58_ (((Base_dLoc.v_joinPath exeDir) "../base"), (Vuna_dCore.C_List__x58__x58_ (((Base_dLoc.v_joinPath exeDir) "../../base"), (Vuna_dCore.C_List__x58__x58_ (((Base_dLoc.v_joinPath exeDir) "../../../base"), Vuna_dCore.C_List_Nil)))))))))

# 889 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseNotFound = (fun (tried : string Vuna_dCore.t_List) -> ((Base_dErrorCatalog_dPackage.v_pkgNoLoc1 (Base_dErrorCatalog_dPackage.C_PkgError_MissingBase ((v_joinPathsText tried)))) (v_joinPathsText tried)))

# 892 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_firstExistingBase = (fun (dtb_u_u652 : string) (dtb_u_u655 : string Vuna_dCore.t_List) (dtb_u_u656 : string Vuna_dCore.t_List) -> (match dtb_u_u656 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u657, dtb_u_u658) -> (Obj.repr ((fun (dtb_u_u663 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u666 = (((v_hasManifest_u_udirect dtb_u_u652) dtb_u_u657) dtb_u_u663) in (if dtb_u_u666 then (let dtb_u_u668 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u657)) in dtb_u_u668) else ((((v_firstExistingBase_u_udirect dtb_u_u652) dtb_u_u655) dtb_u_u658) dtb_u_u663))))))
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u671 = (v_baseNotFound dtb_u_u655) in (Obj.repr ((fun (dtb_u_u672 : Vuna_dCore.t_EffUnit) -> dtb_u_u671))))
  | _ -> failwith "DT: impossible branch"
))
# 892 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_firstExistingBase_u_udirect = (fun (nFs : string) (mc0 : string Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) _u_ueffTok -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u657, dtb_u_u658) -> (let dtb_u_u666 = (((v_hasManifest_u_udirect nFs) dtb_u_u657) _u_ueffTok) in (if dtb_u_u666 then (let dtb_u_u668 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u657)) in dtb_u_u668) else ((((v_firstExistingBase_u_udirect nFs) mc0) dtb_u_u658) _u_ueffTok)))
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u671 = (v_baseNotFound mc0) in dtb_u_u671)
  | _ -> failwith "DT: impossible branch"
))

# 901 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_locateBase = (fun (dtb_u_u673 : string) (dtb_u_u674 : string) (dtb_u_u678 : Vuna_dCore.t_Unit) -> (Obj.repr ((fun (dtb_u_u683 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u686 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u674) "VUNA_BASE") dtb_u_u683) in (if (dtb_u_u686 = "") then (let dtb_u_u694 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u674) dtb_u_u683) in (let dtb_u_u702 = (((v_absolutePath_u_udirect dtb_u_u674) dtb_u_u694) dtb_u_u683) in (let dtb_u_u703 = (v_baseCandidates (Frontend_dManifest.v_manifestDir dtb_u_u702)) in ((((v_firstExistingBase_u_udirect dtb_u_u673) dtb_u_u703) dtb_u_u703) dtb_u_u683)))) else (let dtb_u_u711 = (((v_absolutePath_u_udirect dtb_u_u674) dtb_u_u686) dtb_u_u683) in (let dtb_u_u719 = (((v_hasManifest_u_udirect dtb_u_u673) dtb_u_u711) dtb_u_u683) in (if dtb_u_u719 then (let dtb_u_u721 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u711)) in dtb_u_u721) else (let dtb_u_u724 = (v_baseNotFound (Vuna_dCore.C_List__x58__x58_ (dtb_u_u711, Vuna_dCore.C_List_Nil))) in dtb_u_u724))))))))))

# 901 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_locateBase_u_udirect = (fun (nFs : string) (nEnv : string) (_u : Vuna_dCore.t_Unit) _u_ueffTok -> (let dtb_u_u686 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_BASE") _u_ueffTok) in (if (dtb_u_u686 = "") then (let dtb_u_u694 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u702 = (((v_absolutePath_u_udirect nEnv) dtb_u_u694) _u_ueffTok) in (let dtb_u_u703 = (v_baseCandidates (Frontend_dManifest.v_manifestDir dtb_u_u702)) in ((((v_firstExistingBase_u_udirect nFs) dtb_u_u703) dtb_u_u703) _u_ueffTok)))) else (let dtb_u_u711 = (((v_absolutePath_u_udirect nEnv) dtb_u_u686) _u_ueffTok) in (let dtb_u_u719 = (((v_hasManifest_u_udirect nFs) dtb_u_u711) _u_ueffTok) in (if dtb_u_u719 then (let dtb_u_u721 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u711)) in dtb_u_u721) else (let dtb_u_u724 = (v_baseNotFound (Vuna_dCore.C_List__x58__x58_ (dtb_u_u711, Vuna_dCore.C_List_Nil))) in dtb_u_u724)))))))

# 47 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootDir = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__148; f_Root_rootPkgDir = dtb__149; f_Root_rootName = dtb__150; f_Root_rootExports = dtb__151; f_Root_rootLayerRules = dtb__152; f_Root_rootImplicitImports = dtb__153; f_Root_rootKind = dtb__154 } -> dtb__148
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_hasTestRoot = (fun (mc0 : string) (mc1 : t_Root Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__155, dtb__156) -> (if ((v_rootDir dtb__155) = (mc0 ^ "/test")) then true else ((v_hasTestRoot mc0) dtb__156))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootPkgDir = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__157; f_Root_rootPkgDir = dtb__158; f_Root_rootName = dtb__159; f_Root_rootExports = dtb__160; f_Root_rootLayerRules = dtb__161; f_Root_rootImplicitImports = dtb__162; f_Root_rootKind = dtb__163 } -> dtb__158
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootName = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__164; f_Root_rootPkgDir = dtb__165; f_Root_rootName = dtb__166; f_Root_rootExports = dtb__167; f_Root_rootLayerRules = dtb__168; f_Root_rootImplicitImports = dtb__169; f_Root_rootKind = dtb__170 } -> dtb__166
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootPackage = (fun (root : t_Root) -> (v_rootName root))

# 50 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootExports = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__171; f_Root_rootPkgDir = dtb__172; f_Root_rootName = dtb__173; f_Root_rootExports = dtb__174; f_Root_rootLayerRules = dtb__175; f_Root_rootImplicitImports = dtb__176; f_Root_rootKind = dtb__177 } -> dtb__174
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootLayerRules = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__178; f_Root_rootPkgDir = dtb__179; f_Root_rootName = dtb__180; f_Root_rootExports = dtb__181; f_Root_rootLayerRules = dtb__182; f_Root_rootImplicitImports = dtb__183; f_Root_rootKind = dtb__184 } -> dtb__182
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootImplicitImports = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__185; f_Root_rootPkgDir = dtb__186; f_Root_rootName = dtb__187; f_Root_rootExports = dtb__188; f_Root_rootLayerRules = dtb__189; f_Root_rootImplicitImports = dtb__190; f_Root_rootKind = dtb__191 } -> dtb__190
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_rootKind = (fun (p : t_Root) -> (match p with
  | { f_Root_rootDir = dtb__192; f_Root_rootPkgDir = dtb__193; f_Root_rootName = dtb__194; f_Root_rootExports = dtb__195; f_Root_rootLayerRules = dtb__196; f_Root_rootImplicitImports = dtb__197; f_Root_rootKind = dtb__198 } -> dtb__198
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageManifest = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__199; f_Package_packageDependencies = dtb__200; f_Package_packageAppDependencies = dtb__201; f_Package_packageTestDependencies = dtb__202; f_Package_packageDir = dtb__203 } -> dtb__199
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageDependencies = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__204; f_Package_packageDependencies = dtb__205; f_Package_packageAppDependencies = dtb__206; f_Package_packageTestDependencies = dtb__207; f_Package_packageDir = dtb__208 } -> dtb__205
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageAppDependencies = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__209; f_Package_packageDependencies = dtb__210; f_Package_packageAppDependencies = dtb__211; f_Package_packageTestDependencies = dtb__212; f_Package_packageDir = dtb__213 } -> dtb__211
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageTestDependencies = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__214; f_Package_packageDependencies = dtb__215; f_Package_packageAppDependencies = dtb__216; f_Package_packageTestDependencies = dtb__217; f_Package_packageDir = dtb__218 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageDir = (fun (p : t_Package) -> (match p with
  | { f_Package_packageManifest = dtb__219; f_Package_packageDependencies = dtb__220; f_Package_packageAppDependencies = dtb__221; f_Package_packageTestDependencies = dtb__222; f_Package_packageDir = dtb__223 } -> dtb__223
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_isTestPathOf = (fun (pkg : t_Package) (path : string) -> (let testDir = ((v_packageDir pkg) ^ "/test") in (if (path = testDir) then true else ((B_dData_dString.v_startsWith (testDir ^ "/")) path))))

# 559 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_collectPackageIds = (fun (package : t_Package) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_packageName package); B_dData_dTuple.f_Tuple2_t2_u1 = (v_packageDir package) }, (v_collectDependencyIds (v_packageDependencies package)))))
# 563 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_collectDependencyIds = (fun (mc0 : t_Package Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__224, dtb__225) -> ((B_dData_dList.v_append (v_collectPackageIds dtb__224)) (v_collectDependencyIds dtb__225))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 584 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_checkUniquePackageNames = (fun (packages : t_Package Vuna_dCore.t_List) -> ((v_checkUniqueNamesGo Vuna_dCore.C_List_Nil) (v_collectDependencyIds packages)))

# 599 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadPackage = (fun (dtb_u_u825 : string) (dtb_u_u826 : string) (dtb_u_u830 : string) -> ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u831 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u836 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u839 = (((v_absolutePath_u_udirect dtb_u_u826) dtb_u_u830) dtb_u_u836) in (let dtb_u_u847 = (((v_projectRootAbsEff_u_udirect dtb_u_u825) dtb_u_u839) dtb_u_u836) in (let dtb_u_u855 = (((((((((v_loadPackageWalk_u_udirect dtb_u_u825) dtb_u_u826) dtb_u_u831) (v_pkgStoreRootOf dtb_u_u847)) v_pkgFuelBound) Vuna_dCore.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u839) dtb_u_u836) in (let dtb_u_u857 = (match dtb_u_u855 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u859) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb_u_u859)))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u860) -> (match (v_checkUniquePackageNames (Vuna_dCore.C_List__x58__x58_ (dtb_u_u860, Vuna_dCore.C_List_Nil))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u861) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb_u_u861)))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u862) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u860))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u857))))))))))

# 599 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadPackage_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (((B_dContainer_dMutRef.v_withMutRef_u_udirect v_emptyPackageMemo) (fun (dtb_u_u831 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u836 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u839 = (((v_absolutePath_u_udirect nEnv) dir) dtb_u_u836) in (let dtb_u_u847 = (((v_projectRootAbsEff_u_udirect nFs) dtb_u_u839) dtb_u_u836) in (let dtb_u_u855 = (((((((((v_loadPackageWalk_u_udirect nFs) nEnv) dtb_u_u831) (v_pkgStoreRootOf dtb_u_u847)) v_pkgFuelBound) Vuna_dCore.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing) dtb_u_u839) dtb_u_u836) in (let dtb_u_u857 = (match dtb_u_u855 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u859) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb_u_u859)))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u860) -> (match (v_checkUniquePackageNames (Vuna_dCore.C_List__x58__x58_ (dtb_u_u860, Vuna_dCore.C_List_Nil))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u861) -> (Obj.magic (Base_dDiagnostic.C_Check_ErrC (dtb_u_u861)))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u862) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u860))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u857))))))))) _u_ueffTok))

# 618 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_loadMembers = (fun (dtb_u_u863 : string) (dtb_u_u864 : string) (dtb_u_u868 : string) (dtb_u_u869 : string Vuna_dCore.t_List) -> (match dtb_u_u869 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u870, dtb_u_u871) -> (Obj.repr ((fun (dtb_u_u876 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u879 = ((((v_loadPackage_u_udirect dtb_u_u863) dtb_u_u864) ((Base_dLoc.v_joinPath dtb_u_u868) dtb_u_u870)) dtb_u_u876) in (match dtb_u_u879 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u880) -> (let dtb_u_u882 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u880)) in dtb_u_u882)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u884) -> (let dtb_u_u892 = (((((v_loadMembers_u_udirect dtb_u_u863) dtb_u_u864) dtb_u_u868) dtb_u_u871) dtb_u_u876) in (let dtb_u_u894 = (match dtb_u_u892 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u896) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u896))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u897) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (dtb_u_u884, dtb_u_u897))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u894))
  | _ -> failwith "DT: impossible branch"
)))))
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u899 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u900 : Vuna_dCore.t_EffUnit) -> dtb_u_u899))))
  | _ -> failwith "DT: impossible branch"
))
# 618 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
and v_loadMembers_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string) (mc1 : string Vuna_dCore.t_List) _u_ueffTok -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u870, dtb_u_u871) -> (let dtb_u_u879 = ((((v_loadPackage_u_udirect nFs) nEnv) ((Base_dLoc.v_joinPath mc0) dtb_u_u870)) _u_ueffTok) in (match dtb_u_u879 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u880) -> (let dtb_u_u882 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u880)) in dtb_u_u882)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u884) -> (let dtb_u_u892 = (((((v_loadMembers_u_udirect nFs) nEnv) mc0) dtb_u_u871) _u_ueffTok) in (let dtb_u_u894 = (match dtb_u_u892 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u896) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u896))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u897) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (dtb_u_u884, dtb_u_u897))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u894))
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u899 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u899)
  | _ -> failwith "DT: impossible branch"
))

# 658 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadWorkspace = (fun (dtb_u_u901 : string) (dtb_u_u902 : string) (dtb_u_u906 : string) -> (let dtb_u_u907 = (Base_dLoc.v_normalizePath dtb_u_u906) in (Obj.repr ((fun (dtb_u_u912 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u915 = (((v_loadManifestAt_u_udirect dtb_u_u901) (dtb_u_u907 ^ "/vuna.toml")) dtb_u_u912) in (match dtb_u_u915 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u916) -> (let dtb_u_u918 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u916)) in dtb_u_u918)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u920) -> (match (dtb_u_u920).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u928 = (((((v_loadMembers_u_udirect dtb_u_u901) dtb_u_u902) dtb_u_u907) (dtb_u_u920).Frontend_dManifest.f_Manifest_manifestMembers) dtb_u_u912) in (let dtb_u_u930 = (match dtb_u_u928 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u932) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u932))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u933) -> (match (v_checkUniquePackageNames dtb_u_u933) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u934) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u934))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u935) -> (Base_dDiagnostic.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u907; f_Workspace_workspaceRoot = B_dData_dMaybe.C_Maybe_Nothing; f_Workspace_workspaceMembers = dtb_u_u933 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u930))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u936) -> (let dtb_u_u944 = ((((v_loadPackage_u_udirect dtb_u_u901) dtb_u_u902) dtb_u_u907) dtb_u_u912) in (match dtb_u_u944 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u945) -> (let dtb_u_u947 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u945)) in dtb_u_u947)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u949) -> (let dtb_u_u957 = (((((v_loadMembers_u_udirect dtb_u_u901) dtb_u_u902) dtb_u_u907) (dtb_u_u920).Frontend_dManifest.f_Manifest_manifestMembers) dtb_u_u912) in (let dtb_u_u959 = (match dtb_u_u957 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u961) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u961))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u962) -> (match (v_checkUniquePackageNames (Vuna_dCore.C_List__x58__x58_ (dtb_u_u949, dtb_u_u962))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u963) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u963))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u964) -> (Base_dDiagnostic.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u907; f_Workspace_workspaceRoot = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u949)); f_Workspace_workspaceMembers = dtb_u_u962 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u959))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 658 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_loadWorkspace_u_udirect = (fun (nFs : string) (nEnv : string) (rootBaseDir : string) _u_ueffTok -> (let dtb_u_u907 = (Base_dLoc.v_normalizePath rootBaseDir) in (let dtb_u_u915 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u907 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u915 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u916) -> (let dtb_u_u918 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u916)) in dtb_u_u918)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u920) -> (match (dtb_u_u920).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u928 = (((((v_loadMembers_u_udirect nFs) nEnv) dtb_u_u907) (dtb_u_u920).Frontend_dManifest.f_Manifest_manifestMembers) _u_ueffTok) in (let dtb_u_u930 = (match dtb_u_u928 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u932) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u932))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u933) -> (match (v_checkUniquePackageNames dtb_u_u933) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u934) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u934))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u935) -> (Base_dDiagnostic.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u907; f_Workspace_workspaceRoot = B_dData_dMaybe.C_Maybe_Nothing; f_Workspace_workspaceMembers = dtb_u_u933 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u930))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u936) -> (let dtb_u_u944 = ((((v_loadPackage_u_udirect nFs) nEnv) dtb_u_u907) _u_ueffTok) in (match dtb_u_u944 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u945) -> (let dtb_u_u947 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u945)) in dtb_u_u947)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u949) -> (let dtb_u_u957 = (((((v_loadMembers_u_udirect nFs) nEnv) dtb_u_u907) (dtb_u_u920).Frontend_dManifest.f_Manifest_manifestMembers) _u_ueffTok) in (let dtb_u_u959 = (match dtb_u_u957 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u961) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u961))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u962) -> (match (v_checkUniquePackageNames (Vuna_dCore.C_List__x58__x58_ (dtb_u_u949, dtb_u_u962))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u963) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u963))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u964) -> (Base_dDiagnostic.C_Check_OkC ({ f_Workspace_workspaceDir = dtb_u_u907; f_Workspace_workspaceRoot = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u949)); f_Workspace_workspaceMembers = dtb_u_u962 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u959))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 696 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspacePackages = (fun (dtb_u_u965 : string) (dtb_u_u966 : string) (dtb_u_u970 : string) -> (Obj.repr ((fun (dtb_u_u975 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u978 = ((((v_loadWorkspace_u_udirect dtb_u_u965) dtb_u_u966) dtb_u_u970) dtb_u_u975) in (let dtb_u_u980 = (match dtb_u_u978 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u982) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u982))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u983) -> (Base_dDiagnostic.C_Check_OkC ((v_workspaceAllPackages dtb_u_u983)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u980))))))

# 696 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspacePackages_u_udirect = (fun (nFs : string) (nEnv : string) (rootBaseDir : string) _u_ueffTok -> (let dtb_u_u978 = ((((v_loadWorkspace_u_udirect nFs) nEnv) rootBaseDir) _u_ueffTok) in (let dtb_u_u980 = (match dtb_u_u978 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u982) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u982))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u983) -> (Base_dDiagnostic.C_Check_OkC ((v_workspaceAllPackages dtb_u_u983)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u980)))

# 720 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_dependencyRootOf = (fun (package : t_Package) -> { f_Root_rootDir = ((v_packageDir package) ^ "/lib"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = (v_packageName package); f_Root_rootExports = (v_packageExports package); f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitImports = (v_packageImplicitImports package); f_Root_rootKind = C_RootKind_RootLib })

# 709 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceContext = (fun (workspace : t_Workspace) -> { f_PackageContext_contextDir = (workspace).f_Workspace_workspaceDir; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = ((B_dData_dList.v_map v_dependencyRootOf) (v_workspaceMembersOf workspace)); f_PackageContext_contextAppRoots = Vuna_dCore.C_List_Nil; f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false })

# 735 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let rec v_dependencyRoots = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : t_Package Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__271, dtb__272) -> (if ((B_dData_dList.v_memName (v_packageName dtb__271)) mc0) then ((v_dependencyRoots mc0) dtb__272) else (match ((v_dependencyRoots (Vuna_dCore.C_List__x58__x58_ ((v_packageName dtb__271), mc0))) (v_packageDependencies dtb__271)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__273; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__274 } -> (match ((v_dependencyRoots dtb__273) dtb__272) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__275; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__276 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__275; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__274) (Vuna_dCore.C_List__x58__x58_ ((v_dependencyRootOf dtb__271), dtb__276))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 748 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageRoots = (fun (package : t_Package) -> (let selfName = (v_packageName package) in (let selfRoot = { f_Root_rootDir = ((v_packageDir package) ^ "/lib"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = selfName; f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitImports = (v_packageImplicitImports package); f_Root_rootKind = C_RootKind_RootLib } in (match ((v_dependencyRoots (Vuna_dCore.C_List__x58__x58_ (selfName, Vuna_dCore.C_List_Nil))) (package).f_Package_packageDependencies) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__277; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__278 } -> (Vuna_dCore.C_List__x58__x58_ (selfRoot, dtb__278))
  | _ -> failwith "DT: impossible branch"
))))

# 765 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageEntry = (fun (package : t_Package) -> ((v_packageDir package) ^ "/app/Main.vuna"))

# 770 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageAppRoot = (fun (package : t_Package) -> { f_Root_rootDir = ((v_packageDir package) ^ "/app"); f_Root_rootPkgDir = (v_packageDir package); f_Root_rootName = (v_packageName package); f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers package); f_Root_rootImplicitImports = (v_packageImplicitImports package); f_Root_rootKind = C_RootKind_RootApp })

# 782 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageContext = (fun (package : t_Package) -> { f_PackageContext_contextDir = (v_packageDir package); f_PackageContext_contextPackage = (B_dData_dMaybe.C_Maybe_Just (package)); f_PackageContext_contextRoots = (v_packageRoots package); f_PackageContext_contextAppRoots = Vuna_dCore.C_List_Nil; f_PackageContext_contextPackageName = (v_packageName package); f_PackageContext_contextRelease = false })

# 149 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageTestContext = (fun (dtb_u_u1002 : string) (dtb_u_u1003 : string) (dtb_u_u1007 : t_Package) -> ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u1008 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u1013 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1016 = ((((v_projectRootEff_u_udirect dtb_u_u1002) dtb_u_u1003) (v_packageDir dtb_u_u1007)) dtb_u_u1013) in (let dtb_u_u1024 = (((((((((v_loadDependencyList_u_udirect dtb_u_u1002) dtb_u_u1003) dtb_u_u1008) (v_pkgStoreRootOf dtb_u_u1016)) 64) Vuna_dCore.C_List_Nil) (v_packageDir dtb_u_u1007)) (dtb_u_u1007).f_Package_packageAppDependencies) dtb_u_u1013) in (match dtb_u_u1024 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1025) -> ((Obj.magic (Obj.magic (let dtb_u_u1027 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1025)) in (Obj.repr ((fun (dtb_u_u1028 : Vuna_dCore.t_EffUnit) -> dtb_u_u1027)))))) dtb_u_u1013)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1029) -> (let dtb_u_u1037 = (((((((((v_loadDependencyList_u_udirect dtb_u_u1002) dtb_u_u1003) dtb_u_u1008) (v_pkgStoreRootOf dtb_u_u1016)) 64) Vuna_dCore.C_List_Nil) (v_packageDir dtb_u_u1007)) (dtb_u_u1007).f_Package_packageTestDependencies) dtb_u_u1013) in (match dtb_u_u1037 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1038) -> ((Obj.magic (Obj.magic (let dtb_u_u1040 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1038)) in (Obj.repr ((fun (dtb_u_u1041 : Vuna_dCore.t_EffUnit) -> dtb_u_u1040)))))) dtb_u_u1013)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1042) -> (let dtb_u_u1043 = { dtb_u_u1007 with f_Package_packageDependencies = ((B_dData_dList.v_append (dtb_u_u1007).f_Package_packageDependencies) ((B_dData_dList.v_append dtb_u_u1029) dtb_u_u1042)) } in (let dtb_u_u1044 = (v_packageContext dtb_u_u1043) in (let dtb_u_u1045 = { f_Root_rootDir = ((v_packageDir dtb_u_u1007) ^ "/test"); f_Root_rootPkgDir = (v_packageDir dtb_u_u1007); f_Root_rootName = (v_packageName dtb_u_u1007); f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers dtb_u_u1007); f_Root_rootImplicitImports = false; f_Root_rootKind = C_RootKind_RootLib } in (let dtb_u_u1047 = (Base_dDiagnostic.C_Check_OkC ({ dtb_u_u1044 with f_PackageContext_contextRoots = ((B_dData_dList.v_append (dtb_u_u1044).f_PackageContext_contextRoots) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1045, Vuna_dCore.C_List_Nil))) })) in dtb_u_u1047))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 149 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageTestContext_u_udirect = (fun (nFs : string) (nEnv : string) (pkg : t_Package) _u_ueffTok -> (((B_dContainer_dMutRef.v_withMutRef_u_udirect v_emptyPackageMemo) (fun (dtb_u_u1008 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u1013 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1016 = ((((v_projectRootEff_u_udirect nFs) nEnv) (v_packageDir pkg)) dtb_u_u1013) in (let dtb_u_u1024 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) dtb_u_u1008) (v_pkgStoreRootOf dtb_u_u1016)) 64) Vuna_dCore.C_List_Nil) (v_packageDir pkg)) (pkg).f_Package_packageAppDependencies) dtb_u_u1013) in (match dtb_u_u1024 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1025) -> ((Obj.magic (Obj.magic (let dtb_u_u1027 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1025)) in (Obj.repr ((fun (dtb_u_u1028 : Vuna_dCore.t_EffUnit) -> dtb_u_u1027)))))) dtb_u_u1013)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1029) -> (let dtb_u_u1037 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) dtb_u_u1008) (v_pkgStoreRootOf dtb_u_u1016)) 64) Vuna_dCore.C_List_Nil) (v_packageDir pkg)) (pkg).f_Package_packageTestDependencies) dtb_u_u1013) in (match dtb_u_u1037 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1038) -> ((Obj.magic (Obj.magic (let dtb_u_u1040 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1038)) in (Obj.repr ((fun (dtb_u_u1041 : Vuna_dCore.t_EffUnit) -> dtb_u_u1040)))))) dtb_u_u1013)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1042) -> (let dtb_u_u1043 = { pkg with f_Package_packageDependencies = ((B_dData_dList.v_append (pkg).f_Package_packageDependencies) ((B_dData_dList.v_append dtb_u_u1029) dtb_u_u1042)) } in (let dtb_u_u1044 = (v_packageContext dtb_u_u1043) in (let dtb_u_u1045 = { f_Root_rootDir = ((v_packageDir pkg) ^ "/test"); f_Root_rootPkgDir = (v_packageDir pkg); f_Root_rootName = (v_packageName pkg); f_Root_rootExports = B_dData_dMaybe.C_Maybe_Nothing; f_Root_rootLayerRules = (v_packageLayers pkg); f_Root_rootImplicitImports = false; f_Root_rootKind = C_RootKind_RootLib } in (let dtb_u_u1047 = (Base_dDiagnostic.C_Check_OkC ({ dtb_u_u1044 with f_PackageContext_contextRoots = ((B_dData_dList.v_append (dtb_u_u1044).f_PackageContext_contextRoots) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1045, Vuna_dCore.C_List_Nil))) })) in dtb_u_u1047))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))) _u_ueffTok))

# 142 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextWithTestIfUnder = (fun (dtb_u_u1049 : string) (dtb_u_u1050 : string) (dtb_u_u1054 : string) (dtb_u_u1055 : t_PackageContext) -> (match (v_contextPackageOf dtb_u_u1055) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1057 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1055)) in (Obj.repr ((fun (dtb_u_u1058 : Vuna_dCore.t_EffUnit) -> dtb_u_u1057))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1059) -> (if ((v_isTestPathOf dtb_u_u1059) dtb_u_u1054) then (((v_packageTestContext dtb_u_u1049) dtb_u_u1050) dtb_u_u1059) else (let dtb_u_u1061 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1055)) in (Obj.repr ((fun (dtb_u_u1062 : Vuna_dCore.t_EffUnit) -> dtb_u_u1061)))))
  | _ -> failwith "DT: impossible branch"
))

# 142 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextWithTestIfUnder_u_udirect = (fun (nFs : string) (nEnv : string) (target : string) (ctx : t_PackageContext) _u_ueffTok -> (match (v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1057 = (Base_dDiagnostic.C_Check_OkC (ctx)) in dtb_u_u1057)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1059) -> (if ((v_isTestPathOf dtb_u_u1059) target) then ((((v_packageTestContext_u_udirect nFs) nEnv) dtb_u_u1059) _u_ueffTok) else (let dtb_u_u1061 = (Base_dDiagnostic.C_Check_OkC (ctx)) in dtb_u_u1061))
  | _ -> failwith "DT: impossible branch"
))

# 798 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextSelfAppRoots = (fun (ctx : t_PackageContext) -> (match (ctx).f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__290) -> (Vuna_dCore.C_List__x58__x58_ ((v_packageAppRoot dtb__290), Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 806 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextScanRoots = (fun (ctx : t_PackageContext) -> ((B_dData_dList.v_append (v_contextAllRoots ctx)) (v_contextSelfAppRoots ctx)))

# 815 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageAppContext = (fun (dtb_u_u1066 : string) (dtb_u_u1067 : string) (dtb_u_u1071 : t_Package) -> ((B_dContainer_dMutRef.v_withMutRef v_emptyPackageMemo) (fun (dtb_u_u1072 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u1077 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1080 = ((((v_projectRootEff_u_udirect dtb_u_u1066) dtb_u_u1067) (v_packageDir dtb_u_u1071)) dtb_u_u1077) in (let dtb_u_u1088 = (((((((((v_loadDependencyList_u_udirect dtb_u_u1066) dtb_u_u1067) dtb_u_u1072) (v_pkgStoreRootOf dtb_u_u1080)) 64) Vuna_dCore.C_List_Nil) (v_packageDir dtb_u_u1071)) (dtb_u_u1071).f_Package_packageAppDependencies) dtb_u_u1077) in (match dtb_u_u1088 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1089) -> ((Obj.magic (Obj.magic (let dtb_u_u1091 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1089)) in (Obj.repr ((fun (dtb_u_u1092 : Vuna_dCore.t_EffUnit) -> dtb_u_u1091)))))) dtb_u_u1077)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1093) -> (let dtb_u_u1094 = { dtb_u_u1071 with f_Package_packageDependencies = ((B_dData_dList.v_append (dtb_u_u1071).f_Package_packageDependencies) dtb_u_u1093) } in (let dtb_u_u1095 = (v_packageContext dtb_u_u1071) in (let dtb_u_u1096 = ((B_dData_dList.v_map v_rootName) (dtb_u_u1095).f_PackageContext_contextRoots) in (match ((v_dependencyRoots Vuna_dCore.C_List_Nil) dtb_u_u1093) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1097; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1098 } -> (let dtb_u_u1099 = ((B_dData_dList.v_filter (fun (dtb_u_u1103 : t_Root) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName (v_rootName dtb_u_u1103)) dtb_u_u1096)))) dtb_u_u1098) in (let dtb_u_u1101 = (Base_dDiagnostic.C_Check_OkC ({ dtb_u_u1095 with f_PackageContext_contextPackage = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1094)); f_PackageContext_contextAppRoots = dtb_u_u1099 })) in dtb_u_u1101))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 815 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_packageAppContext_u_udirect = (fun (nFs : string) (nEnv : string) (pkg : t_Package) _u_ueffTok -> (((B_dContainer_dMutRef.v_withMutRef_u_udirect v_emptyPackageMemo) (fun (dtb_u_u1072 : (string, t_Package) B_dContainer_dHashMap.t_HashMap B_dContainer_dMutRef.t_MutRef) -> (Obj.repr ((fun (dtb_u_u1077 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1080 = ((((v_projectRootEff_u_udirect nFs) nEnv) (v_packageDir pkg)) dtb_u_u1077) in (let dtb_u_u1088 = (((((((((v_loadDependencyList_u_udirect nFs) nEnv) dtb_u_u1072) (v_pkgStoreRootOf dtb_u_u1080)) 64) Vuna_dCore.C_List_Nil) (v_packageDir pkg)) (pkg).f_Package_packageAppDependencies) dtb_u_u1077) in (match dtb_u_u1088 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1089) -> ((Obj.magic (Obj.magic (let dtb_u_u1091 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1089)) in (Obj.repr ((fun (dtb_u_u1092 : Vuna_dCore.t_EffUnit) -> dtb_u_u1091)))))) dtb_u_u1077)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1093) -> (let dtb_u_u1094 = { pkg with f_Package_packageDependencies = ((B_dData_dList.v_append (pkg).f_Package_packageDependencies) dtb_u_u1093) } in (let dtb_u_u1095 = (v_packageContext pkg) in (let dtb_u_u1096 = ((B_dData_dList.v_map v_rootName) (dtb_u_u1095).f_PackageContext_contextRoots) in (match ((v_dependencyRoots Vuna_dCore.C_List_Nil) dtb_u_u1093) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1097; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1098 } -> (let dtb_u_u1099 = ((B_dData_dList.v_filter (fun (dtb_u_u1103 : t_Root) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName (v_rootName dtb_u_u1103)) dtb_u_u1096)))) dtb_u_u1098) in (let dtb_u_u1101 = (Base_dDiagnostic.C_Check_OkC ({ dtb_u_u1095 with f_PackageContext_contextPackage = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1094)); f_PackageContext_contextAppRoots = dtb_u_u1099 })) in dtb_u_u1101))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))))) _u_ueffTok))

# 922 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseOnlyContext = (fun (dtb_u_u1104 : string) (dtb_u_u1105 : string) (dtb_u_u1109 : string) -> (Obj.repr ((fun (dtb_u_u1114 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1117 = ((((v_loadPackage_u_udirect dtb_u_u1104) dtb_u_u1105) dtb_u_u1109) dtb_u_u1114) in (let dtb_u_u1119 = (match dtb_u_u1117 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1121) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1121))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1122) -> (Base_dDiagnostic.C_Check_OkC ({ f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = (Vuna_dCore.C_List__x58__x58_ ((v_dependencyRootOf dtb_u_u1122), Vuna_dCore.C_List_Nil)); f_PackageContext_contextAppRoots = Vuna_dCore.C_List_Nil; f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1119))))))

# 922 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_baseOnlyContext_u_udirect = (fun (nFs : string) (nEnv : string) (base : string) _u_ueffTok -> (let dtb_u_u1117 = ((((v_loadPackage_u_udirect nFs) nEnv) base) _u_ueffTok) in (let dtb_u_u1119 = (match dtb_u_u1117 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1121) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1121))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1122) -> (Base_dDiagnostic.C_Check_OkC ({ f_PackageContext_contextDir = ""; f_PackageContext_contextPackage = B_dData_dMaybe.C_Maybe_Nothing; f_PackageContext_contextRoots = (Vuna_dCore.C_List__x58__x58_ ((v_dependencyRootOf dtb_u_u1122), Vuna_dCore.C_List_Nil)); f_PackageContext_contextAppRoots = Vuna_dCore.C_List_Nil; f_PackageContext_contextPackageName = ""; f_PackageContext_contextRelease = false }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1119)))

# 935 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextAt = (fun (dtb_u_u1123 : string) (dtb_u_u1124 : string) (dtb_u_u1128 : string) -> (Obj.repr ((fun (dtb_u_u1133 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1136 = (((v_findManifestDirMaybe_u_udirect dtb_u_u1123) dtb_u_u1128) dtb_u_u1133) in (match dtb_u_u1136 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1137) -> (let dtb_u_u1145 = (((v_loadManifestAt_u_udirect dtb_u_u1123) (dtb_u_u1137 ^ "/vuna.toml")) dtb_u_u1133) in (match dtb_u_u1145 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1146) -> (let dtb_u_u1148 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1146)) in dtb_u_u1148)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1150) -> (match (dtb_u_u1150).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1158 = ((((v_loadWorkspace_u_udirect dtb_u_u1123) dtb_u_u1124) dtb_u_u1137) dtb_u_u1133) in (let dtb_u_u1160 = (match dtb_u_u1158 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1162) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1162))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1163) -> (Base_dDiagnostic.C_Check_OkC ((v_workspaceContext dtb_u_u1163)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1160))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1164) -> (let dtb_u_u1172 = ((((v_loadPackage_u_udirect dtb_u_u1123) dtb_u_u1124) dtb_u_u1137) dtb_u_u1133) in (let dtb_u_u1174 = (match dtb_u_u1172 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1176) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1176))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1177) -> (Base_dDiagnostic.C_Check_OkC ((v_packageContext dtb_u_u1177)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1174))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1185 = ((((v_locateBase_u_udirect dtb_u_u1123) dtb_u_u1124) Vuna_dCore.C_Unit_MkUnit) dtb_u_u1133) in (match dtb_u_u1185 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1186) -> (let dtb_u_u1188 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1186)) in dtb_u_u1188)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1190) -> ((((v_baseOnlyContext_u_udirect dtb_u_u1123) dtb_u_u1124) dtb_u_u1190) dtb_u_u1133)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 935 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextAt_u_udirect = (fun (nFs : string) (nEnv : string) (start : string) _u_ueffTok -> (let dtb_u_u1136 = (((v_findManifestDirMaybe_u_udirect nFs) start) _u_ueffTok) in (match dtb_u_u1136 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1137) -> (let dtb_u_u1145 = (((v_loadManifestAt_u_udirect nFs) (dtb_u_u1137 ^ "/vuna.toml")) _u_ueffTok) in (match dtb_u_u1145 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1146) -> (let dtb_u_u1148 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1146)) in dtb_u_u1148)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1150) -> (match (dtb_u_u1150).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1158 = ((((v_loadWorkspace_u_udirect nFs) nEnv) dtb_u_u1137) _u_ueffTok) in (let dtb_u_u1160 = (match dtb_u_u1158 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1162) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1162))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1163) -> (Base_dDiagnostic.C_Check_OkC ((v_workspaceContext dtb_u_u1163)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1160))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1164) -> (let dtb_u_u1172 = ((((v_loadPackage_u_udirect nFs) nEnv) dtb_u_u1137) _u_ueffTok) in (let dtb_u_u1174 = (match dtb_u_u1172 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1176) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1176))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1177) -> (Base_dDiagnostic.C_Check_OkC ((v_packageContext dtb_u_u1177)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1174))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1185 = ((((v_locateBase_u_udirect nFs) nEnv) Vuna_dCore.C_Unit_MkUnit) _u_ueffTok) in (match dtb_u_u1185 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1186) -> (let dtb_u_u1188 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1186)) in dtb_u_u1188)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1190) -> ((((v_baseOnlyContext_u_udirect nFs) nEnv) dtb_u_u1190) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 983 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextWithAppOrTest = (fun (dtb_u_u1191 : string) (dtb_u_u1192 : string) (dtb_u_u1196 : string) (dtb_u_u1197 : t_PackageContext) -> (match (v_contextPackageOf dtb_u_u1197) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1199 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1197)) in (Obj.repr ((fun (dtb_u_u1200 : Vuna_dCore.t_EffUnit) -> dtb_u_u1199))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1201) -> (if ((B_dData_dString.v_startsWith ((v_packageDir dtb_u_u1201) ^ "/app/")) dtb_u_u1196) then (((v_packageAppContext dtb_u_u1191) dtb_u_u1192) dtb_u_u1201) else ((((v_contextWithTestIfUnder dtb_u_u1191) dtb_u_u1192) dtb_u_u1196) dtb_u_u1197))
  | _ -> failwith "DT: impossible branch"
))

# 983 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextWithAppOrTest_u_udirect = (fun (nFs : string) (nEnv : string) (absolute : string) (ctx : t_PackageContext) _u_ueffTok -> (match (v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1199 = (Base_dDiagnostic.C_Check_OkC (ctx)) in dtb_u_u1199)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1201) -> (if ((B_dData_dString.v_startsWith ((v_packageDir dtb_u_u1201) ^ "/app/")) absolute) then ((((v_packageAppContext_u_udirect nFs) nEnv) dtb_u_u1201) _u_ueffTok) else (((((v_contextWithTestIfUnder_u_udirect nFs) nEnv) absolute) ctx) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
))

# 972 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForFile = (fun (dtb_u_u1202 : string) (dtb_u_u1203 : string) (dtb_u_u1207 : string) -> (Obj.repr ((fun (dtb_u_u1212 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1215 = (((v_absolutePath_u_udirect dtb_u_u1203) dtb_u_u1207) dtb_u_u1212) in (let dtb_u_u1223 = ((((v_contextAt_u_udirect dtb_u_u1202) dtb_u_u1203) (Frontend_dManifest.v_manifestDir dtb_u_u1215)) dtb_u_u1212) in (match dtb_u_u1223 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1224) -> (let dtb_u_u1226 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1224)) in dtb_u_u1226)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1228) -> (((((v_contextWithAppOrTest_u_udirect dtb_u_u1202) dtb_u_u1203) dtb_u_u1215) dtb_u_u1228) dtb_u_u1212)
  | _ -> failwith "DT: impossible branch"
)))))))

# 972 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForFile_u_udirect = (fun (nFs : string) (nEnv : string) (path : string) _u_ueffTok -> (let dtb_u_u1215 = (((v_absolutePath_u_udirect nEnv) path) _u_ueffTok) in (let dtb_u_u1223 = ((((v_contextAt_u_udirect nFs) nEnv) (Frontend_dManifest.v_manifestDir dtb_u_u1215)) _u_ueffTok) in (match dtb_u_u1223 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1224) -> (let dtb_u_u1226 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1224)) in dtb_u_u1226)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1228) -> (((((v_contextWithAppOrTest_u_udirect nFs) nEnv) dtb_u_u1215) dtb_u_u1228) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 997 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForDir = (fun (dtb_u_u1229 : string) (dtb_u_u1230 : string) (dtb_u_u1234 : string) -> (Obj.repr ((fun (dtb_u_u1239 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1242 = (((v_absolutePath_u_udirect dtb_u_u1230) dtb_u_u1234) dtb_u_u1239) in (let dtb_u_u1250 = ((((v_contextAt_u_udirect dtb_u_u1229) dtb_u_u1230) dtb_u_u1242) dtb_u_u1239) in (match dtb_u_u1250 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1251) -> (let dtb_u_u1253 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1251)) in dtb_u_u1253)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1255) -> (((((v_contextWithTestIfUnder_u_udirect dtb_u_u1229) dtb_u_u1230) dtb_u_u1242) dtb_u_u1255) dtb_u_u1239)
  | _ -> failwith "DT: impossible branch"
)))))))

# 997 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextForDir_u_udirect = (fun (nFs : string) (nEnv : string) (dir : string) _u_ueffTok -> (let dtb_u_u1242 = (((v_absolutePath_u_udirect nEnv) dir) _u_ueffTok) in (let dtb_u_u1250 = ((((v_contextAt_u_udirect nFs) nEnv) dtb_u_u1242) _u_ueffTok) in (match dtb_u_u1250 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1251) -> (let dtb_u_u1253 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1251)) in dtb_u_u1253)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1255) -> (((((v_contextWithTestIfUnder_u_udirect nFs) nEnv) dtb_u_u1242) dtb_u_u1255) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 76 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextDir = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__336; f_PackageContext_contextPackage = dtb__337; f_PackageContext_contextRoots = dtb__338; f_PackageContext_contextAppRoots = dtb__339; f_PackageContext_contextPackageName = dtb__340; f_PackageContext_contextRelease = dtb__341 } -> dtb__336
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackage = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__342; f_PackageContext_contextPackage = dtb__343; f_PackageContext_contextRoots = dtb__344; f_PackageContext_contextAppRoots = dtb__345; f_PackageContext_contextPackageName = dtb__346; f_PackageContext_contextRelease = dtb__347 } -> dtb__343
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextRoots = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__348; f_PackageContext_contextPackage = dtb__349; f_PackageContext_contextRoots = dtb__350; f_PackageContext_contextAppRoots = dtb__351; f_PackageContext_contextPackageName = dtb__352; f_PackageContext_contextRelease = dtb__353 } -> dtb__350
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextKey = (fun (ctx : t_PackageContext) -> ((B_dData_dString.v_join "|") (Vuna_dCore.C_List__x58__x58_ ((v_contextDir ctx), ((B_dData_dList.v_map v_rootDir) (v_contextRoots ctx))))))

# 124 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextIsTest = (fun (ctx : t_PackageContext) -> ((v_hasTestRoot (v_contextDir ctx)) (v_contextRoots ctx)))

# 80 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextAppRoots = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__354; f_PackageContext_contextPackage = dtb__355; f_PackageContext_contextRoots = dtb__356; f_PackageContext_contextAppRoots = dtb__357; f_PackageContext_contextPackageName = dtb__358; f_PackageContext_contextRelease = dtb__359 } -> dtb__357
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextPackageName = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__360; f_PackageContext_contextPackage = dtb__361; f_PackageContext_contextRoots = dtb__362; f_PackageContext_contextAppRoots = dtb__363; f_PackageContext_contextPackageName = dtb__364; f_PackageContext_contextRelease = dtb__365 } -> dtb__364
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_contextRelease = (fun (p : t_PackageContext) -> (match p with
  | { f_PackageContext_contextDir = dtb__366; f_PackageContext_contextPackage = dtb__367; f_PackageContext_contextRoots = dtb__368; f_PackageContext_contextAppRoots = dtb__369; f_PackageContext_contextPackageName = dtb__370; f_PackageContext_contextRelease = dtb__371 } -> dtb__371
  | _ -> failwith "DT: impossible branch"
))

# 638 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceDir = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__372; f_Workspace_workspaceRoot = dtb__373; f_Workspace_workspaceMembers = dtb__374 } -> dtb__372
  | _ -> failwith "DT: impossible branch"
))

# 639 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceRoot = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__375; f_Workspace_workspaceRoot = dtb__376; f_Workspace_workspaceMembers = dtb__377 } -> dtb__376
  | _ -> failwith "DT: impossible branch"
))

# 640 "Vuna/Compiler/Frontend/Packages/Pkg.vuna"
let v_workspaceMembers = (fun (p : t_Workspace) -> (match p with
  | { f_Workspace_workspaceDir = dtb__378; f_Workspace_workspaceRoot = dtb__379; f_Workspace_workspaceMembers = dtb__380 } -> dtb__380
  | _ -> failwith "DT: impossible branch"
))
