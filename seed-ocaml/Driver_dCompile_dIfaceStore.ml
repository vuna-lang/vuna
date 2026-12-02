open Vuna_runtime
# 42 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_ifaceObjectCodec = "module-iface 6"

# 45 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_modNameOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 57 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStateDirEff = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb__0))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStateDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u7) -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb_u_u7))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleIfaceDirEff = (fun (dtb_u_u8 : string) (dtb_u_u11 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u12 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u17 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u20 = ((((v_moduleStateDirEff_u_udirect dtb_u_u8) dtb_u_u11) dtb_u_u12) dtb_u_u17) in (let dtb_u_u22 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u20) in dtb_u_u22))))))

# 64 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleIfaceDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u20 = ((((v_moduleStateDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u22 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u20) in dtb_u_u22)))

# 71 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_ownIfaceDirEff = (fun (dtb_u_u24 : string) (dtb_u_u25 : string) (dtb_u_u29 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u34 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u37 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u24) dtb_u_u25) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u29)) dtb_u_u34) in (let dtb_u_u38 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u37) in (let dtb_u_u46 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u24) dtb_u_u38) dtb_u_u34) in (let dtb_u_u48 = dtb_u_u38 in dtb_u_u48))))))))

# 71 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_ownIfaceDirEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u37 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u38 = (Frontend_dPackages_dState.v_ifaceDirOf dtb_u_u37) in (let dtb_u_u46 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) dtb_u_u38) _u_ueffTok) in (let dtb_u_u48 = dtb_u_u38 in dtb_u_u48)))))

# 82 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_ownCoreDirEff = (fun (dtb_u_u50 : string) (dtb_u_u51 : string) (dtb_u_u55 : Frontend_dPackages_dPkg.t_PackageContext) -> (Obj.repr ((fun (dtb_u_u60 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u63 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u50) dtb_u_u51) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u55)) dtb_u_u60) in (let dtb_u_u64 = (Frontend_dPackages_dState.v_coreDirOf dtb_u_u63) in (let dtb_u_u72 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u50) dtb_u_u64) dtb_u_u60) in (let dtb_u_u74 = dtb_u_u64 in dtb_u_u74))))))))

# 82 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_ownCoreDirEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) _u_ueffTok -> (let dtb_u_u63 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u64 = (Frontend_dPackages_dState.v_coreDirOf dtb_u_u63) in (let dtb_u_u72 = (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) dtb_u_u64) _u_ueffTok) in (let dtb_u_u74 = dtb_u_u64 in dtb_u_u74)))))

# 97 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_coreAddrOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (Loader_dAddr.v_addrOf (B_dData_dList.C_List__x58__x58_ ("core", (B_dData_dList.C_List__x58__x58_ (Driver_dCache.v_coreObjectCodec, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosure.f_ClosureMod_cmAddr, B_dData_dList.C_List_Nil))))))))

# 101 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_coreWriteEnabled = (fun (dtb_u_u77 : string) -> (Obj.repr ((fun (dtb_u_u84 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u87 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u77) "VUNA_CORE_WRITE") dtb_u_u84) in (let dtb_u_u89 = (dtb_u_u87 <> "0") in dtb_u_u89))))))

# 101 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_coreWriteEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u87 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CORE_WRITE") _u_ueffTok) in (let dtb_u_u89 = (dtb_u_u87 <> "0") in dtb_u_u89)))

# 108 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_coreSelfTestRequested = (fun (dtb_u_u91 : string) -> (Obj.repr ((fun (dtb_u_u98 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u101 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u91) "VUNA_CORE_SELFTEST") dtb_u_u98) in (let dtb_u_u103 = (dtb_u_u101 = "1") in dtb_u_u103))))))

# 108 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_coreSelfTestRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u101 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CORE_SELFTEST") _u_ueffTok) in (let dtb_u_u103 = (dtb_u_u101 = "1") in dtb_u_u103)))

# 115 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_coreRoundtripOk = (fun (payload : string) -> (match (Driver_dCache.v_decCoreObjectComplete payload) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> (((Driver_dCache.v_encCoreObject (B_dData_dPair.v_firstOf dtb__15)) (B_dData_dPair.v_secondOf dtb__15)) = payload)
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_writeCoreObjectEff = (fun (dtb_u_u107 : string) (dtb_u_u108 : string) (dtb_u_u112 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u113 : Loader_dClosure.t_ClosureMod) (dtb_u_u114 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u119 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u122 = ((v_coreWriteEnabled_u_udirect dtb_u_u108) dtb_u_u119) in (if (B_dData_dBool.v_not dtb_u_u122) then (let dtb_u_u124 = 0 in dtb_u_u124) else (let dtb_u_u133 = ((v_coreSelfTestRequested_u_udirect dtb_u_u108) dtb_u_u119) in (let dtb_u_u134 = ((Driver_dCache.v_encCoreObject (Driver_dIface.v_miCachedOf dtb_u_u114)) (Driver_dIface.v_miDefLocsOf dtb_u_u114)) in (let dtb_u_u135 = (if dtb_u_u133 then (v_coreRoundtripOk dtb_u_u134) else true) in (let dtb_u_u136 = (if dtb_u_u135 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") ("core-selftest=mismatch " ^ (Driver_dIface.v_miNameOf dtb_u_u114))) else 0)) in (let dtb_u_u137 = (if dtb_u_u135 then 0 else ((Base_dObs.v_obsCounter "vuna.counter.core.selftest.mismatch") 1)) in (if (B_dData_dBool.v_not dtb_u_u135) then (let dtb_u_u139 = 0 in dtb_u_u139) else (let dtb_u_u148 = ((((v_ownCoreDirEff_u_udirect dtb_u_u107) dtb_u_u108) dtb_u_u112) dtb_u_u119) in ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u107) (Base_dStore.v_storeObjectTag "core")) Driver_dCache.v_coreObjectCodec) (String.concat "" [dtb_u_u148; "/"; (v_coreAddrOf dtb_u_u113)])) dtb_u_u134))) dtb_u_u119))))))))))))))

# 122 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_writeCoreObjectEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) (mi : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u122 = ((v_coreWriteEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u122) then (let dtb_u_u124 = 0 in dtb_u_u124) else (let dtb_u_u133 = ((v_coreSelfTestRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u134 = ((Driver_dCache.v_encCoreObject (Driver_dIface.v_miCachedOf mi)) (Driver_dIface.v_miDefLocsOf mi)) in (let dtb_u_u135 = (if dtb_u_u133 then (v_coreRoundtripOk dtb_u_u134) else true) in (let dtb_u_u136 = (if dtb_u_u135 then 0 else (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") ("core-selftest=mismatch " ^ (Driver_dIface.v_miNameOf mi))) else 0)) in (let dtb_u_u137 = (if dtb_u_u135 then 0 else ((Base_dObs.v_obsCounter "vuna.counter.core.selftest.mismatch") 1)) in (if (B_dData_dBool.v_not dtb_u_u135) then (let dtb_u_u139 = 0 in dtb_u_u139) else (let dtb_u_u148 = ((((v_ownCoreDirEff_u_udirect nFs) nEnv) ctx) _u_ueffTok) in ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "core")) Driver_dCache.v_coreObjectCodec) (String.concat "" [dtb_u_u148; "/"; (v_coreAddrOf m)])) dtb_u_u134))) _u_ueffTok)))))))))))

# 147 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleCoreDirEff = (fun (dtb_u_u149 : string) (dtb_u_u152 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u153 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u158 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u161 = ((((v_moduleStateDirEff_u_udirect dtb_u_u149) dtb_u_u152) dtb_u_u153) dtb_u_u158) in (let dtb_u_u163 = (Frontend_dPackages_dState.v_coreDirOf dtb_u_u161) in dtb_u_u163))))))

# 147 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleCoreDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u161 = ((((v_moduleStateDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u163 = (Frontend_dPackages_dState.v_coreDirOf dtb_u_u161) in dtb_u_u163)))

# 154 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readCoreOfModEff = (fun (dtb_u_u165 : string) (dtb_u_u166 : string) (dtb_u_u170 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u171 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u176 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u179 = ((((v_moduleCoreDirEff_u_udirect dtb_u_u166) dtb_u_u170) dtb_u_u171) dtb_u_u176) in (let dtb_u_u187 = (((((Base_dStore.v_storeReadEff_u_udirect dtb_u_u165) (Base_dStore.v_storeObjectTag "core")) Driver_dCache.v_coreObjectCodec) (String.concat "" [dtb_u_u179; "/"; (v_coreAddrOf dtb_u_u171)])) dtb_u_u176) in (let dtb_u_u189 = (match dtb_u_u187 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u191) -> (Driver_dCache.v_decCoreObjectComplete dtb_u_u191)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u189)))))))

# 154 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readCoreOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u179 = ((((v_moduleCoreDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u187 = (((((Base_dStore.v_storeReadEff_u_udirect nFs) (Base_dStore.v_storeObjectTag "core")) Driver_dCache.v_coreObjectCodec) (String.concat "" [dtb_u_u179; "/"; (v_coreAddrOf m)])) _u_ueffTok) in (let dtb_u_u189 = (match dtb_u_u187 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u191) -> (Driver_dCache.v_decCoreObjectComplete dtb_u_u191)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u189))))

# 166 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_coreReadEnabled = (fun (dtb_u_u192 : string) -> (Obj.repr ((fun (dtb_u_u199 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u202 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u192) "VUNA_CORE_READ") dtb_u_u199) in (let dtb_u_u204 = (dtb_u_u202 <> "0") in dtb_u_u204))))))

# 166 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_coreReadEnabled_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u202 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CORE_READ") _u_ueffTok) in (let dtb_u_u204 = (dtb_u_u202 <> "0") in dtb_u_u204)))

# 174 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_coreAuditRequested = (fun (dtb_u_u206 : string) -> (Obj.repr ((fun (dtb_u_u213 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u216 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u206) "VUNA_CORE_AUDIT") dtb_u_u213) in (let dtb_u_u218 = (dtb_u_u216 = "1") in dtb_u_u218))))))

# 174 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_coreAuditRequested_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u216 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CORE_AUDIT") _u_ueffTok) in (let dtb_u_u218 = (dtb_u_u216 = "1") in dtb_u_u218)))

# 181 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_corePayloadSignature = (fun (cp : Driver_dCache.t_CachedProgram) (locs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (String.concat "" [((Base_dBytes.v_encTop Driver_dCache.v_encCachedProgram) cp); "\n"; ((Base_dBytes.v_encTop (Base_dBytes.v_encList Driver_dCache.v_encDefLoc)) locs)]))

# 185 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_withCorePayloadEff = (fun (dtb_u_u222 : string) (dtb_u_u223 : string) (dtb_u_u227 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u228 : Loader_dClosure.t_ClosureMod) (dtb_u_u229 : Driver_dIface.t_ModuleIface) -> (Obj.repr ((fun (dtb_u_u234 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u237 = ((v_coreReadEnabled_u_udirect dtb_u_u223) dtb_u_u234) in (if (B_dData_dBool.v_not dtb_u_u237) then (let dtb_u_u239 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u229)) in dtb_u_u239) else (let dtb_u_u248 = (((((v_readCoreOfModEff_u_udirect dtb_u_u222) dtb_u_u223) dtb_u_u227) dtb_u_u228) dtb_u_u234) in (let dtb_u_u249 = dtb_u_u248 in (match dtb_u_u249 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u250) -> (match dtb_u_u250 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u251; B_dData_dPair.f_Pair_second = dtb_u_u252 } -> (let dtb_u_u260 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.core.hit") 1) dtb_u_u234) in (let dtb_u_u268 = ((v_coreAuditRequested_u_udirect dtb_u_u223) dtb_u_u234) in (let dtb_u_u269 = (((v_corePayloadSignature dtb_u_u251) dtb_u_u252) = ((v_corePayloadSignature (Driver_dIface.v_miCachedOf dtb_u_u229)) (Driver_dIface.v_miDefLocsOf dtb_u_u229))) in (let dtb_u_u270 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") ("core-read=hit " ^ (dtb_u_u228).Loader_dClosure.f_ClosureMod_cmName)) else 0) in (let dtb_u_u271 = (if dtb_u_u268 then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["core-audit payload="; (if dtb_u_u269 then "same" else "mismatch"); " "; (dtb_u_u228).Loader_dClosure.f_ClosureMod_cmName])) else 0) else 0) in (let dtb_u_u272 = (if (if dtb_u_u268 then (B_dData_dBool.v_not dtb_u_u269) else false) then ((Base_dObs.v_obsCounter "vuna.counter.core.audit.mismatch") 1) else 0) in (if (if dtb_u_u268 then (B_dData_dBool.v_not dtb_u_u269) else false) then (let dtb_u_u274 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u274) else (let dtb_u_u277 = (B_dData_dMaybe.C_Maybe_Just ((((Driver_dIface.v_withCachedPayload dtb_u_u251) dtb_u_u252) dtb_u_u229))) in dtb_u_u277))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u286 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.core.miss") 1) dtb_u_u234) in (let dtb_u_u288 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u229)) in dtb_u_u288))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 185 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_withCorePayloadEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) (mi : Driver_dIface.t_ModuleIface) _u_ueffTok -> (let dtb_u_u237 = ((v_coreReadEnabled_u_udirect nEnv) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u237) then (let dtb_u_u239 = (B_dData_dMaybe.C_Maybe_Just (mi)) in dtb_u_u239) else (let dtb_u_u248 = (((((v_readCoreOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u249 = dtb_u_u248 in (match dtb_u_u249 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u250) -> (match dtb_u_u250 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u251; B_dData_dPair.f_Pair_second = dtb_u_u252 } -> (let dtb_u_u260 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.core.hit") 1) _u_ueffTok) in (let dtb_u_u268 = ((v_coreAuditRequested_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u269 = (((v_corePayloadSignature dtb_u_u251) dtb_u_u252) = ((v_corePayloadSignature (Driver_dIface.v_miCachedOf mi)) (Driver_dIface.v_miDefLocsOf mi))) in (let dtb_u_u270 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") ("core-read=hit " ^ (m).Loader_dClosure.f_ClosureMod_cmName)) else 0) in (let dtb_u_u271 = (if dtb_u_u268 then (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["core-audit payload="; (if dtb_u_u269 then "same" else "mismatch"); " "; (m).Loader_dClosure.f_ClosureMod_cmName])) else 0) else 0) in (let dtb_u_u272 = (if (if dtb_u_u268 then (B_dData_dBool.v_not dtb_u_u269) else false) then ((Base_dObs.v_obsCounter "vuna.counter.core.audit.mismatch") 1) else 0) in (if (if dtb_u_u268 then (B_dData_dBool.v_not dtb_u_u269) else false) then (let dtb_u_u274 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u274) else (let dtb_u_u277 = (B_dData_dMaybe.C_Maybe_Just ((((Driver_dIface.v_withCachedPayload dtb_u_u251) dtb_u_u252) mi))) in dtb_u_u277))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u286 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.core.miss") 1) _u_ueffTok) in (let dtb_u_u288 = (B_dData_dMaybe.C_Maybe_Just (mi)) in dtb_u_u288))
  | _ -> failwith "DT: impossible branch"
))))))

# 214 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readIfaceInEff = (fun (dtb_u_u290 : string) (dtb_u_u293 : string) (dtb_u_u294 : string) -> (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u299 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u302 = (((((Base_dStore.v_storeReadEff_u_udirect dtb_u_u290) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u293; "/"; dtb_u_u294])) dtb_u_u299) in (let dtb_u_u304 = (match dtb_u_u302 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u306) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u306)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u304)))))))

# 214 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readIfaceInEff_u_udirect = (fun (nFs : string) (dir : string) (a : string) _u_ueffTok -> ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u299 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u302 = (((((Base_dStore.v_storeReadEff_u_udirect nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dir; "/"; a])) dtb_u_u299) in (let dtb_u_u304 = (match dtb_u_u302 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u306) -> (Driver_dIface.v_decModuleIfaceComplete dtb_u_u306)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u304))))))) _u_ueffTok))

# 226 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readIfaceOfModEff = (fun (dtb_u_u307 : string) (dtb_u_u308 : string) (dtb_u_u312 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u313 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u318 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u321 = ((((v_moduleIfaceDirEff_u_udirect dtb_u_u308) dtb_u_u312) dtb_u_u313) dtb_u_u318) in (let dtb_u_u329 = ((((v_readIfaceInEff_u_udirect dtb_u_u307) dtb_u_u321) (dtb_u_u313).Loader_dClosure.f_ClosureMod_cmAddr) dtb_u_u318) in (match dtb_u_u329 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u331 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u331)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u333) -> ((Obj.magic (((((v_withCorePayloadEff dtb_u_u307) dtb_u_u308) dtb_u_u312) dtb_u_u313) dtb_u_u333)) dtb_u_u318)
  | _ -> failwith "DT: impossible branch"
)))))))

# 226 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readIfaceOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u321 = ((((v_moduleIfaceDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u329 = ((((v_readIfaceInEff_u_udirect nFs) dtb_u_u321) (m).Loader_dClosure.f_ClosureMod_cmAddr) _u_ueffTok) in (match dtb_u_u329 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u331 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u331)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u333) -> ((Obj.magic (((((v_withCorePayloadEff nFs) nEnv) ctx) m) dtb_u_u333)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 251 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_readIfaceListPartialSeq = (fun (dtb_u_u334 : string) (dtb_u_u335 : string) (dtb_u_u339 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u340 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u340 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u341, dtb_u_u342) -> (Obj.repr ((fun (dtb_u_u347 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u350 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u334) dtb_u_u335) dtb_u_u339) dtb_u_u341) dtb_u_u347) in (let dtb_u_u358 = (((((v_readIfaceListPartialSeq_u_udirect dtb_u_u334) dtb_u_u335) dtb_u_u339) dtb_u_u342) dtb_u_u347) in (let dtb_u_u360 = (match dtb_u_u350 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u358
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u362) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u362, dtb_u_u358))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u360))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u364 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u365 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u364))))
  | _ -> failwith "DT: impossible branch"
))
# 251 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
and v_readIfaceListPartialSeq_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u341, dtb_u_u342) -> (let dtb_u_u350 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u341) _u_ueffTok) in (let dtb_u_u358 = (((((v_readIfaceListPartialSeq_u_udirect nFs) nEnv) mc0) dtb_u_u342) _u_ueffTok) in (let dtb_u_u360 = (match dtb_u_u350 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u358
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u362) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u362, dtb_u_u358))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u360)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u364 = B_dData_dList.C_List_Nil in dtb_u_u364)
  | _ -> failwith "DT: impossible branch"
))

# 263 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_modImportsOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 266 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_modPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = m })

# 269 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readPlannedIface = (fun (dtb_u_u368 : string) (dtb_u_u369 : string) (dtb_u_u373 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u374 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u379 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u382 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u368) dtb_u_u369) dtb_u_u373) dtb_u_u374) dtb_u_u379) in (let dtb_u_u384 = { B_dData_dPair.f_Pair_first = (dtb_u_u374).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u382 } in dtb_u_u384))))))

# 269 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readPlannedIface_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u382 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u384 = { B_dData_dPair.f_Pair_first = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dPair.f_Pair_second = dtb_u_u382 } in dtb_u_u384)))

# 279 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_countIfaceHit = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__63; B_dData_dPair.f_Pair_second = dtb__64 } -> (match dtb__64 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 275 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_countIfaceHits = (fun (mc0 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__66, dtb__67) -> ((v_countIfaceHit dtb__66) + (v_countIfaceHits dtb__67))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_lookupPlanned = (fun (mc0 : string) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__68, dtb__69) -> (match dtb__68 with
  | { B_dData_dPair.f_Pair_first = dtb__70; B_dData_dPair.f_Pair_second = dtb__71 } -> (if (dtb__70 = mc0) then dtb__71 else ((v_lookupPlanned mc0) dtb__69))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let[@tail_mod_cons] rec v_collectPlanned = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : (string, Driver_dIface.t_ModuleIface B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> (match ((v_lookupPlanned (dtb__72).Loader_dClosure.f_ClosureMod_cmName) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (B_dData_dList.C_List__x58__x58_ (dtb__74, ((v_collectPlanned dtb__73) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_collectPlanned dtb__73) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readIfaceListPartialEff = (fun (dtb_u_u404 : string) (dtb_u_u405 : string) (dtb_u_u409 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u410 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) dtb_u_u410) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u411) -> ((((v_readIfaceListPartialSeq dtb_u_u404) dtb_u_u405) dtb_u_u409) dtb_u_u410)
  | Base_dDiag.C_Check_OkC (dtb_u_u412) -> (let dtb_u_u413 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u412) in (Obj.repr ((fun (dtb_u_u418 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u422 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u421 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface dtb_u_u404) dtb_u_u405) dtb_u_u409) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u421))))) dtb_u_u413) dtb_u_u418) in (let dtb_u_u428 = Obj.obj ((let dtb_u_u431 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length dtb_u_u410)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u422)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u422) - (v_countIfaceHits dtb_u_u422)))])) else 0) in (Obj.repr ((fun (dtb_u_u432 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u431))))) in (let dtb_u_u433 = (dtb_u_u428 dtb_u_u418) in (let dtb_u_u435 = ((v_collectPlanned dtb_u_u410) dtb_u_u422) in dtb_u_u435))))))))
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readIfaceListPartialEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) mods) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u411) -> ((Obj.magic ((((v_readIfaceListPartialSeq nFs) nEnv) ctx) mods)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u412) -> (let dtb_u_u413 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u412) in (let dtb_u_u422 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u421 : (string, Loader_dClosure.t_ClosureMod) B_dData_dPair.t_Pair) -> ((((v_readPlannedIface nFs) nEnv) ctx) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u421))))) dtb_u_u413) _u_ueffTok) in (let dtb_u_u428 = Obj.obj ((let dtb_u_u431 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-plan nodes="; (string_of_int (B_dData_dList.v_length mods)); " hits="; (string_of_int (v_countIfaceHits dtb_u_u422)); " miss="; (string_of_int ((B_dData_dList.v_length dtb_u_u422) - (v_countIfaceHits dtb_u_u422)))])) else 0) in (Obj.repr ((fun (dtb_u_u432 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u431))))) in (let dtb_u_u433 = (dtb_u_u428 _u_ueffTok) in (let dtb_u_u435 = ((v_collectPlanned mods) dtb_u_u422) in dtb_u_u435)))))
  | _ -> failwith "DT: impossible branch"
))

# 295 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_readIfaceListInEff = (fun (dtb_u_u437 : string) (dtb_u_u438 : string) (dtb_u_u442 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u443 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u443 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u444, dtb_u_u445) -> (Obj.repr ((fun (dtb_u_u450 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u453 = (((((v_readIfaceOfModEff_u_udirect dtb_u_u437) dtb_u_u438) dtb_u_u442) dtb_u_u444) dtb_u_u450) in (match dtb_u_u453 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u454 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-miss "; (dtb_u_u444).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u444).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u444).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u444).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u455 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u444).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u444).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u463 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u450) in (let dtb_u_u465 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u465))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u467) -> (let dtb_u_u475 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u450) in (let dtb_u_u483 = (((((v_readIfaceListInEff_u_udirect dtb_u_u437) dtb_u_u438) dtb_u_u442) dtb_u_u445) dtb_u_u450) in (let dtb_u_u485 = (match dtb_u_u483 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u487) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u467, dtb_u_u487))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u485)))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u489 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u490 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u489))))
  | _ -> failwith "DT: impossible branch"
))
# 295 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
and v_readIfaceListInEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u444, dtb_u_u445) -> (let dtb_u_u453 = (((((v_readIfaceOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u444) _u_ueffTok) in (match dtb_u_u453 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u454 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-miss "; (dtb_u_u444).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u444).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u444).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u444).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u455 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u444).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u444).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u463 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u465 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u465))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u467) -> (let dtb_u_u475 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u483 = (((((v_readIfaceListInEff_u_udirect nFs) nEnv) mc0) dtb_u_u445) _u_ueffTok) in (let dtb_u_u485 = (match dtb_u_u483 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u487) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u467, dtb_u_u487))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u485)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u489 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in dtb_u_u489)
  | _ -> failwith "DT: impossible branch"
))

# 325 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_writeIfaceObjects = (fun (dtb_u_u491 : string) (dtb_u_u492 : string) (dtb_u_u493 : string) (dtb_u_u498 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u499 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u500 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) -> (match dtb_u_u500 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u501, dtb_u_u502) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u501)) dtb_u_u499) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_writeIfaceObjects dtb_u_u491) dtb_u_u492) dtb_u_u493) dtb_u_u498) dtb_u_u499) dtb_u_u502)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u503) -> (Obj.repr ((fun (dtb_u_u508 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u511 = ((((v_ownIfaceDirEff_u_udirect dtb_u_u491) dtb_u_u492) dtb_u_u498) dtb_u_u508) in (let dtb_u_u519 = ((((v_readIfaceInEff_u_udirect dtb_u_u491) dtb_u_u511) (dtb_u_u503).Loader_dClosure.f_ClosureMod_cmAddr) dtb_u_u508) in (let dtb_u_u520 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u519) dtb_u_u501) in (let dtb_u_u528 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u491) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u511; "/"; (dtb_u_u503).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u520))) dtb_u_u508) in (let dtb_u_u536 = ((((((v_writeCoreObjectEff_u_udirect dtb_u_u491) dtb_u_u492) dtb_u_u498) dtb_u_u503) dtb_u_u520) dtb_u_u508) in (let dtb_u_u544 = (((((((v_writeIfaceObjects_u_udirect dtb_u_u491) dtb_u_u492) dtb_u_u493) dtb_u_u498) dtb_u_u499) dtb_u_u502) dtb_u_u508) in (let dtb_u_u546 = (if (dtb_u_u528 > 0) then (dtb_u_u544 + 1) else dtb_u_u544) in dtb_u_u546))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u549 = 0 in (Obj.repr ((fun (dtb_u_u550 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u549))))
  | _ -> failwith "DT: impossible branch"
))
# 325 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
and v_writeIfaceObjects_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleIface B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u501, dtb_u_u502) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_miNameOf dtb_u_u501)) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((v_writeIfaceObjects nFs) nEnv) nProcess) mc0) mc1) dtb_u_u502)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u503) -> (let dtb_u_u511 = ((((v_ownIfaceDirEff_u_udirect nFs) nEnv) mc0) _u_ueffTok) in (let dtb_u_u519 = ((((v_readIfaceInEff_u_udirect nFs) dtb_u_u511) (dtb_u_u503).Loader_dClosure.f_ClosureMod_cmAddr) _u_ueffTok) in (let dtb_u_u520 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u519) dtb_u_u501) in (let dtb_u_u528 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) (Base_dStore.v_storeObjectTag "module-iface")) v_ifaceObjectCodec) (String.concat "" [dtb_u_u511; "/"; (dtb_u_u503).Loader_dClosure.f_ClosureMod_cmAddr])) (Driver_dIface.v_encModuleIface dtb_u_u520))) _u_ueffTok) in (let dtb_u_u536 = ((((((v_writeCoreObjectEff_u_udirect nFs) nEnv) mc0) dtb_u_u503) dtb_u_u520) _u_ueffTok) in (let dtb_u_u544 = (((((((v_writeIfaceObjects_u_udirect nFs) nEnv) nProcess) mc0) mc1) dtb_u_u502) _u_ueffTok) in (let dtb_u_u546 = (if (dtb_u_u528 > 0) then (dtb_u_u544 + 1) else dtb_u_u544) in dtb_u_u546)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u549 = 0 in dtb_u_u549)
  | _ -> failwith "DT: impossible branch"
))
