open Vuna_runtime
type t_ScanMode = C_ScanMode_ScanDigest | C_ScanMode_ScanImports

# 31 "Vunac/Driver/Compile/Scan.vuna"
let v_textHash = (fun (s : string) -> (Base_dHash.v_contentKey s))

# 35 "Vunac/Driver/Compile/Scan.vuna"
let v_collectVunaMeta = (fun (nFs : string) (dir : string) -> ((((Base_dWalk.v_collectFilesEff nFs) Frontend_dPackages_dContent.v_skipSourceDir) (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))) dir))

# 35 "Vunac/Driver/Compile/Scan.vuna"
let v_collectVunaMeta_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> (((((Base_dWalk.v_collectFilesEff_u_udirect nFs) Frontend_dPackages_dContent.v_skipSourceDir) (fun (dtb_u_u6 : string) -> ((B_dData_dString.v_endsWith ".vuna") dtb_u_u6))) dir) _u_ueffTok))

# 38 "Vunac/Driver/Compile/Scan.vuna"
let v_dropPrefixMeta = (fun (prefix : string) (s : string) -> (if ((B_dData_dString.v_startsWith prefix) s) then (((B_dData_dString.v_substring (B_dData_dString.v_byteLength prefix)) (bi_natSub (B_dData_dString.v_byteLength s) (B_dData_dString.v_byteLength prefix))) s) else s))

# 48 "Vunac/Driver/Compile/Scan.vuna"
let v_slashToDot = (fun (c : int) -> (if (c = 47) then 46 else c))

# 45 "Vunac/Driver/Compile/Scan.vuna"
let v_slashesToDots = (fun (s : string) -> (Core.dtp_pack ((B_dData_dList.v_map v_slashToDot) (Core.dtp_unpack s))))

# 52 "Vunac/Driver/Compile/Scan.vuna"
let v_moduleNameOfPath = (fun (rootPath : string) (path : string) -> (let rel0 = ((v_dropPrefixMeta (rootPath ^ "/")) path) in (let rel = (if ((B_dData_dString.v_endsWith ".vuna") rel0) then (((B_dData_dString.v_substring 0) (bi_natSub (B_dData_dString.v_byteLength rel0) 5)) rel0) else rel0) in (v_slashesToDots rel))))

# 59 "Vunac/Driver/Compile/Scan.vuna"
let rec v_findClosurePkg = (fun (mc0 : string) (mc1 : Loader_dClosureGraph.t_ClosurePkg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((dtb__0).Loader_dClosureGraph.f_ClosurePkg_peName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_findClosurePkg mc0) dtb__1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vunac/Driver/Compile/Scan.vuna"
let rec v_findClosureMod = (fun (mc0 : string) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (if ((dtb__2).Loader_dClosureGraph.f_ClosureMod_cmName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__2)) else ((v_findClosureMod mc0) dtb__3))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vunac/Driver/Compile/Scan.vuna"
let v_closureModName = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmName)

# 112 "Vunac/Driver/Compile/Scan.vuna"
let v_corePkg = { Loader_dClosureGraph.f_ClosurePkg_peName = "core"; Loader_dClosureGraph.f_ClosurePkg_peDir = (Loader_dContentAddress.v_addrOf (Core.C_List__x58__x58_ ("pkg", (Core.C_List__x58__x58_ ("core", Core.C_List_Nil))))); Loader_dClosureGraph.f_ClosurePkg_peKey = ""; Loader_dClosureGraph.f_ClosurePkg_peEnv = "" }

# 115 "Vunac/Driver/Compile/Scan.vuna"
let v_digestPkgFor = (fun (r : Frontend_dPackages_dPkg.t_Root) -> { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName r); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir r); Loader_dClosureGraph.f_ClosurePkg_peKey = ""; Loader_dClosureGraph.f_ClosurePkg_peEnv = "" })

# 125 "Vunac/Driver/Compile/Scan.vuna"
let v_builtinClosureMod = (fun (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (name : string) (src : string) -> (let path = (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; ((B_dData_dString.v_join "/") ((B_dData_dString.v_split ".") name)); ".vuna"]) in (let key = (v_textHash src) in { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = name; Loader_dClosureGraph.f_ClosureMod_cmPath = path; Loader_dClosureGraph.f_ClosureMod_cmSrc = src; Loader_dClosureGraph.f_ClosureMod_cmKey = key; Loader_dClosureGraph.f_ClosureMod_cmImports = Core.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" })))

# 96 "Vunac/Driver/Compile/Scan.vuna"
let v_appendBuiltinClosureMods = (fun (dtb_u_u31 : string) (dtb_u_u34 : t_ScanMode) (dtb_u_u35 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u36 : Loader_dClosureGraph.t_ClosurePkg Core.t_List) (dtb_u_u37 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match dtb_u_u34 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u39 = dtb_u_u37 in (Obj.repr ((fun dtb_u_u40 -> dtb_u_u39))))
  | _ -> (match dtb_u_u35 with
  | Core.C_List__x58__x58_ (dtb_u_u41, dtb_u_u42) -> (if ((B_dData_dList.v_memName "Core") ((B_dData_dList.v_map v_closureModName) dtb_u_u37)) then (let dtb_u_u44 = dtb_u_u37 in (Obj.repr ((fun dtb_u_u45 -> dtb_u_u44)))) else (let dtb_u_u46 = ((((v_builtinClosureMod v_corePkg) dtb_u_u41) "Core") Builtin_dCoreState.v_coreStateSrcDigest) in (let dtb_u_u48 = (Core.C_List__x58__x58_ (dtb_u_u46, dtb_u_u37)) in (Obj.repr ((fun dtb_u_u49 -> dtb_u_u48))))))
  | Core.C_List_Nil -> (let dtb_u_u51 = dtb_u_u37 in (Obj.repr ((fun dtb_u_u52 -> dtb_u_u51))))
  | _ -> failwith "DT: impossible branch"
)
))

# 96 "Vunac/Driver/Compile/Scan.vuna"
let v_appendBuiltinClosureMods_u_udirect = (fun (nFs : string) (mc0 : t_ScanMode) (mc1 : Frontend_dPackages_dPkg.t_Root Core.t_List) (mc2 : Loader_dClosureGraph.t_ClosurePkg Core.t_List) (mc3 : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match mc0 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u39 = mc3 in dtb_u_u39)
  | _ -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u41, dtb_u_u42) -> (if ((B_dData_dList.v_memName "Core") ((B_dData_dList.v_map v_closureModName) mc3)) then (let dtb_u_u44 = mc3 in dtb_u_u44) else (let dtb_u_u46 = ((((v_builtinClosureMod v_corePkg) dtb_u_u41) "Core") Builtin_dCoreState.v_coreStateSrcDigest) in (let dtb_u_u48 = (Core.C_List__x58__x58_ (dtb_u_u46, mc3)) in dtb_u_u48)))
  | Core.C_List_Nil -> (let dtb_u_u51 = mc3 in dtb_u_u51)
  | _ -> failwith "DT: impossible branch"
)
))

# 132 "Vunac/Driver/Compile/Scan.vuna"
let v_scanModEff = (fun (dtb_u_u53 : string) (dtb_u_u56 : t_ScanMode) (dtb_u_u57 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u58 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u59 : string) -> (Obj.repr ((fun dtb_u_u64 -> (let dtb_u_u67 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u53) dtb_u_u59) dtb_u_u64) in (let dtb_u_u68 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir dtb_u_u58)) dtb_u_u59) in (let dtb_u_u69 = (Base_dHash.v_contentKeyAndAddress dtb_u_u67) in (let dtb_u_u70 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u69) in (let dtb_u_u71 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u69) in (match dtb_u_u56 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u73 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u57).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u57).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u57).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u68; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u59; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u71; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u70; Loader_dClosureGraph.f_ClosureMod_cmImports = Core.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u73)
  | C_ScanMode_ScanImports -> (let dtb_u_u82 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect dtb_u_u53) dtb_u_u59) dtb_u_u67) dtb_u_u64) in (let dtb_u_u83 = (match dtb_u_u82 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u87) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u88) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u88).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u88).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u85 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u57).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u57).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u57).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u68; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u59; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u71; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u70; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u83; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u85)))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 132 "Vunac/Driver/Compile/Scan.vuna"
let v_scanModEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (p : string) _u_ueffTok -> (let dtb_u_u67 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) p) _u_ueffTok) in (let dtb_u_u68 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir root)) p) in (let dtb_u_u69 = (Base_dHash.v_contentKeyAndAddress dtb_u_u67) in (let dtb_u_u70 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u69) in (let dtb_u_u71 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u69) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u73 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u68; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u71; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u70; Loader_dClosureGraph.f_ClosureMod_cmImports = Core.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u73)
  | C_ScanMode_ScanImports -> (let dtb_u_u82 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect nFs) p) dtb_u_u67) _u_ueffTok) in (let dtb_u_u83 = (match dtb_u_u82 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u87) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u88) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u88).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u88).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u85 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u68; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u71; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u70; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u83; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u85)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 118 "Vunac/Driver/Compile/Scan.vuna"
let v_scanRootEff = (fun (dtb_u_u89 : string) (dtb_u_u92 : t_ScanMode) (dtb_u_u93 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u94 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u95 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (Obj.repr ((fun dtb_u_u100 -> (let dtb_u_u103 = (((v_collectVunaMeta_u_udirect dtb_u_u89) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u94)) dtb_u_u100) in (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u104 : string) -> (((((v_scanModEff dtb_u_u89) dtb_u_u92) dtb_u_u93) dtb_u_u94) dtb_u_u104))) dtb_u_u103) dtb_u_u100))))))

# 118 "Vunac/Driver/Compile/Scan.vuna"
let v_scanRootEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (_uacc : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (let dtb_u_u103 = (((v_collectVunaMeta_u_udirect nFs) (Frontend_dPackages_dPkg.v_rootDir root)) _u_ueffTok) in (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u104 : string) -> (((((v_scanModEff nFs) mode) pe) root) dtb_u_u104))) dtb_u_u103) _u_ueffTok)))

# 76 "Vunac/Driver/Compile/Scan.vuna"
let v_scanRootsEff = (fun (dtb_u_u105 : string) (dtb_u_u108 : t_ScanMode) (dtb_u_u109 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u110 : Loader_dClosureGraph.t_ClosurePkg Core.t_List) -> (Obj.repr ((fun dtb_u_u115 -> (let dtb_u_u123 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u118 : Frontend_dPackages_dPkg.t_Root) -> (match dtb_u_u108 with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff dtb_u_u105) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u118)) dtb_u_u118) Core.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u118)) dtb_u_u110) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u120 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u121 -> dtb_u_u120)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u122) -> (Obj.magic (((((v_scanRootEff dtb_u_u105) C_ScanMode_ScanImports) dtb_u_u122) dtb_u_u118) Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) dtb_u_u109) dtb_u_u115) in ((((((v_appendBuiltinClosureMods_u_udirect dtb_u_u105) dtb_u_u108) dtb_u_u109) dtb_u_u110) ((B_dData_dList.v_concatMap (fun (dtb_u_u124 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (Obj.magic dtb_u_u124))) dtb_u_u123)) dtb_u_u115))))))

# 76 "Vunac/Driver/Compile/Scan.vuna"
let v_scanRootsEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (roots : Frontend_dPackages_dPkg.t_Root Core.t_List) (pkgs : Loader_dClosureGraph.t_ClosurePkg Core.t_List) _u_ueffTok -> (let dtb_u_u123 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u118 : Frontend_dPackages_dPkg.t_Root) -> (match mode with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u118)) dtb_u_u118) Core.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u118)) pkgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u120 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u121 -> dtb_u_u120)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u122) -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanImports) dtb_u_u122) dtb_u_u118) Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) roots) _u_ueffTok) in ((((((v_appendBuiltinClosureMods_u_udirect nFs) mode) roots) pkgs) ((B_dData_dList.v_concatMap (fun (dtb_u_u124 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (Obj.magic dtb_u_u124))) dtb_u_u123)) _u_ueffTok)))

# 156 "Vunac/Driver/Compile/Scan.vuna"
let v_closureModsEff = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg Core.t_List) -> ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs))

# 156 "Vunac/Driver/Compile/Scan.vuna"
let v_closureModsEff_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg Core.t_List) _u_ueffTok -> (((((v_scanRootsEff_u_udirect nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs) _u_ueffTok))
