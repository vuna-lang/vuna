open Vuna_runtime
type t_ScanMode = C_ScanMode_ScanDigest | C_ScanMode_ScanImports

# 28 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_textHash = (fun (s : string) -> (Base_dHash.v_contentKey s))

# 32 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_collectVunaMeta = (fun (nFs : string) (dir : string) -> ((((Base_dWalk.v_collectFilesEff nFs) Frontend_dPackages_dContent.v_skipSourceDir) (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))) dir))

# 32 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_collectVunaMeta_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> (((((Base_dWalk.v_collectFilesEff_u_udirect nFs) Frontend_dPackages_dContent.v_skipSourceDir) (fun (dtb_u_u6 : string) -> ((B_dData_dString.v_endsWith ".vuna") dtb_u_u6))) dir) _u_ueffTok))

# 35 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_dropPrefixMeta = (fun (prefix : string) (s : string) -> (if ((B_dData_dString.v_startsWith prefix) s) then (((B_dData_dString.v_substring (B_dData_dString.v_byteLength prefix)) (bi_natSub (B_dData_dString.v_byteLength s) (B_dData_dString.v_byteLength prefix))) s) else s))

# 45 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_slashToDot = (fun (c : int) -> (if (c = 47) then 46 else c))

# 42 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_slashesToDots = (fun (s : string) -> (B_dData_dList.dtp_pack ((B_dData_dList.v_map v_slashToDot) (B_dData_dList.dtp_unpack s))))

# 49 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_moduleNameOfPath = (fun (rootPath : string) (path : string) -> (let rel0 = ((v_dropPrefixMeta (rootPath ^ "/")) path) in (let rel = (if ((B_dData_dString.v_endsWith ".vuna") rel0) then (((B_dData_dString.v_substring 0) (bi_natSub (B_dData_dString.v_byteLength rel0) 5)) rel0) else rel0) in (v_slashesToDots rel))))

# 56 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let rec v_findClosurePkg = (fun (mc0 : string) (mc1 : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((dtb__0).Loader_dClosureGraph.f_ClosurePkg_peName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_findClosurePkg mc0) dtb__1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let rec v_findClosureMod = (fun (mc0 : string) (mc1 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (if ((dtb__2).Loader_dClosureGraph.f_ClosureMod_cmName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__2)) else ((v_findClosureMod mc0) dtb__3))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_digestPkgFor = (fun (r : Frontend_dPackages_dPkg.t_Root) -> { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName r); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir r); Loader_dClosureGraph.f_ClosurePkg_peKey = ""; Loader_dClosureGraph.f_ClosurePkg_peEnv = ""; Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude = true })

# 97 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanModEff = (fun (dtb_u_u24 : string) (dtb_u_u27 : t_ScanMode) (dtb_u_u28 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u29 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u30 : string) -> (Obj.repr ((fun (dtb_u_u35 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u38 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u24) dtb_u_u30) dtb_u_u35) in (let dtb_u_u39 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir dtb_u_u29)) dtb_u_u30) in (let dtb_u_u40 = (Base_dHash.v_contentAddress dtb_u_u38) in (let dtb_u_u41 = (v_textHash dtb_u_u38) in (match dtb_u_u27 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u43 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u28).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u28).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u28).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u39; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u30; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u40; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u41; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u43)
  | C_ScanMode_ScanImports -> (let dtb_u_u52 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect dtb_u_u24) dtb_u_u30) dtb_u_u38) dtb_u_u35) in (let dtb_u_u53 = (match dtb_u_u52 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u57) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u58) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u58).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u58).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u55 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u28).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u28).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u28).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u39; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u30; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u40; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u41; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u53; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u55)))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 97 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanModEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (p : string) _u_ueffTok -> (let dtb_u_u38 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) p) _u_ueffTok) in (let dtb_u_u39 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir root)) p) in (let dtb_u_u40 = (Base_dHash.v_contentAddress dtb_u_u38) in (let dtb_u_u41 = (v_textHash dtb_u_u38) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u43 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u39; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u40; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u41; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u43)
  | C_ScanMode_ScanImports -> (let dtb_u_u52 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect nFs) p) dtb_u_u38) _u_ueffTok) in (let dtb_u_u53 = (match dtb_u_u52 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u57) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u58) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u58).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u58).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u55 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u39; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u40; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u41; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u53; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u55)))
  | _ -> failwith "DT: impossible branch"
))))))

# 91 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootEff = (fun (dtb_u_u59 : string) (dtb_u_u62 : t_ScanMode) (dtb_u_u63 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u64 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u65 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u70 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u73 = (((v_collectVunaMeta_u_udirect dtb_u_u59) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u64)) dtb_u_u70) in (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u74 : string) -> (((((v_scanModEff dtb_u_u59) dtb_u_u62) dtb_u_u63) dtb_u_u64) dtb_u_u74))) dtb_u_u73) dtb_u_u70))))))

# 91 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (_uacc : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u73 = (((v_collectVunaMeta_u_udirect nFs) (Frontend_dPackages_dPkg.v_rootDir root)) _u_ueffTok) in (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u74 : string) -> (((((v_scanModEff nFs) mode) pe) root) dtb_u_u74))) dtb_u_u73) _u_ueffTok)))

# 73 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootsEff = (fun (dtb_u_u75 : string) (dtb_u_u78 : t_ScanMode) (dtb_u_u79 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u80 : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u85 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u93 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u88 : Frontend_dPackages_dPkg.t_Root) -> (match dtb_u_u78 with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff dtb_u_u75) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u88)) dtb_u_u88) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u88)) dtb_u_u80) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u90 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u91 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u90)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u92) -> (Obj.magic (((((v_scanRootEff dtb_u_u75) C_ScanMode_ScanImports) dtb_u_u92) dtb_u_u88) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) dtb_u_u79) dtb_u_u85) in (let dtb_u_u95 = ((B_dData_dList.v_concatMap (fun (dtb_u_u97 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u97))) dtb_u_u93) in dtb_u_u95))))))

# 73 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootsEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u93 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u88 : Frontend_dPackages_dPkg.t_Root) -> (match mode with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u88)) dtb_u_u88) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u88)) pkgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u90 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u91 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u90)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u92) -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanImports) dtb_u_u92) dtb_u_u88) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) roots) _u_ueffTok) in (let dtb_u_u95 = ((B_dData_dList.v_concatMap (fun (dtb_u_u97 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u97))) dtb_u_u93) in dtb_u_u95)))

# 118 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModsEff = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs))

# 118 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModsEff_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (((((v_scanRootsEff_u_udirect nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs) _u_ueffTok))
