open Vuna_runtime
type t_DtDef = C_DtDef_DtDef of (string) * (Core_dTerm.t_Term) * (Core_dTerm.t_Term) * (Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) | C_DtDef_DtAxiom of (string) * (Core_dTerm.t_Term) * (Base_dLoc.t_Span B_dData_dMaybe.t_Maybe)
and t_DtCtor = { f_DtCtor_dtCtorName : string; f_DtCtor_dtCtorFamily : string; f_DtCtor_dtCtorTelescope : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List; f_DtCtor_dtCtorType : Core_dTerm.t_Term; f_DtCtor_dtCtorSpan : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe }
and t_DtFieldMeta = { f_DtFieldMeta_dtFieldName : string; f_DtFieldMeta_dtFieldIndex : int; f_DtFieldMeta_dtFieldType : Core_dTerm.t_Term }
and t_DtData = { f_DtData_dtDataName : string; f_DtData_dtDataParams : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List; f_DtData_dtDataCtors : t_DtCtor Core.t_List; f_DtData_dtDataKind : Core_dTerm.t_Term; f_DtData_dtDataViaClasses : string Core.t_List; f_DtData_dtDataLinear : bool; f_DtData_dtDataNewtype : bool; f_DtData_dtDataFields : t_DtFieldMeta Core.t_List; f_DtData_dtDataIsRecord : bool }
and t_DtGoal = { f_DtGoal_dtGoalMeta : int; f_DtGoal_dtGoalSpan : Base_dLoc.t_Span; f_DtGoal_dtGoalType : Core_dTerm.t_Value; f_DtGoal_dtGoalCtx : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List; f_DtGoal_dtGoalName : string }
and t_DtLocalBind = { f_DtLocalBind_dtLocalBindName : string; f_DtLocalBind_dtLocalBindSpan : Base_dLoc.t_Span; f_DtLocalBind_dtLocalBindType : Core_dTerm.t_Term; f_DtLocalBind_dtLocalBindCtx : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_DtSplit = C_DtSplit_DtSplitData of ((string, int) B_dData_dTuple.t_Tuple2 Core.t_List) | C_DtSplit_DtSplitRecord of (string Core.t_List)
and t_DtClass = { f_DtClass_dtClassName : string; f_DtClass_dtClassParams : string Core.t_List; f_DtClass_dtClassSupers : Core_dTerm.t_Term Core.t_List; f_DtClass_dtClassMethods : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List; f_DtClass_dtClassFieldTys : Core_dTerm.t_Term Core.t_List; f_DtClass_dtClassMethodSpans : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_DtInst = { f_DtInst_dtInstName : string; f_DtInst_dtInstSym : string; f_DtInst_dtInstKey : string; f_DtInst_dtInstTele : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List; f_DtInst_dtInstCtx : Core_dTerm.t_Term Core.t_List; f_DtInst_dtInstHead : Core_dTerm.t_Term; f_DtInst_dtInstSpan : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe }
and t_InstStore = { f_InstStore_instsList : t_DtInst Core.t_List; f_InstStore_instsByFamily : (string, t_DtInst Core.t_List) B_dContainer_dHashMap.t_HashMap }
and t_ConstraintKind = C_ConstraintKind_CkDict | C_ConstraintKind_CkRow
and t_Constraint = { f_Constraint_conId : int; f_Constraint_conKind : t_ConstraintKind; f_Constraint_conMeta : int; f_Constraint_conDom : Core_dTerm.t_Value; f_Constraint_conSpan : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe; f_Constraint_conDepth : int }
and t_PendQueue = { f_PendQueue_pqItems : t_Constraint B_dContainer_dQueue.t_Queue }
and t_IdAlloc = { f_IdAlloc_iaNext : int }
and t_RetryTbl = { f_RetryTbl_rtTried : (int, int) B_dContainer_dHashMap.t_HashMap }
and t_PassMarker = { f_PassMarker_pmNext : int; f_PassMarker_pmSols : int }
and t_ConstraintStore = { f_ConstraintStore_csPending : t_PendQueue; f_ConstraintStore_csIds : t_IdAlloc; f_ConstraintStore_csRetry : t_RetryTbl; f_ConstraintStore_csPass : t_PassMarker }
and t_Ec = { f_Ec_ecNext : int; f_Ec_ecSols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List; f_Ec_ecDefsRev : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List; f_Ec_ecDatas : t_DtData Core.t_List; f_Ec_ecDataTbl : (string, t_DtData) B_dContainer_dHashMap.t_HashMap; f_Ec_ecDepthRuns : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List; f_Ec_ecGoals : t_DtGoal Core.t_List; f_Ec_ecLocals : t_DtLocalBind Core.t_List; f_Ec_ecCollectLocals : bool; f_Ec_ecInsts : t_InstStore; f_Ec_ecClasses : t_DtClass Core.t_List; f_Ec_ecConstraints : t_ConstraintStore; f_Ec_ecDefTbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap; f_Ec_ecGlobalsTbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap; f_Ec_ecSolTbl : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap; f_Ec_ecGlobalsComplete : bool; f_Ec_ecClausesTbl : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap; f_Ec_ecCtorTbl : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap; f_Ec_ecCtorFamily : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List; f_Ec_ecHasLinear : bool; f_Ec_ecMetaSpans : (int, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List; f_Ec_ecUseSpans : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List; f_Ec_ecWarnings : Base_dDiagnostic.t_Diagnostic Core.t_List; f_Ec_ecCounters : string Core.t_List; f_Ec_ecErrors : Base_dDiagnostic.t_Diagnostic Core.t_List }
and t_Ctx = { f_Ctx_ctxItems : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List; f_Ctx_ctxEnvF : Core_dTerm.t_Value Core.t_List; f_Ctx_ctxRefVals : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List; f_Ctx_ctxDepthF : int; f_Ctx_ctxEnvRF : Core_dTerm.t_Value Core.t_List }
and t_CtxEnvView = C_CtxEnvView_CtxEnvDeclared | C_CtxEnvView_CtxEnvRefined
and t_DtProgram = { f_DtProgram_dtProgDatas : t_DtData Core.t_List; f_DtProgram_dtProgDefs : t_DtDef Core.t_List; f_DtProgram_dtProgGoals : t_DtGoal Core.t_List; f_DtProgram_dtProgSols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List; f_DtProgram_dtProgGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List; f_DtProgram_dtProgInsts : t_DtInst Core.t_List; f_DtProgram_dtProgClasses : t_DtClass Core.t_List; f_DtProgram_dtProgNext : int; f_DtProgram_dtProgDepths : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List; f_DtProgram_dtProgWarnings : Base_dDiagnostic.t_Diagnostic Core.t_List }

# 31 "Vunac/Elab/Types.vuna"
let v_dtDefName = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtAxiom (dtb__0, dtb__1, dtb__2) -> dtb__0
  | C_DtDef_DtDef (dtb__3, dtb__4, dtb__5, dtb__6) -> dtb__3
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vunac/Elab/Types.vuna"
let v_dtDefType = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtAxiom (dtb__7, dtb__8, dtb__9) -> dtb__8
  | C_DtDef_DtDef (dtb__10, dtb__11, dtb__12, dtb__13) -> dtb__11
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vunac/Elab/Types.vuna"
let v_dtDefBody = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtAxiom (dtb__14, dtb__15, dtb__16) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_DtDef_DtDef (dtb__17, dtb__18, dtb__19, dtb__20) -> (B_dData_dMaybe.C_Maybe_Just (dtb__19))
  | _ -> failwith "DT: impossible branch"
))

# 44 "Vunac/Elab/Types.vuna"
let v_dtDefHasBody = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtAxiom (dtb__21, dtb__22, dtb__23) -> false
  | C_DtDef_DtDef (dtb__24, dtb__25, dtb__26, dtb__27) -> true
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vunac/Elab/Types.vuna"
let v_dtDefSpan = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtAxiom (dtb__28, dtb__29, dtb__30) -> dtb__30
  | C_DtDef_DtDef (dtb__31, dtb__32, dtb__33, dtb__34) -> dtb__34
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vunac/Elab/Types.vuna"
let rec v_flattenTaggedApp = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TGlobal (dtb__35) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__35; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }))
  | Core_dTerm.C_Term_TApp (dtb__36, dtb__37, dtb__38, dtb__39) -> (let nd_uscrut5 = (v_flattenTaggedApp dtb__36) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__40) -> (match dtb__40 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__41; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__42 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__41; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__42) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__37; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__38 }, Core.C_List_Nil))) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 167 "Vunac/Elab/Types.vuna"
let v_instFamilyOf = (fun (i : t_DtInst) -> (let nd_uscrut1 = (v_flattenTaggedApp (i).f_DtInst_dtInstHead) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__43) -> (match dtb__43 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__44; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__45 } -> dtb__44
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 174 "Vunac/Elab/Types.vuna"
let v_instStoreEmpty = { f_InstStore_instsList = Core.C_List_Nil; f_InstStore_instsByFamily = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil) }

# 184 "Vunac/Elab/Types.vuna"
let v_instStorePush = (fun (store : t_InstStore) (i : t_DtInst) -> (let fam = (v_instFamilyOf i) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> dtb__46
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in { f_InstStore_instsList = ((B_dData_dList.v_append (store).f_InstStore_instsList) (Core.C_List__x58__x58_ (i, Core.C_List_Nil))); f_InstStore_instsByFamily = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) fam) ((B_dData_dList.v_append bucket) (Core.C_List__x58__x58_ (i, Core.C_List_Nil)))) (store).f_InstStore_instsByFamily) })))

# 179 "Vunac/Elab/Types.vuna"
let rec v_instStoreOf = (fun (mc0 : t_DtInst Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__47, dtb__48) -> ((v_instStorePush (v_instStoreOf dtb__48)) dtb__47)
  | Core.C_List_Nil -> v_instStoreEmpty
  | _ -> failwith "DT: impossible branch"
))

# 198 "Vunac/Elab/Types.vuna"
let v_instStoreFamily = (fun (store : t_InstStore) (fam : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__49) -> dtb__49
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 251 "Vunac/Elab/Types.vuna"
let v_pendingEmpty = { f_PendQueue_pqItems = B_dContainer_dQueue.v_empty }

# 254 "Vunac/Elab/Types.vuna"
let v_pendingPush = (fun (c : t_Constraint) (q : t_PendQueue) -> { f_PendQueue_pqItems = ((B_dContainer_dQueue.v_push c) (q).f_PendQueue_pqItems) })

# 257 "Vunac/Elab/Types.vuna"
let v_pendingPop = (fun (q : t_PendQueue) -> (let nd_uscrut1 = (B_dContainer_dQueue.v_pop (q).f_PendQueue_pqItems) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__50) -> (match dtb__50 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__51; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__52 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__51; B_dData_dTuple.f_Tuple2_t2_u1 = { f_PendQueue_pqItems = dtb__52 } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 263 "Vunac/Elab/Types.vuna"
let v_pendingReplace = (fun (items : t_Constraint Core.t_List) -> { f_PendQueue_pqItems = (B_dContainer_dQueue.v_fromList items) })

# 266 "Vunac/Elab/Types.vuna"
let v_pendingListOf = (fun (q : t_PendQueue) -> (B_dContainer_dQueue.v_toList (q).f_PendQueue_pqItems))

# 269 "Vunac/Elab/Types.vuna"
let v_pendingCountOf = (fun (q : t_PendQueue) -> (B_dContainer_dQueue.v_size (q).f_PendQueue_pqItems))

# 272 "Vunac/Elab/Types.vuna"
let v_idAllocNext = (fun (mc0 : t_IdAlloc) -> (match mc0 with
  | { f_IdAlloc_iaNext = dtb__53 } -> dtb__53
  | _ -> failwith "DT: impossible branch"
))

# 276 "Vunac/Elab/Types.vuna"
let v_idAllocTake = (fun (mc0 : t_IdAlloc) -> (match mc0 with
  | { f_IdAlloc_iaNext = dtb__54 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__54; B_dData_dTuple.f_Tuple2_t2_u1 = { f_IdAlloc_iaNext = (dtb__54 + 1) } }
  | _ -> failwith "DT: impossible branch"
))

# 279 "Vunac/Elab/Types.vuna"
let v_retryLast = (fun (mc0 : int) (mc1 : t_RetryTbl) -> (match mc1 with
  | { f_RetryTbl_rtTried = dtb__55 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) mc0) dtb__55)
  | _ -> failwith "DT: impossible branch"
))

# 282 "Vunac/Elab/Types.vuna"
let v_retryRecord = (fun (mc0 : int) (mc1 : int) (mc2 : t_RetryTbl) -> (match mc2 with
  | { f_RetryTbl_rtTried = dtb__56 } -> { f_RetryTbl_rtTried = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) mc0) mc1) dtb__56) }
  | _ -> failwith "DT: impossible branch"
))

# 286 "Vunac/Elab/Types.vuna"
let v_passMarkerInitial = { f_PassMarker_pmNext = (0 - 1); f_PassMarker_pmSols = (0 - 1) }

# 289 "Vunac/Elab/Types.vuna"
let v_passIdle = (fun (mc0 : t_PassMarker) (mc1 : int) (mc2 : int) -> (match mc0 with
  | { f_PassMarker_pmNext = dtb__57; f_PassMarker_pmSols = dtb__58 } -> (if (dtb__57 = mc1) then (dtb__58 = mc2) else false)
  | _ -> failwith "DT: impossible branch"
))

# 292 "Vunac/Elab/Types.vuna"
let v_queueOf = (fun (mc0 : t_ConstraintStore) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__59; f_ConstraintStore_csIds = dtb__60; f_ConstraintStore_csRetry = dtb__61; f_ConstraintStore_csPass = dtb__62 } -> dtb__59
  | _ -> failwith "DT: impossible branch"
))

# 295 "Vunac/Elab/Types.vuna"
let v_idsOf = (fun (mc0 : t_ConstraintStore) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__63; f_ConstraintStore_csIds = dtb__64; f_ConstraintStore_csRetry = dtb__65; f_ConstraintStore_csPass = dtb__66 } -> dtb__64
  | _ -> failwith "DT: impossible branch"
))

# 298 "Vunac/Elab/Types.vuna"
let v_retryOf = (fun (mc0 : t_ConstraintStore) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__67; f_ConstraintStore_csIds = dtb__68; f_ConstraintStore_csRetry = dtb__69; f_ConstraintStore_csPass = dtb__70 } -> dtb__69
  | _ -> failwith "DT: impossible branch"
))

# 301 "Vunac/Elab/Types.vuna"
let v_passOf = (fun (mc0 : t_ConstraintStore) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__71; f_ConstraintStore_csIds = dtb__72; f_ConstraintStore_csRetry = dtb__73; f_ConstraintStore_csPass = dtb__74 } -> dtb__74
  | _ -> failwith "DT: impossible branch"
))

# 304 "Vunac/Elab/Types.vuna"
let v_setQueue = (fun (mc0 : t_ConstraintStore) (mc1 : t_PendQueue) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__75; f_ConstraintStore_csIds = dtb__76; f_ConstraintStore_csRetry = dtb__77; f_ConstraintStore_csPass = dtb__78 } -> { f_ConstraintStore_csPending = mc1; f_ConstraintStore_csIds = dtb__76; f_ConstraintStore_csRetry = dtb__77; f_ConstraintStore_csPass = dtb__78 }
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vunac/Elab/Types.vuna"
let v_setRetry = (fun (mc0 : t_ConstraintStore) (mc1 : t_RetryTbl) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__79; f_ConstraintStore_csIds = dtb__80; f_ConstraintStore_csRetry = dtb__81; f_ConstraintStore_csPass = dtb__82 } -> { f_ConstraintStore_csPending = dtb__79; f_ConstraintStore_csIds = dtb__80; f_ConstraintStore_csRetry = mc1; f_ConstraintStore_csPass = dtb__82 }
  | _ -> failwith "DT: impossible branch"
))

# 310 "Vunac/Elab/Types.vuna"
let v_setPass = (fun (mc0 : t_ConstraintStore) (mc1 : t_PassMarker) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__83; f_ConstraintStore_csIds = dtb__84; f_ConstraintStore_csRetry = dtb__85; f_ConstraintStore_csPass = dtb__86 } -> { f_ConstraintStore_csPending = dtb__83; f_ConstraintStore_csIds = dtb__84; f_ConstraintStore_csRetry = dtb__85; f_ConstraintStore_csPass = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vunac/Elab/Types.vuna"
let v_storeAddConstraint = (fun (mc0 : t_ConstraintStore) (mc1 : t_ConstraintKind) (mc2 : int) (mc3 : Core_dTerm.t_Value) (mc4 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (mc5 : int) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__87; f_ConstraintStore_csIds = dtb__88; f_ConstraintStore_csRetry = dtb__89; f_ConstraintStore_csPass = dtb__90 } -> (match (v_idAllocTake dtb__88) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__91; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__92 } -> { f_ConstraintStore_csPending = ((v_pendingPush { f_Constraint_conId = dtb__91; f_Constraint_conKind = mc1; f_Constraint_conMeta = mc2; f_Constraint_conDom = mc3; f_Constraint_conSpan = mc4; f_Constraint_conDepth = mc5 }) dtb__87); f_ConstraintStore_csIds = dtb__92; f_ConstraintStore_csRetry = dtb__89; f_ConstraintStore_csPass = dtb__90 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vunac/Elab/Types.vuna"
let v_csEmpty = { f_ConstraintStore_csPending = v_pendingEmpty; f_ConstraintStore_csIds = { f_IdAlloc_iaNext = 0 }; f_ConstraintStore_csRetry = { f_RetryTbl_rtTried = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) Core.C_List_Nil) }; f_ConstraintStore_csPass = v_passMarkerInitial }

# 374 "Vunac/Elab/Types.vuna"
let v_ecPutNext = (fun (ec : t_Ec) (n : int) -> { ec with f_Ec_ecNext = n })

# 377 "Vunac/Elab/Types.vuna"
let v_ecPutClausesTbl = (fun (ec : t_Ec) (ctbl2 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecClausesTbl = ctbl2 })

# 381 "Vunac/Elab/Types.vuna"
let v_ecDefs = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__93; f_Ec_ecSols = dtb__94; f_Ec_ecDefsRev = dtb__95; f_Ec_ecDatas = dtb__96; f_Ec_ecDataTbl = dtb__97; f_Ec_ecDepthRuns = dtb__98; f_Ec_ecGoals = dtb__99; f_Ec_ecLocals = dtb__100; f_Ec_ecCollectLocals = dtb__101; f_Ec_ecInsts = dtb__102; f_Ec_ecClasses = dtb__103; f_Ec_ecConstraints = dtb__104; f_Ec_ecDefTbl = dtb__105; f_Ec_ecGlobalsTbl = dtb__106; f_Ec_ecSolTbl = dtb__107; f_Ec_ecGlobalsComplete = dtb__108; f_Ec_ecClausesTbl = dtb__109; f_Ec_ecCtorTbl = dtb__110; f_Ec_ecCtorFamily = dtb__111; f_Ec_ecHasLinear = dtb__112; f_Ec_ecMetaSpans = dtb__113; f_Ec_ecUseSpans = dtb__114; f_Ec_ecWarnings = dtb__115; f_Ec_ecCounters = dtb__116; f_Ec_ecErrors = dtb__117 } -> (B_dData_dList.v_reverse dtb__95)
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vunac/Elab/Types.vuna"
let v_ecPutGlobalsTbl = (fun (ec : t_Ec) (gtbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecGlobalsTbl = gtbl2 })

# 395 "Vunac/Elab/Types.vuna"
let v_ecSetGlobalsComplete = (fun (ec : t_Ec) (g : bool) -> { ec with f_Ec_ecGlobalsComplete = g })

# 401 "Vunac/Elab/Types.vuna"
let v_ecInstList = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__118; f_Ec_ecSols = dtb__119; f_Ec_ecDefsRev = dtb__120; f_Ec_ecDatas = dtb__121; f_Ec_ecDataTbl = dtb__122; f_Ec_ecDepthRuns = dtb__123; f_Ec_ecGoals = dtb__124; f_Ec_ecLocals = dtb__125; f_Ec_ecCollectLocals = dtb__126; f_Ec_ecInsts = dtb__127; f_Ec_ecClasses = dtb__128; f_Ec_ecConstraints = dtb__129; f_Ec_ecDefTbl = dtb__130; f_Ec_ecGlobalsTbl = dtb__131; f_Ec_ecSolTbl = dtb__132; f_Ec_ecGlobalsComplete = dtb__133; f_Ec_ecClausesTbl = dtb__134; f_Ec_ecCtorTbl = dtb__135; f_Ec_ecCtorFamily = dtb__136; f_Ec_ecHasLinear = dtb__137; f_Ec_ecMetaSpans = dtb__138; f_Ec_ecUseSpans = dtb__139; f_Ec_ecWarnings = dtb__140; f_Ec_ecCounters = dtb__141; f_Ec_ecErrors = dtb__142 } -> (dtb__127).f_InstStore_instsList
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vunac/Elab/Types.vuna"
let v_ecInstsFamily = (fun (mc0 : t_Ec) (mc1 : string) -> (match mc0 with
  | { f_Ec_ecNext = dtb__143; f_Ec_ecSols = dtb__144; f_Ec_ecDefsRev = dtb__145; f_Ec_ecDatas = dtb__146; f_Ec_ecDataTbl = dtb__147; f_Ec_ecDepthRuns = dtb__148; f_Ec_ecGoals = dtb__149; f_Ec_ecLocals = dtb__150; f_Ec_ecCollectLocals = dtb__151; f_Ec_ecInsts = dtb__152; f_Ec_ecClasses = dtb__153; f_Ec_ecConstraints = dtb__154; f_Ec_ecDefTbl = dtb__155; f_Ec_ecGlobalsTbl = dtb__156; f_Ec_ecSolTbl = dtb__157; f_Ec_ecGlobalsComplete = dtb__158; f_Ec_ecClausesTbl = dtb__159; f_Ec_ecCtorTbl = dtb__160; f_Ec_ecCtorFamily = dtb__161; f_Ec_ecHasLinear = dtb__162; f_Ec_ecMetaSpans = dtb__163; f_Ec_ecUseSpans = dtb__164; f_Ec_ecWarnings = dtb__165; f_Ec_ecCounters = dtb__166; f_Ec_ecErrors = dtb__167 } -> ((v_instStoreFamily dtb__152) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vunac/Elab/Types.vuna"
let rec v_bucketCount = (fun (mc0 : (string, t_DtInst Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__168, dtb__169) -> ((B_dData_dList.v_length (B_dData_dTuple_dOps.v_secondOf dtb__168)) + (v_bucketCount dtb__169))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 435 "Vunac/Elab/Types.vuna"
let rec v_instNamesEq = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__170, dtb__171) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__172, dtb__173) -> (if (dtb__170 = dtb__172) then ((v_instNamesEq dtb__171) dtb__173) else false)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__174, dtb__175) -> false
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 447 "Vunac/Elab/Types.vuna"
let rec v_hasInstKey = (fun (mc0 : string) (mc1 : t_DtInst Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__176, dtb__177) -> (if ((dtb__176).f_DtInst_dtInstKey = mc0) then true else ((v_hasInstKey mc0) dtb__177))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 452 "Vunac/Elab/Types.vuna"
let rec v_hasInstSym = (fun (mc0 : string) (mc1 : t_DtInst Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__178, dtb__179) -> (if ((dtb__178).f_DtInst_dtInstSym = mc0) then true else ((v_hasInstSym mc0) dtb__179))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 465 "Vunac/Elab/Types.vuna"
let v_ecPutConstraints = (fun (ec : t_Ec) (cons2 : t_ConstraintStore) -> { ec with f_Ec_ecConstraints = cons2 })

# 516 "Vunac/Elab/Types.vuna"
let v_ecEmpty = { f_Ec_ecNext = 0; f_Ec_ecSols = Core.C_List_Nil; f_Ec_ecDefsRev = Core.C_List_Nil; f_Ec_ecDatas = Core.C_List_Nil; f_Ec_ecDataTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil); f_Ec_ecDepthRuns = Core.C_List_Nil; f_Ec_ecGoals = Core.C_List_Nil; f_Ec_ecLocals = Core.C_List_Nil; f_Ec_ecCollectLocals = false; f_Ec_ecInsts = v_instStoreEmpty; f_Ec_ecClasses = Core.C_List_Nil; f_Ec_ecConstraints = v_csEmpty; f_Ec_ecDefTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil); f_Ec_ecGlobalsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil); f_Ec_ecSolTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) Core.C_List_Nil); f_Ec_ecGlobalsComplete = false; f_Ec_ecClausesTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil); f_Ec_ecCtorTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil); f_Ec_ecCtorFamily = Core.C_List_Nil; f_Ec_ecHasLinear = false; f_Ec_ecMetaSpans = Core.C_List_Nil; f_Ec_ecUseSpans = Core.C_List_Nil; f_Ec_ecWarnings = Core.C_List_Nil; f_Ec_ecCounters = Core.C_List_Nil; f_Ec_ecErrors = Core.C_List_Nil }

# 546 "Vunac/Elab/Types.vuna"
let v_ecSetCollectLocals = (fun (ec : t_Ec) (on : bool) -> { ec with f_Ec_ecCollectLocals = on })

# 584 "Vunac/Elab/Types.vuna"
let v_ecPutDepths = (fun (ec : t_Ec) (ds : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> { ec with f_Ec_ecDepthRuns = ds })

# 612 "Vunac/Elab/Types.vuna"
let[@tail_mod_cons] rec v_prefixUntilId = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__180, dtb__181) -> (match dtb__180 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__182; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__183 } -> (if (dtb__182 = mc0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__182; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__183 }, ((v_prefixUntilId mc0) dtb__181))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 608 "Vunac/Elab/Types.vuna"
let v_solsDelta = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__184, dtb__185) -> (match dtb__184 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__186; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__187 } -> ((v_prefixUntilId dtb__186) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 642 "Vunac/Elab/Types.vuna"
let rec v_explicitPiArity = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__188, dtb__189, dtb__190, dtb__191, dtb__192) -> (if dtb__189 then (v_explicitPiArity dtb__192) else (1 + (v_explicitPiArity dtb__192)))
  | _ -> 0
))

# 662 "Vunac/Elab/Types.vuna"
let rec v_anyNonVarArg = (fun (mc0 : Core_dTerm.t_Term Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__193, dtb__194) -> (match dtb__193 with
  | Core_dTerm.C_Term_TVar (dtb__195, dtb__196, dtb__197) -> (v_anyNonVarArg dtb__194)
  | _ -> true
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 708 "Vunac/Elab/Types.vuna"
let v_ecPutCtorTbl = (fun (ec : t_Ec) (ctortbl2 : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecCtorTbl = ctortbl2 })

# 717 "Vunac/Elab/Types.vuna"
let v_ecPutMetaSpans = (fun (ec : t_Ec) (mspans2 : (int, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> { ec with f_Ec_ecMetaSpans = mspans2 })

# 721 "Vunac/Elab/Types.vuna"
let v_ecPutUseSpans = (fun (ec : t_Ec) (uspans2 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> { ec with f_Ec_ecUseSpans = uspans2 })

# 727 "Vunac/Elab/Types.vuna"
let v_ecPutWarnings = (fun (ec : t_Ec) (warnings2 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> { ec with f_Ec_ecWarnings = warnings2 })

# 766 "Vunac/Elab/Types.vuna"
let v_ctxDepth = (fun (ctx : t_Ctx) -> (ctx).f_Ctx_ctxDepthF)

# 769 "Vunac/Elab/Types.vuna"
let v_ctxBind = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__198; f_Ctx_ctxEnvF = dtb__199; f_Ctx_ctxRefVals = dtb__200; f_Ctx_ctxDepthF = dtb__201; f_Ctx_ctxEnvRF = dtb__202 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__201, Core.C_List_Nil)))) in { f_Ctx_ctxItems = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__198)); f_Ctx_ctxEnvF = (Core.C_List__x58__x58_ (v, dtb__199)); f_Ctx_ctxRefVals = dtb__200; f_Ctx_ctxDepthF = (dtb__201 + 1); f_Ctx_ctxEnvRF = (Core.C_List__x58__x58_ (v, dtb__202)) })
  | _ -> failwith "DT: impossible branch"
))

# 776 "Vunac/Elab/Types.vuna"
let v_ctxBindValue = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__203; f_Ctx_ctxEnvF = dtb__204; f_Ctx_ctxRefVals = dtb__205; f_Ctx_ctxDepthF = dtb__206; f_Ctx_ctxEnvRF = dtb__207 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__206, Core.C_List_Nil)))) in { f_Ctx_ctxItems = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = ((Core_dEval.v_quote dtb__206) mc1) }, dtb__203)); f_Ctx_ctxEnvF = (Core.C_List__x58__x58_ (v, dtb__204)); f_Ctx_ctxRefVals = dtb__205; f_Ctx_ctxDepthF = (dtb__206 + 1); f_Ctx_ctxEnvRF = (Core.C_List__x58__x58_ (v, dtb__207)) })
  | _ -> failwith "DT: impossible branch"
))

# 789 "Vunac/Elab/Types.vuna"
let rec v_ctxLookupAt = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__208, dtb__209) -> (match dtb__208 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__210; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__211 } -> (if (dtb__210 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__211 })) else (((v_ctxLookupAt mc0) dtb__209) (mc2 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 794 "Vunac/Elab/Types.vuna"
let v_ctxLookup = (fun (name : string) (ctx : t_Ctx) -> (((v_ctxLookupAt name) (ctx).f_Ctx_ctxItems) 0))

# 803 "Vunac/Elab/Types.vuna"
let[@tail_mod_cons] rec v_ctxEnvAt = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__212, dtb__213) -> (match dtb__212 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__214; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__215 } -> (Core.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__214, ((mc2 - mc1) - 1), Core.C_List_Nil)))), (((v_ctxEnvAt dtb__213) (mc1 + 1)) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 819 "Vunac/Elab/Types.vuna"
let v_ctxEnv = (fun (mc0 : t_CtxEnvView) (mc1 : t_Ctx) -> (match mc0 with
  | C_CtxEnvView_CtxEnvRefined -> (mc1).f_Ctx_ctxEnvRF
  | C_CtxEnvView_CtxEnvDeclared -> (match mc1 with
  | { f_Ctx_ctxItems = dtb__216; f_Ctx_ctxEnvF = dtb__217; f_Ctx_ctxRefVals = dtb__218; f_Ctx_ctxDepthF = dtb__219; f_Ctx_ctxEnvRF = dtb__220 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 877 "Vunac/Elab/Types.vuna"
let rec v_refineLookup = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__221, dtb__222) -> (match dtb__221 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__223; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__224 } -> (if (dtb__223 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__224)) else ((v_refineLookup mc0) dtb__222))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 826 "Vunac/Elab/Types.vuna"
let rec v_refineValue = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) -> (match mc0 with
  | Core.C_List_Nil -> mc2
  | _ -> (if (mc1 <= 0) then mc2 else (match mc2 with
  | Core_dTerm.C_Value_VNeutral (dtb__225) -> (match dtb__225 with
  | Core_dTerm.C_Neutral_NVar (dtb__226, dtb__227, dtb__228) -> (let sp2 = ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__228) in (match ((v_refineLookup dtb__227) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__229) -> ((Core_dEval.v_applySpine (((v_refineValue mc0) (mc1 - 1)) dtb__229)) sp2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__226, dtb__227, sp2))))
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Neutral_NGlobal (dtb__230, dtb__231) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__230, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__231)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__232, dtb__233) -> (Core_dTerm.C_Value_VCon (dtb__232, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__233)))
  | Core_dTerm.C_Value_VApp (dtb__234, dtb__235) -> (Core_dTerm.C_Value_VApp ((((v_refineValue mc0) (mc1 - 1)) dtb__234), (((v_refineValue mc0) (mc1 - 1)) dtb__235)))
  | Core_dTerm.C_Value_VCase (dtb__236, dtb__237) -> (Core_dTerm.C_Value_VCase ((((v_refineValue mc0) (mc1 - 1)) dtb__236), ((B_dData_dList.v_map ((v_refineAlt mc0) (mc1 - 1))) dtb__237)))
  | Core_dTerm.C_Value_VProj (dtb__238, dtb__239, dtb__240, dtb__241, dtb__242) -> (((((((v_refineProj mc0) (mc1 - 1)) (((v_refineValue mc0) (mc1 - 1)) dtb__238)) dtb__239) dtb__240) dtb__241) dtb__242)
  | Core_dTerm.C_Value_VIf (dtb__243, dtb__244, dtb__245) -> (Core_dTerm.C_Value_VIf ((((v_refineValue mc0) (mc1 - 1)) dtb__243), (((v_refineClo mc0) (mc1 - 1)) dtb__244), (((v_refineClo mc0) (mc1 - 1)) dtb__245)))
  | Core_dTerm.C_Value_VMeta (dtb__246, dtb__247) -> (Core_dTerm.C_Value_VMeta (dtb__246, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__247)))
  | Core_dTerm.C_Value_VType (dtb__248) -> mc2
  | Core_dTerm.C_Value_VPi (dtb__249, dtb__250, dtb__251, dtb__252, dtb__253) -> mc2
  | Core_dTerm.C_Value_VLam (dtb__254, dtb__255, dtb__256) -> mc2
  | Core_dTerm.C_Value_VInt (dtb__257) -> mc2
  | Core_dTerm.C_Value_VNat (dtb__258) -> mc2
  | Core_dTerm.C_Value_VStr (dtb__259) -> mc2
  | Core_dTerm.C_Value_VBool (dtb__260) -> mc2
  | Core_dTerm.C_Value_VFloat (dtb__261) -> mc2
  | _ -> failwith "DT: impossible branch"
))
))
# 859 "Vunac/Elab/Types.vuna"
and v_refineAlt = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) (mc2 : Core_dTerm.t_VCaseAlt) -> (match mc2 with
  | { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__262; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__263; Core_dTerm.f_VCaseAlt_vCaseAltClosure = dtb__264 } -> (match dtb__264 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__265; Core_dTerm.f_Closure_closureBody = dtb__266 } -> { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__262; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__263; Core_dTerm.f_VCaseAlt_vCaseAltClosure = { Core_dTerm.f_Closure_closureEnv = ((B_dData_dList.v_map ((v_refineValue mc0) mc1)) dtb__265); Core_dTerm.f_Closure_closureBody = dtb__266 } }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 864 "Vunac/Elab/Types.vuna"
and v_refineClo = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Closure) -> (match mc2 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__267; Core_dTerm.f_Closure_closureBody = dtb__268 } -> { Core_dTerm.f_Closure_closureEnv = ((B_dData_dList.v_map ((v_refineValue mc0) mc1)) dtb__267); Core_dTerm.f_Closure_closureBody = dtb__268 }
  | _ -> failwith "DT: impossible branch"
))
# 870 "Vunac/Elab/Types.vuna"
and v_refineProj = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : string) (mc4 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) (mc5 : int) (mc6 : int) -> (match mc2 with
  | Core_dTerm.C_Value_VCon (dtb__269, dtb__270) -> (match ((Core_dEval.v_argAt mc5) dtb__270) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__271) -> (((v_refineValue mc0) mc1) dtb__271)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj ((Core_dTerm.C_Value_VCon (dtb__269, dtb__270)), mc3, mc4, mc5, mc6))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (mc2, mc3, mc4, mc5, mc6))
))

# 798 "Vunac/Elab/Types.vuna"
let v_refinedEnv = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Core_dTerm.t_Value Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> mc1
  | _ -> ((B_dData_dList.v_map ((v_refineValue mc0) Core_dTerm.v_defaultFuel)) mc1)
))

# 783 "Vunac/Elab/Types.vuna"
let v_ctxRefine = (fun (mc0 : t_Ctx) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | { f_Ctx_ctxItems = dtb__272; f_Ctx_ctxEnvF = dtb__273; f_Ctx_ctxRefVals = dtb__274; f_Ctx_ctxDepthF = dtb__275; f_Ctx_ctxEnvRF = dtb__276 } -> (let refs2 = ((B_dData_dList.v_append dtb__274) mc1) in { f_Ctx_ctxItems = dtb__272; f_Ctx_ctxEnvF = dtb__273; f_Ctx_ctxRefVals = refs2; f_Ctx_ctxDepthF = dtb__275; f_Ctx_ctxEnvRF = ((v_refinedEnv refs2) dtb__273) })
  | _ -> failwith "DT: impossible branch"
))

# 882 "Vunac/Elab/Types.vuna"
let v_evalCtx = (fun (ctx : t_Ctx) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval ((v_ctxEnv C_CtxEnvView_CtxEnvRefined) ctx)) ty))

# 887 "Vunac/Elab/Types.vuna"
let v_varTypeValue = (fun (ctx : t_Ctx) (idx : int) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval ((v_ctxEnv C_CtxEnvView_CtxEnvRefined) ctx)) (((Core_dTerm.v_shift 0) (idx + 1)) ty)))

# 890 "Vunac/Elab/Types.vuna"
let v_emptyCtx = { f_Ctx_ctxItems = Core.C_List_Nil; f_Ctx_ctxEnvF = Core.C_List_Nil; f_Ctx_ctxRefVals = Core.C_List_Nil; f_Ctx_ctxDepthF = 0; f_Ctx_ctxEnvRF = Core.C_List_Nil }

# 896 "Vunac/Elab/Types.vuna"
let v_errAt = (fun (sp : Base_dLoc.t_Span) (msg : string) -> ((Base_dDiagnostic.v_rawAt sp) msg))

# 935 "Vunac/Elab/Types.vuna"
let v_solsToTbl = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) sols) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) Core.C_List_Nil)))

# 938 "Vunac/Elab/Types.vuna"
let v_ecPutDefTbl = (fun (ec : t_Ec) (deftbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecDefTbl = deftbl2 })

# 55 "Vunac/Elab/Types.vuna"
let v_dtCtorName = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__277; f_DtCtor_dtCtorFamily = dtb__278; f_DtCtor_dtCtorTelescope = dtb__279; f_DtCtor_dtCtorType = dtb__280; f_DtCtor_dtCtorSpan = dtb__281 } -> dtb__277
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vunac/Elab/Types.vuna"
let v_dtCtorFamily = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__282; f_DtCtor_dtCtorFamily = dtb__283; f_DtCtor_dtCtorTelescope = dtb__284; f_DtCtor_dtCtorType = dtb__285; f_DtCtor_dtCtorSpan = dtb__286 } -> dtb__283
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vunac/Elab/Types.vuna"
let v_dtCtorTelescope = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__287; f_DtCtor_dtCtorFamily = dtb__288; f_DtCtor_dtCtorTelescope = dtb__289; f_DtCtor_dtCtorType = dtb__290; f_DtCtor_dtCtorSpan = dtb__291 } -> dtb__289
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vunac/Elab/Types.vuna"
let v_dtCtorType = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__292; f_DtCtor_dtCtorFamily = dtb__293; f_DtCtor_dtCtorTelescope = dtb__294; f_DtCtor_dtCtorType = dtb__295; f_DtCtor_dtCtorSpan = dtb__296 } -> dtb__295
  | _ -> failwith "DT: impossible branch"
))

# 657 "Vunac/Elab/Types.vuna"
let v_ctorResultIndexed = (fun (c : t_DtCtor) -> (match (Core_dTerm.v_resultSpine (v_dtCtorType c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__297; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__298 } -> (v_anyNonVarArg dtb__298)
  | _ -> failwith "DT: impossible branch"
))

# 653 "Vunac/Elab/Types.vuna"
let rec v_anyCtorIndexed = (fun (mc0 : t_DtCtor Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__299, dtb__300) -> (if (v_ctorResultIndexed dtb__299) then true else (v_anyCtorIndexed dtb__300))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vunac/Elab/Types.vuna"
let v_dtCtorSpan = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__301; f_DtCtor_dtCtorFamily = dtb__302; f_DtCtor_dtCtorTelescope = dtb__303; f_DtCtor_dtCtorType = dtb__304; f_DtCtor_dtCtorSpan = dtb__305 } -> dtb__305
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vunac/Elab/Types.vuna"
let v_dtFieldName = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__306; f_DtFieldMeta_dtFieldIndex = dtb__307; f_DtFieldMeta_dtFieldType = dtb__308 } -> dtb__306
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vunac/Elab/Types.vuna"
let v_dtFieldIndex = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__309; f_DtFieldMeta_dtFieldIndex = dtb__310; f_DtFieldMeta_dtFieldType = dtb__311 } -> dtb__310
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vunac/Elab/Types.vuna"
let v_dtFieldType = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__312; f_DtFieldMeta_dtFieldIndex = dtb__313; f_DtFieldMeta_dtFieldType = dtb__314 } -> dtb__314
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vunac/Elab/Types.vuna"
let v_dtDataName = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__315; f_DtData_dtDataParams = dtb__316; f_DtData_dtDataCtors = dtb__317; f_DtData_dtDataKind = dtb__318; f_DtData_dtDataViaClasses = dtb__319; f_DtData_dtDataLinear = dtb__320; f_DtData_dtDataNewtype = dtb__321; f_DtData_dtDataFields = dtb__322; f_DtData_dtDataIsRecord = dtb__323 } -> dtb__315
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vunac/Elab/Types.vuna"
let rec v_memDataNameIn = (fun (mc0 : string) (mc1 : t_DtData Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__324, dtb__325) -> (if ((v_dtDataName dtb__324) = mc0) then true else ((v_memDataNameIn mc0) dtb__325))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 680 "Vunac/Elab/Types.vuna"
let v_dataPairOf = (fun (d : t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })

# 684 "Vunac/Elab/Types.vuna"
let v_dataTblOfDatas = (fun (datas : t_DtData Core.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map v_dataPairOf) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 73 "Vunac/Elab/Types.vuna"
let v_dtDataParams = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__326; f_DtData_dtDataParams = dtb__327; f_DtData_dtDataCtors = dtb__328; f_DtData_dtDataKind = dtb__329; f_DtData_dtDataViaClasses = dtb__330; f_DtData_dtDataLinear = dtb__331; f_DtData_dtDataNewtype = dtb__332; f_DtData_dtDataFields = dtb__333; f_DtData_dtDataIsRecord = dtb__334 } -> dtb__327
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vunac/Elab/Types.vuna"
let v_dtDataCtors = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__335; f_DtData_dtDataParams = dtb__336; f_DtData_dtDataCtors = dtb__337; f_DtData_dtDataKind = dtb__338; f_DtData_dtDataViaClasses = dtb__339; f_DtData_dtDataLinear = dtb__340; f_DtData_dtDataNewtype = dtb__341; f_DtData_dtDataFields = dtb__342; f_DtData_dtDataIsRecord = dtb__343 } -> dtb__337
  | _ -> failwith "DT: impossible branch"
))

# 650 "Vunac/Elab/Types.vuna"
let v_familyIndexed = (fun (d : t_DtData) -> (v_anyCtorIndexed (v_dtDataCtors d)))

# 670 "Vunac/Elab/Types.vuna"
let v_ctorFamilyEntryOf = (fun (d : t_DtData) -> { B_dData_dTuple.f_Tuple3_t3_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple3_t3_u1 = (if (v_familyIndexed d) then false else true); B_dData_dTuple.f_Tuple3_t3_u2 = ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = (v_explicitPiArity (v_dtCtorType c)) })) (v_dtDataCtors d)) })

# 677 "Vunac/Elab/Types.vuna"
let v_ctorFamilyOfDatas = (fun (datas : t_DtData Core.t_List) -> ((B_dData_dList.v_map v_ctorFamilyEntryOf) datas))

# 704 "Vunac/Elab/Types.vuna"
let v_dataCtorPairs = (fun (d : t_DtData) -> ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = c })) (v_dtDataCtors d)))

# 701 "Vunac/Elab/Types.vuna"
let v_ctorTblOfDatas = (fun (datas : t_DtData Core.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_concatMap v_dataCtorPairs) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 75 "Vunac/Elab/Types.vuna"
let v_dtDataKind = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__344; f_DtData_dtDataParams = dtb__345; f_DtData_dtDataCtors = dtb__346; f_DtData_dtDataKind = dtb__347; f_DtData_dtDataViaClasses = dtb__348; f_DtData_dtDataLinear = dtb__349; f_DtData_dtDataNewtype = dtb__350; f_DtData_dtDataFields = dtb__351; f_DtData_dtDataIsRecord = dtb__352 } -> dtb__347
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vunac/Elab/Types.vuna"
let v_dtDataViaClasses = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__353; f_DtData_dtDataParams = dtb__354; f_DtData_dtDataCtors = dtb__355; f_DtData_dtDataKind = dtb__356; f_DtData_dtDataViaClasses = dtb__357; f_DtData_dtDataLinear = dtb__358; f_DtData_dtDataNewtype = dtb__359; f_DtData_dtDataFields = dtb__360; f_DtData_dtDataIsRecord = dtb__361 } -> dtb__357
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vunac/Elab/Types.vuna"
let v_dtDataLinear = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__362; f_DtData_dtDataParams = dtb__363; f_DtData_dtDataCtors = dtb__364; f_DtData_dtDataKind = dtb__365; f_DtData_dtDataViaClasses = dtb__366; f_DtData_dtDataLinear = dtb__367; f_DtData_dtDataNewtype = dtb__368; f_DtData_dtDataFields = dtb__369; f_DtData_dtDataIsRecord = dtb__370 } -> dtb__367
  | _ -> failwith "DT: impossible branch"
))

# 742 "Vunac/Elab/Types.vuna"
let rec v_datasHaveLinear = (fun (mc0 : t_DtData Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__371, dtb__372) -> (if (v_dtDataLinear dtb__371) then true else (v_datasHaveLinear dtb__372))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vunac/Elab/Types.vuna"
let v_dtDataNewtype = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__373; f_DtData_dtDataParams = dtb__374; f_DtData_dtDataCtors = dtb__375; f_DtData_dtDataKind = dtb__376; f_DtData_dtDataViaClasses = dtb__377; f_DtData_dtDataLinear = dtb__378; f_DtData_dtDataNewtype = dtb__379; f_DtData_dtDataFields = dtb__380; f_DtData_dtDataIsRecord = dtb__381 } -> dtb__379
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vunac/Elab/Types.vuna"
let v_dtDataFields = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__382; f_DtData_dtDataParams = dtb__383; f_DtData_dtDataCtors = dtb__384; f_DtData_dtDataKind = dtb__385; f_DtData_dtDataViaClasses = dtb__386; f_DtData_dtDataLinear = dtb__387; f_DtData_dtDataNewtype = dtb__388; f_DtData_dtDataFields = dtb__389; f_DtData_dtDataIsRecord = dtb__390 } -> dtb__389
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vunac/Elab/Types.vuna"
let v_dtDataIsRecord = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__391; f_DtData_dtDataParams = dtb__392; f_DtData_dtDataCtors = dtb__393; f_DtData_dtDataKind = dtb__394; f_DtData_dtDataViaClasses = dtb__395; f_DtData_dtDataLinear = dtb__396; f_DtData_dtDataNewtype = dtb__397; f_DtData_dtDataFields = dtb__398; f_DtData_dtDataIsRecord = dtb__399 } -> dtb__399
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vunac/Elab/Types.vuna"
let v_dtGoalMeta = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__400; f_DtGoal_dtGoalSpan = dtb__401; f_DtGoal_dtGoalType = dtb__402; f_DtGoal_dtGoalCtx = dtb__403; f_DtGoal_dtGoalName = dtb__404 } -> dtb__400
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vunac/Elab/Types.vuna"
let v_dtGoalSpan = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__405; f_DtGoal_dtGoalSpan = dtb__406; f_DtGoal_dtGoalType = dtb__407; f_DtGoal_dtGoalCtx = dtb__408; f_DtGoal_dtGoalName = dtb__409 } -> dtb__406
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vunac/Elab/Types.vuna"
let v_dtGoalType = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__410; f_DtGoal_dtGoalSpan = dtb__411; f_DtGoal_dtGoalType = dtb__412; f_DtGoal_dtGoalCtx = dtb__413; f_DtGoal_dtGoalName = dtb__414 } -> dtb__412
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vunac/Elab/Types.vuna"
let v_dtGoalCtx = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__415; f_DtGoal_dtGoalSpan = dtb__416; f_DtGoal_dtGoalType = dtb__417; f_DtGoal_dtGoalCtx = dtb__418; f_DtGoal_dtGoalName = dtb__419 } -> dtb__418
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vunac/Elab/Types.vuna"
let v_dtGoalName = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__420; f_DtGoal_dtGoalSpan = dtb__421; f_DtGoal_dtGoalType = dtb__422; f_DtGoal_dtGoalCtx = dtb__423; f_DtGoal_dtGoalName = dtb__424 } -> dtb__424
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vunac/Elab/Types.vuna"
let v_dtLocalBindName = (fun (p : t_DtLocalBind) -> (match p with
  | { f_DtLocalBind_dtLocalBindName = dtb__425; f_DtLocalBind_dtLocalBindSpan = dtb__426; f_DtLocalBind_dtLocalBindType = dtb__427; f_DtLocalBind_dtLocalBindCtx = dtb__428 } -> dtb__425
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vunac/Elab/Types.vuna"
let v_dtLocalBindSpan = (fun (p : t_DtLocalBind) -> (match p with
  | { f_DtLocalBind_dtLocalBindName = dtb__429; f_DtLocalBind_dtLocalBindSpan = dtb__430; f_DtLocalBind_dtLocalBindType = dtb__431; f_DtLocalBind_dtLocalBindCtx = dtb__432 } -> dtb__430
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vunac/Elab/Types.vuna"
let v_dtLocalBindType = (fun (p : t_DtLocalBind) -> (match p with
  | { f_DtLocalBind_dtLocalBindName = dtb__433; f_DtLocalBind_dtLocalBindSpan = dtb__434; f_DtLocalBind_dtLocalBindType = dtb__435; f_DtLocalBind_dtLocalBindCtx = dtb__436 } -> dtb__435
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vunac/Elab/Types.vuna"
let v_dtLocalBindCtx = (fun (p : t_DtLocalBind) -> (match p with
  | { f_DtLocalBind_dtLocalBindName = dtb__437; f_DtLocalBind_dtLocalBindSpan = dtb__438; f_DtLocalBind_dtLocalBindType = dtb__439; f_DtLocalBind_dtLocalBindCtx = dtb__440 } -> dtb__440
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vunac/Elab/Types.vuna"
let v_dtClassName = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__441; f_DtClass_dtClassParams = dtb__442; f_DtClass_dtClassSupers = dtb__443; f_DtClass_dtClassMethods = dtb__444; f_DtClass_dtClassFieldTys = dtb__445; f_DtClass_dtClassMethodSpans = dtb__446 } -> dtb__441
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vunac/Elab/Types.vuna"
let v_dtClassParams = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__447; f_DtClass_dtClassParams = dtb__448; f_DtClass_dtClassSupers = dtb__449; f_DtClass_dtClassMethods = dtb__450; f_DtClass_dtClassFieldTys = dtb__451; f_DtClass_dtClassMethodSpans = dtb__452 } -> dtb__448
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vunac/Elab/Types.vuna"
let v_dtClassSupers = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__453; f_DtClass_dtClassParams = dtb__454; f_DtClass_dtClassSupers = dtb__455; f_DtClass_dtClassMethods = dtb__456; f_DtClass_dtClassFieldTys = dtb__457; f_DtClass_dtClassMethodSpans = dtb__458 } -> dtb__455
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vunac/Elab/Types.vuna"
let v_dtClassMethods = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__459; f_DtClass_dtClassParams = dtb__460; f_DtClass_dtClassSupers = dtb__461; f_DtClass_dtClassMethods = dtb__462; f_DtClass_dtClassFieldTys = dtb__463; f_DtClass_dtClassMethodSpans = dtb__464 } -> dtb__462
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vunac/Elab/Types.vuna"
let v_dtClassFieldTys = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__465; f_DtClass_dtClassParams = dtb__466; f_DtClass_dtClassSupers = dtb__467; f_DtClass_dtClassMethods = dtb__468; f_DtClass_dtClassFieldTys = dtb__469; f_DtClass_dtClassMethodSpans = dtb__470 } -> dtb__469
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vunac/Elab/Types.vuna"
let v_dtClassMethodSpans = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__471; f_DtClass_dtClassParams = dtb__472; f_DtClass_dtClassSupers = dtb__473; f_DtClass_dtClassMethods = dtb__474; f_DtClass_dtClassFieldTys = dtb__475; f_DtClass_dtClassMethodSpans = dtb__476 } -> dtb__476
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vunac/Elab/Types.vuna"
let v_dtInstName = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__477; f_DtInst_dtInstSym = dtb__478; f_DtInst_dtInstKey = dtb__479; f_DtInst_dtInstTele = dtb__480; f_DtInst_dtInstCtx = dtb__481; f_DtInst_dtInstHead = dtb__482; f_DtInst_dtInstSpan = dtb__483 } -> dtb__477
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vunac/Elab/Types.vuna"
let v_dtInstSym = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__484; f_DtInst_dtInstSym = dtb__485; f_DtInst_dtInstKey = dtb__486; f_DtInst_dtInstTele = dtb__487; f_DtInst_dtInstCtx = dtb__488; f_DtInst_dtInstHead = dtb__489; f_DtInst_dtInstSpan = dtb__490 } -> dtb__485
  | _ -> failwith "DT: impossible branch"
))

# 428 "Vunac/Elab/Types.vuna"
let rec v_allBucketsMatch = (fun (mc0 : t_DtInst Core.t_List) (mc1 : (string, t_DtInst Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__491, dtb__492) -> (match dtb__491 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__493; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__494 } -> (if ((v_instNamesEq ((B_dData_dList.v_map v_dtInstSym) dtb__494)) ((B_dData_dList.v_map v_dtInstSym) ((B_dData_dList.v_filter (fun (i : t_DtInst) -> ((v_instFamilyOf i) = dtb__493))) mc0))) then ((v_allBucketsMatch mc0) dtb__492) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 415 "Vunac/Elab/Types.vuna"
let v_ecInstsAudit = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__495; f_Ec_ecSols = dtb__496; f_Ec_ecDefsRev = dtb__497; f_Ec_ecDatas = dtb__498; f_Ec_ecDataTbl = dtb__499; f_Ec_ecDepthRuns = dtb__500; f_Ec_ecGoals = dtb__501; f_Ec_ecLocals = dtb__502; f_Ec_ecCollectLocals = dtb__503; f_Ec_ecInsts = dtb__504; f_Ec_ecClasses = dtb__505; f_Ec_ecConstraints = dtb__506; f_Ec_ecDefTbl = dtb__507; f_Ec_ecGlobalsTbl = dtb__508; f_Ec_ecSolTbl = dtb__509; f_Ec_ecGlobalsComplete = dtb__510; f_Ec_ecClausesTbl = dtb__511; f_Ec_ecCtorTbl = dtb__512; f_Ec_ecCtorFamily = dtb__513; f_Ec_ecHasLinear = dtb__514; f_Ec_ecMetaSpans = dtb__515; f_Ec_ecUseSpans = dtb__516; f_Ec_ecWarnings = dtb__517; f_Ec_ecCounters = dtb__518; f_Ec_ecErrors = dtb__519 } -> (let pairs = (B_dContainer_dHashMap.v_toList (dtb__504).f_InstStore_instsByFamily) in (let list = (dtb__504).f_InstStore_instsList in (if ((v_bucketCount pairs) = (B_dData_dList.v_length list)) then ((v_allBucketsMatch list) pairs) else false)))
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vunac/Elab/Types.vuna"
let v_dtInstKey = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__520; f_DtInst_dtInstSym = dtb__521; f_DtInst_dtInstKey = dtb__522; f_DtInst_dtInstTele = dtb__523; f_DtInst_dtInstCtx = dtb__524; f_DtInst_dtInstHead = dtb__525; f_DtInst_dtInstSpan = dtb__526 } -> dtb__522
  | _ -> failwith "DT: impossible branch"
))

# 136 "Vunac/Elab/Types.vuna"
let v_dtInstTele = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__527; f_DtInst_dtInstSym = dtb__528; f_DtInst_dtInstKey = dtb__529; f_DtInst_dtInstTele = dtb__530; f_DtInst_dtInstCtx = dtb__531; f_DtInst_dtInstHead = dtb__532; f_DtInst_dtInstSpan = dtb__533 } -> dtb__530
  | _ -> failwith "DT: impossible branch"
))

# 137 "Vunac/Elab/Types.vuna"
let v_dtInstCtx = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__534; f_DtInst_dtInstSym = dtb__535; f_DtInst_dtInstKey = dtb__536; f_DtInst_dtInstTele = dtb__537; f_DtInst_dtInstCtx = dtb__538; f_DtInst_dtInstHead = dtb__539; f_DtInst_dtInstSpan = dtb__540 } -> dtb__538
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vunac/Elab/Types.vuna"
let v_dtInstHead = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__541; f_DtInst_dtInstSym = dtb__542; f_DtInst_dtInstKey = dtb__543; f_DtInst_dtInstTele = dtb__544; f_DtInst_dtInstCtx = dtb__545; f_DtInst_dtInstHead = dtb__546; f_DtInst_dtInstSpan = dtb__547 } -> dtb__546
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vunac/Elab/Types.vuna"
let v_dtInstSpan = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__548; f_DtInst_dtInstSym = dtb__549; f_DtInst_dtInstKey = dtb__550; f_DtInst_dtInstTele = dtb__551; f_DtInst_dtInstCtx = dtb__552; f_DtInst_dtInstHead = dtb__553; f_DtInst_dtInstSpan = dtb__554 } -> dtb__554
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vunac/Elab/Types.vuna"
let v_instsList = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__555; f_InstStore_instsByFamily = dtb__556 } -> dtb__555
  | _ -> failwith "DT: impossible branch"
))

# 162 "Vunac/Elab/Types.vuna"
let v_instsByFamily = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__557; f_InstStore_instsByFamily = dtb__558 } -> dtb__558
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vunac/Elab/Types.vuna"
let v_conId = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__559; f_Constraint_conKind = dtb__560; f_Constraint_conMeta = dtb__561; f_Constraint_conDom = dtb__562; f_Constraint_conSpan = dtb__563; f_Constraint_conDepth = dtb__564 } -> dtb__559
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vunac/Elab/Types.vuna"
let v_conKind = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__565; f_Constraint_conKind = dtb__566; f_Constraint_conMeta = dtb__567; f_Constraint_conDom = dtb__568; f_Constraint_conSpan = dtb__569; f_Constraint_conDepth = dtb__570 } -> dtb__566
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vunac/Elab/Types.vuna"
let v_conMeta = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__571; f_Constraint_conKind = dtb__572; f_Constraint_conMeta = dtb__573; f_Constraint_conDom = dtb__574; f_Constraint_conSpan = dtb__575; f_Constraint_conDepth = dtb__576 } -> dtb__573
  | _ -> failwith "DT: impossible branch"
))

# 218 "Vunac/Elab/Types.vuna"
let v_conDom = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__577; f_Constraint_conKind = dtb__578; f_Constraint_conMeta = dtb__579; f_Constraint_conDom = dtb__580; f_Constraint_conSpan = dtb__581; f_Constraint_conDepth = dtb__582 } -> dtb__580
  | _ -> failwith "DT: impossible branch"
))

# 219 "Vunac/Elab/Types.vuna"
let v_conSpan = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__583; f_Constraint_conKind = dtb__584; f_Constraint_conMeta = dtb__585; f_Constraint_conDom = dtb__586; f_Constraint_conSpan = dtb__587; f_Constraint_conDepth = dtb__588 } -> dtb__587
  | _ -> failwith "DT: impossible branch"
))

# 220 "Vunac/Elab/Types.vuna"
let v_conDepth = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__589; f_Constraint_conKind = dtb__590; f_Constraint_conMeta = dtb__591; f_Constraint_conDom = dtb__592; f_Constraint_conSpan = dtb__593; f_Constraint_conDepth = dtb__594 } -> dtb__594
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vunac/Elab/Types.vuna"
let v_pqItems = (fun (p : t_PendQueue) -> (match p with
  | { f_PendQueue_pqItems = dtb__595 } -> dtb__595
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vunac/Elab/Types.vuna"
let v_iaNext = (fun (p : t_IdAlloc) -> (match p with
  | { f_IdAlloc_iaNext = dtb__596 } -> dtb__596
  | _ -> failwith "DT: impossible branch"
))

# 234 "Vunac/Elab/Types.vuna"
let v_rtTried = (fun (p : t_RetryTbl) -> (match p with
  | { f_RetryTbl_rtTried = dtb__597 } -> dtb__597
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vunac/Elab/Types.vuna"
let v_pmNext = (fun (p : t_PassMarker) -> (match p with
  | { f_PassMarker_pmNext = dtb__598; f_PassMarker_pmSols = dtb__599 } -> dtb__598
  | _ -> failwith "DT: impossible branch"
))

# 239 "Vunac/Elab/Types.vuna"
let v_pmSols = (fun (p : t_PassMarker) -> (match p with
  | { f_PassMarker_pmNext = dtb__600; f_PassMarker_pmSols = dtb__601 } -> dtb__601
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vunac/Elab/Types.vuna"
let v_csPending = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__602; f_ConstraintStore_csIds = dtb__603; f_ConstraintStore_csRetry = dtb__604; f_ConstraintStore_csPass = dtb__605 } -> dtb__602
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vunac/Elab/Types.vuna"
let v_csIds = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__606; f_ConstraintStore_csIds = dtb__607; f_ConstraintStore_csRetry = dtb__608; f_ConstraintStore_csPass = dtb__609 } -> dtb__607
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vunac/Elab/Types.vuna"
let v_csRetry = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__610; f_ConstraintStore_csIds = dtb__611; f_ConstraintStore_csRetry = dtb__612; f_ConstraintStore_csPass = dtb__613 } -> dtb__612
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vunac/Elab/Types.vuna"
let v_csPass = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__614; f_ConstraintStore_csIds = dtb__615; f_ConstraintStore_csRetry = dtb__616; f_ConstraintStore_csPass = dtb__617 } -> dtb__617
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vunac/Elab/Types.vuna"
let v_ecNext = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__618; f_Ec_ecSols = dtb__619; f_Ec_ecDefsRev = dtb__620; f_Ec_ecDatas = dtb__621; f_Ec_ecDataTbl = dtb__622; f_Ec_ecDepthRuns = dtb__623; f_Ec_ecGoals = dtb__624; f_Ec_ecLocals = dtb__625; f_Ec_ecCollectLocals = dtb__626; f_Ec_ecInsts = dtb__627; f_Ec_ecClasses = dtb__628; f_Ec_ecConstraints = dtb__629; f_Ec_ecDefTbl = dtb__630; f_Ec_ecGlobalsTbl = dtb__631; f_Ec_ecSolTbl = dtb__632; f_Ec_ecGlobalsComplete = dtb__633; f_Ec_ecClausesTbl = dtb__634; f_Ec_ecCtorTbl = dtb__635; f_Ec_ecCtorFamily = dtb__636; f_Ec_ecHasLinear = dtb__637; f_Ec_ecMetaSpans = dtb__638; f_Ec_ecUseSpans = dtb__639; f_Ec_ecWarnings = dtb__640; f_Ec_ecCounters = dtb__641; f_Ec_ecErrors = dtb__642 } -> dtb__618
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vunac/Elab/Types.vuna"
let v_ecSols = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__643; f_Ec_ecSols = dtb__644; f_Ec_ecDefsRev = dtb__645; f_Ec_ecDatas = dtb__646; f_Ec_ecDataTbl = dtb__647; f_Ec_ecDepthRuns = dtb__648; f_Ec_ecGoals = dtb__649; f_Ec_ecLocals = dtb__650; f_Ec_ecCollectLocals = dtb__651; f_Ec_ecInsts = dtb__652; f_Ec_ecClasses = dtb__653; f_Ec_ecConstraints = dtb__654; f_Ec_ecDefTbl = dtb__655; f_Ec_ecGlobalsTbl = dtb__656; f_Ec_ecSolTbl = dtb__657; f_Ec_ecGlobalsComplete = dtb__658; f_Ec_ecClausesTbl = dtb__659; f_Ec_ecCtorTbl = dtb__660; f_Ec_ecCtorFamily = dtb__661; f_Ec_ecHasLinear = dtb__662; f_Ec_ecMetaSpans = dtb__663; f_Ec_ecUseSpans = dtb__664; f_Ec_ecWarnings = dtb__665; f_Ec_ecCounters = dtb__666; f_Ec_ecErrors = dtb__667 } -> dtb__644
  | _ -> failwith "DT: impossible branch"
))

# 333 "Vunac/Elab/Types.vuna"
let v_ecDefsRev = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__668; f_Ec_ecSols = dtb__669; f_Ec_ecDefsRev = dtb__670; f_Ec_ecDatas = dtb__671; f_Ec_ecDataTbl = dtb__672; f_Ec_ecDepthRuns = dtb__673; f_Ec_ecGoals = dtb__674; f_Ec_ecLocals = dtb__675; f_Ec_ecCollectLocals = dtb__676; f_Ec_ecInsts = dtb__677; f_Ec_ecClasses = dtb__678; f_Ec_ecConstraints = dtb__679; f_Ec_ecDefTbl = dtb__680; f_Ec_ecGlobalsTbl = dtb__681; f_Ec_ecSolTbl = dtb__682; f_Ec_ecGlobalsComplete = dtb__683; f_Ec_ecClausesTbl = dtb__684; f_Ec_ecCtorTbl = dtb__685; f_Ec_ecCtorFamily = dtb__686; f_Ec_ecHasLinear = dtb__687; f_Ec_ecMetaSpans = dtb__688; f_Ec_ecUseSpans = dtb__689; f_Ec_ecWarnings = dtb__690; f_Ec_ecCounters = dtb__691; f_Ec_ecErrors = dtb__692 } -> dtb__670
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vunac/Elab/Types.vuna"
let v_ecDatas = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__693; f_Ec_ecSols = dtb__694; f_Ec_ecDefsRev = dtb__695; f_Ec_ecDatas = dtb__696; f_Ec_ecDataTbl = dtb__697; f_Ec_ecDepthRuns = dtb__698; f_Ec_ecGoals = dtb__699; f_Ec_ecLocals = dtb__700; f_Ec_ecCollectLocals = dtb__701; f_Ec_ecInsts = dtb__702; f_Ec_ecClasses = dtb__703; f_Ec_ecConstraints = dtb__704; f_Ec_ecDefTbl = dtb__705; f_Ec_ecGlobalsTbl = dtb__706; f_Ec_ecSolTbl = dtb__707; f_Ec_ecGlobalsComplete = dtb__708; f_Ec_ecClausesTbl = dtb__709; f_Ec_ecCtorTbl = dtb__710; f_Ec_ecCtorFamily = dtb__711; f_Ec_ecHasLinear = dtb__712; f_Ec_ecMetaSpans = dtb__713; f_Ec_ecUseSpans = dtb__714; f_Ec_ecWarnings = dtb__715; f_Ec_ecCounters = dtb__716; f_Ec_ecErrors = dtb__717 } -> dtb__696
  | _ -> failwith "DT: impossible branch"
))

# 336 "Vunac/Elab/Types.vuna"
let v_ecDataTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__718; f_Ec_ecSols = dtb__719; f_Ec_ecDefsRev = dtb__720; f_Ec_ecDatas = dtb__721; f_Ec_ecDataTbl = dtb__722; f_Ec_ecDepthRuns = dtb__723; f_Ec_ecGoals = dtb__724; f_Ec_ecLocals = dtb__725; f_Ec_ecCollectLocals = dtb__726; f_Ec_ecInsts = dtb__727; f_Ec_ecClasses = dtb__728; f_Ec_ecConstraints = dtb__729; f_Ec_ecDefTbl = dtb__730; f_Ec_ecGlobalsTbl = dtb__731; f_Ec_ecSolTbl = dtb__732; f_Ec_ecGlobalsComplete = dtb__733; f_Ec_ecClausesTbl = dtb__734; f_Ec_ecCtorTbl = dtb__735; f_Ec_ecCtorFamily = dtb__736; f_Ec_ecHasLinear = dtb__737; f_Ec_ecMetaSpans = dtb__738; f_Ec_ecUseSpans = dtb__739; f_Ec_ecWarnings = dtb__740; f_Ec_ecCounters = dtb__741; f_Ec_ecErrors = dtb__742 } -> dtb__722
  | _ -> failwith "DT: impossible branch"
))

# 339 "Vunac/Elab/Types.vuna"
let v_ecDepthRuns = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__743; f_Ec_ecSols = dtb__744; f_Ec_ecDefsRev = dtb__745; f_Ec_ecDatas = dtb__746; f_Ec_ecDataTbl = dtb__747; f_Ec_ecDepthRuns = dtb__748; f_Ec_ecGoals = dtb__749; f_Ec_ecLocals = dtb__750; f_Ec_ecCollectLocals = dtb__751; f_Ec_ecInsts = dtb__752; f_Ec_ecClasses = dtb__753; f_Ec_ecConstraints = dtb__754; f_Ec_ecDefTbl = dtb__755; f_Ec_ecGlobalsTbl = dtb__756; f_Ec_ecSolTbl = dtb__757; f_Ec_ecGlobalsComplete = dtb__758; f_Ec_ecClausesTbl = dtb__759; f_Ec_ecCtorTbl = dtb__760; f_Ec_ecCtorFamily = dtb__761; f_Ec_ecHasLinear = dtb__762; f_Ec_ecMetaSpans = dtb__763; f_Ec_ecUseSpans = dtb__764; f_Ec_ecWarnings = dtb__765; f_Ec_ecCounters = dtb__766; f_Ec_ecErrors = dtb__767 } -> dtb__748
  | _ -> failwith "DT: impossible branch"
))

# 901 "Vunac/Elab/Types.vuna"
let v_newMeta = (fun (ctx : t_Ctx) (ec : t_Ec) -> (let n = (v_ecNext ec) in (let d = (v_ctxDepth ctx) in (let runs = (v_ecDepthRuns ec) in (let runs2 = (let nd_uscrut5 = runs in (match nd_uscrut5 with
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = d }, Core.C_List_Nil))
  | Core.C_List__x58__x58_ (dtb__768, dtb__769) -> (match dtb__768 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__770; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__771 } -> (if (dtb__771 = d) then runs else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = d }, runs)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TMeta (n)); B_dData_dTuple.f_Tuple2_t2_u1 = { ec with f_Ec_ecNext = (n + 1); f_Ec_ecDepthRuns = runs2 } })))))

# 340 "Vunac/Elab/Types.vuna"
let v_ecGoals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__772; f_Ec_ecSols = dtb__773; f_Ec_ecDefsRev = dtb__774; f_Ec_ecDatas = dtb__775; f_Ec_ecDataTbl = dtb__776; f_Ec_ecDepthRuns = dtb__777; f_Ec_ecGoals = dtb__778; f_Ec_ecLocals = dtb__779; f_Ec_ecCollectLocals = dtb__780; f_Ec_ecInsts = dtb__781; f_Ec_ecClasses = dtb__782; f_Ec_ecConstraints = dtb__783; f_Ec_ecDefTbl = dtb__784; f_Ec_ecGlobalsTbl = dtb__785; f_Ec_ecSolTbl = dtb__786; f_Ec_ecGlobalsComplete = dtb__787; f_Ec_ecClausesTbl = dtb__788; f_Ec_ecCtorTbl = dtb__789; f_Ec_ecCtorFamily = dtb__790; f_Ec_ecHasLinear = dtb__791; f_Ec_ecMetaSpans = dtb__792; f_Ec_ecUseSpans = dtb__793; f_Ec_ecWarnings = dtb__794; f_Ec_ecCounters = dtb__795; f_Ec_ecErrors = dtb__796 } -> dtb__778
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vunac/Elab/Types.vuna"
let v_ecAddGoal = (fun (ec : t_Ec) (g : t_DtGoal) -> { ec with f_Ec_ecGoals = ((B_dData_dList.v_append (v_ecGoals ec)) (Core.C_List__x58__x58_ (g, Core.C_List_Nil))) })

# 342 "Vunac/Elab/Types.vuna"
let v_ecLocals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__797; f_Ec_ecSols = dtb__798; f_Ec_ecDefsRev = dtb__799; f_Ec_ecDatas = dtb__800; f_Ec_ecDataTbl = dtb__801; f_Ec_ecDepthRuns = dtb__802; f_Ec_ecGoals = dtb__803; f_Ec_ecLocals = dtb__804; f_Ec_ecCollectLocals = dtb__805; f_Ec_ecInsts = dtb__806; f_Ec_ecClasses = dtb__807; f_Ec_ecConstraints = dtb__808; f_Ec_ecDefTbl = dtb__809; f_Ec_ecGlobalsTbl = dtb__810; f_Ec_ecSolTbl = dtb__811; f_Ec_ecGlobalsComplete = dtb__812; f_Ec_ecClausesTbl = dtb__813; f_Ec_ecCtorTbl = dtb__814; f_Ec_ecCtorFamily = dtb__815; f_Ec_ecHasLinear = dtb__816; f_Ec_ecMetaSpans = dtb__817; f_Ec_ecUseSpans = dtb__818; f_Ec_ecWarnings = dtb__819; f_Ec_ecCounters = dtb__820; f_Ec_ecErrors = dtb__821 } -> dtb__804
  | _ -> failwith "DT: impossible branch"
))

# 550 "Vunac/Elab/Types.vuna"
let v_ecAddLocal = (fun (ec : t_Ec) (b : t_DtLocalBind) -> { ec with f_Ec_ecLocals = (Core.C_List__x58__x58_ (b, (v_ecLocals ec))) })

# 555 "Vunac/Elab/Types.vuna"
let v_ctxRecordBinder = (fun (name : string) (sp : Base_dLoc.t_Span) (ctx : t_Ctx) (ec : t_Ec) -> (if (Core.v_not (ec).f_Ec_ecCollectLocals) then ec else (if (if (if (name = "") then true else (name = "_")) then true else (Base_dLoc.v_isSpanEmpty sp)) then ec else (let nd_uscrut4 = (ctx).f_Ctx_ctxItems in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__822, dtb__823) -> (match dtb__822 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__824; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__825 } -> ((v_ecAddLocal ec) { f_DtLocalBind_dtLocalBindName = name; f_DtLocalBind_dtLocalBindSpan = sp; f_DtLocalBind_dtLocalBindType = dtb__825; f_DtLocalBind_dtLocalBindCtx = (ctx).f_Ctx_ctxItems })
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> ec
  | _ -> failwith "DT: impossible branch"
)))))

# 344 "Vunac/Elab/Types.vuna"
let v_ecCollectLocals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__826; f_Ec_ecSols = dtb__827; f_Ec_ecDefsRev = dtb__828; f_Ec_ecDatas = dtb__829; f_Ec_ecDataTbl = dtb__830; f_Ec_ecDepthRuns = dtb__831; f_Ec_ecGoals = dtb__832; f_Ec_ecLocals = dtb__833; f_Ec_ecCollectLocals = dtb__834; f_Ec_ecInsts = dtb__835; f_Ec_ecClasses = dtb__836; f_Ec_ecConstraints = dtb__837; f_Ec_ecDefTbl = dtb__838; f_Ec_ecGlobalsTbl = dtb__839; f_Ec_ecSolTbl = dtb__840; f_Ec_ecGlobalsComplete = dtb__841; f_Ec_ecClausesTbl = dtb__842; f_Ec_ecCtorTbl = dtb__843; f_Ec_ecCtorFamily = dtb__844; f_Ec_ecHasLinear = dtb__845; f_Ec_ecMetaSpans = dtb__846; f_Ec_ecUseSpans = dtb__847; f_Ec_ecWarnings = dtb__848; f_Ec_ecCounters = dtb__849; f_Ec_ecErrors = dtb__850 } -> dtb__834
  | _ -> failwith "DT: impossible branch"
))

# 346 "Vunac/Elab/Types.vuna"
let v_ecInsts = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__851; f_Ec_ecSols = dtb__852; f_Ec_ecDefsRev = dtb__853; f_Ec_ecDatas = dtb__854; f_Ec_ecDataTbl = dtb__855; f_Ec_ecDepthRuns = dtb__856; f_Ec_ecGoals = dtb__857; f_Ec_ecLocals = dtb__858; f_Ec_ecCollectLocals = dtb__859; f_Ec_ecInsts = dtb__860; f_Ec_ecClasses = dtb__861; f_Ec_ecConstraints = dtb__862; f_Ec_ecDefTbl = dtb__863; f_Ec_ecGlobalsTbl = dtb__864; f_Ec_ecSolTbl = dtb__865; f_Ec_ecGlobalsComplete = dtb__866; f_Ec_ecClausesTbl = dtb__867; f_Ec_ecCtorTbl = dtb__868; f_Ec_ecCtorFamily = dtb__869; f_Ec_ecHasLinear = dtb__870; f_Ec_ecMetaSpans = dtb__871; f_Ec_ecUseSpans = dtb__872; f_Ec_ecWarnings = dtb__873; f_Ec_ecCounters = dtb__874; f_Ec_ecErrors = dtb__875 } -> dtb__860
  | _ -> failwith "DT: impossible branch"
))

# 456 "Vunac/Elab/Types.vuna"
let v_ecAddInstRaw = (fun (ec : t_Ec) (i : t_DtInst) -> { ec with f_Ec_ecInsts = ((v_instStorePush (v_ecInsts ec)) i) })

# 444 "Vunac/Elab/Types.vuna"
let v_ecAddInst = (fun (ec : t_Ec) (i : t_DtInst) -> (if ((v_hasInstKey (i).f_DtInst_dtInstKey) (v_ecInstList ec)) then ec else ((v_ecAddInstRaw ec) i)))

# 347 "Vunac/Elab/Types.vuna"
let v_ecClasses = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__876; f_Ec_ecSols = dtb__877; f_Ec_ecDefsRev = dtb__878; f_Ec_ecDatas = dtb__879; f_Ec_ecDataTbl = dtb__880; f_Ec_ecDepthRuns = dtb__881; f_Ec_ecGoals = dtb__882; f_Ec_ecLocals = dtb__883; f_Ec_ecCollectLocals = dtb__884; f_Ec_ecInsts = dtb__885; f_Ec_ecClasses = dtb__886; f_Ec_ecConstraints = dtb__887; f_Ec_ecDefTbl = dtb__888; f_Ec_ecGlobalsTbl = dtb__889; f_Ec_ecSolTbl = dtb__890; f_Ec_ecGlobalsComplete = dtb__891; f_Ec_ecClausesTbl = dtb__892; f_Ec_ecCtorTbl = dtb__893; f_Ec_ecCtorFamily = dtb__894; f_Ec_ecHasLinear = dtb__895; f_Ec_ecMetaSpans = dtb__896; f_Ec_ecUseSpans = dtb__897; f_Ec_ecWarnings = dtb__898; f_Ec_ecCounters = dtb__899; f_Ec_ecErrors = dtb__900 } -> dtb__886
  | _ -> failwith "DT: impossible branch"
))

# 459 "Vunac/Elab/Types.vuna"
let v_ecAddClass = (fun (ec : t_Ec) (c : t_DtClass) -> { ec with f_Ec_ecClasses = ((B_dData_dList.v_append (v_ecClasses ec)) (Core.C_List__x58__x58_ (c, Core.C_List_Nil))) })

# 349 "Vunac/Elab/Types.vuna"
let v_ecConstraints = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__901; f_Ec_ecSols = dtb__902; f_Ec_ecDefsRev = dtb__903; f_Ec_ecDatas = dtb__904; f_Ec_ecDataTbl = dtb__905; f_Ec_ecDepthRuns = dtb__906; f_Ec_ecGoals = dtb__907; f_Ec_ecLocals = dtb__908; f_Ec_ecCollectLocals = dtb__909; f_Ec_ecInsts = dtb__910; f_Ec_ecClasses = dtb__911; f_Ec_ecConstraints = dtb__912; f_Ec_ecDefTbl = dtb__913; f_Ec_ecGlobalsTbl = dtb__914; f_Ec_ecSolTbl = dtb__915; f_Ec_ecGlobalsComplete = dtb__916; f_Ec_ecClausesTbl = dtb__917; f_Ec_ecCtorTbl = dtb__918; f_Ec_ecCtorFamily = dtb__919; f_Ec_ecHasLinear = dtb__920; f_Ec_ecMetaSpans = dtb__921; f_Ec_ecUseSpans = dtb__922; f_Ec_ecWarnings = dtb__923; f_Ec_ecCounters = dtb__924; f_Ec_ecErrors = dtb__925 } -> dtb__912
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vunac/Elab/Types.vuna"
let v_ecPendingList = (fun (ec : t_Ec) -> (v_pendingListOf (v_queueOf (v_ecConstraints ec))))

# 473 "Vunac/Elab/Types.vuna"
let v_ecPendingCount = (fun (ec : t_Ec) -> (v_pendingCountOf (v_queueOf (v_ecConstraints ec))))

# 477 "Vunac/Elab/Types.vuna"
let v_ecNextConstraintId = (fun (ec : t_Ec) -> (v_idAllocNext (v_idsOf (v_ecConstraints ec))))

# 481 "Vunac/Elab/Types.vuna"
let v_ecPopPending = (fun (ec : t_Ec) -> (let nd_uscrut1 = (v_pendingPop (v_queueOf (v_ecConstraints ec))) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__926) -> (match dtb__926 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__927; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__928 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__927; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_ecPutConstraints ec) ((v_setQueue (v_ecConstraints ec)) dtb__928)) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 488 "Vunac/Elab/Types.vuna"
let v_ecPushPending = (fun (ec : t_Ec) (c : t_Constraint) -> (let cs = (v_ecConstraints ec) in ((v_ecPutConstraints ec) ((v_setQueue cs) ((v_pendingPush c) (v_queueOf cs))))))

# 495 "Vunac/Elab/Types.vuna"
let v_ecPutPending = (fun (ec : t_Ec) (pending2 : t_Constraint Core.t_List) -> ((v_ecPutConstraints ec) ((v_setQueue (v_ecConstraints ec)) (v_pendingReplace pending2))))

# 500 "Vunac/Elab/Types.vuna"
let v_ecAddConstraint = (fun (ec : t_Ec) (kind : t_ConstraintKind) (meta : int) (dom : Core_dTerm.t_Value) (span : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (depth : int) -> ((v_ecPutConstraints ec) ((((((v_storeAddConstraint (v_ecConstraints ec)) kind) meta) dom) span) depth)))

# 506 "Vunac/Elab/Types.vuna"
let v_ecTriedAt = (fun (ec : t_Ec) (cid : int) -> ((v_retryLast cid) (v_retryOf (v_ecConstraints ec))))

# 510 "Vunac/Elab/Types.vuna"
let v_ecRecordTried = (fun (ec : t_Ec) (cid : int) (epoch : int) -> (let cs = (v_ecConstraints ec) in ((v_ecPutConstraints ec) ((v_setRetry cs) (((v_retryRecord cid) epoch) (v_retryOf cs))))))

# 350 "Vunac/Elab/Types.vuna"
let v_ecDefTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__929; f_Ec_ecSols = dtb__930; f_Ec_ecDefsRev = dtb__931; f_Ec_ecDatas = dtb__932; f_Ec_ecDataTbl = dtb__933; f_Ec_ecDepthRuns = dtb__934; f_Ec_ecGoals = dtb__935; f_Ec_ecLocals = dtb__936; f_Ec_ecCollectLocals = dtb__937; f_Ec_ecInsts = dtb__938; f_Ec_ecClasses = dtb__939; f_Ec_ecConstraints = dtb__940; f_Ec_ecDefTbl = dtb__941; f_Ec_ecGlobalsTbl = dtb__942; f_Ec_ecSolTbl = dtb__943; f_Ec_ecGlobalsComplete = dtb__944; f_Ec_ecClausesTbl = dtb__945; f_Ec_ecCtorTbl = dtb__946; f_Ec_ecCtorFamily = dtb__947; f_Ec_ecHasLinear = dtb__948; f_Ec_ecMetaSpans = dtb__949; f_Ec_ecUseSpans = dtb__950; f_Ec_ecWarnings = dtb__951; f_Ec_ecCounters = dtb__952; f_Ec_ecErrors = dtb__953 } -> dtb__941
  | _ -> failwith "DT: impossible branch"
))

# 625 "Vunac/Elab/Types.vuna"
let v_ecAddDef = (fun (ec : t_Ec) (d : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (let delta = (if ((v_memDataNameIn (B_dData_dTuple_dOps.v_firstOf d)) (v_ecDatas ec)) then (v_ecDefTbl ec) else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf d)) (B_dData_dTuple_dOps.v_secondOf d)) (v_ecDefTbl ec))) in { ec with f_Ec_ecDefsRev = (Core.C_List__x58__x58_ (d, (v_ecDefsRev ec))); f_Ec_ecDefTbl = delta }))

# 635 "Vunac/Elab/Types.vuna"
let v_ecRemoveDefTbl = (fun (name : string) (ec : t_Ec) -> (let t = ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (v_ecDefTbl ec)) in { ec with f_Ec_ecDefTbl = t }))

# 351 "Vunac/Elab/Types.vuna"
let v_ecGlobalsTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__954; f_Ec_ecSols = dtb__955; f_Ec_ecDefsRev = dtb__956; f_Ec_ecDatas = dtb__957; f_Ec_ecDataTbl = dtb__958; f_Ec_ecDepthRuns = dtb__959; f_Ec_ecGoals = dtb__960; f_Ec_ecLocals = dtb__961; f_Ec_ecCollectLocals = dtb__962; f_Ec_ecInsts = dtb__963; f_Ec_ecClasses = dtb__964; f_Ec_ecConstraints = dtb__965; f_Ec_ecDefTbl = dtb__966; f_Ec_ecGlobalsTbl = dtb__967; f_Ec_ecSolTbl = dtb__968; f_Ec_ecGlobalsComplete = dtb__969; f_Ec_ecClausesTbl = dtb__970; f_Ec_ecCtorTbl = dtb__971; f_Ec_ecCtorFamily = dtb__972; f_Ec_ecHasLinear = dtb__973; f_Ec_ecMetaSpans = dtb__974; f_Ec_ecUseSpans = dtb__975; f_Ec_ecWarnings = dtb__976; f_Ec_ecCounters = dtb__977; f_Ec_ecErrors = dtb__978 } -> dtb__967
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vunac/Elab/Types.vuna"
let v_ecSolTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__979; f_Ec_ecSols = dtb__980; f_Ec_ecDefsRev = dtb__981; f_Ec_ecDatas = dtb__982; f_Ec_ecDataTbl = dtb__983; f_Ec_ecDepthRuns = dtb__984; f_Ec_ecGoals = dtb__985; f_Ec_ecLocals = dtb__986; f_Ec_ecCollectLocals = dtb__987; f_Ec_ecInsts = dtb__988; f_Ec_ecClasses = dtb__989; f_Ec_ecConstraints = dtb__990; f_Ec_ecDefTbl = dtb__991; f_Ec_ecGlobalsTbl = dtb__992; f_Ec_ecSolTbl = dtb__993; f_Ec_ecGlobalsComplete = dtb__994; f_Ec_ecClausesTbl = dtb__995; f_Ec_ecCtorTbl = dtb__996; f_Ec_ecCtorFamily = dtb__997; f_Ec_ecHasLinear = dtb__998; f_Ec_ecMetaSpans = dtb__999; f_Ec_ecUseSpans = dtb__1000; f_Ec_ecWarnings = dtb__1001; f_Ec_ecCounters = dtb__1002; f_Ec_ecErrors = dtb__1003 } -> dtb__993
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vunac/Elab/Types.vuna"
let v_ecSolsP = (fun (ec : t_Ec) -> (((Core_dTerm.v_solsOf (v_ecSolTbl ec)) (v_ecSols ec)) (v_ecDepthRuns ec)))

# 574 "Vunac/Elab/Types.vuna"
let v_ecPutSols = (fun (ec : t_Ec) (sols2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let delta = ((v_solsDelta (v_ecSols ec)) sols2) in (let soltbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) delta) (v_ecSolTbl ec)) in { ec with f_Ec_ecSols = sols2; f_Ec_ecSolTbl = soltbl2 })))

# 589 "Vunac/Elab/Types.vuna"
let v_ecSolsCountOf = (fun (ec : t_Ec) -> (B_dContainer_dHashMap.v_size (v_ecSolTbl ec)))

# 593 "Vunac/Elab/Types.vuna"
let v_ecPutPassMarker = (fun (ec : t_Ec) -> (let cs = (v_ecConstraints ec) in (let marker = { f_PassMarker_pmNext = (v_idAllocNext (v_idsOf cs)); f_PassMarker_pmSols = (v_ecSolsCountOf ec) } in ((v_ecPutConstraints ec) ((v_setPass cs) marker)))))

# 601 "Vunac/Elab/Types.vuna"
let v_ecDictPassIdle = (fun (ec : t_Ec) -> (let cs = (v_ecConstraints ec) in (((v_passIdle (v_passOf cs)) (v_idAllocNext (v_idsOf cs))) (v_ecSolsCountOf ec))))

# 913 "Vunac/Elab/Types.vuna"
let v_forceVal = (fun (ec : t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (v_ecDefTbl ec)) (v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 353 "Vunac/Elab/Types.vuna"
let v_ecGlobalsComplete = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1004; f_Ec_ecSols = dtb__1005; f_Ec_ecDefsRev = dtb__1006; f_Ec_ecDatas = dtb__1007; f_Ec_ecDataTbl = dtb__1008; f_Ec_ecDepthRuns = dtb__1009; f_Ec_ecGoals = dtb__1010; f_Ec_ecLocals = dtb__1011; f_Ec_ecCollectLocals = dtb__1012; f_Ec_ecInsts = dtb__1013; f_Ec_ecClasses = dtb__1014; f_Ec_ecConstraints = dtb__1015; f_Ec_ecDefTbl = dtb__1016; f_Ec_ecGlobalsTbl = dtb__1017; f_Ec_ecSolTbl = dtb__1018; f_Ec_ecGlobalsComplete = dtb__1019; f_Ec_ecClausesTbl = dtb__1020; f_Ec_ecCtorTbl = dtb__1021; f_Ec_ecCtorFamily = dtb__1022; f_Ec_ecHasLinear = dtb__1023; f_Ec_ecMetaSpans = dtb__1024; f_Ec_ecUseSpans = dtb__1025; f_Ec_ecWarnings = dtb__1026; f_Ec_ecCounters = dtb__1027; f_Ec_ecErrors = dtb__1028 } -> dtb__1019
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vunac/Elab/Types.vuna"
let v_ecClausesTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1029; f_Ec_ecSols = dtb__1030; f_Ec_ecDefsRev = dtb__1031; f_Ec_ecDatas = dtb__1032; f_Ec_ecDataTbl = dtb__1033; f_Ec_ecDepthRuns = dtb__1034; f_Ec_ecGoals = dtb__1035; f_Ec_ecLocals = dtb__1036; f_Ec_ecCollectLocals = dtb__1037; f_Ec_ecInsts = dtb__1038; f_Ec_ecClasses = dtb__1039; f_Ec_ecConstraints = dtb__1040; f_Ec_ecDefTbl = dtb__1041; f_Ec_ecGlobalsTbl = dtb__1042; f_Ec_ecSolTbl = dtb__1043; f_Ec_ecGlobalsComplete = dtb__1044; f_Ec_ecClausesTbl = dtb__1045; f_Ec_ecCtorTbl = dtb__1046; f_Ec_ecCtorFamily = dtb__1047; f_Ec_ecHasLinear = dtb__1048; f_Ec_ecMetaSpans = dtb__1049; f_Ec_ecUseSpans = dtb__1050; f_Ec_ecWarnings = dtb__1051; f_Ec_ecCounters = dtb__1052; f_Ec_ecErrors = dtb__1053 } -> dtb__1045
  | _ -> failwith "DT: impossible branch"
))

# 356 "Vunac/Elab/Types.vuna"
let v_ecCtorTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1054; f_Ec_ecSols = dtb__1055; f_Ec_ecDefsRev = dtb__1056; f_Ec_ecDatas = dtb__1057; f_Ec_ecDataTbl = dtb__1058; f_Ec_ecDepthRuns = dtb__1059; f_Ec_ecGoals = dtb__1060; f_Ec_ecLocals = dtb__1061; f_Ec_ecCollectLocals = dtb__1062; f_Ec_ecInsts = dtb__1063; f_Ec_ecClasses = dtb__1064; f_Ec_ecConstraints = dtb__1065; f_Ec_ecDefTbl = dtb__1066; f_Ec_ecGlobalsTbl = dtb__1067; f_Ec_ecSolTbl = dtb__1068; f_Ec_ecGlobalsComplete = dtb__1069; f_Ec_ecClausesTbl = dtb__1070; f_Ec_ecCtorTbl = dtb__1071; f_Ec_ecCtorFamily = dtb__1072; f_Ec_ecHasLinear = dtb__1073; f_Ec_ecMetaSpans = dtb__1074; f_Ec_ecUseSpans = dtb__1075; f_Ec_ecWarnings = dtb__1076; f_Ec_ecCounters = dtb__1077; f_Ec_ecErrors = dtb__1078 } -> dtb__1071
  | _ -> failwith "DT: impossible branch"
))

# 359 "Vunac/Elab/Types.vuna"
let v_ecCtorFamily = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1079; f_Ec_ecSols = dtb__1080; f_Ec_ecDefsRev = dtb__1081; f_Ec_ecDatas = dtb__1082; f_Ec_ecDataTbl = dtb__1083; f_Ec_ecDepthRuns = dtb__1084; f_Ec_ecGoals = dtb__1085; f_Ec_ecLocals = dtb__1086; f_Ec_ecCollectLocals = dtb__1087; f_Ec_ecInsts = dtb__1088; f_Ec_ecClasses = dtb__1089; f_Ec_ecConstraints = dtb__1090; f_Ec_ecDefTbl = dtb__1091; f_Ec_ecGlobalsTbl = dtb__1092; f_Ec_ecSolTbl = dtb__1093; f_Ec_ecGlobalsComplete = dtb__1094; f_Ec_ecClausesTbl = dtb__1095; f_Ec_ecCtorTbl = dtb__1096; f_Ec_ecCtorFamily = dtb__1097; f_Ec_ecHasLinear = dtb__1098; f_Ec_ecMetaSpans = dtb__1099; f_Ec_ecUseSpans = dtb__1100; f_Ec_ecWarnings = dtb__1101; f_Ec_ecCounters = dtb__1102; f_Ec_ecErrors = dtb__1103 } -> dtb__1097
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vunac/Elab/Types.vuna"
let v_ecHasLinear = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1104; f_Ec_ecSols = dtb__1105; f_Ec_ecDefsRev = dtb__1106; f_Ec_ecDatas = dtb__1107; f_Ec_ecDataTbl = dtb__1108; f_Ec_ecDepthRuns = dtb__1109; f_Ec_ecGoals = dtb__1110; f_Ec_ecLocals = dtb__1111; f_Ec_ecCollectLocals = dtb__1112; f_Ec_ecInsts = dtb__1113; f_Ec_ecClasses = dtb__1114; f_Ec_ecConstraints = dtb__1115; f_Ec_ecDefTbl = dtb__1116; f_Ec_ecGlobalsTbl = dtb__1117; f_Ec_ecSolTbl = dtb__1118; f_Ec_ecGlobalsComplete = dtb__1119; f_Ec_ecClausesTbl = dtb__1120; f_Ec_ecCtorTbl = dtb__1121; f_Ec_ecCtorFamily = dtb__1122; f_Ec_ecHasLinear = dtb__1123; f_Ec_ecMetaSpans = dtb__1124; f_Ec_ecUseSpans = dtb__1125; f_Ec_ecWarnings = dtb__1126; f_Ec_ecCounters = dtb__1127; f_Ec_ecErrors = dtb__1128 } -> dtb__1123
  | _ -> failwith "DT: impossible branch"
))

# 687 "Vunac/Elab/Types.vuna"
let v_ecAddData = (fun (ec : t_Ec) (d : t_DtData) -> (let ctortbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (v_dataCtorPairs d)) (v_ecCtorTbl ec)) in (let datatbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = d }, Core.C_List_Nil))) (v_ecDataTbl ec)) in { ec with f_Ec_ecDatas = ((B_dData_dList.v_append (v_ecDatas ec)) (Core.C_List__x58__x58_ (d, Core.C_List_Nil))); f_Ec_ecDataTbl = datatbl2; f_Ec_ecCtorTbl = ctortbl2; f_Ec_ecCtorFamily = ((B_dData_dList.v_append (v_ecCtorFamily ec)) (Core.C_List__x58__x58_ ((v_ctorFamilyEntryOf d), Core.C_List_Nil))); f_Ec_ecHasLinear = (if (v_dtDataLinear d) then true else (v_ecHasLinear ec)) })))

# 363 "Vunac/Elab/Types.vuna"
let v_ecMetaSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1129; f_Ec_ecSols = dtb__1130; f_Ec_ecDefsRev = dtb__1131; f_Ec_ecDatas = dtb__1132; f_Ec_ecDataTbl = dtb__1133; f_Ec_ecDepthRuns = dtb__1134; f_Ec_ecGoals = dtb__1135; f_Ec_ecLocals = dtb__1136; f_Ec_ecCollectLocals = dtb__1137; f_Ec_ecInsts = dtb__1138; f_Ec_ecClasses = dtb__1139; f_Ec_ecConstraints = dtb__1140; f_Ec_ecDefTbl = dtb__1141; f_Ec_ecGlobalsTbl = dtb__1142; f_Ec_ecSolTbl = dtb__1143; f_Ec_ecGlobalsComplete = dtb__1144; f_Ec_ecClausesTbl = dtb__1145; f_Ec_ecCtorTbl = dtb__1146; f_Ec_ecCtorFamily = dtb__1147; f_Ec_ecHasLinear = dtb__1148; f_Ec_ecMetaSpans = dtb__1149; f_Ec_ecUseSpans = dtb__1150; f_Ec_ecWarnings = dtb__1151; f_Ec_ecCounters = dtb__1152; f_Ec_ecErrors = dtb__1153 } -> dtb__1149
  | _ -> failwith "DT: impossible branch"
))

# 364 "Vunac/Elab/Types.vuna"
let v_ecUseSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1154; f_Ec_ecSols = dtb__1155; f_Ec_ecDefsRev = dtb__1156; f_Ec_ecDatas = dtb__1157; f_Ec_ecDataTbl = dtb__1158; f_Ec_ecDepthRuns = dtb__1159; f_Ec_ecGoals = dtb__1160; f_Ec_ecLocals = dtb__1161; f_Ec_ecCollectLocals = dtb__1162; f_Ec_ecInsts = dtb__1163; f_Ec_ecClasses = dtb__1164; f_Ec_ecConstraints = dtb__1165; f_Ec_ecDefTbl = dtb__1166; f_Ec_ecGlobalsTbl = dtb__1167; f_Ec_ecSolTbl = dtb__1168; f_Ec_ecGlobalsComplete = dtb__1169; f_Ec_ecClausesTbl = dtb__1170; f_Ec_ecCtorTbl = dtb__1171; f_Ec_ecCtorFamily = dtb__1172; f_Ec_ecHasLinear = dtb__1173; f_Ec_ecMetaSpans = dtb__1174; f_Ec_ecUseSpans = dtb__1175; f_Ec_ecWarnings = dtb__1176; f_Ec_ecCounters = dtb__1177; f_Ec_ecErrors = dtb__1178 } -> dtb__1175
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vunac/Elab/Types.vuna"
let v_ecWarnings = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1179; f_Ec_ecSols = dtb__1180; f_Ec_ecDefsRev = dtb__1181; f_Ec_ecDatas = dtb__1182; f_Ec_ecDataTbl = dtb__1183; f_Ec_ecDepthRuns = dtb__1184; f_Ec_ecGoals = dtb__1185; f_Ec_ecLocals = dtb__1186; f_Ec_ecCollectLocals = dtb__1187; f_Ec_ecInsts = dtb__1188; f_Ec_ecClasses = dtb__1189; f_Ec_ecConstraints = dtb__1190; f_Ec_ecDefTbl = dtb__1191; f_Ec_ecGlobalsTbl = dtb__1192; f_Ec_ecSolTbl = dtb__1193; f_Ec_ecGlobalsComplete = dtb__1194; f_Ec_ecClausesTbl = dtb__1195; f_Ec_ecCtorTbl = dtb__1196; f_Ec_ecCtorFamily = dtb__1197; f_Ec_ecHasLinear = dtb__1198; f_Ec_ecMetaSpans = dtb__1199; f_Ec_ecUseSpans = dtb__1200; f_Ec_ecWarnings = dtb__1201; f_Ec_ecCounters = dtb__1202; f_Ec_ecErrors = dtb__1203 } -> dtb__1201
  | _ -> failwith "DT: impossible branch"
))

# 731 "Vunac/Elab/Types.vuna"
let v_ecAddWarning = (fun (ec : t_Ec) (d : Base_dDiagnostic.t_Diagnostic) -> ((v_ecPutWarnings ec) ((B_dData_dList.v_append (v_ecWarnings ec)) (Core.C_List__x58__x58_ (d, Core.C_List_Nil)))))

# 369 "Vunac/Elab/Types.vuna"
let v_ecCounters = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1204; f_Ec_ecSols = dtb__1205; f_Ec_ecDefsRev = dtb__1206; f_Ec_ecDatas = dtb__1207; f_Ec_ecDataTbl = dtb__1208; f_Ec_ecDepthRuns = dtb__1209; f_Ec_ecGoals = dtb__1210; f_Ec_ecLocals = dtb__1211; f_Ec_ecCollectLocals = dtb__1212; f_Ec_ecInsts = dtb__1213; f_Ec_ecClasses = dtb__1214; f_Ec_ecConstraints = dtb__1215; f_Ec_ecDefTbl = dtb__1216; f_Ec_ecGlobalsTbl = dtb__1217; f_Ec_ecSolTbl = dtb__1218; f_Ec_ecGlobalsComplete = dtb__1219; f_Ec_ecClausesTbl = dtb__1220; f_Ec_ecCtorTbl = dtb__1221; f_Ec_ecCtorFamily = dtb__1222; f_Ec_ecHasLinear = dtb__1223; f_Ec_ecMetaSpans = dtb__1224; f_Ec_ecUseSpans = dtb__1225; f_Ec_ecWarnings = dtb__1226; f_Ec_ecCounters = dtb__1227; f_Ec_ecErrors = dtb__1228 } -> dtb__1227
  | _ -> failwith "DT: impossible branch"
))

# 735 "Vunac/Elab/Types.vuna"
let v_ecBump = (fun (ec : t_Ec) (k : string) -> { ec with f_Ec_ecCounters = (Core.C_List__x58__x58_ (k, (v_ecCounters ec))) })

# 371 "Vunac/Elab/Types.vuna"
let v_ecErrors = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1229; f_Ec_ecSols = dtb__1230; f_Ec_ecDefsRev = dtb__1231; f_Ec_ecDatas = dtb__1232; f_Ec_ecDataTbl = dtb__1233; f_Ec_ecDepthRuns = dtb__1234; f_Ec_ecGoals = dtb__1235; f_Ec_ecLocals = dtb__1236; f_Ec_ecCollectLocals = dtb__1237; f_Ec_ecInsts = dtb__1238; f_Ec_ecClasses = dtb__1239; f_Ec_ecConstraints = dtb__1240; f_Ec_ecDefTbl = dtb__1241; f_Ec_ecGlobalsTbl = dtb__1242; f_Ec_ecSolTbl = dtb__1243; f_Ec_ecGlobalsComplete = dtb__1244; f_Ec_ecClausesTbl = dtb__1245; f_Ec_ecCtorTbl = dtb__1246; f_Ec_ecCtorFamily = dtb__1247; f_Ec_ecHasLinear = dtb__1248; f_Ec_ecMetaSpans = dtb__1249; f_Ec_ecUseSpans = dtb__1250; f_Ec_ecWarnings = dtb__1251; f_Ec_ecCounters = dtb__1252; f_Ec_ecErrors = dtb__1253 } -> dtb__1253
  | _ -> failwith "DT: impossible branch"
))

# 739 "Vunac/Elab/Types.vuna"
let v_ecAddError = (fun (ec : t_Ec) (d : Base_dDiagnostic.t_Diagnostic) -> { ec with f_Ec_ecErrors = (Core.C_List__x58__x58_ (d, (v_ecErrors ec))) })

# 756 "Vunac/Elab/Types.vuna"
let v_ctxItems = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1254; f_Ctx_ctxEnvF = dtb__1255; f_Ctx_ctxRefVals = dtb__1256; f_Ctx_ctxDepthF = dtb__1257; f_Ctx_ctxEnvRF = dtb__1258 } -> dtb__1254
  | _ -> failwith "DT: impossible branch"
))

# 757 "Vunac/Elab/Types.vuna"
let v_ctxEnvF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1259; f_Ctx_ctxEnvF = dtb__1260; f_Ctx_ctxRefVals = dtb__1261; f_Ctx_ctxDepthF = dtb__1262; f_Ctx_ctxEnvRF = dtb__1263 } -> dtb__1260
  | _ -> failwith "DT: impossible branch"
))

# 758 "Vunac/Elab/Types.vuna"
let v_ctxRefVals = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1264; f_Ctx_ctxEnvF = dtb__1265; f_Ctx_ctxRefVals = dtb__1266; f_Ctx_ctxDepthF = dtb__1267; f_Ctx_ctxEnvRF = dtb__1268 } -> dtb__1266
  | _ -> failwith "DT: impossible branch"
))

# 761 "Vunac/Elab/Types.vuna"
let v_ctxDepthF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1269; f_Ctx_ctxEnvF = dtb__1270; f_Ctx_ctxRefVals = dtb__1271; f_Ctx_ctxDepthF = dtb__1272; f_Ctx_ctxEnvRF = dtb__1273 } -> dtb__1272
  | _ -> failwith "DT: impossible branch"
))

# 763 "Vunac/Elab/Types.vuna"
let v_ctxEnvRF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1274; f_Ctx_ctxEnvF = dtb__1275; f_Ctx_ctxRefVals = dtb__1276; f_Ctx_ctxDepthF = dtb__1277; f_Ctx_ctxEnvRF = dtb__1278 } -> dtb__1278
  | _ -> failwith "DT: impossible branch"
))

# 920 "Vunac/Elab/Types.vuna"
let v_dtProgDatas = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1279; f_DtProgram_dtProgDefs = dtb__1280; f_DtProgram_dtProgGoals = dtb__1281; f_DtProgram_dtProgSols = dtb__1282; f_DtProgram_dtProgGlobals = dtb__1283; f_DtProgram_dtProgInsts = dtb__1284; f_DtProgram_dtProgClasses = dtb__1285; f_DtProgram_dtProgNext = dtb__1286; f_DtProgram_dtProgDepths = dtb__1287; f_DtProgram_dtProgWarnings = dtb__1288 } -> dtb__1279
  | _ -> failwith "DT: impossible branch"
))

# 921 "Vunac/Elab/Types.vuna"
let v_dtProgDefs = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1289; f_DtProgram_dtProgDefs = dtb__1290; f_DtProgram_dtProgGoals = dtb__1291; f_DtProgram_dtProgSols = dtb__1292; f_DtProgram_dtProgGlobals = dtb__1293; f_DtProgram_dtProgInsts = dtb__1294; f_DtProgram_dtProgClasses = dtb__1295; f_DtProgram_dtProgNext = dtb__1296; f_DtProgram_dtProgDepths = dtb__1297; f_DtProgram_dtProgWarnings = dtb__1298 } -> dtb__1290
  | _ -> failwith "DT: impossible branch"
))

# 922 "Vunac/Elab/Types.vuna"
let v_dtProgGoals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1299; f_DtProgram_dtProgDefs = dtb__1300; f_DtProgram_dtProgGoals = dtb__1301; f_DtProgram_dtProgSols = dtb__1302; f_DtProgram_dtProgGlobals = dtb__1303; f_DtProgram_dtProgInsts = dtb__1304; f_DtProgram_dtProgClasses = dtb__1305; f_DtProgram_dtProgNext = dtb__1306; f_DtProgram_dtProgDepths = dtb__1307; f_DtProgram_dtProgWarnings = dtb__1308 } -> dtb__1301
  | _ -> failwith "DT: impossible branch"
))

# 923 "Vunac/Elab/Types.vuna"
let v_dtProgSols = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1309; f_DtProgram_dtProgDefs = dtb__1310; f_DtProgram_dtProgGoals = dtb__1311; f_DtProgram_dtProgSols = dtb__1312; f_DtProgram_dtProgGlobals = dtb__1313; f_DtProgram_dtProgInsts = dtb__1314; f_DtProgram_dtProgClasses = dtb__1315; f_DtProgram_dtProgNext = dtb__1316; f_DtProgram_dtProgDepths = dtb__1317; f_DtProgram_dtProgWarnings = dtb__1318 } -> dtb__1312
  | _ -> failwith "DT: impossible branch"
))

# 924 "Vunac/Elab/Types.vuna"
let v_dtProgGlobals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1319; f_DtProgram_dtProgDefs = dtb__1320; f_DtProgram_dtProgGoals = dtb__1321; f_DtProgram_dtProgSols = dtb__1322; f_DtProgram_dtProgGlobals = dtb__1323; f_DtProgram_dtProgInsts = dtb__1324; f_DtProgram_dtProgClasses = dtb__1325; f_DtProgram_dtProgNext = dtb__1326; f_DtProgram_dtProgDepths = dtb__1327; f_DtProgram_dtProgWarnings = dtb__1328 } -> dtb__1323
  | _ -> failwith "DT: impossible branch"
))

# 925 "Vunac/Elab/Types.vuna"
let v_dtProgInsts = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1329; f_DtProgram_dtProgDefs = dtb__1330; f_DtProgram_dtProgGoals = dtb__1331; f_DtProgram_dtProgSols = dtb__1332; f_DtProgram_dtProgGlobals = dtb__1333; f_DtProgram_dtProgInsts = dtb__1334; f_DtProgram_dtProgClasses = dtb__1335; f_DtProgram_dtProgNext = dtb__1336; f_DtProgram_dtProgDepths = dtb__1337; f_DtProgram_dtProgWarnings = dtb__1338 } -> dtb__1334
  | _ -> failwith "DT: impossible branch"
))

# 926 "Vunac/Elab/Types.vuna"
let v_dtProgClasses = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1339; f_DtProgram_dtProgDefs = dtb__1340; f_DtProgram_dtProgGoals = dtb__1341; f_DtProgram_dtProgSols = dtb__1342; f_DtProgram_dtProgGlobals = dtb__1343; f_DtProgram_dtProgInsts = dtb__1344; f_DtProgram_dtProgClasses = dtb__1345; f_DtProgram_dtProgNext = dtb__1346; f_DtProgram_dtProgDepths = dtb__1347; f_DtProgram_dtProgWarnings = dtb__1348 } -> dtb__1345
  | _ -> failwith "DT: impossible branch"
))

# 927 "Vunac/Elab/Types.vuna"
let v_dtProgNext = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1349; f_DtProgram_dtProgDefs = dtb__1350; f_DtProgram_dtProgGoals = dtb__1351; f_DtProgram_dtProgSols = dtb__1352; f_DtProgram_dtProgGlobals = dtb__1353; f_DtProgram_dtProgInsts = dtb__1354; f_DtProgram_dtProgClasses = dtb__1355; f_DtProgram_dtProgNext = dtb__1356; f_DtProgram_dtProgDepths = dtb__1357; f_DtProgram_dtProgWarnings = dtb__1358 } -> dtb__1356
  | _ -> failwith "DT: impossible branch"
))

# 929 "Vunac/Elab/Types.vuna"
let v_dtProgDepths = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1359; f_DtProgram_dtProgDefs = dtb__1360; f_DtProgram_dtProgGoals = dtb__1361; f_DtProgram_dtProgSols = dtb__1362; f_DtProgram_dtProgGlobals = dtb__1363; f_DtProgram_dtProgInsts = dtb__1364; f_DtProgram_dtProgClasses = dtb__1365; f_DtProgram_dtProgNext = dtb__1366; f_DtProgram_dtProgDepths = dtb__1367; f_DtProgram_dtProgWarnings = dtb__1368 } -> dtb__1367
  | _ -> failwith "DT: impossible branch"
))

# 931 "Vunac/Elab/Types.vuna"
let v_dtProgWarnings = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1369; f_DtProgram_dtProgDefs = dtb__1370; f_DtProgram_dtProgGoals = dtb__1371; f_DtProgram_dtProgSols = dtb__1372; f_DtProgram_dtProgGlobals = dtb__1373; f_DtProgram_dtProgInsts = dtb__1374; f_DtProgram_dtProgClasses = dtb__1375; f_DtProgram_dtProgNext = dtb__1376; f_DtProgram_dtProgDepths = dtb__1377; f_DtProgram_dtProgWarnings = dtb__1378 } -> dtb__1378
  | _ -> failwith "DT: impossible branch"
))
