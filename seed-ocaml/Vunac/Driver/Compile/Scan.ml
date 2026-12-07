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
let v_builtinClosureMod = (fun (dtb_u_u25 : string) (dtb_u_u28 : t_ScanMode) (dtb_u_u29 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u30 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u31 : string) (dtb_u_u32 : string) -> (let dtb_u_u33 = (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir dtb_u_u30); "/"; ((B_dData_dString.v_join "/") ((B_dData_dString.v_split ".") dtb_u_u31)); ".vuna"]) in (let dtb_u_u34 = (Base_dHash.v_contentAddress dtb_u_u32) in (let dtb_u_u35 = (v_textHash dtb_u_u32) in (match dtb_u_u28 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u37 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u31; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u33; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u34; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u35; Loader_dClosureGraph.f_ClosureMod_cmImports = Core.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in (Obj.repr ((fun (dtb_u_u38 : Core.t_EffUnit) -> dtb_u_u37))))
  | C_ScanMode_ScanImports -> (Obj.repr ((fun (dtb_u_u43 : Core.t_EffUnit) -> (let dtb_u_u46 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect dtb_u_u25) dtb_u_u33) dtb_u_u32) dtb_u_u43) in (let dtb_u_u47 = (match dtb_u_u46 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u51) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u52) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u52).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u52).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u49 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u31; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u33; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u34; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u35; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u47; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u49))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 125 "Vunac/Driver/Compile/Scan.vuna"
let v_builtinClosureMod_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (name : string) (source : string) _u_ueffTok -> (let dtb_u_u33 = (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; ((B_dData_dString.v_join "/") ((B_dData_dString.v_split ".") name)); ".vuna"]) in (let dtb_u_u34 = (Base_dHash.v_contentAddress source) in (let dtb_u_u35 = (v_textHash source) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u37 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = name; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u33; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u34; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u35; Loader_dClosureGraph.f_ClosureMod_cmImports = Core.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u37)
  | C_ScanMode_ScanImports -> (let dtb_u_u46 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect nFs) dtb_u_u33) source) _u_ueffTok) in (let dtb_u_u47 = (match dtb_u_u46 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u51) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u52) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u52).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u52).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u49 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = name; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u33; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u34; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u35; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u47; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u49)))
  | _ -> failwith "DT: impossible branch"
)))))

# 96 "Vunac/Driver/Compile/Scan.vuna"
let v_appendBuiltinClosureMods = (fun (dtb_u_u53 : string) (dtb_u_u56 : t_ScanMode) (dtb_u_u57 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u58 : Loader_dClosureGraph.t_ClosurePkg Core.t_List) (dtb_u_u59 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match dtb_u_u56 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u61 = dtb_u_u59 in (Obj.repr ((fun (dtb_u_u62 : Core.t_EffUnit) -> dtb_u_u61))))
  | _ -> (match dtb_u_u57 with
  | Core.C_List__x58__x58_ (dtb_u_u63, dtb_u_u64) -> (if ((B_dData_dList.v_memName "Core") ((B_dData_dList.v_map v_closureModName) dtb_u_u59)) then (let dtb_u_u66 = dtb_u_u59 in (Obj.repr ((fun (dtb_u_u67 : Core.t_EffUnit) -> dtb_u_u66)))) else (Obj.repr ((fun (dtb_u_u72 : Core.t_EffUnit) -> (let dtb_u_u75 = (((((((v_builtinClosureMod_u_udirect dtb_u_u53) dtb_u_u56) v_corePkg) dtb_u_u63) "Core") CoreSource.v_coreSource) dtb_u_u72) in (let dtb_u_u77 = (Core.C_List__x58__x58_ (dtb_u_u75, dtb_u_u59)) in dtb_u_u77))))))
  | Core.C_List_Nil -> (let dtb_u_u80 = dtb_u_u59 in (Obj.repr ((fun (dtb_u_u81 : Core.t_EffUnit) -> dtb_u_u80))))
  | _ -> failwith "DT: impossible branch"
)
))

# 96 "Vunac/Driver/Compile/Scan.vuna"
let v_appendBuiltinClosureMods_u_udirect = (fun (nFs : string) (mc0 : t_ScanMode) (mc1 : Frontend_dPackages_dPkg.t_Root Core.t_List) (mc2 : Loader_dClosureGraph.t_ClosurePkg Core.t_List) (mc3 : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match mc0 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u61 = mc3 in dtb_u_u61)
  | _ -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u63, dtb_u_u64) -> (if ((B_dData_dList.v_memName "Core") ((B_dData_dList.v_map v_closureModName) mc3)) then (let dtb_u_u66 = mc3 in dtb_u_u66) else (let dtb_u_u75 = (((((((v_builtinClosureMod_u_udirect nFs) mc0) v_corePkg) dtb_u_u63) "Core") CoreSource.v_coreSource) _u_ueffTok) in (let dtb_u_u77 = (Core.C_List__x58__x58_ (dtb_u_u75, mc3)) in dtb_u_u77)))
  | Core.C_List_Nil -> (let dtb_u_u80 = mc3 in dtb_u_u80)
  | _ -> failwith "DT: impossible branch"
)
))

# 143 "Vunac/Driver/Compile/Scan.vuna"
let v_scanModEff = (fun (dtb_u_u82 : string) (dtb_u_u85 : t_ScanMode) (dtb_u_u86 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u87 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u88 : string) -> (Obj.repr ((fun (dtb_u_u93 : Core.t_EffUnit) -> (let dtb_u_u96 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u82) dtb_u_u88) dtb_u_u93) in (let dtb_u_u97 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir dtb_u_u87)) dtb_u_u88) in (let dtb_u_u98 = (Base_dHash.v_contentAddress dtb_u_u96) in (let dtb_u_u99 = (v_textHash dtb_u_u96) in (match dtb_u_u85 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u101 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u86).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u86).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u86).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u97; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u88; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u98; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u99; Loader_dClosureGraph.f_ClosureMod_cmImports = Core.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u101)
  | C_ScanMode_ScanImports -> (let dtb_u_u110 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect dtb_u_u82) dtb_u_u88) dtb_u_u96) dtb_u_u93) in (let dtb_u_u111 = (match dtb_u_u110 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u115) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u116) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u116).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u116).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u113 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u86).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u86).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u86).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u97; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u88; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u98; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u99; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u111; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u113)))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 143 "Vunac/Driver/Compile/Scan.vuna"
let v_scanModEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (p : string) _u_ueffTok -> (let dtb_u_u96 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) p) _u_ueffTok) in (let dtb_u_u97 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir root)) p) in (let dtb_u_u98 = (Base_dHash.v_contentAddress dtb_u_u96) in (let dtb_u_u99 = (v_textHash dtb_u_u96) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u101 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u97; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u98; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u99; Loader_dClosureGraph.f_ClosureMod_cmImports = Core.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u101)
  | C_ScanMode_ScanImports -> (let dtb_u_u110 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect nFs) p) dtb_u_u96) _u_ueffTok) in (let dtb_u_u111 = (match dtb_u_u110 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u115) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u116) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u116).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u116).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u113 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u97; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u98; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u99; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u111; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u113)))
  | _ -> failwith "DT: impossible branch"
))))))

# 118 "Vunac/Driver/Compile/Scan.vuna"
let v_scanRootEff = (fun (dtb_u_u117 : string) (dtb_u_u120 : t_ScanMode) (dtb_u_u121 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u122 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u123 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (Obj.repr ((fun (dtb_u_u128 : Core.t_EffUnit) -> (let dtb_u_u131 = (((v_collectVunaMeta_u_udirect dtb_u_u117) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u122)) dtb_u_u128) in (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u132 : string) -> (((((v_scanModEff dtb_u_u117) dtb_u_u120) dtb_u_u121) dtb_u_u122) dtb_u_u132))) dtb_u_u131) dtb_u_u128))))))

# 118 "Vunac/Driver/Compile/Scan.vuna"
let v_scanRootEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (_uacc : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (let dtb_u_u131 = (((v_collectVunaMeta_u_udirect nFs) (Frontend_dPackages_dPkg.v_rootDir root)) _u_ueffTok) in (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u132 : string) -> (((((v_scanModEff nFs) mode) pe) root) dtb_u_u132))) dtb_u_u131) _u_ueffTok)))

# 76 "Vunac/Driver/Compile/Scan.vuna"
let v_scanRootsEff = (fun (dtb_u_u133 : string) (dtb_u_u136 : t_ScanMode) (dtb_u_u137 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u138 : Loader_dClosureGraph.t_ClosurePkg Core.t_List) -> (Obj.repr ((fun (dtb_u_u143 : Core.t_EffUnit) -> (let dtb_u_u151 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u146 : Frontend_dPackages_dPkg.t_Root) -> (match dtb_u_u136 with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff dtb_u_u133) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u146)) dtb_u_u146) Core.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u146)) dtb_u_u138) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u148 = Core.C_List_Nil in (Obj.repr ((fun (dtb_u_u149 : Core.t_EffUnit) -> dtb_u_u148)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u150) -> (Obj.magic (((((v_scanRootEff dtb_u_u133) C_ScanMode_ScanImports) dtb_u_u150) dtb_u_u146) Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) dtb_u_u137) dtb_u_u143) in ((((((v_appendBuiltinClosureMods_u_udirect dtb_u_u133) dtb_u_u136) dtb_u_u137) dtb_u_u138) ((B_dData_dList.v_concatMap (fun (dtb_u_u152 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (Obj.magic dtb_u_u152))) dtb_u_u151)) dtb_u_u143))))))

# 76 "Vunac/Driver/Compile/Scan.vuna"
let v_scanRootsEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (roots : Frontend_dPackages_dPkg.t_Root Core.t_List) (pkgs : Loader_dClosureGraph.t_ClosurePkg Core.t_List) _u_ueffTok -> (let dtb_u_u151 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u146 : Frontend_dPackages_dPkg.t_Root) -> (match mode with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u146)) dtb_u_u146) Core.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u146)) pkgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u148 = Core.C_List_Nil in (Obj.repr ((fun (dtb_u_u149 : Core.t_EffUnit) -> dtb_u_u148)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u150) -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanImports) dtb_u_u150) dtb_u_u146) Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) roots) _u_ueffTok) in ((((((v_appendBuiltinClosureMods_u_udirect nFs) mode) roots) pkgs) ((B_dData_dList.v_concatMap (fun (dtb_u_u152 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (Obj.magic dtb_u_u152))) dtb_u_u151)) _u_ueffTok)))

# 164 "Vunac/Driver/Compile/Scan.vuna"
let v_closureModsEff = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg Core.t_List) -> ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs))

# 164 "Vunac/Driver/Compile/Scan.vuna"
let v_closureModsEff_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg Core.t_List) _u_ueffTok -> (((((v_scanRootsEff_u_udirect nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs) _u_ueffTok))
