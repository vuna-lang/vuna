open Vuna_runtime
type t_ScanMode = C_ScanMode_ScanDigest | C_ScanMode_ScanImports

# 30 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_textHash = (fun (s : string) -> (Base_dHash.v_contentKey s))

# 34 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_collectVunaMeta = (fun (nFs : string) (dir : string) -> ((((Base_dWalk.v_collectFilesEff nFs) Frontend_dPackages_dContent.v_skipSourceDir) (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))) dir))

# 34 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_collectVunaMeta_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> (((((Base_dWalk.v_collectFilesEff_u_udirect nFs) Frontend_dPackages_dContent.v_skipSourceDir) (fun (dtb_u_u6 : string) -> ((B_dData_dString.v_endsWith ".vuna") dtb_u_u6))) dir) _u_ueffTok))

# 37 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_dropPrefixMeta = (fun (prefix : string) (s : string) -> (if ((B_dData_dString.v_startsWith prefix) s) then (((B_dData_dString.v_substring (B_dData_dString.v_byteLength prefix)) (bi_natSub (B_dData_dString.v_byteLength s) (B_dData_dString.v_byteLength prefix))) s) else s))

# 47 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_slashToDot = (fun (c : int) -> (if (c = 47) then 46 else c))

# 44 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_slashesToDots = (fun (s : string) -> (Vuna_dCore.dtp_pack ((B_dData_dList.v_map v_slashToDot) (Vuna_dCore.dtp_unpack s))))

# 51 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_moduleNameOfPath = (fun (rootPath : string) (path : string) -> (let rel0 = ((v_dropPrefixMeta (rootPath ^ "/")) path) in (let rel = (if ((B_dData_dString.v_endsWith ".vuna") rel0) then (((B_dData_dString.v_substring 0) (bi_natSub (B_dData_dString.v_byteLength rel0) 5)) rel0) else rel0) in (v_slashesToDots rel))))

# 58 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let rec v_findClosurePkg = (fun (mc0 : string) (mc1 : Loader_dClosureGraph.t_ClosurePkg Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((dtb__0).Loader_dClosureGraph.f_ClosurePkg_peName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_findClosurePkg mc0) dtb__1))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let rec v_findClosureMod = (fun (mc0 : string) (mc1 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2, dtb__3) -> (if ((dtb__2).Loader_dClosureGraph.f_ClosureMod_cmName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__2)) else ((v_findClosureMod mc0) dtb__3))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModName = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmName)

# 107 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_corePkg = { Loader_dClosureGraph.f_ClosurePkg_peName = "vuna-core"; Loader_dClosureGraph.f_ClosurePkg_peDir = (Loader_dContentAddress.v_addrOf (Vuna_dCore.C_List__x58__x58_ ("pkg", (Vuna_dCore.C_List__x58__x58_ ("vuna-core", Vuna_dCore.C_List_Nil))))); Loader_dClosureGraph.f_ClosurePkg_peKey = ""; Loader_dClosureGraph.f_ClosurePkg_peEnv = ""; Loader_dClosureGraph.f_ClosurePkg_peImplicitImports = true }

# 110 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_digestPkgFor = (fun (r : Frontend_dPackages_dPkg.t_Root) -> { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName r); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir r); Loader_dClosureGraph.f_ClosurePkg_peKey = ""; Loader_dClosureGraph.f_ClosurePkg_peEnv = ""; Loader_dClosureGraph.f_ClosurePkg_peImplicitImports = true })

# 120 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_builtinClosureMod = (fun (dtb_u_u25 : string) (dtb_u_u28 : t_ScanMode) (dtb_u_u29 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u30 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u31 : string) (dtb_u_u32 : string) -> (let dtb_u_u33 = (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir dtb_u_u30); "/"; ((B_dData_dString.v_join "/") ((B_dData_dString.v_split ".") dtb_u_u31)); ".vuna"]) in (let dtb_u_u34 = (Base_dHash.v_contentAddress dtb_u_u32) in (let dtb_u_u35 = (v_textHash dtb_u_u32) in (match dtb_u_u28 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u37 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u31; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u33; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u34; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u35; Loader_dClosureGraph.f_ClosureMod_cmImports = Vuna_dCore.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in (Obj.repr ((fun (dtb_u_u38 : Vuna_dCore.t_EffUnit) -> dtb_u_u37))))
  | C_ScanMode_ScanImports -> (Obj.repr ((fun (dtb_u_u43 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u46 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect dtb_u_u25) dtb_u_u33) dtb_u_u32) dtb_u_u43) in (let dtb_u_u47 = (match dtb_u_u46 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u51) -> (Obj.magic Vuna_dCore.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u52) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u52).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u52).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u49 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u31; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u33; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u34; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u35; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u47; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u49))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 120 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_builtinClosureMod_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (name : string) (source : string) _u_ueffTok -> (let dtb_u_u33 = (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; ((B_dData_dString.v_join "/") ((B_dData_dString.v_split ".") name)); ".vuna"]) in (let dtb_u_u34 = (Base_dHash.v_contentAddress source) in (let dtb_u_u35 = (v_textHash source) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u37 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = name; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u33; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u34; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u35; Loader_dClosureGraph.f_ClosureMod_cmImports = Vuna_dCore.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u37)
  | C_ScanMode_ScanImports -> (let dtb_u_u46 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect nFs) dtb_u_u33) source) _u_ueffTok) in (let dtb_u_u47 = (match dtb_u_u46 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u51) -> (Obj.magic Vuna_dCore.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u52) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u52).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u52).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u49 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = name; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u33; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u34; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u35; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u47; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u49)))
  | _ -> failwith "DT: impossible branch"
)))))

# 92 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_appendBuiltinClosureMods = (fun (dtb_u_u53 : string) (dtb_u_u56 : t_ScanMode) (dtb_u_u57 : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) (dtb_u_u58 : Loader_dClosureGraph.t_ClosurePkg Vuna_dCore.t_List) (dtb_u_u59 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (match dtb_u_u57 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u60, dtb_u_u61) -> (if ((B_dData_dList.v_memName "Vuna.Core") ((B_dData_dList.v_map v_closureModName) dtb_u_u59)) then (let dtb_u_u63 = dtb_u_u59 in (Obj.repr ((fun (dtb_u_u64 : Vuna_dCore.t_EffUnit) -> dtb_u_u63)))) else (Obj.repr ((fun (dtb_u_u69 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u72 = (((((((v_builtinClosureMod_u_udirect dtb_u_u53) dtb_u_u56) v_corePkg) dtb_u_u60) "Vuna.Core") CoreSource.v_coreSource) dtb_u_u69) in (let dtb_u_u74 = (Vuna_dCore.C_List__x58__x58_ (dtb_u_u72, dtb_u_u59)) in dtb_u_u74))))))
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u77 = dtb_u_u59 in (Obj.repr ((fun (dtb_u_u78 : Vuna_dCore.t_EffUnit) -> dtb_u_u77))))
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_appendBuiltinClosureMods_u_udirect = (fun (nFs : string) (mc0 : t_ScanMode) (mc1 : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) (mc2 : Loader_dClosureGraph.t_ClosurePkg Vuna_dCore.t_List) (mc3 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) _u_ueffTok -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u60, dtb_u_u61) -> (if ((B_dData_dList.v_memName "Vuna.Core") ((B_dData_dList.v_map v_closureModName) mc3)) then (let dtb_u_u63 = mc3 in dtb_u_u63) else (let dtb_u_u72 = (((((((v_builtinClosureMod_u_udirect nFs) mc0) v_corePkg) dtb_u_u60) "Vuna.Core") CoreSource.v_coreSource) _u_ueffTok) in (let dtb_u_u74 = (Vuna_dCore.C_List__x58__x58_ (dtb_u_u72, mc3)) in dtb_u_u74)))
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u77 = mc3 in dtb_u_u77)
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanModEff = (fun (dtb_u_u79 : string) (dtb_u_u82 : t_ScanMode) (dtb_u_u83 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u84 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u85 : string) -> (Obj.repr ((fun (dtb_u_u90 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u93 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u79) dtb_u_u85) dtb_u_u90) in (let dtb_u_u94 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir dtb_u_u84)) dtb_u_u85) in (let dtb_u_u95 = (Base_dHash.v_contentAddress dtb_u_u93) in (let dtb_u_u96 = (v_textHash dtb_u_u93) in (match dtb_u_u82 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u98 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u83).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u83).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u83).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u94; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u85; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u95; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u96; Loader_dClosureGraph.f_ClosureMod_cmImports = Vuna_dCore.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u98)
  | C_ScanMode_ScanImports -> (let dtb_u_u107 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect dtb_u_u79) dtb_u_u85) dtb_u_u93) dtb_u_u90) in (let dtb_u_u108 = (match dtb_u_u107 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u112) -> (Obj.magic Vuna_dCore.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u113) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u113).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u113).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u110 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u83).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u83).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u83).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u94; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u85; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u95; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u96; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u108; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u110)))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 138 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanModEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (p : string) _u_ueffTok -> (let dtb_u_u93 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) p) _u_ueffTok) in (let dtb_u_u94 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir root)) p) in (let dtb_u_u95 = (Base_dHash.v_contentAddress dtb_u_u93) in (let dtb_u_u96 = (v_textHash dtb_u_u93) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u98 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u94; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u95; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u96; Loader_dClosureGraph.f_ClosureMod_cmImports = Vuna_dCore.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u98)
  | C_ScanMode_ScanImports -> (let dtb_u_u107 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect nFs) p) dtb_u_u93) _u_ueffTok) in (let dtb_u_u108 = (match dtb_u_u107 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u112) -> (Obj.magic Vuna_dCore.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u113) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u113).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u113).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u110 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u94; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u95; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u96; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u108; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u110)))
  | _ -> failwith "DT: impossible branch"
))))))

# 113 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootEff = (fun (dtb_u_u114 : string) (dtb_u_u117 : t_ScanMode) (dtb_u_u118 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u119 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u120 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u125 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u128 = (((v_collectVunaMeta_u_udirect dtb_u_u114) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u119)) dtb_u_u125) in (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u129 : string) -> (((((v_scanModEff dtb_u_u114) dtb_u_u117) dtb_u_u118) dtb_u_u119) dtb_u_u129))) dtb_u_u128) dtb_u_u125))))))

# 113 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (_uacc : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u128 = (((v_collectVunaMeta_u_udirect nFs) (Frontend_dPackages_dPkg.v_rootDir root)) _u_ueffTok) in (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u129 : string) -> (((((v_scanModEff nFs) mode) pe) root) dtb_u_u129))) dtb_u_u128) _u_ueffTok)))

# 75 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootsEff = (fun (dtb_u_u130 : string) (dtb_u_u133 : t_ScanMode) (dtb_u_u134 : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) (dtb_u_u135 : Loader_dClosureGraph.t_ClosurePkg Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u140 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u148 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u143 : Frontend_dPackages_dPkg.t_Root) -> (match dtb_u_u133 with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff dtb_u_u130) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u143)) dtb_u_u143) Vuna_dCore.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u143)) dtb_u_u135) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u145 = Vuna_dCore.C_List_Nil in (Obj.repr ((fun (dtb_u_u146 : Vuna_dCore.t_EffUnit) -> dtb_u_u145)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u147) -> (Obj.magic (((((v_scanRootEff dtb_u_u130) C_ScanMode_ScanImports) dtb_u_u147) dtb_u_u143) Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) dtb_u_u134) dtb_u_u140) in ((((((v_appendBuiltinClosureMods_u_udirect dtb_u_u130) dtb_u_u133) dtb_u_u134) dtb_u_u135) ((B_dData_dList.v_concatMap (fun (dtb_u_u149 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (Obj.magic dtb_u_u149))) dtb_u_u148)) dtb_u_u140))))))

# 75 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootsEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (roots : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) (pkgs : Loader_dClosureGraph.t_ClosurePkg Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u148 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u143 : Frontend_dPackages_dPkg.t_Root) -> (match mode with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u143)) dtb_u_u143) Vuna_dCore.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u143)) pkgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u145 = Vuna_dCore.C_List_Nil in (Obj.repr ((fun (dtb_u_u146 : Vuna_dCore.t_EffUnit) -> dtb_u_u145)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u147) -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanImports) dtb_u_u147) dtb_u_u143) Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) roots) _u_ueffTok) in ((((((v_appendBuiltinClosureMods_u_udirect nFs) mode) roots) pkgs) ((B_dData_dList.v_concatMap (fun (dtb_u_u149 : Loader_dClosureGraph.t_ClosureMod Vuna_dCore.t_List) -> (Obj.magic dtb_u_u149))) dtb_u_u148)) _u_ueffTok)))

# 159 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModsEff = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg Vuna_dCore.t_List) -> ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs))

# 159 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModsEff_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg Vuna_dCore.t_List) _u_ueffTok -> (((((v_scanRootsEff_u_udirect nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs) _u_ueffTok))
