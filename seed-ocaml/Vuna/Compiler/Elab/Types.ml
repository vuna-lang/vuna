open Vuna_runtime
type t_DtDef = C_DtDef_DtDef of (string) * (Core_dTerm.t_Term) * (Core_dTerm.t_Term) * (Base_dSource.t_Span B_dData_dMaybe.t_Maybe) | C_DtDef_DtAxiom of (string) * (Core_dTerm.t_Term) * (Base_dSource.t_Span B_dData_dMaybe.t_Maybe) | C_DtDef_DtExtern of (string) * (Core_dTerm.t_Term) * (string) * (Base_dSource.t_Span B_dData_dMaybe.t_Maybe)
and t_DtCtor = { f_DtCtor_dtCtorName : string; f_DtCtor_dtCtorFamily : string; f_DtCtor_dtCtorTelescope : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtCtor_dtCtorType : Core_dTerm.t_Term; f_DtCtor_dtCtorSpan : Base_dSource.t_Span B_dData_dMaybe.t_Maybe }
and t_DtFieldMeta = { f_DtFieldMeta_dtFieldName : string; f_DtFieldMeta_dtFieldIndex : int; f_DtFieldMeta_dtFieldType : Core_dTerm.t_Term }
and t_DtData = { f_DtData_dtDataName : string; f_DtData_dtDataParams : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtData_dtDataCtors : t_DtCtor B_dData_dList.t_List; f_DtData_dtDataKind : Core_dTerm.t_Term; f_DtData_dtDataViaClasses : string B_dData_dList.t_List; f_DtData_dtDataLinear : bool; f_DtData_dtDataNewtype : bool; f_DtData_dtDataFields : t_DtFieldMeta B_dData_dList.t_List; f_DtData_dtDataIsRecord : bool }
and t_DtGoal = { f_DtGoal_dtGoalMeta : int; f_DtGoal_dtGoalSpan : Base_dSource.t_Span; f_DtGoal_dtGoalType : Core_dTerm.t_Value; f_DtGoal_dtGoalCtx : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtGoal_dtGoalName : string }
and t_DtLocalBind = { f_DtLocalBind_dtLocalBindName : string; f_DtLocalBind_dtLocalBindSpan : Base_dSource.t_Span; f_DtLocalBind_dtLocalBindType : Core_dTerm.t_Term; f_DtLocalBind_dtLocalBindCtx : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }
and t_DtSplit = C_DtSplit_DtSplitData of ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_DtSplit_DtSplitRecord of (string B_dData_dList.t_List)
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
and t_Ec = { f_Ec_ecNext : int; f_Ec_ecSols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Ec_ecDefsRev : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Ec_ecDatas : t_DtData B_dData_dList.t_List; f_Ec_ecDataTbl : (string, t_DtData) B_dContainer_dHashMap.t_HashMap; f_Ec_ecDepthOfMeta : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Ec_ecGoals : t_DtGoal B_dData_dList.t_List; f_Ec_ecLocals : t_DtLocalBind B_dData_dList.t_List; f_Ec_ecCollectLocals : bool; f_Ec_ecInsts : t_InstStore; f_Ec_ecClasses : t_DtClass B_dData_dList.t_List; f_Ec_ecConstraints : t_ConstraintStore; f_Ec_ecDefTbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap; f_Ec_ecGlobalsTbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap; f_Ec_ecSolTbl : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap; f_Ec_ecDepthTbl : (int, int) B_dContainer_dHashMap.t_HashMap; f_Ec_ecGlobalsComplete : bool; f_Ec_ecClausesTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_Ec_ecCtorTbl : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap; f_Ec_ecCtorFamily : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List; f_Ec_ecHasLinear : bool; f_Ec_ecMetaSpans : (int, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Ec_ecUseSpans : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Ec_ecWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_Ec_ecCounters : string B_dData_dList.t_List; f_Ec_ecErrors : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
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

# 156 "Vuna/Compiler/Elab/Types.vuna"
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

# 178 "Vuna/Compiler/Elab/Types.vuna"
let v_instFamilyOf = (fun (i : t_DtInst) -> (let nd_uscrut1 = (v_flattenTaggedApp (i).f_DtInst_dtInstHead) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (match dtb__67 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__68; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__69 } -> dtb__68
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 185 "Vuna/Compiler/Elab/Types.vuna"
let v_instStoreEmpty = { f_InstStore_instsList = B_dData_dList.C_List_Nil; f_InstStore_instsByFamily = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil) }

# 195 "Vuna/Compiler/Elab/Types.vuna"
let v_instStorePush = (fun (store : t_InstStore) (i : t_DtInst) -> (let fam = (v_instFamilyOf i) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> dtb__70
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in { f_InstStore_instsList = ((B_dData_dList.v_append (store).f_InstStore_instsList) (B_dData_dList.C_List__x58__x58_ (i, B_dData_dList.C_List_Nil))); f_InstStore_instsByFamily = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) fam) ((B_dData_dList.v_append bucket) (B_dData_dList.C_List__x58__x58_ (i, B_dData_dList.C_List_Nil)))) (store).f_InstStore_instsByFamily) })))

# 190 "Vuna/Compiler/Elab/Types.vuna"
let rec v_instStoreOf = (fun (mc0 : t_DtInst B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> ((v_instStorePush (v_instStoreOf dtb__72)) dtb__71)
  | B_dData_dList.C_List_Nil -> v_instStoreEmpty
  | _ -> failwith "DT: impossible branch"
))

# 209 "Vuna/Compiler/Elab/Types.vuna"
let v_instStoreFamily = (fun (store : t_InstStore) (fam : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> dtb__73
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 262 "Vuna/Compiler/Elab/Types.vuna"
let v_pendingEmpty = { f_PendQueue_pqItems = B_dContainer_dQueue.v_empty }

# 265 "Vuna/Compiler/Elab/Types.vuna"
let v_pendingPush = (fun (c : t_Constraint) (q : t_PendQueue) -> { f_PendQueue_pqItems = ((B_dContainer_dQueue.v_push c) (q).f_PendQueue_pqItems) })

# 268 "Vuna/Compiler/Elab/Types.vuna"
let v_pendingPop = (fun (q : t_PendQueue) -> (let nd_uscrut1 = (B_dContainer_dQueue.v_pop (q).f_PendQueue_pqItems) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (match dtb__74 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__75; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__76 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__75; B_dData_dTuple.f_Tuple2_t2_u1 = { f_PendQueue_pqItems = dtb__76 } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 274 "Vuna/Compiler/Elab/Types.vuna"
let v_pendingReplace = (fun (items : t_Constraint B_dData_dList.t_List) -> { f_PendQueue_pqItems = (B_dContainer_dQueue.v_fromList items) })

# 277 "Vuna/Compiler/Elab/Types.vuna"
let v_pendingListOf = (fun (q : t_PendQueue) -> (B_dContainer_dQueue.v_toList (q).f_PendQueue_pqItems))

# 280 "Vuna/Compiler/Elab/Types.vuna"
let v_pendingCountOf = (fun (q : t_PendQueue) -> (B_dContainer_dQueue.v_size (q).f_PendQueue_pqItems))

# 283 "Vuna/Compiler/Elab/Types.vuna"
let v_idAllocNext = (fun (mc0 : t_IdAlloc) -> (match mc0 with
  | { f_IdAlloc_iaNext = dtb__77 } -> dtb__77
  | _ -> failwith "DT: impossible branch"
))

# 287 "Vuna/Compiler/Elab/Types.vuna"
let v_idAllocTake = (fun (mc0 : t_IdAlloc) -> (match mc0 with
  | { f_IdAlloc_iaNext = dtb__78 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__78; B_dData_dTuple.f_Tuple2_t2_u1 = { f_IdAlloc_iaNext = (dtb__78 + 1) } }
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Elab/Types.vuna"
let v_retryLast = (fun (mc0 : int) (mc1 : t_RetryTbl) -> (match mc1 with
  | { f_RetryTbl_rtTried = dtb__79 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__79)
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vuna/Compiler/Elab/Types.vuna"
let v_retryRecord = (fun (mc0 : int) (mc1 : int) (mc2 : t_RetryTbl) -> (match mc2 with
  | { f_RetryTbl_rtTried = dtb__80 } -> { f_RetryTbl_rtTried = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) mc1) dtb__80) }
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Elab/Types.vuna"
let v_passMarkerInitial = { f_PassMarker_pmNext = (0 - 1); f_PassMarker_pmSols = (0 - 1) }

# 300 "Vuna/Compiler/Elab/Types.vuna"
let v_passIdle = (fun (mc0 : t_PassMarker) (mc1 : int) (mc2 : int) -> (match mc0 with
  | { f_PassMarker_pmNext = dtb__81; f_PassMarker_pmSols = dtb__82 } -> (if (dtb__81 = mc1) then (dtb__82 = mc2) else false)
  | _ -> failwith "DT: impossible branch"
))

# 303 "Vuna/Compiler/Elab/Types.vuna"
let v_queueOf = (fun (mc0 : t_ConstraintStore) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__83; f_ConstraintStore_csIds = dtb__84; f_ConstraintStore_csRetry = dtb__85; f_ConstraintStore_csPass = dtb__86 } -> dtb__83
  | _ -> failwith "DT: impossible branch"
))

# 306 "Vuna/Compiler/Elab/Types.vuna"
let v_idsOf = (fun (mc0 : t_ConstraintStore) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__87; f_ConstraintStore_csIds = dtb__88; f_ConstraintStore_csRetry = dtb__89; f_ConstraintStore_csPass = dtb__90 } -> dtb__88
  | _ -> failwith "DT: impossible branch"
))

# 309 "Vuna/Compiler/Elab/Types.vuna"
let v_retryOf = (fun (mc0 : t_ConstraintStore) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__91; f_ConstraintStore_csIds = dtb__92; f_ConstraintStore_csRetry = dtb__93; f_ConstraintStore_csPass = dtb__94 } -> dtb__93
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Compiler/Elab/Types.vuna"
let v_passOf = (fun (mc0 : t_ConstraintStore) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__95; f_ConstraintStore_csIds = dtb__96; f_ConstraintStore_csRetry = dtb__97; f_ConstraintStore_csPass = dtb__98 } -> dtb__98
  | _ -> failwith "DT: impossible branch"
))

# 315 "Vuna/Compiler/Elab/Types.vuna"
let v_setQueue = (fun (mc0 : t_ConstraintStore) (mc1 : t_PendQueue) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__99; f_ConstraintStore_csIds = dtb__100; f_ConstraintStore_csRetry = dtb__101; f_ConstraintStore_csPass = dtb__102 } -> { f_ConstraintStore_csPending = mc1; f_ConstraintStore_csIds = dtb__100; f_ConstraintStore_csRetry = dtb__101; f_ConstraintStore_csPass = dtb__102 }
  | _ -> failwith "DT: impossible branch"
))

# 318 "Vuna/Compiler/Elab/Types.vuna"
let v_setRetry = (fun (mc0 : t_ConstraintStore) (mc1 : t_RetryTbl) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__103; f_ConstraintStore_csIds = dtb__104; f_ConstraintStore_csRetry = dtb__105; f_ConstraintStore_csPass = dtb__106 } -> { f_ConstraintStore_csPending = dtb__103; f_ConstraintStore_csIds = dtb__104; f_ConstraintStore_csRetry = mc1; f_ConstraintStore_csPass = dtb__106 }
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vuna/Compiler/Elab/Types.vuna"
let v_setPass = (fun (mc0 : t_ConstraintStore) (mc1 : t_PassMarker) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__107; f_ConstraintStore_csIds = dtb__108; f_ConstraintStore_csRetry = dtb__109; f_ConstraintStore_csPass = dtb__110 } -> { f_ConstraintStore_csPending = dtb__107; f_ConstraintStore_csIds = dtb__108; f_ConstraintStore_csRetry = dtb__109; f_ConstraintStore_csPass = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 325 "Vuna/Compiler/Elab/Types.vuna"
let v_storeAddConstraint = (fun (mc0 : t_ConstraintStore) (mc1 : t_ConstraintKind) (mc2 : int) (mc3 : Core_dTerm.t_Value) (mc4 : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (mc5 : int) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__111; f_ConstraintStore_csIds = dtb__112; f_ConstraintStore_csRetry = dtb__113; f_ConstraintStore_csPass = dtb__114 } -> (match (v_idAllocTake dtb__112) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__115; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__116 } -> { f_ConstraintStore_csPending = ((v_pendingPush { f_Constraint_conId = dtb__115; f_Constraint_conKind = mc1; f_Constraint_conMeta = mc2; f_Constraint_conDom = mc3; f_Constraint_conSpan = mc4; f_Constraint_conDepth = mc5 }) dtb__111); f_ConstraintStore_csIds = dtb__116; f_ConstraintStore_csRetry = dtb__113; f_ConstraintStore_csPass = dtb__114 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Compiler/Elab/Types.vuna"
let v_csEmpty = { f_ConstraintStore_csPending = v_pendingEmpty; f_ConstraintStore_csIds = { f_IdAlloc_iaNext = 0 }; f_ConstraintStore_csRetry = { f_RetryTbl_rtTried = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) }; f_ConstraintStore_csPass = v_passMarkerInitial }

# 384 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutNext = (fun (ec : t_Ec) (n : int) -> { ec with f_Ec_ecNext = n })

# 387 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutClausesTbl = (fun (ec : t_Ec) (ctbl2 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecClausesTbl = ctbl2 })

# 391 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefs = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__117; f_Ec_ecSols = dtb__118; f_Ec_ecDefsRev = dtb__119; f_Ec_ecDatas = dtb__120; f_Ec_ecDataTbl = dtb__121; f_Ec_ecDepthOfMeta = dtb__122; f_Ec_ecGoals = dtb__123; f_Ec_ecLocals = dtb__124; f_Ec_ecCollectLocals = dtb__125; f_Ec_ecInsts = dtb__126; f_Ec_ecClasses = dtb__127; f_Ec_ecConstraints = dtb__128; f_Ec_ecDefTbl = dtb__129; f_Ec_ecGlobalsTbl = dtb__130; f_Ec_ecSolTbl = dtb__131; f_Ec_ecDepthTbl = dtb__132; f_Ec_ecGlobalsComplete = dtb__133; f_Ec_ecClausesTbl = dtb__134; f_Ec_ecCtorTbl = dtb__135; f_Ec_ecCtorFamily = dtb__136; f_Ec_ecHasLinear = dtb__137; f_Ec_ecMetaSpans = dtb__138; f_Ec_ecUseSpans = dtb__139; f_Ec_ecWarnings = dtb__140; f_Ec_ecCounters = dtb__141; f_Ec_ecErrors = dtb__142 } -> (B_dData_dList.v_reverse dtb__119)
  | _ -> failwith "DT: impossible branch"
))

# 399 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutGlobalsTbl = (fun (ec : t_Ec) (gtbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecGlobalsTbl = gtbl2 })

# 405 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSetGlobalsComplete = (fun (ec : t_Ec) (g : bool) -> { ec with f_Ec_ecGlobalsComplete = g })

# 411 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstList = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__143; f_Ec_ecSols = dtb__144; f_Ec_ecDefsRev = dtb__145; f_Ec_ecDatas = dtb__146; f_Ec_ecDataTbl = dtb__147; f_Ec_ecDepthOfMeta = dtb__148; f_Ec_ecGoals = dtb__149; f_Ec_ecLocals = dtb__150; f_Ec_ecCollectLocals = dtb__151; f_Ec_ecInsts = dtb__152; f_Ec_ecClasses = dtb__153; f_Ec_ecConstraints = dtb__154; f_Ec_ecDefTbl = dtb__155; f_Ec_ecGlobalsTbl = dtb__156; f_Ec_ecSolTbl = dtb__157; f_Ec_ecDepthTbl = dtb__158; f_Ec_ecGlobalsComplete = dtb__159; f_Ec_ecClausesTbl = dtb__160; f_Ec_ecCtorTbl = dtb__161; f_Ec_ecCtorFamily = dtb__162; f_Ec_ecHasLinear = dtb__163; f_Ec_ecMetaSpans = dtb__164; f_Ec_ecUseSpans = dtb__165; f_Ec_ecWarnings = dtb__166; f_Ec_ecCounters = dtb__167; f_Ec_ecErrors = dtb__168 } -> (dtb__152).f_InstStore_instsList
  | _ -> failwith "DT: impossible branch"
))

# 415 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsFamily = (fun (mc0 : t_Ec) (mc1 : string) -> (match mc0 with
  | { f_Ec_ecNext = dtb__169; f_Ec_ecSols = dtb__170; f_Ec_ecDefsRev = dtb__171; f_Ec_ecDatas = dtb__172; f_Ec_ecDataTbl = dtb__173; f_Ec_ecDepthOfMeta = dtb__174; f_Ec_ecGoals = dtb__175; f_Ec_ecLocals = dtb__176; f_Ec_ecCollectLocals = dtb__177; f_Ec_ecInsts = dtb__178; f_Ec_ecClasses = dtb__179; f_Ec_ecConstraints = dtb__180; f_Ec_ecDefTbl = dtb__181; f_Ec_ecGlobalsTbl = dtb__182; f_Ec_ecSolTbl = dtb__183; f_Ec_ecDepthTbl = dtb__184; f_Ec_ecGlobalsComplete = dtb__185; f_Ec_ecClausesTbl = dtb__186; f_Ec_ecCtorTbl = dtb__187; f_Ec_ecCtorFamily = dtb__188; f_Ec_ecHasLinear = dtb__189; f_Ec_ecMetaSpans = dtb__190; f_Ec_ecUseSpans = dtb__191; f_Ec_ecWarnings = dtb__192; f_Ec_ecCounters = dtb__193; f_Ec_ecErrors = dtb__194 } -> ((v_instStoreFamily dtb__178) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 433 "Vuna/Compiler/Elab/Types.vuna"
let rec v_bucketCount = (fun (mc0 : (string, t_DtInst B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__195, dtb__196) -> ((B_dData_dList.v_length (B_dData_dTuple_dOps.v_secondOf dtb__195)) + (v_bucketCount dtb__196))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 445 "Vuna/Compiler/Elab/Types.vuna"
let rec v_instNamesEq = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__197, dtb__198) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__199, dtb__200) -> (if (dtb__197 = dtb__199) then ((v_instNamesEq dtb__198) dtb__200) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__201, dtb__202) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 457 "Vuna/Compiler/Elab/Types.vuna"
let rec v_hasInstKey = (fun (mc0 : string) (mc1 : t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__203, dtb__204) -> (if ((dtb__203).f_DtInst_dtInstKey = mc0) then true else ((v_hasInstKey mc0) dtb__204))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 462 "Vuna/Compiler/Elab/Types.vuna"
let rec v_hasInstSym = (fun (mc0 : string) (mc1 : t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206) -> (if ((dtb__205).f_DtInst_dtInstSym = mc0) then true else ((v_hasInstSym mc0) dtb__206))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 475 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutConstraints = (fun (ec : t_Ec) (cons2 : t_ConstraintStore) -> { ec with f_Ec_ecConstraints = cons2 })

# 526 "Vuna/Compiler/Elab/Types.vuna"
let v_ecEmpty = { f_Ec_ecNext = 0; f_Ec_ecSols = B_dData_dList.C_List_Nil; f_Ec_ecDefsRev = B_dData_dList.C_List_Nil; f_Ec_ecDatas = B_dData_dList.C_List_Nil; f_Ec_ecDataTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecDepthOfMeta = B_dData_dList.C_List_Nil; f_Ec_ecGoals = B_dData_dList.C_List_Nil; f_Ec_ecLocals = B_dData_dList.C_List_Nil; f_Ec_ecCollectLocals = false; f_Ec_ecInsts = v_instStoreEmpty; f_Ec_ecClasses = B_dData_dList.C_List_Nil; f_Ec_ecConstraints = v_csEmpty; f_Ec_ecDefTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecGlobalsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecSolTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Ec_ecDepthTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Ec_ecGlobalsComplete = false; f_Ec_ecClausesTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecCtorTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecCtorFamily = B_dData_dList.C_List_Nil; f_Ec_ecHasLinear = false; f_Ec_ecMetaSpans = B_dData_dList.C_List_Nil; f_Ec_ecUseSpans = B_dData_dList.C_List_Nil; f_Ec_ecWarnings = B_dData_dList.C_List_Nil; f_Ec_ecCounters = B_dData_dList.C_List_Nil; f_Ec_ecErrors = B_dData_dList.C_List_Nil }

# 557 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSetCollectLocals = (fun (ec : t_Ec) (on : bool) -> { ec with f_Ec_ecCollectLocals = on })

# 626 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_prefixUntilId = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__207, dtb__208) -> (match dtb__207 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__209; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__210 } -> (if (dtb__209 = mc0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__209; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__210 }, ((v_prefixUntilId mc0) dtb__208))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vuna/Compiler/Elab/Types.vuna"
let v_solsDelta = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__211, dtb__212) -> (match dtb__211 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__213; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__214 } -> ((v_prefixUntilId dtb__213) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 656 "Vuna/Compiler/Elab/Types.vuna"
let rec v_explicitPiArity = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__215, dtb__216, dtb__217, dtb__218, dtb__219) -> (if dtb__216 then (v_explicitPiArity dtb__219) else (1 + (v_explicitPiArity dtb__219)))
  | _ -> 0
))

# 676 "Vuna/Compiler/Elab/Types.vuna"
let rec v_anyNonVarArg = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (match dtb__220 with
  | Core_dTerm.C_Term_TVar (dtb__222, dtb__223, dtb__224) -> (v_anyNonVarArg dtb__221)
  | _ -> true
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 722 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutCtorTbl = (fun (ec : t_Ec) (ctortbl2 : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecCtorTbl = ctortbl2 })

# 731 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutMetaSpans = (fun (ec : t_Ec) (mspans2 : (int, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> { ec with f_Ec_ecMetaSpans = mspans2 })

# 735 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutUseSpans = (fun (ec : t_Ec) (uspans2 : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> { ec with f_Ec_ecUseSpans = uspans2 })

# 741 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutWarnings = (fun (ec : t_Ec) (warnings2 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> { ec with f_Ec_ecWarnings = warnings2 })

# 780 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepth = (fun (ctx : t_Ctx) -> (ctx).f_Ctx_ctxDepthF)

# 783 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBind = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__225; f_Ctx_ctxEnvF = dtb__226; f_Ctx_ctxRefVals = dtb__227; f_Ctx_ctxDepthF = dtb__228; f_Ctx_ctxEnvRF = dtb__229 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__228, B_dData_dList.C_List_Nil)))) in { f_Ctx_ctxItems = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__225)); f_Ctx_ctxEnvF = (B_dData_dList.C_List__x58__x58_ (v, dtb__226)); f_Ctx_ctxRefVals = dtb__227; f_Ctx_ctxDepthF = (dtb__228 + 1); f_Ctx_ctxEnvRF = (B_dData_dList.C_List__x58__x58_ (v, dtb__229)) })
  | _ -> failwith "DT: impossible branch"
))

# 790 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBindValue = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__230; f_Ctx_ctxEnvF = dtb__231; f_Ctx_ctxRefVals = dtb__232; f_Ctx_ctxDepthF = dtb__233; f_Ctx_ctxEnvRF = dtb__234 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__233, B_dData_dList.C_List_Nil)))) in { f_Ctx_ctxItems = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = ((Core_dEval.v_quote dtb__233) mc1) }, dtb__230)); f_Ctx_ctxEnvF = (B_dData_dList.C_List__x58__x58_ (v, dtb__231)); f_Ctx_ctxRefVals = dtb__232; f_Ctx_ctxDepthF = (dtb__233 + 1); f_Ctx_ctxEnvRF = (B_dData_dList.C_List__x58__x58_ (v, dtb__234)) })
  | _ -> failwith "DT: impossible branch"
))

# 803 "Vuna/Compiler/Elab/Types.vuna"
let rec v_ctxLookupAt = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__235, dtb__236) -> (match dtb__235 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__237; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__238 } -> (if (dtb__237 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__238 })) else (((v_ctxLookupAt mc0) dtb__236) (mc2 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 808 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxLookup = (fun (name : string) (ctx : t_Ctx) -> (((v_ctxLookupAt name) (ctx).f_Ctx_ctxItems) 0))

# 817 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_ctxEnvAt = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__239, dtb__240) -> (match dtb__239 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__241; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__242 } -> (B_dData_dList.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__241, ((mc2 - mc1) - 1), B_dData_dList.C_List_Nil)))), (((v_ctxEnvAt dtb__240) (mc1 + 1)) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 833 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnv = (fun (mc0 : t_CtxEnvView) (mc1 : t_Ctx) -> (match mc0 with
  | C_CtxEnvView_CtxEnvRefined -> (mc1).f_Ctx_ctxEnvRF
  | C_CtxEnvView_CtxEnvDeclared -> (match mc1 with
  | { f_Ctx_ctxItems = dtb__243; f_Ctx_ctxEnvF = dtb__244; f_Ctx_ctxRefVals = dtb__245; f_Ctx_ctxDepthF = dtb__246; f_Ctx_ctxEnvRF = dtb__247 } -> dtb__244
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 891 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineLookup = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__248, dtb__249) -> (match dtb__248 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__250; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__251 } -> (if (dtb__250 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__251)) else ((v_refineLookup mc0) dtb__249))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 840 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineValue = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> (if (mc1 <= 0) then mc2 else (match mc2 with
  | Core_dTerm.C_Value_VNeutral (dtb__252) -> (match dtb__252 with
  | Core_dTerm.C_Neutral_NVar (dtb__253, dtb__254, dtb__255) -> (let sp2 = ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__255) in (match ((v_refineLookup dtb__254) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__256) -> ((Core_dEval.v_applySpine (((v_refineValue mc0) (mc1 - 1)) dtb__256)) sp2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__253, dtb__254, sp2))))
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Neutral_NGlobal (dtb__257, dtb__258) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__257, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__258)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__259, dtb__260) -> (Core_dTerm.C_Value_VCon (dtb__259, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__260)))
  | Core_dTerm.C_Value_VApp (dtb__261, dtb__262) -> (Core_dTerm.C_Value_VApp ((((v_refineValue mc0) (mc1 - 1)) dtb__261), (((v_refineValue mc0) (mc1 - 1)) dtb__262)))
  | Core_dTerm.C_Value_VCase (dtb__263, dtb__264) -> (Core_dTerm.C_Value_VCase ((((v_refineValue mc0) (mc1 - 1)) dtb__263), ((B_dData_dList.v_map ((v_refineAlt mc0) (mc1 - 1))) dtb__264)))
  | Core_dTerm.C_Value_VProj (dtb__265, dtb__266, dtb__267, dtb__268, dtb__269) -> (((((((v_refineProj mc0) (mc1 - 1)) (((v_refineValue mc0) (mc1 - 1)) dtb__265)) dtb__266) dtb__267) dtb__268) dtb__269)
  | Core_dTerm.C_Value_VIf (dtb__270, dtb__271, dtb__272) -> (Core_dTerm.C_Value_VIf ((((v_refineValue mc0) (mc1 - 1)) dtb__270), (((v_refineClo mc0) (mc1 - 1)) dtb__271), (((v_refineClo mc0) (mc1 - 1)) dtb__272)))
  | Core_dTerm.C_Value_VMeta (dtb__273, dtb__274) -> (Core_dTerm.C_Value_VMeta (dtb__273, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__274)))
  | Core_dTerm.C_Value_VType (dtb__275) -> mc2
  | Core_dTerm.C_Value_VPi (dtb__276, dtb__277, dtb__278, dtb__279, dtb__280) -> mc2
  | Core_dTerm.C_Value_VLam (dtb__281, dtb__282, dtb__283) -> mc2
  | Core_dTerm.C_Value_VInt (dtb__284) -> mc2
  | Core_dTerm.C_Value_VNat (dtb__285) -> mc2
  | Core_dTerm.C_Value_VStr (dtb__286) -> mc2
  | Core_dTerm.C_Value_VBool (dtb__287) -> mc2
  | Core_dTerm.C_Value_VFloat (dtb__288) -> mc2
  | _ -> failwith "DT: impossible branch"
))
))
# 873 "Vuna/Compiler/Elab/Types.vuna"
and v_refineAlt = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_VCaseAlt) -> (match mc2 with
  | { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__289; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__290; Core_dTerm.f_VCaseAlt_vCaseAltClosure = dtb__291 } -> (match dtb__291 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__292; Core_dTerm.f_Closure_closureBody = dtb__293 } -> { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__289; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__290; Core_dTerm.f_VCaseAlt_vCaseAltClosure = { Core_dTerm.f_Closure_closureEnv = ((B_dData_dList.v_map ((v_refineValue mc0) mc1)) dtb__292); Core_dTerm.f_Closure_closureBody = dtb__293 } }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 878 "Vuna/Compiler/Elab/Types.vuna"
and v_refineClo = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Closure) -> (match mc2 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__294; Core_dTerm.f_Closure_closureBody = dtb__295 } -> { Core_dTerm.f_Closure_closureEnv = ((B_dData_dList.v_map ((v_refineValue mc0) mc1)) dtb__294); Core_dTerm.f_Closure_closureBody = dtb__295 }
  | _ -> failwith "DT: impossible branch"
))
# 884 "Vuna/Compiler/Elab/Types.vuna"
and v_refineProj = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : string) (mc4 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : int) (mc6 : int) -> (match mc2 with
  | Core_dTerm.C_Value_VCon (dtb__296, dtb__297) -> (match ((Core_dEval.v_argAt mc5) dtb__297) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__298) -> (((v_refineValue mc0) mc1) dtb__298)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj ((Core_dTerm.C_Value_VCon (dtb__296, dtb__297)), mc3, mc4, mc5, mc6))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (mc2, mc3, mc4, mc5, mc6))
))

# 812 "Vuna/Compiler/Elab/Types.vuna"
let v_refinedEnv = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> ((B_dData_dList.v_map ((v_refineValue mc0) Core_dTerm.v_defaultFuel)) mc1)
))

# 797 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefine = (fun (mc0 : t_Ctx) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | { f_Ctx_ctxItems = dtb__299; f_Ctx_ctxEnvF = dtb__300; f_Ctx_ctxRefVals = dtb__301; f_Ctx_ctxDepthF = dtb__302; f_Ctx_ctxEnvRF = dtb__303 } -> (let refs2 = ((B_dData_dList.v_append dtb__301) mc1) in { f_Ctx_ctxItems = dtb__299; f_Ctx_ctxEnvF = dtb__300; f_Ctx_ctxRefVals = refs2; f_Ctx_ctxDepthF = dtb__302; f_Ctx_ctxEnvRF = ((v_refinedEnv refs2) dtb__300) })
  | _ -> failwith "DT: impossible branch"
))

# 896 "Vuna/Compiler/Elab/Types.vuna"
let v_evalCtx = (fun (ctx : t_Ctx) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval ((v_ctxEnv C_CtxEnvView_CtxEnvRefined) ctx)) ty))

# 901 "Vuna/Compiler/Elab/Types.vuna"
let v_varTypeValue = (fun (ctx : t_Ctx) (idx : int) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval ((v_ctxEnv C_CtxEnvView_CtxEnvRefined) ctx)) (((Core_dTerm.v_shift 0) (idx + 1)) ty)))

# 904 "Vuna/Compiler/Elab/Types.vuna"
let v_emptyCtx = { f_Ctx_ctxItems = B_dData_dList.C_List_Nil; f_Ctx_ctxEnvF = B_dData_dList.C_List_Nil; f_Ctx_ctxRefVals = B_dData_dList.C_List_Nil; f_Ctx_ctxDepthF = 0; f_Ctx_ctxEnvRF = B_dData_dList.C_List_Nil }

# 910 "Vuna/Compiler/Elab/Types.vuna"
let v_errAt = (fun (sp : Base_dSource.t_Span) (msg : string) -> ((Base_dDiag.v_rawAt sp) msg))

# 944 "Vuna/Compiler/Elab/Types.vuna"
let v_solsToTbl = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) sols) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil)))

# 947 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutDefTbl = (fun (ec : t_Ec) (deftbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecDefTbl = deftbl2 })

# 66 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorName = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__304; f_DtCtor_dtCtorFamily = dtb__305; f_DtCtor_dtCtorTelescope = dtb__306; f_DtCtor_dtCtorType = dtb__307; f_DtCtor_dtCtorSpan = dtb__308 } -> dtb__304
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorFamily = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__309; f_DtCtor_dtCtorFamily = dtb__310; f_DtCtor_dtCtorTelescope = dtb__311; f_DtCtor_dtCtorType = dtb__312; f_DtCtor_dtCtorSpan = dtb__313 } -> dtb__310
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorTelescope = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__314; f_DtCtor_dtCtorFamily = dtb__315; f_DtCtor_dtCtorTelescope = dtb__316; f_DtCtor_dtCtorType = dtb__317; f_DtCtor_dtCtorSpan = dtb__318 } -> dtb__316
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorType = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__319; f_DtCtor_dtCtorFamily = dtb__320; f_DtCtor_dtCtorTelescope = dtb__321; f_DtCtor_dtCtorType = dtb__322; f_DtCtor_dtCtorSpan = dtb__323 } -> dtb__322
  | _ -> failwith "DT: impossible branch"
))

# 671 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorResultIndexed = (fun (c : t_DtCtor) -> (match (Core_dTerm.v_resultSpine (v_dtCtorType c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__324; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__325 } -> (v_anyNonVarArg dtb__325)
  | _ -> failwith "DT: impossible branch"
))

# 667 "Vuna/Compiler/Elab/Types.vuna"
let rec v_anyCtorIndexed = (fun (mc0 : t_DtCtor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__326, dtb__327) -> (if (v_ctorResultIndexed dtb__326) then true else (v_anyCtorIndexed dtb__327))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorSpan = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__328; f_DtCtor_dtCtorFamily = dtb__329; f_DtCtor_dtCtorTelescope = dtb__330; f_DtCtor_dtCtorType = dtb__331; f_DtCtor_dtCtorSpan = dtb__332 } -> dtb__332
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldName = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__333; f_DtFieldMeta_dtFieldIndex = dtb__334; f_DtFieldMeta_dtFieldType = dtb__335 } -> dtb__333
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldIndex = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__336; f_DtFieldMeta_dtFieldIndex = dtb__337; f_DtFieldMeta_dtFieldType = dtb__338 } -> dtb__337
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldType = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__339; f_DtFieldMeta_dtFieldIndex = dtb__340; f_DtFieldMeta_dtFieldType = dtb__341 } -> dtb__341
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataName = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__342; f_DtData_dtDataParams = dtb__343; f_DtData_dtDataCtors = dtb__344; f_DtData_dtDataKind = dtb__345; f_DtData_dtDataViaClasses = dtb__346; f_DtData_dtDataLinear = dtb__347; f_DtData_dtDataNewtype = dtb__348; f_DtData_dtDataFields = dtb__349; f_DtData_dtDataIsRecord = dtb__350 } -> dtb__342
  | _ -> failwith "DT: impossible branch"
))

# 632 "Vuna/Compiler/Elab/Types.vuna"
let rec v_memDataNameIn = (fun (mc0 : string) (mc1 : t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__351, dtb__352) -> (if ((v_dtDataName dtb__351) = mc0) then true else ((v_memDataNameIn mc0) dtb__352))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 694 "Vuna/Compiler/Elab/Types.vuna"
let v_dataPairOf = (fun (d : t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })

# 698 "Vuna/Compiler/Elab/Types.vuna"
let v_dataTblOfDatas = (fun (datas : t_DtData B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map v_dataPairOf) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 84 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataParams = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__353; f_DtData_dtDataParams = dtb__354; f_DtData_dtDataCtors = dtb__355; f_DtData_dtDataKind = dtb__356; f_DtData_dtDataViaClasses = dtb__357; f_DtData_dtDataLinear = dtb__358; f_DtData_dtDataNewtype = dtb__359; f_DtData_dtDataFields = dtb__360; f_DtData_dtDataIsRecord = dtb__361 } -> dtb__354
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataCtors = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__362; f_DtData_dtDataParams = dtb__363; f_DtData_dtDataCtors = dtb__364; f_DtData_dtDataKind = dtb__365; f_DtData_dtDataViaClasses = dtb__366; f_DtData_dtDataLinear = dtb__367; f_DtData_dtDataNewtype = dtb__368; f_DtData_dtDataFields = dtb__369; f_DtData_dtDataIsRecord = dtb__370 } -> dtb__364
  | _ -> failwith "DT: impossible branch"
))

# 664 "Vuna/Compiler/Elab/Types.vuna"
let v_familyIndexed = (fun (d : t_DtData) -> (v_anyCtorIndexed (v_dtDataCtors d)))

# 684 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorFamilyEntryOf = (fun (d : t_DtData) -> { B_dData_dTuple.f_Tuple3_t3_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple3_t3_u1 = (if (v_familyIndexed d) then false else true); B_dData_dTuple.f_Tuple3_t3_u2 = ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = (v_explicitPiArity (v_dtCtorType c)) })) (v_dtDataCtors d)) })

# 691 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorFamilyOfDatas = (fun (datas : t_DtData B_dData_dList.t_List) -> ((B_dData_dList.v_map v_ctorFamilyEntryOf) datas))

# 718 "Vuna/Compiler/Elab/Types.vuna"
let v_dataCtorPairs = (fun (d : t_DtData) -> ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = c })) (v_dtDataCtors d)))

# 715 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorTblOfDatas = (fun (datas : t_DtData B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_concatMap v_dataCtorPairs) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 86 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataKind = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__371; f_DtData_dtDataParams = dtb__372; f_DtData_dtDataCtors = dtb__373; f_DtData_dtDataKind = dtb__374; f_DtData_dtDataViaClasses = dtb__375; f_DtData_dtDataLinear = dtb__376; f_DtData_dtDataNewtype = dtb__377; f_DtData_dtDataFields = dtb__378; f_DtData_dtDataIsRecord = dtb__379 } -> dtb__374
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataViaClasses = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__380; f_DtData_dtDataParams = dtb__381; f_DtData_dtDataCtors = dtb__382; f_DtData_dtDataKind = dtb__383; f_DtData_dtDataViaClasses = dtb__384; f_DtData_dtDataLinear = dtb__385; f_DtData_dtDataNewtype = dtb__386; f_DtData_dtDataFields = dtb__387; f_DtData_dtDataIsRecord = dtb__388 } -> dtb__384
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataLinear = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__389; f_DtData_dtDataParams = dtb__390; f_DtData_dtDataCtors = dtb__391; f_DtData_dtDataKind = dtb__392; f_DtData_dtDataViaClasses = dtb__393; f_DtData_dtDataLinear = dtb__394; f_DtData_dtDataNewtype = dtb__395; f_DtData_dtDataFields = dtb__396; f_DtData_dtDataIsRecord = dtb__397 } -> dtb__394
  | _ -> failwith "DT: impossible branch"
))

# 756 "Vuna/Compiler/Elab/Types.vuna"
let rec v_datasHaveLinear = (fun (mc0 : t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__398, dtb__399) -> (if (v_dtDataLinear dtb__398) then true else (v_datasHaveLinear dtb__399))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataNewtype = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__400; f_DtData_dtDataParams = dtb__401; f_DtData_dtDataCtors = dtb__402; f_DtData_dtDataKind = dtb__403; f_DtData_dtDataViaClasses = dtb__404; f_DtData_dtDataLinear = dtb__405; f_DtData_dtDataNewtype = dtb__406; f_DtData_dtDataFields = dtb__407; f_DtData_dtDataIsRecord = dtb__408 } -> dtb__406
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataFields = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__409; f_DtData_dtDataParams = dtb__410; f_DtData_dtDataCtors = dtb__411; f_DtData_dtDataKind = dtb__412; f_DtData_dtDataViaClasses = dtb__413; f_DtData_dtDataLinear = dtb__414; f_DtData_dtDataNewtype = dtb__415; f_DtData_dtDataFields = dtb__416; f_DtData_dtDataIsRecord = dtb__417 } -> dtb__416
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataIsRecord = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__418; f_DtData_dtDataParams = dtb__419; f_DtData_dtDataCtors = dtb__420; f_DtData_dtDataKind = dtb__421; f_DtData_dtDataViaClasses = dtb__422; f_DtData_dtDataLinear = dtb__423; f_DtData_dtDataNewtype = dtb__424; f_DtData_dtDataFields = dtb__425; f_DtData_dtDataIsRecord = dtb__426 } -> dtb__426
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalMeta = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__427; f_DtGoal_dtGoalSpan = dtb__428; f_DtGoal_dtGoalType = dtb__429; f_DtGoal_dtGoalCtx = dtb__430; f_DtGoal_dtGoalName = dtb__431 } -> dtb__427
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalSpan = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__432; f_DtGoal_dtGoalSpan = dtb__433; f_DtGoal_dtGoalType = dtb__434; f_DtGoal_dtGoalCtx = dtb__435; f_DtGoal_dtGoalName = dtb__436 } -> dtb__433
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalType = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__437; f_DtGoal_dtGoalSpan = dtb__438; f_DtGoal_dtGoalType = dtb__439; f_DtGoal_dtGoalCtx = dtb__440; f_DtGoal_dtGoalName = dtb__441 } -> dtb__439
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalCtx = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__442; f_DtGoal_dtGoalSpan = dtb__443; f_DtGoal_dtGoalType = dtb__444; f_DtGoal_dtGoalCtx = dtb__445; f_DtGoal_dtGoalName = dtb__446 } -> dtb__445
  | _ -> failwith "DT: impossible branch"
))

# 107 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalName = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__447; f_DtGoal_dtGoalSpan = dtb__448; f_DtGoal_dtGoalType = dtb__449; f_DtGoal_dtGoalCtx = dtb__450; f_DtGoal_dtGoalName = dtb__451 } -> dtb__451
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Elab/Types.vuna"
let v_dtLocalBindName = (fun (p : t_DtLocalBind) -> (match p with
  | { f_DtLocalBind_dtLocalBindName = dtb__452; f_DtLocalBind_dtLocalBindSpan = dtb__453; f_DtLocalBind_dtLocalBindType = dtb__454; f_DtLocalBind_dtLocalBindCtx = dtb__455 } -> dtb__452
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Elab/Types.vuna"
let v_dtLocalBindSpan = (fun (p : t_DtLocalBind) -> (match p with
  | { f_DtLocalBind_dtLocalBindName = dtb__456; f_DtLocalBind_dtLocalBindSpan = dtb__457; f_DtLocalBind_dtLocalBindType = dtb__458; f_DtLocalBind_dtLocalBindCtx = dtb__459 } -> dtb__457
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Elab/Types.vuna"
let v_dtLocalBindType = (fun (p : t_DtLocalBind) -> (match p with
  | { f_DtLocalBind_dtLocalBindName = dtb__460; f_DtLocalBind_dtLocalBindSpan = dtb__461; f_DtLocalBind_dtLocalBindType = dtb__462; f_DtLocalBind_dtLocalBindCtx = dtb__463 } -> dtb__462
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Elab/Types.vuna"
let v_dtLocalBindCtx = (fun (p : t_DtLocalBind) -> (match p with
  | { f_DtLocalBind_dtLocalBindName = dtb__464; f_DtLocalBind_dtLocalBindSpan = dtb__465; f_DtLocalBind_dtLocalBindType = dtb__466; f_DtLocalBind_dtLocalBindCtx = dtb__467 } -> dtb__467
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassName = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__468; f_DtClass_dtClassParams = dtb__469; f_DtClass_dtClassSupers = dtb__470; f_DtClass_dtClassMethods = dtb__471; f_DtClass_dtClassFieldTys = dtb__472; f_DtClass_dtClassMethodSpans = dtb__473 } -> dtb__468
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassParams = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__474; f_DtClass_dtClassParams = dtb__475; f_DtClass_dtClassSupers = dtb__476; f_DtClass_dtClassMethods = dtb__477; f_DtClass_dtClassFieldTys = dtb__478; f_DtClass_dtClassMethodSpans = dtb__479 } -> dtb__475
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassSupers = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__480; f_DtClass_dtClassParams = dtb__481; f_DtClass_dtClassSupers = dtb__482; f_DtClass_dtClassMethods = dtb__483; f_DtClass_dtClassFieldTys = dtb__484; f_DtClass_dtClassMethodSpans = dtb__485 } -> dtb__482
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethods = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__486; f_DtClass_dtClassParams = dtb__487; f_DtClass_dtClassSupers = dtb__488; f_DtClass_dtClassMethods = dtb__489; f_DtClass_dtClassFieldTys = dtb__490; f_DtClass_dtClassMethodSpans = dtb__491 } -> dtb__489
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassFieldTys = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__492; f_DtClass_dtClassParams = dtb__493; f_DtClass_dtClassSupers = dtb__494; f_DtClass_dtClassMethods = dtb__495; f_DtClass_dtClassFieldTys = dtb__496; f_DtClass_dtClassMethodSpans = dtb__497 } -> dtb__496
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethodSpans = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__498; f_DtClass_dtClassParams = dtb__499; f_DtClass_dtClassSupers = dtb__500; f_DtClass_dtClassMethods = dtb__501; f_DtClass_dtClassFieldTys = dtb__502; f_DtClass_dtClassMethodSpans = dtb__503 } -> dtb__503
  | _ -> failwith "DT: impossible branch"
))

# 141 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstName = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__504; f_DtInst_dtInstSym = dtb__505; f_DtInst_dtInstKey = dtb__506; f_DtInst_dtInstTele = dtb__507; f_DtInst_dtInstCtx = dtb__508; f_DtInst_dtInstHead = dtb__509; f_DtInst_dtInstSpan = dtb__510 } -> dtb__504
  | _ -> failwith "DT: impossible branch"
))

# 143 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSym = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__511; f_DtInst_dtInstSym = dtb__512; f_DtInst_dtInstKey = dtb__513; f_DtInst_dtInstTele = dtb__514; f_DtInst_dtInstCtx = dtb__515; f_DtInst_dtInstHead = dtb__516; f_DtInst_dtInstSpan = dtb__517 } -> dtb__512
  | _ -> failwith "DT: impossible branch"
))

# 438 "Vuna/Compiler/Elab/Types.vuna"
let rec v_allBucketsMatch = (fun (mc0 : t_DtInst B_dData_dList.t_List) (mc1 : (string, t_DtInst B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__518, dtb__519) -> (match dtb__518 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__520; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__521 } -> (if ((v_instNamesEq ((B_dData_dList.v_map v_dtInstSym) dtb__521)) ((B_dData_dList.v_map v_dtInstSym) ((B_dData_dList.v_filter (fun (i : t_DtInst) -> ((v_instFamilyOf i) = dtb__520))) mc0))) then ((v_allBucketsMatch mc0) dtb__519) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 425 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsAudit = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__522; f_Ec_ecSols = dtb__523; f_Ec_ecDefsRev = dtb__524; f_Ec_ecDatas = dtb__525; f_Ec_ecDataTbl = dtb__526; f_Ec_ecDepthOfMeta = dtb__527; f_Ec_ecGoals = dtb__528; f_Ec_ecLocals = dtb__529; f_Ec_ecCollectLocals = dtb__530; f_Ec_ecInsts = dtb__531; f_Ec_ecClasses = dtb__532; f_Ec_ecConstraints = dtb__533; f_Ec_ecDefTbl = dtb__534; f_Ec_ecGlobalsTbl = dtb__535; f_Ec_ecSolTbl = dtb__536; f_Ec_ecDepthTbl = dtb__537; f_Ec_ecGlobalsComplete = dtb__538; f_Ec_ecClausesTbl = dtb__539; f_Ec_ecCtorTbl = dtb__540; f_Ec_ecCtorFamily = dtb__541; f_Ec_ecHasLinear = dtb__542; f_Ec_ecMetaSpans = dtb__543; f_Ec_ecUseSpans = dtb__544; f_Ec_ecWarnings = dtb__545; f_Ec_ecCounters = dtb__546; f_Ec_ecErrors = dtb__547 } -> (let pairs = (B_dContainer_dHashMap.v_toList (dtb__531).f_InstStore_instsByFamily) in (let list = (dtb__531).f_InstStore_instsList in (if ((v_bucketCount pairs) = (B_dData_dList.v_length list)) then ((v_allBucketsMatch list) pairs) else false)))
  | _ -> failwith "DT: impossible branch"
))

# 146 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstKey = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__548; f_DtInst_dtInstSym = dtb__549; f_DtInst_dtInstKey = dtb__550; f_DtInst_dtInstTele = dtb__551; f_DtInst_dtInstCtx = dtb__552; f_DtInst_dtInstHead = dtb__553; f_DtInst_dtInstSpan = dtb__554 } -> dtb__550
  | _ -> failwith "DT: impossible branch"
))

# 147 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstTele = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__555; f_DtInst_dtInstSym = dtb__556; f_DtInst_dtInstKey = dtb__557; f_DtInst_dtInstTele = dtb__558; f_DtInst_dtInstCtx = dtb__559; f_DtInst_dtInstHead = dtb__560; f_DtInst_dtInstSpan = dtb__561 } -> dtb__558
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstCtx = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__562; f_DtInst_dtInstSym = dtb__563; f_DtInst_dtInstKey = dtb__564; f_DtInst_dtInstTele = dtb__565; f_DtInst_dtInstCtx = dtb__566; f_DtInst_dtInstHead = dtb__567; f_DtInst_dtInstSpan = dtb__568 } -> dtb__566
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstHead = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__569; f_DtInst_dtInstSym = dtb__570; f_DtInst_dtInstKey = dtb__571; f_DtInst_dtInstTele = dtb__572; f_DtInst_dtInstCtx = dtb__573; f_DtInst_dtInstHead = dtb__574; f_DtInst_dtInstSpan = dtb__575 } -> dtb__574
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSpan = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__576; f_DtInst_dtInstSym = dtb__577; f_DtInst_dtInstKey = dtb__578; f_DtInst_dtInstTele = dtb__579; f_DtInst_dtInstCtx = dtb__580; f_DtInst_dtInstHead = dtb__581; f_DtInst_dtInstSpan = dtb__582 } -> dtb__582
  | _ -> failwith "DT: impossible branch"
))

# 172 "Vuna/Compiler/Elab/Types.vuna"
let v_instsList = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__583; f_InstStore_instsByFamily = dtb__584 } -> dtb__583
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Compiler/Elab/Types.vuna"
let v_instsByFamily = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__585; f_InstStore_instsByFamily = dtb__586 } -> dtb__586
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Compiler/Elab/Types.vuna"
let v_conId = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__587; f_Constraint_conKind = dtb__588; f_Constraint_conMeta = dtb__589; f_Constraint_conDom = dtb__590; f_Constraint_conSpan = dtb__591; f_Constraint_conDepth = dtb__592 } -> dtb__587
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Elab/Types.vuna"
let v_conKind = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__593; f_Constraint_conKind = dtb__594; f_Constraint_conMeta = dtb__595; f_Constraint_conDom = dtb__596; f_Constraint_conSpan = dtb__597; f_Constraint_conDepth = dtb__598 } -> dtb__594
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Elab/Types.vuna"
let v_conMeta = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__599; f_Constraint_conKind = dtb__600; f_Constraint_conMeta = dtb__601; f_Constraint_conDom = dtb__602; f_Constraint_conSpan = dtb__603; f_Constraint_conDepth = dtb__604 } -> dtb__601
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Elab/Types.vuna"
let v_conDom = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__605; f_Constraint_conKind = dtb__606; f_Constraint_conMeta = dtb__607; f_Constraint_conDom = dtb__608; f_Constraint_conSpan = dtb__609; f_Constraint_conDepth = dtb__610 } -> dtb__608
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Compiler/Elab/Types.vuna"
let v_conSpan = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__611; f_Constraint_conKind = dtb__612; f_Constraint_conMeta = dtb__613; f_Constraint_conDom = dtb__614; f_Constraint_conSpan = dtb__615; f_Constraint_conDepth = dtb__616 } -> dtb__615
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Elab/Types.vuna"
let v_conDepth = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__617; f_Constraint_conKind = dtb__618; f_Constraint_conMeta = dtb__619; f_Constraint_conDom = dtb__620; f_Constraint_conSpan = dtb__621; f_Constraint_conDepth = dtb__622 } -> dtb__622
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Elab/Types.vuna"
let v_pqItems = (fun (p : t_PendQueue) -> (match p with
  | { f_PendQueue_pqItems = dtb__623 } -> dtb__623
  | _ -> failwith "DT: impossible branch"
))

# 239 "Vuna/Compiler/Elab/Types.vuna"
let v_iaNext = (fun (p : t_IdAlloc) -> (match p with
  | { f_IdAlloc_iaNext = dtb__624 } -> dtb__624
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Elab/Types.vuna"
let v_rtTried = (fun (p : t_RetryTbl) -> (match p with
  | { f_RetryTbl_rtTried = dtb__625 } -> dtb__625
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vuna/Compiler/Elab/Types.vuna"
let v_pmNext = (fun (p : t_PassMarker) -> (match p with
  | { f_PassMarker_pmNext = dtb__626; f_PassMarker_pmSols = dtb__627 } -> dtb__626
  | _ -> failwith "DT: impossible branch"
))

# 250 "Vuna/Compiler/Elab/Types.vuna"
let v_pmSols = (fun (p : t_PassMarker) -> (match p with
  | { f_PassMarker_pmNext = dtb__628; f_PassMarker_pmSols = dtb__629 } -> dtb__629
  | _ -> failwith "DT: impossible branch"
))

# 256 "Vuna/Compiler/Elab/Types.vuna"
let v_csPending = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__630; f_ConstraintStore_csIds = dtb__631; f_ConstraintStore_csRetry = dtb__632; f_ConstraintStore_csPass = dtb__633 } -> dtb__630
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Elab/Types.vuna"
let v_csIds = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__634; f_ConstraintStore_csIds = dtb__635; f_ConstraintStore_csRetry = dtb__636; f_ConstraintStore_csPass = dtb__637 } -> dtb__635
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vuna/Compiler/Elab/Types.vuna"
let v_csRetry = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__638; f_ConstraintStore_csIds = dtb__639; f_ConstraintStore_csRetry = dtb__640; f_ConstraintStore_csPass = dtb__641 } -> dtb__640
  | _ -> failwith "DT: impossible branch"
))

# 259 "Vuna/Compiler/Elab/Types.vuna"
let v_csPass = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__642; f_ConstraintStore_csIds = dtb__643; f_ConstraintStore_csRetry = dtb__644; f_ConstraintStore_csPass = dtb__645 } -> dtb__645
  | _ -> failwith "DT: impossible branch"
))

# 342 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNext = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__646; f_Ec_ecSols = dtb__647; f_Ec_ecDefsRev = dtb__648; f_Ec_ecDatas = dtb__649; f_Ec_ecDataTbl = dtb__650; f_Ec_ecDepthOfMeta = dtb__651; f_Ec_ecGoals = dtb__652; f_Ec_ecLocals = dtb__653; f_Ec_ecCollectLocals = dtb__654; f_Ec_ecInsts = dtb__655; f_Ec_ecClasses = dtb__656; f_Ec_ecConstraints = dtb__657; f_Ec_ecDefTbl = dtb__658; f_Ec_ecGlobalsTbl = dtb__659; f_Ec_ecSolTbl = dtb__660; f_Ec_ecDepthTbl = dtb__661; f_Ec_ecGlobalsComplete = dtb__662; f_Ec_ecClausesTbl = dtb__663; f_Ec_ecCtorTbl = dtb__664; f_Ec_ecCtorFamily = dtb__665; f_Ec_ecHasLinear = dtb__666; f_Ec_ecMetaSpans = dtb__667; f_Ec_ecUseSpans = dtb__668; f_Ec_ecWarnings = dtb__669; f_Ec_ecCounters = dtb__670; f_Ec_ecErrors = dtb__671 } -> dtb__646
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSols = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__672; f_Ec_ecSols = dtb__673; f_Ec_ecDefsRev = dtb__674; f_Ec_ecDatas = dtb__675; f_Ec_ecDataTbl = dtb__676; f_Ec_ecDepthOfMeta = dtb__677; f_Ec_ecGoals = dtb__678; f_Ec_ecLocals = dtb__679; f_Ec_ecCollectLocals = dtb__680; f_Ec_ecInsts = dtb__681; f_Ec_ecClasses = dtb__682; f_Ec_ecConstraints = dtb__683; f_Ec_ecDefTbl = dtb__684; f_Ec_ecGlobalsTbl = dtb__685; f_Ec_ecSolTbl = dtb__686; f_Ec_ecDepthTbl = dtb__687; f_Ec_ecGlobalsComplete = dtb__688; f_Ec_ecClausesTbl = dtb__689; f_Ec_ecCtorTbl = dtb__690; f_Ec_ecCtorFamily = dtb__691; f_Ec_ecHasLinear = dtb__692; f_Ec_ecMetaSpans = dtb__693; f_Ec_ecUseSpans = dtb__694; f_Ec_ecWarnings = dtb__695; f_Ec_ecCounters = dtb__696; f_Ec_ecErrors = dtb__697 } -> dtb__673
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefsRev = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__698; f_Ec_ecSols = dtb__699; f_Ec_ecDefsRev = dtb__700; f_Ec_ecDatas = dtb__701; f_Ec_ecDataTbl = dtb__702; f_Ec_ecDepthOfMeta = dtb__703; f_Ec_ecGoals = dtb__704; f_Ec_ecLocals = dtb__705; f_Ec_ecCollectLocals = dtb__706; f_Ec_ecInsts = dtb__707; f_Ec_ecClasses = dtb__708; f_Ec_ecConstraints = dtb__709; f_Ec_ecDefTbl = dtb__710; f_Ec_ecGlobalsTbl = dtb__711; f_Ec_ecSolTbl = dtb__712; f_Ec_ecDepthTbl = dtb__713; f_Ec_ecGlobalsComplete = dtb__714; f_Ec_ecClausesTbl = dtb__715; f_Ec_ecCtorTbl = dtb__716; f_Ec_ecCtorFamily = dtb__717; f_Ec_ecHasLinear = dtb__718; f_Ec_ecMetaSpans = dtb__719; f_Ec_ecUseSpans = dtb__720; f_Ec_ecWarnings = dtb__721; f_Ec_ecCounters = dtb__722; f_Ec_ecErrors = dtb__723 } -> dtb__700
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDatas = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__724; f_Ec_ecSols = dtb__725; f_Ec_ecDefsRev = dtb__726; f_Ec_ecDatas = dtb__727; f_Ec_ecDataTbl = dtb__728; f_Ec_ecDepthOfMeta = dtb__729; f_Ec_ecGoals = dtb__730; f_Ec_ecLocals = dtb__731; f_Ec_ecCollectLocals = dtb__732; f_Ec_ecInsts = dtb__733; f_Ec_ecClasses = dtb__734; f_Ec_ecConstraints = dtb__735; f_Ec_ecDefTbl = dtb__736; f_Ec_ecGlobalsTbl = dtb__737; f_Ec_ecSolTbl = dtb__738; f_Ec_ecDepthTbl = dtb__739; f_Ec_ecGlobalsComplete = dtb__740; f_Ec_ecClausesTbl = dtb__741; f_Ec_ecCtorTbl = dtb__742; f_Ec_ecCtorFamily = dtb__743; f_Ec_ecHasLinear = dtb__744; f_Ec_ecMetaSpans = dtb__745; f_Ec_ecUseSpans = dtb__746; f_Ec_ecWarnings = dtb__747; f_Ec_ecCounters = dtb__748; f_Ec_ecErrors = dtb__749 } -> dtb__727
  | _ -> failwith "DT: impossible branch"
))

# 347 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDataTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__750; f_Ec_ecSols = dtb__751; f_Ec_ecDefsRev = dtb__752; f_Ec_ecDatas = dtb__753; f_Ec_ecDataTbl = dtb__754; f_Ec_ecDepthOfMeta = dtb__755; f_Ec_ecGoals = dtb__756; f_Ec_ecLocals = dtb__757; f_Ec_ecCollectLocals = dtb__758; f_Ec_ecInsts = dtb__759; f_Ec_ecClasses = dtb__760; f_Ec_ecConstraints = dtb__761; f_Ec_ecDefTbl = dtb__762; f_Ec_ecGlobalsTbl = dtb__763; f_Ec_ecSolTbl = dtb__764; f_Ec_ecDepthTbl = dtb__765; f_Ec_ecGlobalsComplete = dtb__766; f_Ec_ecClausesTbl = dtb__767; f_Ec_ecCtorTbl = dtb__768; f_Ec_ecCtorFamily = dtb__769; f_Ec_ecHasLinear = dtb__770; f_Ec_ecMetaSpans = dtb__771; f_Ec_ecUseSpans = dtb__772; f_Ec_ecWarnings = dtb__773; f_Ec_ecCounters = dtb__774; f_Ec_ecErrors = dtb__775 } -> dtb__754
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthOfMeta = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__776; f_Ec_ecSols = dtb__777; f_Ec_ecDefsRev = dtb__778; f_Ec_ecDatas = dtb__779; f_Ec_ecDataTbl = dtb__780; f_Ec_ecDepthOfMeta = dtb__781; f_Ec_ecGoals = dtb__782; f_Ec_ecLocals = dtb__783; f_Ec_ecCollectLocals = dtb__784; f_Ec_ecInsts = dtb__785; f_Ec_ecClasses = dtb__786; f_Ec_ecConstraints = dtb__787; f_Ec_ecDefTbl = dtb__788; f_Ec_ecGlobalsTbl = dtb__789; f_Ec_ecSolTbl = dtb__790; f_Ec_ecDepthTbl = dtb__791; f_Ec_ecGlobalsComplete = dtb__792; f_Ec_ecClausesTbl = dtb__793; f_Ec_ecCtorTbl = dtb__794; f_Ec_ecCtorFamily = dtb__795; f_Ec_ecHasLinear = dtb__796; f_Ec_ecMetaSpans = dtb__797; f_Ec_ecUseSpans = dtb__798; f_Ec_ecWarnings = dtb__799; f_Ec_ecCounters = dtb__800; f_Ec_ecErrors = dtb__801 } -> dtb__781
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGoals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__802; f_Ec_ecSols = dtb__803; f_Ec_ecDefsRev = dtb__804; f_Ec_ecDatas = dtb__805; f_Ec_ecDataTbl = dtb__806; f_Ec_ecDepthOfMeta = dtb__807; f_Ec_ecGoals = dtb__808; f_Ec_ecLocals = dtb__809; f_Ec_ecCollectLocals = dtb__810; f_Ec_ecInsts = dtb__811; f_Ec_ecClasses = dtb__812; f_Ec_ecConstraints = dtb__813; f_Ec_ecDefTbl = dtb__814; f_Ec_ecGlobalsTbl = dtb__815; f_Ec_ecSolTbl = dtb__816; f_Ec_ecDepthTbl = dtb__817; f_Ec_ecGlobalsComplete = dtb__818; f_Ec_ecClausesTbl = dtb__819; f_Ec_ecCtorTbl = dtb__820; f_Ec_ecCtorFamily = dtb__821; f_Ec_ecHasLinear = dtb__822; f_Ec_ecMetaSpans = dtb__823; f_Ec_ecUseSpans = dtb__824; f_Ec_ecWarnings = dtb__825; f_Ec_ecCounters = dtb__826; f_Ec_ecErrors = dtb__827 } -> dtb__808
  | _ -> failwith "DT: impossible branch"
))

# 451 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddGoal = (fun (ec : t_Ec) (g : t_DtGoal) -> { ec with f_Ec_ecGoals = ((B_dData_dList.v_append (v_ecGoals ec)) (B_dData_dList.C_List__x58__x58_ (g, B_dData_dList.C_List_Nil))) })

# 351 "Vuna/Compiler/Elab/Types.vuna"
let v_ecLocals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__828; f_Ec_ecSols = dtb__829; f_Ec_ecDefsRev = dtb__830; f_Ec_ecDatas = dtb__831; f_Ec_ecDataTbl = dtb__832; f_Ec_ecDepthOfMeta = dtb__833; f_Ec_ecGoals = dtb__834; f_Ec_ecLocals = dtb__835; f_Ec_ecCollectLocals = dtb__836; f_Ec_ecInsts = dtb__837; f_Ec_ecClasses = dtb__838; f_Ec_ecConstraints = dtb__839; f_Ec_ecDefTbl = dtb__840; f_Ec_ecGlobalsTbl = dtb__841; f_Ec_ecSolTbl = dtb__842; f_Ec_ecDepthTbl = dtb__843; f_Ec_ecGlobalsComplete = dtb__844; f_Ec_ecClausesTbl = dtb__845; f_Ec_ecCtorTbl = dtb__846; f_Ec_ecCtorFamily = dtb__847; f_Ec_ecHasLinear = dtb__848; f_Ec_ecMetaSpans = dtb__849; f_Ec_ecUseSpans = dtb__850; f_Ec_ecWarnings = dtb__851; f_Ec_ecCounters = dtb__852; f_Ec_ecErrors = dtb__853 } -> dtb__835
  | _ -> failwith "DT: impossible branch"
))

# 561 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddLocal = (fun (ec : t_Ec) (b : t_DtLocalBind) -> { ec with f_Ec_ecLocals = (B_dData_dList.C_List__x58__x58_ (b, (v_ecLocals ec))) })

# 566 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRecordBinder = (fun (name : string) (sp : Base_dSource.t_Span) (ctx : t_Ctx) (ec : t_Ec) -> (if (B_dData_dBool.v_not (ec).f_Ec_ecCollectLocals) then ec else (if (if (if (name = "") then true else (name = "_")) then true else (Base_dSource.v_isSpanEmpty sp)) then ec else (let nd_uscrut4 = (ctx).f_Ctx_ctxItems in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__854, dtb__855) -> (match dtb__854 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__856; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__857 } -> ((v_ecAddLocal ec) { f_DtLocalBind_dtLocalBindName = name; f_DtLocalBind_dtLocalBindSpan = sp; f_DtLocalBind_dtLocalBindType = dtb__857; f_DtLocalBind_dtLocalBindCtx = (ctx).f_Ctx_ctxItems })
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ec
  | _ -> failwith "DT: impossible branch"
)))))

# 353 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCollectLocals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__858; f_Ec_ecSols = dtb__859; f_Ec_ecDefsRev = dtb__860; f_Ec_ecDatas = dtb__861; f_Ec_ecDataTbl = dtb__862; f_Ec_ecDepthOfMeta = dtb__863; f_Ec_ecGoals = dtb__864; f_Ec_ecLocals = dtb__865; f_Ec_ecCollectLocals = dtb__866; f_Ec_ecInsts = dtb__867; f_Ec_ecClasses = dtb__868; f_Ec_ecConstraints = dtb__869; f_Ec_ecDefTbl = dtb__870; f_Ec_ecGlobalsTbl = dtb__871; f_Ec_ecSolTbl = dtb__872; f_Ec_ecDepthTbl = dtb__873; f_Ec_ecGlobalsComplete = dtb__874; f_Ec_ecClausesTbl = dtb__875; f_Ec_ecCtorTbl = dtb__876; f_Ec_ecCtorFamily = dtb__877; f_Ec_ecHasLinear = dtb__878; f_Ec_ecMetaSpans = dtb__879; f_Ec_ecUseSpans = dtb__880; f_Ec_ecWarnings = dtb__881; f_Ec_ecCounters = dtb__882; f_Ec_ecErrors = dtb__883 } -> dtb__866
  | _ -> failwith "DT: impossible branch"
))

# 355 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInsts = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__884; f_Ec_ecSols = dtb__885; f_Ec_ecDefsRev = dtb__886; f_Ec_ecDatas = dtb__887; f_Ec_ecDataTbl = dtb__888; f_Ec_ecDepthOfMeta = dtb__889; f_Ec_ecGoals = dtb__890; f_Ec_ecLocals = dtb__891; f_Ec_ecCollectLocals = dtb__892; f_Ec_ecInsts = dtb__893; f_Ec_ecClasses = dtb__894; f_Ec_ecConstraints = dtb__895; f_Ec_ecDefTbl = dtb__896; f_Ec_ecGlobalsTbl = dtb__897; f_Ec_ecSolTbl = dtb__898; f_Ec_ecDepthTbl = dtb__899; f_Ec_ecGlobalsComplete = dtb__900; f_Ec_ecClausesTbl = dtb__901; f_Ec_ecCtorTbl = dtb__902; f_Ec_ecCtorFamily = dtb__903; f_Ec_ecHasLinear = dtb__904; f_Ec_ecMetaSpans = dtb__905; f_Ec_ecUseSpans = dtb__906; f_Ec_ecWarnings = dtb__907; f_Ec_ecCounters = dtb__908; f_Ec_ecErrors = dtb__909 } -> dtb__893
  | _ -> failwith "DT: impossible branch"
))

# 466 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInstRaw = (fun (ec : t_Ec) (i : t_DtInst) -> { ec with f_Ec_ecInsts = ((v_instStorePush (v_ecInsts ec)) i) })

# 454 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInst = (fun (ec : t_Ec) (i : t_DtInst) -> (if ((v_hasInstKey (i).f_DtInst_dtInstKey) (v_ecInstList ec)) then ec else ((v_ecAddInstRaw ec) i)))

# 356 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClasses = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__910; f_Ec_ecSols = dtb__911; f_Ec_ecDefsRev = dtb__912; f_Ec_ecDatas = dtb__913; f_Ec_ecDataTbl = dtb__914; f_Ec_ecDepthOfMeta = dtb__915; f_Ec_ecGoals = dtb__916; f_Ec_ecLocals = dtb__917; f_Ec_ecCollectLocals = dtb__918; f_Ec_ecInsts = dtb__919; f_Ec_ecClasses = dtb__920; f_Ec_ecConstraints = dtb__921; f_Ec_ecDefTbl = dtb__922; f_Ec_ecGlobalsTbl = dtb__923; f_Ec_ecSolTbl = dtb__924; f_Ec_ecDepthTbl = dtb__925; f_Ec_ecGlobalsComplete = dtb__926; f_Ec_ecClausesTbl = dtb__927; f_Ec_ecCtorTbl = dtb__928; f_Ec_ecCtorFamily = dtb__929; f_Ec_ecHasLinear = dtb__930; f_Ec_ecMetaSpans = dtb__931; f_Ec_ecUseSpans = dtb__932; f_Ec_ecWarnings = dtb__933; f_Ec_ecCounters = dtb__934; f_Ec_ecErrors = dtb__935 } -> dtb__920
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddClass = (fun (ec : t_Ec) (c : t_DtClass) -> { ec with f_Ec_ecClasses = ((B_dData_dList.v_append (v_ecClasses ec)) (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))) })

# 358 "Vuna/Compiler/Elab/Types.vuna"
let v_ecConstraints = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__936; f_Ec_ecSols = dtb__937; f_Ec_ecDefsRev = dtb__938; f_Ec_ecDatas = dtb__939; f_Ec_ecDataTbl = dtb__940; f_Ec_ecDepthOfMeta = dtb__941; f_Ec_ecGoals = dtb__942; f_Ec_ecLocals = dtb__943; f_Ec_ecCollectLocals = dtb__944; f_Ec_ecInsts = dtb__945; f_Ec_ecClasses = dtb__946; f_Ec_ecConstraints = dtb__947; f_Ec_ecDefTbl = dtb__948; f_Ec_ecGlobalsTbl = dtb__949; f_Ec_ecSolTbl = dtb__950; f_Ec_ecDepthTbl = dtb__951; f_Ec_ecGlobalsComplete = dtb__952; f_Ec_ecClausesTbl = dtb__953; f_Ec_ecCtorTbl = dtb__954; f_Ec_ecCtorFamily = dtb__955; f_Ec_ecHasLinear = dtb__956; f_Ec_ecMetaSpans = dtb__957; f_Ec_ecUseSpans = dtb__958; f_Ec_ecWarnings = dtb__959; f_Ec_ecCounters = dtb__960; f_Ec_ecErrors = dtb__961 } -> dtb__947
  | _ -> failwith "DT: impossible branch"
))

# 479 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingList = (fun (ec : t_Ec) -> (v_pendingListOf (v_queueOf (v_ecConstraints ec))))

# 483 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingCount = (fun (ec : t_Ec) -> (v_pendingCountOf (v_queueOf (v_ecConstraints ec))))

# 487 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNextConstraintId = (fun (ec : t_Ec) -> (v_idAllocNext (v_idsOf (v_ecConstraints ec))))

# 491 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPopPending = (fun (ec : t_Ec) -> (let nd_uscrut1 = (v_pendingPop (v_queueOf (v_ecConstraints ec))) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__962) -> (match dtb__962 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__963; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__964 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__963; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_ecPutConstraints ec) ((v_setQueue (v_ecConstraints ec)) dtb__964)) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 498 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPushPending = (fun (ec : t_Ec) (c : t_Constraint) -> (let cs = (v_ecConstraints ec) in ((v_ecPutConstraints ec) ((v_setQueue cs) ((v_pendingPush c) (v_queueOf cs))))))

# 505 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPending = (fun (ec : t_Ec) (pending2 : t_Constraint B_dData_dList.t_List) -> ((v_ecPutConstraints ec) ((v_setQueue (v_ecConstraints ec)) (v_pendingReplace pending2))))

# 510 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddConstraint = (fun (ec : t_Ec) (kind : t_ConstraintKind) (meta : int) (dom : Core_dTerm.t_Value) (span : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (depth : int) -> ((v_ecPutConstraints ec) ((((((v_storeAddConstraint (v_ecConstraints ec)) kind) meta) dom) span) depth)))

# 516 "Vuna/Compiler/Elab/Types.vuna"
let v_ecTriedAt = (fun (ec : t_Ec) (cid : int) -> ((v_retryLast cid) (v_retryOf (v_ecConstraints ec))))

# 520 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRecordTried = (fun (ec : t_Ec) (cid : int) (epoch : int) -> (let cs = (v_ecConstraints ec) in ((v_ecPutConstraints ec) ((v_setRetry cs) (((v_retryRecord cid) epoch) (v_retryOf cs))))))

# 359 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__965; f_Ec_ecSols = dtb__966; f_Ec_ecDefsRev = dtb__967; f_Ec_ecDatas = dtb__968; f_Ec_ecDataTbl = dtb__969; f_Ec_ecDepthOfMeta = dtb__970; f_Ec_ecGoals = dtb__971; f_Ec_ecLocals = dtb__972; f_Ec_ecCollectLocals = dtb__973; f_Ec_ecInsts = dtb__974; f_Ec_ecClasses = dtb__975; f_Ec_ecConstraints = dtb__976; f_Ec_ecDefTbl = dtb__977; f_Ec_ecGlobalsTbl = dtb__978; f_Ec_ecSolTbl = dtb__979; f_Ec_ecDepthTbl = dtb__980; f_Ec_ecGlobalsComplete = dtb__981; f_Ec_ecClausesTbl = dtb__982; f_Ec_ecCtorTbl = dtb__983; f_Ec_ecCtorFamily = dtb__984; f_Ec_ecHasLinear = dtb__985; f_Ec_ecMetaSpans = dtb__986; f_Ec_ecUseSpans = dtb__987; f_Ec_ecWarnings = dtb__988; f_Ec_ecCounters = dtb__989; f_Ec_ecErrors = dtb__990 } -> dtb__977
  | _ -> failwith "DT: impossible branch"
))

# 639 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddDef = (fun (ec : t_Ec) (d : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (let delta = (if ((v_memDataNameIn (B_dData_dTuple_dOps.v_firstOf d)) (v_ecDatas ec)) then (v_ecDefTbl ec) else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dTuple_dOps.v_firstOf d)) (B_dData_dTuple_dOps.v_secondOf d)) (v_ecDefTbl ec))) in { ec with f_Ec_ecDefsRev = (B_dData_dList.C_List__x58__x58_ (d, (v_ecDefsRev ec))); f_Ec_ecDefTbl = delta }))

# 649 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRemoveDefTbl = (fun (name : string) (ec : t_Ec) -> (let t = ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (v_ecDefTbl ec)) in { ec with f_Ec_ecDefTbl = t }))

# 360 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__991; f_Ec_ecSols = dtb__992; f_Ec_ecDefsRev = dtb__993; f_Ec_ecDatas = dtb__994; f_Ec_ecDataTbl = dtb__995; f_Ec_ecDepthOfMeta = dtb__996; f_Ec_ecGoals = dtb__997; f_Ec_ecLocals = dtb__998; f_Ec_ecCollectLocals = dtb__999; f_Ec_ecInsts = dtb__1000; f_Ec_ecClasses = dtb__1001; f_Ec_ecConstraints = dtb__1002; f_Ec_ecDefTbl = dtb__1003; f_Ec_ecGlobalsTbl = dtb__1004; f_Ec_ecSolTbl = dtb__1005; f_Ec_ecDepthTbl = dtb__1006; f_Ec_ecGlobalsComplete = dtb__1007; f_Ec_ecClausesTbl = dtb__1008; f_Ec_ecCtorTbl = dtb__1009; f_Ec_ecCtorFamily = dtb__1010; f_Ec_ecHasLinear = dtb__1011; f_Ec_ecMetaSpans = dtb__1012; f_Ec_ecUseSpans = dtb__1013; f_Ec_ecWarnings = dtb__1014; f_Ec_ecCounters = dtb__1015; f_Ec_ecErrors = dtb__1016 } -> dtb__1004
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1017; f_Ec_ecSols = dtb__1018; f_Ec_ecDefsRev = dtb__1019; f_Ec_ecDatas = dtb__1020; f_Ec_ecDataTbl = dtb__1021; f_Ec_ecDepthOfMeta = dtb__1022; f_Ec_ecGoals = dtb__1023; f_Ec_ecLocals = dtb__1024; f_Ec_ecCollectLocals = dtb__1025; f_Ec_ecInsts = dtb__1026; f_Ec_ecClasses = dtb__1027; f_Ec_ecConstraints = dtb__1028; f_Ec_ecDefTbl = dtb__1029; f_Ec_ecGlobalsTbl = dtb__1030; f_Ec_ecSolTbl = dtb__1031; f_Ec_ecDepthTbl = dtb__1032; f_Ec_ecGlobalsComplete = dtb__1033; f_Ec_ecClausesTbl = dtb__1034; f_Ec_ecCtorTbl = dtb__1035; f_Ec_ecCtorFamily = dtb__1036; f_Ec_ecHasLinear = dtb__1037; f_Ec_ecMetaSpans = dtb__1038; f_Ec_ecUseSpans = dtb__1039; f_Ec_ecWarnings = dtb__1040; f_Ec_ecCounters = dtb__1041; f_Ec_ecErrors = dtb__1042 } -> dtb__1031
  | _ -> failwith "DT: impossible branch"
))

# 585 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutSols = (fun (ec : t_Ec) (sols2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let delta = ((v_solsDelta (v_ecSols ec)) sols2) in (let soltbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) delta) (v_ecSolTbl ec)) in { ec with f_Ec_ecSols = sols2; f_Ec_ecSolTbl = soltbl2 })))

# 603 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsCountOf = (fun (ec : t_Ec) -> (B_dContainer_dHashMap.v_size (v_ecSolTbl ec)))

# 607 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPassMarker = (fun (ec : t_Ec) -> (let cs = (v_ecConstraints ec) in (let marker = { f_PassMarker_pmNext = (v_idAllocNext (v_idsOf cs)); f_PassMarker_pmSols = (v_ecSolsCountOf ec) } in ((v_ecPutConstraints ec) ((v_setPass cs) marker)))))

# 615 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDictPassIdle = (fun (ec : t_Ec) -> (let cs = (v_ecConstraints ec) in (((v_passIdle (v_passOf cs)) (v_idAllocNext (v_idsOf cs))) (v_ecSolsCountOf ec))))

# 362 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1043; f_Ec_ecSols = dtb__1044; f_Ec_ecDefsRev = dtb__1045; f_Ec_ecDatas = dtb__1046; f_Ec_ecDataTbl = dtb__1047; f_Ec_ecDepthOfMeta = dtb__1048; f_Ec_ecGoals = dtb__1049; f_Ec_ecLocals = dtb__1050; f_Ec_ecCollectLocals = dtb__1051; f_Ec_ecInsts = dtb__1052; f_Ec_ecClasses = dtb__1053; f_Ec_ecConstraints = dtb__1054; f_Ec_ecDefTbl = dtb__1055; f_Ec_ecGlobalsTbl = dtb__1056; f_Ec_ecSolTbl = dtb__1057; f_Ec_ecDepthTbl = dtb__1058; f_Ec_ecGlobalsComplete = dtb__1059; f_Ec_ecClausesTbl = dtb__1060; f_Ec_ecCtorTbl = dtb__1061; f_Ec_ecCtorFamily = dtb__1062; f_Ec_ecHasLinear = dtb__1063; f_Ec_ecMetaSpans = dtb__1064; f_Ec_ecUseSpans = dtb__1065; f_Ec_ecWarnings = dtb__1066; f_Ec_ecCounters = dtb__1067; f_Ec_ecErrors = dtb__1068 } -> dtb__1058
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsP = (fun (ec : t_Ec) -> (((Core_dTerm.v_solsOf (v_ecSolTbl ec)) (v_ecSols ec)) (v_ecDepthTbl ec)))

# 594 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutDepths = (fun (ec : t_Ec) (ds : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let tbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) ds) (v_ecDepthTbl ec)) in (let depths = ((B_dData_dList.v_append ds) (v_ecDepthOfMeta ec)) in { ec with f_Ec_ecDepthTbl = tbl; f_Ec_ecDepthOfMeta = depths })))

# 914 "Vuna/Compiler/Elab/Types.vuna"
let v_newMeta = (fun (ctx : t_Ctx) (ec : t_Ec) -> (let n = (v_ecNext ec) in (let d = (v_ctxDepth ctx) in (let dptbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) n) d) (v_ecDepthTbl ec)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TMeta (n)); B_dData_dTuple.f_Tuple2_t2_u1 = { ec with f_Ec_ecNext = (n + 1); f_Ec_ecDepthOfMeta = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = d }, (v_ecDepthOfMeta ec))); f_Ec_ecDepthTbl = dptbl2 } }))))

# 923 "Vuna/Compiler/Elab/Types.vuna"
let v_forceVal = (fun (ec : t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (v_ecDefTbl ec)) (v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 363 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsComplete = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1069; f_Ec_ecSols = dtb__1070; f_Ec_ecDefsRev = dtb__1071; f_Ec_ecDatas = dtb__1072; f_Ec_ecDataTbl = dtb__1073; f_Ec_ecDepthOfMeta = dtb__1074; f_Ec_ecGoals = dtb__1075; f_Ec_ecLocals = dtb__1076; f_Ec_ecCollectLocals = dtb__1077; f_Ec_ecInsts = dtb__1078; f_Ec_ecClasses = dtb__1079; f_Ec_ecConstraints = dtb__1080; f_Ec_ecDefTbl = dtb__1081; f_Ec_ecGlobalsTbl = dtb__1082; f_Ec_ecSolTbl = dtb__1083; f_Ec_ecDepthTbl = dtb__1084; f_Ec_ecGlobalsComplete = dtb__1085; f_Ec_ecClausesTbl = dtb__1086; f_Ec_ecCtorTbl = dtb__1087; f_Ec_ecCtorFamily = dtb__1088; f_Ec_ecHasLinear = dtb__1089; f_Ec_ecMetaSpans = dtb__1090; f_Ec_ecUseSpans = dtb__1091; f_Ec_ecWarnings = dtb__1092; f_Ec_ecCounters = dtb__1093; f_Ec_ecErrors = dtb__1094 } -> dtb__1085
  | _ -> failwith "DT: impossible branch"
))

# 364 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClausesTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1095; f_Ec_ecSols = dtb__1096; f_Ec_ecDefsRev = dtb__1097; f_Ec_ecDatas = dtb__1098; f_Ec_ecDataTbl = dtb__1099; f_Ec_ecDepthOfMeta = dtb__1100; f_Ec_ecGoals = dtb__1101; f_Ec_ecLocals = dtb__1102; f_Ec_ecCollectLocals = dtb__1103; f_Ec_ecInsts = dtb__1104; f_Ec_ecClasses = dtb__1105; f_Ec_ecConstraints = dtb__1106; f_Ec_ecDefTbl = dtb__1107; f_Ec_ecGlobalsTbl = dtb__1108; f_Ec_ecSolTbl = dtb__1109; f_Ec_ecDepthTbl = dtb__1110; f_Ec_ecGlobalsComplete = dtb__1111; f_Ec_ecClausesTbl = dtb__1112; f_Ec_ecCtorTbl = dtb__1113; f_Ec_ecCtorFamily = dtb__1114; f_Ec_ecHasLinear = dtb__1115; f_Ec_ecMetaSpans = dtb__1116; f_Ec_ecUseSpans = dtb__1117; f_Ec_ecWarnings = dtb__1118; f_Ec_ecCounters = dtb__1119; f_Ec_ecErrors = dtb__1120 } -> dtb__1112
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1121; f_Ec_ecSols = dtb__1122; f_Ec_ecDefsRev = dtb__1123; f_Ec_ecDatas = dtb__1124; f_Ec_ecDataTbl = dtb__1125; f_Ec_ecDepthOfMeta = dtb__1126; f_Ec_ecGoals = dtb__1127; f_Ec_ecLocals = dtb__1128; f_Ec_ecCollectLocals = dtb__1129; f_Ec_ecInsts = dtb__1130; f_Ec_ecClasses = dtb__1131; f_Ec_ecConstraints = dtb__1132; f_Ec_ecDefTbl = dtb__1133; f_Ec_ecGlobalsTbl = dtb__1134; f_Ec_ecSolTbl = dtb__1135; f_Ec_ecDepthTbl = dtb__1136; f_Ec_ecGlobalsComplete = dtb__1137; f_Ec_ecClausesTbl = dtb__1138; f_Ec_ecCtorTbl = dtb__1139; f_Ec_ecCtorFamily = dtb__1140; f_Ec_ecHasLinear = dtb__1141; f_Ec_ecMetaSpans = dtb__1142; f_Ec_ecUseSpans = dtb__1143; f_Ec_ecWarnings = dtb__1144; f_Ec_ecCounters = dtb__1145; f_Ec_ecErrors = dtb__1146 } -> dtb__1139
  | _ -> failwith "DT: impossible branch"
))

# 369 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorFamily = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1147; f_Ec_ecSols = dtb__1148; f_Ec_ecDefsRev = dtb__1149; f_Ec_ecDatas = dtb__1150; f_Ec_ecDataTbl = dtb__1151; f_Ec_ecDepthOfMeta = dtb__1152; f_Ec_ecGoals = dtb__1153; f_Ec_ecLocals = dtb__1154; f_Ec_ecCollectLocals = dtb__1155; f_Ec_ecInsts = dtb__1156; f_Ec_ecClasses = dtb__1157; f_Ec_ecConstraints = dtb__1158; f_Ec_ecDefTbl = dtb__1159; f_Ec_ecGlobalsTbl = dtb__1160; f_Ec_ecSolTbl = dtb__1161; f_Ec_ecDepthTbl = dtb__1162; f_Ec_ecGlobalsComplete = dtb__1163; f_Ec_ecClausesTbl = dtb__1164; f_Ec_ecCtorTbl = dtb__1165; f_Ec_ecCtorFamily = dtb__1166; f_Ec_ecHasLinear = dtb__1167; f_Ec_ecMetaSpans = dtb__1168; f_Ec_ecUseSpans = dtb__1169; f_Ec_ecWarnings = dtb__1170; f_Ec_ecCounters = dtb__1171; f_Ec_ecErrors = dtb__1172 } -> dtb__1166
  | _ -> failwith "DT: impossible branch"
))

# 371 "Vuna/Compiler/Elab/Types.vuna"
let v_ecHasLinear = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1173; f_Ec_ecSols = dtb__1174; f_Ec_ecDefsRev = dtb__1175; f_Ec_ecDatas = dtb__1176; f_Ec_ecDataTbl = dtb__1177; f_Ec_ecDepthOfMeta = dtb__1178; f_Ec_ecGoals = dtb__1179; f_Ec_ecLocals = dtb__1180; f_Ec_ecCollectLocals = dtb__1181; f_Ec_ecInsts = dtb__1182; f_Ec_ecClasses = dtb__1183; f_Ec_ecConstraints = dtb__1184; f_Ec_ecDefTbl = dtb__1185; f_Ec_ecGlobalsTbl = dtb__1186; f_Ec_ecSolTbl = dtb__1187; f_Ec_ecDepthTbl = dtb__1188; f_Ec_ecGlobalsComplete = dtb__1189; f_Ec_ecClausesTbl = dtb__1190; f_Ec_ecCtorTbl = dtb__1191; f_Ec_ecCtorFamily = dtb__1192; f_Ec_ecHasLinear = dtb__1193; f_Ec_ecMetaSpans = dtb__1194; f_Ec_ecUseSpans = dtb__1195; f_Ec_ecWarnings = dtb__1196; f_Ec_ecCounters = dtb__1197; f_Ec_ecErrors = dtb__1198 } -> dtb__1193
  | _ -> failwith "DT: impossible branch"
))

# 701 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddData = (fun (ec : t_Ec) (d : t_DtData) -> (let ctortbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (v_dataCtorPairs d)) (v_ecCtorTbl ec)) in (let datatbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = d }, B_dData_dList.C_List_Nil))) (v_ecDataTbl ec)) in { ec with f_Ec_ecDatas = ((B_dData_dList.v_append (v_ecDatas ec)) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil))); f_Ec_ecDataTbl = datatbl2; f_Ec_ecCtorTbl = ctortbl2; f_Ec_ecCtorFamily = ((B_dData_dList.v_append (v_ecCtorFamily ec)) (B_dData_dList.C_List__x58__x58_ ((v_ctorFamilyEntryOf d), B_dData_dList.C_List_Nil))); f_Ec_ecHasLinear = (if (v_dtDataLinear d) then true else (v_ecHasLinear ec)) })))

# 373 "Vuna/Compiler/Elab/Types.vuna"
let v_ecMetaSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1199; f_Ec_ecSols = dtb__1200; f_Ec_ecDefsRev = dtb__1201; f_Ec_ecDatas = dtb__1202; f_Ec_ecDataTbl = dtb__1203; f_Ec_ecDepthOfMeta = dtb__1204; f_Ec_ecGoals = dtb__1205; f_Ec_ecLocals = dtb__1206; f_Ec_ecCollectLocals = dtb__1207; f_Ec_ecInsts = dtb__1208; f_Ec_ecClasses = dtb__1209; f_Ec_ecConstraints = dtb__1210; f_Ec_ecDefTbl = dtb__1211; f_Ec_ecGlobalsTbl = dtb__1212; f_Ec_ecSolTbl = dtb__1213; f_Ec_ecDepthTbl = dtb__1214; f_Ec_ecGlobalsComplete = dtb__1215; f_Ec_ecClausesTbl = dtb__1216; f_Ec_ecCtorTbl = dtb__1217; f_Ec_ecCtorFamily = dtb__1218; f_Ec_ecHasLinear = dtb__1219; f_Ec_ecMetaSpans = dtb__1220; f_Ec_ecUseSpans = dtb__1221; f_Ec_ecWarnings = dtb__1222; f_Ec_ecCounters = dtb__1223; f_Ec_ecErrors = dtb__1224 } -> dtb__1220
  | _ -> failwith "DT: impossible branch"
))

# 374 "Vuna/Compiler/Elab/Types.vuna"
let v_ecUseSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1225; f_Ec_ecSols = dtb__1226; f_Ec_ecDefsRev = dtb__1227; f_Ec_ecDatas = dtb__1228; f_Ec_ecDataTbl = dtb__1229; f_Ec_ecDepthOfMeta = dtb__1230; f_Ec_ecGoals = dtb__1231; f_Ec_ecLocals = dtb__1232; f_Ec_ecCollectLocals = dtb__1233; f_Ec_ecInsts = dtb__1234; f_Ec_ecClasses = dtb__1235; f_Ec_ecConstraints = dtb__1236; f_Ec_ecDefTbl = dtb__1237; f_Ec_ecGlobalsTbl = dtb__1238; f_Ec_ecSolTbl = dtb__1239; f_Ec_ecDepthTbl = dtb__1240; f_Ec_ecGlobalsComplete = dtb__1241; f_Ec_ecClausesTbl = dtb__1242; f_Ec_ecCtorTbl = dtb__1243; f_Ec_ecCtorFamily = dtb__1244; f_Ec_ecHasLinear = dtb__1245; f_Ec_ecMetaSpans = dtb__1246; f_Ec_ecUseSpans = dtb__1247; f_Ec_ecWarnings = dtb__1248; f_Ec_ecCounters = dtb__1249; f_Ec_ecErrors = dtb__1250 } -> dtb__1247
  | _ -> failwith "DT: impossible branch"
))

# 376 "Vuna/Compiler/Elab/Types.vuna"
let v_ecWarnings = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1251; f_Ec_ecSols = dtb__1252; f_Ec_ecDefsRev = dtb__1253; f_Ec_ecDatas = dtb__1254; f_Ec_ecDataTbl = dtb__1255; f_Ec_ecDepthOfMeta = dtb__1256; f_Ec_ecGoals = dtb__1257; f_Ec_ecLocals = dtb__1258; f_Ec_ecCollectLocals = dtb__1259; f_Ec_ecInsts = dtb__1260; f_Ec_ecClasses = dtb__1261; f_Ec_ecConstraints = dtb__1262; f_Ec_ecDefTbl = dtb__1263; f_Ec_ecGlobalsTbl = dtb__1264; f_Ec_ecSolTbl = dtb__1265; f_Ec_ecDepthTbl = dtb__1266; f_Ec_ecGlobalsComplete = dtb__1267; f_Ec_ecClausesTbl = dtb__1268; f_Ec_ecCtorTbl = dtb__1269; f_Ec_ecCtorFamily = dtb__1270; f_Ec_ecHasLinear = dtb__1271; f_Ec_ecMetaSpans = dtb__1272; f_Ec_ecUseSpans = dtb__1273; f_Ec_ecWarnings = dtb__1274; f_Ec_ecCounters = dtb__1275; f_Ec_ecErrors = dtb__1276 } -> dtb__1274
  | _ -> failwith "DT: impossible branch"
))

# 745 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddWarning = (fun (ec : t_Ec) (d : Base_dDiag.t_Diagnostic) -> ((v_ecPutWarnings ec) ((B_dData_dList.v_append (v_ecWarnings ec)) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil)))))

# 379 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCounters = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1277; f_Ec_ecSols = dtb__1278; f_Ec_ecDefsRev = dtb__1279; f_Ec_ecDatas = dtb__1280; f_Ec_ecDataTbl = dtb__1281; f_Ec_ecDepthOfMeta = dtb__1282; f_Ec_ecGoals = dtb__1283; f_Ec_ecLocals = dtb__1284; f_Ec_ecCollectLocals = dtb__1285; f_Ec_ecInsts = dtb__1286; f_Ec_ecClasses = dtb__1287; f_Ec_ecConstraints = dtb__1288; f_Ec_ecDefTbl = dtb__1289; f_Ec_ecGlobalsTbl = dtb__1290; f_Ec_ecSolTbl = dtb__1291; f_Ec_ecDepthTbl = dtb__1292; f_Ec_ecGlobalsComplete = dtb__1293; f_Ec_ecClausesTbl = dtb__1294; f_Ec_ecCtorTbl = dtb__1295; f_Ec_ecCtorFamily = dtb__1296; f_Ec_ecHasLinear = dtb__1297; f_Ec_ecMetaSpans = dtb__1298; f_Ec_ecUseSpans = dtb__1299; f_Ec_ecWarnings = dtb__1300; f_Ec_ecCounters = dtb__1301; f_Ec_ecErrors = dtb__1302 } -> dtb__1301
  | _ -> failwith "DT: impossible branch"
))

# 749 "Vuna/Compiler/Elab/Types.vuna"
let v_ecBump = (fun (ec : t_Ec) (k : string) -> { ec with f_Ec_ecCounters = (B_dData_dList.C_List__x58__x58_ (k, (v_ecCounters ec))) })

# 381 "Vuna/Compiler/Elab/Types.vuna"
let v_ecErrors = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1303; f_Ec_ecSols = dtb__1304; f_Ec_ecDefsRev = dtb__1305; f_Ec_ecDatas = dtb__1306; f_Ec_ecDataTbl = dtb__1307; f_Ec_ecDepthOfMeta = dtb__1308; f_Ec_ecGoals = dtb__1309; f_Ec_ecLocals = dtb__1310; f_Ec_ecCollectLocals = dtb__1311; f_Ec_ecInsts = dtb__1312; f_Ec_ecClasses = dtb__1313; f_Ec_ecConstraints = dtb__1314; f_Ec_ecDefTbl = dtb__1315; f_Ec_ecGlobalsTbl = dtb__1316; f_Ec_ecSolTbl = dtb__1317; f_Ec_ecDepthTbl = dtb__1318; f_Ec_ecGlobalsComplete = dtb__1319; f_Ec_ecClausesTbl = dtb__1320; f_Ec_ecCtorTbl = dtb__1321; f_Ec_ecCtorFamily = dtb__1322; f_Ec_ecHasLinear = dtb__1323; f_Ec_ecMetaSpans = dtb__1324; f_Ec_ecUseSpans = dtb__1325; f_Ec_ecWarnings = dtb__1326; f_Ec_ecCounters = dtb__1327; f_Ec_ecErrors = dtb__1328 } -> dtb__1328
  | _ -> failwith "DT: impossible branch"
))

# 753 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddError = (fun (ec : t_Ec) (d : Base_dDiag.t_Diagnostic) -> { ec with f_Ec_ecErrors = (B_dData_dList.C_List__x58__x58_ (d, (v_ecErrors ec))) })

# 770 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxItems = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1329; f_Ctx_ctxEnvF = dtb__1330; f_Ctx_ctxRefVals = dtb__1331; f_Ctx_ctxDepthF = dtb__1332; f_Ctx_ctxEnvRF = dtb__1333 } -> dtb__1329
  | _ -> failwith "DT: impossible branch"
))

# 771 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1334; f_Ctx_ctxEnvF = dtb__1335; f_Ctx_ctxRefVals = dtb__1336; f_Ctx_ctxDepthF = dtb__1337; f_Ctx_ctxEnvRF = dtb__1338 } -> dtb__1335
  | _ -> failwith "DT: impossible branch"
))

# 772 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefVals = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1339; f_Ctx_ctxEnvF = dtb__1340; f_Ctx_ctxRefVals = dtb__1341; f_Ctx_ctxDepthF = dtb__1342; f_Ctx_ctxEnvRF = dtb__1343 } -> dtb__1341
  | _ -> failwith "DT: impossible branch"
))

# 775 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepthF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1344; f_Ctx_ctxEnvF = dtb__1345; f_Ctx_ctxRefVals = dtb__1346; f_Ctx_ctxDepthF = dtb__1347; f_Ctx_ctxEnvRF = dtb__1348 } -> dtb__1347
  | _ -> failwith "DT: impossible branch"
))

# 777 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvRF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1349; f_Ctx_ctxEnvF = dtb__1350; f_Ctx_ctxRefVals = dtb__1351; f_Ctx_ctxDepthF = dtb__1352; f_Ctx_ctxEnvRF = dtb__1353 } -> dtb__1353
  | _ -> failwith "DT: impossible branch"
))

# 930 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDatas = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1354; f_DtProgram_dtProgDefs = dtb__1355; f_DtProgram_dtProgGoals = dtb__1356; f_DtProgram_dtProgSols = dtb__1357; f_DtProgram_dtProgGlobals = dtb__1358; f_DtProgram_dtProgInsts = dtb__1359; f_DtProgram_dtProgClasses = dtb__1360; f_DtProgram_dtProgNext = dtb__1361; f_DtProgram_dtProgDepths = dtb__1362; f_DtProgram_dtProgWarnings = dtb__1363 } -> dtb__1354
  | _ -> failwith "DT: impossible branch"
))

# 931 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDefs = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1364; f_DtProgram_dtProgDefs = dtb__1365; f_DtProgram_dtProgGoals = dtb__1366; f_DtProgram_dtProgSols = dtb__1367; f_DtProgram_dtProgGlobals = dtb__1368; f_DtProgram_dtProgInsts = dtb__1369; f_DtProgram_dtProgClasses = dtb__1370; f_DtProgram_dtProgNext = dtb__1371; f_DtProgram_dtProgDepths = dtb__1372; f_DtProgram_dtProgWarnings = dtb__1373 } -> dtb__1365
  | _ -> failwith "DT: impossible branch"
))

# 932 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGoals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1374; f_DtProgram_dtProgDefs = dtb__1375; f_DtProgram_dtProgGoals = dtb__1376; f_DtProgram_dtProgSols = dtb__1377; f_DtProgram_dtProgGlobals = dtb__1378; f_DtProgram_dtProgInsts = dtb__1379; f_DtProgram_dtProgClasses = dtb__1380; f_DtProgram_dtProgNext = dtb__1381; f_DtProgram_dtProgDepths = dtb__1382; f_DtProgram_dtProgWarnings = dtb__1383 } -> dtb__1376
  | _ -> failwith "DT: impossible branch"
))

# 933 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgSols = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1384; f_DtProgram_dtProgDefs = dtb__1385; f_DtProgram_dtProgGoals = dtb__1386; f_DtProgram_dtProgSols = dtb__1387; f_DtProgram_dtProgGlobals = dtb__1388; f_DtProgram_dtProgInsts = dtb__1389; f_DtProgram_dtProgClasses = dtb__1390; f_DtProgram_dtProgNext = dtb__1391; f_DtProgram_dtProgDepths = dtb__1392; f_DtProgram_dtProgWarnings = dtb__1393 } -> dtb__1387
  | _ -> failwith "DT: impossible branch"
))

# 934 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGlobals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1394; f_DtProgram_dtProgDefs = dtb__1395; f_DtProgram_dtProgGoals = dtb__1396; f_DtProgram_dtProgSols = dtb__1397; f_DtProgram_dtProgGlobals = dtb__1398; f_DtProgram_dtProgInsts = dtb__1399; f_DtProgram_dtProgClasses = dtb__1400; f_DtProgram_dtProgNext = dtb__1401; f_DtProgram_dtProgDepths = dtb__1402; f_DtProgram_dtProgWarnings = dtb__1403 } -> dtb__1398
  | _ -> failwith "DT: impossible branch"
))

# 935 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgInsts = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1404; f_DtProgram_dtProgDefs = dtb__1405; f_DtProgram_dtProgGoals = dtb__1406; f_DtProgram_dtProgSols = dtb__1407; f_DtProgram_dtProgGlobals = dtb__1408; f_DtProgram_dtProgInsts = dtb__1409; f_DtProgram_dtProgClasses = dtb__1410; f_DtProgram_dtProgNext = dtb__1411; f_DtProgram_dtProgDepths = dtb__1412; f_DtProgram_dtProgWarnings = dtb__1413 } -> dtb__1409
  | _ -> failwith "DT: impossible branch"
))

# 936 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgClasses = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1414; f_DtProgram_dtProgDefs = dtb__1415; f_DtProgram_dtProgGoals = dtb__1416; f_DtProgram_dtProgSols = dtb__1417; f_DtProgram_dtProgGlobals = dtb__1418; f_DtProgram_dtProgInsts = dtb__1419; f_DtProgram_dtProgClasses = dtb__1420; f_DtProgram_dtProgNext = dtb__1421; f_DtProgram_dtProgDepths = dtb__1422; f_DtProgram_dtProgWarnings = dtb__1423 } -> dtb__1420
  | _ -> failwith "DT: impossible branch"
))

# 937 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgNext = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1424; f_DtProgram_dtProgDefs = dtb__1425; f_DtProgram_dtProgGoals = dtb__1426; f_DtProgram_dtProgSols = dtb__1427; f_DtProgram_dtProgGlobals = dtb__1428; f_DtProgram_dtProgInsts = dtb__1429; f_DtProgram_dtProgClasses = dtb__1430; f_DtProgram_dtProgNext = dtb__1431; f_DtProgram_dtProgDepths = dtb__1432; f_DtProgram_dtProgWarnings = dtb__1433 } -> dtb__1431
  | _ -> failwith "DT: impossible branch"
))

# 938 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDepths = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1434; f_DtProgram_dtProgDefs = dtb__1435; f_DtProgram_dtProgGoals = dtb__1436; f_DtProgram_dtProgSols = dtb__1437; f_DtProgram_dtProgGlobals = dtb__1438; f_DtProgram_dtProgInsts = dtb__1439; f_DtProgram_dtProgClasses = dtb__1440; f_DtProgram_dtProgNext = dtb__1441; f_DtProgram_dtProgDepths = dtb__1442; f_DtProgram_dtProgWarnings = dtb__1443 } -> dtb__1442
  | _ -> failwith "DT: impossible branch"
))

# 940 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgWarnings = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1444; f_DtProgram_dtProgDefs = dtb__1445; f_DtProgram_dtProgGoals = dtb__1446; f_DtProgram_dtProgSols = dtb__1447; f_DtProgram_dtProgGlobals = dtb__1448; f_DtProgram_dtProgInsts = dtb__1449; f_DtProgram_dtProgClasses = dtb__1450; f_DtProgram_dtProgNext = dtb__1451; f_DtProgram_dtProgDepths = dtb__1452; f_DtProgram_dtProgWarnings = dtb__1453 } -> dtb__1453
  | _ -> failwith "DT: impossible branch"
))
