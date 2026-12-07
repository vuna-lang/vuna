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

# 121 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let rec v_countModName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> ((if (dtb__4 = mc0) then 1 else 0) + ((v_countModName mc0) dtb__5))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let rec v_baseRootOf = (fun (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__6) = "vuna-base") then (B_dData_dMaybe.C_Maybe_Just (dtb__6)) else (v_baseRootOf dtb__7))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_digestPkgFor = (fun (r : Frontend_dPackages_dPkg.t_Root) -> { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName r); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir r); Loader_dClosureGraph.f_ClosurePkg_peKey = ""; Loader_dClosureGraph.f_ClosurePkg_peEnv = ""; Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude = true })

# 131 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_basePkgOf = (fun (mc0 : t_ScanMode) (mc1 : Frontend_dPackages_dPkg.t_Root) (mc2 : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> (match mc0 with
  | C_ScanMode_ScanImports -> ((v_findClosurePkg "vuna-base") mc2)
  | C_ScanMode_ScanDigest -> (B_dData_dMaybe.C_Maybe_Just ((v_digestPkgFor mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModName = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmName)

# 114 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_builtinDupNames = (fun (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (let names = ((B_dData_dList.v_map v_closureModName) mods) in ((B_dData_dList.v_filter (fun (n : string) -> (((v_countModName n) names) > 1))) Builtin.v_builtinModuleNames)))

# 149 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModPkg = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmPkg)

# 166 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_builtinClosureMod = (fun (dtb_u_u39 : string) (dtb_u_u42 : t_ScanMode) (dtb_u_u43 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u44 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u45 : string) (dtb_u_u46 : string) -> (let dtb_u_u47 = (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir dtb_u_u44); "/"; ((B_dData_dString.v_join "/") ((B_dData_dString.v_split ".") dtb_u_u45)); ".vuna"]) in (let dtb_u_u48 = (Base_dHash.v_contentAddress dtb_u_u46) in (let dtb_u_u49 = (v_textHash dtb_u_u46) in (match dtb_u_u42 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u51 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u43).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u43).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u43).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u45; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u47; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u48; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u49; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in (Obj.repr ((fun (dtb_u_u52 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u51))))
  | C_ScanMode_ScanImports -> (Obj.repr ((fun (dtb_u_u57 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u60 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect dtb_u_u39) dtb_u_u47) dtb_u_u46) dtb_u_u57) in (let dtb_u_u61 = (match dtb_u_u60 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u65) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u66) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u66).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u66).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u63 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u43).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u43).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u43).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u45; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u47; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u48; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u49; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u61; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u63))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 166 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_builtinClosureMod_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (name : string) (source : string) _u_ueffTok -> (let dtb_u_u47 = (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; ((B_dData_dString.v_join "/") ((B_dData_dString.v_split ".") name)); ".vuna"]) in (let dtb_u_u48 = (Base_dHash.v_contentAddress source) in (let dtb_u_u49 = (v_textHash source) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u51 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = name; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u47; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u48; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u49; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u51)
  | C_ScanMode_ScanImports -> (let dtb_u_u60 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect nFs) dtb_u_u47) source) _u_ueffTok) in (let dtb_u_u61 = (match dtb_u_u60 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u65) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u66) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u66).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u66).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u63 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = name; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u47; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u48; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u49; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u61; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u63)))
  | _ -> failwith "DT: impossible branch"
)))))

# 154 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let rec v_builtinClosureMods = (fun (dtb_u_u67 : string) (dtb_u_u70 : t_ScanMode) (dtb_u_u71 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u72 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u73 : string B_dData_dList.t_List) (dtb_u_u74 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match dtb_u_u74 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u75, dtb_u_u76) -> (match dtb_u_u75 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u77; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u78 } -> (if ((B_dData_dList.v_memName dtb_u_u77) dtb_u_u73) then ((((((v_builtinClosureMods dtb_u_u67) dtb_u_u70) dtb_u_u71) dtb_u_u72) dtb_u_u73) dtb_u_u76) else (Obj.repr ((fun (dtb_u_u83 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u86 = (((((((v_builtinClosureMod_u_udirect dtb_u_u67) dtb_u_u70) dtb_u_u71) dtb_u_u72) dtb_u_u77) dtb_u_u78) dtb_u_u83) in (let dtb_u_u94 = (((((((v_builtinClosureMods_u_udirect dtb_u_u67) dtb_u_u70) dtb_u_u71) dtb_u_u72) dtb_u_u73) dtb_u_u76) dtb_u_u83) in (let dtb_u_u96 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u86, dtb_u_u94)) in dtb_u_u96)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u99 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u100 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u99))))
  | _ -> failwith "DT: impossible branch"
))
# 154 "Vuna/Compiler/Driver/Compile/Scan.vuna"
and v_builtinClosureMods_u_udirect = (fun (nFs : string) (mc0 : t_ScanMode) (mc1 : Loader_dClosureGraph.t_ClosurePkg) (mc2 : Frontend_dPackages_dPkg.t_Root) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) _u_ueffTok -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u75, dtb_u_u76) -> (match dtb_u_u75 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u77; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u78 } -> (if ((B_dData_dList.v_memName dtb_u_u77) mc3) then (((((((v_builtinClosureMods_u_udirect nFs) mc0) mc1) mc2) mc3) dtb_u_u76) _u_ueffTok) else (let dtb_u_u86 = (((((((v_builtinClosureMod_u_udirect nFs) mc0) mc1) mc2) dtb_u_u77) dtb_u_u78) _u_ueffTok) in (let dtb_u_u94 = (((((((v_builtinClosureMods_u_udirect nFs) mc0) mc1) mc2) mc3) dtb_u_u76) _u_ueffTok) in (let dtb_u_u96 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u86, dtb_u_u94)) in dtb_u_u96))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u99 = B_dData_dList.C_List_Nil in dtb_u_u99)
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_appendBuiltinClosureMods = (fun (dtb_u_u101 : string) (dtb_u_u104 : t_ScanMode) (dtb_u_u105 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u106 : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) (dtb_u_u107 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match (v_baseRootOf dtb_u_u105) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u109 = dtb_u_u107 in (Obj.repr ((fun (dtb_u_u110 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u109))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u111) -> (match (((v_basePkgOf dtb_u_u104) dtb_u_u111) dtb_u_u106) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u113 = dtb_u_u107 in (Obj.repr ((fun (dtb_u_u114 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u113))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u115) -> (let dtb_u_u116 = ((B_dData_dList.v_map v_closureModName) ((B_dData_dList.v_filter (fun (dtb_u_u131 : Loader_dClosureGraph.t_ClosureMod) -> ((v_closureModPkg dtb_u_u131) = "vuna-base"))) dtb_u_u107)) in (Obj.repr ((fun (dtb_u_u121 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u124 = (((((((v_builtinClosureMods_u_udirect dtb_u_u101) dtb_u_u104) dtb_u_u115) dtb_u_u111) dtb_u_u116) Builtin.v_builtinModuleSources) dtb_u_u121) in (let dtb_u_u125 = ((B_dData_dList.v_append dtb_u_u107) dtb_u_u124) in (let dtb_u_u126 = (v_builtinDupNames dtb_u_u125) in (let dtb_u_u127 = (if ((B_dData_dList.v_length dtb_u_u126) > 0) then (if ((dtp_log_on 1) "Vuna.Compiler.Driver.Compile.Scan") then (((dtp_log_emit 1) "Vuna.Compiler.Driver.Compile.Scan") ("closure-builtin-dup=" ^ ((B_dData_dString.v_join ",") dtb_u_u126))) else 0) else 0) in (let dtb_u_u129 = dtb_u_u125 in dtb_u_u129)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_appendBuiltinClosureMods_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (v_baseRootOf roots) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u109 = mods in dtb_u_u109)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u111) -> (match (((v_basePkgOf mode) dtb_u_u111) pkgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u113 = mods in dtb_u_u113)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u115) -> (let dtb_u_u116 = ((B_dData_dList.v_map v_closureModName) ((B_dData_dList.v_filter (fun (dtb_u_u131 : Loader_dClosureGraph.t_ClosureMod) -> ((v_closureModPkg dtb_u_u131) = "vuna-base"))) mods)) in (let dtb_u_u124 = (((((((v_builtinClosureMods_u_udirect nFs) mode) dtb_u_u115) dtb_u_u111) dtb_u_u116) Builtin.v_builtinModuleSources) _u_ueffTok) in (let dtb_u_u125 = ((B_dData_dList.v_append mods) dtb_u_u124) in (let dtb_u_u126 = (v_builtinDupNames dtb_u_u125) in (let dtb_u_u127 = (if ((B_dData_dList.v_length dtb_u_u126) > 0) then (if ((dtp_log_on 1) "Vuna.Compiler.Driver.Compile.Scan") then (((dtp_log_emit 1) "Vuna.Compiler.Driver.Compile.Scan") ("closure-builtin-dup=" ^ ((B_dData_dString.v_join ",") dtb_u_u126))) else 0) else 0) in (let dtb_u_u129 = dtb_u_u125 in dtb_u_u129))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanModEff = (fun (dtb_u_u132 : string) (dtb_u_u135 : t_ScanMode) (dtb_u_u136 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u137 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u138 : string) -> (Obj.repr ((fun (dtb_u_u143 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u146 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u132) dtb_u_u138) dtb_u_u143) in (let dtb_u_u147 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir dtb_u_u137)) dtb_u_u138) in (let dtb_u_u148 = (Base_dHash.v_contentAddress dtb_u_u146) in (let dtb_u_u149 = (v_textHash dtb_u_u146) in (match dtb_u_u135 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u151 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u136).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u136).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u136).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u147; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u138; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u148; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u149; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u151)
  | C_ScanMode_ScanImports -> (let dtb_u_u160 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect dtb_u_u132) dtb_u_u138) dtb_u_u146) dtb_u_u143) in (let dtb_u_u161 = (match dtb_u_u160 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u165) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u166) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u166).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u166).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u163 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u136).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u136).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u136).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u147; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u138; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u148; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u149; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u161; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u163)))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 184 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanModEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (p : string) _u_ueffTok -> (let dtb_u_u146 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) p) _u_ueffTok) in (let dtb_u_u147 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir root)) p) in (let dtb_u_u148 = (Base_dHash.v_contentAddress dtb_u_u146) in (let dtb_u_u149 = (v_textHash dtb_u_u146) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u151 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u147; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u148; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u149; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u151)
  | C_ScanMode_ScanImports -> (let dtb_u_u160 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect nFs) p) dtb_u_u146) _u_ueffTok) in (let dtb_u_u161 = (match dtb_u_u160 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u165) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u166) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u166).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u166).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u163 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u147; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u148; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u149; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u161; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u163)))
  | _ -> failwith "DT: impossible branch"
))))))

# 138 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootEff = (fun (dtb_u_u167 : string) (dtb_u_u170 : t_ScanMode) (dtb_u_u171 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u172 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u173 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u178 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u181 = (((v_collectVunaMeta_u_udirect dtb_u_u167) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u172)) dtb_u_u178) in (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u182 : string) -> (((((v_scanModEff dtb_u_u167) dtb_u_u170) dtb_u_u171) dtb_u_u172) dtb_u_u182))) dtb_u_u181) dtb_u_u178))))))

# 138 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (_uacc : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u181 = (((v_collectVunaMeta_u_udirect nFs) (Frontend_dPackages_dPkg.v_rootDir root)) _u_ueffTok) in (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u182 : string) -> (((((v_scanModEff nFs) mode) pe) root) dtb_u_u182))) dtb_u_u181) _u_ueffTok)))

# 74 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootsEff = (fun (dtb_u_u183 : string) (dtb_u_u186 : t_ScanMode) (dtb_u_u187 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u188 : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u193 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u201 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u196 : Frontend_dPackages_dPkg.t_Root) -> (match dtb_u_u186 with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff dtb_u_u183) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u196)) dtb_u_u196) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u196)) dtb_u_u188) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u198 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u199 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u198)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u200) -> (Obj.magic (((((v_scanRootEff dtb_u_u183) C_ScanMode_ScanImports) dtb_u_u200) dtb_u_u196) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) dtb_u_u187) dtb_u_u193) in ((((((v_appendBuiltinClosureMods_u_udirect dtb_u_u183) dtb_u_u186) dtb_u_u187) dtb_u_u188) ((B_dData_dList.v_concatMap (fun (dtb_u_u202 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u202))) dtb_u_u201)) dtb_u_u193))))))

# 74 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootsEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u201 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u196 : Frontend_dPackages_dPkg.t_Root) -> (match mode with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u196)) dtb_u_u196) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u196)) pkgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u198 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u199 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u198)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u200) -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanImports) dtb_u_u200) dtb_u_u196) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) roots) _u_ueffTok) in ((((((v_appendBuiltinClosureMods_u_udirect nFs) mode) roots) pkgs) ((B_dData_dList.v_concatMap (fun (dtb_u_u202 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u202))) dtb_u_u201)) _u_ueffTok)))

# 205 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModsEff = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs))

# 205 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModsEff_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (((((v_scanRootsEff_u_udirect nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs) _u_ueffTok))
