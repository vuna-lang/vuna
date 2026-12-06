open Vuna_runtime
# 45 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateObjectCodec = "module-state 1"

# 50 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateCodecOf = (fun (key : string) -> (String.concat "" [v_stateObjectCodec; "@"; key]))

# 54 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateTagDomain = (Base_dStore.v_storeObjectTag "module-state")

# 59 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateIdentityOf = (fun (identity : string) -> (Loader_dContentAddress.v_hashHex identity))

# 68 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateTagOf = (fun (identity : string) -> (String.concat "" [v_stateTagDomain; "/"; (v_stateIdentityOf identity)]))

# 73 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateFrameMatches = (fun (identity : string) (tag : string) (codec : string) (m : Loader_dClosureGraph.t_ClosureMod) -> (if (tag = (v_stateTagOf identity)) then (codec = (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) else false))

# 77 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_modNameOf = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmName)

# 81 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_modulePathOf = (fun (name : string) -> ((B_dData_dString.v_join "/") (Base_dLoc.v_splitOnDot name)))

# 85 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStatePathOf = (fun (dir : string) (m : Loader_dClosureGraph.t_ClosureMod) -> (String.concat "" [dir; "/"; (v_modulePathOf (m).Loader_dClosureGraph.f_ClosureMod_cmName); ".state"]))

# 89 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStateBaseDirEff = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosureGraph.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> ((Frontend_dPackages_dStateDir.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb__0))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dStateDir.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStateBaseDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosureGraph.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u17) -> (((Frontend_dPackages_dStateDir.v_pkgStateDirEff_u_udirect nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb_u_u17)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Frontend_dPackages_dStateDir.v_pkgStateDirEff_u_udirect nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStateDirEff = (fun (dtb_u_u18 : string) (dtb_u_u21 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u22 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u27 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u30 = ((((v_moduleStateBaseDirEff_u_udirect dtb_u_u18) dtb_u_u21) dtb_u_u22) dtb_u_u27) in (let dtb_u_u32 = ((Frontend_dPackages_dStateDir.v_pkgModulesDirOf dtb_u_u30) (dtb_u_u22).Loader_dClosureGraph.f_ClosureMod_cmPkgKey) in dtb_u_u32))))))

# 96 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStateDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u30 = ((((v_moduleStateBaseDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u32 = ((Frontend_dPackages_dStateDir.v_pkgModulesDirOf dtb_u_u30) (m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey) in dtb_u_u32)))

# 103 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStatePathEff = (fun (dtb_u_u34 : string) (dtb_u_u37 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u38 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u43 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u46 = ((((v_moduleStateDirEff_u_udirect dtb_u_u34) dtb_u_u37) dtb_u_u38) dtb_u_u43) in (let dtb_u_u48 = ((v_moduleStatePathOf dtb_u_u46) dtb_u_u38) in dtb_u_u48))))))

# 103 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStatePathEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u46 = ((((v_moduleStateDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u48 = ((v_moduleStatePathOf dtb_u_u46) m) in dtb_u_u48)))

# 110 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_ownModuleStatePathEff = (fun (dtb_u_u50 : string) (dtb_u_u51 : string) (dtb_u_u55 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u56 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u61 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u64 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect dtb_u_u50) dtb_u_u51) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u55)) dtb_u_u61) in (let dtb_u_u65 = ((Frontend_dPackages_dStateDir.v_pkgModulesDirOf dtb_u_u64) (dtb_u_u56).Loader_dClosureGraph.f_ClosureMod_cmPkgKey) in (let dtb_u_u66 = ((v_moduleStatePathOf dtb_u_u65) dtb_u_u56) in (let dtb_u_u74 = ((((Frontend_dPackages_dStateDir.v_ensureDirEff_u_udirect dtb_u_u50) ((String.length dtb_u_u66) + 2)) (Base_dLoc.v_parentOfPath dtb_u_u66)) dtb_u_u61) in (let dtb_u_u76 = dtb_u_u66 in dtb_u_u76)))))))))

# 110 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_ownModuleStatePathEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u64 = ((((Frontend_dPackages_dStateDir.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u65 = ((Frontend_dPackages_dStateDir.v_pkgModulesDirOf dtb_u_u64) (m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey) in (let dtb_u_u66 = ((v_moduleStatePathOf dtb_u_u65) m) in (let dtb_u_u74 = ((((Frontend_dPackages_dStateDir.v_ensureDirEff_u_udirect nFs) ((String.length dtb_u_u66) + 2)) (Base_dLoc.v_parentOfPath dtb_u_u66)) _u_ueffTok) in (let dtb_u_u76 = dtb_u_u66 in dtb_u_u76))))))

# 125 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateHeaderMatchesEff = (fun (dtb_u_u78 : string) (dtb_u_u79 : string) (dtb_u_u83 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u84 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u89 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u92 = ((((v_moduleStatePathEff_u_udirect dtb_u_u79) dtb_u_u83) dtb_u_u84) dtb_u_u89) in (let dtb_u_u100 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect dtb_u_u78) dtb_u_u79) dtb_u_u89) in (let dtb_u_u108 = ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.lookup") "vuna.cache") ((Base_dStore.v_storeReadHeaderEff dtb_u_u78) dtb_u_u92)) dtb_u_u89) in (let dtb_u_u110 = (match dtb_u_u108 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u112) -> (if ((((v_stateFrameMatches dtb_u_u100) (dtb_u_u112).Base_dStore.f_Header_hTag) (dtb_u_u112).Base_dStore.f_Header_hCodec) dtb_u_u84) then true else (let dtb_u_u113 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-header-mismatch "; (dtb_u_u84).Loader_dClosureGraph.f_ClosureMod_cmName; " expected="; (dtb_u_u84).Loader_dClosureGraph.f_ClosureMod_cmAddr; " got="; (dtb_u_u112).Base_dStore.f_Header_hCodec])) else 0) in false))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u114 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-header-missing "; (dtb_u_u84).Loader_dClosureGraph.f_ClosureMod_cmName; " "; (dtb_u_u84).Loader_dClosureGraph.f_ClosureMod_cmAddr; " path="; dtb_u_u92])) else 0) in false)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u110))))))))

# 125 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateHeaderMatchesEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u92 = ((((v_moduleStatePathEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u100 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u108 = ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.lookup") "vuna.cache") ((Base_dStore.v_storeReadHeaderEff nFs) dtb_u_u92)) _u_ueffTok) in (let dtb_u_u110 = (match dtb_u_u108 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u112) -> (if ((((v_stateFrameMatches dtb_u_u100) (dtb_u_u112).Base_dStore.f_Header_hTag) (dtb_u_u112).Base_dStore.f_Header_hCodec) m) then true else (let dtb_u_u113 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-header-mismatch "; (m).Loader_dClosureGraph.f_ClosureMod_cmName; " expected="; (m).Loader_dClosureGraph.f_ClosureMod_cmAddr; " got="; (dtb_u_u112).Base_dStore.f_Header_hCodec])) else 0) in false))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u114 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-header-missing "; (m).Loader_dClosureGraph.f_ClosureMod_cmName; " "; (m).Loader_dClosureGraph.f_ClosureMod_cmAddr; " path="; dtb_u_u92])) else 0) in false)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u110)))))

# 147 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_currentStateTagEff = (fun (dtb_u_u115 : string) (dtb_u_u116 : string) -> (Obj.repr ((fun (dtb_u_u124 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u127 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect dtb_u_u115) dtb_u_u116) dtb_u_u124) in (let dtb_u_u129 = (v_stateTagOf dtb_u_u127) in dtb_u_u129))))))

# 147 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_currentStateTagEff_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> (let dtb_u_u127 = (((Loader_dCompilerId.v_cacheTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u129 = (v_stateTagOf dtb_u_u127) in dtb_u_u129)))

# 180 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_decodeStateOfMod = (fun (tag : string) (m : Loader_dClosureGraph.t_ClosureMod) (raw : string) -> (match (Base_dStore.v_storeHeaderOfRaw raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> (if (if ((dtb__18).Base_dStore.f_Header_hTag = tag) then ((dtb__18).Base_dStore.f_Header_hCodec = (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) else false) then (match (((Base_dStore.v_storeDecode tag) (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> (Driver_dIface.v_decModuleStateComplete dtb__19)
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readStateOfModEff = (fun (dtb_u_u136 : string) (dtb_u_u137 : string) (dtb_u_u141 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u142 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u147 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u150 = ((((v_moduleStatePathEff_u_udirect dtb_u_u137) dtb_u_u141) dtb_u_u142) dtb_u_u147) in (let dtb_u_u158 = (((v_currentStateTagEff_u_udirect dtb_u_u136) dtb_u_u137) dtb_u_u147) in ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u163 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u166 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u136) dtb_u_u150) dtb_u_u163) in (if dtb_u_u166 then (let dtb_u_u174 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u136) dtb_u_u150) dtb_u_u163) in (let dtb_u_u176 = (((v_decodeStateOfMod dtb_u_u158) dtb_u_u142) dtb_u_u174) in dtb_u_u176)) else (let dtb_u_u179 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u179))))))) dtb_u_u147)))))))

# 193 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readStateOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u150 = ((((v_moduleStatePathEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u158 = (((v_currentStateTagEff_u_udirect nFs) nEnv) _u_ueffTok) in ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u163 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u166 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u150) dtb_u_u163) in (if dtb_u_u166 then (let dtb_u_u174 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u150) dtb_u_u163) in (let dtb_u_u176 = (((v_decodeStateOfMod dtb_u_u158) m) dtb_u_u174) in dtb_u_u176)) else (let dtb_u_u179 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u179))))))) _u_ueffTok))))

# 156 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateMissReasonEff = (fun (dtb_u_u181 : string) (dtb_u_u182 : string) (dtb_u_u186 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u187 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u192 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u195 = ((((v_moduleStatePathEff_u_udirect dtb_u_u182) dtb_u_u186) dtb_u_u187) dtb_u_u192) in (let dtb_u_u203 = (((v_currentStateTagEff_u_udirect dtb_u_u181) dtb_u_u182) dtb_u_u192) in (let dtb_u_u211 = (((Base_dStore.v_storeReadHeaderEff_u_udirect dtb_u_u181) dtb_u_u195) dtb_u_u192) in (match dtb_u_u211 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u213 = (B_dData_dMaybe.C_Maybe_Just ("no-iface")) in dtb_u_u213)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u215) -> (if ((dtb_u_u215).Base_dStore.f_Header_hTag = dtb_u_u203) then (if ((dtb_u_u215).Base_dStore.f_Header_hCodec = (v_stateCodecOf (dtb_u_u187).Loader_dClosureGraph.f_ClosureMod_cmAddr)) then (let dtb_u_u223 = (((((v_readStateOfModEff_u_udirect dtb_u_u181) dtb_u_u182) dtb_u_u186) dtb_u_u187) dtb_u_u192) in (let dtb_u_u225 = (match dtb_u_u223 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u227) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ("corrupt-payload"))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u225)) else (let dtb_u_u229 = (B_dData_dMaybe.C_Maybe_Just ("input-changed")) in dtb_u_u229)) else (if ((dtb_u_u215).Base_dStore.f_Header_hCodec = (v_stateCodecOf (dtb_u_u187).Loader_dClosureGraph.f_ClosureMod_cmAddr)) then (let dtb_u_u232 = (B_dData_dMaybe.C_Maybe_Just ("compiler-identity")) in dtb_u_u232) else (let dtb_u_u235 = (B_dData_dMaybe.C_Maybe_Just ("input-changed")) in dtb_u_u235)))
  | _ -> failwith "DT: impossible branch"
))))))))

# 156 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateMissReasonEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u195 = ((((v_moduleStatePathEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u203 = (((v_currentStateTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u211 = (((Base_dStore.v_storeReadHeaderEff_u_udirect nFs) dtb_u_u195) _u_ueffTok) in (match dtb_u_u211 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u213 = (B_dData_dMaybe.C_Maybe_Just ("no-iface")) in dtb_u_u213)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u215) -> (if ((dtb_u_u215).Base_dStore.f_Header_hTag = dtb_u_u203) then (if ((dtb_u_u215).Base_dStore.f_Header_hCodec = (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) then (let dtb_u_u223 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u225 = (match dtb_u_u223 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u227) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ("corrupt-payload"))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u225)) else (let dtb_u_u229 = (B_dData_dMaybe.C_Maybe_Just ("input-changed")) in dtb_u_u229)) else (if ((dtb_u_u215).Base_dStore.f_Header_hCodec = (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) then (let dtb_u_u232 = (B_dData_dMaybe.C_Maybe_Just ("compiler-identity")) in dtb_u_u232) else (let dtb_u_u235 = (B_dData_dMaybe.C_Maybe_Just ("input-changed")) in dtb_u_u235)))
  | _ -> failwith "DT: impossible branch"
)))))

# 225 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readPlannedState = (fun (dtb_u_u237 : string) (dtb_u_u238 : string) (dtb_u_u242 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u243 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u248 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u251 = (((((v_stateHeaderMatchesEff_u_udirect dtb_u_u237) dtb_u_u238) dtb_u_u242) dtb_u_u243) dtb_u_u248) in (if dtb_u_u251 then (let dtb_u_u259 = (((((v_readStateOfModEff_u_udirect dtb_u_u237) dtb_u_u238) dtb_u_u242) dtb_u_u243) dtb_u_u248) in (let dtb_u_u261 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u243).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u259 } in dtb_u_u261)) else (let dtb_u_u264 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u243).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u264)))))))

# 225 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readPlannedState_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u251 = (((((v_stateHeaderMatchesEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (if dtb_u_u251 then (let dtb_u_u259 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u261 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u259 } in dtb_u_u261)) else (let dtb_u_u264 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u264))))

# 236 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_readStateListPartialSeq = (fun (dtb_u_u266 : string) (dtb_u_u267 : string) (dtb_u_u271 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u272 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u272 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u273, dtb_u_u274) -> (Obj.repr ((fun (dtb_u_u279 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u282 = (((((v_readStateOfModEff_u_udirect dtb_u_u266) dtb_u_u267) dtb_u_u271) dtb_u_u273) dtb_u_u279) in (let dtb_u_u290 = (((((v_readStateListPartialSeq_u_udirect dtb_u_u266) dtb_u_u267) dtb_u_u271) dtb_u_u274) dtb_u_u279) in (let dtb_u_u292 = (match dtb_u_u282 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u290
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u294) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u294, dtb_u_u290))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u292))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u296 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u297 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u296))))
  | _ -> failwith "DT: impossible branch"
))
# 236 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
and v_readStateListPartialSeq_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u273, dtb_u_u274) -> (let dtb_u_u282 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u273) _u_ueffTok) in (let dtb_u_u290 = (((((v_readStateListPartialSeq_u_udirect nFs) nEnv) mc0) dtb_u_u274) _u_ueffTok) in (let dtb_u_u292 = (match dtb_u_u282 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u290
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u294) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u294, dtb_u_u290))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u292)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u296 = B_dData_dList.C_List_Nil in dtb_u_u296)
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_modImportsOf = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmImports)

# 251 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_modPair = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = m })

# 258 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_countStateHit = (fun (mc0 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__49; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__50 } -> (match dtb__50 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 254 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_countStateHits = (fun (mc0 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> ((v_countStateHit dtb__52) + (v_countStateHits dtb__53))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_lookupPlanned = (fun (mc0 : string) (mc1 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__54 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__56; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__57 } -> (if (dtb__56 = mc0) then dtb__57 else ((v_lookupPlanned mc0) dtb__55))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 262 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let[@tail_mod_cons] rec v_collectPlanned = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (mc1 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__58, dtb__59) -> (match ((v_lookupPlanned (dtb__58).Loader_dClosureGraph.f_ClosureMod_cmName) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (B_dData_dList.C_List__x58__x58_ (dtb__60, ((v_collectPlanned dtb__59) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_collectPlanned dtb__59) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readStateListPartialEff = (fun (dtb_u_u318 : string) (dtb_u_u319 : string) (dtb_u_u323 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u324 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match (((Loader_dClosureGraph.v_topoLayers v_modNameOf) v_modImportsOf) dtb_u_u324) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u325) -> ((((v_readStateListPartialSeq dtb_u_u318) dtb_u_u319) dtb_u_u323) dtb_u_u324)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u326) -> (let dtb_u_u327 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u326) in (Obj.repr ((fun (dtb_u_u332 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u336 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u335 : (string, Loader_dClosureGraph.t_ClosureMod) B_dData_dTuple.t_Tuple2) -> ((((v_readPlannedState dtb_u_u318) dtb_u_u319) dtb_u_u323) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u335))))) dtb_u_u327) dtb_u_u332) in (let dtb_u_u337 = (v_countStateHits dtb_u_u336) in (let dtb_u_u338 = ((B_dData_dList.v_length dtb_u_u336) - dtb_u_u337) in (let dtb_u_u339 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-plan hits="; (string_of_int dtb_u_u337); " miss="; (string_of_int dtb_u_u338)])) else 0) in (let dtb_u_u341 = ((v_collectPlanned dtb_u_u324) dtb_u_u336) in dtb_u_u341)))))))))
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readStateListPartialEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (((Loader_dClosureGraph.v_topoLayers v_modNameOf) v_modImportsOf) mods) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u325) -> (((((v_readStateListPartialSeq_u_udirect nFs) nEnv) ctx) mods) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u326) -> (let dtb_u_u327 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u326) in (let dtb_u_u336 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u335 : (string, Loader_dClosureGraph.t_ClosureMod) B_dData_dTuple.t_Tuple2) -> ((((v_readPlannedState nFs) nEnv) ctx) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u335))))) dtb_u_u327) _u_ueffTok) in (let dtb_u_u337 = (v_countStateHits dtb_u_u336) in (let dtb_u_u338 = ((B_dData_dList.v_length dtb_u_u336) - dtb_u_u337) in (let dtb_u_u339 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-plan hits="; (string_of_int dtb_u_u337); " miss="; (string_of_int dtb_u_u338)])) else 0) in (let dtb_u_u341 = ((v_collectPlanned mods) dtb_u_u336) in dtb_u_u341))))))
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_stateHeadersOkEff = (fun (dtb_u_u343 : string) (dtb_u_u344 : string) (dtb_u_u348 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u349 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u349 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u350, dtb_u_u351) -> (Obj.repr ((fun (dtb_u_u356 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u359 = (((((v_stateHeaderMatchesEff_u_udirect dtb_u_u343) dtb_u_u344) dtb_u_u348) dtb_u_u350) dtb_u_u356) in (if dtb_u_u359 then (((((v_stateHeadersOkEff_u_udirect dtb_u_u343) dtb_u_u344) dtb_u_u348) dtb_u_u351) dtb_u_u356) else (let dtb_u_u361 = false in dtb_u_u361))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u364 = true in (Obj.repr ((fun (dtb_u_u365 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u364))))
  | _ -> failwith "DT: impossible branch"
))
# 274 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
and v_stateHeadersOkEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u350, dtb_u_u351) -> (let dtb_u_u359 = (((((v_stateHeaderMatchesEff_u_udirect nFs) nEnv) mc0) dtb_u_u350) _u_ueffTok) in (if dtb_u_u359 then (((((v_stateHeadersOkEff_u_udirect nFs) nEnv) mc0) dtb_u_u351) _u_ueffTok) else (let dtb_u_u361 = false in dtb_u_u361)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u364 = true in dtb_u_u364)
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_readAllStatesEff = (fun (dtb_u_u366 : string) (dtb_u_u367 : string) (dtb_u_u371 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u372 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u372 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u373, dtb_u_u374) -> (Obj.repr ((fun (dtb_u_u379 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u382 = (((((v_readStateOfModEff_u_udirect dtb_u_u366) dtb_u_u367) dtb_u_u371) dtb_u_u373) dtb_u_u379) in (match dtb_u_u382 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u383 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-miss "; (dtb_u_u373).Loader_dClosureGraph.f_ClosureMod_cmName; " "; (dtb_u_u373).Loader_dClosureGraph.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u373).Loader_dClosureGraph.f_ClosureMod_cmPkg; " src="; (dtb_u_u373).Loader_dClosureGraph.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u384 = (Base_dCompilerObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u373).Loader_dClosureGraph.f_ClosureMod_cmName; ":"; (dtb_u_u373).Loader_dClosureGraph.f_ClosureMod_cmAddr])) in (let dtb_u_u392 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u379) in (let dtb_u_u394 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u394))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u396) -> (let dtb_u_u404 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u379) in (let dtb_u_u412 = (((((v_readAllStatesEff_u_udirect dtb_u_u366) dtb_u_u367) dtb_u_u371) dtb_u_u374) dtb_u_u379) in (let dtb_u_u414 = (match dtb_u_u412 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u416) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u396, dtb_u_u416))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u414)))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u418 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u419 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u418))))
  | _ -> failwith "DT: impossible branch"
))
# 281 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
and v_readAllStatesEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u373, dtb_u_u374) -> (let dtb_u_u382 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u373) _u_ueffTok) in (match dtb_u_u382 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u383 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-miss "; (dtb_u_u373).Loader_dClosureGraph.f_ClosureMod_cmName; " "; (dtb_u_u373).Loader_dClosureGraph.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u373).Loader_dClosureGraph.f_ClosureMod_cmPkg; " src="; (dtb_u_u373).Loader_dClosureGraph.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u384 = (Base_dCompilerObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u373).Loader_dClosureGraph.f_ClosureMod_cmName; ":"; (dtb_u_u373).Loader_dClosureGraph.f_ClosureMod_cmAddr])) in (let dtb_u_u392 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u394 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u394))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u396) -> (let dtb_u_u404 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u412 = (((((v_readAllStatesEff_u_udirect nFs) nEnv) mc0) dtb_u_u374) _u_ueffTok) in (let dtb_u_u414 = (match dtb_u_u412 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u416) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u396, dtb_u_u416))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u414)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u418 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in dtb_u_u418)
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readStateListInEff = (fun (dtb_u_u420 : string) (dtb_u_u421 : string) (dtb_u_u425 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u426 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u431 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u434 = (((((v_stateHeadersOkEff_u_udirect dtb_u_u420) dtb_u_u421) dtb_u_u425) dtb_u_u426) dtb_u_u431) in (if dtb_u_u434 then (((((v_readAllStatesEff_u_udirect dtb_u_u420) dtb_u_u421) dtb_u_u425) dtb_u_u426) dtb_u_u431) else (let dtb_u_u436 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u436)))))))

# 305 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readStateListInEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u434 = (((((v_stateHeadersOkEff_u_udirect nFs) nEnv) ctx) mods) _u_ueffTok) in (if dtb_u_u434 then (((((v_readAllStatesEff_u_udirect nFs) nEnv) ctx) mods) _u_ueffTok) else (let dtb_u_u436 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u436))))

# 315 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_writeStateOfModEff = (fun (dtb_u_u438 : string) (dtb_u_u439 : string) (dtb_u_u443 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u444 : Loader_dClosureGraph.t_ClosureMod) (dtb_u_u445 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun (dtb_u_u450 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u453 = (((((v_ownModuleStatePathEff_u_udirect dtb_u_u438) dtb_u_u439) dtb_u_u443) dtb_u_u444) dtb_u_u450) in (let dtb_u_u461 = (((v_currentStateTagEff_u_udirect dtb_u_u438) dtb_u_u439) dtb_u_u450) in (let dtb_u_u467 = Obj.obj ((if ((B_dData_dList.v_length (Driver_dIface.v_msDefLocsOf dtb_u_u445)) > 0) then (let dtb_u_u470 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u471 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u470)))) else ((((v_readStateOfModEff dtb_u_u438) dtb_u_u439) dtb_u_u443) dtb_u_u444))) in (let dtb_u_u472 = (dtb_u_u467 dtb_u_u450) in (let dtb_u_u473 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u472) dtb_u_u445) in ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u438) dtb_u_u461) (v_stateCodecOf (dtb_u_u444).Loader_dClosureGraph.f_ClosureMod_cmAddr)) dtb_u_u453) (Driver_dIface.v_encModuleState dtb_u_u473))) dtb_u_u450))))))))))

# 315 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_writeStateOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) (st : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u453 = (((((v_ownModuleStatePathEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u461 = (((v_currentStateTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u467 = Obj.obj ((if ((B_dData_dList.v_length (Driver_dIface.v_msDefLocsOf st)) > 0) then (let dtb_u_u470 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u471 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u470)))) else ((((v_readStateOfModEff nFs) nEnv) ctx) m))) in (let dtb_u_u472 = (dtb_u_u467 _u_ueffTok) in (let dtb_u_u473 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u472) st) in ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) dtb_u_u461) (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) dtb_u_u453) (Driver_dIface.v_encModuleState dtb_u_u473))) _u_ueffTok)))))))

# 326 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_writeStates = (fun (dtb_u_u474 : string) (dtb_u_u475 : string) (dtb_u_u479 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u480 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (dtb_u_u481 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match dtb_u_u481 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u482, dtb_u_u483) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_msNameOf dtb_u_u482)) dtb_u_u480) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_writeStates dtb_u_u474) dtb_u_u475) dtb_u_u479) dtb_u_u480) dtb_u_u483)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u484) -> (Obj.repr ((fun (dtb_u_u489 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u492 = ((((((v_writeStateOfModEff_u_udirect dtb_u_u474) dtb_u_u475) dtb_u_u479) dtb_u_u484) dtb_u_u482) dtb_u_u489) in (let dtb_u_u500 = ((((((v_writeStates_u_udirect dtb_u_u474) dtb_u_u475) dtb_u_u479) dtb_u_u480) dtb_u_u483) dtb_u_u489) in (let dtb_u_u502 = (if (dtb_u_u492 > 0) then (dtb_u_u500 + 1) else dtb_u_u500) in dtb_u_u502))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u505 = 0 in (Obj.repr ((fun (dtb_u_u506 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u505))))
  | _ -> failwith "DT: impossible branch"
))
# 326 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
and v_writeStates_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u482, dtb_u_u483) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_msNameOf dtb_u_u482)) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_writeStates_u_udirect nFs) nEnv) mc0) mc1) dtb_u_u483) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u484) -> (let dtb_u_u492 = ((((((v_writeStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u484) dtb_u_u482) _u_ueffTok) in (let dtb_u_u500 = ((((((v_writeStates_u_udirect nFs) nEnv) mc0) mc1) dtb_u_u483) _u_ueffTok) in (let dtb_u_u502 = (if (dtb_u_u492 > 0) then (dtb_u_u500 + 1) else dtb_u_u500) in dtb_u_u502)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u505 = 0 in dtb_u_u505)
  | _ -> failwith "DT: impossible branch"
))
