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

# 89 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_digestPkgFor = (fun (r : Frontend_dPackages_dPkg.t_Root) -> { Loader_dClosureGraph.f_ClosurePkg_peName = (Frontend_dPackages_dPkg.v_rootName r); Loader_dClosureGraph.f_ClosurePkg_peDir = (Frontend_dPackages_dPkg.v_rootDir r); Loader_dClosureGraph.f_ClosurePkg_peKey = ""; Loader_dClosureGraph.f_ClosurePkg_peEnv = ""; Loader_dClosureGraph.f_ClosurePkg_peImplicitPrelude = true })

# 104 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModName = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmName)

# 120 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_builtinClosureMod = (fun (dtb_u_u25 : string) (dtb_u_u28 : t_ScanMode) (dtb_u_u29 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u30 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u31 : string) (dtb_u_u32 : string) -> (let dtb_u_u33 = (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir dtb_u_u30); "/"; ((B_dData_dString.v_join "/") ((B_dData_dString.v_split ".") dtb_u_u31)); ".vuna"]) in (let dtb_u_u34 = (Base_dHash.v_contentAddress dtb_u_u32) in (let dtb_u_u35 = (v_textHash dtb_u_u32) in (match dtb_u_u28 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u37 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u31; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u33; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u34; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u35; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in (Obj.repr ((fun (dtb_u_u38 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u37))))
  | C_ScanMode_ScanImports -> (Obj.repr ((fun (dtb_u_u43 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u46 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect dtb_u_u25) dtb_u_u33) dtb_u_u32) dtb_u_u43) in (let dtb_u_u47 = (match dtb_u_u46 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u51) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u52) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u52).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u52).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u49 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u29).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u31; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u33; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u34; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u35; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u47; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u49))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 120 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_builtinClosureMod_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (name : string) (source : string) _u_ueffTok -> (let dtb_u_u33 = (String.concat "" [(Frontend_dPackages_dPkg.v_rootDir root); "/"; ((B_dData_dString.v_join "/") ((B_dData_dString.v_split ".") name)); ".vuna"]) in (let dtb_u_u34 = (Base_dHash.v_contentAddress source) in (let dtb_u_u35 = (v_textHash source) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u37 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = name; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u33; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u34; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u35; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u37)
  | C_ScanMode_ScanImports -> (let dtb_u_u46 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect nFs) dtb_u_u33) source) _u_ueffTok) in (let dtb_u_u47 = (match dtb_u_u46 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u51) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u52) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u52).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u52).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u49 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = name; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u33; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u34; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u35; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u47; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u49)))
  | _ -> failwith "DT: impossible branch"
)))))

# 109 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let rec v_builtinClosureMods = (fun (dtb_u_u53 : string) (dtb_u_u56 : t_ScanMode) (dtb_u_u57 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u58 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u59 : string B_dData_dList.t_List) (dtb_u_u60 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match dtb_u_u60 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u61, dtb_u_u62) -> (match dtb_u_u61 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u63; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u64 } -> (if ((B_dData_dList.v_memName dtb_u_u63) dtb_u_u59) then ((((((v_builtinClosureMods dtb_u_u53) dtb_u_u56) dtb_u_u57) dtb_u_u58) dtb_u_u59) dtb_u_u62) else (Obj.repr ((fun (dtb_u_u69 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u72 = (((((((v_builtinClosureMod_u_udirect dtb_u_u53) dtb_u_u56) dtb_u_u57) dtb_u_u58) dtb_u_u63) dtb_u_u64) dtb_u_u69) in (let dtb_u_u80 = (((((((v_builtinClosureMods_u_udirect dtb_u_u53) dtb_u_u56) dtb_u_u57) dtb_u_u58) dtb_u_u59) dtb_u_u62) dtb_u_u69) in (let dtb_u_u82 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u72, dtb_u_u80)) in dtb_u_u82)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u85 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u86 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u85))))
  | _ -> failwith "DT: impossible branch"
))
# 109 "Vuna/Compiler/Driver/Compile/Scan.vuna"
and v_builtinClosureMods_u_udirect = (fun (nFs : string) (mc0 : t_ScanMode) (mc1 : Loader_dClosureGraph.t_ClosurePkg) (mc2 : Frontend_dPackages_dPkg.t_Root) (mc3 : string B_dData_dList.t_List) (mc4 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) _u_ueffTok -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u61, dtb_u_u62) -> (match dtb_u_u61 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u63; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u64 } -> (if ((B_dData_dList.v_memName dtb_u_u63) mc3) then (((((((v_builtinClosureMods_u_udirect nFs) mc0) mc1) mc2) mc3) dtb_u_u62) _u_ueffTok) else (let dtb_u_u72 = (((((((v_builtinClosureMod_u_udirect nFs) mc0) mc1) mc2) dtb_u_u63) dtb_u_u64) _u_ueffTok) in (let dtb_u_u80 = (((((((v_builtinClosureMods_u_udirect nFs) mc0) mc1) mc2) mc3) dtb_u_u62) _u_ueffTok) in (let dtb_u_u82 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u72, dtb_u_u80)) in dtb_u_u82))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u85 = B_dData_dList.C_List_Nil in dtb_u_u85)
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanModEff = (fun (dtb_u_u87 : string) (dtb_u_u90 : t_ScanMode) (dtb_u_u91 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u92 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u93 : string) -> (Obj.repr ((fun (dtb_u_u98 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u101 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u87) dtb_u_u93) dtb_u_u98) in (let dtb_u_u102 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir dtb_u_u92)) dtb_u_u93) in (let dtb_u_u103 = (Base_dHash.v_contentAddress dtb_u_u101) in (let dtb_u_u104 = (v_textHash dtb_u_u101) in (match dtb_u_u90 with
  | C_ScanMode_ScanDigest -> (let dtb_u_u106 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u91).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u91).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u91).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u102; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u93; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u103; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u104; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u106)
  | C_ScanMode_ScanImports -> (let dtb_u_u115 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect dtb_u_u87) dtb_u_u93) dtb_u_u101) dtb_u_u98) in (let dtb_u_u116 = (match dtb_u_u115 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u120) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u121) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u121).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u121).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u118 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (dtb_u_u91).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (dtb_u_u91).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (dtb_u_u91).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u102; Loader_dClosureGraph.f_ClosureMod_cmPath = dtb_u_u93; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u103; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u104; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u116; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u118)))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 138 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanModEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (p : string) _u_ueffTok -> (let dtb_u_u101 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) p) _u_ueffTok) in (let dtb_u_u102 = ((v_moduleNameOfPath (Frontend_dPackages_dPkg.v_rootDir root)) p) in (let dtb_u_u103 = (Base_dHash.v_contentAddress dtb_u_u101) in (let dtb_u_u104 = (v_textHash dtb_u_u101) in (match mode with
  | C_ScanMode_ScanDigest -> (let dtb_u_u106 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u102; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u103; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u104; Loader_dClosureGraph.f_ClosureMod_cmImports = B_dData_dList.C_List_Nil; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u106)
  | C_ScanMode_ScanImports -> (let dtb_u_u115 = ((((Loader_dLoad.v_parseHeaderWithPath_u_udirect nFs) p) dtb_u_u101) _u_ueffTok) in (let dtb_u_u116 = (match dtb_u_u115 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u120) -> (Obj.magic B_dData_dList.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u121) -> ((Loader_dContentAddress.v_importNamesOfHeader (dtb_u_u121).Frontend_dParser.f_SourceHeader_shImports) (dtb_u_u121).Frontend_dParser.f_SourceHeader_shReexports)
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u118 = { Loader_dClosureGraph.f_ClosureMod_cmPkg = (pe).Loader_dClosureGraph.f_ClosurePkg_peName; Loader_dClosureGraph.f_ClosureMod_cmPkgKey = (pe).Loader_dClosureGraph.f_ClosurePkg_peKey; Loader_dClosureGraph.f_ClosureMod_cmPkgEnv = (pe).Loader_dClosureGraph.f_ClosurePkg_peEnv; Loader_dClosureGraph.f_ClosureMod_cmName = dtb_u_u102; Loader_dClosureGraph.f_ClosureMod_cmPath = p; Loader_dClosureGraph.f_ClosureMod_cmSrc = dtb_u_u103; Loader_dClosureGraph.f_ClosureMod_cmKey = dtb_u_u104; Loader_dClosureGraph.f_ClosureMod_cmImports = dtb_u_u116; Loader_dClosureGraph.f_ClosureMod_cmAddr = "" } in dtb_u_u118)))
  | _ -> failwith "DT: impossible branch"
))))))

# 92 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootEff = (fun (dtb_u_u122 : string) (dtb_u_u125 : t_ScanMode) (dtb_u_u126 : Loader_dClosureGraph.t_ClosurePkg) (dtb_u_u127 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u128 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u133 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u136 = (((v_collectVunaMeta_u_udirect dtb_u_u122) (Frontend_dPackages_dPkg.v_rootDir dtb_u_u127)) dtb_u_u133) in (let dtb_u_u145 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u144 : string) -> (((((v_scanModEff dtb_u_u122) dtb_u_u125) dtb_u_u126) dtb_u_u127) dtb_u_u144))) dtb_u_u136) dtb_u_u133) in (if ((dtb_u_u126).Loader_dClosureGraph.f_ClosurePkg_peName = "vuna-base") then (let dtb_u_u153 = (((((((v_builtinClosureMods_u_udirect dtb_u_u122) dtb_u_u125) dtb_u_u126) dtb_u_u127) ((B_dData_dList.v_map v_closureModName) dtb_u_u145)) Builtin.v_builtinModuleSources) dtb_u_u133) in (let dtb_u_u155 = ((B_dData_dList.v_append dtb_u_u145) dtb_u_u153) in dtb_u_u155)) else (let dtb_u_u158 = dtb_u_u145 in dtb_u_u158))))))))

# 92 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (pe : Loader_dClosureGraph.t_ClosurePkg) (root : Frontend_dPackages_dPkg.t_Root) (_uacc : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u136 = (((v_collectVunaMeta_u_udirect nFs) (Frontend_dPackages_dPkg.v_rootDir root)) _u_ueffTok) in (let dtb_u_u145 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u144 : string) -> (((((v_scanModEff nFs) mode) pe) root) dtb_u_u144))) dtb_u_u136) _u_ueffTok) in (if ((pe).Loader_dClosureGraph.f_ClosurePkg_peName = "vuna-base") then (let dtb_u_u153 = (((((((v_builtinClosureMods_u_udirect nFs) mode) pe) root) ((B_dData_dList.v_map v_closureModName) dtb_u_u145)) Builtin.v_builtinModuleSources) _u_ueffTok) in (let dtb_u_u155 = ((B_dData_dList.v_append dtb_u_u145) dtb_u_u153) in dtb_u_u155)) else (let dtb_u_u158 = dtb_u_u145 in dtb_u_u158)))))

# 74 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootsEff = (fun (dtb_u_u160 : string) (dtb_u_u163 : t_ScanMode) (dtb_u_u164 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u165 : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u170 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u178 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u173 : Frontend_dPackages_dPkg.t_Root) -> (match dtb_u_u163 with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff dtb_u_u160) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u173)) dtb_u_u173) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u173)) dtb_u_u165) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u175 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u176 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u175)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u177) -> (Obj.magic (((((v_scanRootEff dtb_u_u160) C_ScanMode_ScanImports) dtb_u_u177) dtb_u_u173) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) dtb_u_u164) dtb_u_u170) in (let dtb_u_u180 = ((B_dData_dList.v_concatMap (fun (dtb_u_u182 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u182))) dtb_u_u178) in dtb_u_u180))))))

# 74 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_scanRootsEff_u_udirect = (fun (nFs : string) (mode : t_ScanMode) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u178 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u173 : Frontend_dPackages_dPkg.t_Root) -> (match mode with
  | C_ScanMode_ScanDigest -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanDigest) (v_digestPkgFor dtb_u_u173)) dtb_u_u173) B_dData_dList.C_List_Nil))
  | C_ScanMode_ScanImports -> (Obj.magic (match ((v_findClosurePkg (Frontend_dPackages_dPkg.v_rootName dtb_u_u173)) pkgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u175 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u176 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u175)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u177) -> (Obj.magic (((((v_scanRootEff nFs) C_ScanMode_ScanImports) dtb_u_u177) dtb_u_u173) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))) roots) _u_ueffTok) in (let dtb_u_u180 = ((B_dData_dList.v_concatMap (fun (dtb_u_u182 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.magic dtb_u_u182))) dtb_u_u178) in dtb_u_u180)))

# 159 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModsEff = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) -> ((((v_scanRootsEff nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs))

# 159 "Vuna/Compiler/Driver/Compile/Scan.vuna"
let v_closureModsEff_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (pkgs : Loader_dClosureGraph.t_ClosurePkg B_dData_dList.t_List) _u_ueffTok -> (((((v_scanRootsEff_u_udirect nFs) C_ScanMode_ScanImports) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)) pkgs) _u_ueffTok))
