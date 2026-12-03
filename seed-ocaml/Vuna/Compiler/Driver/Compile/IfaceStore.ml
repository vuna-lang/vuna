open Vuna_runtime
# 40 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateObjectCodec = "module-state 1"

# 45 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateCodecOf = (fun (key : string) -> (String.concat "" [v_stateObjectCodec; "@"; key]))

# 48 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateTag = (Base_dStore.v_storeObjectTag "module-state")

# 51 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_modNameOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmName)

# 55 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_modulePathOf = (fun (name : string) -> ((B_dData_dString.v_join "/") (Base_dSource.v_splitOnDot name)))

# 59 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStatePathOf = (fun (dir : string) (m : Loader_dClosure.t_ClosureMod) -> (String.concat "" [dir; "/"; (v_modulePathOf (m).Loader_dClosure.f_ClosureMod_cmName); ".state"]))

# 63 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStateBaseDirEff = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb__0))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStateBaseDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (match ((Loader_dModules.v_rootOfName (m).Loader_dClosure.f_ClosureMod_cmPkg) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u11) -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_rootPkgDir dtb_u_u11))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((Frontend_dPackages_dState.v_pkgStateDirEff nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStateDirEff = (fun (dtb_u_u12 : string) (dtb_u_u15 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u16 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u21 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u24 = ((((v_moduleStateBaseDirEff_u_udirect dtb_u_u12) dtb_u_u15) dtb_u_u16) dtb_u_u21) in (let dtb_u_u26 = ((Frontend_dPackages_dState.v_pkgModulesDirOf dtb_u_u24) (dtb_u_u16).Loader_dClosure.f_ClosureMod_cmPkgKey) in dtb_u_u26))))))

# 70 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStateDirEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u24 = ((((v_moduleStateBaseDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u26 = ((Frontend_dPackages_dState.v_pkgModulesDirOf dtb_u_u24) (m).Loader_dClosure.f_ClosureMod_cmPkgKey) in dtb_u_u26)))

# 77 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStatePathEff = (fun (dtb_u_u28 : string) (dtb_u_u31 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u32 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u37 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u40 = ((((v_moduleStateDirEff_u_udirect dtb_u_u28) dtb_u_u31) dtb_u_u32) dtb_u_u37) in (let dtb_u_u42 = ((v_moduleStatePathOf dtb_u_u40) dtb_u_u32) in dtb_u_u42))))))

# 77 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_moduleStatePathEff_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u40 = ((((v_moduleStateDirEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u42 = ((v_moduleStatePathOf dtb_u_u40) m) in dtb_u_u42)))

# 84 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_ownModuleStatePathEff = (fun (dtb_u_u44 : string) (dtb_u_u45 : string) (dtb_u_u49 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u50 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u55 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u58 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect dtb_u_u44) dtb_u_u45) (Frontend_dPackages_dPkg.v_contextDir dtb_u_u49)) dtb_u_u55) in (let dtb_u_u59 = ((Frontend_dPackages_dState.v_pkgModulesDirOf dtb_u_u58) (dtb_u_u50).Loader_dClosure.f_ClosureMod_cmPkgKey) in (let dtb_u_u60 = ((v_moduleStatePathOf dtb_u_u59) dtb_u_u50) in (let dtb_u_u68 = ((((Frontend_dPackages_dState.v_ensureDirEff_u_udirect dtb_u_u44) ((String.length dtb_u_u60) + 2)) (Base_dSource.v_parentOfPath dtb_u_u60)) dtb_u_u55) in (let dtb_u_u70 = dtb_u_u60 in dtb_u_u70)))))))))

# 84 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_ownModuleStatePathEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u58 = ((((Frontend_dPackages_dState.v_ensurePkgStateDirEff_u_udirect nFs) nEnv) (Frontend_dPackages_dPkg.v_contextDir ctx)) _u_ueffTok) in (let dtb_u_u59 = ((Frontend_dPackages_dState.v_pkgModulesDirOf dtb_u_u58) (m).Loader_dClosure.f_ClosureMod_cmPkgKey) in (let dtb_u_u60 = ((v_moduleStatePathOf dtb_u_u59) m) in (let dtb_u_u68 = ((((Frontend_dPackages_dState.v_ensureDirEff_u_udirect nFs) ((String.length dtb_u_u60) + 2)) (Base_dSource.v_parentOfPath dtb_u_u60)) _u_ueffTok) in (let dtb_u_u70 = dtb_u_u60 in dtb_u_u70))))))

# 99 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateHeaderMatchesEff = (fun (dtb_u_u72 : string) (dtb_u_u73 : string) (dtb_u_u77 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u78 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u83 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u86 = ((((v_moduleStatePathEff_u_udirect dtb_u_u73) dtb_u_u77) dtb_u_u78) dtb_u_u83) in (let dtb_u_u94 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.lookup") "vuna.cache") ((Base_dStore.v_storeReadHeaderEff dtb_u_u72) dtb_u_u86)) dtb_u_u83) in (let dtb_u_u96 = (match dtb_u_u94 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u98) -> (if (if ((dtb_u_u98).Base_dStore.f_Header_hTag = v_stateTag) then ((dtb_u_u98).Base_dStore.f_Header_hCodec = (v_stateCodecOf (dtb_u_u78).Loader_dClosure.f_ClosureMod_cmAddr)) else false) then true else (let dtb_u_u99 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-header-mismatch "; (dtb_u_u78).Loader_dClosure.f_ClosureMod_cmName; " expected="; (dtb_u_u78).Loader_dClosure.f_ClosureMod_cmAddr; " got="; (dtb_u_u98).Base_dStore.f_Header_hCodec])) else 0) in false))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u100 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-header-missing "; (dtb_u_u78).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u78).Loader_dClosure.f_ClosureMod_cmAddr; " path="; dtb_u_u86])) else 0) in false)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u96)))))))

# 99 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_stateHeaderMatchesEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u86 = ((((v_moduleStatePathEff_u_udirect nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u94 = ((((Base_dObs.v_obsSpanEff_u_udirect "vuna.cache.lookup") "vuna.cache") ((Base_dStore.v_storeReadHeaderEff nFs) dtb_u_u86)) _u_ueffTok) in (let dtb_u_u96 = (match dtb_u_u94 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u98) -> (if (if ((dtb_u_u98).Base_dStore.f_Header_hTag = v_stateTag) then ((dtb_u_u98).Base_dStore.f_Header_hCodec = (v_stateCodecOf (m).Loader_dClosure.f_ClosureMod_cmAddr)) else false) then true else (let dtb_u_u99 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-header-mismatch "; (m).Loader_dClosure.f_ClosureMod_cmName; " expected="; (m).Loader_dClosure.f_ClosureMod_cmAddr; " got="; (dtb_u_u98).Base_dStore.f_Header_hCodec])) else 0) in false))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u100 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-header-missing "; (m).Loader_dClosure.f_ClosureMod_cmName; " "; (m).Loader_dClosure.f_ClosureMod_cmAddr; " path="; dtb_u_u86])) else 0) in false)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u96))))

# 120 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_decodeStateOfMod = (fun (m : Loader_dClosure.t_ClosureMod) (raw : string) -> (match (Base_dStore.v_storeHeaderOfRaw raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__14) -> (if (if ((dtb__14).Base_dStore.f_Header_hTag = v_stateTag) then ((dtb__14).Base_dStore.f_Header_hCodec = (v_stateCodecOf (m).Loader_dClosure.f_ClosureMod_cmAddr)) else false) then (match (((Base_dStore.v_storeDecode v_stateTag) (v_stateCodecOf (m).Loader_dClosure.f_ClosureMod_cmAddr)) raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> (Driver_dIface.v_decModuleStateComplete dtb__15)
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readStateOfModEff = (fun (dtb_u_u105 : string) (dtb_u_u106 : string) (dtb_u_u110 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u111 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u116 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u119 = ((((v_moduleStatePathEff_u_udirect dtb_u_u106) dtb_u_u110) dtb_u_u111) dtb_u_u116) in ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u124 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u127 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u105) dtb_u_u119) dtb_u_u124) in (if dtb_u_u127 then (let dtb_u_u135 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u105) dtb_u_u119) dtb_u_u124) in (let dtb_u_u137 = ((v_decodeStateOfMod dtb_u_u111) dtb_u_u135) in dtb_u_u137)) else (let dtb_u_u140 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u140)))))))) dtb_u_u116))))))

# 133 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readStateOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u119 = ((((v_moduleStatePathEff_u_udirect nEnv) ctx) m) _u_ueffTok) in ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u124 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u127 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u119) dtb_u_u124) in (if dtb_u_u127 then (let dtb_u_u135 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u119) dtb_u_u124) in (let dtb_u_u137 = ((v_decodeStateOfMod m) dtb_u_u135) in dtb_u_u137)) else (let dtb_u_u140 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u140)))))))) _u_ueffTok)))

# 164 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readPlannedState = (fun (dtb_u_u142 : string) (dtb_u_u143 : string) (dtb_u_u147 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u148 : Loader_dClosure.t_ClosureMod) -> (Obj.repr ((fun (dtb_u_u153 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u156 = (((((v_stateHeaderMatchesEff_u_udirect dtb_u_u142) dtb_u_u143) dtb_u_u147) dtb_u_u148) dtb_u_u153) in (if dtb_u_u156 then (let dtb_u_u164 = (((((v_readStateOfModEff_u_udirect dtb_u_u142) dtb_u_u143) dtb_u_u147) dtb_u_u148) dtb_u_u153) in (let dtb_u_u166 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u148).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u164 } in dtb_u_u166)) else (let dtb_u_u169 = { B_dData_dTuple.f_Tuple2_t2_u0 = (dtb_u_u148).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u169)))))))

# 164 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readPlannedState_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) _u_ueffTok -> (let dtb_u_u156 = (((((v_stateHeaderMatchesEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (if dtb_u_u156 then (let dtb_u_u164 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u166 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u164 } in dtb_u_u166)) else (let dtb_u_u169 = { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } in dtb_u_u169))))

# 175 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_readStateListPartialSeq = (fun (dtb_u_u171 : string) (dtb_u_u172 : string) (dtb_u_u176 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u177 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u177 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u178, dtb_u_u179) -> (Obj.repr ((fun (dtb_u_u184 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u187 = (((((v_readStateOfModEff_u_udirect dtb_u_u171) dtb_u_u172) dtb_u_u176) dtb_u_u178) dtb_u_u184) in (let dtb_u_u195 = (((((v_readStateListPartialSeq_u_udirect dtb_u_u171) dtb_u_u172) dtb_u_u176) dtb_u_u179) dtb_u_u184) in (let dtb_u_u197 = (match dtb_u_u187 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u195
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u199) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u199, dtb_u_u195))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u197))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u201 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u202 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u201))))
  | _ -> failwith "DT: impossible branch"
))
# 175 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
and v_readStateListPartialSeq_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u178, dtb_u_u179) -> (let dtb_u_u187 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u178) _u_ueffTok) in (let dtb_u_u195 = (((((v_readStateListPartialSeq_u_udirect nFs) nEnv) mc0) dtb_u_u179) _u_ueffTok) in (let dtb_u_u197 = (match dtb_u_u187 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb_u_u195
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u199) -> (B_dData_dList.C_List__x58__x58_ (dtb_u_u199, dtb_u_u195))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u197)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u201 = B_dData_dList.C_List_Nil in dtb_u_u201)
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_modImportsOf = (fun (m : Loader_dClosure.t_ClosureMod) -> (m).Loader_dClosure.f_ClosureMod_cmImports)

# 190 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_modPair = (fun (m : Loader_dClosure.t_ClosureMod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (m).Loader_dClosure.f_ClosureMod_cmName; B_dData_dTuple.f_Tuple2_t2_u1 = m })

# 197 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_countStateHit = (fun (mc0 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__33; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__34 } -> (match dtb__34 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_countStateHits = (fun (mc0 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> ((v_countStateHit dtb__36) + (v_countStateHits dtb__37))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 208 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_lookupPlanned = (fun (mc0 : string) (mc1 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (match dtb__38 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__40; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__41 } -> (if (dtb__40 = mc0) then dtb__41 else ((v_lookupPlanned mc0) dtb__39))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 201 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let[@tail_mod_cons] rec v_collectPlanned = (fun (mc0 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc1 : (string, Driver_dIface.t_ModuleState B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> (match ((v_lookupPlanned (dtb__42).Loader_dClosure.f_ClosureMod_cmName) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> (B_dData_dList.C_List__x58__x58_ (dtb__44, ((v_collectPlanned dtb__43) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_collectPlanned dtb__43) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readStateListPartialEff = (fun (dtb_u_u223 : string) (dtb_u_u224 : string) (dtb_u_u228 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u229 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) dtb_u_u229) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u230) -> ((((v_readStateListPartialSeq dtb_u_u223) dtb_u_u224) dtb_u_u228) dtb_u_u229)
  | Base_dDiag.C_Check_OkC (dtb_u_u231) -> (let dtb_u_u232 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u231) in (Obj.repr ((fun (dtb_u_u237 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u241 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u240 : (string, Loader_dClosure.t_ClosureMod) B_dData_dTuple.t_Tuple2) -> ((((v_readPlannedState dtb_u_u223) dtb_u_u224) dtb_u_u228) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u240))))) dtb_u_u232) dtb_u_u237) in (let dtb_u_u242 = (v_countStateHits dtb_u_u241) in (let dtb_u_u243 = ((B_dData_dList.v_length dtb_u_u241) - dtb_u_u242) in (let dtb_u_u244 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-plan hits="; (string_of_int dtb_u_u242); " miss="; (string_of_int dtb_u_u243)])) else 0) in (let dtb_u_u246 = ((v_collectPlanned dtb_u_u229) dtb_u_u241) in dtb_u_u246)))))))))
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readStateListPartialEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_modNameOf) v_modImportsOf) mods) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u230) -> ((Obj.magic ((((v_readStateListPartialSeq nFs) nEnv) ctx) mods)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u231) -> (let dtb_u_u232 = ((B_dData_dList.v_concatMap (B_dData_dList.v_map v_modPair)) dtb_u_u231) in (let dtb_u_u241 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u240 : (string, Loader_dClosure.t_ClosureMod) B_dData_dTuple.t_Tuple2) -> ((((v_readPlannedState nFs) nEnv) ctx) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u240))))) dtb_u_u232) _u_ueffTok) in (let dtb_u_u242 = (v_countStateHits dtb_u_u241) in (let dtb_u_u243 = ((B_dData_dList.v_length dtb_u_u241) - dtb_u_u242) in (let dtb_u_u244 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-plan hits="; (string_of_int dtb_u_u242); " miss="; (string_of_int dtb_u_u243)])) else 0) in (let dtb_u_u246 = ((v_collectPlanned mods) dtb_u_u241) in dtb_u_u246))))))
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_stateHeadersOkEff = (fun (dtb_u_u248 : string) (dtb_u_u249 : string) (dtb_u_u253 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u254 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u254 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u255, dtb_u_u256) -> (Obj.repr ((fun (dtb_u_u261 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u264 = (((((v_stateHeaderMatchesEff_u_udirect dtb_u_u248) dtb_u_u249) dtb_u_u253) dtb_u_u255) dtb_u_u261) in (if dtb_u_u264 then ((Obj.magic ((((v_stateHeadersOkEff dtb_u_u248) dtb_u_u249) dtb_u_u253) dtb_u_u256)) dtb_u_u261) else (let dtb_u_u266 = false in dtb_u_u266))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u269 = true in (Obj.repr ((fun (dtb_u_u270 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u269))))
  | _ -> failwith "DT: impossible branch"
))
# 213 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
and v_stateHeadersOkEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u255, dtb_u_u256) -> (let dtb_u_u264 = (((((v_stateHeaderMatchesEff_u_udirect nFs) nEnv) mc0) dtb_u_u255) _u_ueffTok) in (if dtb_u_u264 then ((Obj.magic ((((v_stateHeadersOkEff nFs) nEnv) mc0) dtb_u_u256)) _u_ueffTok) else (let dtb_u_u266 = false in dtb_u_u266)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u269 = true in dtb_u_u269)
  | _ -> failwith "DT: impossible branch"
))

# 220 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_readAllStatesEff = (fun (dtb_u_u271 : string) (dtb_u_u272 : string) (dtb_u_u276 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u277 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (match dtb_u_u277 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u278, dtb_u_u279) -> (Obj.repr ((fun (dtb_u_u284 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u287 = (((((v_readStateOfModEff_u_udirect dtb_u_u271) dtb_u_u272) dtb_u_u276) dtb_u_u278) dtb_u_u284) in (match dtb_u_u287 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u288 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-miss "; (dtb_u_u278).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u278).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u278).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u278).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u289 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u278).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u278).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u297 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) dtb_u_u284) in (let dtb_u_u299 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u299))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u301) -> (let dtb_u_u309 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) dtb_u_u284) in (let dtb_u_u317 = (((((v_readAllStatesEff_u_udirect dtb_u_u271) dtb_u_u272) dtb_u_u276) dtb_u_u279) dtb_u_u284) in (let dtb_u_u319 = (match dtb_u_u317 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u321) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u301, dtb_u_u321))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u319)))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u323 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u324 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u323))))
  | _ -> failwith "DT: impossible branch"
))
# 220 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
and v_readAllStatesEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u278, dtb_u_u279) -> (let dtb_u_u287 = (((((v_readStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u278) _u_ueffTok) in (match dtb_u_u287 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u288 = (if ((dtp_log_on 3) "Vuna.Compiler.Driver.Compile.IfaceStore") then (((dtp_log_emit 3) "Vuna.Compiler.Driver.Compile.IfaceStore") (String.concat "" ["iface-miss "; (dtb_u_u278).Loader_dClosure.f_ClosureMod_cmName; " "; (dtb_u_u278).Loader_dClosure.f_ClosureMod_cmAddr; " pkg="; (dtb_u_u278).Loader_dClosure.f_ClosureMod_cmPkg; " src="; (dtb_u_u278).Loader_dClosure.f_ClosureMod_cmSrc])) else 0) in (let dtb_u_u289 = (Base_dObs.v_obsMark (String.concat "" ["vuna.tool.iface.miss:"; (dtb_u_u278).Loader_dClosure.f_ClosureMod_cmName; ":"; (dtb_u_u278).Loader_dClosure.f_ClosureMod_cmAddr])) in (let dtb_u_u297 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.miss") 1) _u_ueffTok) in (let dtb_u_u299 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u299))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u301) -> (let dtb_u_u309 = (((Base_dObs.v_obsCountEff_u_udirect "vuna.counter.cache.hit") 1) _u_ueffTok) in (let dtb_u_u317 = (((((v_readAllStatesEff_u_udirect nFs) nEnv) mc0) dtb_u_u279) _u_ueffTok) in (let dtb_u_u319 = (match dtb_u_u317 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u321) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb_u_u301, dtb_u_u321))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u319)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u323 = (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) in dtb_u_u323)
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readStateListInEff = (fun (dtb_u_u325 : string) (dtb_u_u326 : string) (dtb_u_u330 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u331 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u336 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u339 = (((((v_stateHeadersOkEff_u_udirect dtb_u_u325) dtb_u_u326) dtb_u_u330) dtb_u_u331) dtb_u_u336) in (if dtb_u_u339 then ((Obj.magic ((((v_readAllStatesEff dtb_u_u325) dtb_u_u326) dtb_u_u330) dtb_u_u331)) dtb_u_u336) else (let dtb_u_u341 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u341)))))))

# 244 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_readStateListInEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (mods : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u339 = (((((v_stateHeadersOkEff_u_udirect nFs) nEnv) ctx) mods) _u_ueffTok) in (if dtb_u_u339 then ((Obj.magic ((((v_readAllStatesEff nFs) nEnv) ctx) mods)) _u_ueffTok) else (let dtb_u_u341 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u341))))

# 254 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_writeStateOfModEff = (fun (dtb_u_u343 : string) (dtb_u_u344 : string) (dtb_u_u348 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u349 : Loader_dClosure.t_ClosureMod) (dtb_u_u350 : Driver_dIface.t_ModuleState) -> (Obj.repr ((fun (dtb_u_u355 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u358 = (((((v_ownModuleStatePathEff_u_udirect dtb_u_u343) dtb_u_u344) dtb_u_u348) dtb_u_u349) dtb_u_u355) in (let dtb_u_u364 = Obj.obj ((if ((B_dData_dList.v_length (Driver_dIface.v_msDefLocsOf dtb_u_u350)) > 0) then (let dtb_u_u367 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u368 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u367)))) else ((((v_readStateOfModEff dtb_u_u343) dtb_u_u344) dtb_u_u348) dtb_u_u349))) in (let dtb_u_u369 = (dtb_u_u364 dtb_u_u355) in (let dtb_u_u370 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u369) dtb_u_u350) in ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff dtb_u_u343) v_stateTag) (v_stateCodecOf (dtb_u_u349).Loader_dClosure.f_ClosureMod_cmAddr)) dtb_u_u358) (Driver_dIface.v_encModuleState dtb_u_u370)))) dtb_u_u355)))))))))

# 254 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let v_writeStateOfModEff_u_udirect = (fun (nFs : string) (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (m : Loader_dClosure.t_ClosureMod) (st : Driver_dIface.t_ModuleState) _u_ueffTok -> (let dtb_u_u358 = (((((v_ownModuleStatePathEff_u_udirect nFs) nEnv) ctx) m) _u_ueffTok) in (let dtb_u_u364 = Obj.obj ((if ((B_dData_dList.v_length (Driver_dIface.v_msDefLocsOf st)) > 0) then (let dtb_u_u367 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u368 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u367)))) else ((((v_readStateOfModEff nFs) nEnv) ctx) m))) in (let dtb_u_u369 = (dtb_u_u364 _u_ueffTok) in (let dtb_u_u370 = ((Driver_dIface.v_mergeDefLocsFrom dtb_u_u369) st) in ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.write") "vuna.cache") (((((Base_dStore.v_storeWriteIfChangedEff nFs) v_stateTag) (v_stateCodecOf (m).Loader_dClosure.f_ClosureMod_cmAddr)) dtb_u_u358) (Driver_dIface.v_encModuleState dtb_u_u370)))) _u_ueffTok))))))

# 264 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
let rec v_writeStates = (fun (dtb_u_u371 : string) (dtb_u_u372 : string) (dtb_u_u376 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u377 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (dtb_u_u378 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (match dtb_u_u378 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u379, dtb_u_u380) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_msNameOf dtb_u_u379)) dtb_u_u377) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_writeStates dtb_u_u371) dtb_u_u372) dtb_u_u376) dtb_u_u377) dtb_u_u380)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u381) -> (Obj.repr ((fun (dtb_u_u386 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u389 = ((((((v_writeStateOfModEff_u_udirect dtb_u_u371) dtb_u_u372) dtb_u_u376) dtb_u_u381) dtb_u_u379) dtb_u_u386) in (let dtb_u_u397 = ((((((v_writeStates_u_udirect dtb_u_u371) dtb_u_u372) dtb_u_u376) dtb_u_u377) dtb_u_u380) dtb_u_u386) in (let dtb_u_u399 = (if (dtb_u_u389 > 0) then (dtb_u_u397 + 1) else dtb_u_u397) in dtb_u_u399))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u402 = 0 in (Obj.repr ((fun (dtb_u_u403 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u402))))
  | _ -> failwith "DT: impossible branch"
))
# 264 "Vuna/Compiler/Driver/Compile/IfaceStore.vuna"
and v_writeStates_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dClosure.t_ClosureMod B_dData_dList.t_List) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u379, dtb_u_u380) -> (match ((Driver_dCompile_dScan.v_findClosureMod (Driver_dIface.v_msNameOf dtb_u_u379)) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_writeStates nFs) nEnv) mc0) mc1) dtb_u_u380)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u381) -> (let dtb_u_u389 = ((((((v_writeStateOfModEff_u_udirect nFs) nEnv) mc0) dtb_u_u381) dtb_u_u379) _u_ueffTok) in (let dtb_u_u397 = ((((((v_writeStates_u_udirect nFs) nEnv) mc0) mc1) dtb_u_u380) _u_ueffTok) in (let dtb_u_u399 = (if (dtb_u_u389 > 0) then (dtb_u_u397 + 1) else dtb_u_u397) in dtb_u_u399)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u402 = 0 in dtb_u_u402)
  | _ -> failwith "DT: impossible branch"
))
