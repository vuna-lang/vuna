open Vuna_runtime
type t_LwEnv = { f_LwEnv_lwShared : Vuna_dIr_dModel.t_IrShared; f_LwEnv_lwDatas : Elab_dTypes.t_DtData B_dData_dList.t_List; f_LwEnv_lwDataTbl : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwTyParams : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwUnboxedInfo : (string, Elab_dTypes.t_DtCtor, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List; f_LwEnv_lwRecordFields : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwCtors : (string, (string, bool B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwOpaques : (string, bool B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwUnboxed : (string, bool) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwHasListFamily : bool; f_LwEnv_lwDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List; f_LwEnv_lwOrigDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List; f_LwEnv_lwDefTbl : (string, Elab_dTypes.t_DtDef) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwGlobals : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwFacts : (string, Lowering_dChecks.t_TermUse) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwUnit : string }

# 74 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwDefBodyOf = (fun (name : string) (env : t_LwEnv) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (env).f_LwEnv_lwDefTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (Elab_dTypes.v_dtDefBody dtb__0)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwGlobalTyOf = (fun (name : string) (env : t_LwEnv) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (env).f_LwEnv_lwGlobals))

# 84 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwEnvShared = (fun (mc0 : t_LwEnv) -> (match mc0 with
  | { f_LwEnv_lwShared = dtb__1; f_LwEnv_lwDatas = dtb__2; f_LwEnv_lwDataTbl = dtb__3; f_LwEnv_lwTyParams = dtb__4; f_LwEnv_lwUnboxedInfo = dtb__5; f_LwEnv_lwRecordFields = dtb__6; f_LwEnv_lwCtors = dtb__7; f_LwEnv_lwOpaques = dtb__8; f_LwEnv_lwUnboxed = dtb__9; f_LwEnv_lwHasListFamily = dtb__10; f_LwEnv_lwDefs = dtb__11; f_LwEnv_lwOrigDefs = dtb__12; f_LwEnv_lwDefTbl = dtb__13; f_LwEnv_lwGlobals = dtb__14; f_LwEnv_lwFacts = dtb__15; f_LwEnv_lwUnit = dtb__16 } -> dtb__1
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwEnvWithUnit = (fun (mc0 : string) (mc1 : t_LwEnv) -> (match mc1 with
  | { f_LwEnv_lwShared = dtb__17; f_LwEnv_lwDatas = dtb__18; f_LwEnv_lwDataTbl = dtb__19; f_LwEnv_lwTyParams = dtb__20; f_LwEnv_lwUnboxedInfo = dtb__21; f_LwEnv_lwRecordFields = dtb__22; f_LwEnv_lwCtors = dtb__23; f_LwEnv_lwOpaques = dtb__24; f_LwEnv_lwUnboxed = dtb__25; f_LwEnv_lwHasListFamily = dtb__26; f_LwEnv_lwDefs = dtb__27; f_LwEnv_lwOrigDefs = dtb__28; f_LwEnv_lwDefTbl = dtb__29; f_LwEnv_lwGlobals = dtb__30; f_LwEnv_lwFacts = dtb__31; f_LwEnv_lwUnit = dtb__32 } -> { f_LwEnv_lwShared = dtb__17; f_LwEnv_lwDatas = dtb__18; f_LwEnv_lwDataTbl = dtb__19; f_LwEnv_lwTyParams = dtb__20; f_LwEnv_lwUnboxedInfo = dtb__21; f_LwEnv_lwRecordFields = dtb__22; f_LwEnv_lwCtors = dtb__23; f_LwEnv_lwOpaques = dtb__24; f_LwEnv_lwUnboxed = dtb__25; f_LwEnv_lwHasListFamily = dtb__26; f_LwEnv_lwDefs = dtb__27; f_LwEnv_lwOrigDefs = dtb__28; f_LwEnv_lwDefTbl = dtb__29; f_LwEnv_lwGlobals = dtb__30; f_LwEnv_lwFacts = dtb__31; f_LwEnv_lwUnit = mc0 }
  | _ -> failwith "DT: impossible branch"
))

# 110 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_listLength = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (1 + (v_listLength dtb__34))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Lowering/Env.vuna"
let v_pushDep = (fun (dep : string) (deps : string B_dData_dList.t_List) -> (if (dep = "") then deps else (if ((B_dData_dList.v_memName dep) deps) then deps else ((B_dData_dList.v_append deps) (B_dData_dList.C_List__x58__x58_ (dep, B_dData_dList.C_List_Nil))))))

# 119 "Vuna/Compiler/Lowering/Env.vuna"
let[@tail_mod_cons] rec v_mapSome = (fun mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__35, dtb__36) -> (match (mc0 dtb__35) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_mapSome mc0) dtb__36)
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (B_dData_dList.C_List__x58__x58_ (dtb__37, ((v_mapSome mc0) dtb__36)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 141 "Vuna/Compiler/Lowering/Env.vuna"
let v_isRecordData = (fun (d : Elab_dTypes.t_DtData) -> (if (Elab_dTypes.v_dtDataIsRecord d) then (let nd_uscrut1 = (Elab_dTypes.v_dtDataCtors d) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (match dtb__39 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> false
)) else false))

# 160 "Vuna/Compiler/Lowering/Env.vuna"
let[@tail_mod_cons] rec v_recordRtFieldsGo = (fun (mc0 : string) (mc1 : bool B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> (if dtb__40 then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__42).Elab_dTypes.f_DtFieldMeta_dtFieldIndex; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__42).Elab_dTypes.f_DtFieldMeta_dtFieldName }, (((v_recordRtFieldsGo mc0) dtb__41) dtb__43))) else (((v_recordRtFieldsGo mc0) dtb__41) dtb__43))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vuna/Compiler/Lowering/Env.vuna"
let v_recordRtFields = (fun (d : Elab_dTypes.t_DtData) -> (let nd_uscrut1 = (Elab_dTypes.v_dtDataCtors d) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (match dtb__45 with
  | B_dData_dList.C_List_Nil -> (let arity = (v_listLength (d).Elab_dTypes.f_DtData_dtDataParams) in (((v_recordRtFieldsGo (Elab_dTypes.v_dtDataName d)) ((B_dData_dList.v_drop arity) (Elab_dRepresentation.v_ctorKeepFlags dtb__44))) (Elab_dTypes.v_dtDataFields d)))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)))

# 170 "Vuna/Compiler/Lowering/Env.vuna"
let v_hasRecordRepr = (fun (d : Elab_dTypes.t_DtData) -> (if (v_isRecordData d) then (match (v_recordRtFields d) with
  | B_dData_dList.C_List_Nil -> false
  | _ -> true
) else false))

# 180 "Vuna/Compiler/Lowering/Env.vuna"
let v_rtDatasOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((B_dData_dList.v_filter (fun (d : Elab_dTypes.t_DtData) -> (B_dData_dBool.v_not (Base_dIntrinsics.v_isUnboxedCanonical (Elab_dTypes.v_dtDataName d))))) datas))

# 206 "Vuna/Compiler/Lowering/Env.vuna"
let v_locRowPair = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple3_t3_u1 = (dtb__46).Base_dSource.f_Span_spanFile; B_dData_dTuple.f_Tuple3_t3_u2 = (Base_dSource.v_spanStartLine dtb__46) }))
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Lowering/Env.vuna"
let[@tail_mod_cons] rec v_typeParamLevelsGo = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__47, dtb__48) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf dtb__47)) then (B_dData_dList.C_List__x58__x58_ (mc1, ((v_typeParamLevelsGo dtb__48) (mc1 + 1)))) else ((v_typeParamLevelsGo dtb__48) (mc1 + 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 219 "Vuna/Compiler/Lowering/Env.vuna"
let v_typeParamLevels = (fun (d : Elab_dTypes.t_DtData) -> ((v_typeParamLevelsGo (d).Elab_dTypes.f_DtData_dtDataParams) 0))

# 230 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_memIntIn = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> (if (dtb__49 = mc0) then true else ((v_memIntIn mc0) dtb__50))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_levelSlotGoIn = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__51, dtb__52) -> (if (dtb__51 = mc1) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else (((v_levelSlotGoIn dtb__52) mc1) (mc2 + 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 234 "Vuna/Compiler/Lowering/Env.vuna"
let v_levelSlotIn = (fun (levels : int B_dData_dList.t_List) (lvl : int) -> (((v_levelSlotGoIn levels) lvl) 0))

# 241 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_nthValueIn = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__54) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__53)) else ((v_nthValueIn dtb__54) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_lookupUsedIn = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__55) = mc1) then (B_dData_dTuple_dOps.v_secondOf dtb__55) else ((v_lookupUsedIn dtb__56) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 250 "Vuna/Compiler/Lowering/Env.vuna"
let v_lookupTyParamsIn = (fun (tbl : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__57) -> dtb__57
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 259 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_collectUsedLevelsFuel = (fun (fuel : int) (tps : int B_dData_dList.t_List) (table : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (lvl : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match v with
  | Core_dTerm.C_Value_VPi (dtb__58, dtb__59, dtb__60, dtb__61, dtb__62) -> (if dtb__59 then ((((((v_collectUsedLevelsFuel (fuel - 1)) tps) table) datas) (lvl + 1)) ((Core_dEval.v_applyClosure dtb__62) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__58, lvl, B_dData_dList.C_List_Nil)))))) else ((B_dData_dList.v_append ((((((v_collectUsedLevelsFuel (fuel - 1)) tps) table) datas) lvl) dtb__61)) ((((((v_collectUsedLevelsFuel (fuel - 1)) tps) table) datas) (lvl + 1)) ((Core_dEval.v_applyClosure dtb__62) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__58, lvl, B_dData_dList.C_List_Nil))))))))
  | Core_dTerm.C_Value_VNeutral (dtb__63) -> (match dtb__63 with
  | Core_dTerm.C_Neutral_NVar (dtb__64, dtb__65, dtb__66) -> ((B_dData_dList.v_append (if ((v_memIntIn dtb__65) tps) then (B_dData_dList.C_List__x58__x58_ (dtb__65, B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)) ((((((v_collectUsedSpineFuel (fuel - 1)) tps) table) datas) lvl) dtb__66))
  | Core_dTerm.C_Neutral_NGlobal (dtb__67, dtb__68) -> (match ((Elab_dRepresentation.v_findDtData dtb__67) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> (((((((v_collectFamilyArgsFuel (fuel - 1)) tps) table) datas) lvl) ((v_lookupUsedIn table) dtb__67)) dtb__68)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_collectUsedSpineFuel (fuel - 1)) tps) table) datas) lvl) dtb__68)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VType (dtb__70) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Value_VLam (dtb__71, dtb__72, dtb__73) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Value_VMeta (dtb__74, dtb__75) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Value_VApp (dtb__76, dtb__77) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Value_VCon (dtb__78, dtb__79) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Value_VCase (dtb__80, dtb__81) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Value_VProj (dtb__82, dtb__83, dtb__84, dtb__85, dtb__86) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Value_VInt (dtb__87) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Value_VNat (dtb__88) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Value_VStr (dtb__89) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Value_VBool (dtb__90) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Value_VIf (dtb__91, dtb__92, dtb__93) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Value_VFloat (dtb__94) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
# 287 "Vuna/Compiler/Lowering/Env.vuna"
and v_collectUsedSpineFuel = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) (mc2 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : int) (mc5 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_append ((((((v_collectUsedLevelsFuel (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__95)) ((((((v_collectUsedSpineFuel (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__96)))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))
# 297 "Vuna/Compiler/Lowering/Env.vuna"
and v_collectFamilyArgsFuel = (fun (fuel : int) (tps : int B_dData_dList.t_List) (table : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (lvl : int) (usedPats : int B_dData_dList.t_List) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match usedPats with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (match ((v_nthValueIn args) dtb__97) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> ((B_dData_dList.v_append ((((((v_collectUsedLevelsFuel (fuel - 1)) tps) table) datas) lvl) dtb__99)) (((((((v_collectFamilyArgsFuel (fuel - 1)) tps) table) datas) lvl) dtb__98) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_collectFamilyArgsFuel (fuel - 1)) tps) table) datas) lvl) dtb__98) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 256 "Vuna/Compiler/Lowering/Env.vuna"
let v_collectUsedLevels = (fun (tps : int B_dData_dList.t_List) (table : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (lvl : int) (v : Core_dTerm.t_Value) -> ((((((v_collectUsedLevelsFuel 256) tps) table) datas) lvl) v))

# 347 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_levelListEq = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__100, dtb__101) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> (if (dtb__100 = dtb__102) then ((v_levelListEq dtb__101) dtb__103) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_sameLevelTable = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (if (if ((B_dData_dTuple_dOps.v_firstOf dtb__104) = (B_dData_dTuple_dOps.v_firstOf dtb__106)) then ((v_levelListEq (B_dData_dTuple_dOps.v_secondOf dtb__104)) (B_dData_dTuple_dOps.v_secondOf dtb__106)) else false) then ((v_sameLevelTable dtb__105) dtb__107) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_usedSlotCount = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> ((B_dData_dList.v_length (v_typeParamLevels dtb__108)) + (v_usedSlotCount dtb__109))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vuna/Compiler/Lowering/Env.vuna"
let v_usedFixRounds = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (1 + (v_usedSlotCount datas)))

# 386 "Vuna/Compiler/Lowering/Env.vuna"
let v_recordFieldsOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = (v_recordRtFields d) })) ((B_dData_dList.v_filter v_hasRecordRepr) ((B_dData_dList.v_filter (fun (d : Elab_dTypes.t_DtData) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Elab_dTypes.v_dtDataName d)) (Elab_dRepresentation.v_unboxedFamilySet datas))))) datas))))

# 394 "Vuna/Compiler/Lowering/Env.vuna"
let v_floatRenderRefName = "Base.Data.Float.floatRender"

# 431 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_anyDataName = (fun (mc0 : (string) -> bool) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__110, dtb__111) -> (if (mc0 (Base_dSource.v_lastSeg (Elab_dTypes.v_dtDataName dtb__110))) then true else ((v_anyDataName mc0) dtb__111))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Lowering/Env.vuna"
let v_lookupFacts = (fun (facts : (string, Lowering_dChecks.t_TermUse) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) facts) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__112) -> dtb__112
  | B_dData_dMaybe.C_Maybe_Nothing -> { Lowering_dChecks.f_TermUse_termUseDeps = B_dData_dList.C_List_Nil; Lowering_dChecks.f_TermUse_termUseFlags = Lowering_dChecks.v_noUseFlags; Lowering_dChecks.f_TermUse_termUseFloatLit = false }
  | _ -> failwith "DT: impossible branch"
))

# 402 "Vuna/Compiler/Lowering/Env.vuna"
let v_factsOf = (fun (env : t_LwEnv) (name : string) -> ((v_lookupFacts (env).f_LwEnv_lwFacts) name))

# 398 "Vuna/Compiler/Lowering/Env.vuna"
let v_factsDepsOf = (fun (env : t_LwEnv) (name : string) -> ((B_dData_dList.v_map (fun (d : string) -> (if (d = "strFromFloat") then v_floatRenderRefName else d))) (((v_factsOf env) name)).Lowering_dChecks.f_TermUse_termUseDeps))

# 436 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_anyDefFlag = (fun (mc0 : (Lowering_dChecks.t_TermUse) -> bool) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc2 : (string, Lowering_dChecks.t_TermUse) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (if (mc0 ((v_lookupFacts mc2) (Elab_dTypes.v_dtDefName dtb__113))) then true else (((v_anyDefFlag mc0) dtb__114) mc2))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 459 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_findFamilyCtor = (fun (mc0 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__115, dtb__116) -> (if ((Elab_dTypes.v_dtCtorName dtb__115) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__115)) else ((v_findFamilyCtor dtb__116) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 463 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_findListFamilyData = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__117, dtb__118) -> (if ((Elab_dTypes.v_dtDataName dtb__117) = Base_dIntrinsics.v_listFamilyName) then (B_dData_dMaybe.C_Maybe_Just (dtb__117)) else (v_findListFamilyData dtb__118))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 447 "Vuna/Compiler/Lowering/Env.vuna"
let v_listFamOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match (v_findListFamilyData datas) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__119) -> (match ((v_findFamilyCtor (Elab_dTypes.v_dtDataCtors dtb__119)) Base_dIntrinsics.v_listNilCtor) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__120) -> (match ((v_findFamilyCtor (Elab_dTypes.v_dtDataCtors dtb__119)) Base_dIntrinsics.v_listConsCtor) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__121) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrListFam_irListFamily = (Elab_dTypes.v_dtDataName dtb__119); Vuna_dIr_dModel.f_IrListFam_irListNil = (Elab_dTypes.v_dtCtorName dtb__120); Vuna_dIr_dModel.f_IrListFam_irListCons = (Elab_dTypes.v_dtCtorName dtb__121) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 472 "Vuna/Compiler/Lowering/Env.vuna"
let v_ctorStrEntry = (fun (mc0 : (string, string, bool B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__122; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__123; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__124 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__122; B_dData_dTuple.f_Tuple2_t2_u1 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__123; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__124 } }
  | _ -> failwith "DT: impossible branch"
))

# 475 "Vuna/Compiler/Lowering/Env.vuna"
let v_ctorTableOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dTuple.f_Tuple3_t3_u0 = (Elab_dTypes.v_dtCtorName c); B_dData_dTuple.f_Tuple3_t3_u1 = (Elab_dTypes.v_dtCtorFamily c); B_dData_dTuple.f_Tuple3_t3_u2 = (Elab_dRepresentation.v_ctorKeepFlags c) })) (Elab_dTypes.v_dtDataCtors d)))) datas))

# 408 "Vuna/Compiler/Lowering/Env.vuna"
let v_lowerSharedOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (facts : (string, Lowering_dChecks.t_TermUse) B_dContainer_dHashMap.t_HashMap) -> (let runtime = (v_rtDatasOf datas) in (let locRows = ((v_mapSome v_locRowPair) defs) in (let usesTrace = (((v_anyDefFlag (fun (f : Lowering_dChecks.t_TermUse) -> ((f).Lowering_dChecks.f_TermUse_termUseFlags).Lowering_dChecks.f_UseFlags_useFlagsTrace)) defs) facts) in (let usesObs = (((v_anyDefFlag (fun (f : Lowering_dChecks.t_TermUse) -> ((f).Lowering_dChecks.f_TermUse_termUseFlags).Lowering_dChecks.f_UseFlags_useFlagsObs)) defs) facts) in (let usesHost = (if (if (((v_anyDefFlag (fun (f : Lowering_dChecks.t_TermUse) -> ((f).Lowering_dChecks.f_TermUse_termUseFlags).Lowering_dChecks.f_UseFlags_useFlagsHost)) defs) facts) then true else usesTrace) then true else usesObs) in (let usesEff = (((v_anyDefFlag (fun (f : Lowering_dChecks.t_TermUse) -> ((f).Lowering_dChecks.f_TermUse_termUseFlags).Lowering_dChecks.f_UseFlags_useFlagsEff)) defs) facts) in { Vuna_dIr_dModel.f_IrShared_irSharedRecordFields = (v_recordFieldsOf runtime); Vuna_dIr_dModel.f_IrShared_irSharedListFam = (v_listFamOf runtime); Vuna_dIr_dModel.f_IrShared_irSharedUsesFloat = (((v_anyDefFlag (fun (f : Lowering_dChecks.t_TermUse) -> (if ((f).Lowering_dChecks.f_TermUse_termUseFlags).Lowering_dChecks.f_UseFlags_useFlagsFloat then true else (f).Lowering_dChecks.f_TermUse_termUseFloatLit))) defs) facts); Vuna_dIr_dModel.f_IrShared_irSharedUsesTrace = usesTrace; Vuna_dIr_dModel.f_IrShared_irSharedUsesObs = usesObs; Vuna_dIr_dModel.f_IrShared_irSharedDefLocs = locRows; Vuna_dIr_dModel.f_IrShared_irSharedCtorShapes = (v_ctorTableOf runtime); Vuna_dIr_dModel.f_IrShared_irSharedUsesHost = usesHost; Vuna_dIr_dModel.f_IrShared_irSharedUsesEff = usesEff; Vuna_dIr_dModel.f_IrShared_irSharedVecFlat = ((v_anyDataName (fun (d : string) -> (d = Base_dIntrinsics.v_vecFlatMarkerName))) datas) })))))))

# 469 "Vuna/Compiler/Lowering/Env.vuna"
let v_ctorStrTblOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((B_dData_dList.v_map v_ctorStrEntry) (v_ctorTableOf datas)))

# 501 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_eraseDefsGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
  | Elab_dTypes.C_DtDef_DtDef (dtb__127, dtb__128, dtb__129, dtb__130) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__127) mc0) then ((Base_dCommon.v_bind (Lowering_dErased.v_eraseTerm dtb__129)) (fun (body2 : Core_dTerm.t_Term) -> (((v_eraseDefsGo mc0) dtb__126) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtDef (dtb__127, dtb__128, body2, dtb__130)), mc2))))) else (((v_eraseDefsGo mc0) dtb__126) (B_dData_dList.C_List__x58__x58_ (dtb__125, mc2))))
  | _ -> (((v_eraseDefsGo mc0) dtb__126) (B_dData_dList.C_List__x58__x58_ (dtb__125, mc2)))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 494 "Vuna/Compiler/Lowering/Env.vuna"
let v_eraseDefs = (fun (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let runtimeNames = ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (B_dData_dTuple_dOps.v_firstOf ((Lowering_dChecks.v_partitionDefs (Lowering_dChecks.v_defTable defs)) defs))) in (let runtimeTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = true })) runtimeNames)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) in (((v_eraseDefsGo runtimeTbl) defs) B_dData_dList.C_List_Nil))))

# 555 "Vuna/Compiler/Lowering/Env.vuna"
let v_intrinsicUseFlagsTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = { Lowering_dChecks.f_UseFlags_useFlagsFloat = true; Lowering_dChecks.f_UseFlags_useFlagsTrace = false; Lowering_dChecks.f_UseFlags_useFlagsObs = false; Lowering_dChecks.f_UseFlags_useFlagsHost = false; Lowering_dChecks.f_UseFlags_useFlagsEff = false } })) Base_dIntrinsics.v_floatIntrinsicNames)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = { Lowering_dChecks.f_UseFlags_useFlagsFloat = false; Lowering_dChecks.f_UseFlags_useFlagsTrace = true; Lowering_dChecks.f_UseFlags_useFlagsObs = false; Lowering_dChecks.f_UseFlags_useFlagsHost = false; Lowering_dChecks.f_UseFlags_useFlagsEff = false } })) Base_dIntrinsics.v_logIntrinsicNames)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = { Lowering_dChecks.f_UseFlags_useFlagsFloat = false; Lowering_dChecks.f_UseFlags_useFlagsTrace = false; Lowering_dChecks.f_UseFlags_useFlagsObs = true; Lowering_dChecks.f_UseFlags_useFlagsHost = false; Lowering_dChecks.f_UseFlags_useFlagsEff = false } })) Base_dIntrinsics.v_obsIntrinsicNames)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = { Lowering_dChecks.f_UseFlags_useFlagsFloat = false; Lowering_dChecks.f_UseFlags_useFlagsTrace = false; Lowering_dChecks.f_UseFlags_useFlagsObs = false; Lowering_dChecks.f_UseFlags_useFlagsHost = true; Lowering_dChecks.f_UseFlags_useFlagsEff = false } })) Base_dIntrinsics.v_hostIntrinsicNames)) ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = { Lowering_dChecks.f_UseFlags_useFlagsFloat = false; Lowering_dChecks.f_UseFlags_useFlagsTrace = false; Lowering_dChecks.f_UseFlags_useFlagsObs = false; Lowering_dChecks.f_UseFlags_useFlagsHost = false; Lowering_dChecks.f_UseFlags_useFlagsEff = true } })) Base_dIntrinsics.v_effIntrinsicNames)))))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil))

# 561 "Vuna/Compiler/Lowering/Env.vuna"
let v_useFlagsOfName = (fun (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) v_intrinsicUseFlagsTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__131) -> dtb__131
  | B_dData_dMaybe.C_Maybe_Nothing -> Lowering_dChecks.v_noUseFlags
  | _ -> failwith "DT: impossible branch"
))

# 548 "Vuna/Compiler/Lowering/Env.vuna"
let v_defFactsOf = (fun (names : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> { Lowering_dChecks.f_TermUse_termUseDeps = B_dData_dList.C_List_Nil; Lowering_dChecks.f_TermUse_termUseFlags = Lowering_dChecks.v_noUseFlags; Lowering_dChecks.f_TermUse_termUseFloatLit = false }
  | B_dData_dMaybe.C_Maybe_Just (dtb__132) -> (((Lowering_dChecks.v_termUseInto names) v_useFlagsOfName) dtb__132)
  | _ -> failwith "DT: impossible branch"
))

# 568 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_defTblOf = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__133, dtb__134) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Elab_dTypes.v_dtDefName dtb__133)) dtb__133) (v_defTblOf dtb__134))
  | B_dData_dList.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Lowering/Env.vuna"
let v_strTblOf = (fun pairs -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) pairs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 577 "Vuna/Compiler/Lowering/Env.vuna"
let v_dataTblOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 581 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_hasDataNamed = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__135, dtb__136) -> (if ((Elab_dTypes.v_dtDataName dtb__135) = mc0) then true else ((v_hasDataNamed mc0) dtb__136))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Lowering/Env.vuna"
let v_isTypeHeadOpaqueDatas = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (name : string) -> ((Elab_dMeta.v_isTypeHeadOpaqueFor (fun (n : string) -> ((v_hasDataNamed n) datas))) name))

# 189 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_ctorOpaqueGo = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Value) (mc4 : int B_dData_dList.t_List) (mc5 : bool B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (match dtb__137 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__139; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__140 } -> (match mc3 with
  | Core_dTerm.C_Value_VPi (dtb__141, dtb__142, dtb__143, dtb__144, dtb__145) -> (let fieldOpaque = ((Elab_dMeta.v_opaqueDeclFieldOf (fun (x : Core_dTerm.t_Value) -> (((((((Elab_dMeta.v_valueOpaqueScoped (fun (y : Core_dTerm.t_Value) -> y)) false) (fun (l : int) -> (((B_dData_dList.v_mem B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) l) mc4))) (v_isTypeHeadOpaqueDatas mc0)) mc2) mc4) x))) dtb__144) in (let flag = ((Elab_dMeta.v_needsRuntimeCastFlag dtb__140) fieldOpaque) in (let fam2 = (if (Elab_dMeta.v_isFamilyKindValue dtb__144) then (B_dData_dList.C_List__x58__x58_ (mc2, mc4)) else mc4) in (let next = ((Core_dEval.v_applyClosure dtb__145) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__141, mc2, B_dData_dList.C_List_Nil))))) in ((((((v_ctorOpaqueGo mc0) dtb__138) (mc2 + 1)) next) fam2) (B_dData_dList.C_List__x58__x58_ (flag, mc5)))))))
  | _ -> (B_dData_dList.v_reverse mc5)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc5)
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Compiler/Lowering/Env.vuna"
let v_ctorOpaqueFlagsOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (c : Elab_dTypes.t_DtCtor) -> ((((((v_ctorOpaqueGo datas) (Elab_dTypes.v_dtCtorTelescope c)) 0) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType c))) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 309 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_ctorUsedLevels = (fun (mc0 : int B_dData_dList.t_List) (mc1 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc3 : int B_dData_dList.t_List) (mc4 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : int) (mc6 : Core_dTerm.t_Value) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__146, dtb__147) -> (match dtb__146 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__148; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__149 } -> (match mc6 with
  | Core_dTerm.C_Value_VPi (dtb__150, dtb__151, dtb__152, dtb__153, dtb__154) -> (let isOpq = (((((((Elab_dMeta.v_valueOpaqueScoped (fun (x : Core_dTerm.t_Value) -> x)) false) (fun (l : int) -> (((B_dData_dList.v_mem B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) l) mc3))) (v_isTypeHeadOpaqueDatas mc2)) mc5) mc3) dtb__153) in (let fam2 = (if (Elab_dMeta.v_isFamilyKindValue dtb__153) then (B_dData_dList.C_List__x58__x58_ (mc5, mc3)) else mc3) in (let next = ((Core_dEval.v_applyClosure dtb__154) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__150, mc5, B_dData_dList.C_List_Nil))))) in (if (Core_dTerm.v_rigIsErased dtb__149) then (((((((v_ctorUsedLevels mc0) mc1) mc2) fam2) dtb__147) (mc5 + 1)) next) else (if isOpq then (((((((v_ctorUsedLevels mc0) mc1) mc2) fam2) dtb__147) (mc5 + 1)) next) else ((B_dData_dList.v_append (((((v_collectUsedLevels mc0) mc1) mc2) mc5) dtb__153)) (((((((v_ctorUsedLevels mc0) mc1) mc2) fam2) dtb__147) (mc5 + 1)) next)))))))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 338 "Vuna/Compiler/Lowering/Env.vuna"
let v_dataUsedLevels = (fun (d : Elab_dTypes.t_DtData) (table : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (let raw = ((B_dData_dList.v_concatMap (fun (c : Elab_dTypes.t_DtCtor) -> (((((((v_ctorUsedLevels (v_typeParamLevels d)) table) datas) B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorTelescope c)) 0) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType c))))) (Elab_dTypes.v_dtDataCtors d)) in ((B_dData_dList.v_filter (fun (l : int) -> ((v_memIntIn l) raw))) (v_typeParamLevels d))))

# 373 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_usedTableFixFuel = (fun (fuel : int) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (table : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then table else (let next = ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dataUsedLevels d) table) datas) })) datas) in (if ((v_sameLevelTable next) table) then next else (((v_usedTableFixFuel (fuel - 1)) datas) next)))))

# 370 "Vuna/Compiler/Lowering/Env.vuna"
let v_usedTableFix = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (table : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_usedTableFixFuel (v_usedFixRounds datas)) datas) table))

# 383 "Vuna/Compiler/Lowering/Env.vuna"
let v_tyParamsOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((v_usedTableFix datas) ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) datas)))

# 481 "Vuna/Compiler/Lowering/Env.vuna"
let v_ctorOpaqueTableOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_ctorOpaqueFlagsOf datas) c) })) (Elab_dTypes.v_dtDataCtors d)))) datas))

# 585 "Vuna/Compiler/Lowering/Env.vuna"
let rec v_nameSetOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__155) true) (v_nameSetOf dtb__156))
  | B_dData_dList.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 540 "Vuna/Compiler/Lowering/Env.vuna"
let v_defFactsTblOf = (fun (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let names = (v_nameSetOf (B_dData_dList.C_List__x58__x58_ ("strFromFloat", (Lowering_dChecks.v_runtimeNamesOf defs)))) in ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_defFactsOf names) d) })) defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil))))

# 515 "Vuna/Compiler/Lowering/Env.vuna"
let v_mkLwEnvFromErased = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (origDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (unit : string) -> (let facts = (v_defFactsTblOf defs) in (let shared = (((v_lowerSharedOf datas) defs) facts) in (let runtime = (v_rtDatasOf datas) in { f_LwEnv_lwShared = shared; f_LwEnv_lwDatas = runtime; f_LwEnv_lwDataTbl = (v_dataTblOf runtime); f_LwEnv_lwTyParams = (v_strTblOf (v_tyParamsOf runtime)); f_LwEnv_lwUnboxedInfo = (Elab_dRepresentation.v_unboxedInfoOf runtime); f_LwEnv_lwRecordFields = (v_strTblOf (shared).Vuna_dIr_dModel.f_IrShared_irSharedRecordFields); f_LwEnv_lwCtors = (v_strTblOf (v_ctorStrTblOf runtime)); f_LwEnv_lwOpaques = (v_strTblOf (v_ctorOpaqueTableOf runtime)); f_LwEnv_lwUnboxed = (B_dContainer_dHashMap.v_ofNames (Elab_dRepresentation.v_unboxedFamilySet runtime)); f_LwEnv_lwHasListFamily = ((v_hasDataNamed Base_dIntrinsics.v_listFamilyName) datas); f_LwEnv_lwDefs = defs; f_LwEnv_lwOrigDefs = origDefs; f_LwEnv_lwDefTbl = (v_defTblOf defs); f_LwEnv_lwGlobals = (v_strTblOf globals); f_LwEnv_lwFacts = facts; f_LwEnv_lwUnit = unit }))))

# 486 "Vuna/Compiler/Lowering/Env.vuna"
let v_mkLwEnv = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (unit : string) -> ((Base_dCommon.v_bind (v_eraseDefs defs)) (fun (defs2 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((((((v_mkLwEnvFromErased datas) defs2) defs) globals) unit))))))

# 34 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwShared = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__157; f_LwEnv_lwDatas = dtb__158; f_LwEnv_lwDataTbl = dtb__159; f_LwEnv_lwTyParams = dtb__160; f_LwEnv_lwUnboxedInfo = dtb__161; f_LwEnv_lwRecordFields = dtb__162; f_LwEnv_lwCtors = dtb__163; f_LwEnv_lwOpaques = dtb__164; f_LwEnv_lwUnboxed = dtb__165; f_LwEnv_lwHasListFamily = dtb__166; f_LwEnv_lwDefs = dtb__167; f_LwEnv_lwOrigDefs = dtb__168; f_LwEnv_lwDefTbl = dtb__169; f_LwEnv_lwGlobals = dtb__170; f_LwEnv_lwFacts = dtb__171; f_LwEnv_lwUnit = dtb__172 } -> dtb__157
  | _ -> failwith "DT: impossible branch"
))

# 36 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwDatas = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__173; f_LwEnv_lwDatas = dtb__174; f_LwEnv_lwDataTbl = dtb__175; f_LwEnv_lwTyParams = dtb__176; f_LwEnv_lwUnboxedInfo = dtb__177; f_LwEnv_lwRecordFields = dtb__178; f_LwEnv_lwCtors = dtb__179; f_LwEnv_lwOpaques = dtb__180; f_LwEnv_lwUnboxed = dtb__181; f_LwEnv_lwHasListFamily = dtb__182; f_LwEnv_lwDefs = dtb__183; f_LwEnv_lwOrigDefs = dtb__184; f_LwEnv_lwDefTbl = dtb__185; f_LwEnv_lwGlobals = dtb__186; f_LwEnv_lwFacts = dtb__187; f_LwEnv_lwUnit = dtb__188 } -> dtb__174
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwDataTbl = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__189; f_LwEnv_lwDatas = dtb__190; f_LwEnv_lwDataTbl = dtb__191; f_LwEnv_lwTyParams = dtb__192; f_LwEnv_lwUnboxedInfo = dtb__193; f_LwEnv_lwRecordFields = dtb__194; f_LwEnv_lwCtors = dtb__195; f_LwEnv_lwOpaques = dtb__196; f_LwEnv_lwUnboxed = dtb__197; f_LwEnv_lwHasListFamily = dtb__198; f_LwEnv_lwDefs = dtb__199; f_LwEnv_lwOrigDefs = dtb__200; f_LwEnv_lwDefTbl = dtb__201; f_LwEnv_lwGlobals = dtb__202; f_LwEnv_lwFacts = dtb__203; f_LwEnv_lwUnit = dtb__204 } -> dtb__191
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwTyParams = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__205; f_LwEnv_lwDatas = dtb__206; f_LwEnv_lwDataTbl = dtb__207; f_LwEnv_lwTyParams = dtb__208; f_LwEnv_lwUnboxedInfo = dtb__209; f_LwEnv_lwRecordFields = dtb__210; f_LwEnv_lwCtors = dtb__211; f_LwEnv_lwOpaques = dtb__212; f_LwEnv_lwUnboxed = dtb__213; f_LwEnv_lwHasListFamily = dtb__214; f_LwEnv_lwDefs = dtb__215; f_LwEnv_lwOrigDefs = dtb__216; f_LwEnv_lwDefTbl = dtb__217; f_LwEnv_lwGlobals = dtb__218; f_LwEnv_lwFacts = dtb__219; f_LwEnv_lwUnit = dtb__220 } -> dtb__208
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwUnboxedInfo = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__221; f_LwEnv_lwDatas = dtb__222; f_LwEnv_lwDataTbl = dtb__223; f_LwEnv_lwTyParams = dtb__224; f_LwEnv_lwUnboxedInfo = dtb__225; f_LwEnv_lwRecordFields = dtb__226; f_LwEnv_lwCtors = dtb__227; f_LwEnv_lwOpaques = dtb__228; f_LwEnv_lwUnboxed = dtb__229; f_LwEnv_lwHasListFamily = dtb__230; f_LwEnv_lwDefs = dtb__231; f_LwEnv_lwOrigDefs = dtb__232; f_LwEnv_lwDefTbl = dtb__233; f_LwEnv_lwGlobals = dtb__234; f_LwEnv_lwFacts = dtb__235; f_LwEnv_lwUnit = dtb__236 } -> dtb__225
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwRecordFields = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__237; f_LwEnv_lwDatas = dtb__238; f_LwEnv_lwDataTbl = dtb__239; f_LwEnv_lwTyParams = dtb__240; f_LwEnv_lwUnboxedInfo = dtb__241; f_LwEnv_lwRecordFields = dtb__242; f_LwEnv_lwCtors = dtb__243; f_LwEnv_lwOpaques = dtb__244; f_LwEnv_lwUnboxed = dtb__245; f_LwEnv_lwHasListFamily = dtb__246; f_LwEnv_lwDefs = dtb__247; f_LwEnv_lwOrigDefs = dtb__248; f_LwEnv_lwDefTbl = dtb__249; f_LwEnv_lwGlobals = dtb__250; f_LwEnv_lwFacts = dtb__251; f_LwEnv_lwUnit = dtb__252 } -> dtb__242
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwCtors = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__253; f_LwEnv_lwDatas = dtb__254; f_LwEnv_lwDataTbl = dtb__255; f_LwEnv_lwTyParams = dtb__256; f_LwEnv_lwUnboxedInfo = dtb__257; f_LwEnv_lwRecordFields = dtb__258; f_LwEnv_lwCtors = dtb__259; f_LwEnv_lwOpaques = dtb__260; f_LwEnv_lwUnboxed = dtb__261; f_LwEnv_lwHasListFamily = dtb__262; f_LwEnv_lwDefs = dtb__263; f_LwEnv_lwOrigDefs = dtb__264; f_LwEnv_lwDefTbl = dtb__265; f_LwEnv_lwGlobals = dtb__266; f_LwEnv_lwFacts = dtb__267; f_LwEnv_lwUnit = dtb__268 } -> dtb__259
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwOpaques = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__269; f_LwEnv_lwDatas = dtb__270; f_LwEnv_lwDataTbl = dtb__271; f_LwEnv_lwTyParams = dtb__272; f_LwEnv_lwUnboxedInfo = dtb__273; f_LwEnv_lwRecordFields = dtb__274; f_LwEnv_lwCtors = dtb__275; f_LwEnv_lwOpaques = dtb__276; f_LwEnv_lwUnboxed = dtb__277; f_LwEnv_lwHasListFamily = dtb__278; f_LwEnv_lwDefs = dtb__279; f_LwEnv_lwOrigDefs = dtb__280; f_LwEnv_lwDefTbl = dtb__281; f_LwEnv_lwGlobals = dtb__282; f_LwEnv_lwFacts = dtb__283; f_LwEnv_lwUnit = dtb__284 } -> dtb__276
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwUnboxed = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__285; f_LwEnv_lwDatas = dtb__286; f_LwEnv_lwDataTbl = dtb__287; f_LwEnv_lwTyParams = dtb__288; f_LwEnv_lwUnboxedInfo = dtb__289; f_LwEnv_lwRecordFields = dtb__290; f_LwEnv_lwCtors = dtb__291; f_LwEnv_lwOpaques = dtb__292; f_LwEnv_lwUnboxed = dtb__293; f_LwEnv_lwHasListFamily = dtb__294; f_LwEnv_lwDefs = dtb__295; f_LwEnv_lwOrigDefs = dtb__296; f_LwEnv_lwDefTbl = dtb__297; f_LwEnv_lwGlobals = dtb__298; f_LwEnv_lwFacts = dtb__299; f_LwEnv_lwUnit = dtb__300 } -> dtb__293
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwHasListFamily = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__301; f_LwEnv_lwDatas = dtb__302; f_LwEnv_lwDataTbl = dtb__303; f_LwEnv_lwTyParams = dtb__304; f_LwEnv_lwUnboxedInfo = dtb__305; f_LwEnv_lwRecordFields = dtb__306; f_LwEnv_lwCtors = dtb__307; f_LwEnv_lwOpaques = dtb__308; f_LwEnv_lwUnboxed = dtb__309; f_LwEnv_lwHasListFamily = dtb__310; f_LwEnv_lwDefs = dtb__311; f_LwEnv_lwOrigDefs = dtb__312; f_LwEnv_lwDefTbl = dtb__313; f_LwEnv_lwGlobals = dtb__314; f_LwEnv_lwFacts = dtb__315; f_LwEnv_lwUnit = dtb__316 } -> dtb__310
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwDefs = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__317; f_LwEnv_lwDatas = dtb__318; f_LwEnv_lwDataTbl = dtb__319; f_LwEnv_lwTyParams = dtb__320; f_LwEnv_lwUnboxedInfo = dtb__321; f_LwEnv_lwRecordFields = dtb__322; f_LwEnv_lwCtors = dtb__323; f_LwEnv_lwOpaques = dtb__324; f_LwEnv_lwUnboxed = dtb__325; f_LwEnv_lwHasListFamily = dtb__326; f_LwEnv_lwDefs = dtb__327; f_LwEnv_lwOrigDefs = dtb__328; f_LwEnv_lwDefTbl = dtb__329; f_LwEnv_lwGlobals = dtb__330; f_LwEnv_lwFacts = dtb__331; f_LwEnv_lwUnit = dtb__332 } -> dtb__327
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwOrigDefs = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__333; f_LwEnv_lwDatas = dtb__334; f_LwEnv_lwDataTbl = dtb__335; f_LwEnv_lwTyParams = dtb__336; f_LwEnv_lwUnboxedInfo = dtb__337; f_LwEnv_lwRecordFields = dtb__338; f_LwEnv_lwCtors = dtb__339; f_LwEnv_lwOpaques = dtb__340; f_LwEnv_lwUnboxed = dtb__341; f_LwEnv_lwHasListFamily = dtb__342; f_LwEnv_lwDefs = dtb__343; f_LwEnv_lwOrigDefs = dtb__344; f_LwEnv_lwDefTbl = dtb__345; f_LwEnv_lwGlobals = dtb__346; f_LwEnv_lwFacts = dtb__347; f_LwEnv_lwUnit = dtb__348 } -> dtb__344
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwDefTbl = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__349; f_LwEnv_lwDatas = dtb__350; f_LwEnv_lwDataTbl = dtb__351; f_LwEnv_lwTyParams = dtb__352; f_LwEnv_lwUnboxedInfo = dtb__353; f_LwEnv_lwRecordFields = dtb__354; f_LwEnv_lwCtors = dtb__355; f_LwEnv_lwOpaques = dtb__356; f_LwEnv_lwUnboxed = dtb__357; f_LwEnv_lwHasListFamily = dtb__358; f_LwEnv_lwDefs = dtb__359; f_LwEnv_lwOrigDefs = dtb__360; f_LwEnv_lwDefTbl = dtb__361; f_LwEnv_lwGlobals = dtb__362; f_LwEnv_lwFacts = dtb__363; f_LwEnv_lwUnit = dtb__364 } -> dtb__361
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwGlobals = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__365; f_LwEnv_lwDatas = dtb__366; f_LwEnv_lwDataTbl = dtb__367; f_LwEnv_lwTyParams = dtb__368; f_LwEnv_lwUnboxedInfo = dtb__369; f_LwEnv_lwRecordFields = dtb__370; f_LwEnv_lwCtors = dtb__371; f_LwEnv_lwOpaques = dtb__372; f_LwEnv_lwUnboxed = dtb__373; f_LwEnv_lwHasListFamily = dtb__374; f_LwEnv_lwDefs = dtb__375; f_LwEnv_lwOrigDefs = dtb__376; f_LwEnv_lwDefTbl = dtb__377; f_LwEnv_lwGlobals = dtb__378; f_LwEnv_lwFacts = dtb__379; f_LwEnv_lwUnit = dtb__380 } -> dtb__378
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwFacts = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__381; f_LwEnv_lwDatas = dtb__382; f_LwEnv_lwDataTbl = dtb__383; f_LwEnv_lwTyParams = dtb__384; f_LwEnv_lwUnboxedInfo = dtb__385; f_LwEnv_lwRecordFields = dtb__386; f_LwEnv_lwCtors = dtb__387; f_LwEnv_lwOpaques = dtb__388; f_LwEnv_lwUnboxed = dtb__389; f_LwEnv_lwHasListFamily = dtb__390; f_LwEnv_lwDefs = dtb__391; f_LwEnv_lwOrigDefs = dtb__392; f_LwEnv_lwDefTbl = dtb__393; f_LwEnv_lwGlobals = dtb__394; f_LwEnv_lwFacts = dtb__395; f_LwEnv_lwUnit = dtb__396 } -> dtb__395
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Lowering/Env.vuna"
let v_lwUnit = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__397; f_LwEnv_lwDatas = dtb__398; f_LwEnv_lwDataTbl = dtb__399; f_LwEnv_lwTyParams = dtb__400; f_LwEnv_lwUnboxedInfo = dtb__401; f_LwEnv_lwRecordFields = dtb__402; f_LwEnv_lwCtors = dtb__403; f_LwEnv_lwOpaques = dtb__404; f_LwEnv_lwUnboxed = dtb__405; f_LwEnv_lwHasListFamily = dtb__406; f_LwEnv_lwDefs = dtb__407; f_LwEnv_lwOrigDefs = dtb__408; f_LwEnv_lwDefTbl = dtb__409; f_LwEnv_lwGlobals = dtb__410; f_LwEnv_lwFacts = dtb__411; f_LwEnv_lwUnit = dtb__412 } -> dtb__412
  | _ -> failwith "DT: impossible branch"
))
