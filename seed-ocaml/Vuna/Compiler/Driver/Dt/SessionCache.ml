open Vuna_runtime
type t_AuxCache = { f_AuxCache_auxCacheKey : string; f_AuxCache_auxCacheDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_AuxCache_auxCacheStart : (Elab_dTypes.t_Ec, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2; f_AuxCache_auxCacheDepCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List; f_AuxCache_auxCacheCleanCps : Driver_dCache.t_CachedProgram B_dData_dList.t_List }

# 25 "Vuna/Compiler/Driver/Dt/SessionCache.vuna"
let v_auxKeyOne = (fun (m : Driver_dIface.t_ModuleState) -> (String.concat "" [(Driver_dIface.v_msNameOf m); ":"; (Driver_dIface.v_msIfaceHashOf m)]))

# 29 "Vuna/Compiler/Driver/Dt/SessionCache.vuna"
let v_dtAuxKey = (fun (pkg : string) (deps : Driver_dIface.t_ModuleState B_dData_dList.t_List) (clean : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (string_of_int (Driver_dIface.v_hashTextStrong (String.concat "" ["aux|"; pkg; "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) deps)); "|"; ((B_dData_dString.v_join ";") ((B_dData_dList.v_map v_auxKeyOne) clean))]))))

# 35 "Vuna/Compiler/Driver/Dt/SessionCache.vuna"
let v_dtAuxOfCache = (fun (mc0 : string) (mc1 : t_AuxCache B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (if ((dtb__0).f_AuxCache_auxCacheKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 17 "Vuna/Compiler/Driver/Dt/SessionCache.vuna"
let v_auxCacheKey = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__1; f_AuxCache_auxCacheDecls = dtb__2; f_AuxCache_auxCacheStart = dtb__3; f_AuxCache_auxCacheDepCps = dtb__4; f_AuxCache_auxCacheCleanCps = dtb__5 } -> dtb__1
  | _ -> failwith "DT: impossible branch"
))

# 18 "Vuna/Compiler/Driver/Dt/SessionCache.vuna"
let v_auxCacheDecls = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__6; f_AuxCache_auxCacheDecls = dtb__7; f_AuxCache_auxCacheStart = dtb__8; f_AuxCache_auxCacheDepCps = dtb__9; f_AuxCache_auxCacheCleanCps = dtb__10 } -> dtb__7
  | _ -> failwith "DT: impossible branch"
))

# 19 "Vuna/Compiler/Driver/Dt/SessionCache.vuna"
let v_auxCacheStart = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__11; f_AuxCache_auxCacheDecls = dtb__12; f_AuxCache_auxCacheStart = dtb__13; f_AuxCache_auxCacheDepCps = dtb__14; f_AuxCache_auxCacheCleanCps = dtb__15 } -> dtb__13
  | _ -> failwith "DT: impossible branch"
))

# 20 "Vuna/Compiler/Driver/Dt/SessionCache.vuna"
let v_auxCacheDepCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__16; f_AuxCache_auxCacheDecls = dtb__17; f_AuxCache_auxCacheStart = dtb__18; f_AuxCache_auxCacheDepCps = dtb__19; f_AuxCache_auxCacheCleanCps = dtb__20 } -> dtb__19
  | _ -> failwith "DT: impossible branch"
))

# 21 "Vuna/Compiler/Driver/Dt/SessionCache.vuna"
let v_auxCacheCleanCps = (fun (p : t_AuxCache) -> (match p with
  | { f_AuxCache_auxCacheKey = dtb__21; f_AuxCache_auxCacheDecls = dtb__22; f_AuxCache_auxCacheStart = dtb__23; f_AuxCache_auxCacheDepCps = dtb__24; f_AuxCache_auxCacheCleanCps = dtb__25 } -> dtb__25
  | _ -> failwith "DT: impossible branch"
))
