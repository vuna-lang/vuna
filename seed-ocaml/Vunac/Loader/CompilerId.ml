open Vuna_runtime
# 38 "Vunac/Loader/CompilerId.vuna"
let v_buildIdFileName = "build-id"

# 42 "Vunac/Loader/CompilerId.vuna"
let v_buildIdSchema = "vunac-id 2"

# 53 "Vunac/Loader/CompilerId.vuna"
let v_sourceFrag = (fun (p : (string, int) B_dData_dTuple.t_Tuple2) -> (String.concat "" [(B_dData_dTuple_dOps.v_firstOf p); "="; (string_of_int (B_dData_dTuple_dOps.v_secondOf p))]))

# 48 "Vunac/Loader/CompilerId.vuna"
let v_compilerIdOf = (fun (own : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (depsDigest : string) -> (Loader_dContentAddress.v_addrOf (Core.C_List__x58__x58_ (v_buildIdSchema, (Core.C_List__x58__x58_ (depsDigest, ((B_dData_dList.v_map v_sourceFrag) ((B_dData_dSort.v_sortBy (fun (a : (string, int) B_dData_dTuple.t_Tuple2) (b : (string, int) B_dData_dTuple.t_Tuple2) -> (((Core.v__x60__x61_ B_dData_dString.v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic a))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic b))))) own))))))))

# 60 "Vunac/Loader/CompilerId.vuna"
let v_textHashOf = (fun (s : string) -> (Base_dHash.v_contentKey s))

# 57 "Vunac/Loader/CompilerId.vuna"
let v_fingerprintOfStat = (fun (exe : string) (size : int) (mtime : int) -> (v_textHashOf (String.concat "" [exe; ":"; (string_of_int size); ":"; (string_of_int mtime)])))

# 104 "Vunac/Loader/CompilerId.vuna"
let v_cacheTagFileName = "cache-tag"

# 120 "Vunac/Loader/CompilerId.vuna"
let rec v_readFirstBuildId = (fun (dtb_u_u10 : string) (dtb_u_u13 : string Core.t_List) -> (match dtb_u_u13 with
  | Core.C_List__x58__x58_ (dtb_u_u14, dtb_u_u15) -> (Obj.repr ((fun (dtb_u_u20 : Core.t_EffUnit) -> (let dtb_u_u23 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u10) dtb_u_u14) dtb_u_u20) in (if dtb_u_u23 then (let dtb_u_u31 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u10) dtb_u_u14) dtb_u_u20) in (let dtb_u_u33 = (if ((B_dData_dString.v_trim dtb_u_u31) = "") then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((B_dData_dString.v_trim dtb_u_u31)))) in dtb_u_u33)) else (((v_readFirstBuildId_u_udirect dtb_u_u10) dtb_u_u15) dtb_u_u20))))))
  | Core.C_List_Nil -> (let dtb_u_u36 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u37 : Core.t_EffUnit) -> dtb_u_u36))))
  | _ -> failwith "DT: impossible branch"
))
# 120 "Vunac/Loader/CompilerId.vuna"
and v_readFirstBuildId_u_udirect = (fun (nFs : string) (mc0 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u14, dtb_u_u15) -> (let dtb_u_u23 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u14) _u_ueffTok) in (if dtb_u_u23 then (let dtb_u_u31 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u14) _u_ueffTok) in (let dtb_u_u33 = (if ((B_dData_dString.v_trim dtb_u_u31) = "") then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((B_dData_dString.v_trim dtb_u_u31)))) in dtb_u_u33)) else (((v_readFirstBuildId_u_udirect nFs) dtb_u_u15) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u36 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u36)
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vunac/Loader/CompilerId.vuna"
let v_readNamedNear = (fun (nFs : string) (exe : string) (name : string) -> (let binDir = (Base_dLoc.v_parentOfPath exe) in (let outDir = (Base_dLoc.v_parentOfPath binDir) in ((v_readFirstBuildId nFs) (Core.C_List__x58__x58_ ((String.concat "" [outDir; "/"; name]), (Core.C_List__x58__x58_ ((String.concat "" [binDir; "/"; name]), Core.C_List_Nil))))))))

# 113 "Vunac/Loader/CompilerId.vuna"
let v_readNamedNear_u_udirect = (fun (nFs : string) (exe : string) (name : string) _u_ueffTok -> (let dtb_u_u43 = (Base_dLoc.v_parentOfPath exe) in (let dtb_u_u44 = (Base_dLoc.v_parentOfPath dtb_u_u43) in (((v_readFirstBuildId_u_udirect nFs) (Core.C_List__x58__x58_ ((String.concat "" [dtb_u_u44; "/"; name]), (Core.C_List__x58__x58_ ((String.concat "" [dtb_u_u43; "/"; name]), Core.C_List_Nil))))) _u_ueffTok))))

# 109 "Vunac/Loader/CompilerId.vuna"
let v_readBuildIdNear = (fun (nFs : string) (exe : string) -> (((v_readNamedNear nFs) exe) v_buildIdFileName))

# 109 "Vunac/Loader/CompilerId.vuna"
let v_readBuildIdNear_u_udirect = (fun (nFs : string) (exe : string) _u_ueffTok -> ((((v_readNamedNear_u_udirect nFs) exe) v_buildIdFileName) _u_ueffTok))

# 64 "Vunac/Loader/CompilerId.vuna"
let v_compilerTagEff = (fun (dtb_u_u49 : string) (dtb_u_u50 : string) -> (Obj.repr ((fun (dtb_u_u58 : Core.t_EffUnit) -> (let dtb_u_u61 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u50) "VUNAC_TAG") dtb_u_u58) in (if (dtb_u_u61 <> "") then (let dtb_u_u63 = dtb_u_u61 in dtb_u_u63) else (let dtb_u_u72 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u50) dtb_u_u58) in (let dtb_u_u80 = (((v_readBuildIdNear_u_udirect dtb_u_u49) dtb_u_u72) dtb_u_u58) in (match dtb_u_u80 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u81) -> (let dtb_u_u83 = dtb_u_u81 in dtb_u_u83)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u92 = (((B_dEffect_dFs.v_fsFileSize_u_udirect dtb_u_u49) dtb_u_u72) dtb_u_u58) in (let dtb_u_u98 = Obj.obj ((((fun dtb_u_u102 dtb_u_u103 -> (Obj.repr ((fun (dtb_u_u104 : Core.t_EffUnit) -> (let dtb_u_u105 = Obj.obj (dtb_u_u103) in (dtb_u_u102 (dtb_u_u105 dtb_u_u104))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime dtb_u_u49) dtb_u_u72))) in (let dtb_u_u106 = (dtb_u_u98 dtb_u_u58) in (match dtb_u_u92 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u108 = Base_dVersion.v_vunaVersion in dtb_u_u108)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u110) -> (let dtb_u_u112 = ("stat:" ^ (string_of_int (((v_fingerprintOfStat dtb_u_u72) dtb_u_u110) dtb_u_u106))) in dtb_u_u112)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 64 "Vunac/Loader/CompilerId.vuna"
let v_compilerTagEff_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> (let dtb_u_u61 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNAC_TAG") _u_ueffTok) in (if (dtb_u_u61 <> "") then (let dtb_u_u63 = dtb_u_u61 in dtb_u_u63) else (let dtb_u_u72 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u80 = (((v_readBuildIdNear_u_udirect nFs) dtb_u_u72) _u_ueffTok) in (match dtb_u_u80 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u81) -> (let dtb_u_u83 = dtb_u_u81 in dtb_u_u83)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u92 = (((B_dEffect_dFs.v_fsFileSize_u_udirect nFs) dtb_u_u72) _u_ueffTok) in (let dtb_u_u98 = Obj.obj ((((fun dtb_u_u102 dtb_u_u103 -> (Obj.repr ((fun (dtb_u_u104 : Core.t_EffUnit) -> (let dtb_u_u105 = Obj.obj (dtb_u_u103) in (dtb_u_u102 (dtb_u_u105 dtb_u_u104))))))) (B_dData_dMaybe.v_fromMaybe 0)) ((B_dEffect_dFs.v_fsFileMtime nFs) dtb_u_u72))) in (let dtb_u_u106 = (dtb_u_u98 _u_ueffTok) in (match dtb_u_u92 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u108 = Base_dVersion.v_vunaVersion in dtb_u_u108)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u110) -> (let dtb_u_u112 = ("stat:" ^ (string_of_int (((v_fingerprintOfStat dtb_u_u72) dtb_u_u110) dtb_u_u106))) in dtb_u_u112)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 89 "Vunac/Loader/CompilerId.vuna"
let v_cacheTagEff = (fun (dtb_u_u114 : string) (dtb_u_u115 : string) -> (Obj.repr ((fun (dtb_u_u123 : Core.t_EffUnit) -> (let dtb_u_u126 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u115) "VUNA_CACHE_TAG") dtb_u_u123) in (if (dtb_u_u126 <> "") then (let dtb_u_u128 = dtb_u_u126 in dtb_u_u128) else (let dtb_u_u137 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u115) dtb_u_u123) in (let dtb_u_u145 = ((((v_readNamedNear_u_udirect dtb_u_u114) dtb_u_u137) v_cacheTagFileName) dtb_u_u123) in (match dtb_u_u145 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u146) -> (let dtb_u_u148 = dtb_u_u146 in dtb_u_u148)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_compilerTagEff_u_udirect dtb_u_u114) dtb_u_u115) dtb_u_u123)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 89 "Vunac/Loader/CompilerId.vuna"
let v_cacheTagEff_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> (let dtb_u_u126 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_CACHE_TAG") _u_ueffTok) in (if (dtb_u_u126 <> "") then (let dtb_u_u128 = dtb_u_u126 in dtb_u_u128) else (let dtb_u_u137 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u145 = ((((v_readNamedNear_u_udirect nFs) dtb_u_u137) v_cacheTagFileName) _u_ueffTok) in (match dtb_u_u145 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u146) -> (let dtb_u_u148 = dtb_u_u146 in dtb_u_u148)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))

# 133 "Vunac/Loader/CompilerId.vuna"
let v_compilerFingerprintEff = (fun (dtb_u_u150 : string) (dtb_u_u151 : string) -> (Obj.repr ((fun (dtb_u_u159 : Core.t_EffUnit) -> (let dtb_u_u162 = (((v_compilerTagEff_u_udirect dtb_u_u150) dtb_u_u151) dtb_u_u159) in (let dtb_u_u164 = (v_textHashOf dtb_u_u162) in dtb_u_u164))))))

# 133 "Vunac/Loader/CompilerId.vuna"
let v_compilerFingerprintEff_u_udirect = (fun (nFs : string) (nEnv : string) _u_ueffTok -> (let dtb_u_u162 = (((v_compilerTagEff_u_udirect nFs) nEnv) _u_ueffTok) in (let dtb_u_u164 = (v_textHashOf dtb_u_u162) in dtb_u_u164)))
