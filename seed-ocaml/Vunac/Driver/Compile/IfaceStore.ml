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

# 185 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_decodeStateOfMod = (fun (tag : string) (m : Loader_dClosureGraph.t_ClosureMod) (raw : string) -> (match (Base_dStore.v_storeHeaderOfRaw raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> (if (if ((dtb__18).Base_dStore.f_Header_hTag = tag) then ((dtb__18).Base_dStore.f_Header_hCodec = (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) else false) then (match (((Base_dStore.v_storeDecode tag) (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> (((Base_dCompilerObs.v_obsSpan "vuna.cache.decode") "vuna.cache") (fun (_u : int) -> (Driver_dIface.v_decModuleStateComplete dtb__19)))
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 198 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readStateOfModEff = (fun (dtb_u_u137 : string) (dtb_u_u138 : string) (dtb_u_u142 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u143 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u148 -> (let dtb_u_u151 = ((((v_moduleStatePathEff_u_udirect dtb_u_u138) dtb_u_u142) dtb_u_u143) dtb_u_u148) in (let dtb_u_u159 = (((v_currentStateTagEff_u_udirect dtb_u_u137) dtb_u_u138) dtb_u_u148) in ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun dtb_u_u164 -> (let dtb_u_u167 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u137) dtb_u_u151) dtb_u_u164) in (if dtb_u_u167 then (let dtb_u_u175 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u137) dtb_u_u151) dtb_u_u164) in (let dtb_u_u177 = (((v_decodeStateOfMod dtb_u_u159) dtb_u_u143) dtb_u_u175) in dtb_u_u177)) else (let dtb_u_u180 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u180))))))) dtb_u_u148)))))))

# 198 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readStateOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u151 = ((((v_moduleStatePathEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u159 = (((v_currentStateTagEff_u_udirect nFs) nEnv) _u_ueffTok) in ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun dtb_u_u164 -> (let dtb_u_u167 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u151) dtb_u_u164) in (if dtb_u_u167 then (let dtb_u_u175 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u151) dtb_u_u164) in (let dtb_u_u177 = (((v_decodeStateOfMod dtb_u_u159) m) dtb_u_u175) in dtb_u_u177)) else (let dtb_u_u180 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u180))))))) _u_ueffTok))))

# 158 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_stateMissReasonEff = (fun (dtb_u_u182 : string) (dtb_u_u183 : string) (dtb_u_u187 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u188 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u193 -> (let dtb_u_u196 = ((((v_moduleStatePathEff_u_udirect dtb_u_u183) dtb_u_u187) dtb_u_u188) dtb_u_u193) in (let dtb_u_u204 = (((v_currentStateTagEff_u_udirect dtb_u_u182) dtb_u_u183) dtb_u_u193) in (let dtb_u_u212 = (((Base_dStore.v_storeReadHeaderEff_u_udirect dtb_u_u182) dtb_u_u196) dtb_u_u193) in (match dtb_u_u212 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u214 = (B_dData_dMaybe.C_Maybe_Just ("no-iface")) in dtb_u_u214)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u216) -> (if ((dtb_u_u216).Base_dStore.f_Header_hTag = dtb_u_u204) then (if ((dtb_u_u216).Base_dStore.f_Header_hCodec = (v_stateCodecOf (dtb_u_u188).Loader_dClosureGraph.f_ClosureMod_cmAddr)) then (let dtb_u_u224 = (((((v_readStateOfModEff_u_udirect dtb_u_u182) dtb_u_u183) dtb_u_u187) dtb_u_u188) dtb_u_u193) in (let dtb_u_u226 = (match dtb_u_u224 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u228) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ("corrupt-payload"))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u226)) else (let dtb_u_u230 = (B_dData_dMaybe.C_Maybe_Just ("input-changed")) in dtb_u_u230)) else (if ((dtb_u_u216).Base_dStore.f_Header_hCodec = (v_stateCodecOf (dtb_u_u188).Loader_dClosureGraph.f_ClosureMod_cmAddr)) then (let dtb_u_u233 = (B_dData_dMaybe.C_Maybe_Just ("compiler-identity")) in dtb_u_u233) else (let dtb_u_u236 = (B_dData_dMaybe.C_Maybe_Just ("input-changed")) in dtb_u_u236)))
  | _ -> failwith "DT: impossible branch"
))))))))

# 158 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_stateMissReasonEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u196 = ((((v_moduleStatePathEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u204 = (((v_currentStateTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u212 = (((Base_dStore.v_storeReadHeaderEff_u_udirect nFs) dtb_u_u196) _u_ueffTok) in (match dtb_u_u212 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u214 = (B_dData_dMaybe.C_Maybe_Just ("no-iface")) in dtb_u_u214)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u216) -> (if ((dtb_u_u216).Base_dStore.f_Header_hTag = dtb_u_u204) then (if ((dtb_u_u216).Base_dStore.f_Header_hCodec = (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) then (let dtb_u_u224 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u226 = (match dtb_u_u224 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u228) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ("corrupt-payload"))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u226)) else (let dtb_u_u230 = (B_dData_dMaybe.C_Maybe_Just ("input-changed")) in dtb_u_u230)) else (if ((dtb_u_u216).Base_dStore.f_Header_hCodec = (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) then (let dtb_u_u233 = (B_dData_dMaybe.C_Maybe_Just ("compiler-identity")) in dtb_u_u233) else (let dtb_u_u236 = (B_dData_dMaybe.C_Maybe_Just ("input-changed")) in dtb_u_u236)))
  | _ -> failwith "DT: impossible branch"
)))))

# 230 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readPlannedState = (fun (dtb_u_u238 : string) (dtb_u_u239 : string) (dtb_u_u243 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u244 : Loader_dClosureGraph.t_ClosureMod) -> (Obj.repr ((fun dtb_u_u249 -> (let dtb_u_u252 = (((((v_stateHeaderMatchesEff_u_udirect dtb_u_u238) dtb_u_u239) dtb_u_u243) dtb_u_u244) dtb_u_u249) in (if dtb_u_u252 then (let dtb_u_u260 = (((((v_readStateOfModEff_u_udirect dtb_u_u238) dtb_u_u239) dtb_u_u243) dtb_u_u244) dtb_u_u249) in (let dtb_u_u262 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u244).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u260 } in dtb_u_u262)) else (let dtb_u_u265 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u244).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u265)))))))

# 230 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readPlannedState_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) _u_ueffTok -> (let dtb_u_u252 = (((((v_stateHeaderMatchesEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (if dtb_u_u252 then (let dtb_u_u260 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u262 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u260 } in dtb_u_u262)) else (let dtb_u_u265 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u265))))

# 241 "Vunac/Driver/Compile/IfaceStore.vuna"
let rec v_readStateListPartialSeq = (fun (dtb_u_u267 : string) (dtb_u_u268 : string) (dtb_u_u272 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u273 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match dtb_u_u273 with
  | Core.C_List__x58__x58_ (dtb_u_u274, dtb_u_u275) -> (Obj.repr ((fun dtb_u_u280 -> (let dtb_u_u283 = (((((v_readStateOfModEff_u_udirect dtb_u_u267) dtb_u_u268) dtb_u_u272) dtb_u_u274) dtb_u_u280) in (let dtb_u_u291 = (((((v_readStateListPartialSeq_u_udirect dtb_u_u267) dtb_u_u268) dtb_u_u272) dtb_u_u275) dtb_u_u280) in (let dtb_u_u293 = (match dtb_u_u283 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u291
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u295) -> (Core.C_List__x58__x58_ (dtb_u_u295, dtb_u_u291))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u293))))))
  | Core.C_List_Nil -> (let dtb_u_u297 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u298 -> dtb_u_u297))))
  | _ -> failwith "DT: impossible branch"
))
# 241 "Vunac/Driver/Compile/IfaceStore.vuna"
and v_readStateListPartialSeq_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u274, dtb_u_u275) -> (let dtb_u_u283 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u274) _u_ueffTok) in (let dtb_u_u291 = (((((v_readStateListPartialSeq_u_udirect nFs) nEnv) mc0) dtb_u_u275) _u_ueffTok) in (let dtb_u_u293 = (match dtb_u_u283 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u291
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u295) -> (Core.C_List__x58__x58_ (dtb_u_u295, dtb_u_u291))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u293)))
  | Core.C_List_Nil -> (let dtb_u_u297 = Core.C_List_Nil in dtb_u_u297)
  | _ -> failwith "DT: impossible branch"
))

# 253 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_modImportsOf = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (m).Loader_dClosureGraph.f_ClosureMod_cmImports)

# 256 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_modPair = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosureGraph.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = m })

# 263 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_countStateHit = (fun (mc0 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__49; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__50 } -> (match dtb__50 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 259 "Vunac/Driver/Compile/IfaceStore.vuna"
let rec v_countStateHits = (fun (mc0 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__52, dtb__53) -> ((v_countStateHit dtb__52) + (v_countStateHits dtb__53))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vunac/Driver/Compile/IfaceStore.vuna"
let rec v_lookupPlanned = (fun (mc0 : string) (mc1 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__54 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__56; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__57 } -> (if (dtb__56 = mc0) then dtb__57 else ((v_lookupPlanned mc0) dtb__55))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 267 "Vunac/Driver/Compile/IfaceStore.vuna"
let[@tail_mod_cons] rec v_collectPlanned = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (mc1 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__58, dtb__59) -> (match ((v_lookupPlanned (dtb__58).Loader_dClosureGraph.f_ClosureMod_cmName) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (Core.C_List__x58__x58_ (dtb__60, ((v_collectPlanned dtb__59) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_collectPlanned dtb__59) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readStateListPartialEff = (fun (dtb_u_u319 : string) (dtb_u_u320 : string) (dtb_u_u324 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u325 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match (((Loader_dClosureGraph.v_topoLayers v_modNameOf) v_modImportsOf) dtb_u_u325) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u326) -> ((((v_readStateListPartialSeq dtb_u_u319) dtb_u_u320) dtb_u_u324) dtb_u_u325)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u327) -> (let dtb_u_u328 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u327) in (Obj.repr ((fun dtb_u_u333 -> (let dtb_u_u337 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u336 : (string, Loader_dClosureGraph.t_ClosureMod) B_dData_dTuple.t_Tuple2) -> ((((v_readPlannedState dtb_u_u319) dtb_u_u320) dtb_u_u324) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u336))))) dtb_u_u328) dtb_u_u333) in (let dtb_u_u338 = (v_countStateHits dtb_u_u337) in (let dtb_u_u339 = ((B_dData_dList.v_length dtb_u_u337) - dtb_u_u338) in (let dtb_u_u340 = (if ((dtp_log_on 2) "Vunac.Driver.Compile.IfaceStore") then (((dtp_log_emit 2) "Vunac.Driver.Compile.IfaceStore") (String.concat "" ["iface-plan hits="; (string_of_int dtb_u_u338); " miss="; (string_of_int dtb_u_u339)])) else 0) in (let dtb_u_u342 = ((v_collectPlanned dtb_u_u325) dtb_u_u337) in dtb_u_u342)))))))))
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readStateListPartialEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match (((Loader_dClosureGraph.v_topoLayers v_modNameOf) v_modImportsOf) mods) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u326) -> (((((v_readStateListPartialSeq_u_udirect nFs) nEnv) ctx) mods) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u327) -> (let dtb_u_u328 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u327) in (let dtb_u_u337 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u336 : (string, Loader_dClosureGraph.t_ClosureMod) B_dData_dTuple.t_Tuple2) -> ((((v_readPlannedState nFs) nEnv) ctx) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u336))))) dtb_u_u328) _u_ueffTok) in (let dtb_u_u338 = (v_countStateHits dtb_u_u337) in (let dtb_u_u339 = ((B_dData_dList.v_length dtb_u_u337) - dtb_u_u338) in (let dtb_u_u340 = (if ((dtp_log_on 2) "Vunac.Driver.Compile.IfaceStore") then (((dtp_log_emit 2) "Vunac.Driver.Compile.IfaceStore") (String.concat "" ["iface-plan hits="; (string_of_int dtb_u_u338); " miss="; (string_of_int dtb_u_u339)])) else 0) in (let dtb_u_u342 = ((v_collectPlanned mods) dtb_u_u337) in dtb_u_u342))))))
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_ctxOwnsBuiltin = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb__65) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> ((B_dData_dList.v_memName "Core") dtb__66)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 289 "Vunac/Driver/Compile/IfaceStore.vuna"
let rec v_stateHeadersOkEff = (fun (dtb_u_u347 : string) (dtb_u_u348 : string) (dtb_u_u352 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u353 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match dtb_u_u353 with
  | Core.C_List__x58__x58_ (dtb_u_u354, dtb_u_u355) -> (if (if (Builtin.v_isBuiltinModule (dtb_u_u354).Loader_dClosureGraph.f_ClosureMod_cmName) then (Core.v_not (v_ctxOwnsBuiltin dtb_u_u352)) else false) then ((((v_stateHeadersOkEff dtb_u_u347) dtb_u_u348) dtb_u_u352) dtb_u_u355) else (Obj.repr ((fun dtb_u_u360 -> (let dtb_u_u363 = (((((v_stateHeaderMatchesEff_u_udirect dtb_u_u347) dtb_u_u348) dtb_u_u352) dtb_u_u354) dtb_u_u360) in (if dtb_u_u363 then (((((v_stateHeadersOkEff_u_udirect dtb_u_u347) dtb_u_u348) dtb_u_u352) dtb_u_u355) dtb_u_u360) else (let dtb_u_u365 = false in dtb_u_u365)))))))
  | Core.C_List_Nil -> (let dtb_u_u368 = true in (Obj.repr ((fun dtb_u_u369 -> dtb_u_u368))))
  | _ -> failwith "DT: impossible branch"
))
# 289 "Vunac/Driver/Compile/IfaceStore.vuna"
and v_stateHeadersOkEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u354, dtb_u_u355) -> (if (if (Builtin.v_isBuiltinModule (dtb_u_u354).Loader_dClosureGraph.f_ClosureMod_cmName) then (Core.v_not (v_ctxOwnsBuiltin mc0)) else false) then (((((v_stateHeadersOkEff_u_udirect nFs) nEnv) mc0) dtb_u_u355) _u_ueffTok) else (let dtb_u_u363 = (((((v_stateHeaderMatchesEff_u_udirect nFs) nEnv) mc0) dtb_u_u354) _u_ueffTok) in (if dtb_u_u363 then (((((v_stateHeadersOkEff_u_udirect nFs) nEnv) mc0) dtb_u_u355) _u_ueffTok) else (let dtb_u_u365 = false in dtb_u_u365))))
  | Core.C_List_Nil -> (let dtb_u_u368 = true in dtb_u_u368)
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vunac/Driver/Compile/IfaceStore.vuna"
let rec v_readAllStatesEff = (fun (dtb_u_u370 : string) (dtb_u_u371 : string) (dtb_u_u375 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u376 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (match dtb_u_u376 with
  | Core.C_List__x58__x58_ (dtb_u_u377, dtb_u_u378) -> (if (if (Builtin.v_isBuiltinModule (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmName) then (Core.v_not (v_ctxOwnsBuiltin dtb_u_u375)) else false) then ((((v_readAllStatesEff dtb_u_u370) dtb_u_u371) dtb_u_u375) dtb_u_u378) else (Obj.repr ((fun dtb_u_u383 -> (let dtb_u_u386 = (((((v_readStateOfModEff_u_udirect dtb_u_u370) dtb_u_u371) dtb_u_u375) dtb_u_u377) dtb_u_u383) in (match dtb_u_u386 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u387 = (if ((dtp_log_on 3) "Vunac.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vunac.Driver.Compile.IfaceStore") (String.concat "" ["iface-miss "; (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmName; " "; (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmPkg; " src="; (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u388 = (Base_dCompilerObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmName; ":"; (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmAddr])) in (let dtb_u_u396 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u383) in (let dtb_u_u398 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u398))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u400) -> (let dtb_u_u408 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u383) in (let dtb_u_u416 = (((((v_readAllStatesEff_u_udirect dtb_u_u370) dtb_u_u371) dtb_u_u375) dtb_u_u378) dtb_u_u383) in (let dtb_u_u418 = (match dtb_u_u416 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u420) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb_u_u400, dtb_u_u420))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u418)))
  | _ -> failwith "DT: impossible branch"
))))))
  | Core.C_List_Nil -> (let dtb_u_u422 = (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u423 -> dtb_u_u422))))
  | _ -> failwith "DT: impossible branch"
))
# 299 "Vunac/Driver/Compile/IfaceStore.vuna"
and v_readAllStatesEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u377, dtb_u_u378) -> (if (if (Builtin.v_isBuiltinModule (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmName) then (Core.v_not (v_ctxOwnsBuiltin mc0)) else false) then (((((v_readAllStatesEff_u_udirect nFs) nEnv) mc0) dtb_u_u378) _u_ueffTok) else (let dtb_u_u386 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u377) _u_ueffTok) in (match dtb_u_u386 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u387 = (if ((dtp_log_on 3) "Vunac.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vunac.Driver.Compile.IfaceStore") (String.concat "" ["iface-miss "; (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmName; " "; (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmPkg; " src="; (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u388 = (Base_dCompilerObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmName; ":"; (dtb_u_u377).Loader_dClosureGraph.f_ClosureMod_cmAddr])) in (let dtb_u_u396 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u398 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u398))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u400) -> (let dtb_u_u408 = (((Base_dCompilerObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u416 = (((((v_readAllStatesEff_u_udirect nFs) nEnv) mc0) dtb_u_u378) _u_ueffTok) in (let dtb_u_u418 = (match dtb_u_u416 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u420) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb_u_u400, dtb_u_u420))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u418)))
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> (let dtb_u_u422 = (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil)) in dtb_u_u422)
  | _ -> failwith "DT: impossible branch"
))

# 326 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readStateListInEff = (fun (dtb_u_u424 : string) (dtb_u_u425 : string) (dtb_u_u429 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u430 : Loader_dClosureGraph.t_ClosureMod Core.t_List) -> (Obj.repr ((fun dtb_u_u435 -> (let dtb_u_u438 = (((((v_stateHeadersOkEff_u_udirect dtb_u_u424) dtb_u_u425) dtb_u_u429) dtb_u_u430) dtb_u_u435) in (if dtb_u_u438 then (((((v_readAllStatesEff_u_udirect dtb_u_u424) dtb_u_u425) dtb_u_u429) dtb_u_u430) dtb_u_u435) else (let dtb_u_u440 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u440)))))))

# 326 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_readStateListInEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosureGraph.t_ClosureMod Core.t_List) _u_ueffTok -> (let dtb_u_u438 = (((((v_stateHeadersOkEff_u_udirect nFs) nEnv) ctx) mods) _u_ueffTok) in (if dtb_u_u438 then (((((v_readAllStatesEff_u_udirect nFs) nEnv) ctx) mods) _u_ueffTok) else (let dtb_u_u440 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u440))))

# 336 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_writeStateOfModEff = (fun (dtb_u_u442 : string) (dtb_u_u443 : string) (dtb_u_u447 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u448 : Loader_dClosureGraph.t_ClosureMod) (dtb_u_u449 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun dtb_u_u454 -> (let dtb_u_u457 = (((((v_ownModuleStatePathEff_u_udirect dtb_u_u442) dtb_u_u443) dtb_u_u447) dtb_u_u448) dtb_u_u454) in (let dtb_u_u465 = (((v_currentStateTagEff_u_udirect dtb_u_u442) dtb_u_u443) dtb_u_u454) in (let dtb_u_u471 = Obj.obj ((if ((B_dData_dList.v_length (Driver_dIface.v_msDefLocsOf dtb_u_u449)) > 0) then (let dtb_u_u474 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u475 -> dtb_u_u474)))) else ((((v_readStateOfModEff dtb_u_u442) dtb_u_u443) dtb_u_u447) dtb_u_u448))) in (let dtb_u_u476 = (dtb_u_u471 dtb_u_u454) in (let dtb_u_u477 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u476) dtb_u_u449) in ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u442) dtb_u_u465) (v_stateCodecOf (dtb_u_u448).Loader_dClosureGraph.f_ClosureMod_cmAddr)) dtb_u_u457) (Driver_dIface.v_encModuleState dtb_u_u477))) dtb_u_u454))))))))))

# 336 "Vunac/Driver/Compile/IfaceStore.vuna"
let v_writeStateOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosureGraph.t_ClosureMod) (st : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u457 = (((((v_ownModuleStatePathEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u465 = (((v_currentStateTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u471 = Obj.obj ((if ((B_dData_dList.v_length (Driver_dIface.v_msDefLocsOf st)) > 0) then (let dtb_u_u474 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u475 -> dtb_u_u474)))) else ((((v_readStateOfModEff nFs) nEnv) ctx) m))) in (let dtb_u_u476 = (dtb_u_u471 _u_ueffTok) in (let dtb_u_u477 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u476) st) in ((((Base_dCompilerObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) dtb_u_u465) (v_stateCodecOf (m).Loader_dClosureGraph.f_ClosureMod_cmAddr)) dtb_u_u457) (Driver_dIface.v_encModuleState dtb_u_u477))) _u_ueffTok)))))))

# 347 "Vunac/Driver/Compile/IfaceStore.vuna"
let rec v_writeStates = (fun (dtb_u_u478 : string) (dtb_u_u479 : string) (dtb_u_u483 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u484 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (dtb_u_u485 : Driver_dIface.t_ModuleState Core.t_List) -> (match dtb_u_u485 with
  | Core.C_List__x58__x58_ (dtb_u_u486, dtb_u_u487) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_msNameOf dtb_u_u486)) dtb_u_u484) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_writeStates dtb_u_u478) dtb_u_u479) dtb_u_u483) dtb_u_u484) dtb_u_u487)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u488) -> (Obj.repr ((fun dtb_u_u493 -> (let dtb_u_u496 = ((((((v_writeStateOfModEff_u_udirect dtb_u_u478) dtb_u_u479) dtb_u_u483) dtb_u_u488) dtb_u_u486) dtb_u_u493) in (let dtb_u_u504 = ((((((v_writeStates_u_udirect dtb_u_u478) dtb_u_u479) dtb_u_u483) dtb_u_u484) dtb_u_u487) dtb_u_u493) in (let dtb_u_u506 = (if (dtb_u_u496 > 0) then (dtb_u_u504 + 1) else dtb_u_u504) in dtb_u_u506))))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u509 = 0 in (Obj.repr ((fun dtb_u_u510 -> dtb_u_u509))))
  | _ -> failwith "DT: impossible branch"
))
# 347 "Vunac/Driver/Compile/IfaceStore.vuna"
and v_writeStates_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosureGraph.t_ClosureMod Core.t_List) (mc2 : Driver_dIface.t_ModuleState Core.t_List) _u_ueffTok -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb_u_u486, dtb_u_u487) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_msNameOf dtb_u_u486)) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_writeStates_u_udirect nFs) nEnv) mc0) mc1) dtb_u_u487) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u488) -> (let dtb_u_u496 = ((((((v_writeStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u488) dtb_u_u486) _u_ueffTok) in (let dtb_u_u504 = ((((((v_writeStates_u_udirect nFs) nEnv) mc0) mc1) dtb_u_u487) _u_ueffTok) in (let dtb_u_u506 = (if (dtb_u_u496 > 0) then (dtb_u_u504 + 1) else dtb_u_u504) in dtb_u_u506)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u509 = 0 in dtb_u_u509)
  | _ -> failwith "DT: impossible branch"
))
