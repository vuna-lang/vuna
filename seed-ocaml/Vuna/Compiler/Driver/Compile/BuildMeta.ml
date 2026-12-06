open Vuna_runtime
# 40 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_metaSchema = 2

# 43 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_metaFileName = "build-meta.json"

# 57 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_closurePairOf = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (m).Loader_dClosureGraph.f_ClosureMod_cmKey })

# 50 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_rootSources = (fun (dtb_u_u2 : string) (dtb_u_u5 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u10 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u13 = (((((Driver_dCompile_dScan.v_scanRootsEff_u_udirect dtb_u_u2) Driver_dCompile_dScan.C_ScanMode_ScanDigest) (B_dData_dList.C_List__x58__x58_ (dtb_u_u5, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) dtb_u_u10) in (let dtb_u_u14 = ((B_dData_dList.v_map v_closurePairOf) dtb_u_u13) in (let dtb_u_u16 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u18 : (string, int) B_dData_dTuple.t_Tuple2) (dtb_u_u19 : (string, int) B_dData_dTuple.t_Tuple2) -> (((B_dClass_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u771918f7a616b309_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u18))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u19))))) dtb_u_u14) in dtb_u_u16)))))))

# 50 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_rootSources_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u13 = (((((Driver_dCompile_dScan.v_scanRootsEff_u_udirect nFs) Driver_dCompile_dScan.C_ScanMode_ScanDigest) (B_dData_dList.C_List__x58__x58_ (root, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u14 = ((B_dData_dList.v_map v_closurePairOf) dtb_u_u13) in (let dtb_u_u16 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u18 : (string, int) B_dData_dTuple.t_Tuple2) (dtb_u_u19 : (string, int) B_dData_dTuple.t_Tuple2) -> (((B_dClass_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u771918f7a616b309_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u18))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u19))))) dtb_u_u14) in dtb_u_u16))))

# 77 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_closureDomain = "vuna-source-closure 1"

# 72 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_closureKeyOf = (fun (sources : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dHash.v_contentKey ((Base_dEncoding.v_encTop ((Base_dEncoding.v_encPair Base_dEncoding.v_encStr) (Base_dEncoding.v_encList ((Base_dEncoding.v_encPair Base_dEncoding.v_encStr) Base_dEncoding.v_encInt)))) { B_dData_dTuple.f_Tuple2_t2_u0 = v_closureDomain; B_dData_dTuple.f_Tuple2_t2_u1 = sources })))

# 60 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_rootHash = (fun (dtb_u_u21 : string) (dtb_u_u24 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u29 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u32 = (((v_rootSources_u_udirect dtb_u_u21) dtb_u_u24) dtb_u_u29) in (let dtb_u_u34 = (v_closureKeyOf dtb_u_u32) in dtb_u_u34))))))

# 60 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_rootHash_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u32 = (((v_rootSources_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u34 = (v_closureKeyOf dtb_u_u32) in dtb_u_u34)))

# 81 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_entrySource = (fun (dtb_u_u36 : string) (dtb_u_u39 : string) -> (Obj.repr ((fun (dtb_u_u44 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u47 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u36) dtb_u_u39) dtb_u_u44) in (let dtb_u_u49 = { B_dData_dTuple.f_Tuple2_t2_u0 = "<entry>"; B_dData_dTuple.f_Tuple2_t2_u1 = (Driver_dCompile_dScan.v_textHash dtb_u_u47) } in dtb_u_u49))))))

# 81 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_entrySource_u_udirect = (fun (nFs : string) (entry : string) _u_ueffTok -> (let dtb_u_u47 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u49 = { B_dData_dTuple.f_Tuple2_t2_u0 = "<entry>"; B_dData_dTuple.f_Tuple2_t2_u1 = (Driver_dCompile_dScan.v_textHash dtb_u_u47) } in dtb_u_u49)))

# 88 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_ownRootsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> ((B_dData_dList.v_filter (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((Frontend_dPackages_dPkg.v_rootName r) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))) (Frontend_dPackages_dPkg.v_contextScanRoots ctx)))

# 91 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_contextSources = (fun (dtb_u_u53 : string) (dtb_u_u56 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u57 : string) -> (Obj.repr ((fun (dtb_u_u62 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u65 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources dtb_u_u53)) (v_ownRootsOf dtb_u_u56)) dtb_u_u62) in (let dtb_u_u73 = (((v_entrySource_u_udirect dtb_u_u53) dtb_u_u57) dtb_u_u62) in (let dtb_u_u75 = ((B_dData_dList.v_append dtb_u_u65) (B_dData_dList.C_List__x58__x58_ (dtb_u_u73, B_dData_dList.C_List_Nil))) in dtb_u_u75)))))))

# 91 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_contextSources_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u65 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources nFs)) (v_ownRootsOf ctx)) _u_ueffTok) in (let dtb_u_u73 = (((v_entrySource_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u75 = ((B_dData_dList.v_append dtb_u_u65) (B_dData_dList.C_List__x58__x58_ (dtb_u_u73, B_dData_dList.C_List_Nil))) in dtb_u_u75))))

# 99 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_dependencyHashes = (fun (dtb_u_u77 : string) (dtb_u_u80 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u80) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u82 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u83 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u82))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u84, dtb_u_u85) -> (Obj.repr ((fun (dtb_u_u90 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u105 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u93 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u98 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u101 = (((v_rootHash_u_udirect dtb_u_u77) dtb_u_u93) dtb_u_u98) in (let dtb_u_u103 = { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dPackages_dPkg.v_rootName dtb_u_u93); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u101 } in dtb_u_u103))))))) dtb_u_u85) dtb_u_u90) in (let dtb_u_u107 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u109 : (string, int) B_dData_dTuple.t_Tuple2) (dtb_u_u110 : (string, int) B_dData_dTuple.t_Tuple2) -> (((B_dClass_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u771918f7a616b309_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u109))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u110))))) dtb_u_u105) in dtb_u_u107)))))
  | _ -> failwith "DT: impossible branch"
))

# 99 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_dependencyHashes_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextAllRoots ctx) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u82 = B_dData_dList.C_List_Nil in dtb_u_u82)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u84, dtb_u_u85) -> (let dtb_u_u105 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u93 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u98 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u101 = (((v_rootHash_u_udirect nFs) dtb_u_u93) dtb_u_u98) in (let dtb_u_u103 = { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dPackages_dPkg.v_rootName dtb_u_u93); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u101 } in dtb_u_u103))))))) dtb_u_u85) _u_ueffTok) in (let dtb_u_u107 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u109 : (string, int) B_dData_dTuple.t_Tuple2) (dtb_u_u110 : (string, int) B_dData_dTuple.t_Tuple2) -> (((B_dClass_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u771918f7a616b309_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u109))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u110))))) dtb_u_u105) in dtb_u_u107))
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_compilerClosureModule = "Vuna.Compiler.Loader.CompilerId"

# 144 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_manifestIdentityOf = (fun (dtb_u_u111 : string) (dtb_u_u114 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u115 : int) -> (let dtb_u_u116 = ((Frontend_dPackages_dPkg.v_rootDir dtb_u_u114) ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u121 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u124 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u111) dtb_u_u116) dtb_u_u121) in (let dtb_u_u130 = Obj.obj ((if dtb_u_u124 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u111) dtb_u_u116) else (let dtb_u_u133 = "" in (Obj.repr ((fun (dtb_u_u134 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u133)))))) in (let dtb_u_u135 = (dtb_u_u130 dtb_u_u121) in (let dtb_u_u137 = { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dPackages_dPkg.v_rootName dtb_u_u114); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" ["manifest:"; (string_of_int (Driver_dCompile_dScan.v_textHash dtb_u_u135)); ":"; (string_of_int dtb_u_u115)]) } in dtb_u_u137)))))))))

# 144 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_manifestIdentityOf_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) (h : int) _u_ueffTok -> (let dtb_u_u116 = ((Frontend_dPackages_dPkg.v_rootDir root) ^ "/vuna.toml") in (let dtb_u_u124 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u116) _u_ueffTok) in (let dtb_u_u130 = Obj.obj ((if dtb_u_u124 then ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u116) else (let dtb_u_u133 = "" in (Obj.repr ((fun (dtb_u_u134 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u133)))))) in (let dtb_u_u135 = (dtb_u_u130 _u_ueffTok) in (let dtb_u_u137 = { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dPackages_dPkg.v_rootName root); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" ["manifest:"; (string_of_int (Driver_dCompile_dScan.v_textHash dtb_u_u135)); ":"; (string_of_int h)]) } in dtb_u_u137))))))

# 155 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_depRootIdentityEff = (fun (dtb_u_u139 : string) (dtb_u_u140 : string) (dtb_u_u141 : string) (dtb_u_u146 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u151 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u154 = (((v_rootHash_u_udirect dtb_u_u139) dtb_u_u146) dtb_u_u151) in (let dtb_u_u155 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.BuildMeta") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.BuildMeta") (String.concat "" ["dep-identity="; (Frontend_dPackages_dPkg.v_rootName dtb_u_u146); " verdict=manifest src="; (string_of_int dtb_u_u154)])) else 0) in ((((v_manifestIdentityOf_u_udirect dtb_u_u139) dtb_u_u146) dtb_u_u154) dtb_u_u151)))))))

# 155 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_depRootIdentityEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u154 = (((v_rootHash_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u155 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.BuildMeta") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.BuildMeta") (String.concat "" ["dep-identity="; (Frontend_dPackages_dPkg.v_rootName root); " verdict=manifest src="; (string_of_int dtb_u_u154)])) else 0) in ((((v_manifestIdentityOf_u_udirect nFs) root) dtb_u_u154) _u_ueffTok))))

# 163 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_depIdentitiesEff = (fun (dtb_u_u156 : string) (dtb_u_u157 : string) (dtb_u_u158 : string) (dtb_u_u163 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u163) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u165 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u166 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u165))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u167, dtb_u_u168) -> ((Base_dWalk.v_mapEff (((v_depRootIdentityEff dtb_u_u156) dtb_u_u157) dtb_u_u158)) dtb_u_u168)
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_depIdentitiesEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextAllRoots ctx) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u165 = B_dData_dList.C_List_Nil in dtb_u_u165)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u167, dtb_u_u168) -> (((Base_dWalk.v_mapEff_u_udirect (((v_depRootIdentityEff nFs) nEnv) nProcess)) dtb_u_u168) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_pairText = (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" [(B_dData_dTuple_dOps.v_firstOf p); "="; (B_dData_dTuple_dOps.v_secondOf p)]))

# 169 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_depIdentitiesHash = (fun (pairs : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Loader_dContentAddress.v_addrOf (B_dData_dList.C_List__x58__x58_ ("dep-identities", ((B_dData_dList.v_map v_pairText) pairs)))))

# 124 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_buildIdForEff = (fun (dtb_u_u171 : string) (dtb_u_u172 : string) (dtb_u_u173 : string) (dtb_u_u178 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u183 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u186 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources dtb_u_u171)) (v_ownRootsOf dtb_u_u178)) dtb_u_u183) in (if ((B_dData_dList.v_memName v_compilerClosureModule) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u186)) then (let dtb_u_u194 = (((((v_depIdentitiesEff_u_udirect dtb_u_u171) dtb_u_u172) dtb_u_u173) dtb_u_u178) dtb_u_u183) in (let dtb_u_u196 = ((Loader_dCompilerId.v_compilerIdOf dtb_u_u186) (v_depIdentitiesHash dtb_u_u194)) in dtb_u_u196)) else (((Loader_dCompilerId.v_compilerTagEff_u_udirect dtb_u_u171) dtb_u_u172) dtb_u_u183)))))))

# 124 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_buildIdForEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u186 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources nFs)) (v_ownRootsOf ctx)) _u_ueffTok) in (if ((B_dData_dList.v_memName v_compilerClosureModule) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u186)) then (let dtb_u_u194 = (((((v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u196 = ((Loader_dCompilerId.v_compilerIdOf dtb_u_u186) (v_depIdentitiesHash dtb_u_u194)) in dtb_u_u196)) else (((Loader_dCompilerId.v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok))))

# 176 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_metaPairText = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__28; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__29 } -> (String.concat "" ["{\"name\":\""; dtb__28; "\",\"hash\":"; (string_of_int dtb__29); "}"])
  | _ -> failwith "DT: impossible branch"
))

# 179 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let rec v_joinJsonList = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (match dtb__31 with
  | B_dData_dList.C_List_Nil -> dtb__30
  | _ -> (String.concat "" [dtb__30; ","; (v_joinJsonList dtb__31)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_buildMetaText = (fun (dtb_u_u204 : string) (dtb_u_u205 : string) (dtb_u_u209 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u210 : string) (dtb_u_u211 : bool) -> (Obj.repr ((fun (dtb_u_u216 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u219 = ((((v_contextSources_u_udirect dtb_u_u204) dtb_u_u209) dtb_u_u210) dtb_u_u216) in (let dtb_u_u227 = (((v_dependencyHashes_u_udirect dtb_u_u204) dtb_u_u209) dtb_u_u216) in (let dtb_u_u235 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect dtb_u_u204) dtb_u_u205) dtb_u_u216) in (let dtb_u_u236 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u209).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u237 = (Base_dLoc.v_baseName dtb_u_u210) in (let dtb_u_u238 = (if dtb_u_u211 then "true" else "false") in (let dtb_u_u240 = (String.concat "" ["{\"schema\":"; (string_of_int v_metaSchema); ",\"compiler\":\""; dtb_u_u235; "\",\"package\":\""; (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u209); "\",\"entry\":\""; dtb_u_u237; "\",\"linked\":"; dtb_u_u238; ",\"closure\":"; (string_of_int (v_closureKeyOf dtb_u_u219)); ",\"manifest\":"; (string_of_int dtb_u_u236); ",\"sources\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u219)); "],\"dependencies\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u227)); "]}\n"]) in dtb_u_u240)))))))))))

# 187 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_buildMetaText_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (linked : bool) _u_ueffTok -> (let dtb_u_u219 = ((((v_contextSources_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u227 = (((v_dependencyHashes_u_udirect nFs) ctx) _u_ueffTok) in (let dtb_u_u235 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u236 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u237 = (Base_dLoc.v_baseName entry) in (let dtb_u_u238 = (if linked then "true" else "false") in (let dtb_u_u240 = (String.concat "" ["{\"schema\":"; (string_of_int v_metaSchema); ",\"compiler\":\""; dtb_u_u235; "\",\"package\":\""; (Frontend_dPackages_dPkg.v_contextPackageName ctx); "\",\"entry\":\""; dtb_u_u237; "\",\"linked\":"; dtb_u_u238; ",\"closure\":"; (string_of_int (v_closureKeyOf dtb_u_u219)); ",\"manifest\":"; (string_of_int dtb_u_u236); ",\"sources\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u219)); "],\"dependencies\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u227)); "]}\n"]) in dtb_u_u240))))))))

# 200 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_metaPathOf = (fun (outDir : string) -> (String.concat "" [outDir; "/"; v_metaFileName]))

# 203 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_writeBuildMeta = (fun (dtb_u_u243 : string) (dtb_u_u244 : string) (dtb_u_u248 : string) (dtb_u_u249 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u250 : string) (dtb_u_u251 : bool) -> (Obj.repr ((fun (dtb_u_u256 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u259 = ((((((v_buildMetaText_u_udirect dtb_u_u243) dtb_u_u244) dtb_u_u249) dtb_u_u250) dtb_u_u251) dtb_u_u256) in (let dtb_u_u267 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u243) (v_metaPathOf dtb_u_u248)) dtb_u_u259) dtb_u_u256) in (let dtb_u_u269 = dtb_u_u267 in dtb_u_u269)))))))

# 203 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_writeBuildMeta_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (linked : bool) _u_ueffTok -> (let dtb_u_u259 = ((((((v_buildMetaText_u_udirect nFs) nEnv) ctx) entry) linked) _u_ueffTok) in (let dtb_u_u267 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (v_metaPathOf outDir)) dtb_u_u259) _u_ueffTok) in (let dtb_u_u269 = dtb_u_u267 in dtb_u_u269))))

# 211 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_metaUpToDate = (fun (dtb_u_u271 : string) (dtb_u_u272 : string) (dtb_u_u276 : string) (dtb_u_u277 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u278 : string) (dtb_u_u279 : string) -> (let dtb_u_u280 = (v_metaPathOf dtb_u_u276) in (Obj.repr ((fun (dtb_u_u285 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u288 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u271) dtb_u_u280) dtb_u_u285) in (let dtb_u_u294 = Obj.obj ((if dtb_u_u288 then ((B_dEffect_dFs.v_fsFileExists dtb_u_u271) dtb_u_u279) else (let dtb_u_u297 = false in (Obj.repr ((fun (dtb_u_u298 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u297)))))) in (let dtb_u_u299 = (dtb_u_u294 dtb_u_u285) in (if (if dtb_u_u288 then dtb_u_u299 else false) then (let dtb_u_u307 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u271) dtb_u_u280) dtb_u_u285) in (let dtb_u_u315 = ((((((v_buildMetaText_u_udirect dtb_u_u271) dtb_u_u272) dtb_u_u277) dtb_u_u278) true) dtb_u_u285) in (let dtb_u_u317 = (dtb_u_u307 = dtb_u_u315) in dtb_u_u317))) else (let dtb_u_u320 = false in dtb_u_u320))))))))))

# 211 "Vuna/Compiler/Driver/Compile/BuildMeta.vuna"
let v_metaUpToDate_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (binPath : string) _u_ueffTok -> (let dtb_u_u280 = (v_metaPathOf outDir) in (let dtb_u_u288 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u280) _u_ueffTok) in (let dtb_u_u294 = Obj.obj ((if dtb_u_u288 then ((B_dEffect_dFs.v_fsFileExists nFs) binPath) else (let dtb_u_u297 = false in (Obj.repr ((fun (dtb_u_u298 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u297)))))) in (let dtb_u_u299 = (dtb_u_u294 _u_ueffTok) in (if (if dtb_u_u288 then dtb_u_u299 else false) then (let dtb_u_u307 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u280) _u_ueffTok) in (let dtb_u_u315 = ((((((v_buildMetaText_u_udirect nFs) nEnv) ctx) entry) true) _u_ueffTok) in (let dtb_u_u317 = (dtb_u_u307 = dtb_u_u315) in dtb_u_u317))) else (let dtb_u_u320 = false in dtb_u_u320)))))))
