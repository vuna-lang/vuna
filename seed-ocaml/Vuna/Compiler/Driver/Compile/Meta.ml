open Vuna_runtime
# 38 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_metaSchema = 2

# 41 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_metaFileName = "build-meta.json"

# 55 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_closurePairOf = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = (m).Loader_dClosure.f_ClosureMod_cmKey })

# 48 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_rootSources = (fun (dtb_u_u2 : string) (dtb_u_u5 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u10 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u13 = (((((Driver_dCompile_dScan.v_scanRootsEff_u_udirect dtb_u_u2) Driver_dCompile_dScan.C_ScanMode_ScanDigest) (B_dData_dList.C_List__x58__x58_ (dtb_u_u5, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) dtb_u_u10) in (let dtb_u_u14 = ((B_dData_dList.v_map v_closurePairOf) dtb_u_u13) in (let dtb_u_u16 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u18 : (string, int) B_dData_dTuple.t_Tuple2) (dtb_u_u19 : (string, int) B_dData_dTuple.t_Tuple2) -> (((B_dClass_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u771918f7a616b309_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u18))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u19))))) dtb_u_u14) in dtb_u_u16)))))))

# 48 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_rootSources_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u13 = (((((Driver_dCompile_dScan.v_scanRootsEff_u_udirect nFs) Driver_dCompile_dScan.C_ScanMode_ScanDigest) (B_dData_dList.C_List__x58__x58_ (root, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u14 = ((B_dData_dList.v_map v_closurePairOf) dtb_u_u13) in (let dtb_u_u16 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u18 : (string, int) B_dData_dTuple.t_Tuple2) (dtb_u_u19 : (string, int) B_dData_dTuple.t_Tuple2) -> (((B_dClass_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u771918f7a616b309_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u18))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u19))))) dtb_u_u14) in dtb_u_u16))))

# 64 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let rec v_closureHashOf = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (match dtb__2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__4; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__5 } -> ((v_closureHashOf dtb__3) ((mc1 * 1000003) + dtb__5))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_rootHash = (fun (dtb_u_u26 : string) (dtb_u_u29 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u34 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u37 = (((v_rootSources_u_udirect dtb_u_u26) dtb_u_u29) dtb_u_u34) in (let dtb_u_u39 = ((v_closureHashOf dtb_u_u37) 0) in dtb_u_u39))))))

# 58 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_rootHash_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u37 = (((v_rootSources_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u39 = ((v_closureHashOf dtb_u_u37) 0) in dtb_u_u39)))

# 69 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_entrySource = (fun (dtb_u_u41 : string) (dtb_u_u44 : string) -> (Obj.repr ((fun (dtb_u_u49 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u52 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u41) dtb_u_u44) dtb_u_u49) in (let dtb_u_u54 = { B_dData_dTuple.f_Tuple2_t2_u0 = "<entry>"; B_dData_dTuple.f_Tuple2_t2_u1 = (Driver_dCompile_dScan.v_textHash dtb_u_u52) } in dtb_u_u54))))))

# 69 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_entrySource_u_udirect = (fun (nFs : string) (entry : string) _u_ueffTok -> (let dtb_u_u52 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u54 = { B_dData_dTuple.f_Tuple2_t2_u0 = "<entry>"; B_dData_dTuple.f_Tuple2_t2_u1 = (Driver_dCompile_dScan.v_textHash dtb_u_u52) } in dtb_u_u54)))

# 76 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_ownRootsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> ((B_dData_dList.v_filter (fun (r : Frontend_dPackages_dPkg.t_Root) -> ((Frontend_dPackages_dPkg.v_rootName r) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)))) (Frontend_dPackages_dPkg.v_contextRoots ctx)))

# 79 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_contextSources = (fun (dtb_u_u58 : string) (dtb_u_u61 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u62 : string) -> (Obj.repr ((fun (dtb_u_u67 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u70 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources dtb_u_u58)) (v_ownRootsOf dtb_u_u61)) dtb_u_u67) in (let dtb_u_u78 = (((v_entrySource_u_udirect dtb_u_u58) dtb_u_u62) dtb_u_u67) in (let dtb_u_u80 = ((B_dData_dList.v_append dtb_u_u70) (B_dData_dList.C_List__x58__x58_ (dtb_u_u78, B_dData_dList.C_List_Nil))) in dtb_u_u80)))))))

# 79 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_contextSources_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u70 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources nFs)) (v_ownRootsOf ctx)) _u_ueffTok) in (let dtb_u_u78 = (((v_entrySource_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u80 = ((B_dData_dList.v_append dtb_u_u70) (B_dData_dList.C_List__x58__x58_ (dtb_u_u78, B_dData_dList.C_List_Nil))) in dtb_u_u80))))

# 87 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_dependencyHashes = (fun (dtb_u_u82 : string) (dtb_u_u85 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u85) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u87 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u88 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u87))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u89, dtb_u_u90) -> (Obj.repr ((fun (dtb_u_u95 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u110 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u98 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u103 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u106 = (((v_rootHash_u_udirect dtb_u_u82) dtb_u_u98) dtb_u_u103) in (let dtb_u_u108 = { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dPackages_dPkg.v_rootName dtb_u_u98); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u106 } in dtb_u_u108))))))) dtb_u_u90) dtb_u_u95) in (let dtb_u_u112 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u114 : (string, int) B_dData_dTuple.t_Tuple2) (dtb_u_u115 : (string, int) B_dData_dTuple.t_Tuple2) -> (((B_dClass_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u771918f7a616b309_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u114))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u115))))) dtb_u_u110) in dtb_u_u112)))))
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_dependencyHashes_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextAllRoots ctx) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u87 = B_dData_dList.C_List_Nil in dtb_u_u87)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u89, dtb_u_u90) -> (let dtb_u_u110 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u98 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u103 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u106 = (((v_rootHash_u_udirect nFs) dtb_u_u98) dtb_u_u103) in (let dtb_u_u108 = { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dPackages_dPkg.v_rootName dtb_u_u98); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u106 } in dtb_u_u108))))))) dtb_u_u90) _u_ueffTok) in (let dtb_u_u112 = ((B_dData_dSort.v_sortBy (fun (dtb_u_u114 : (string, int) B_dData_dTuple.t_Tuple2) (dtb_u_u115 : (string, int) B_dData_dTuple.t_Tuple2) -> (((B_dClass_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u771918f7a616b309_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u114))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic dtb_u_u115))))) dtb_u_u110) in dtb_u_u112))
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_compilerClosureModule = "Vuna.Compiler.Loader.Fingerprint"

# 132 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_manifestIdentityOf = (fun (dtb_u_u116 : string) (dtb_u_u119 : Frontend_dPackages_dPkg.t_Root) (dtb_u_u120 : int) -> (let dtb_u_u121 = ((Frontend_dPackages_dPkg.v_rootDir dtb_u_u119) ^ "/vuna.toml") in (Obj.repr ((fun (dtb_u_u126 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u129 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u116) dtb_u_u121) dtb_u_u126) in (let dtb_u_u135 = Obj.obj ((if dtb_u_u129 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u116) dtb_u_u121) else (let dtb_u_u138 = "" in (Obj.repr ((fun (dtb_u_u139 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u138)))))) in (let dtb_u_u140 = (dtb_u_u135 dtb_u_u126) in (let dtb_u_u142 = { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dPackages_dPkg.v_rootName dtb_u_u119); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" ["manifest:"; (string_of_int (Driver_dCompile_dScan.v_textHash dtb_u_u140)); ":"; (string_of_int dtb_u_u120)]) } in dtb_u_u142)))))))))

# 132 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_manifestIdentityOf_u_udirect = (fun (nFs : string) (root : Frontend_dPackages_dPkg.t_Root) (h : int) _u_ueffTok -> (let dtb_u_u121 = ((Frontend_dPackages_dPkg.v_rootDir root) ^ "/vuna.toml") in (let dtb_u_u129 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u121) _u_ueffTok) in (let dtb_u_u135 = Obj.obj ((if dtb_u_u129 then ((B_dEffect_dFs.v_fsReadFile nFs) dtb_u_u121) else (let dtb_u_u138 = "" in (Obj.repr ((fun (dtb_u_u139 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u138)))))) in (let dtb_u_u140 = (dtb_u_u135 _u_ueffTok) in (let dtb_u_u142 = { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dPackages_dPkg.v_rootName root); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" ["manifest:"; (string_of_int (Driver_dCompile_dScan.v_textHash dtb_u_u140)); ":"; (string_of_int h)]) } in dtb_u_u142))))))

# 143 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_depRootIdentityEff = (fun (dtb_u_u144 : string) (dtb_u_u145 : string) (dtb_u_u146 : string) (dtb_u_u151 : Frontend_dPackages_dPkg.t_Root) -> (Obj.repr ((fun (dtb_u_u156 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u159 = (((v_rootHash_u_udirect dtb_u_u144) dtb_u_u151) dtb_u_u156) in (let dtb_u_u160 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.Meta") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.Meta") (String.concat "" ["dep-identity="; (Frontend_dPackages_dPkg.v_rootName dtb_u_u151); " verdict=manifest src="; (string_of_int dtb_u_u159)])) else 0) in ((Obj.magic (((v_manifestIdentityOf dtb_u_u144) dtb_u_u151) dtb_u_u159)) dtb_u_u156)))))))

# 143 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_depRootIdentityEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (root : Frontend_dPackages_dPkg.t_Root) _u_ueffTok -> (let dtb_u_u159 = (((v_rootHash_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u160 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.Meta") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.Meta") (String.concat "" ["dep-identity="; (Frontend_dPackages_dPkg.v_rootName root); " verdict=manifest src="; (string_of_int dtb_u_u159)])) else 0) in ((Obj.magic (((v_manifestIdentityOf nFs) root) dtb_u_u159)) _u_ueffTok))))

# 151 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_depIdentitiesEff = (fun (dtb_u_u161 : string) (dtb_u_u162 : string) (dtb_u_u163 : string) (dtb_u_u168 : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u168) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u170 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u171 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u170))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u172, dtb_u_u173) -> ((Base_dWalk.v_mapEff (((v_depRootIdentityEff dtb_u_u161) dtb_u_u162) dtb_u_u163)) dtb_u_u173)
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_depIdentitiesEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextAllRoots ctx) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u170 = B_dData_dList.C_List_Nil in dtb_u_u170)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u172, dtb_u_u173) -> ((Obj.magic ((Base_dWalk.v_mapEff (((v_depRootIdentityEff nFs) nEnv) nProcess)) dtb_u_u173)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_pairText = (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (String.concat "" [(B_dData_dTuple_dOps.v_firstOf p); "="; (B_dData_dTuple_dOps.v_secondOf p)]))

# 157 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_depIdentitiesHash = (fun (pairs : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("dep-identities", ((B_dData_dList.v_map v_pairText) pairs)))))

# 112 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_buildIdForEff = (fun (dtb_u_u176 : string) (dtb_u_u177 : string) (dtb_u_u178 : string) (dtb_u_u183 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u188 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u191 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources dtb_u_u176)) (v_ownRootsOf dtb_u_u183)) dtb_u_u188) in (if ((B_dData_dList.v_memName v_compilerClosureModule) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u191)) then (let dtb_u_u199 = (((((v_depIdentitiesEff_u_udirect dtb_u_u176) dtb_u_u177) dtb_u_u178) dtb_u_u183) dtb_u_u188) in (let dtb_u_u201 = ((Loader_dFingerprint.v_compilerIdOf dtb_u_u191) (v_depIdentitiesHash dtb_u_u199)) in dtb_u_u201)) else ((Obj.magic ((Loader_dFingerprint.v_compilerTagEff dtb_u_u176) dtb_u_u177)) dtb_u_u188)))))))

# 112 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_buildIdForEff_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u191 = (((Base_dWalk.v_concatMapEff_u_udirect (v_rootSources nFs)) (v_ownRootsOf ctx)) _u_ueffTok) in (if ((B_dData_dList.v_memName v_compilerClosureModule) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u191)) then (let dtb_u_u199 = (((((v_depIdentitiesEff_u_udirect nFs) nEnv) nProcess) ctx) _u_ueffTok) in (let dtb_u_u201 = ((Loader_dFingerprint.v_compilerIdOf dtb_u_u191) (v_depIdentitiesHash dtb_u_u199)) in dtb_u_u201)) else ((Obj.magic ((Loader_dFingerprint.v_compilerTagEff nFs) nEnv)) _u_ueffTok))))

# 164 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_metaPairText = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__32; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__33 } -> (String.concat "" ["{\"name\":\""; dtb__32; "\",\"hash\":"; (string_of_int dtb__33); "}"])
  | _ -> failwith "DT: impossible branch"
))

# 167 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let rec v_joinJsonList = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> (match dtb__35 with
  | B_dData_dList.C_List_Nil -> dtb__34
  | _ -> (String.concat "" [dtb__34; ","; (v_joinJsonList dtb__35)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 175 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_buildMetaText = (fun (dtb_u_u209 : string) (dtb_u_u210 : string) (dtb_u_u214 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u215 : string) (dtb_u_u216 : bool) -> (Obj.repr ((fun (dtb_u_u221 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u224 = ((((v_contextSources_u_udirect dtb_u_u209) dtb_u_u214) dtb_u_u215) dtb_u_u221) in (let dtb_u_u232 = (((v_dependencyHashes_u_udirect dtb_u_u209) dtb_u_u214) dtb_u_u221) in (let dtb_u_u240 = (((Loader_dFingerprint.v_cacheTagEff_u_udirect dtb_u_u209) dtb_u_u210) dtb_u_u221) in (let dtb_u_u241 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (dtb_u_u214).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u242 = (Base_dSource.v_baseName dtb_u_u215) in (let dtb_u_u243 = (if dtb_u_u216 then "true" else "false") in (let dtb_u_u245 = (String.concat "" ["{\"schema\":"; (string_of_int v_metaSchema); ",\"compiler\":\""; dtb_u_u240; "\",\"package\":\""; (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u214); "\",\"entry\":\""; dtb_u_u242; "\",\"linked\":"; dtb_u_u243; ",\"closure\":"; (string_of_int ((v_closureHashOf dtb_u_u224) 0)); ",\"manifest\":"; (string_of_int dtb_u_u241); ",\"sources\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u224)); "],\"dependencies\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u232)); "]}\n"]) in dtb_u_u245)))))))))))

# 175 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_buildMetaText_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (linked : bool) _u_ueffTok -> (let dtb_u_u224 = ((((v_contextSources_u_udirect nFs) ctx) entry) _u_ueffTok) in (let dtb_u_u232 = (((v_dependencyHashes_u_udirect nFs) ctx) _u_ueffTok) in (let dtb_u_u240 = (((Loader_dFingerprint.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u241 = (Driver_dCompile_dScan.v_textHash (Driver_dCompile_dSemantics.v_manifestSemanticText (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage)) in (let dtb_u_u242 = (Base_dSource.v_baseName entry) in (let dtb_u_u243 = (if linked then "true" else "false") in (let dtb_u_u245 = (String.concat "" ["{\"schema\":"; (string_of_int v_metaSchema); ",\"compiler\":\""; dtb_u_u240; "\",\"package\":\""; (Frontend_dPackages_dPkg.v_contextPackageName ctx); "\",\"entry\":\""; dtb_u_u242; "\",\"linked\":"; dtb_u_u243; ",\"closure\":"; (string_of_int ((v_closureHashOf dtb_u_u224) 0)); ",\"manifest\":"; (string_of_int dtb_u_u241); ",\"sources\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u224)); "],\"dependencies\":["; (v_joinJsonList ((B_dData_dList.v_map v_metaPairText) dtb_u_u232)); "]}\n"]) in dtb_u_u245))))))))

# 188 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_metaPathOf = (fun (outDir : string) -> (String.concat "" [outDir; "/"; v_metaFileName]))

# 191 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_writeBuildMeta = (fun (dtb_u_u248 : string) (dtb_u_u249 : string) (dtb_u_u253 : string) (dtb_u_u254 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u255 : string) (dtb_u_u256 : bool) -> (Obj.repr ((fun (dtb_u_u261 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u264 = ((((((v_buildMetaText_u_udirect dtb_u_u248) dtb_u_u249) dtb_u_u254) dtb_u_u255) dtb_u_u256) dtb_u_u261) in (let dtb_u_u272 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u248) (v_metaPathOf dtb_u_u253)) dtb_u_u264) dtb_u_u261) in (let dtb_u_u274 = dtb_u_u272 in dtb_u_u274)))))))

# 191 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_writeBuildMeta_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (linked : bool) _u_ueffTok -> (let dtb_u_u264 = ((((((v_buildMetaText_u_udirect nFs) nEnv) ctx) entry) linked) _u_ueffTok) in (let dtb_u_u272 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (v_metaPathOf outDir)) dtb_u_u264) _u_ueffTok) in (let dtb_u_u274 = dtb_u_u272 in dtb_u_u274))))

# 199 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_metaUpToDate = (fun (dtb_u_u276 : string) (dtb_u_u277 : string) (dtb_u_u281 : string) (dtb_u_u282 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u283 : string) (dtb_u_u284 : string) -> (let dtb_u_u285 = (v_metaPathOf dtb_u_u281) in (Obj.repr ((fun (dtb_u_u290 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u293 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u276) dtb_u_u285) dtb_u_u290) in (let dtb_u_u299 = Obj.obj ((if dtb_u_u293 then ((B_dEffect_dFs.v_fsFileExists dtb_u_u276) dtb_u_u284) else (let dtb_u_u302 = false in (Obj.repr ((fun (dtb_u_u303 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u302)))))) in (let dtb_u_u304 = (dtb_u_u299 dtb_u_u290) in (if (if dtb_u_u293 then dtb_u_u304 else false) then (let dtb_u_u312 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u276) dtb_u_u285) dtb_u_u290) in (let dtb_u_u320 = ((((((v_buildMetaText_u_udirect dtb_u_u276) dtb_u_u277) dtb_u_u282) dtb_u_u283) true) dtb_u_u290) in (let dtb_u_u322 = (dtb_u_u312 = dtb_u_u320) in dtb_u_u322))) else (let dtb_u_u325 = false in dtb_u_u325))))))))))

# 199 "Vuna/Compiler/Driver/Compile/Meta.vuna"
let v_metaUpToDate_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (binPath : string) _u_ueffTok -> (let dtb_u_u285 = (v_metaPathOf outDir) in (let dtb_u_u293 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u285) _u_ueffTok) in (let dtb_u_u299 = Obj.obj ((if dtb_u_u293 then ((B_dEffect_dFs.v_fsFileExists nFs) binPath) else (let dtb_u_u302 = false in (Obj.repr ((fun (dtb_u_u303 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u302)))))) in (let dtb_u_u304 = (dtb_u_u299 _u_ueffTok) in (if (if dtb_u_u293 then dtb_u_u304 else false) then (let dtb_u_u312 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u285) _u_ueffTok) in (let dtb_u_u320 = ((((((v_buildMetaText_u_udirect nFs) nEnv) ctx) entry) true) _u_ueffTok) in (let dtb_u_u322 = (dtb_u_u312 = dtb_u_u320) in dtb_u_u322))) else (let dtb_u_u325 = false in dtb_u_u325)))))))
