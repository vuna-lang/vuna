open Vuna_runtime
type t_LwEnv = { f_LwEnv_lwShared : Vuna_dIr_dModel.t_IrShared; f_LwEnv_lwDatas : Elab_dTypes.t_DtData Vuna_dCore.t_List; f_LwEnv_lwDataTbl : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwTyParams : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwUnboxedInfo : (string, Elab_dTypes.t_DtCtor, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List; f_LwEnv_lwRecordFields : (string, (int, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwCtors : (string, (string, bool Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwOpaques : (string, bool Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwUnboxed : (string, bool) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwHasListFamily : bool; f_LwEnv_lwDefs : Elab_dTypes.t_DtDef Vuna_dCore.t_List; f_LwEnv_lwOrigDefs : Elab_dTypes.t_DtDef Vuna_dCore.t_List; f_LwEnv_lwDefTbl : (string, Elab_dTypes.t_DtDef) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwRuntimeTbl : (string, bool) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwGlobals : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwFacts : (string, Lowering_dChecks.t_TermUse) B_dContainer_dHashMap.t_HashMap; f_LwEnv_lwUnit : string }

# 75 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwDefBodyOf = (fun (name : string) (env : t_LwEnv) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (env).f_LwEnv_lwDefTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (Elab_dTypes.v_dtDefBody dtb__0)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwGlobalTyOf = (fun (name : string) (env : t_LwEnv) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (env).f_LwEnv_lwGlobals))

# 85 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwEnvShared = (fun (mc0 : t_LwEnv) -> (match mc0 with
  | { f_LwEnv_lwShared = dtb__1; f_LwEnv_lwDatas = dtb__2; f_LwEnv_lwDataTbl = dtb__3; f_LwEnv_lwTyParams = dtb__4; f_LwEnv_lwUnboxedInfo = dtb__5; f_LwEnv_lwRecordFields = dtb__6; f_LwEnv_lwCtors = dtb__7; f_LwEnv_lwOpaques = dtb__8; f_LwEnv_lwUnboxed = dtb__9; f_LwEnv_lwHasListFamily = dtb__10; f_LwEnv_lwDefs = dtb__11; f_LwEnv_lwOrigDefs = dtb__12; f_LwEnv_lwDefTbl = dtb__13; f_LwEnv_lwRuntimeTbl = dtb__14; f_LwEnv_lwGlobals = dtb__15; f_LwEnv_lwFacts = dtb__16; f_LwEnv_lwUnit = dtb__17 } -> dtb__1
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwEnvWithUnit = (fun (mc0 : string) (mc1 : t_LwEnv) -> (match mc1 with
  | { f_LwEnv_lwShared = dtb__18; f_LwEnv_lwDatas = dtb__19; f_LwEnv_lwDataTbl = dtb__20; f_LwEnv_lwTyParams = dtb__21; f_LwEnv_lwUnboxedInfo = dtb__22; f_LwEnv_lwRecordFields = dtb__23; f_LwEnv_lwCtors = dtb__24; f_LwEnv_lwOpaques = dtb__25; f_LwEnv_lwUnboxed = dtb__26; f_LwEnv_lwHasListFamily = dtb__27; f_LwEnv_lwDefs = dtb__28; f_LwEnv_lwOrigDefs = dtb__29; f_LwEnv_lwDefTbl = dtb__30; f_LwEnv_lwRuntimeTbl = dtb__31; f_LwEnv_lwGlobals = dtb__32; f_LwEnv_lwFacts = dtb__33; f_LwEnv_lwUnit = dtb__34 } -> { f_LwEnv_lwShared = dtb__18; f_LwEnv_lwDatas = dtb__19; f_LwEnv_lwDataTbl = dtb__20; f_LwEnv_lwTyParams = dtb__21; f_LwEnv_lwUnboxedInfo = dtb__22; f_LwEnv_lwRecordFields = dtb__23; f_LwEnv_lwCtors = dtb__24; f_LwEnv_lwOpaques = dtb__25; f_LwEnv_lwUnboxed = dtb__26; f_LwEnv_lwHasListFamily = dtb__27; f_LwEnv_lwDefs = dtb__28; f_LwEnv_lwOrigDefs = dtb__29; f_LwEnv_lwDefTbl = dtb__30; f_LwEnv_lwRuntimeTbl = dtb__31; f_LwEnv_lwGlobals = dtb__32; f_LwEnv_lwFacts = dtb__33; f_LwEnv_lwUnit = mc0 }
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_listLength = (fun mc0 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__35, dtb__36) -> (1 + (v_listLength dtb__36))
  | Vuna_dCore.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Lowering/Context.vuna"
let v_pushDep = (fun (dep : string) (deps : string Vuna_dCore.t_List) -> (if (dep = "") then deps else (if ((B_dData_dList.v_memName dep) deps) then deps else ((B_dData_dList.v_append deps) (Vuna_dCore.C_List__x58__x58_ (dep, Vuna_dCore.C_List_Nil))))))

# 121 "Vuna/Compiler/Lowering/Context.vuna"
let[@tail_mod_cons] rec v_mapSome = (fun mc0 mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__37, dtb__38) -> (match (mc0 dtb__37) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_mapSome mc0) dtb__38)
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> (Vuna_dCore.C_List__x58__x58_ (dtb__39, ((v_mapSome mc0) dtb__38)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 143 "Vuna/Compiler/Lowering/Context.vuna"
let v_isRecordData = (fun (d : Elab_dTypes.t_DtData) -> (if (Elab_dTypes.v_dtDataIsRecord d) then (let nd_uscrut1 = (Elab_dTypes.v_dtDataCtors d) in (match nd_uscrut1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__41 with
  | Vuna_dCore.C_List_Nil -> true
  | _ -> false
)
  | _ -> false
)) else false))

# 162 "Vuna/Compiler/Lowering/Context.vuna"
let[@tail_mod_cons] rec v_recordRtFieldsGo = (fun (mc0 : string) (mc1 : bool Vuna_dCore.t_List) (mc2 : Elab_dTypes.t_DtFieldMeta Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__42, dtb__43) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__44, dtb__45) -> (if dtb__42 then (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__44).Elab_dTypes.f_DtFieldMeta_dtFieldIndex; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__44).Elab_dTypes.f_DtFieldMeta_dtFieldName }, (((v_recordRtFieldsGo mc0) dtb__43) dtb__45))) else (((v_recordRtFieldsGo mc0) dtb__43) dtb__45))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vuna/Compiler/Lowering/Context.vuna"
let v_recordRtFields = (fun (d : Elab_dTypes.t_DtData) -> (let nd_uscrut1 = (Elab_dTypes.v_dtDataCtors d) in (match nd_uscrut1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__46, dtb__47) -> (match dtb__47 with
  | Vuna_dCore.C_List_Nil -> (let arity = (v_listLength (d).Elab_dTypes.f_DtData_dtDataParams) in (((v_recordRtFieldsGo (Elab_dTypes.v_dtDataName d)) ((B_dData_dList.v_drop arity) (Elab_dRepresentation.v_ctorKeepFlags dtb__46))) (Elab_dTypes.v_dtDataFields d)))
  | _ -> Vuna_dCore.C_List_Nil
)
  | _ -> Vuna_dCore.C_List_Nil
)))

# 172 "Vuna/Compiler/Lowering/Context.vuna"
let v_hasRecordRepr = (fun (d : Elab_dTypes.t_DtData) -> (if (v_isRecordData d) then (match (v_recordRtFields d) with
  | Vuna_dCore.C_List_Nil -> false
  | _ -> true
) else false))

# 182 "Vuna/Compiler/Lowering/Context.vuna"
let v_rtDatasOf = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> ((B_dData_dList.v_filter (fun (d : Elab_dTypes.t_DtData) -> (Vuna_dCore.v_not (Base_dIntrinsics.v_isUnboxedCanonical (Elab_dTypes.v_dtDataName d))))) datas))

# 208 "Vuna/Compiler/Lowering/Context.vuna"
let v_locRowPair = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple3_t3_u1 = (dtb__48).Base_dLoc.f_Span_spanFile; B_dData_dTuple.f_Tuple3_t3_u2 = (Base_dLoc.v_spanStartLine dtb__48) }))
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vuna/Compiler/Lowering/Context.vuna"
let[@tail_mod_cons] rec v_typeParamLevelsGo = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : int) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__49, dtb__50) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf dtb__49)) then (Vuna_dCore.C_List__x58__x58_ (mc1, ((v_typeParamLevelsGo dtb__50) (mc1 + 1)))) else ((v_typeParamLevelsGo dtb__50) (mc1 + 1)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Lowering/Context.vuna"
let v_typeParamLevels = (fun (d : Elab_dTypes.t_DtData) -> ((v_typeParamLevelsGo (d).Elab_dTypes.f_DtData_dtDataParams) 0))

# 232 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_memIntIn = (fun (mc0 : int) (mc1 : int Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__51, dtb__52) -> (if (dtb__51 = mc0) then true else ((v_memIntIn mc0) dtb__52))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 239 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_levelSlotGoIn = (fun (mc0 : int Vuna_dCore.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__53, dtb__54) -> (if (dtb__53 = mc1) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else (((v_levelSlotGoIn dtb__54) mc1) (mc2 + 1)))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 236 "Vuna/Compiler/Lowering/Context.vuna"
let v_levelSlotIn = (fun (levels : int Vuna_dCore.t_List) (lvl : int) -> (((v_levelSlotGoIn levels) lvl) 0))

# 243 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_nthValueIn = (fun (mc0 : Core_dTerm.t_Value Vuna_dCore.t_List) (mc1 : int) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__55, dtb__56) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__55)) else ((v_nthValueIn dtb__56) (mc1 - 1)))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_lookupUsedIn = (fun (mc0 : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__57, dtb__58) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__57) = mc1) then (B_dData_dTuple_dOps.v_secondOf dtb__57) else ((v_lookupUsedIn dtb__58) mc1))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 252 "Vuna/Compiler/Lowering/Context.vuna"
let v_lookupTyParamsIn = (fun (tbl : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> dtb__59
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_collectUsedLevelsFuel = (fun (fuel : int) (tps : int Vuna_dCore.t_List) (table : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (lvl : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then Vuna_dCore.C_List_Nil else (match v with
  | Core_dTerm.C_Value_VPi (dtb__60, dtb__61, dtb__62, dtb__63, dtb__64) -> (if dtb__61 then ((((((v_collectUsedLevelsFuel (fuel - 1)) tps) table) datas) (lvl + 1)) ((Core_dEval.v_applyClosure dtb__64) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__60, lvl, Vuna_dCore.C_List_Nil)))))) else ((B_dData_dList.v_append ((((((v_collectUsedLevelsFuel (fuel - 1)) tps) table) datas) lvl) dtb__63)) ((((((v_collectUsedLevelsFuel (fuel - 1)) tps) table) datas) (lvl + 1)) ((Core_dEval.v_applyClosure dtb__64) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__60, lvl, Vuna_dCore.C_List_Nil))))))))
  | Core_dTerm.C_Value_VNeutral (dtb__65) -> (match dtb__65 with
  | Core_dTerm.C_Neutral_NVar (dtb__66, dtb__67, dtb__68) -> ((B_dData_dList.v_append (if ((v_memIntIn dtb__67) tps) then (Vuna_dCore.C_List__x58__x58_ (dtb__67, Vuna_dCore.C_List_Nil)) else Vuna_dCore.C_List_Nil)) ((((((v_collectUsedSpineFuel (fuel - 1)) tps) table) datas) lvl) dtb__68))
  | Core_dTerm.C_Neutral_NGlobal (dtb__69, dtb__70) -> (match ((Elab_dRepresentation.v_findDtData dtb__69) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> (((((((v_collectFamilyArgsFuel (fuel - 1)) tps) table) datas) lvl) ((v_lookupUsedIn table) dtb__69)) dtb__70)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_collectUsedSpineFuel (fuel - 1)) tps) table) datas) lvl) dtb__70)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VType (dtb__72) -> Vuna_dCore.C_List_Nil
  | Core_dTerm.C_Value_VLam (dtb__73, dtb__74, dtb__75) -> Vuna_dCore.C_List_Nil
  | Core_dTerm.C_Value_VMeta (dtb__76, dtb__77) -> Vuna_dCore.C_List_Nil
  | Core_dTerm.C_Value_VApp (dtb__78, dtb__79) -> Vuna_dCore.C_List_Nil
  | Core_dTerm.C_Value_VCon (dtb__80, dtb__81) -> Vuna_dCore.C_List_Nil
  | Core_dTerm.C_Value_VCase (dtb__82, dtb__83) -> Vuna_dCore.C_List_Nil
  | Core_dTerm.C_Value_VProj (dtb__84, dtb__85, dtb__86, dtb__87, dtb__88) -> Vuna_dCore.C_List_Nil
  | Core_dTerm.C_Value_VInt (dtb__89) -> Vuna_dCore.C_List_Nil
  | Core_dTerm.C_Value_VNat (dtb__90) -> Vuna_dCore.C_List_Nil
  | Core_dTerm.C_Value_VStr (dtb__91) -> Vuna_dCore.C_List_Nil
  | Core_dTerm.C_Value_VBool (dtb__92) -> Vuna_dCore.C_List_Nil
  | Core_dTerm.C_Value_VIf (dtb__93, dtb__94, dtb__95) -> Vuna_dCore.C_List_Nil
  | Core_dTerm.C_Value_VFloat (dtb__96) -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
# 289 "Vuna/Compiler/Lowering/Context.vuna"
and v_collectUsedSpineFuel = (fun (mc0 : int) (mc1 : int Vuna_dCore.t_List) (mc2 : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc3 : Elab_dTypes.t_DtData Vuna_dCore.t_List) (mc4 : int) (mc5 : Core_dTerm.t_Value Vuna_dCore.t_List) -> (match mc5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__97, dtb__98) -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else ((B_dData_dList.v_append ((((((v_collectUsedLevelsFuel (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__97)) ((((((v_collectUsedSpineFuel (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__98)))
  | Vuna_dCore.C_List_Nil -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else Vuna_dCore.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))
# 299 "Vuna/Compiler/Lowering/Context.vuna"
and v_collectFamilyArgsFuel = (fun (fuel : int) (tps : int Vuna_dCore.t_List) (table : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (lvl : int) (usedPats : int Vuna_dCore.t_List) (args : Core_dTerm.t_Value Vuna_dCore.t_List) -> (if (fuel <= 0) then Vuna_dCore.C_List_Nil else (match usedPats with
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | Vuna_dCore.C_List__x58__x58_ (dtb__99, dtb__100) -> (match ((v_nthValueIn args) dtb__99) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__101) -> ((B_dData_dList.v_append ((((((v_collectUsedLevelsFuel (fuel - 1)) tps) table) datas) lvl) dtb__101)) (((((((v_collectFamilyArgsFuel (fuel - 1)) tps) table) datas) lvl) dtb__100) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_collectFamilyArgsFuel (fuel - 1)) tps) table) datas) lvl) dtb__100) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 258 "Vuna/Compiler/Lowering/Context.vuna"
let v_collectUsedLevels = (fun (tps : int Vuna_dCore.t_List) (table : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (lvl : int) (v : Core_dTerm.t_Value) -> ((((((v_collectUsedLevelsFuel 256) tps) table) datas) lvl) v))

# 349 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_levelListEq = (fun (mc0 : int Vuna_dCore.t_List) (mc1 : int Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__102, dtb__103) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__104, dtb__105) -> (if (dtb__102 = dtb__104) then ((v_levelListEq dtb__103) dtb__105) else false)
  | _ -> false
)
  | Vuna_dCore.C_List_Nil -> (match mc1 with
  | Vuna_dCore.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_sameLevelTable = (fun (mc0 : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__106, dtb__107) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__108, dtb__109) -> (if (if ((B_dData_dTuple_dOps.v_firstOf dtb__106) = (B_dData_dTuple_dOps.v_firstOf dtb__108)) then ((v_levelListEq (B_dData_dTuple_dOps.v_secondOf dtb__106)) (B_dData_dTuple_dOps.v_secondOf dtb__108)) else false) then ((v_sameLevelTable dtb__107) dtb__109) else false)
  | _ -> false
)
  | Vuna_dCore.C_List_Nil -> (match mc1 with
  | Vuna_dCore.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 368 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_usedSlotCount = (fun (mc0 : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__110, dtb__111) -> ((B_dData_dList.v_length (v_typeParamLevels dtb__110)) + (v_usedSlotCount dtb__111))
  | Vuna_dCore.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 365 "Vuna/Compiler/Lowering/Context.vuna"
let v_usedFixRounds = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (1 + (v_usedSlotCount datas)))

# 388 "Vuna/Compiler/Lowering/Context.vuna"
let v_recordFieldsOf = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = (v_recordRtFields d) })) ((B_dData_dList.v_filter v_hasRecordRepr) ((B_dData_dList.v_filter (fun (d : Elab_dTypes.t_DtData) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName (Elab_dTypes.v_dtDataName d)) (Elab_dRepresentation.v_unboxedFamilySet datas))))) datas))))

# 396 "Vuna/Compiler/Lowering/Context.vuna"
let v_floatRenderRefName = "Base.Data.Float.floatRender"

# 433 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_anyDataName = (fun (mc0 : (string) -> bool) (mc1 : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__112, dtb__113) -> (if (mc0 (Base_dLoc.v_lastSeg (Elab_dTypes.v_dtDataName dtb__112))) then true else ((v_anyDataName mc0) dtb__113))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 443 "Vuna/Compiler/Lowering/Context.vuna"
let v_lookupFacts = (fun (facts : (string, Lowering_dChecks.t_TermUse) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) facts) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> dtb__114
  | B_dData_dMaybe.C_Maybe_Nothing -> { Lowering_dChecks.f_TermUse_termUseDeps = Vuna_dCore.C_List_Nil; Lowering_dChecks.f_TermUse_termUseFlags = Lowering_dChecks.v_noUseFlags; Lowering_dChecks.f_TermUse_termUseFloatLit = false }
  | _ -> failwith "DT: impossible branch"
))

# 404 "Vuna/Compiler/Lowering/Context.vuna"
let v_factsOf = (fun (env : t_LwEnv) (name : string) -> ((v_lookupFacts (env).f_LwEnv_lwFacts) name))

# 400 "Vuna/Compiler/Lowering/Context.vuna"
let v_factsDepsOf = (fun (env : t_LwEnv) (name : string) -> ((B_dData_dList.v_map (fun (d : string) -> (if (d = "strFromFloat") then v_floatRenderRefName else d))) (((v_factsOf env) name)).Lowering_dChecks.f_TermUse_termUseDeps))

# 438 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_anyDefFlag = (fun (mc0 : (Lowering_dChecks.t_TermUse) -> bool) (mc1 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (mc2 : (string, Lowering_dChecks.t_TermUse) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__115, dtb__116) -> (if (mc0 ((v_lookupFacts mc2) (Elab_dTypes.v_dtDefName dtb__115))) then true else (((v_anyDefFlag mc0) dtb__116) mc2))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 461 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_findFamilyCtor = (fun (mc0 : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__117, dtb__118) -> (if ((Elab_dTypes.v_dtCtorName dtb__117) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__117)) else ((v_findFamilyCtor dtb__118) mc1))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 465 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_findListFamilyData = (fun (mc0 : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__119, dtb__120) -> (if ((Elab_dTypes.v_dtDataName dtb__119) = Base_dIntrinsics.v_listFamilyName) then (B_dData_dMaybe.C_Maybe_Just (dtb__119)) else (v_findListFamilyData dtb__120))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 449 "Vuna/Compiler/Lowering/Context.vuna"
let v_listFamOf = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match (v_findListFamilyData datas) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__121) -> (match ((v_findFamilyCtor (Elab_dTypes.v_dtDataCtors dtb__121)) Base_dIntrinsics.v_listNilCtor) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> (match ((v_findFamilyCtor (Elab_dTypes.v_dtDataCtors dtb__121)) Base_dIntrinsics.v_listConsCtor) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__123) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrListFam_irListFamily = (Elab_dTypes.v_dtDataName dtb__121); Vuna_dIr_dModel.f_IrListFam_irListNil = (Elab_dTypes.v_dtCtorName dtb__122); Vuna_dIr_dModel.f_IrListFam_irListCons = (Elab_dTypes.v_dtCtorName dtb__123) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 474 "Vuna/Compiler/Lowering/Context.vuna"
let v_ctorStrEntry = (fun (mc0 : (string, string, bool Vuna_dCore.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__124; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__125; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__126 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__124; B_dData_dTuple.f_Tuple2_t2_u1 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__126 } }
  | _ -> failwith "DT: impossible branch"
))

# 477 "Vuna/Compiler/Lowering/Context.vuna"
let v_ctorTableOf = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dTuple.f_Tuple3_t3_u0 = (Elab_dTypes.v_dtCtorName c); B_dData_dTuple.f_Tuple3_t3_u1 = (Elab_dTypes.v_dtCtorFamily c); B_dData_dTuple.f_Tuple3_t3_u2 = (Elab_dRepresentation.v_ctorKeepFlags c) })) (Elab_dTypes.v_dtDataCtors d)))) datas))

# 410 "Vuna/Compiler/Lowering/Context.vuna"
let v_lowerSharedOf = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (facts : (string, Lowering_dChecks.t_TermUse) B_dContainer_dHashMap.t_HashMap) -> (let runtime = (v_rtDatasOf datas) in (let locRows = ((v_mapSome v_locRowPair) defs) in (let usesTrace = (((v_anyDefFlag (fun (f : Lowering_dChecks.t_TermUse) -> ((f).Lowering_dChecks.f_TermUse_termUseFlags).Lowering_dChecks.f_UseFlags_useFlagsTrace)) defs) facts) in (let usesObs = (((v_anyDefFlag (fun (f : Lowering_dChecks.t_TermUse) -> ((f).Lowering_dChecks.f_TermUse_termUseFlags).Lowering_dChecks.f_UseFlags_useFlagsObs)) defs) facts) in (let usesHost = (if (if (((v_anyDefFlag (fun (f : Lowering_dChecks.t_TermUse) -> ((f).Lowering_dChecks.f_TermUse_termUseFlags).Lowering_dChecks.f_UseFlags_useFlagsHost)) defs) facts) then true else usesTrace) then true else usesObs) in (let usesEff = (((v_anyDefFlag (fun (f : Lowering_dChecks.t_TermUse) -> ((f).Lowering_dChecks.f_TermUse_termUseFlags).Lowering_dChecks.f_UseFlags_useFlagsEff)) defs) facts) in { Vuna_dIr_dModel.f_IrShared_irSharedRecordFields = (v_recordFieldsOf runtime); Vuna_dIr_dModel.f_IrShared_irSharedListFam = (v_listFamOf runtime); Vuna_dIr_dModel.f_IrShared_irSharedUsesFloat = (((v_anyDefFlag (fun (f : Lowering_dChecks.t_TermUse) -> (if ((f).Lowering_dChecks.f_TermUse_termUseFlags).Lowering_dChecks.f_UseFlags_useFlagsFloat then true else (f).Lowering_dChecks.f_TermUse_termUseFloatLit))) defs) facts); Vuna_dIr_dModel.f_IrShared_irSharedUsesTrace = usesTrace; Vuna_dIr_dModel.f_IrShared_irSharedUsesObs = usesObs; Vuna_dIr_dModel.f_IrShared_irSharedDefLocs = locRows; Vuna_dIr_dModel.f_IrShared_irSharedCtorShapes = (v_ctorTableOf runtime); Vuna_dIr_dModel.f_IrShared_irSharedUsesHost = usesHost; Vuna_dIr_dModel.f_IrShared_irSharedUsesEff = usesEff; Vuna_dIr_dModel.f_IrShared_irSharedVecFlat = ((v_anyDataName (fun (d : string) -> (d = Base_dIntrinsics.v_vecFlatMarkerName))) datas) })))))))

# 471 "Vuna/Compiler/Lowering/Context.vuna"
let v_ctorStrTblOf = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> ((B_dData_dList.v_map v_ctorStrEntry) (v_ctorTableOf datas)))

# 508 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_eraseDefsGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (mc2 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__127, dtb__128) -> (match dtb__127 with
  | Elab_dTypes.C_DtDef_DtDef (dtb__129, dtb__130, dtb__131, dtb__132) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__129) mc0) then ((Base_dCheck.v_bind (Lowering_dErasedView.v_eraseTerm dtb__131)) (fun (body2 : Core_dTerm.t_Term) -> (((v_eraseDefsGo mc0) dtb__128) (Vuna_dCore.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtDef (dtb__129, dtb__130, body2, dtb__132)), mc2))))) else (((v_eraseDefsGo mc0) dtb__128) (Vuna_dCore.C_List__x58__x58_ (dtb__127, mc2))))
  | _ -> (((v_eraseDefsGo mc0) dtb__128) (Vuna_dCore.C_List__x58__x58_ (dtb__127, mc2)))
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 499 "Vuna/Compiler/Lowering/Context.vuna"
let v_eraseDefs = (fun (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (let runtimeNames = ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (B_dData_dTuple_dOps.v_firstOf ((Lowering_dChecks.v_partitionDefs (Lowering_dChecks.v_defTable defs)) defs))) in (let runtimeTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = true })) runtimeNames)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) in ((Base_dCheck.v_bind (((v_eraseDefsGo runtimeTbl) defs) Vuna_dCore.C_List_Nil)) (fun (defs2 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = defs2; B_dData_dTuple.f_Tuple2_t2_u1 = runtimeTbl })))))))

# 548 "Vuna/Compiler/Lowering/Context.vuna"
let v_runtimeDefsOf = (fun (env : t_LwEnv) -> ((B_dData_dList.v_filter (fun (d : Elab_dTypes.t_DtDef) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Elab_dTypes.v_dtDefName d)) (env).f_LwEnv_lwRuntimeTbl))) (env).f_LwEnv_lwDefs))

# 552 "Vuna/Compiler/Lowering/Context.vuna"
let v_runtimeDefsOfOrig = (fun (env : t_LwEnv) -> ((B_dData_dList.v_filter (fun (d : Elab_dTypes.t_DtDef) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Elab_dTypes.v_dtDefName d)) (env).f_LwEnv_lwRuntimeTbl))) (env).f_LwEnv_lwOrigDefs))

# 571 "Vuna/Compiler/Lowering/Context.vuna"
let v_intrinsicUseFlagsTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = { Lowering_dChecks.f_UseFlags_useFlagsFloat = true; Lowering_dChecks.f_UseFlags_useFlagsTrace = false; Lowering_dChecks.f_UseFlags_useFlagsObs = false; Lowering_dChecks.f_UseFlags_useFlagsHost = false; Lowering_dChecks.f_UseFlags_useFlagsEff = false } })) Base_dIntrinsics.v_floatIntrinsicNames)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = { Lowering_dChecks.f_UseFlags_useFlagsFloat = false; Lowering_dChecks.f_UseFlags_useFlagsTrace = true; Lowering_dChecks.f_UseFlags_useFlagsObs = false; Lowering_dChecks.f_UseFlags_useFlagsHost = false; Lowering_dChecks.f_UseFlags_useFlagsEff = false } })) Base_dIntrinsics.v_logIntrinsicNames)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = { Lowering_dChecks.f_UseFlags_useFlagsFloat = false; Lowering_dChecks.f_UseFlags_useFlagsTrace = false; Lowering_dChecks.f_UseFlags_useFlagsObs = true; Lowering_dChecks.f_UseFlags_useFlagsHost = false; Lowering_dChecks.f_UseFlags_useFlagsEff = false } })) Base_dIntrinsics.v_obsIntrinsicNames)) ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = { Lowering_dChecks.f_UseFlags_useFlagsFloat = false; Lowering_dChecks.f_UseFlags_useFlagsTrace = false; Lowering_dChecks.f_UseFlags_useFlagsObs = false; Lowering_dChecks.f_UseFlags_useFlagsHost = true; Lowering_dChecks.f_UseFlags_useFlagsEff = false } })) Base_dIntrinsics.v_hostIntrinsicNames)) ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = { Lowering_dChecks.f_UseFlags_useFlagsFloat = false; Lowering_dChecks.f_UseFlags_useFlagsTrace = false; Lowering_dChecks.f_UseFlags_useFlagsObs = false; Lowering_dChecks.f_UseFlags_useFlagsHost = false; Lowering_dChecks.f_UseFlags_useFlagsEff = true } })) Base_dIntrinsics.v_effIntrinsicNames)))))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil))

# 577 "Vuna/Compiler/Lowering/Context.vuna"
let v_useFlagsOfName = (fun (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) v_intrinsicUseFlagsTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__133) -> dtb__133
  | B_dData_dMaybe.C_Maybe_Nothing -> Lowering_dChecks.v_noUseFlags
  | _ -> failwith "DT: impossible branch"
))

# 564 "Vuna/Compiler/Lowering/Context.vuna"
let v_defFactsOf = (fun (names : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> { Lowering_dChecks.f_TermUse_termUseDeps = Vuna_dCore.C_List_Nil; Lowering_dChecks.f_TermUse_termUseFlags = Lowering_dChecks.v_noUseFlags; Lowering_dChecks.f_TermUse_termUseFloatLit = false }
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (((Lowering_dChecks.v_termUseInto names) v_useFlagsOfName) dtb__134)
  | _ -> failwith "DT: impossible branch"
))

# 584 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_defTblOf = (fun (mc0 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__135, dtb__136) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Elab_dTypes.v_dtDefName dtb__135)) dtb__135) (v_defTblOf dtb__136))
  | Vuna_dCore.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 589 "Vuna/Compiler/Lowering/Context.vuna"
let v_strTblOf = (fun pairs -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) pairs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 593 "Vuna/Compiler/Lowering/Context.vuna"
let v_dataTblOf = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 597 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_hasDataNamed = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__137, dtb__138) -> (if ((Elab_dTypes.v_dtDataName dtb__137) = mc0) then true else ((v_hasDataNamed mc0) dtb__138))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Lowering/Context.vuna"
let v_isTypeHeadOpaqueDatas = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (name : string) -> ((Elab_dMeta.v_isTypeHeadOpaqueFor (fun (n : string) -> ((v_hasDataNamed n) datas))) name))

# 191 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_ctorOpaqueGo = (fun (mc0 : Elab_dTypes.t_DtData Vuna_dCore.t_List) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Value) (mc4 : int Vuna_dCore.t_List) (mc5 : bool Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__139, dtb__140) -> (match dtb__139 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__141; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__142 } -> (match mc3 with
  | Core_dTerm.C_Value_VPi (dtb__143, dtb__144, dtb__145, dtb__146, dtb__147) -> (let fieldOpaque = ((Elab_dMeta.v_opaqueDeclFieldOf (fun (x : Core_dTerm.t_Value) -> (((((((Elab_dMeta.v_valueOpaqueScoped (fun (y : Core_dTerm.t_Value) -> y)) false) (fun (l : int) -> (((B_dData_dList.v_mem Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) l) mc4))) (v_isTypeHeadOpaqueDatas mc0)) mc2) mc4) x))) dtb__146) in (let flag = ((Elab_dMeta.v_needsRuntimeCastFlag dtb__142) fieldOpaque) in (let fam2 = (if (Elab_dMeta.v_isFamilyKindValue dtb__146) then (Vuna_dCore.C_List__x58__x58_ (mc2, mc4)) else mc4) in (let next = ((Core_dEval.v_applyClosure dtb__147) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__143, mc2, Vuna_dCore.C_List_Nil))))) in ((((((v_ctorOpaqueGo mc0) dtb__140) (mc2 + 1)) next) fam2) (Vuna_dCore.C_List__x58__x58_ (flag, mc5)))))))
  | _ -> (B_dData_dList.v_reverse mc5)
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (B_dData_dList.v_reverse mc5)
  | _ -> failwith "DT: impossible branch"
))

# 188 "Vuna/Compiler/Lowering/Context.vuna"
let v_ctorOpaqueFlagsOf = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (c : Elab_dTypes.t_DtCtor) -> ((((((v_ctorOpaqueGo datas) (Elab_dTypes.v_dtCtorTelescope c)) 0) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtCtorType c))) Vuna_dCore.C_List_Nil) Vuna_dCore.C_List_Nil))

# 311 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_ctorUsedLevels = (fun (mc0 : int Vuna_dCore.t_List) (mc1 : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : Elab_dTypes.t_DtData Vuna_dCore.t_List) (mc3 : int Vuna_dCore.t_List) (mc4 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc5 : int) (mc6 : Core_dTerm.t_Value) -> (match mc4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__148, dtb__149) -> (match dtb__148 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__150; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__151 } -> (match mc6 with
  | Core_dTerm.C_Value_VPi (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156) -> (let isOpq = (((((((Elab_dMeta.v_valueOpaqueScoped (fun (x : Core_dTerm.t_Value) -> x)) false) (fun (l : int) -> (((B_dData_dList.v_mem Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) l) mc3))) (v_isTypeHeadOpaqueDatas mc2)) mc5) mc3) dtb__155) in (let fam2 = (if (Elab_dMeta.v_isFamilyKindValue dtb__155) then (Vuna_dCore.C_List__x58__x58_ (mc5, mc3)) else mc3) in (let next = ((Core_dEval.v_applyClosure dtb__156) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__152, mc5, Vuna_dCore.C_List_Nil))))) in (if (Core_dTerm.v_rigIsErased dtb__151) then (((((((v_ctorUsedLevels mc0) mc1) mc2) fam2) dtb__149) (mc5 + 1)) next) else (if isOpq then (((((((v_ctorUsedLevels mc0) mc1) mc2) fam2) dtb__149) (mc5 + 1)) next) else ((B_dData_dList.v_append (((((v_collectUsedLevels mc0) mc1) mc2) mc5) dtb__155)) (((((((v_ctorUsedLevels mc0) mc1) mc2) fam2) dtb__149) (mc5 + 1)) next)))))))
  | _ -> Vuna_dCore.C_List_Nil
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 340 "Vuna/Compiler/Lowering/Context.vuna"
let v_dataUsedLevels = (fun (d : Elab_dTypes.t_DtData) (table : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (let raw = ((B_dData_dList.v_concatMap (fun (c : Elab_dTypes.t_DtCtor) -> (((((((v_ctorUsedLevels (v_typeParamLevels d)) table) datas) Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtCtorTelescope c)) 0) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtCtorType c))))) (Elab_dTypes.v_dtDataCtors d)) in ((B_dData_dList.v_filter (fun (l : int) -> ((v_memIntIn l) raw))) (v_typeParamLevels d))))

# 375 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_usedTableFixFuel = (fun (fuel : int) (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (table : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (fuel <= 0) then table else (let next = ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_dataUsedLevels d) table) datas) })) datas) in (if ((v_sameLevelTable next) table) then next else (((v_usedTableFixFuel (fuel - 1)) datas) next)))))

# 372 "Vuna/Compiler/Lowering/Context.vuna"
let v_usedTableFix = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (table : (string, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (((v_usedTableFixFuel (v_usedFixRounds datas)) datas) table))

# 385 "Vuna/Compiler/Lowering/Context.vuna"
let v_tyParamsOf = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> ((v_usedTableFix datas) ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil })) datas)))

# 483 "Vuna/Compiler/Lowering/Context.vuna"
let v_ctorOpaqueTableOf = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_ctorOpaqueFlagsOf datas) c) })) (Elab_dTypes.v_dtDataCtors d)))) datas))

# 601 "Vuna/Compiler/Lowering/Context.vuna"
let rec v_nameSetOf = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__157, dtb__158) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__157) true) (v_nameSetOf dtb__158))
  | Vuna_dCore.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 556 "Vuna/Compiler/Lowering/Context.vuna"
let v_defFactsTblOf = (fun (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (let names = (v_nameSetOf (Vuna_dCore.C_List__x58__x58_ ("strFromFloat", (Lowering_dChecks.v_runtimeNamesOf defs)))) in ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_defFactsOf names) d) })) defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil))))

# 522 "Vuna/Compiler/Lowering/Context.vuna"
let v_mkLwEnvFromErased = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (origDefs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (runtimeTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (unit : string) -> (let facts = (v_defFactsTblOf defs) in (let shared = (((v_lowerSharedOf datas) defs) facts) in (let runtime = (v_rtDatasOf datas) in { f_LwEnv_lwShared = shared; f_LwEnv_lwDatas = runtime; f_LwEnv_lwDataTbl = (v_dataTblOf runtime); f_LwEnv_lwTyParams = (v_strTblOf (v_tyParamsOf runtime)); f_LwEnv_lwUnboxedInfo = (Elab_dRepresentation.v_unboxedInfoOf runtime); f_LwEnv_lwRecordFields = (v_strTblOf (shared).Vuna_dIr_dModel.f_IrShared_irSharedRecordFields); f_LwEnv_lwCtors = (v_strTblOf (v_ctorStrTblOf runtime)); f_LwEnv_lwOpaques = (v_strTblOf (v_ctorOpaqueTableOf runtime)); f_LwEnv_lwUnboxed = (B_dContainer_dHashMap.v_ofNames (Elab_dRepresentation.v_unboxedFamilySet runtime)); f_LwEnv_lwHasListFamily = ((v_hasDataNamed Base_dIntrinsics.v_listFamilyName) datas); f_LwEnv_lwDefs = defs; f_LwEnv_lwOrigDefs = origDefs; f_LwEnv_lwDefTbl = (v_defTblOf defs); f_LwEnv_lwRuntimeTbl = runtimeTbl; f_LwEnv_lwGlobals = (v_strTblOf globals); f_LwEnv_lwFacts = facts; f_LwEnv_lwUnit = unit }))))

# 488 "Vuna/Compiler/Lowering/Context.vuna"
let v_mkLwEnv = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (unit : string) -> ((Base_dCheck.v_bind (v_eraseDefs defs)) (fun (p : (Elab_dTypes.t_DtDef Vuna_dCore.t_List, (string, bool) B_dContainer_dHashMap.t_HashMap) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__159; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__160 } -> (Base_dDiagnostic.C_Check_OkC (((((((v_mkLwEnvFromErased datas) dtb__159) defs) dtb__160) globals) unit)))
  | _ -> failwith "DT: impossible branch"
))))

# 33 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwShared = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__161; f_LwEnv_lwDatas = dtb__162; f_LwEnv_lwDataTbl = dtb__163; f_LwEnv_lwTyParams = dtb__164; f_LwEnv_lwUnboxedInfo = dtb__165; f_LwEnv_lwRecordFields = dtb__166; f_LwEnv_lwCtors = dtb__167; f_LwEnv_lwOpaques = dtb__168; f_LwEnv_lwUnboxed = dtb__169; f_LwEnv_lwHasListFamily = dtb__170; f_LwEnv_lwDefs = dtb__171; f_LwEnv_lwOrigDefs = dtb__172; f_LwEnv_lwDefTbl = dtb__173; f_LwEnv_lwRuntimeTbl = dtb__174; f_LwEnv_lwGlobals = dtb__175; f_LwEnv_lwFacts = dtb__176; f_LwEnv_lwUnit = dtb__177 } -> dtb__161
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwDatas = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__178; f_LwEnv_lwDatas = dtb__179; f_LwEnv_lwDataTbl = dtb__180; f_LwEnv_lwTyParams = dtb__181; f_LwEnv_lwUnboxedInfo = dtb__182; f_LwEnv_lwRecordFields = dtb__183; f_LwEnv_lwCtors = dtb__184; f_LwEnv_lwOpaques = dtb__185; f_LwEnv_lwUnboxed = dtb__186; f_LwEnv_lwHasListFamily = dtb__187; f_LwEnv_lwDefs = dtb__188; f_LwEnv_lwOrigDefs = dtb__189; f_LwEnv_lwDefTbl = dtb__190; f_LwEnv_lwRuntimeTbl = dtb__191; f_LwEnv_lwGlobals = dtb__192; f_LwEnv_lwFacts = dtb__193; f_LwEnv_lwUnit = dtb__194 } -> dtb__179
  | _ -> failwith "DT: impossible branch"
))

# 38 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwDataTbl = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__195; f_LwEnv_lwDatas = dtb__196; f_LwEnv_lwDataTbl = dtb__197; f_LwEnv_lwTyParams = dtb__198; f_LwEnv_lwUnboxedInfo = dtb__199; f_LwEnv_lwRecordFields = dtb__200; f_LwEnv_lwCtors = dtb__201; f_LwEnv_lwOpaques = dtb__202; f_LwEnv_lwUnboxed = dtb__203; f_LwEnv_lwHasListFamily = dtb__204; f_LwEnv_lwDefs = dtb__205; f_LwEnv_lwOrigDefs = dtb__206; f_LwEnv_lwDefTbl = dtb__207; f_LwEnv_lwRuntimeTbl = dtb__208; f_LwEnv_lwGlobals = dtb__209; f_LwEnv_lwFacts = dtb__210; f_LwEnv_lwUnit = dtb__211 } -> dtb__197
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwTyParams = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__212; f_LwEnv_lwDatas = dtb__213; f_LwEnv_lwDataTbl = dtb__214; f_LwEnv_lwTyParams = dtb__215; f_LwEnv_lwUnboxedInfo = dtb__216; f_LwEnv_lwRecordFields = dtb__217; f_LwEnv_lwCtors = dtb__218; f_LwEnv_lwOpaques = dtb__219; f_LwEnv_lwUnboxed = dtb__220; f_LwEnv_lwHasListFamily = dtb__221; f_LwEnv_lwDefs = dtb__222; f_LwEnv_lwOrigDefs = dtb__223; f_LwEnv_lwDefTbl = dtb__224; f_LwEnv_lwRuntimeTbl = dtb__225; f_LwEnv_lwGlobals = dtb__226; f_LwEnv_lwFacts = dtb__227; f_LwEnv_lwUnit = dtb__228 } -> dtb__215
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwUnboxedInfo = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__229; f_LwEnv_lwDatas = dtb__230; f_LwEnv_lwDataTbl = dtb__231; f_LwEnv_lwTyParams = dtb__232; f_LwEnv_lwUnboxedInfo = dtb__233; f_LwEnv_lwRecordFields = dtb__234; f_LwEnv_lwCtors = dtb__235; f_LwEnv_lwOpaques = dtb__236; f_LwEnv_lwUnboxed = dtb__237; f_LwEnv_lwHasListFamily = dtb__238; f_LwEnv_lwDefs = dtb__239; f_LwEnv_lwOrigDefs = dtb__240; f_LwEnv_lwDefTbl = dtb__241; f_LwEnv_lwRuntimeTbl = dtb__242; f_LwEnv_lwGlobals = dtb__243; f_LwEnv_lwFacts = dtb__244; f_LwEnv_lwUnit = dtb__245 } -> dtb__233
  | _ -> failwith "DT: impossible branch"
))

# 44 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwRecordFields = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__246; f_LwEnv_lwDatas = dtb__247; f_LwEnv_lwDataTbl = dtb__248; f_LwEnv_lwTyParams = dtb__249; f_LwEnv_lwUnboxedInfo = dtb__250; f_LwEnv_lwRecordFields = dtb__251; f_LwEnv_lwCtors = dtb__252; f_LwEnv_lwOpaques = dtb__253; f_LwEnv_lwUnboxed = dtb__254; f_LwEnv_lwHasListFamily = dtb__255; f_LwEnv_lwDefs = dtb__256; f_LwEnv_lwOrigDefs = dtb__257; f_LwEnv_lwDefTbl = dtb__258; f_LwEnv_lwRuntimeTbl = dtb__259; f_LwEnv_lwGlobals = dtb__260; f_LwEnv_lwFacts = dtb__261; f_LwEnv_lwUnit = dtb__262 } -> dtb__251
  | _ -> failwith "DT: impossible branch"
))

# 46 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwCtors = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__263; f_LwEnv_lwDatas = dtb__264; f_LwEnv_lwDataTbl = dtb__265; f_LwEnv_lwTyParams = dtb__266; f_LwEnv_lwUnboxedInfo = dtb__267; f_LwEnv_lwRecordFields = dtb__268; f_LwEnv_lwCtors = dtb__269; f_LwEnv_lwOpaques = dtb__270; f_LwEnv_lwUnboxed = dtb__271; f_LwEnv_lwHasListFamily = dtb__272; f_LwEnv_lwDefs = dtb__273; f_LwEnv_lwOrigDefs = dtb__274; f_LwEnv_lwDefTbl = dtb__275; f_LwEnv_lwRuntimeTbl = dtb__276; f_LwEnv_lwGlobals = dtb__277; f_LwEnv_lwFacts = dtb__278; f_LwEnv_lwUnit = dtb__279 } -> dtb__269
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwOpaques = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__280; f_LwEnv_lwDatas = dtb__281; f_LwEnv_lwDataTbl = dtb__282; f_LwEnv_lwTyParams = dtb__283; f_LwEnv_lwUnboxedInfo = dtb__284; f_LwEnv_lwRecordFields = dtb__285; f_LwEnv_lwCtors = dtb__286; f_LwEnv_lwOpaques = dtb__287; f_LwEnv_lwUnboxed = dtb__288; f_LwEnv_lwHasListFamily = dtb__289; f_LwEnv_lwDefs = dtb__290; f_LwEnv_lwOrigDefs = dtb__291; f_LwEnv_lwDefTbl = dtb__292; f_LwEnv_lwRuntimeTbl = dtb__293; f_LwEnv_lwGlobals = dtb__294; f_LwEnv_lwFacts = dtb__295; f_LwEnv_lwUnit = dtb__296 } -> dtb__287
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwUnboxed = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__297; f_LwEnv_lwDatas = dtb__298; f_LwEnv_lwDataTbl = dtb__299; f_LwEnv_lwTyParams = dtb__300; f_LwEnv_lwUnboxedInfo = dtb__301; f_LwEnv_lwRecordFields = dtb__302; f_LwEnv_lwCtors = dtb__303; f_LwEnv_lwOpaques = dtb__304; f_LwEnv_lwUnboxed = dtb__305; f_LwEnv_lwHasListFamily = dtb__306; f_LwEnv_lwDefs = dtb__307; f_LwEnv_lwOrigDefs = dtb__308; f_LwEnv_lwDefTbl = dtb__309; f_LwEnv_lwRuntimeTbl = dtb__310; f_LwEnv_lwGlobals = dtb__311; f_LwEnv_lwFacts = dtb__312; f_LwEnv_lwUnit = dtb__313 } -> dtb__305
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwHasListFamily = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__314; f_LwEnv_lwDatas = dtb__315; f_LwEnv_lwDataTbl = dtb__316; f_LwEnv_lwTyParams = dtb__317; f_LwEnv_lwUnboxedInfo = dtb__318; f_LwEnv_lwRecordFields = dtb__319; f_LwEnv_lwCtors = dtb__320; f_LwEnv_lwOpaques = dtb__321; f_LwEnv_lwUnboxed = dtb__322; f_LwEnv_lwHasListFamily = dtb__323; f_LwEnv_lwDefs = dtb__324; f_LwEnv_lwOrigDefs = dtb__325; f_LwEnv_lwDefTbl = dtb__326; f_LwEnv_lwRuntimeTbl = dtb__327; f_LwEnv_lwGlobals = dtb__328; f_LwEnv_lwFacts = dtb__329; f_LwEnv_lwUnit = dtb__330 } -> dtb__323
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwDefs = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__331; f_LwEnv_lwDatas = dtb__332; f_LwEnv_lwDataTbl = dtb__333; f_LwEnv_lwTyParams = dtb__334; f_LwEnv_lwUnboxedInfo = dtb__335; f_LwEnv_lwRecordFields = dtb__336; f_LwEnv_lwCtors = dtb__337; f_LwEnv_lwOpaques = dtb__338; f_LwEnv_lwUnboxed = dtb__339; f_LwEnv_lwHasListFamily = dtb__340; f_LwEnv_lwDefs = dtb__341; f_LwEnv_lwOrigDefs = dtb__342; f_LwEnv_lwDefTbl = dtb__343; f_LwEnv_lwRuntimeTbl = dtb__344; f_LwEnv_lwGlobals = dtb__345; f_LwEnv_lwFacts = dtb__346; f_LwEnv_lwUnit = dtb__347 } -> dtb__341
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwOrigDefs = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__348; f_LwEnv_lwDatas = dtb__349; f_LwEnv_lwDataTbl = dtb__350; f_LwEnv_lwTyParams = dtb__351; f_LwEnv_lwUnboxedInfo = dtb__352; f_LwEnv_lwRecordFields = dtb__353; f_LwEnv_lwCtors = dtb__354; f_LwEnv_lwOpaques = dtb__355; f_LwEnv_lwUnboxed = dtb__356; f_LwEnv_lwHasListFamily = dtb__357; f_LwEnv_lwDefs = dtb__358; f_LwEnv_lwOrigDefs = dtb__359; f_LwEnv_lwDefTbl = dtb__360; f_LwEnv_lwRuntimeTbl = dtb__361; f_LwEnv_lwGlobals = dtb__362; f_LwEnv_lwFacts = dtb__363; f_LwEnv_lwUnit = dtb__364 } -> dtb__359
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwDefTbl = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__365; f_LwEnv_lwDatas = dtb__366; f_LwEnv_lwDataTbl = dtb__367; f_LwEnv_lwTyParams = dtb__368; f_LwEnv_lwUnboxedInfo = dtb__369; f_LwEnv_lwRecordFields = dtb__370; f_LwEnv_lwCtors = dtb__371; f_LwEnv_lwOpaques = dtb__372; f_LwEnv_lwUnboxed = dtb__373; f_LwEnv_lwHasListFamily = dtb__374; f_LwEnv_lwDefs = dtb__375; f_LwEnv_lwOrigDefs = dtb__376; f_LwEnv_lwDefTbl = dtb__377; f_LwEnv_lwRuntimeTbl = dtb__378; f_LwEnv_lwGlobals = dtb__379; f_LwEnv_lwFacts = dtb__380; f_LwEnv_lwUnit = dtb__381 } -> dtb__377
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwRuntimeTbl = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__382; f_LwEnv_lwDatas = dtb__383; f_LwEnv_lwDataTbl = dtb__384; f_LwEnv_lwTyParams = dtb__385; f_LwEnv_lwUnboxedInfo = dtb__386; f_LwEnv_lwRecordFields = dtb__387; f_LwEnv_lwCtors = dtb__388; f_LwEnv_lwOpaques = dtb__389; f_LwEnv_lwUnboxed = dtb__390; f_LwEnv_lwHasListFamily = dtb__391; f_LwEnv_lwDefs = dtb__392; f_LwEnv_lwOrigDefs = dtb__393; f_LwEnv_lwDefTbl = dtb__394; f_LwEnv_lwRuntimeTbl = dtb__395; f_LwEnv_lwGlobals = dtb__396; f_LwEnv_lwFacts = dtb__397; f_LwEnv_lwUnit = dtb__398 } -> dtb__395
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwGlobals = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__399; f_LwEnv_lwDatas = dtb__400; f_LwEnv_lwDataTbl = dtb__401; f_LwEnv_lwTyParams = dtb__402; f_LwEnv_lwUnboxedInfo = dtb__403; f_LwEnv_lwRecordFields = dtb__404; f_LwEnv_lwCtors = dtb__405; f_LwEnv_lwOpaques = dtb__406; f_LwEnv_lwUnboxed = dtb__407; f_LwEnv_lwHasListFamily = dtb__408; f_LwEnv_lwDefs = dtb__409; f_LwEnv_lwOrigDefs = dtb__410; f_LwEnv_lwDefTbl = dtb__411; f_LwEnv_lwRuntimeTbl = dtb__412; f_LwEnv_lwGlobals = dtb__413; f_LwEnv_lwFacts = dtb__414; f_LwEnv_lwUnit = dtb__415 } -> dtb__413
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwFacts = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__416; f_LwEnv_lwDatas = dtb__417; f_LwEnv_lwDataTbl = dtb__418; f_LwEnv_lwTyParams = dtb__419; f_LwEnv_lwUnboxedInfo = dtb__420; f_LwEnv_lwRecordFields = dtb__421; f_LwEnv_lwCtors = dtb__422; f_LwEnv_lwOpaques = dtb__423; f_LwEnv_lwUnboxed = dtb__424; f_LwEnv_lwHasListFamily = dtb__425; f_LwEnv_lwDefs = dtb__426; f_LwEnv_lwOrigDefs = dtb__427; f_LwEnv_lwDefTbl = dtb__428; f_LwEnv_lwRuntimeTbl = dtb__429; f_LwEnv_lwGlobals = dtb__430; f_LwEnv_lwFacts = dtb__431; f_LwEnv_lwUnit = dtb__432 } -> dtb__431
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Lowering/Context.vuna"
let v_lwUnit = (fun (p : t_LwEnv) -> (match p with
  | { f_LwEnv_lwShared = dtb__433; f_LwEnv_lwDatas = dtb__434; f_LwEnv_lwDataTbl = dtb__435; f_LwEnv_lwTyParams = dtb__436; f_LwEnv_lwUnboxedInfo = dtb__437; f_LwEnv_lwRecordFields = dtb__438; f_LwEnv_lwCtors = dtb__439; f_LwEnv_lwOpaques = dtb__440; f_LwEnv_lwUnboxed = dtb__441; f_LwEnv_lwHasListFamily = dtb__442; f_LwEnv_lwDefs = dtb__443; f_LwEnv_lwOrigDefs = dtb__444; f_LwEnv_lwDefTbl = dtb__445; f_LwEnv_lwRuntimeTbl = dtb__446; f_LwEnv_lwGlobals = dtb__447; f_LwEnv_lwFacts = dtb__448; f_LwEnv_lwUnit = dtb__449 } -> dtb__449
  | _ -> failwith "DT: impossible branch"
))
