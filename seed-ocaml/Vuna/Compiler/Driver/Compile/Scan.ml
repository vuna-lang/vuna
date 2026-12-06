open Vuna_runtime
type t_ScanMode = C_ScanMode_ScanDigest | C_ScanMode_ScanImports

# 29 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_textHash = (fun (s : string) -> (Base_dHash.v_contentKey s))

# 33 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_collectVunaMeta = (fun (nFs : string) (dir : string) -> ((((Base_dWalk.v_collectFilesEff nFs) Frontend_dPackages_dContent.v_skipSourceDir) (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))) dir))

# 33 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_collectVunaMeta_u_udirect = (fun (nFs : string) (dir : string) _u_ueffTok -> (((((Base_dWalk.v_collectFilesEff_u_udirect nFs) Frontend_dPackages_dContent.v_skipSourceDir) (fun (dtb_u_u6 : string) -> ((B_dData_dString.v_endsWith ".vuna") dtb_u_u6))) dir) _u_ueffTok))

# 36 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_dropPrefixMeta = (fun (prefix : string) (s : string) -> (if ((B_dData_dString.v_startsWith prefix) s) then (((B_dData_dString.v_substring (B_dData_dString.v_byteLength prefix)) (bi_natSub (B_dData_dString.v_byteLength s) (B_dData_dString.v_byteLength prefix))) s) else s))

# 46 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_slashToDot = (fun (c : int) -> (if (c = 47) then 46 else c))

# 43 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_slashesToDots = (fun (s : string) -> (B_dData_dList.dtp_pack ((B_dData_dList.v_map v_slashToDot) (B_dData_dList.dtp_unpack s))))

# 50 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_moduleNameOfPath = (fun (rootPath : string) (path : string) -> (let rel0 = ((v_dropPrefixMeta (rootPath ^ "/")) path) in (let rel = (if ((B_dData_dString.v_endsWith ".vuna") rel0) then (((B_dData_dString.v_substring 0) (bi_natSub (B_dData_dString.v_byteLength rel0) 5)) rel0) else rel0) in (v_slashesToDots rel))))

# 57 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let rec v_findClosurePkg = (fun (mc0 : string) (mc1 : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((dtb__0).Loader_dClosureGraph.f_ClosurePkg_peName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_findClosurePkg mc0) dtb__1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let rec v_findClosureMod = (fun (mc0 : string) (mc1 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (if ((dtb__2).Loader_dClosureGraph.f_ClosureMod_cmName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__2)) else ((v_findClosureMod mc0) dtb__3))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let rec v_baseRootOf = (fun (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__4) = "vuna-base") then (B_dData_dMaybe.C_Maybe_Just (dtb__4)) else (v_baseRootOf dtb__5))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_digestPkgFor = (fun (r : Frontend_dPackages_dPkg.t_Root) -> { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName r); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir r); Loader_dClosureGraph.f_ClosurePkg_peKey = ""; Loader_dClosureGraph.f_ClosurePkg_peEnv = ""; Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude = true })

# 111 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_basePkgOf = (fun (mc0 : t_ScanMode) (mc1 : Frontend_dPackages_dPkg.t_Root) (mc2 : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> (match mc0 with
  | C_ScanMode_ScanImports -> ((v_findClosurePkg "vuna-base") mc2)
  | C_ScanMode_ScanDigest -> (B_dData_dMaybe.C_Maybe_Just ((v_digestPkgFor mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModName = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmName)

# 129 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModPkg = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmPkg)

# 146 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_builtinClosureMod = (fun (dtb_u_u32 : string) (dtb_u_u35 : t_ScanMode) (dtb_u_u36 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u37 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u38 : string) (dtb_u_u39 : string) -> (let dtb_u_u40 = (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir dtb_u_u37); "/"; ((B_dData_dString.v_join "/") ((B_dData_dString.v_split ".") dtb_u_u38)); ".vuna"]) in (let dtb_u_u41 = (Base_dHash.v_contentAddress dtb_u_u39) in (let dtb_u_u42 = (v_textHash dtb_u_u39) in (match dtb_u_u35 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u44 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u36).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u36).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u36).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u38; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u40; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u41; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u42; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in (Obj.repr ((fun (dtb_u_u45 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u44))))
  | C_ScanMode_ScanImports -> (Obj.repr ((fun (dtb_u_u50 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u53 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect dtb_u_u32) dtb_u_u40) dtb_u_u39) dtb_u_u50) in (let dtb_u_u54 = (match dtb_u_u53 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u58) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u59) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u59).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u59).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u56 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u36).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u36).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u36).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u38; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u40; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u41; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u42; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u54; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u56))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 146 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_builtinClosureMod_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (name : string) (source : string) _u_ueffTok -> (let dtb_u_u40 = (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; ((B_dData_dString.v_join "/") ((B_dData_dString.v_split ".") name)); ".vuna"]) in (let dtb_u_u41 = (Base_dHash.v_contentAddress source) in (let dtb_u_u42 = (v_textHash source) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u44 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = name; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u40; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u41; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u42; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u44)
  | C_ScanMode_ScanImports -> (let dtb_u_u53 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect nFs) dtb_u_u40) source) _u_ueffTok) in (let dtb_u_u54 = (match dtb_u_u53 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u58) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u59) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u59).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u59).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u56 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = name; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u40; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u41; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u42; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u54; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u56)))
  | _ -> failwith "DT: impossible branch"
)))))

# 134 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let rec v_builtinClosureMods = (fun (dtb_u_u60 : string) (dtb_u_u63 : t_ScanMode) (dtb_u_u64 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u65 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u66 : string B_dData_dList.t_List) (dtb_u_u67 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match dtb_u_u67 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u68, dtb_u_u69) -> (match dtb_u_u68 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u70; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u71 } -> (if ((B_dData_dList.v_memName dtb_u_u70) dtb_u_u66) then ((((((v_builtinClosureMods dtb_u_u60) dtb_u_u63) dtb_u_u64) dtb_u_u65) dtb_u_u66) dtb_u_u69) else (Obj.repr ((fun (dtb_u_u76 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u79 = (((((((v_builtinClosureMod_u_udirect dtb_u_u60) dtb_u_u63) dtb_u_u64) dtb_u_u65) dtb_u_u70) dtb_u_u71) dtb_u_u76) in (let dtb_u_u87 = (((((((v_builtinClosureMods_u_udirect dtb_u_u60) dtb_u_u63) dtb_u_u64) dtb_u_u65) dtb_u_u66) dtb_u_u69) dtb_u_u76) in (let dtb_u_u89 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u79, dtb_u_u87)) in dtb_u_u89)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u92 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u93 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u92))))
  | _ -> failwith "DT: impossible branch"
))
# 134 "Vuna/Compiler/Driver/Compile/Scan.vuna"
and v_builtinClosureMods_u_udirect = (fun (nFs : string) (mc0 : t_ScanMode) (mc1 : Loader_dClosureGraph.t_ClosurePkg) (mc2 : Frontend_dPackages_dPkg.t_Root) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) _u_ueffTok -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u68, dtb_u_u69) -> (match dtb_u_u68 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u70; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u71 } -> (if ((B_dData_dList.v_memName dtb_u_u70) mc3) then (((((((v_builtinClosureMods_u_udirect nFs) mc0) mc1) mc2) mc3) dtb_u_u69) _u_ueffTok) else (let dtb_u_u79 = (((((((v_builtinClosureMod_u_udirect nFs) mc0) mc1) mc2) dtb_u_u70) dtb_u_u71) _u_ueffTok) in (let dtb_u_u87 = (((((((v_builtinClosureMods_u_udirect nFs) mc0) mc1) mc2) mc3) dtb_u_u69) _u_ueffTok) in (let dtb_u_u89 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u79, dtb_u_u87)) in dtb_u_u89))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u92 = B_dData_dList.C_List_Nil in dtb_u_u92)
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_appendBuiltinClosureMods = (fun (dtb_u_u94 : string) (dtb_u_u97 : t_ScanMode) (dtb_u_u98 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u99 : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) (dtb_u_u100 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match (v_baseRootOf dtb_u_u98) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u102 = dtb_u_u100 in (Obj.repr ((fun (dtb_u_u103 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u102))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u104) -> (match (((v_basePkgOf dtb_u_u97) dtb_u_u104) dtb_u_u99) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u106 = dtb_u_u100 in (Obj.repr ((fun (dtb_u_u107 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u106))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u108) -> (let dtb_u_u109 = ((B_dData_dList.v_map v_closureModName) ((B_dData_dList.v_filter (fun (dtb_u_u121 : Loader_dClosureGraph.t_ClosureMod) -> ((v_closureModPkg dtb_u_u121) = "vuna-base"))) dtb_u_u100)) in (Obj.repr ((fun (dtb_u_u114 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u117 = (((((((v_builtinClosureMods_u_udirect dtb_u_u94) dtb_u_u97) dtb_u_u108) dtb_u_u104) dtb_u_u109) Builtin.v_builtinModuleSources) dtb_u_u114) in (let dtb_u_u119 = ((B_dData_dList.v_append dtb_u_u100) dtb_u_u117) in dtb_u_u119))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_appendBuiltinClosureMods_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (v_baseRootOf roots) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u102 = mods in dtb_u_u102)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u104) -> (match (((v_basePkgOf mode) dtb_u_u104) pkgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u106 = mods in dtb_u_u106)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u108) -> (let dtb_u_u109 = ((B_dData_dList.v_map v_closureModName) ((B_dData_dList.v_filter (fun (dtb_u_u121 : Loader_dClosureGraph.t_ClosureMod) -> ((v_closureModPkg dtb_u_u121) = "vuna-base"))) mods)) in (let dtb_u_u117 = (((((((v_builtinClosureMods_u_udirect nFs) mode) dtb_u_u108) dtb_u_u104) dtb_u_u109) Builtin.v_builtinModuleSources) _u_ueffTok) in (let dtb_u_u119 = ((B_dData_dList.v_append mods) dtb_u_u117) in dtb_u_u119)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanModEff = (fun (dtb_u_u122 : string) (dtb_u_u125 : t_ScanMode) (dtb_u_u126 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u127 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u128 : string) -> (Obj.repr ((fun (dtb_u_u133 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u136 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u122) dtb_u_u128) dtb_u_u133) in (let dtb_u_u137 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir dtb_u_u127)) dtb_u_u128) in (let dtb_u_u138 = (Base_dHash.v_contentAddress dtb_u_u136) in (let dtb_u_u139 = (v_textHash dtb_u_u136) in (match dtb_u_u125 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u141 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u126).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u126).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u126).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u137; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u128; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u138; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u139; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u141)
  | C_ScanMode_ScanImports -> (let dtb_u_u150 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect dtb_u_u122) dtb_u_u128) dtb_u_u136) dtb_u_u133) in (let dtb_u_u151 = (match dtb_u_u150 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u155) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u156) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u156).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u156).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u153 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u126).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u126).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u126).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u137; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u128; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u138; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u139; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u151; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u153)))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 164 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanModEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (p : string) _u_ueffTok -> (let dtb_u_u136 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) p) _u_ueffTok) in (let dtb_u_u137 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir root)) p) in (let dtb_u_u138 = (Base_dHash.v_contentAddress dtb_u_u136) in (let dtb_u_u139 = (v_textHash dtb_u_u136) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u141 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u137; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u138; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u139; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u141)
  | C_ScanMode_ScanImports -> (let dtb_u_u150 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect nFs) p) dtb_u_u136) _u_ueffTok) in (let dtb_u_u151 = (match dtb_u_u150 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u155) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u156) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u156).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u156).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u153 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u137; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u138; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u139; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u151; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u153)))
  | _ -> failwith "DT: impossible branch"
))))))

# 118 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootEff = (fun (dtb_u_u157 : string) (dtb_u_u160 : t_ScanMode) (dtb_u_u161 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u162 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u163 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u168 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u171 = (((v_collectVunaMeta_u_udirect dtb_u_u157) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u162)) dtb_u_u168) in (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u172 : string) -> (((((v_scanModEff dtb_u_u157) dtb_u_u160) dtb_u_u161) dtb_u_u162) dtb_u_u172))) dtb_u_u171) dtb_u_u168))))))

# 118 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (_uacc : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u171 = (((v_collectVunaMeta_u_udirect nFs) (Frontend_dPackages_dPkg.v_rootDir root)) _u_ueffTok) in (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u172 : string) -> (((((v_scanModEff nFs) mode) pe) root) dtb_u_u172))) dtb_u_u171) _u_ueffTok)))

# 74 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootsEff = (fun (dtb_u_u173 : string) (dtb_u_u176 : t_ScanMode) (dtb_u_u177 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u178 : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u183 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u191 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u186 : Frontend_dPackages_dPkg.t_Root) -> (match dtb_u_u176 with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff dtb_u_u173) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u186)) dtb_u_u186) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u186)) dtb_u_u178) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u188 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u189 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u188)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u190) -> (Obj.magic (((((v_scanRootEff dtb_u_u173) C_ScanMode_ScanImports) dtb_u_u190) dtb_u_u186) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) dtb_u_u177) dtb_u_u183) in ((((((v_appendBuiltinClosureMods_u_udirect dtb_u_u173) dtb_u_u176) dtb_u_u177) dtb_u_u178) ((B_dData_dList.v_concatMap (fun (dtb_u_u192 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u192))) dtb_u_u191)) dtb_u_u183))))))

# 74 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootsEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u191 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u186 : Frontend_dPackages_dPkg.t_Root) -> (match mode with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u186)) dtb_u_u186) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u186)) pkgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u188 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u189 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u188)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u190) -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanImports) dtb_u_u190) dtb_u_u186) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) roots) _u_ueffTok) in ((((((v_appendBuiltinClosureMods_u_udirect nFs) mode) roots) pkgs) ((B_dData_dList.v_concatMap (fun (dtb_u_u192 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u192))) dtb_u_u191)) _u_ueffTok)))

# 185 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModsEff = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs))

# 185 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModsEff_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (((((v_scanRootsEff_u_udirect nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs) _u_ueffTok))
