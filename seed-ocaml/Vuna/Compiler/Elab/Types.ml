open Vuna_runtime
type t_DtDef = C_DtDef_DtDef of (string) * (Core_dTerm.t_Term) * (Core_dTerm.t_Term) * (Base_dSource.t_Span B_dData_dMaybe.t_Maybe) | C_DtDef_DtAxiom of (string) * (Core_dTerm.t_Term) * (Base_dSource.t_Span B_dData_dMaybe.t_Maybe) | C_DtDef_DtExtern of (string) * (Core_dTerm.t_Term) * (string) * (Base_dSource.t_Span B_dData_dMaybe.t_Maybe)
and t_DtCtor = { f_DtCtor_dtCtorName : string; f_DtCtor_dtCtorFamily : string; f_DtCtor_dtCtorTelescope : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtCtor_dtCtorType : Core_dTerm.t_Term; f_DtCtor_dtCtorSpan : Base_dSource.t_Span B_dData_dMaybe.t_Maybe }
and t_DtFieldMeta = { f_DtFieldMeta_dtFieldName : string; f_DtFieldMeta_dtFieldIndex : int; f_DtFieldMeta_dtFieldType : Core_dTerm.t_Term }
and t_DtData = { f_DtData_dtDataName : string; f_DtData_dtDataParams : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtData_dtDataCtors : t_DtCtor B_dData_dList.t_List; f_DtData_dtDataKind : Core_dTerm.t_Term; f_DtData_dtDataViaClasses : string B_dData_dList.t_List; f_DtData_dtDataLinear : bool; f_DtData_dtDataNewtype : bool; f_DtData_dtDataFields : t_DtFieldMeta B_dData_dList.t_List; f_DtData_dtDataIsRecord : bool }
and t_DtGoal = { f_DtGoal_dtGoalMeta : int; f_DtGoal_dtGoalSpan : Base_dSource.t_Span; f_DtGoal_dtGoalType : Core_dTerm.t_Value; f_DtGoal_dtGoalCtx : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtGoal_dtGoalName : string }
and t_DtClass = { f_DtClass_dtClassName : string; f_DtClass_dtClassParams : string B_dData_dList.t_List; f_DtClass_dtClassSupers : Core_dTerm.t_Term B_dData_dList.t_List; f_DtClass_dtClassMethods : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtClass_dtClassFieldTys : Core_dTerm.t_Term B_dData_dList.t_List; f_DtClass_dtClassMethodSpans : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }
and t_DtInst = { f_DtInst_dtInstName : string; f_DtInst_dtInstSym : string; f_DtInst_dtInstKey : string; f_DtInst_dtInstTele : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtInst_dtInstCtx : Core_dTerm.t_Term B_dData_dList.t_List; f_DtInst_dtInstHead : Core_dTerm.t_Term; f_DtInst_dtInstSpan : Base_dSource.t_Span B_dData_dMaybe.t_Maybe }
and t_InstStore = { f_InstStore_instsList : t_DtInst B_dData_dList.t_List; f_InstStore_instsByFamily : (string, t_DtInst B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap }
and t_ConstraintKind = C_ConstraintKind_CkDict | C_ConstraintKind_CkRow
and t_Constraint = { f_Constraint_conId : int; f_Constraint_conKind : t_ConstraintKind; f_Constraint_conMeta : int; f_Constraint_conDom : Core_dTerm.t_Value; f_Constraint_conSpan : Base_dSource.t_Span B_dData_dMaybe.t_Maybe; f_Constraint_conDepth : int }
and t_PendQueue = { f_PendQueue_pqItems : t_Constraint B_dContainer_dQueue.t_Queue }
and t_IdAlloc = { f_IdAlloc_iaNext : int }
and t_RetryTbl = { f_RetryTbl_rtTried : (int, int) B_dContainer_dHashMap.t_HashMap }
and t_PassMarker = { f_PassMarker_pmNext : int; f_PassMarker_pmSols : int }
and t_ConstraintStore = { f_ConstraintStore_csPending : t_PendQueue; f_ConstraintStore_csIds : t_IdAlloc; f_ConstraintStore_csRetry : t_RetryTbl; f_ConstraintStore_csPass : t_PassMarker }
and t_Ec = { f_Ec_ecNext : int; f_Ec_ecSols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Ec_ecDefsRev : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Ec_ecDatas : t_DtData B_dData_dList.t_List; f_Ec_ecDataTbl : (string, t_DtData) B_dContainer_dHashMap.t_HashMap; f_Ec_ecDepthOfMeta : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Ec_ecGoals : t_DtGoal B_dData_dList.t_List; f_Ec_ecInsts : t_InstStore; f_Ec_ecClasses : t_DtClass B_dData_dList.t_List; f_Ec_ecConstraints : t_ConstraintStore; f_Ec_ecDefTbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap; f_Ec_ecGlobalsTbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap; f_Ec_ecSolTbl : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap; f_Ec_ecDepthTbl : (int, int) B_dContainer_dHashMap.t_HashMap; f_Ec_ecGlobalsComplete : bool; f_Ec_ecClausesTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_Ec_ecCtorTbl : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap; f_Ec_ecCtorFamily : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List; f_Ec_ecHasLinear : bool; f_Ec_ecMetaSpans : (int, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Ec_ecUseSpans : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Ec_ecWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_Ec_ecCounters : string B_dData_dList.t_List; f_Ec_ecErrors : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_Ctx = { f_Ctx_ctxItems : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Ctx_ctxEnvF : Core_dTerm.t_Value B_dData_dList.t_List; f_Ctx_ctxRefVals : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Ctx_ctxDepthF : int; f_Ctx_ctxEnvRF : Core_dTerm.t_Value B_dData_dList.t_List }
and t_CtxEnvView = C_CtxEnvView_CtxEnvDeclared | C_CtxEnvView_CtxEnvRefined
and t_DtProgram = { f_DtProgram_dtProgDatas : t_DtData B_dData_dList.t_List; f_DtProgram_dtProgDefs : t_DtDef B_dData_dList.t_List; f_DtProgram_dtProgGoals : t_DtGoal B_dData_dList.t_List; f_DtProgram_dtProgSols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtProgram_dtProgGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtProgram_dtProgInsts : t_DtInst B_dData_dList.t_List; f_DtProgram_dtProgClasses : t_DtClass B_dData_dList.t_List; f_DtProgram_dtProgNext : int; f_DtProgram_dtProgDepths : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtProgram_dtProgWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }

# 32 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDefName = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtExtern (dtb__0, dtb__1, dtb__2, dtb__3) -> dtb__0
  | C_DtDef_DtAxiom (dtb__4, dtb__5, dtb__6) -> dtb__4
  | C_DtDef_DtDef (dtb__7, dtb__8, dtb__9, dtb__10) -> dtb__7
  | _ -> failwith "DT: impossible branch"
))

# 37 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDefType = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtExtern (dtb__11, dtb__12, dtb__13, dtb__14) -> dtb__12
  | C_DtDef_DtAxiom (dtb__15, dtb__16, dtb__17) -> dtb__16
  | C_DtDef_DtDef (dtb__18, dtb__19, dtb__20, dtb__21) -> dtb__19
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDefBody = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtExtern (dtb__22, dtb__23, dtb__24, dtb__25) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_DtDef_DtAxiom (dtb__26, dtb__27, dtb__28) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_DtDef_DtDef (dtb__29, dtb__30, dtb__31, dtb__32) -> (B_dData_dMaybe.C_Maybe_Just (dtb__31))
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDefHasBody = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtExtern (dtb__33, dtb__34, dtb__35, dtb__36) -> true
  | C_DtDef_DtAxiom (dtb__37, dtb__38, dtb__39) -> false
  | C_DtDef_DtDef (dtb__40, dtb__41, dtb__42, dtb__43) -> true
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDefExtern = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtExtern (dtb__44, dtb__45, dtb__46, dtb__47) -> (B_dData_dMaybe.C_Maybe_Just (dtb__46))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 59 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDefSpan = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtExtern (dtb__48, dtb__49, dtb__50, dtb__51) -> dtb__51
  | C_DtDef_DtAxiom (dtb__52, dtb__53, dtb__54) -> dtb__54
  | C_DtDef_DtDef (dtb__55, dtb__56, dtb__57, dtb__58) -> dtb__58
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vuna/Compiler/Elab/Types.vuna"
let rec v_flattenTaggedApp = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TGlobal (dtb__59) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__59; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | Core_dTerm.C_Term_TApp (dtb__60, dtb__61, dtb__62, dtb__63) -> (let nd_uscrut5 = (v_flattenTaggedApp dtb__60) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> (match dtb__64 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__66) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__61; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__62 }, B_dData_dList.C_List_Nil))) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 162 "Vuna/Compiler/Elab/Types.vuna"
let v_instFamilyOf = (fun (i : t_DtInst) -> (let nd_uscrut1 = (v_flattenTaggedApp (i).f_DtInst_dtInstHead) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (match dtb__67 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__68; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__69 } -> dtb__68
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 169 "Vuna/Compiler/Elab/Types.vuna"
let v_instStoreEmpty = { f_InstStore_instsList = B_dData_dList.C_List_Nil; f_InstStore_instsByFamily = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil) }

# 179 "Vuna/Compiler/Elab/Types.vuna"
let v_instStorePush = (fun (store : t_InstStore) (i : t_DtInst) -> (let fam = (v_instFamilyOf i) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> dtb__70
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in { f_InstStore_instsList = ((B_dData_dList.v_append (store).f_InstStore_instsList) (B_dData_dList.C_List__x58__x58_ (i, B_dData_dList.C_List_Nil))); f_InstStore_instsByFamily = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) fam) ((B_dData_dList.v_append bucket) (B_dData_dList.C_List__x58__x58_ (i, B_dData_dList.C_List_Nil)))) (store).f_InstStore_instsByFamily) })))

# 174 "Vuna/Compiler/Elab/Types.vuna"
let rec v_instStoreOf = (fun (mc0 : t_DtInst B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> ((v_instStorePush (v_instStoreOf dtb__72)) dtb__71)
  | B_dData_dList.C_List_Nil -> v_instStoreEmpty
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Elab/Types.vuna"
let v_instStoreFamily = (fun (store : t_InstStore) (fam : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> dtb__73
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Elab/Types.vuna"
let v_pendingEmpty = { f_PendQueue_pqItems = B_dContainer_dQueue.v_empty }

# 249 "Vuna/Compiler/Elab/Types.vuna"
let v_pendingPush = (fun (c : t_Constraint) (q : t_PendQueue) -> { f_PendQueue_pqItems = ((B_dContainer_dQueue.v_push c) (q).f_PendQueue_pqItems) })

# 252 "Vuna/Compiler/Elab/Types.vuna"
let v_pendingPop = (fun (q : t_PendQueue) -> (let nd_uscrut1 = (B_dContainer_dQueue.v_pop (q).f_PendQueue_pqItems) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (match dtb__74 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__75; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__76 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__75; B_dData_dTuple.f_Tuple2_t2_u1 = { f_PendQueue_pqItems = dtb__76 } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 258 "Vuna/Compiler/Elab/Types.vuna"
let v_pendingReplace = (fun (items : t_Constraint B_dData_dList.t_List) -> { f_PendQueue_pqItems = (B_dContainer_dQueue.v_fromList items) })

# 261 "Vuna/Compiler/Elab/Types.vuna"
let v_pendingListOf = (fun (q : t_PendQueue) -> (B_dContainer_dQueue.v_toList (q).f_PendQueue_pqItems))

# 264 "Vuna/Compiler/Elab/Types.vuna"
let v_pendingCountOf = (fun (q : t_PendQueue) -> (B_dContainer_dQueue.v_size (q).f_PendQueue_pqItems))

# 267 "Vuna/Compiler/Elab/Types.vuna"
let v_idAllocNext = (fun (mc0 : t_IdAlloc) -> (match mc0 with
  | { f_IdAlloc_iaNext = dtb__77 } -> dtb__77
  | _ -> failwith "DT: impossible branch"
))

# 271 "Vuna/Compiler/Elab/Types.vuna"
let v_idAllocTake = (fun (mc0 : t_IdAlloc) -> (match mc0 with
  | { f_IdAlloc_iaNext = dtb__78 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__78; B_dData_dTuple.f_Tuple2_t2_u1 = { f_IdAlloc_iaNext = (dtb__78 + 1) } }
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vuna/Compiler/Elab/Types.vuna"
let v_retryLast = (fun (mc0 : int) (mc1 : t_RetryTbl) -> (match mc1 with
  | { f_RetryTbl_rtTried = dtb__79 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__79)
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vuna/Compiler/Elab/Types.vuna"
let v_retryRecord = (fun (mc0 : int) (mc1 : int) (mc2 : t_RetryTbl) -> (match mc2 with
  | { f_RetryTbl_rtTried = dtb__80 } -> { f_RetryTbl_rtTried = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) mc1) dtb__80) }
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vuna/Compiler/Elab/Types.vuna"
let v_passMarkerInitial = { f_PassMarker_pmNext = (0 - 1); f_PassMarker_pmSols = (0 - 1) }

# 284 "Vuna/Compiler/Elab/Types.vuna"
let v_passIdle = (fun (mc0 : t_PassMarker) (mc1 : int) (mc2 : int) -> (match mc0 with
  | { f_PassMarker_pmNext = dtb__81; f_PassMarker_pmSols = dtb__82 } -> (if (dtb__81 = mc1) then (dtb__82 = mc2) else false)
  | _ -> failwith "DT: impossible branch"
))

# 287 "Vuna/Compiler/Elab/Types.vuna"
let v_queueOf = (fun (mc0 : t_ConstraintStore) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__83; f_ConstraintStore_csIds = dtb__84; f_ConstraintStore_csRetry = dtb__85; f_ConstraintStore_csPass = dtb__86 } -> dtb__83
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Elab/Types.vuna"
let v_idsOf = (fun (mc0 : t_ConstraintStore) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__87; f_ConstraintStore_csIds = dtb__88; f_ConstraintStore_csRetry = dtb__89; f_ConstraintStore_csPass = dtb__90 } -> dtb__88
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vuna/Compiler/Elab/Types.vuna"
let v_retryOf = (fun (mc0 : t_ConstraintStore) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__91; f_ConstraintStore_csIds = dtb__92; f_ConstraintStore_csRetry = dtb__93; f_ConstraintStore_csPass = dtb__94 } -> dtb__93
  | _ -> failwith "DT: impossible branch"
))

# 296 "Vuna/Compiler/Elab/Types.vuna"
let v_passOf = (fun (mc0 : t_ConstraintStore) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__95; f_ConstraintStore_csIds = dtb__96; f_ConstraintStore_csRetry = dtb__97; f_ConstraintStore_csPass = dtb__98 } -> dtb__98
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vuna/Compiler/Elab/Types.vuna"
let v_setQueue = (fun (mc0 : t_ConstraintStore) (mc1 : t_PendQueue) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__99; f_ConstraintStore_csIds = dtb__100; f_ConstraintStore_csRetry = dtb__101; f_ConstraintStore_csPass = dtb__102 } -> { f_ConstraintStore_csPending = mc1; f_ConstraintStore_csIds = dtb__100; f_ConstraintStore_csRetry = dtb__101; f_ConstraintStore_csPass = dtb__102 }
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Elab/Types.vuna"
let v_setRetry = (fun (mc0 : t_ConstraintStore) (mc1 : t_RetryTbl) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__103; f_ConstraintStore_csIds = dtb__104; f_ConstraintStore_csRetry = dtb__105; f_ConstraintStore_csPass = dtb__106 } -> { f_ConstraintStore_csPending = dtb__103; f_ConstraintStore_csIds = dtb__104; f_ConstraintStore_csRetry = mc1; f_ConstraintStore_csPass = dtb__106 }
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vuna/Compiler/Elab/Types.vuna"
let v_setPass = (fun (mc0 : t_ConstraintStore) (mc1 : t_PassMarker) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__107; f_ConstraintStore_csIds = dtb__108; f_ConstraintStore_csRetry = dtb__109; f_ConstraintStore_csPass = dtb__110 } -> { f_ConstraintStore_csPending = dtb__107; f_ConstraintStore_csIds = dtb__108; f_ConstraintStore_csRetry = dtb__109; f_ConstraintStore_csPass = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 309 "Vuna/Compiler/Elab/Types.vuna"
let v_storeAddConstraint = (fun (mc0 : t_ConstraintStore) (mc1 : t_ConstraintKind) (mc2 : int) (mc3 : Core_dTerm.t_Value) (mc4 : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (mc5 : int) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__111; f_ConstraintStore_csIds = dtb__112; f_ConstraintStore_csRetry = dtb__113; f_ConstraintStore_csPass = dtb__114 } -> (match (v_idAllocTake dtb__112) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__115; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__116 } -> { f_ConstraintStore_csPending = ((v_pendingPush { f_Constraint_conId = dtb__115; f_Constraint_conKind = mc1; f_Constraint_conMeta = mc2; f_Constraint_conDom = mc3; f_Constraint_conSpan = mc4; f_Constraint_conDepth = mc5 }) dtb__111); f_ConstraintStore_csIds = dtb__116; f_ConstraintStore_csRetry = dtb__113; f_ConstraintStore_csPass = dtb__114 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vuna/Compiler/Elab/Types.vuna"
let v_csEmpty = { f_ConstraintStore_csPending = v_pendingEmpty; f_ConstraintStore_csIds = { f_IdAlloc_iaNext = 0 }; f_ConstraintStore_csRetry = { f_RetryTbl_rtTried = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) }; f_ConstraintStore_csPass = v_passMarkerInitial }

# 364 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutNext = (fun (ec : t_Ec) (n : int) -> { ec with f_Ec_ecNext = n })

# 367 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutClausesTbl = (fun (ec : t_Ec) (ctbl2 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecClausesTbl = ctbl2 })

# 371 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefs = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__117; f_Ec_ecSols = dtb__118; f_Ec_ecDefsRev = dtb__119; f_Ec_ecDatas = dtb__120; f_Ec_ecDataTbl = dtb__121; f_Ec_ecDepthOfMeta = dtb__122; f_Ec_ecGoals = dtb__123; f_Ec_ecInsts = dtb__124; f_Ec_ecClasses = dtb__125; f_Ec_ecConstraints = dtb__126; f_Ec_ecDefTbl = dtb__127; f_Ec_ecGlobalsTbl = dtb__128; f_Ec_ecSolTbl = dtb__129; f_Ec_ecDepthTbl = dtb__130; f_Ec_ecGlobalsComplete = dtb__131; f_Ec_ecClausesTbl = dtb__132; f_Ec_ecCtorTbl = dtb__133; f_Ec_ecCtorFamily = dtb__134; f_Ec_ecHasLinear = dtb__135; f_Ec_ecMetaSpans = dtb__136; f_Ec_ecUseSpans = dtb__137; f_Ec_ecWarnings = dtb__138; f_Ec_ecCounters = dtb__139; f_Ec_ecErrors = dtb__140 } -> (B_dData_dList.v_reverse dtb__119)
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutGlobalsTbl = (fun (ec : t_Ec) (gtbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecGlobalsTbl = gtbl2 })

# 385 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSetGlobalsComplete = (fun (ec : t_Ec) (g : bool) -> { ec with f_Ec_ecGlobalsComplete = g })

# 391 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstList = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__141; f_Ec_ecSols = dtb__142; f_Ec_ecDefsRev = dtb__143; f_Ec_ecDatas = dtb__144; f_Ec_ecDataTbl = dtb__145; f_Ec_ecDepthOfMeta = dtb__146; f_Ec_ecGoals = dtb__147; f_Ec_ecInsts = dtb__148; f_Ec_ecClasses = dtb__149; f_Ec_ecConstraints = dtb__150; f_Ec_ecDefTbl = dtb__151; f_Ec_ecGlobalsTbl = dtb__152; f_Ec_ecSolTbl = dtb__153; f_Ec_ecDepthTbl = dtb__154; f_Ec_ecGlobalsComplete = dtb__155; f_Ec_ecClausesTbl = dtb__156; f_Ec_ecCtorTbl = dtb__157; f_Ec_ecCtorFamily = dtb__158; f_Ec_ecHasLinear = dtb__159; f_Ec_ecMetaSpans = dtb__160; f_Ec_ecUseSpans = dtb__161; f_Ec_ecWarnings = dtb__162; f_Ec_ecCounters = dtb__163; f_Ec_ecErrors = dtb__164 } -> (dtb__148).f_InstStore_instsList
  | _ -> failwith "DT: impossible branch"
))

# 395 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsFamily = (fun (mc0 : t_Ec) (mc1 : string) -> (match mc0 with
  | { f_Ec_ecNext = dtb__165; f_Ec_ecSols = dtb__166; f_Ec_ecDefsRev = dtb__167; f_Ec_ecDatas = dtb__168; f_Ec_ecDataTbl = dtb__169; f_Ec_ecDepthOfMeta = dtb__170; f_Ec_ecGoals = dtb__171; f_Ec_ecInsts = dtb__172; f_Ec_ecClasses = dtb__173; f_Ec_ecConstraints = dtb__174; f_Ec_ecDefTbl = dtb__175; f_Ec_ecGlobalsTbl = dtb__176; f_Ec_ecSolTbl = dtb__177; f_Ec_ecDepthTbl = dtb__178; f_Ec_ecGlobalsComplete = dtb__179; f_Ec_ecClausesTbl = dtb__180; f_Ec_ecCtorTbl = dtb__181; f_Ec_ecCtorFamily = dtb__182; f_Ec_ecHasLinear = dtb__183; f_Ec_ecMetaSpans = dtb__184; f_Ec_ecUseSpans = dtb__185; f_Ec_ecWarnings = dtb__186; f_Ec_ecCounters = dtb__187; f_Ec_ecErrors = dtb__188 } -> ((v_instStoreFamily dtb__172) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 413 "Vuna/Compiler/Elab/Types.vuna"
let rec v_bucketCount = (fun (mc0 : (string, t_DtInst B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> ((B_dData_dList.v_length (B_dData_dTuple_dOps.v_secondOf dtb__189)) + (v_bucketCount dtb__190))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 425 "Vuna/Compiler/Elab/Types.vuna"
let rec v_instNamesEq = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__191, dtb__192) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__193, dtb__194) -> (if (dtb__191 = dtb__193) then ((v_instNamesEq dtb__192) dtb__194) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__195, dtb__196) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vuna/Compiler/Elab/Types.vuna"
let rec v_hasInstKey = (fun (mc0 : string) (mc1 : t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__197, dtb__198) -> (if ((dtb__197).f_DtInst_dtInstKey = mc0) then true else ((v_hasInstKey mc0) dtb__198))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 442 "Vuna/Compiler/Elab/Types.vuna"
let rec v_hasInstSym = (fun (mc0 : string) (mc1 : t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__199, dtb__200) -> (if ((dtb__199).f_DtInst_dtInstSym = mc0) then true else ((v_hasInstSym mc0) dtb__200))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutConstraints = (fun (ec : t_Ec) (cons2 : t_ConstraintStore) -> { ec with f_Ec_ecConstraints = cons2 })

# 506 "Vuna/Compiler/Elab/Types.vuna"
let v_ecEmpty = { f_Ec_ecNext = 0; f_Ec_ecSols = B_dData_dList.C_List_Nil; f_Ec_ecDefsRev = B_dData_dList.C_List_Nil; f_Ec_ecDatas = B_dData_dList.C_List_Nil; f_Ec_ecDataTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecDepthOfMeta = B_dData_dList.C_List_Nil; f_Ec_ecGoals = B_dData_dList.C_List_Nil; f_Ec_ecInsts = v_instStoreEmpty; f_Ec_ecClasses = B_dData_dList.C_List_Nil; f_Ec_ecConstraints = v_csEmpty; f_Ec_ecDefTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecGlobalsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecSolTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Ec_ecDepthTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Ec_ecGlobalsComplete = false; f_Ec_ecClausesTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecCtorTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecCtorFamily = B_dData_dList.C_List_Nil; f_Ec_ecHasLinear = false; f_Ec_ecMetaSpans = B_dData_dList.C_List_Nil; f_Ec_ecUseSpans = B_dData_dList.C_List_Nil; f_Ec_ecWarnings = B_dData_dList.C_List_Nil; f_Ec_ecCounters = B_dData_dList.C_List_Nil; f_Ec_ecErrors = B_dData_dList.C_List_Nil }

# 583 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_prefixUntilId = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__201, dtb__202) -> (match dtb__201 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__204 } -> (if (dtb__203 = mc0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__204 }, ((v_prefixUntilId mc0) dtb__202))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 579 "Vuna/Compiler/Elab/Types.vuna"
let v_solsDelta = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206) -> (match dtb__205 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__207; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__208 } -> ((v_prefixUntilId dtb__207) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 613 "Vuna/Compiler/Elab/Types.vuna"
let rec v_explicitPiArity = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__209, dtb__210, dtb__211, dtb__212, dtb__213) -> (if dtb__210 then (v_explicitPiArity dtb__213) else (1 + (v_explicitPiArity dtb__213)))
  | _ -> 0
))

# 633 "Vuna/Compiler/Elab/Types.vuna"
let rec v_anyNonVarArg = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__214, dtb__215) -> (match dtb__214 with
  | Core_dTerm.C_Term_TVar (dtb__216, dtb__217, dtb__218) -> (v_anyNonVarArg dtb__215)
  | _ -> true
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 679 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutCtorTbl = (fun (ec : t_Ec) (ctortbl2 : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecCtorTbl = ctortbl2 })

# 688 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutMetaSpans = (fun (ec : t_Ec) (mspans2 : (int, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> { ec with f_Ec_ecMetaSpans = mspans2 })

# 692 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutUseSpans = (fun (ec : t_Ec) (uspans2 : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> { ec with f_Ec_ecUseSpans = uspans2 })

# 698 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutWarnings = (fun (ec : t_Ec) (warnings2 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> { ec with f_Ec_ecWarnings = warnings2 })

# 737 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepth = (fun (ctx : t_Ctx) -> (ctx).f_Ctx_ctxDepthF)

# 740 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBind = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__219; f_Ctx_ctxEnvF = dtb__220; f_Ctx_ctxRefVals = dtb__221; f_Ctx_ctxDepthF = dtb__222; f_Ctx_ctxEnvRF = dtb__223 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__222, B_dData_dList.C_List_Nil)))) in { f_Ctx_ctxItems = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__219)); f_Ctx_ctxEnvF = (B_dData_dList.C_List__x58__x58_ (v, dtb__220)); f_Ctx_ctxRefVals = dtb__221; f_Ctx_ctxDepthF = (dtb__222 + 1); f_Ctx_ctxEnvRF = (B_dData_dList.C_List__x58__x58_ (v, dtb__223)) })
  | _ -> failwith "DT: impossible branch"
))

# 747 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBindValue = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__224; f_Ctx_ctxEnvF = dtb__225; f_Ctx_ctxRefVals = dtb__226; f_Ctx_ctxDepthF = dtb__227; f_Ctx_ctxEnvRF = dtb__228 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__227, B_dData_dList.C_List_Nil)))) in { f_Ctx_ctxItems = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = ((Core_dEval.v_quote dtb__227) mc1) }, dtb__224)); f_Ctx_ctxEnvF = (B_dData_dList.C_List__x58__x58_ (v, dtb__225)); f_Ctx_ctxRefVals = dtb__226; f_Ctx_ctxDepthF = (dtb__227 + 1); f_Ctx_ctxEnvRF = (B_dData_dList.C_List__x58__x58_ (v, dtb__228)) })
  | _ -> failwith "DT: impossible branch"
))

# 760 "Vuna/Compiler/Elab/Types.vuna"
let rec v_ctxLookupAt = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (match dtb__229 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__231; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__232 } -> (if (dtb__231 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__232 })) else (((v_ctxLookupAt mc0) dtb__230) (mc2 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 765 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxLookup = (fun (name : string) (ctx : t_Ctx) -> (((v_ctxLookupAt name) (ctx).f_Ctx_ctxItems) 0))

# 774 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_ctxEnvAt = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__233, dtb__234) -> (match dtb__233 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__235; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__236 } -> (B_dData_dList.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__235, ((mc2 - mc1) - 1), B_dData_dList.C_List_Nil)))), (((v_ctxEnvAt dtb__234) (mc1 + 1)) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 790 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnv = (fun (mc0 : t_CtxEnvView) (mc1 : t_Ctx) -> (match mc0 with
  | C_CtxEnvView_CtxEnvRefined -> (mc1).f_Ctx_ctxEnvRF
  | C_CtxEnvView_CtxEnvDeclared -> (match mc1 with
  | { f_Ctx_ctxItems = dtb__237; f_Ctx_ctxEnvF = dtb__238; f_Ctx_ctxRefVals = dtb__239; f_Ctx_ctxDepthF = dtb__240; f_Ctx_ctxEnvRF = dtb__241 } -> dtb__238
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 844 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineLookup = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__242, dtb__243) -> (match dtb__242 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__244; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__245 } -> (if (dtb__244 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__245)) else ((v_refineLookup mc0) dtb__243))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 797 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineValue = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> (if (mc1 <= 0) then mc2 else (match mc2 with
  | Core_dTerm.C_Value_VNeutral (dtb__246) -> (match dtb__246 with
  | Core_dTerm.C_Neutral_NVar (dtb__247, dtb__248, dtb__249) -> (let sp2 = ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__249) in (match ((v_refineLookup dtb__248) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__250) -> ((Core_dEval.v_applySpine (((v_refineValue mc0) (mc1 - 1)) dtb__250)) sp2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__247, dtb__248, sp2))))
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Neutral_NGlobal (dtb__251, dtb__252) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__251, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__252)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__253, dtb__254) -> (Core_dTerm.C_Value_VCon (dtb__253, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__254)))
  | Core_dTerm.C_Value_VApp (dtb__255, dtb__256) -> (Core_dTerm.C_Value_VApp ((((v_refineValue mc0) (mc1 - 1)) dtb__255), (((v_refineValue mc0) (mc1 - 1)) dtb__256)))
  | Core_dTerm.C_Value_VCase (dtb__257, dtb__258) -> (Core_dTerm.C_Value_VCase ((((v_refineValue mc0) (mc1 - 1)) dtb__257), ((B_dData_dList.v_map ((v_refineAlt mc0) (mc1 - 1))) dtb__258)))
  | Core_dTerm.C_Value_VProj (dtb__259, dtb__260, dtb__261, dtb__262, dtb__263) -> (((((((v_refineProj mc0) (mc1 - 1)) (((v_refineValue mc0) (mc1 - 1)) dtb__259)) dtb__260) dtb__261) dtb__262) dtb__263)
  | Core_dTerm.C_Value_VIf (dtb__264, dtb__265, dtb__266) -> (Core_dTerm.C_Value_VIf ((((v_refineValue mc0) (mc1 - 1)) dtb__264), (((v_refineValue mc0) (mc1 - 1)) dtb__265), (((v_refineValue mc0) (mc1 - 1)) dtb__266)))
  | Core_dTerm.C_Value_VMeta (dtb__267, dtb__268) -> (Core_dTerm.C_Value_VMeta (dtb__267, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__268)))
  | Core_dTerm.C_Value_VType (dtb__269) -> mc2
  | Core_dTerm.C_Value_VPi (dtb__270, dtb__271, dtb__272, dtb__273, dtb__274) -> mc2
  | Core_dTerm.C_Value_VLam (dtb__275, dtb__276, dtb__277) -> mc2
  | Core_dTerm.C_Value_VInt (dtb__278) -> mc2
  | Core_dTerm.C_Value_VNat (dtb__279) -> mc2
  | Core_dTerm.C_Value_VStr (dtb__280) -> mc2
  | Core_dTerm.C_Value_VBool (dtb__281) -> mc2
  | Core_dTerm.C_Value_VFloat (dtb__282) -> mc2
  | _ -> failwith "DT: impossible branch"
))
))
# 830 "Vuna/Compiler/Elab/Types.vuna"
and v_refineAlt = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_VCaseAlt) -> (match mc2 with
  | { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__283; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__284; Core_dTerm.f_VCaseAlt_vCaseAltClosure = dtb__285 } -> (match dtb__285 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__286; Core_dTerm.f_Closure_closureBody = dtb__287 } -> { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__283; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__284; Core_dTerm.f_VCaseAlt_vCaseAltClosure = { Core_dTerm.f_Closure_closureEnv = ((B_dData_dList.v_map ((v_refineValue mc0) mc1)) dtb__286); Core_dTerm.f_Closure_closureBody = dtb__287 } }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 837 "Vuna/Compiler/Elab/Types.vuna"
and v_refineProj = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : string) (mc4 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : int) (mc6 : int) -> (match mc2 with
  | Core_dTerm.C_Value_VCon (dtb__288, dtb__289) -> (match ((Core_dEval.v_argAt mc5) dtb__289) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__290) -> (((v_refineValue mc0) mc1) dtb__290)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj ((Core_dTerm.C_Value_VCon (dtb__288, dtb__289)), mc3, mc4, mc5, mc6))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (mc2, mc3, mc4, mc5, mc6))
))

# 769 "Vuna/Compiler/Elab/Types.vuna"
let v_refinedEnv = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> ((B_dData_dList.v_map ((v_refineValue mc0) Core_dTerm.v_defaultFuel)) mc1)
))

# 754 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefine = (fun (mc0 : t_Ctx) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | { f_Ctx_ctxItems = dtb__291; f_Ctx_ctxEnvF = dtb__292; f_Ctx_ctxRefVals = dtb__293; f_Ctx_ctxDepthF = dtb__294; f_Ctx_ctxEnvRF = dtb__295 } -> (let refs2 = ((B_dData_dList.v_append dtb__293) mc1) in { f_Ctx_ctxItems = dtb__291; f_Ctx_ctxEnvF = dtb__292; f_Ctx_ctxRefVals = refs2; f_Ctx_ctxDepthF = dtb__294; f_Ctx_ctxEnvRF = ((v_refinedEnv refs2) dtb__292) })
  | _ -> failwith "DT: impossible branch"
))

# 849 "Vuna/Compiler/Elab/Types.vuna"
let v_evalCtx = (fun (ctx : t_Ctx) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval ((v_ctxEnv C_CtxEnvView_CtxEnvRefined) ctx)) ty))

# 854 "Vuna/Compiler/Elab/Types.vuna"
let v_varTypeValue = (fun (ctx : t_Ctx) (idx : int) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval ((v_ctxEnv C_CtxEnvView_CtxEnvRefined) ctx)) (((Core_dTerm.v_shift 0) (idx + 1)) ty)))

# 857 "Vuna/Compiler/Elab/Types.vuna"
let v_emptyCtx = { f_Ctx_ctxItems = B_dData_dList.C_List_Nil; f_Ctx_ctxEnvF = B_dData_dList.C_List_Nil; f_Ctx_ctxRefVals = B_dData_dList.C_List_Nil; f_Ctx_ctxDepthF = 0; f_Ctx_ctxEnvRF = B_dData_dList.C_List_Nil }

# 863 "Vuna/Compiler/Elab/Types.vuna"
let v_errAt = (fun (sp : Base_dSource.t_Span) (msg : string) -> ((Base_dDiag.v_rawAt sp) msg))

# 897 "Vuna/Compiler/Elab/Types.vuna"
let v_solsToTbl = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) sols) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil)))

# 900 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutDefTbl = (fun (ec : t_Ec) (deftbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecDefTbl = deftbl2 })

# 66 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorName = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__296; f_DtCtor_dtCtorFamily = dtb__297; f_DtCtor_dtCtorTelescope = dtb__298; f_DtCtor_dtCtorType = dtb__299; f_DtCtor_dtCtorSpan = dtb__300 } -> dtb__296
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorFamily = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__301; f_DtCtor_dtCtorFamily = dtb__302; f_DtCtor_dtCtorTelescope = dtb__303; f_DtCtor_dtCtorType = dtb__304; f_DtCtor_dtCtorSpan = dtb__305 } -> dtb__302
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorTelescope = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__306; f_DtCtor_dtCtorFamily = dtb__307; f_DtCtor_dtCtorTelescope = dtb__308; f_DtCtor_dtCtorType = dtb__309; f_DtCtor_dtCtorSpan = dtb__310 } -> dtb__308
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorType = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__311; f_DtCtor_dtCtorFamily = dtb__312; f_DtCtor_dtCtorTelescope = dtb__313; f_DtCtor_dtCtorType = dtb__314; f_DtCtor_dtCtorSpan = dtb__315 } -> dtb__314
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorResultIndexed = (fun (c : t_DtCtor) -> (match (Core_dTerm.v_resultSpine (v_dtCtorType c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__316; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__317 } -> (v_anyNonVarArg dtb__317)
  | _ -> failwith "DT: impossible branch"
))

# 624 "Vuna/Compiler/Elab/Types.vuna"
let rec v_anyCtorIndexed = (fun (mc0 : t_DtCtor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__318, dtb__319) -> (if (v_ctorResultIndexed dtb__318) then true else (v_anyCtorIndexed dtb__319))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorSpan = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__320; f_DtCtor_dtCtorFamily = dtb__321; f_DtCtor_dtCtorTelescope = dtb__322; f_DtCtor_dtCtorType = dtb__323; f_DtCtor_dtCtorSpan = dtb__324 } -> dtb__324
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldName = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__325; f_DtFieldMeta_dtFieldIndex = dtb__326; f_DtFieldMeta_dtFieldType = dtb__327 } -> dtb__325
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldIndex = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__328; f_DtFieldMeta_dtFieldIndex = dtb__329; f_DtFieldMeta_dtFieldType = dtb__330 } -> dtb__329
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldType = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__331; f_DtFieldMeta_dtFieldIndex = dtb__332; f_DtFieldMeta_dtFieldType = dtb__333 } -> dtb__333
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataName = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__334; f_DtData_dtDataParams = dtb__335; f_DtData_dtDataCtors = dtb__336; f_DtData_dtDataKind = dtb__337; f_DtData_dtDataViaClasses = dtb__338; f_DtData_dtDataLinear = dtb__339; f_DtData_dtDataNewtype = dtb__340; f_DtData_dtDataFields = dtb__341; f_DtData_dtDataIsRecord = dtb__342 } -> dtb__334
  | _ -> failwith "DT: impossible branch"
))

# 589 "Vuna/Compiler/Elab/Types.vuna"
let rec v_memDataNameIn = (fun (mc0 : string) (mc1 : t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__343, dtb__344) -> (if ((v_dtDataName dtb__343) = mc0) then true else ((v_memDataNameIn mc0) dtb__344))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 651 "Vuna/Compiler/Elab/Types.vuna"
let v_dataPairOf = (fun (d : t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })

# 655 "Vuna/Compiler/Elab/Types.vuna"
let v_dataTblOfDatas = (fun (datas : t_DtData B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map v_dataPairOf) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 84 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataParams = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__345; f_DtData_dtDataParams = dtb__346; f_DtData_dtDataCtors = dtb__347; f_DtData_dtDataKind = dtb__348; f_DtData_dtDataViaClasses = dtb__349; f_DtData_dtDataLinear = dtb__350; f_DtData_dtDataNewtype = dtb__351; f_DtData_dtDataFields = dtb__352; f_DtData_dtDataIsRecord = dtb__353 } -> dtb__346
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataCtors = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__354; f_DtData_dtDataParams = dtb__355; f_DtData_dtDataCtors = dtb__356; f_DtData_dtDataKind = dtb__357; f_DtData_dtDataViaClasses = dtb__358; f_DtData_dtDataLinear = dtb__359; f_DtData_dtDataNewtype = dtb__360; f_DtData_dtDataFields = dtb__361; f_DtData_dtDataIsRecord = dtb__362 } -> dtb__356
  | _ -> failwith "DT: impossible branch"
))

# 621 "Vuna/Compiler/Elab/Types.vuna"
let v_familyIndexed = (fun (d : t_DtData) -> (v_anyCtorIndexed (v_dtDataCtors d)))

# 641 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorFamilyEntryOf = (fun (d : t_DtData) -> { B_dData_dTuple.f_Tuple3_t3_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple3_t3_u1 = (if (v_familyIndexed d) then false else true); B_dData_dTuple.f_Tuple3_t3_u2 = ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = (v_explicitPiArity (v_dtCtorType c)) })) (v_dtDataCtors d)) })

# 648 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorFamilyOfDatas = (fun (datas : t_DtData B_dData_dList.t_List) -> ((B_dData_dList.v_map v_ctorFamilyEntryOf) datas))

# 675 "Vuna/Compiler/Elab/Types.vuna"
let v_dataCtorPairs = (fun (d : t_DtData) -> ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = c })) (v_dtDataCtors d)))

# 672 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorTblOfDatas = (fun (datas : t_DtData B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_concatMap v_dataCtorPairs) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 86 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataKind = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__363; f_DtData_dtDataParams = dtb__364; f_DtData_dtDataCtors = dtb__365; f_DtData_dtDataKind = dtb__366; f_DtData_dtDataViaClasses = dtb__367; f_DtData_dtDataLinear = dtb__368; f_DtData_dtDataNewtype = dtb__369; f_DtData_dtDataFields = dtb__370; f_DtData_dtDataIsRecord = dtb__371 } -> dtb__366
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataViaClasses = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__372; f_DtData_dtDataParams = dtb__373; f_DtData_dtDataCtors = dtb__374; f_DtData_dtDataKind = dtb__375; f_DtData_dtDataViaClasses = dtb__376; f_DtData_dtDataLinear = dtb__377; f_DtData_dtDataNewtype = dtb__378; f_DtData_dtDataFields = dtb__379; f_DtData_dtDataIsRecord = dtb__380 } -> dtb__376
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataLinear = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__381; f_DtData_dtDataParams = dtb__382; f_DtData_dtDataCtors = dtb__383; f_DtData_dtDataKind = dtb__384; f_DtData_dtDataViaClasses = dtb__385; f_DtData_dtDataLinear = dtb__386; f_DtData_dtDataNewtype = dtb__387; f_DtData_dtDataFields = dtb__388; f_DtData_dtDataIsRecord = dtb__389 } -> dtb__386
  | _ -> failwith "DT: impossible branch"
))

# 713 "Vuna/Compiler/Elab/Types.vuna"
let rec v_datasHaveLinear = (fun (mc0 : t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__390, dtb__391) -> (if (v_dtDataLinear dtb__390) then true else (v_datasHaveLinear dtb__391))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataNewtype = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__392; f_DtData_dtDataParams = dtb__393; f_DtData_dtDataCtors = dtb__394; f_DtData_dtDataKind = dtb__395; f_DtData_dtDataViaClasses = dtb__396; f_DtData_dtDataLinear = dtb__397; f_DtData_dtDataNewtype = dtb__398; f_DtData_dtDataFields = dtb__399; f_DtData_dtDataIsRecord = dtb__400 } -> dtb__398
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataFields = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__401; f_DtData_dtDataParams = dtb__402; f_DtData_dtDataCtors = dtb__403; f_DtData_dtDataKind = dtb__404; f_DtData_dtDataViaClasses = dtb__405; f_DtData_dtDataLinear = dtb__406; f_DtData_dtDataNewtype = dtb__407; f_DtData_dtDataFields = dtb__408; f_DtData_dtDataIsRecord = dtb__409 } -> dtb__408
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataIsRecord = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__410; f_DtData_dtDataParams = dtb__411; f_DtData_dtDataCtors = dtb__412; f_DtData_dtDataKind = dtb__413; f_DtData_dtDataViaClasses = dtb__414; f_DtData_dtDataLinear = dtb__415; f_DtData_dtDataNewtype = dtb__416; f_DtData_dtDataFields = dtb__417; f_DtData_dtDataIsRecord = dtb__418 } -> dtb__418
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalMeta = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__419; f_DtGoal_dtGoalSpan = dtb__420; f_DtGoal_dtGoalType = dtb__421; f_DtGoal_dtGoalCtx = dtb__422; f_DtGoal_dtGoalName = dtb__423 } -> dtb__419
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalSpan = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__424; f_DtGoal_dtGoalSpan = dtb__425; f_DtGoal_dtGoalType = dtb__426; f_DtGoal_dtGoalCtx = dtb__427; f_DtGoal_dtGoalName = dtb__428 } -> dtb__425
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalType = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__429; f_DtGoal_dtGoalSpan = dtb__430; f_DtGoal_dtGoalType = dtb__431; f_DtGoal_dtGoalCtx = dtb__432; f_DtGoal_dtGoalName = dtb__433 } -> dtb__431
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalCtx = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__434; f_DtGoal_dtGoalSpan = dtb__435; f_DtGoal_dtGoalType = dtb__436; f_DtGoal_dtGoalCtx = dtb__437; f_DtGoal_dtGoalName = dtb__438 } -> dtb__437
  | _ -> failwith "DT: impossible branch"
))

# 107 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalName = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__439; f_DtGoal_dtGoalSpan = dtb__440; f_DtGoal_dtGoalType = dtb__441; f_DtGoal_dtGoalCtx = dtb__442; f_DtGoal_dtGoalName = dtb__443 } -> dtb__443
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassName = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__444; f_DtClass_dtClassParams = dtb__445; f_DtClass_dtClassSupers = dtb__446; f_DtClass_dtClassMethods = dtb__447; f_DtClass_dtClassFieldTys = dtb__448; f_DtClass_dtClassMethodSpans = dtb__449 } -> dtb__444
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassParams = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__450; f_DtClass_dtClassParams = dtb__451; f_DtClass_dtClassSupers = dtb__452; f_DtClass_dtClassMethods = dtb__453; f_DtClass_dtClassFieldTys = dtb__454; f_DtClass_dtClassMethodSpans = dtb__455 } -> dtb__451
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassSupers = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__456; f_DtClass_dtClassParams = dtb__457; f_DtClass_dtClassSupers = dtb__458; f_DtClass_dtClassMethods = dtb__459; f_DtClass_dtClassFieldTys = dtb__460; f_DtClass_dtClassMethodSpans = dtb__461 } -> dtb__458
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethods = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__462; f_DtClass_dtClassParams = dtb__463; f_DtClass_dtClassSupers = dtb__464; f_DtClass_dtClassMethods = dtb__465; f_DtClass_dtClassFieldTys = dtb__466; f_DtClass_dtClassMethodSpans = dtb__467 } -> dtb__465
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassFieldTys = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__468; f_DtClass_dtClassParams = dtb__469; f_DtClass_dtClassSupers = dtb__470; f_DtClass_dtClassMethods = dtb__471; f_DtClass_dtClassFieldTys = dtb__472; f_DtClass_dtClassMethodSpans = dtb__473 } -> dtb__472
  | _ -> failwith "DT: impossible branch"
))

# 118 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethodSpans = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__474; f_DtClass_dtClassParams = dtb__475; f_DtClass_dtClassSupers = dtb__476; f_DtClass_dtClassMethods = dtb__477; f_DtClass_dtClassFieldTys = dtb__478; f_DtClass_dtClassMethodSpans = dtb__479 } -> dtb__479
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstName = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__480; f_DtInst_dtInstSym = dtb__481; f_DtInst_dtInstKey = dtb__482; f_DtInst_dtInstTele = dtb__483; f_DtInst_dtInstCtx = dtb__484; f_DtInst_dtInstHead = dtb__485; f_DtInst_dtInstSpan = dtb__486 } -> dtb__480
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSym = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__487; f_DtInst_dtInstSym = dtb__488; f_DtInst_dtInstKey = dtb__489; f_DtInst_dtInstTele = dtb__490; f_DtInst_dtInstCtx = dtb__491; f_DtInst_dtInstHead = dtb__492; f_DtInst_dtInstSpan = dtb__493 } -> dtb__488
  | _ -> failwith "DT: impossible branch"
))

# 418 "Vuna/Compiler/Elab/Types.vuna"
let rec v_allBucketsMatch = (fun (mc0 : t_DtInst B_dData_dList.t_List) (mc1 : (string, t_DtInst B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__494, dtb__495) -> (match dtb__494 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__496; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__497 } -> (if ((v_instNamesEq ((B_dData_dList.v_map v_dtInstSym) dtb__497)) ((B_dData_dList.v_map v_dtInstSym) ((B_dData_dList.v_filter (fun (i : t_DtInst) -> ((v_instFamilyOf i) = dtb__496))) mc0))) then ((v_allBucketsMatch mc0) dtb__495) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsAudit = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__498; f_Ec_ecSols = dtb__499; f_Ec_ecDefsRev = dtb__500; f_Ec_ecDatas = dtb__501; f_Ec_ecDataTbl = dtb__502; f_Ec_ecDepthOfMeta = dtb__503; f_Ec_ecGoals = dtb__504; f_Ec_ecInsts = dtb__505; f_Ec_ecClasses = dtb__506; f_Ec_ecConstraints = dtb__507; f_Ec_ecDefTbl = dtb__508; f_Ec_ecGlobalsTbl = dtb__509; f_Ec_ecSolTbl = dtb__510; f_Ec_ecDepthTbl = dtb__511; f_Ec_ecGlobalsComplete = dtb__512; f_Ec_ecClausesTbl = dtb__513; f_Ec_ecCtorTbl = dtb__514; f_Ec_ecCtorFamily = dtb__515; f_Ec_ecHasLinear = dtb__516; f_Ec_ecMetaSpans = dtb__517; f_Ec_ecUseSpans = dtb__518; f_Ec_ecWarnings = dtb__519; f_Ec_ecCounters = dtb__520; f_Ec_ecErrors = dtb__521 } -> (let pairs = (B_dContainer_dHashMap.v_toList (dtb__505).f_InstStore_instsByFamily) in (let list = (dtb__505).f_InstStore_instsList in (if ((v_bucketCount pairs) = (B_dData_dList.v_length list)) then ((v_allBucketsMatch list) pairs) else false)))
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstKey = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__522; f_DtInst_dtInstSym = dtb__523; f_DtInst_dtInstKey = dtb__524; f_DtInst_dtInstTele = dtb__525; f_DtInst_dtInstCtx = dtb__526; f_DtInst_dtInstHead = dtb__527; f_DtInst_dtInstSpan = dtb__528 } -> dtb__524
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstTele = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__529; f_DtInst_dtInstSym = dtb__530; f_DtInst_dtInstKey = dtb__531; f_DtInst_dtInstTele = dtb__532; f_DtInst_dtInstCtx = dtb__533; f_DtInst_dtInstHead = dtb__534; f_DtInst_dtInstSpan = dtb__535 } -> dtb__532
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstCtx = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__536; f_DtInst_dtInstSym = dtb__537; f_DtInst_dtInstKey = dtb__538; f_DtInst_dtInstTele = dtb__539; f_DtInst_dtInstCtx = dtb__540; f_DtInst_dtInstHead = dtb__541; f_DtInst_dtInstSpan = dtb__542 } -> dtb__540
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstHead = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__543; f_DtInst_dtInstSym = dtb__544; f_DtInst_dtInstKey = dtb__545; f_DtInst_dtInstTele = dtb__546; f_DtInst_dtInstCtx = dtb__547; f_DtInst_dtInstHead = dtb__548; f_DtInst_dtInstSpan = dtb__549 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSpan = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__550; f_DtInst_dtInstSym = dtb__551; f_DtInst_dtInstKey = dtb__552; f_DtInst_dtInstTele = dtb__553; f_DtInst_dtInstCtx = dtb__554; f_DtInst_dtInstHead = dtb__555; f_DtInst_dtInstSpan = dtb__556 } -> dtb__556
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Elab/Types.vuna"
let v_instsList = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__557; f_InstStore_instsByFamily = dtb__558 } -> dtb__557
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vuna/Compiler/Elab/Types.vuna"
let v_instsByFamily = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__559; f_InstStore_instsByFamily = dtb__560 } -> dtb__560
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Elab/Types.vuna"
let v_conId = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__561; f_Constraint_conKind = dtb__562; f_Constraint_conMeta = dtb__563; f_Constraint_conDom = dtb__564; f_Constraint_conSpan = dtb__565; f_Constraint_conDepth = dtb__566 } -> dtb__561
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Elab/Types.vuna"
let v_conKind = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__567; f_Constraint_conKind = dtb__568; f_Constraint_conMeta = dtb__569; f_Constraint_conDom = dtb__570; f_Constraint_conSpan = dtb__571; f_Constraint_conDepth = dtb__572 } -> dtb__568
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vuna/Compiler/Elab/Types.vuna"
let v_conMeta = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__573; f_Constraint_conKind = dtb__574; f_Constraint_conMeta = dtb__575; f_Constraint_conDom = dtb__576; f_Constraint_conSpan = dtb__577; f_Constraint_conDepth = dtb__578 } -> dtb__575
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Compiler/Elab/Types.vuna"
let v_conDom = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__579; f_Constraint_conKind = dtb__580; f_Constraint_conMeta = dtb__581; f_Constraint_conDom = dtb__582; f_Constraint_conSpan = dtb__583; f_Constraint_conDepth = dtb__584 } -> dtb__582
  | _ -> failwith "DT: impossible branch"
))

# 214 "Vuna/Compiler/Elab/Types.vuna"
let v_conSpan = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__585; f_Constraint_conKind = dtb__586; f_Constraint_conMeta = dtb__587; f_Constraint_conDom = dtb__588; f_Constraint_conSpan = dtb__589; f_Constraint_conDepth = dtb__590 } -> dtb__589
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vuna/Compiler/Elab/Types.vuna"
let v_conDepth = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__591; f_Constraint_conKind = dtb__592; f_Constraint_conMeta = dtb__593; f_Constraint_conDom = dtb__594; f_Constraint_conSpan = dtb__595; f_Constraint_conDepth = dtb__596 } -> dtb__596
  | _ -> failwith "DT: impossible branch"
))

# 219 "Vuna/Compiler/Elab/Types.vuna"
let v_pqItems = (fun (p : t_PendQueue) -> (match p with
  | { f_PendQueue_pqItems = dtb__597 } -> dtb__597
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Elab/Types.vuna"
let v_iaNext = (fun (p : t_IdAlloc) -> (match p with
  | { f_IdAlloc_iaNext = dtb__598 } -> dtb__598
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Elab/Types.vuna"
let v_rtTried = (fun (p : t_RetryTbl) -> (match p with
  | { f_RetryTbl_rtTried = dtb__599 } -> dtb__599
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Elab/Types.vuna"
let v_pmNext = (fun (p : t_PassMarker) -> (match p with
  | { f_PassMarker_pmNext = dtb__600; f_PassMarker_pmSols = dtb__601 } -> dtb__600
  | _ -> failwith "DT: impossible branch"
))

# 234 "Vuna/Compiler/Elab/Types.vuna"
let v_pmSols = (fun (p : t_PassMarker) -> (match p with
  | { f_PassMarker_pmNext = dtb__602; f_PassMarker_pmSols = dtb__603 } -> dtb__603
  | _ -> failwith "DT: impossible branch"
))

# 240 "Vuna/Compiler/Elab/Types.vuna"
let v_csPending = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__604; f_ConstraintStore_csIds = dtb__605; f_ConstraintStore_csRetry = dtb__606; f_ConstraintStore_csPass = dtb__607 } -> dtb__604
  | _ -> failwith "DT: impossible branch"
))

# 241 "Vuna/Compiler/Elab/Types.vuna"
let v_csIds = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__608; f_ConstraintStore_csIds = dtb__609; f_ConstraintStore_csRetry = dtb__610; f_ConstraintStore_csPass = dtb__611 } -> dtb__609
  | _ -> failwith "DT: impossible branch"
))

# 242 "Vuna/Compiler/Elab/Types.vuna"
let v_csRetry = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__612; f_ConstraintStore_csIds = dtb__613; f_ConstraintStore_csRetry = dtb__614; f_ConstraintStore_csPass = dtb__615 } -> dtb__614
  | _ -> failwith "DT: impossible branch"
))

# 243 "Vuna/Compiler/Elab/Types.vuna"
let v_csPass = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__616; f_ConstraintStore_csIds = dtb__617; f_ConstraintStore_csRetry = dtb__618; f_ConstraintStore_csPass = dtb__619 } -> dtb__619
  | _ -> failwith "DT: impossible branch"
))

# 326 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNext = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__620; f_Ec_ecSols = dtb__621; f_Ec_ecDefsRev = dtb__622; f_Ec_ecDatas = dtb__623; f_Ec_ecDataTbl = dtb__624; f_Ec_ecDepthOfMeta = dtb__625; f_Ec_ecGoals = dtb__626; f_Ec_ecInsts = dtb__627; f_Ec_ecClasses = dtb__628; f_Ec_ecConstraints = dtb__629; f_Ec_ecDefTbl = dtb__630; f_Ec_ecGlobalsTbl = dtb__631; f_Ec_ecSolTbl = dtb__632; f_Ec_ecDepthTbl = dtb__633; f_Ec_ecGlobalsComplete = dtb__634; f_Ec_ecClausesTbl = dtb__635; f_Ec_ecCtorTbl = dtb__636; f_Ec_ecCtorFamily = dtb__637; f_Ec_ecHasLinear = dtb__638; f_Ec_ecMetaSpans = dtb__639; f_Ec_ecUseSpans = dtb__640; f_Ec_ecWarnings = dtb__641; f_Ec_ecCounters = dtb__642; f_Ec_ecErrors = dtb__643 } -> dtb__620
  | _ -> failwith "DT: impossible branch"
))

# 327 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSols = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__644; f_Ec_ecSols = dtb__645; f_Ec_ecDefsRev = dtb__646; f_Ec_ecDatas = dtb__647; f_Ec_ecDataTbl = dtb__648; f_Ec_ecDepthOfMeta = dtb__649; f_Ec_ecGoals = dtb__650; f_Ec_ecInsts = dtb__651; f_Ec_ecClasses = dtb__652; f_Ec_ecConstraints = dtb__653; f_Ec_ecDefTbl = dtb__654; f_Ec_ecGlobalsTbl = dtb__655; f_Ec_ecSolTbl = dtb__656; f_Ec_ecDepthTbl = dtb__657; f_Ec_ecGlobalsComplete = dtb__658; f_Ec_ecClausesTbl = dtb__659; f_Ec_ecCtorTbl = dtb__660; f_Ec_ecCtorFamily = dtb__661; f_Ec_ecHasLinear = dtb__662; f_Ec_ecMetaSpans = dtb__663; f_Ec_ecUseSpans = dtb__664; f_Ec_ecWarnings = dtb__665; f_Ec_ecCounters = dtb__666; f_Ec_ecErrors = dtb__667 } -> dtb__645
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefsRev = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__668; f_Ec_ecSols = dtb__669; f_Ec_ecDefsRev = dtb__670; f_Ec_ecDatas = dtb__671; f_Ec_ecDataTbl = dtb__672; f_Ec_ecDepthOfMeta = dtb__673; f_Ec_ecGoals = dtb__674; f_Ec_ecInsts = dtb__675; f_Ec_ecClasses = dtb__676; f_Ec_ecConstraints = dtb__677; f_Ec_ecDefTbl = dtb__678; f_Ec_ecGlobalsTbl = dtb__679; f_Ec_ecSolTbl = dtb__680; f_Ec_ecDepthTbl = dtb__681; f_Ec_ecGlobalsComplete = dtb__682; f_Ec_ecClausesTbl = dtb__683; f_Ec_ecCtorTbl = dtb__684; f_Ec_ecCtorFamily = dtb__685; f_Ec_ecHasLinear = dtb__686; f_Ec_ecMetaSpans = dtb__687; f_Ec_ecUseSpans = dtb__688; f_Ec_ecWarnings = dtb__689; f_Ec_ecCounters = dtb__690; f_Ec_ecErrors = dtb__691 } -> dtb__670
  | _ -> failwith "DT: impossible branch"
))

# 329 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDatas = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__692; f_Ec_ecSols = dtb__693; f_Ec_ecDefsRev = dtb__694; f_Ec_ecDatas = dtb__695; f_Ec_ecDataTbl = dtb__696; f_Ec_ecDepthOfMeta = dtb__697; f_Ec_ecGoals = dtb__698; f_Ec_ecInsts = dtb__699; f_Ec_ecClasses = dtb__700; f_Ec_ecConstraints = dtb__701; f_Ec_ecDefTbl = dtb__702; f_Ec_ecGlobalsTbl = dtb__703; f_Ec_ecSolTbl = dtb__704; f_Ec_ecDepthTbl = dtb__705; f_Ec_ecGlobalsComplete = dtb__706; f_Ec_ecClausesTbl = dtb__707; f_Ec_ecCtorTbl = dtb__708; f_Ec_ecCtorFamily = dtb__709; f_Ec_ecHasLinear = dtb__710; f_Ec_ecMetaSpans = dtb__711; f_Ec_ecUseSpans = dtb__712; f_Ec_ecWarnings = dtb__713; f_Ec_ecCounters = dtb__714; f_Ec_ecErrors = dtb__715 } -> dtb__695
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDataTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__716; f_Ec_ecSols = dtb__717; f_Ec_ecDefsRev = dtb__718; f_Ec_ecDatas = dtb__719; f_Ec_ecDataTbl = dtb__720; f_Ec_ecDepthOfMeta = dtb__721; f_Ec_ecGoals = dtb__722; f_Ec_ecInsts = dtb__723; f_Ec_ecClasses = dtb__724; f_Ec_ecConstraints = dtb__725; f_Ec_ecDefTbl = dtb__726; f_Ec_ecGlobalsTbl = dtb__727; f_Ec_ecSolTbl = dtb__728; f_Ec_ecDepthTbl = dtb__729; f_Ec_ecGlobalsComplete = dtb__730; f_Ec_ecClausesTbl = dtb__731; f_Ec_ecCtorTbl = dtb__732; f_Ec_ecCtorFamily = dtb__733; f_Ec_ecHasLinear = dtb__734; f_Ec_ecMetaSpans = dtb__735; f_Ec_ecUseSpans = dtb__736; f_Ec_ecWarnings = dtb__737; f_Ec_ecCounters = dtb__738; f_Ec_ecErrors = dtb__739 } -> dtb__720
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthOfMeta = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__740; f_Ec_ecSols = dtb__741; f_Ec_ecDefsRev = dtb__742; f_Ec_ecDatas = dtb__743; f_Ec_ecDataTbl = dtb__744; f_Ec_ecDepthOfMeta = dtb__745; f_Ec_ecGoals = dtb__746; f_Ec_ecInsts = dtb__747; f_Ec_ecClasses = dtb__748; f_Ec_ecConstraints = dtb__749; f_Ec_ecDefTbl = dtb__750; f_Ec_ecGlobalsTbl = dtb__751; f_Ec_ecSolTbl = dtb__752; f_Ec_ecDepthTbl = dtb__753; f_Ec_ecGlobalsComplete = dtb__754; f_Ec_ecClausesTbl = dtb__755; f_Ec_ecCtorTbl = dtb__756; f_Ec_ecCtorFamily = dtb__757; f_Ec_ecHasLinear = dtb__758; f_Ec_ecMetaSpans = dtb__759; f_Ec_ecUseSpans = dtb__760; f_Ec_ecWarnings = dtb__761; f_Ec_ecCounters = dtb__762; f_Ec_ecErrors = dtb__763 } -> dtb__745
  | _ -> failwith "DT: impossible branch"
))

# 333 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGoals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__764; f_Ec_ecSols = dtb__765; f_Ec_ecDefsRev = dtb__766; f_Ec_ecDatas = dtb__767; f_Ec_ecDataTbl = dtb__768; f_Ec_ecDepthOfMeta = dtb__769; f_Ec_ecGoals = dtb__770; f_Ec_ecInsts = dtb__771; f_Ec_ecClasses = dtb__772; f_Ec_ecConstraints = dtb__773; f_Ec_ecDefTbl = dtb__774; f_Ec_ecGlobalsTbl = dtb__775; f_Ec_ecSolTbl = dtb__776; f_Ec_ecDepthTbl = dtb__777; f_Ec_ecGlobalsComplete = dtb__778; f_Ec_ecClausesTbl = dtb__779; f_Ec_ecCtorTbl = dtb__780; f_Ec_ecCtorFamily = dtb__781; f_Ec_ecHasLinear = dtb__782; f_Ec_ecMetaSpans = dtb__783; f_Ec_ecUseSpans = dtb__784; f_Ec_ecWarnings = dtb__785; f_Ec_ecCounters = dtb__786; f_Ec_ecErrors = dtb__787 } -> dtb__770
  | _ -> failwith "DT: impossible branch"
))

# 431 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddGoal = (fun (ec : t_Ec) (g : t_DtGoal) -> { ec with f_Ec_ecGoals = ((B_dData_dList.v_append (v_ecGoals ec)) (B_dData_dList.C_List__x58__x58_ (g, B_dData_dList.C_List_Nil))) })

# 335 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInsts = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__788; f_Ec_ecSols = dtb__789; f_Ec_ecDefsRev = dtb__790; f_Ec_ecDatas = dtb__791; f_Ec_ecDataTbl = dtb__792; f_Ec_ecDepthOfMeta = dtb__793; f_Ec_ecGoals = dtb__794; f_Ec_ecInsts = dtb__795; f_Ec_ecClasses = dtb__796; f_Ec_ecConstraints = dtb__797; f_Ec_ecDefTbl = dtb__798; f_Ec_ecGlobalsTbl = dtb__799; f_Ec_ecSolTbl = dtb__800; f_Ec_ecDepthTbl = dtb__801; f_Ec_ecGlobalsComplete = dtb__802; f_Ec_ecClausesTbl = dtb__803; f_Ec_ecCtorTbl = dtb__804; f_Ec_ecCtorFamily = dtb__805; f_Ec_ecHasLinear = dtb__806; f_Ec_ecMetaSpans = dtb__807; f_Ec_ecUseSpans = dtb__808; f_Ec_ecWarnings = dtb__809; f_Ec_ecCounters = dtb__810; f_Ec_ecErrors = dtb__811 } -> dtb__795
  | _ -> failwith "DT: impossible branch"
))

# 446 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInstRaw = (fun (ec : t_Ec) (i : t_DtInst) -> { ec with f_Ec_ecInsts = ((v_instStorePush (v_ecInsts ec)) i) })

# 434 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInst = (fun (ec : t_Ec) (i : t_DtInst) -> (if ((v_hasInstKey (i).f_DtInst_dtInstKey) (v_ecInstList ec)) then ec else ((v_ecAddInstRaw ec) i)))

# 336 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClasses = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__812; f_Ec_ecSols = dtb__813; f_Ec_ecDefsRev = dtb__814; f_Ec_ecDatas = dtb__815; f_Ec_ecDataTbl = dtb__816; f_Ec_ecDepthOfMeta = dtb__817; f_Ec_ecGoals = dtb__818; f_Ec_ecInsts = dtb__819; f_Ec_ecClasses = dtb__820; f_Ec_ecConstraints = dtb__821; f_Ec_ecDefTbl = dtb__822; f_Ec_ecGlobalsTbl = dtb__823; f_Ec_ecSolTbl = dtb__824; f_Ec_ecDepthTbl = dtb__825; f_Ec_ecGlobalsComplete = dtb__826; f_Ec_ecClausesTbl = dtb__827; f_Ec_ecCtorTbl = dtb__828; f_Ec_ecCtorFamily = dtb__829; f_Ec_ecHasLinear = dtb__830; f_Ec_ecMetaSpans = dtb__831; f_Ec_ecUseSpans = dtb__832; f_Ec_ecWarnings = dtb__833; f_Ec_ecCounters = dtb__834; f_Ec_ecErrors = dtb__835 } -> dtb__820
  | _ -> failwith "DT: impossible branch"
))

# 449 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddClass = (fun (ec : t_Ec) (c : t_DtClass) -> { ec with f_Ec_ecClasses = ((B_dData_dList.v_append (v_ecClasses ec)) (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))) })

# 338 "Vuna/Compiler/Elab/Types.vuna"
let v_ecConstraints = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__836; f_Ec_ecSols = dtb__837; f_Ec_ecDefsRev = dtb__838; f_Ec_ecDatas = dtb__839; f_Ec_ecDataTbl = dtb__840; f_Ec_ecDepthOfMeta = dtb__841; f_Ec_ecGoals = dtb__842; f_Ec_ecInsts = dtb__843; f_Ec_ecClasses = dtb__844; f_Ec_ecConstraints = dtb__845; f_Ec_ecDefTbl = dtb__846; f_Ec_ecGlobalsTbl = dtb__847; f_Ec_ecSolTbl = dtb__848; f_Ec_ecDepthTbl = dtb__849; f_Ec_ecGlobalsComplete = dtb__850; f_Ec_ecClausesTbl = dtb__851; f_Ec_ecCtorTbl = dtb__852; f_Ec_ecCtorFamily = dtb__853; f_Ec_ecHasLinear = dtb__854; f_Ec_ecMetaSpans = dtb__855; f_Ec_ecUseSpans = dtb__856; f_Ec_ecWarnings = dtb__857; f_Ec_ecCounters = dtb__858; f_Ec_ecErrors = dtb__859 } -> dtb__845
  | _ -> failwith "DT: impossible branch"
))

# 459 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingList = (fun (ec : t_Ec) -> (v_pendingListOf (v_queueOf (v_ecConstraints ec))))

# 463 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingCount = (fun (ec : t_Ec) -> (v_pendingCountOf (v_queueOf (v_ecConstraints ec))))

# 467 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNextConstraintId = (fun (ec : t_Ec) -> (v_idAllocNext (v_idsOf (v_ecConstraints ec))))

# 471 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPopPending = (fun (ec : t_Ec) -> (let nd_uscrut1 = (v_pendingPop (v_queueOf (v_ecConstraints ec))) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__860) -> (match dtb__860 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__861; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__862 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__861; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_ecPutConstraints ec) ((v_setQueue (v_ecConstraints ec)) dtb__862)) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 478 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPushPending = (fun (ec : t_Ec) (c : t_Constraint) -> (let cs = (v_ecConstraints ec) in ((v_ecPutConstraints ec) ((v_setQueue cs) ((v_pendingPush c) (v_queueOf cs))))))

# 485 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPending = (fun (ec : t_Ec) (pending2 : t_Constraint B_dData_dList.t_List) -> ((v_ecPutConstraints ec) ((v_setQueue (v_ecConstraints ec)) (v_pendingReplace pending2))))

# 490 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddConstraint = (fun (ec : t_Ec) (kind : t_ConstraintKind) (meta : int) (dom : Core_dTerm.t_Value) (span : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (depth : int) -> ((v_ecPutConstraints ec) ((((((v_storeAddConstraint (v_ecConstraints ec)) kind) meta) dom) span) depth)))

# 496 "Vuna/Compiler/Elab/Types.vuna"
let v_ecTriedAt = (fun (ec : t_Ec) (cid : int) -> ((v_retryLast cid) (v_retryOf (v_ecConstraints ec))))

# 500 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRecordTried = (fun (ec : t_Ec) (cid : int) (epoch : int) -> (let cs = (v_ecConstraints ec) in ((v_ecPutConstraints ec) ((v_setRetry cs) (((v_retryRecord cid) epoch) (v_retryOf cs))))))

# 339 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__863; f_Ec_ecSols = dtb__864; f_Ec_ecDefsRev = dtb__865; f_Ec_ecDatas = dtb__866; f_Ec_ecDataTbl = dtb__867; f_Ec_ecDepthOfMeta = dtb__868; f_Ec_ecGoals = dtb__869; f_Ec_ecInsts = dtb__870; f_Ec_ecClasses = dtb__871; f_Ec_ecConstraints = dtb__872; f_Ec_ecDefTbl = dtb__873; f_Ec_ecGlobalsTbl = dtb__874; f_Ec_ecSolTbl = dtb__875; f_Ec_ecDepthTbl = dtb__876; f_Ec_ecGlobalsComplete = dtb__877; f_Ec_ecClausesTbl = dtb__878; f_Ec_ecCtorTbl = dtb__879; f_Ec_ecCtorFamily = dtb__880; f_Ec_ecHasLinear = dtb__881; f_Ec_ecMetaSpans = dtb__882; f_Ec_ecUseSpans = dtb__883; f_Ec_ecWarnings = dtb__884; f_Ec_ecCounters = dtb__885; f_Ec_ecErrors = dtb__886 } -> dtb__873
  | _ -> failwith "DT: impossible branch"
))

# 596 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddDef = (fun (ec : t_Ec) (d : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (let delta = (if ((v_memDataNameIn (B_dData_dTuple_dOps.v_firstOf d)) (v_ecDatas ec)) then (v_ecDefTbl ec) else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dTuple_dOps.v_firstOf d)) (B_dData_dTuple_dOps.v_secondOf d)) (v_ecDefTbl ec))) in { ec with f_Ec_ecDefsRev = (B_dData_dList.C_List__x58__x58_ (d, (v_ecDefsRev ec))); f_Ec_ecDefTbl = delta }))

# 606 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRemoveDefTbl = (fun (name : string) (ec : t_Ec) -> (let t = ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (v_ecDefTbl ec)) in { ec with f_Ec_ecDefTbl = t }))

# 340 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__887; f_Ec_ecSols = dtb__888; f_Ec_ecDefsRev = dtb__889; f_Ec_ecDatas = dtb__890; f_Ec_ecDataTbl = dtb__891; f_Ec_ecDepthOfMeta = dtb__892; f_Ec_ecGoals = dtb__893; f_Ec_ecInsts = dtb__894; f_Ec_ecClasses = dtb__895; f_Ec_ecConstraints = dtb__896; f_Ec_ecDefTbl = dtb__897; f_Ec_ecGlobalsTbl = dtb__898; f_Ec_ecSolTbl = dtb__899; f_Ec_ecDepthTbl = dtb__900; f_Ec_ecGlobalsComplete = dtb__901; f_Ec_ecClausesTbl = dtb__902; f_Ec_ecCtorTbl = dtb__903; f_Ec_ecCtorFamily = dtb__904; f_Ec_ecHasLinear = dtb__905; f_Ec_ecMetaSpans = dtb__906; f_Ec_ecUseSpans = dtb__907; f_Ec_ecWarnings = dtb__908; f_Ec_ecCounters = dtb__909; f_Ec_ecErrors = dtb__910 } -> dtb__898
  | _ -> failwith "DT: impossible branch"
))

# 341 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__911; f_Ec_ecSols = dtb__912; f_Ec_ecDefsRev = dtb__913; f_Ec_ecDatas = dtb__914; f_Ec_ecDataTbl = dtb__915; f_Ec_ecDepthOfMeta = dtb__916; f_Ec_ecGoals = dtb__917; f_Ec_ecInsts = dtb__918; f_Ec_ecClasses = dtb__919; f_Ec_ecConstraints = dtb__920; f_Ec_ecDefTbl = dtb__921; f_Ec_ecGlobalsTbl = dtb__922; f_Ec_ecSolTbl = dtb__923; f_Ec_ecDepthTbl = dtb__924; f_Ec_ecGlobalsComplete = dtb__925; f_Ec_ecClausesTbl = dtb__926; f_Ec_ecCtorTbl = dtb__927; f_Ec_ecCtorFamily = dtb__928; f_Ec_ecHasLinear = dtb__929; f_Ec_ecMetaSpans = dtb__930; f_Ec_ecUseSpans = dtb__931; f_Ec_ecWarnings = dtb__932; f_Ec_ecCounters = dtb__933; f_Ec_ecErrors = dtb__934 } -> dtb__923
  | _ -> failwith "DT: impossible branch"
))

# 542 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutSols = (fun (ec : t_Ec) (sols2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let delta = ((v_solsDelta (v_ecSols ec)) sols2) in (let soltbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) delta) (v_ecSolTbl ec)) in { ec with f_Ec_ecSols = sols2; f_Ec_ecSolTbl = soltbl2 })))

# 560 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsCountOf = (fun (ec : t_Ec) -> (B_dContainer_dHashMap.v_size (v_ecSolTbl ec)))

# 564 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPassMarker = (fun (ec : t_Ec) -> (let cs = (v_ecConstraints ec) in (let marker = { f_PassMarker_pmNext = (v_idAllocNext (v_idsOf cs)); f_PassMarker_pmSols = (v_ecSolsCountOf ec) } in ((v_ecPutConstraints ec) ((v_setPass cs) marker)))))

# 572 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDictPassIdle = (fun (ec : t_Ec) -> (let cs = (v_ecConstraints ec) in (((v_passIdle (v_passOf cs)) (v_idAllocNext (v_idsOf cs))) (v_ecSolsCountOf ec))))

# 342 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__935; f_Ec_ecSols = dtb__936; f_Ec_ecDefsRev = dtb__937; f_Ec_ecDatas = dtb__938; f_Ec_ecDataTbl = dtb__939; f_Ec_ecDepthOfMeta = dtb__940; f_Ec_ecGoals = dtb__941; f_Ec_ecInsts = dtb__942; f_Ec_ecClasses = dtb__943; f_Ec_ecConstraints = dtb__944; f_Ec_ecDefTbl = dtb__945; f_Ec_ecGlobalsTbl = dtb__946; f_Ec_ecSolTbl = dtb__947; f_Ec_ecDepthTbl = dtb__948; f_Ec_ecGlobalsComplete = dtb__949; f_Ec_ecClausesTbl = dtb__950; f_Ec_ecCtorTbl = dtb__951; f_Ec_ecCtorFamily = dtb__952; f_Ec_ecHasLinear = dtb__953; f_Ec_ecMetaSpans = dtb__954; f_Ec_ecUseSpans = dtb__955; f_Ec_ecWarnings = dtb__956; f_Ec_ecCounters = dtb__957; f_Ec_ecErrors = dtb__958 } -> dtb__948
  | _ -> failwith "DT: impossible branch"
))

# 539 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsP = (fun (ec : t_Ec) -> (((Core_dTerm.v_solsOf (v_ecSolTbl ec)) (v_ecSols ec)) (v_ecDepthTbl ec)))

# 551 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutDepths = (fun (ec : t_Ec) (ds : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let tbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) ds) (v_ecDepthTbl ec)) in (let depths = ((B_dData_dList.v_append ds) (v_ecDepthOfMeta ec)) in { ec with f_Ec_ecDepthTbl = tbl; f_Ec_ecDepthOfMeta = depths })))

# 867 "Vuna/Compiler/Elab/Types.vuna"
let v_newMeta = (fun (ctx : t_Ctx) (ec : t_Ec) -> (let n = (v_ecNext ec) in (let d = (v_ctxDepth ctx) in (let dptbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) n) d) (v_ecDepthTbl ec)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TMeta (n)); B_dData_dTuple.f_Tuple2_t2_u1 = { ec with f_Ec_ecNext = (n + 1); f_Ec_ecDepthOfMeta = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = d }, (v_ecDepthOfMeta ec))); f_Ec_ecDepthTbl = dptbl2 } }))))

# 876 "Vuna/Compiler/Elab/Types.vuna"
let v_forceVal = (fun (ec : t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (v_ecDefTbl ec)) (v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 343 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsComplete = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__959; f_Ec_ecSols = dtb__960; f_Ec_ecDefsRev = dtb__961; f_Ec_ecDatas = dtb__962; f_Ec_ecDataTbl = dtb__963; f_Ec_ecDepthOfMeta = dtb__964; f_Ec_ecGoals = dtb__965; f_Ec_ecInsts = dtb__966; f_Ec_ecClasses = dtb__967; f_Ec_ecConstraints = dtb__968; f_Ec_ecDefTbl = dtb__969; f_Ec_ecGlobalsTbl = dtb__970; f_Ec_ecSolTbl = dtb__971; f_Ec_ecDepthTbl = dtb__972; f_Ec_ecGlobalsComplete = dtb__973; f_Ec_ecClausesTbl = dtb__974; f_Ec_ecCtorTbl = dtb__975; f_Ec_ecCtorFamily = dtb__976; f_Ec_ecHasLinear = dtb__977; f_Ec_ecMetaSpans = dtb__978; f_Ec_ecUseSpans = dtb__979; f_Ec_ecWarnings = dtb__980; f_Ec_ecCounters = dtb__981; f_Ec_ecErrors = dtb__982 } -> dtb__973
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClausesTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__983; f_Ec_ecSols = dtb__984; f_Ec_ecDefsRev = dtb__985; f_Ec_ecDatas = dtb__986; f_Ec_ecDataTbl = dtb__987; f_Ec_ecDepthOfMeta = dtb__988; f_Ec_ecGoals = dtb__989; f_Ec_ecInsts = dtb__990; f_Ec_ecClasses = dtb__991; f_Ec_ecConstraints = dtb__992; f_Ec_ecDefTbl = dtb__993; f_Ec_ecGlobalsTbl = dtb__994; f_Ec_ecSolTbl = dtb__995; f_Ec_ecDepthTbl = dtb__996; f_Ec_ecGlobalsComplete = dtb__997; f_Ec_ecClausesTbl = dtb__998; f_Ec_ecCtorTbl = dtb__999; f_Ec_ecCtorFamily = dtb__1000; f_Ec_ecHasLinear = dtb__1001; f_Ec_ecMetaSpans = dtb__1002; f_Ec_ecUseSpans = dtb__1003; f_Ec_ecWarnings = dtb__1004; f_Ec_ecCounters = dtb__1005; f_Ec_ecErrors = dtb__1006 } -> dtb__998
  | _ -> failwith "DT: impossible branch"
))

# 346 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1007; f_Ec_ecSols = dtb__1008; f_Ec_ecDefsRev = dtb__1009; f_Ec_ecDatas = dtb__1010; f_Ec_ecDataTbl = dtb__1011; f_Ec_ecDepthOfMeta = dtb__1012; f_Ec_ecGoals = dtb__1013; f_Ec_ecInsts = dtb__1014; f_Ec_ecClasses = dtb__1015; f_Ec_ecConstraints = dtb__1016; f_Ec_ecDefTbl = dtb__1017; f_Ec_ecGlobalsTbl = dtb__1018; f_Ec_ecSolTbl = dtb__1019; f_Ec_ecDepthTbl = dtb__1020; f_Ec_ecGlobalsComplete = dtb__1021; f_Ec_ecClausesTbl = dtb__1022; f_Ec_ecCtorTbl = dtb__1023; f_Ec_ecCtorFamily = dtb__1024; f_Ec_ecHasLinear = dtb__1025; f_Ec_ecMetaSpans = dtb__1026; f_Ec_ecUseSpans = dtb__1027; f_Ec_ecWarnings = dtb__1028; f_Ec_ecCounters = dtb__1029; f_Ec_ecErrors = dtb__1030 } -> dtb__1023
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorFamily = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1031; f_Ec_ecSols = dtb__1032; f_Ec_ecDefsRev = dtb__1033; f_Ec_ecDatas = dtb__1034; f_Ec_ecDataTbl = dtb__1035; f_Ec_ecDepthOfMeta = dtb__1036; f_Ec_ecGoals = dtb__1037; f_Ec_ecInsts = dtb__1038; f_Ec_ecClasses = dtb__1039; f_Ec_ecConstraints = dtb__1040; f_Ec_ecDefTbl = dtb__1041; f_Ec_ecGlobalsTbl = dtb__1042; f_Ec_ecSolTbl = dtb__1043; f_Ec_ecDepthTbl = dtb__1044; f_Ec_ecGlobalsComplete = dtb__1045; f_Ec_ecClausesTbl = dtb__1046; f_Ec_ecCtorTbl = dtb__1047; f_Ec_ecCtorFamily = dtb__1048; f_Ec_ecHasLinear = dtb__1049; f_Ec_ecMetaSpans = dtb__1050; f_Ec_ecUseSpans = dtb__1051; f_Ec_ecWarnings = dtb__1052; f_Ec_ecCounters = dtb__1053; f_Ec_ecErrors = dtb__1054 } -> dtb__1048
  | _ -> failwith "DT: impossible branch"
))

# 351 "Vuna/Compiler/Elab/Types.vuna"
let v_ecHasLinear = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1055; f_Ec_ecSols = dtb__1056; f_Ec_ecDefsRev = dtb__1057; f_Ec_ecDatas = dtb__1058; f_Ec_ecDataTbl = dtb__1059; f_Ec_ecDepthOfMeta = dtb__1060; f_Ec_ecGoals = dtb__1061; f_Ec_ecInsts = dtb__1062; f_Ec_ecClasses = dtb__1063; f_Ec_ecConstraints = dtb__1064; f_Ec_ecDefTbl = dtb__1065; f_Ec_ecGlobalsTbl = dtb__1066; f_Ec_ecSolTbl = dtb__1067; f_Ec_ecDepthTbl = dtb__1068; f_Ec_ecGlobalsComplete = dtb__1069; f_Ec_ecClausesTbl = dtb__1070; f_Ec_ecCtorTbl = dtb__1071; f_Ec_ecCtorFamily = dtb__1072; f_Ec_ecHasLinear = dtb__1073; f_Ec_ecMetaSpans = dtb__1074; f_Ec_ecUseSpans = dtb__1075; f_Ec_ecWarnings = dtb__1076; f_Ec_ecCounters = dtb__1077; f_Ec_ecErrors = dtb__1078 } -> dtb__1073
  | _ -> failwith "DT: impossible branch"
))

# 658 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddData = (fun (ec : t_Ec) (d : t_DtData) -> (let ctortbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (v_dataCtorPairs d)) (v_ecCtorTbl ec)) in (let datatbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = d }, B_dData_dList.C_List_Nil))) (v_ecDataTbl ec)) in { ec with f_Ec_ecDatas = ((B_dData_dList.v_append (v_ecDatas ec)) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil))); f_Ec_ecDataTbl = datatbl2; f_Ec_ecCtorTbl = ctortbl2; f_Ec_ecCtorFamily = ((B_dData_dList.v_append (v_ecCtorFamily ec)) (B_dData_dList.C_List__x58__x58_ ((v_ctorFamilyEntryOf d), B_dData_dList.C_List_Nil))); f_Ec_ecHasLinear = (if (v_dtDataLinear d) then true else (v_ecHasLinear ec)) })))

# 353 "Vuna/Compiler/Elab/Types.vuna"
let v_ecMetaSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1079; f_Ec_ecSols = dtb__1080; f_Ec_ecDefsRev = dtb__1081; f_Ec_ecDatas = dtb__1082; f_Ec_ecDataTbl = dtb__1083; f_Ec_ecDepthOfMeta = dtb__1084; f_Ec_ecGoals = dtb__1085; f_Ec_ecInsts = dtb__1086; f_Ec_ecClasses = dtb__1087; f_Ec_ecConstraints = dtb__1088; f_Ec_ecDefTbl = dtb__1089; f_Ec_ecGlobalsTbl = dtb__1090; f_Ec_ecSolTbl = dtb__1091; f_Ec_ecDepthTbl = dtb__1092; f_Ec_ecGlobalsComplete = dtb__1093; f_Ec_ecClausesTbl = dtb__1094; f_Ec_ecCtorTbl = dtb__1095; f_Ec_ecCtorFamily = dtb__1096; f_Ec_ecHasLinear = dtb__1097; f_Ec_ecMetaSpans = dtb__1098; f_Ec_ecUseSpans = dtb__1099; f_Ec_ecWarnings = dtb__1100; f_Ec_ecCounters = dtb__1101; f_Ec_ecErrors = dtb__1102 } -> dtb__1098
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vuna/Compiler/Elab/Types.vuna"
let v_ecUseSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1103; f_Ec_ecSols = dtb__1104; f_Ec_ecDefsRev = dtb__1105; f_Ec_ecDatas = dtb__1106; f_Ec_ecDataTbl = dtb__1107; f_Ec_ecDepthOfMeta = dtb__1108; f_Ec_ecGoals = dtb__1109; f_Ec_ecInsts = dtb__1110; f_Ec_ecClasses = dtb__1111; f_Ec_ecConstraints = dtb__1112; f_Ec_ecDefTbl = dtb__1113; f_Ec_ecGlobalsTbl = dtb__1114; f_Ec_ecSolTbl = dtb__1115; f_Ec_ecDepthTbl = dtb__1116; f_Ec_ecGlobalsComplete = dtb__1117; f_Ec_ecClausesTbl = dtb__1118; f_Ec_ecCtorTbl = dtb__1119; f_Ec_ecCtorFamily = dtb__1120; f_Ec_ecHasLinear = dtb__1121; f_Ec_ecMetaSpans = dtb__1122; f_Ec_ecUseSpans = dtb__1123; f_Ec_ecWarnings = dtb__1124; f_Ec_ecCounters = dtb__1125; f_Ec_ecErrors = dtb__1126 } -> dtb__1123
  | _ -> failwith "DT: impossible branch"
))

# 356 "Vuna/Compiler/Elab/Types.vuna"
let v_ecWarnings = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1127; f_Ec_ecSols = dtb__1128; f_Ec_ecDefsRev = dtb__1129; f_Ec_ecDatas = dtb__1130; f_Ec_ecDataTbl = dtb__1131; f_Ec_ecDepthOfMeta = dtb__1132; f_Ec_ecGoals = dtb__1133; f_Ec_ecInsts = dtb__1134; f_Ec_ecClasses = dtb__1135; f_Ec_ecConstraints = dtb__1136; f_Ec_ecDefTbl = dtb__1137; f_Ec_ecGlobalsTbl = dtb__1138; f_Ec_ecSolTbl = dtb__1139; f_Ec_ecDepthTbl = dtb__1140; f_Ec_ecGlobalsComplete = dtb__1141; f_Ec_ecClausesTbl = dtb__1142; f_Ec_ecCtorTbl = dtb__1143; f_Ec_ecCtorFamily = dtb__1144; f_Ec_ecHasLinear = dtb__1145; f_Ec_ecMetaSpans = dtb__1146; f_Ec_ecUseSpans = dtb__1147; f_Ec_ecWarnings = dtb__1148; f_Ec_ecCounters = dtb__1149; f_Ec_ecErrors = dtb__1150 } -> dtb__1148
  | _ -> failwith "DT: impossible branch"
))

# 702 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddWarning = (fun (ec : t_Ec) (d : Base_dDiag.t_Diagnostic) -> ((v_ecPutWarnings ec) ((B_dData_dList.v_append (v_ecWarnings ec)) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil)))))

# 359 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCounters = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1151; f_Ec_ecSols = dtb__1152; f_Ec_ecDefsRev = dtb__1153; f_Ec_ecDatas = dtb__1154; f_Ec_ecDataTbl = dtb__1155; f_Ec_ecDepthOfMeta = dtb__1156; f_Ec_ecGoals = dtb__1157; f_Ec_ecInsts = dtb__1158; f_Ec_ecClasses = dtb__1159; f_Ec_ecConstraints = dtb__1160; f_Ec_ecDefTbl = dtb__1161; f_Ec_ecGlobalsTbl = dtb__1162; f_Ec_ecSolTbl = dtb__1163; f_Ec_ecDepthTbl = dtb__1164; f_Ec_ecGlobalsComplete = dtb__1165; f_Ec_ecClausesTbl = dtb__1166; f_Ec_ecCtorTbl = dtb__1167; f_Ec_ecCtorFamily = dtb__1168; f_Ec_ecHasLinear = dtb__1169; f_Ec_ecMetaSpans = dtb__1170; f_Ec_ecUseSpans = dtb__1171; f_Ec_ecWarnings = dtb__1172; f_Ec_ecCounters = dtb__1173; f_Ec_ecErrors = dtb__1174 } -> dtb__1173
  | _ -> failwith "DT: impossible branch"
))

# 706 "Vuna/Compiler/Elab/Types.vuna"
let v_ecBump = (fun (ec : t_Ec) (k : string) -> { ec with f_Ec_ecCounters = (B_dData_dList.C_List__x58__x58_ (k, (v_ecCounters ec))) })

# 361 "Vuna/Compiler/Elab/Types.vuna"
let v_ecErrors = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1175; f_Ec_ecSols = dtb__1176; f_Ec_ecDefsRev = dtb__1177; f_Ec_ecDatas = dtb__1178; f_Ec_ecDataTbl = dtb__1179; f_Ec_ecDepthOfMeta = dtb__1180; f_Ec_ecGoals = dtb__1181; f_Ec_ecInsts = dtb__1182; f_Ec_ecClasses = dtb__1183; f_Ec_ecConstraints = dtb__1184; f_Ec_ecDefTbl = dtb__1185; f_Ec_ecGlobalsTbl = dtb__1186; f_Ec_ecSolTbl = dtb__1187; f_Ec_ecDepthTbl = dtb__1188; f_Ec_ecGlobalsComplete = dtb__1189; f_Ec_ecClausesTbl = dtb__1190; f_Ec_ecCtorTbl = dtb__1191; f_Ec_ecCtorFamily = dtb__1192; f_Ec_ecHasLinear = dtb__1193; f_Ec_ecMetaSpans = dtb__1194; f_Ec_ecUseSpans = dtb__1195; f_Ec_ecWarnings = dtb__1196; f_Ec_ecCounters = dtb__1197; f_Ec_ecErrors = dtb__1198 } -> dtb__1198
  | _ -> failwith "DT: impossible branch"
))

# 710 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddError = (fun (ec : t_Ec) (d : Base_dDiag.t_Diagnostic) -> { ec with f_Ec_ecErrors = (B_dData_dList.C_List__x58__x58_ (d, (v_ecErrors ec))) })

# 727 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxItems = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1199; f_Ctx_ctxEnvF = dtb__1200; f_Ctx_ctxRefVals = dtb__1201; f_Ctx_ctxDepthF = dtb__1202; f_Ctx_ctxEnvRF = dtb__1203 } -> dtb__1199
  | _ -> failwith "DT: impossible branch"
))

# 728 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1204; f_Ctx_ctxEnvF = dtb__1205; f_Ctx_ctxRefVals = dtb__1206; f_Ctx_ctxDepthF = dtb__1207; f_Ctx_ctxEnvRF = dtb__1208 } -> dtb__1205
  | _ -> failwith "DT: impossible branch"
))

# 729 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefVals = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1209; f_Ctx_ctxEnvF = dtb__1210; f_Ctx_ctxRefVals = dtb__1211; f_Ctx_ctxDepthF = dtb__1212; f_Ctx_ctxEnvRF = dtb__1213 } -> dtb__1211
  | _ -> failwith "DT: impossible branch"
))

# 732 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepthF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1214; f_Ctx_ctxEnvF = dtb__1215; f_Ctx_ctxRefVals = dtb__1216; f_Ctx_ctxDepthF = dtb__1217; f_Ctx_ctxEnvRF = dtb__1218 } -> dtb__1217
  | _ -> failwith "DT: impossible branch"
))

# 734 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvRF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1219; f_Ctx_ctxEnvF = dtb__1220; f_Ctx_ctxRefVals = dtb__1221; f_Ctx_ctxDepthF = dtb__1222; f_Ctx_ctxEnvRF = dtb__1223 } -> dtb__1223
  | _ -> failwith "DT: impossible branch"
))

# 883 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDatas = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1224; f_DtProgram_dtProgDefs = dtb__1225; f_DtProgram_dtProgGoals = dtb__1226; f_DtProgram_dtProgSols = dtb__1227; f_DtProgram_dtProgGlobals = dtb__1228; f_DtProgram_dtProgInsts = dtb__1229; f_DtProgram_dtProgClasses = dtb__1230; f_DtProgram_dtProgNext = dtb__1231; f_DtProgram_dtProgDepths = dtb__1232; f_DtProgram_dtProgWarnings = dtb__1233 } -> dtb__1224
  | _ -> failwith "DT: impossible branch"
))

# 884 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDefs = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1234; f_DtProgram_dtProgDefs = dtb__1235; f_DtProgram_dtProgGoals = dtb__1236; f_DtProgram_dtProgSols = dtb__1237; f_DtProgram_dtProgGlobals = dtb__1238; f_DtProgram_dtProgInsts = dtb__1239; f_DtProgram_dtProgClasses = dtb__1240; f_DtProgram_dtProgNext = dtb__1241; f_DtProgram_dtProgDepths = dtb__1242; f_DtProgram_dtProgWarnings = dtb__1243 } -> dtb__1235
  | _ -> failwith "DT: impossible branch"
))

# 885 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGoals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1244; f_DtProgram_dtProgDefs = dtb__1245; f_DtProgram_dtProgGoals = dtb__1246; f_DtProgram_dtProgSols = dtb__1247; f_DtProgram_dtProgGlobals = dtb__1248; f_DtProgram_dtProgInsts = dtb__1249; f_DtProgram_dtProgClasses = dtb__1250; f_DtProgram_dtProgNext = dtb__1251; f_DtProgram_dtProgDepths = dtb__1252; f_DtProgram_dtProgWarnings = dtb__1253 } -> dtb__1246
  | _ -> failwith "DT: impossible branch"
))

# 886 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgSols = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1254; f_DtProgram_dtProgDefs = dtb__1255; f_DtProgram_dtProgGoals = dtb__1256; f_DtProgram_dtProgSols = dtb__1257; f_DtProgram_dtProgGlobals = dtb__1258; f_DtProgram_dtProgInsts = dtb__1259; f_DtProgram_dtProgClasses = dtb__1260; f_DtProgram_dtProgNext = dtb__1261; f_DtProgram_dtProgDepths = dtb__1262; f_DtProgram_dtProgWarnings = dtb__1263 } -> dtb__1257
  | _ -> failwith "DT: impossible branch"
))

# 887 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGlobals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1264; f_DtProgram_dtProgDefs = dtb__1265; f_DtProgram_dtProgGoals = dtb__1266; f_DtProgram_dtProgSols = dtb__1267; f_DtProgram_dtProgGlobals = dtb__1268; f_DtProgram_dtProgInsts = dtb__1269; f_DtProgram_dtProgClasses = dtb__1270; f_DtProgram_dtProgNext = dtb__1271; f_DtProgram_dtProgDepths = dtb__1272; f_DtProgram_dtProgWarnings = dtb__1273 } -> dtb__1268
  | _ -> failwith "DT: impossible branch"
))

# 888 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgInsts = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1274; f_DtProgram_dtProgDefs = dtb__1275; f_DtProgram_dtProgGoals = dtb__1276; f_DtProgram_dtProgSols = dtb__1277; f_DtProgram_dtProgGlobals = dtb__1278; f_DtProgram_dtProgInsts = dtb__1279; f_DtProgram_dtProgClasses = dtb__1280; f_DtProgram_dtProgNext = dtb__1281; f_DtProgram_dtProgDepths = dtb__1282; f_DtProgram_dtProgWarnings = dtb__1283 } -> dtb__1279
  | _ -> failwith "DT: impossible branch"
))

# 889 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgClasses = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1284; f_DtProgram_dtProgDefs = dtb__1285; f_DtProgram_dtProgGoals = dtb__1286; f_DtProgram_dtProgSols = dtb__1287; f_DtProgram_dtProgGlobals = dtb__1288; f_DtProgram_dtProgInsts = dtb__1289; f_DtProgram_dtProgClasses = dtb__1290; f_DtProgram_dtProgNext = dtb__1291; f_DtProgram_dtProgDepths = dtb__1292; f_DtProgram_dtProgWarnings = dtb__1293 } -> dtb__1290
  | _ -> failwith "DT: impossible branch"
))

# 890 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgNext = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1294; f_DtProgram_dtProgDefs = dtb__1295; f_DtProgram_dtProgGoals = dtb__1296; f_DtProgram_dtProgSols = dtb__1297; f_DtProgram_dtProgGlobals = dtb__1298; f_DtProgram_dtProgInsts = dtb__1299; f_DtProgram_dtProgClasses = dtb__1300; f_DtProgram_dtProgNext = dtb__1301; f_DtProgram_dtProgDepths = dtb__1302; f_DtProgram_dtProgWarnings = dtb__1303 } -> dtb__1301
  | _ -> failwith "DT: impossible branch"
))

# 891 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDepths = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1304; f_DtProgram_dtProgDefs = dtb__1305; f_DtProgram_dtProgGoals = dtb__1306; f_DtProgram_dtProgSols = dtb__1307; f_DtProgram_dtProgGlobals = dtb__1308; f_DtProgram_dtProgInsts = dtb__1309; f_DtProgram_dtProgClasses = dtb__1310; f_DtProgram_dtProgNext = dtb__1311; f_DtProgram_dtProgDepths = dtb__1312; f_DtProgram_dtProgWarnings = dtb__1313 } -> dtb__1312
  | _ -> failwith "DT: impossible branch"
))

# 893 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgWarnings = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1314; f_DtProgram_dtProgDefs = dtb__1315; f_DtProgram_dtProgGoals = dtb__1316; f_DtProgram_dtProgSols = dtb__1317; f_DtProgram_dtProgGlobals = dtb__1318; f_DtProgram_dtProgInsts = dtb__1319; f_DtProgram_dtProgClasses = dtb__1320; f_DtProgram_dtProgNext = dtb__1321; f_DtProgram_dtProgDepths = dtb__1322; f_DtProgram_dtProgWarnings = dtb__1323 } -> dtb__1323
  | _ -> failwith "DT: impossible branch"
))
