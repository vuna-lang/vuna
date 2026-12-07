open Vuna_runtime
# 47 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_stateObjectCodec = "module-state 2"

# 52 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_stateCodecOf = (fun (key : string) -> (String.concat "" [v_stateObjectCodec; "@"; key]))

# 56 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_stateTagDomain = (Base_dStore.v_storeObjectTag "module-state")

# 61 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_stateIdentityOf = (fun (identity : string) -> (Loader_dContentAddress.v_hashHex identity))

# 70 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_stateTagOf = (fun (identity : string) -> (String.concat "" [v_stateTagDomain; "/"; (v_stateIdentityOf identity)]))

# 75 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_stateFrameMatches = (fun (identity : string) (tag : string) (codec : string) (m : Loader_dClosureGraph.t_ClosureMod) -> (if (tag = (v_stateTagOf identity)) then (codec = (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) else false))

# 79 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_modNameOf = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmName)

# 83 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_modulePathOf = (fun (name : string) -> ((B_dData_dString.v_join "/") (Base_dLoc.v_splitOnDot name)))

# 87 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_moduleStatePathOf = (fun (dir : string) (m : Loader_dClosureGraph.t_ClosureMod) -> (String.concat "" [dir; "/"; (v_modulePathOf (m).Loader_dClosureGraph.f_ClosureMod_cmName); ".state"]))

# 91 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_moduleStateBaseDirEff = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosureGraph.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> ((Frontend_dPackages_dStateDir.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb__0))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dStateDir.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_moduleStateBaseDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosureGraph.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u17) -> (((Frontend_dPackages_dStateDir.v_pkgStateDirEff_u_udirect nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb_u_u17)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Frontend_dPackages_dStateDir.v_pkgStateDirEff_u_udirect nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_moduleStateDirEff = (fun (dtb_u_u18 : string) (dtb_u_u21 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u22 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u27 -> (let dtb_u_u30 = ((((v_moduleStateBaseDirEff_u_udirect dtb_u_u18) dtb_u_u21) dtb_u_u22) dtb_u_u27) in (let dtb_u_u32 = ((Frontend_dPackages_dStateDir.v_pkgModulesDirOf dtb_u_u30) (dtb_u_u22).Loader_dClosureGraph.f_ClosureMod_cmPkgKey) in dtb_u_u32))))))

# 98 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_moduleStateDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u30 = ((((v_moduleStateBaseDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u32 = ((Frontend_dPackages_dStateDir.v_pkgModulesDirOf dtb_u_u30) (m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey) in dtb_u_u32)))

# 105 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_moduleStatePathEff = (fun (dtb_u_u34 : string) (dtb_u_u37 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u38 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u43 -> (let dtb_u_u46 = ((((v_moduleStateDirEff_u_udirect dtb_u_u34) dtb_u_u37) dtb_u_u38) dtb_u_u43) in (let dtb_u_u48 = ((v_moduleStatePathOf dtb_u_u46) dtb_u_u38) in dtb_u_u48))))))

# 105 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_moduleStatePathEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u46 = ((((v_moduleStateDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u48 = ((v_moduleStatePathOf dtb_u_u46) m) in dtb_u_u48)))

# 112 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_ownModuleStatePathEff = (fun (dtb_u_u50 : string) (dtb_u_u51 : string) (dtb_u_u55 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u56 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u61 -> (let dtb_u_u64 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect dtb_u_u50) dtb_u_u51) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u55)) dtb_u_u61) in (let dtb_u_u65 = ((Frontend_dPackages_dStateDir.v_pkgModulesDirOf dtb_u_u64) (dtb_u_u56).Loader_dClosureGraph.f_ClosureMod_cmPkgKey) in (let dtb_u_u66 = ((v_moduleStatePathOf dtb_u_u65) dtb_u_u56) in (let dtb_u_u74 = ((((Frontend_dPackages_dStateDir.v_ensureDirEff_u_udirect dtb_u_u50) ((String.length dtb_u_u66) + 2)) (Base_dLoc.v_parentOfPath dtb_u_u66)) dtb_u_u61) in (let dtb_u_u76 = dtb_u_u66 in dtb_u_u76)))))))))

# 112 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_ownModuleStatePathEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u64 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u65 = ((Frontend_dPackages_dStateDir.v_pkgModulesDirOf dtb_u_u64) (m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey) in (let dtb_u_u66 = ((v_moduleStatePathOf dtb_u_u65) m) in (let dtb_u_u74 = ((((Frontend_dPackages_dStateDir.v_ensureDirEff_u_udirect nFs) ((String.length dtb_u_u66) + 2)) (Base_dLoc.v_parentOfPath dtb_u_u66)) _u_ueffTok) in (let dtb_u_u76 = dtb_u_u66 in dtb_u_u76))))))

# 127 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_stateHeaderMatchesEff = (fun (dtb_u_u78 : string) (dtb_u_u79 : string) (dtb_u_u83 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u84 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u89 -> (let dtb_u_u92 = ((((v_moduleStatePathEff_u_udirect dtb_u_u79) dtb_u_u83) dtb_u_u84) dtb_u_u89) in (let dtb_u_u100 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect dtb_u_u78) dtb_u_u79) dtb_u_u89) in (let dtb_u_u108 = ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.lookup") "vuna.cache") ((Base_dStore.v_storeReadHeaderEff dtb_u_u78) dtb_u_u92)) dtb_u_u89) in (let dtb_u_u110 = (match dtb_u_u108 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u112) -> (if ((((v_stateFrameMatches dtb_u_u100) (dtb_u_u112).Base_dStore.f_Header_hTag) (dtb_u_u112).Base_dStore.f_Header_hCodec) dtb_u_u84) then true else (let dtb_u_u113 = (if ((dtp_log_on 3) "Vunac.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vunac.Driver.Compile.IfaceStore") (String.concat "" ["iface-header-mismatch "; (dtb_u_u84).Loader_dClosureGraph.f_ClosureMod_cmName; " expected="; (dtb_u_u84).Loader_dClosureGraph.f_ClosureMod_cmAddr; " got="; (dtb_u_u112).Base_dStore.f_Header_hCodec])) else 0) in false))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u114 = (if ((dtp_log_on 3) "Vunac.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vunac.Driver.Compile.IfaceStore") (String.concat "" ["iface-header-missing "; (dtb_u_u84).Loader_dClosureGraph.f_ClosureMod_cmName; " "; (dtb_u_u84).Loader_dClosureGraph.f_ClosureMod_cmAddr; " path="; dtb_u_u92])) else 0) in false)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u110))))))))

# 127 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_stateHeaderMatchesEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u92 = ((((v_moduleStatePathEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u100 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u108 = ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.lookup") "vuna.cache") ((Base_dStore.v_storeReadHeaderEff nFs) dtb_u_u92)) _u_ueffTok) in (let dtb_u_u110 = (match dtb_u_u108 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u112) -> (if ((((v_stateFrameMatches dtb_u_u100) (dtb_u_u112).Base_dStore.f_Header_hTag) (dtb_u_u112).Base_dStore.f_Header_hCodec) m) then true else (let dtb_u_u113 = (if ((dtp_log_on 3) "Vunac.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vunac.Driver.Compile.IfaceStore") (String.concat "" ["iface-header-mismatch "; (m).Loader_dClosureGraph.f_ClosureMod_cmName; " expected="; (m).Loader_dClosureGraph.f_ClosureMod_cmAddr; " got="; (dtb_u_u112).Base_dStore.f_Header_hCodec])) else 0) in false))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u114 = (if ((dtp_log_on 3) "Vunac.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vunac.Driver.Compile.IfaceStore") (String.concat "" ["iface-header-missing "; (m).Loader_dClosureGraph.f_ClosureMod_cmName; " "; (m).Loader_dClosureGraph.f_ClosureMod_cmAddr; " path="; dtb_u_u92])) else 0) in false)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u110)))))

# 149 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_currentStateTagEff = (fun (dtb_u_u115 : string) (dtb_u_u116 : string) -> (Obj.repr ((fun dtb_u_u124 -> (let dtb_u_u127 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect dtb_u_u115) dtb_u_u116) dtb_u_u124) in (let dtb_u_u129 = (v_stateTagOf dtb_u_u127) in dtb_u_u129))))))

# 149 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_currentStateTagEff_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> (let dtb_u_u127 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u129 = (v_stateTagOf dtb_u_u127) in dtb_u_u129)))

# 182 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_decodeStateOfMod = (fun (tag : string) (m : Loader_dClosureGraph.t_ClosureMod) (raw : string) -> (match (Base_dStore.v_storeHeaderOfRaw raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> (if (if ((dtb__18).Base_dStore.f_Header_hTag = tag) then ((dtb__18).Base_dStore.f_Header_hCodec = (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) else false) then (match (((Base_dStore.v_storeDecode tag) (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> (Driver_dIface.v_decModuleStateComplete dtb__19)
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readStateOfModEff = (fun (dtb_u_u136 : string) (dtb_u_u137 : string) (dtb_u_u141 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u142 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u147 -> (let dtb_u_u150 = ((((v_moduleStatePathEff_u_udirect dtb_u_u137) dtb_u_u141) dtb_u_u142) dtb_u_u147) in (let dtb_u_u158 = (((v_currentStateTagEff_u_udirect dtb_u_u136) dtb_u_u137) dtb_u_u147) in ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun dtb_u_u163 -> (let dtb_u_u166 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u136) dtb_u_u150) dtb_u_u163) in (if dtb_u_u166 then (let dtb_u_u174 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u136) dtb_u_u150) dtb_u_u163) in (let dtb_u_u176 = (((v_decodeStateOfMod dtb_u_u158) dtb_u_u142) dtb_u_u174) in dtb_u_u176)) else (let dtb_u_u179 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u179))))))) dtb_u_u147)))))))

# 195 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readStateOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u150 = ((((v_moduleStatePathEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u158 = (((v_currentStateTagEff_u_udirect nFs) nEnv) _u_ueffTok) in ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun dtb_u_u163 -> (let dtb_u_u166 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u150) dtb_u_u163) in (if dtb_u_u166 then (let dtb_u_u174 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u150) dtb_u_u163) in (let dtb_u_u176 = (((v_decodeStateOfMod dtb_u_u158) m) dtb_u_u174) in dtb_u_u176)) else (let dtb_u_u179 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u179))))))) _u_ueffTok))))

# 158 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_stateMissReasonEff = (fun (dtb_u_u181 : string) (dtb_u_u182 : string) (dtb_u_u186 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u187 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u192 -> (let dtb_u_u195 = ((((v_moduleStatePathEff_u_udirect dtb_u_u182) dtb_u_u186) dtb_u_u187) dtb_u_u192) in (let dtb_u_u203 = (((v_currentStateTagEff_u_udirect dtb_u_u181) dtb_u_u182) dtb_u_u192) in (let dtb_u_u211 = (((Base_dStore.v_storeReadHeaderEff_u_udirect dtb_u_u181) dtb_u_u195) dtb_u_u192) in (match dtb_u_u211 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u213 = (B_dData_dMaybe.C_Maybe_Just ("no-iface")) in dtb_u_u213)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u215) -> (if ((dtb_u_u215).Base_dStore.f_Header_hTag = dtb_u_u203) then (if ((dtb_u_u215).Base_dStore.f_Header_hCodec = (v_stateCodecOf (dtb_u_u187).Loader_dClosureGraph.f_ClosureMod_cmAddr)) then (let dtb_u_u223 = (((((v_readStateOfModEff_u_udirect dtb_u_u181) dtb_u_u182) dtb_u_u186) dtb_u_u187) dtb_u_u192) in (let dtb_u_u225 = (match dtb_u_u223 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u227) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ("corrupt-payload"))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u225)) else (let dtb_u_u229 = (B_dData_dMaybe.C_Maybe_Just ("input-changed")) in dtb_u_u229)) else (if ((dtb_u_u215).Base_dStore.f_Header_hCodec = (v_stateCodecOf (dtb_u_u187).Loader_dClosureGraph.f_ClosureMod_cmAddr)) then (let dtb_u_u232 = (B_dData_dMaybe.C_Maybe_Just ("compiler-identity")) in dtb_u_u232) else (let dtb_u_u235 = (B_dData_dMaybe.C_Maybe_Just ("input-changed")) in dtb_u_u235)))
  | _ -> failwith "DT: impossible branch"
))))))))

# 158 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_stateMissReasonEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u195 = ((((v_moduleStatePathEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u203 = (((v_currentStateTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u211 = (((Base_dStore.v_storeReadHeaderEff_u_udirect nFs) dtb_u_u195) _u_ueffTok) in (match dtb_u_u211 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u213 = (B_dData_dMaybe.C_Maybe_Just ("no-iface")) in dtb_u_u213)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u215) -> (if ((dtb_u_u215).Base_dStore.f_Header_hTag = dtb_u_u203) then (if ((dtb_u_u215).Base_dStore.f_Header_hCodec = (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) then (let dtb_u_u223 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u225 = (match dtb_u_u223 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u227) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ("corrupt-payload"))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u225)) else (let dtb_u_u229 = (B_dData_dMaybe.C_Maybe_Just ("input-changed")) in dtb_u_u229)) else (if ((dtb_u_u215).Base_dStore.f_Header_hCodec = (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) then (let dtb_u_u232 = (B_dData_dMaybe.C_Maybe_Just ("compiler-identity")) in dtb_u_u232) else (let dtb_u_u235 = (B_dData_dMaybe.C_Maybe_Just ("input-changed")) in dtb_u_u235)))
  | _ -> failwith "DT: impossible branch"
)))))

# 227 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readPlannedState = (fun (dtb_u_u237 : string) (dtb_u_u238 : string) (dtb_u_u242 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u243 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u248 -> (let dtb_u_u251 = (((((v_stateHeaderMatchesEff_u_udirect dtb_u_u237) dtb_u_u238) dtb_u_u242) dtb_u_u243) dtb_u_u248) in (if dtb_u_u251 then (let dtb_u_u259 = (((((v_readStateOfModEff_u_udirect dtb_u_u237) dtb_u_u238) dtb_u_u242) dtb_u_u243) dtb_u_u248) in (let dtb_u_u261 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u243).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u259 } in dtb_u_u261)) else (let dtb_u_u264 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u243).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u264)))))))

# 227 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readPlannedState_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u251 = (((((v_stateHeaderMatchesEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (if dtb_u_u251 then (let dtb_u_u259 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u261 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u259 } in dtb_u_u261)) else (let dtb_u_u264 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u264))))

# 238 "Vunac/Driver/Compile/IfaceStore.vuna"
let rec v_readStateListPartialSeq = (fun (dtb_u_u266 : string) (dtb_u_u267 : string) (dtb_u_u271 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u272 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match dtb_u_u272 with
  | Core.C_List__x58__x58_ (dtb_u_u273, dtb_u_u274) -> (Obj.repr ((fun dtb_u_u279 -> (let dtb_u_u282 = (((((v_readStateOfModEff_u_udirect dtb_u_u266) dtb_u_u267) dtb_u_u271) dtb_u_u273) dtb_u_u279) in (let dtb_u_u290 = (((((v_readStateListPartialSeq_u_udirect dtb_u_u266) dtb_u_u267) dtb_u_u271) dtb_u_u274) dtb_u_u279) in (let dtb_u_u292 = (match dtb_u_u282 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u290
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u294) -> (Core.C_List__x58__x58_ (dtb_u_u294, dtb_u_u290))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u292))))))
  | Core.C_List_Nil -> (let dtb_u_u296 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u297 -> dtb_u_u296))))
  | _ -> failwith "DT: impossible branch"
))
# 238 "Vunac/Driver/Compile/IfaceStore.vuna"
and v_readStateListPartialSeq_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u273, dtb_u_u274) -> (let dtb_u_u282 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u273) _u_ueffTok) in (let dtb_u_u290 = (((((v_readStateListPartialSeq_u_udirect nFs) nEnv) mc0) dtb_u_u274) _u_ueffTok) in (let dtb_u_u292 = (match dtb_u_u282 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u290
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u294) -> (Core.C_List__x58__x58_ (dtb_u_u294, dtb_u_u290))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u292)))
  | Core.C_List_Nil -> (let dtb_u_u296 = Core.C_List_Nil in dtb_u_u296)
  | _ -> failwith "DT: impossible branch"
))

# 250 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_modImportsOf = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmImports)

# 253 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_modPair = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = m })

# 260 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_countStateHit = (fun (mc0 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__49; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__50 } -> (match dtb__50 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 256 "Vunac/Driver/Compile/IfaceStore.vuna"
let rec v_countStateHits = (fun (mc0 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__52, dtb__53) -> ((v_countStateHit dtb__52) + (v_countStateHits dtb__53))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 271 "Vunac/Driver/Compile/IfaceStore.vuna"
let rec v_lookupPlanned = (fun (mc0 : string) (mc1 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__54 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__56; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__57 } -> (if (dtb__56 = mc0) then dtb__57 else ((v_lookupPlanned mc0) dtb__55))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 264 "Vunac/Driver/Compile/IfaceStore.vuna"
let[@tail_mod_cons] rec v_collectPlanned = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (mc1 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__58, dtb__59) -> (match ((v_lookupPlanned (dtb__58).Loader_dClosureGraph.f_ClosureMod_cmName) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (Core.C_List__x58__x58_ (dtb__60, ((v_collectPlanned dtb__59) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_collectPlanned dtb__59) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readStateListPartialEff = (fun (dtb_u_u318 : string) (dtb_u_u319 : string) (dtb_u_u323 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u324 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match (((Loader_dClosureGraph.v_topoLayers v_modNameOf) v_modImportsOf) dtb_u_u324) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u325) -> ((((v_readStateListPartialSeq dtb_u_u318) dtb_u_u319) dtb_u_u323) dtb_u_u324)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u326) -> (let dtb_u_u327 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u326) in (Obj.repr ((fun dtb_u_u332 -> (let dtb_u_u336 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u335 : (string, Loader_dClosureGraph.t_ClosureMod) B_dData_dTuple.t_Tuple2) -> ((((v_readPlannedState dtb_u_u318) dtb_u_u319) dtb_u_u323) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u335))))) dtb_u_u327) dtb_u_u332) in (let dtb_u_u337 = (v_countStateHits dtb_u_u336) in (let dtb_u_u338 = ((B_dData_dList.v_length dtb_u_u336) - dtb_u_u337) in (let dtb_u_u339 = (if ((dtp_log_on 2) "Vunac.Driver.Compile.IfaceStore") then (((dtp_log_emit 2) "Vunac.Driver.Compile.IfaceStore") (String.concat "" ["iface-plan hits="; (string_of_int dtb_u_u337); " miss="; (string_of_int dtb_u_u338)])) else 0) in (let dtb_u_u341 = ((v_collectPlanned dtb_u_u324) dtb_u_u336) in dtb_u_u341)))))))))
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readStateListPartialEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match (((Loader_dClosureGraph.v_topoLayers v_modNameOf) v_modImportsOf) mods) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u325) -> (((((v_readStateListPartialSeq_u_udirect nFs) nEnv) ctx) mods) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u326) -> (let dtb_u_u327 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u326) in (let dtb_u_u336 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u335 : (string, Loader_dClosureGraph.t_ClosureMod) B_dData_dTuple.t_Tuple2) -> ((((v_readPlannedState nFs) nEnv) ctx) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u335))))) dtb_u_u327) _u_ueffTok) in (let dtb_u_u337 = (v_countStateHits dtb_u_u336) in (let dtb_u_u338 = ((B_dData_dList.v_length dtb_u_u336) - dtb_u_u337) in (let dtb_u_u339 = (if ((dtp_log_on 2) "Vunac.Driver.Compile.IfaceStore") then (((dtp_log_emit 2) "Vunac.Driver.Compile.IfaceStore") (String.concat "" ["iface-plan hits="; (string_of_int dtb_u_u337); " miss="; (string_of_int dtb_u_u338)])) else 0) in (let dtb_u_u341 = ((v_collectPlanned mods) dtb_u_u336) in dtb_u_u341))))))
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_ctxOwnsBuiltin = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__65) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> ((B_dData_dList.v_memName "Core") dtb__66)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 286 "Vunac/Driver/Compile/IfaceStore.vuna"
let rec v_stateHeadersOkEff = (fun (dtb_u_u346 : string) (dtb_u_u347 : string) (dtb_u_u351 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u352 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match dtb_u_u352 with
  | Core.C_List__x58__x58_ (dtb_u_u353, dtb_u_u354) -> (if (if (Builtin.v_isBuiltinModule (dtb_u_u353).Loader_dClosureGraph.f_ClosureMod_cmName) then (Core.v_not (v_ctxOwnsBuiltin dtb_u_u351)) else false) then ((((v_stateHeadersOkEff dtb_u_u346) dtb_u_u347) dtb_u_u351) dtb_u_u354) else (Obj.repr ((fun dtb_u_u359 -> (let dtb_u_u362 = (((((v_stateHeaderMatchesEff_u_udirect dtb_u_u346) dtb_u_u347) dtb_u_u351) dtb_u_u353) dtb_u_u359) in (if dtb_u_u362 then (((((v_stateHeadersOkEff_u_udirect dtb_u_u346) dtb_u_u347) dtb_u_u351) dtb_u_u354) dtb_u_u359) else (let dtb_u_u364 = false in dtb_u_u364)))))))
  | Core.C_List_Nil -> (let dtb_u_u367 = true in (Obj.repr ((fun dtb_u_u368 -> dtb_u_u367))))
  | _ -> failwith "DT: impossible branch"
))
# 286 "Vunac/Driver/Compile/IfaceStore.vuna"
and v_stateHeadersOkEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u353, dtb_u_u354) -> (if (if (Builtin.v_isBuiltinModule (dtb_u_u353).Loader_dClosureGraph.f_ClosureMod_cmName) then (Core.v_not (v_ctxOwnsBuiltin mc0)) else false) then (((((v_stateHeadersOkEff_u_udirect nFs) nEnv) mc0) dtb_u_u354) _u_ueffTok) else (let dtb_u_u362 = (((((v_stateHeaderMatchesEff_u_udirect nFs) nEnv) mc0) dtb_u_u353) _u_ueffTok) in (if dtb_u_u362 then (((((v_stateHeadersOkEff_u_udirect nFs) nEnv) mc0) dtb_u_u354) _u_ueffTok) else (let dtb_u_u364 = false in dtb_u_u364))))
  | Core.C_List_Nil -> (let dtb_u_u367 = true in dtb_u_u367)
  | _ -> failwith "DT: impossible branch"
))

# 296 "Vunac/Driver/Compile/IfaceStore.vuna"
let rec v_readAllStatesEff = (fun (dtb_u_u369 : string) (dtb_u_u370 : string) (dtb_u_u374 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u375 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match dtb_u_u375 with
  | Core.C_List__x58__x58_ (dtb_u_u376, dtb_u_u377) -> (if (if (Builtin.v_isBuiltinModule (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmName) then (Core.v_not (v_ctxOwnsBuiltin dtb_u_u374)) else false) then ((((v_readAllStatesEff dtb_u_u369) dtb_u_u370) dtb_u_u374) dtb_u_u377) else (Obj.repr ((fun dtb_u_u382 -> (let dtb_u_u385 = (((((v_readStateOfModEff_u_udirect dtb_u_u369) dtb_u_u370) dtb_u_u374) dtb_u_u376) dtb_u_u382) in (match dtb_u_u385 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u386 = (if ((dtp_log_on 3) "Vunac.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vunac.Driver.Compile.IfaceStore") (String.concat "" ["iface-miss "; (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmName; " "; (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmPkg; " src="; (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u387 = (Base_dCompilerObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmName; ":"; (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmAddr])) in (let dtb_u_u395 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u382) in (let dtb_u_u397 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u397))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u399) -> (let dtb_u_u407 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u382) in (let dtb_u_u415 = (((((v_readAllStatesEff_u_udirect dtb_u_u369) dtb_u_u370) dtb_u_u374) dtb_u_u377) dtb_u_u382) in (let dtb_u_u417 = (match dtb_u_u415 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u419) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb_u_u399, dtb_u_u419))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u417)))
  | _ -> failwith "DT: impossible branch"
))))))
  | Core.C_List_Nil -> (let dtb_u_u421 = (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u422 -> dtb_u_u421))))
  | _ -> failwith "DT: impossible branch"
))
# 296 "Vunac/Driver/Compile/IfaceStore.vuna"
and v_readAllStatesEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u376, dtb_u_u377) -> (if (if (Builtin.v_isBuiltinModule (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmName) then (Core.v_not (v_ctxOwnsBuiltin mc0)) else false) then (((((v_readAllStatesEff_u_udirect nFs) nEnv) mc0) dtb_u_u377) _u_ueffTok) else (let dtb_u_u385 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u376) _u_ueffTok) in (match dtb_u_u385 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u386 = (if ((dtp_log_on 3) "Vunac.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vunac.Driver.Compile.IfaceStore") (String.concat "" ["iface-miss "; (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmName; " "; (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmPkg; " src="; (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u387 = (Base_dCompilerObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmName; ":"; (dtb_u_u376).Loader_dClosureGraph.f_ClosureMod_cmAddr])) in (let dtb_u_u395 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u397 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u397))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u399) -> (let dtb_u_u407 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u415 = (((((v_readAllStatesEff_u_udirect nFs) nEnv) mc0) dtb_u_u377) _u_ueffTok) in (let dtb_u_u417 = (match dtb_u_u415 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u419) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb_u_u399, dtb_u_u419))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u417)))
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> (let dtb_u_u421 = (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil)) in dtb_u_u421)
  | _ -> failwith "DT: impossible branch"
))

# 323 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readStateListInEff = (fun (dtb_u_u423 : string) (dtb_u_u424 : string) (dtb_u_u428 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u429 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (Obj.repr ((fun dtb_u_u434 -> (let dtb_u_u437 = (((((v_stateHeadersOkEff_u_udirect dtb_u_u423) dtb_u_u424) dtb_u_u428) dtb_u_u429) dtb_u_u434) in (if dtb_u_u437 then (((((v_readAllStatesEff_u_udirect dtb_u_u423) dtb_u_u424) dtb_u_u428) dtb_u_u429) dtb_u_u434) else (let dtb_u_u439 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u439)))))))

# 323 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readStateListInEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (let dtb_u_u437 = (((((v_stateHeadersOkEff_u_udirect nFs) nEnv) ctx) mods) _u_ueffTok) in (if dtb_u_u437 then (((((v_readAllStatesEff_u_udirect nFs) nEnv) ctx) mods) _u_ueffTok) else (let dtb_u_u439 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u439))))

# 333 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_writeStateOfModEff = (fun (dtb_u_u441 : string) (dtb_u_u442 : string) (dtb_u_u446 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u447 : Loader_dClosureGraph.t_ClosureMod) (dtb_u_u448 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun dtb_u_u453 -> (let dtb_u_u456 = (((((v_ownModuleStatePathEff_u_udirect dtb_u_u441) dtb_u_u442) dtb_u_u446) dtb_u_u447) dtb_u_u453) in (let dtb_u_u464 = (((v_currentStateTagEff_u_udirect dtb_u_u441) dtb_u_u442) dtb_u_u453) in (let dtb_u_u470 = Obj.obj ((if ((B_dData_dList.v_length (Driver_dIface.v_msDefLocsOf dtb_u_u448)) > 0) then (let dtb_u_u473 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u474 -> dtb_u_u473)))) else ((((v_readStateOfModEff dtb_u_u441) dtb_u_u442) dtb_u_u446) dtb_u_u447))) in (let dtb_u_u475 = (dtb_u_u470 dtb_u_u453) in (let dtb_u_u476 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u475) dtb_u_u448) in ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u441) dtb_u_u464) (v_stateCodecOf (dtb_u_u447).Loader_dClosureGraph.f_ClosureMod_cmAddr)) dtb_u_u456) (Driver_dIface.v_encModuleState dtb_u_u476))) dtb_u_u453))))))))))

# 333 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_writeStateOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) (st : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u456 = (((((v_ownModuleStatePathEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u464 = (((v_currentStateTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u470 = Obj.obj ((if ((B_dData_dList.v_length (Driver_dIface.v_msDefLocsOf st)) > 0) then (let dtb_u_u473 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u474 -> dtb_u_u473)))) else ((((v_readStateOfModEff nFs) nEnv) ctx) m))) in (let dtb_u_u475 = (dtb_u_u470 _u_ueffTok) in (let dtb_u_u476 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u475) st) in ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) dtb_u_u464) (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) dtb_u_u456) (Driver_dIface.v_encModuleState dtb_u_u476))) _u_ueffTok)))))))

# 344 "Vunac/Driver/Compile/IfaceStore.vuna"
let rec v_writeStates = (fun (dtb_u_u477 : string) (dtb_u_u478 : string) (dtb_u_u482 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u483 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u484 : Driver_dIface.t_ModuleState Core.t_List) -> (match dtb_u_u484 with
  | Core.C_List__x58__x58_ (dtb_u_u485, dtb_u_u486) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_msNameOf dtb_u_u485)) dtb_u_u483) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_writeStates dtb_u_u477) dtb_u_u478) dtb_u_u482) dtb_u_u483) dtb_u_u486)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u487) -> (Obj.repr ((fun dtb_u_u492 -> (let dtb_u_u495 = ((((((v_writeStateOfModEff_u_udirect dtb_u_u477) dtb_u_u478) dtb_u_u482) dtb_u_u487) dtb_u_u485) dtb_u_u492) in (let dtb_u_u503 = ((((((v_writeStates_u_udirect dtb_u_u477) dtb_u_u478) dtb_u_u482) dtb_u_u483) dtb_u_u486) dtb_u_u492) in (let dtb_u_u505 = (if (dtb_u_u495 > 0) then (dtb_u_u503 + 1) else dtb_u_u503) in dtb_u_u505))))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u508 = 0 in (Obj.repr ((fun dtb_u_u509 -> dtb_u_u508))))
  | _ -> failwith "DT: impossible branch"
))
# 344 "Vunac/Driver/Compile/IfaceStore.vuna"
and v_writeStates_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (mc2 : Driver_dIface.t_ModuleState Core.t_List) _u_ueffTok -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb_u_u485, dtb_u_u486) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_msNameOf dtb_u_u485)) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_writeStates_u_udirect nFs) nEnv) mc0) mc1) dtb_u_u486) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u487) -> (let dtb_u_u495 = ((((((v_writeStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u487) dtb_u_u485) _u_ueffTok) in (let dtb_u_u503 = ((((((v_writeStates_u_udirect nFs) nEnv) mc0) mc1) dtb_u_u486) _u_ueffTok) in (let dtb_u_u505 = (if (dtb_u_u495 > 0) then (dtb_u_u503 + 1) else dtb_u_u503) in dtb_u_u505)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u508 = 0 in dtb_u_u508)
  | _ -> failwith "DT: impossible branch"
))
