open Vuna_runtime
type t_DtDef = C_DtDef_DtDef of (string) * (Core_dTerm.t_Term) * (Core_dTerm.t_Term) * (Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) | C_DtDef_DtAxiom of (string) * (Core_dTerm.t_Term) * (Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) | C_DtDef_DtExtern of (string) * (Core_dTerm.t_Term) * (string) * (Base_dLoc.t_Span B_dData_dMaybe.t_Maybe)
and t_DtCtor = { f_DtCtor_dtCtorName : string; f_DtCtor_dtCtorFamily : string; f_DtCtor_dtCtorTelescope : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_DtCtor_dtCtorType : Core_dTerm.t_Term; f_DtCtor_dtCtorSpan : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe }
and t_DtFieldMeta = { f_DtFieldMeta_dtFieldName : string; f_DtFieldMeta_dtFieldIndex : int; f_DtFieldMeta_dtFieldType : Core_dTerm.t_Term }
and t_DtData = { f_DtData_dtDataName : string; f_DtData_dtDataParams : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_DtData_dtDataCtors : t_DtCtor Vuna_dCore.t_List; f_DtData_dtDataKind : Core_dTerm.t_Term; f_DtData_dtDataViaClasses : string Vuna_dCore.t_List; f_DtData_dtDataLinear : bool; f_DtData_dtDataNewtype : bool; f_DtData_dtDataFields : t_DtFieldMeta Vuna_dCore.t_List; f_DtData_dtDataIsRecord : bool }
and t_DtGoal = { f_DtGoal_dtGoalMeta : int; f_DtGoal_dtGoalSpan : Base_dLoc.t_Span; f_DtGoal_dtGoalType : Core_dTerm.t_Value; f_DtGoal_dtGoalCtx : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_DtGoal_dtGoalName : string }
and t_DtLocalBind = { f_DtLocalBind_dtLocalBindName : string; f_DtLocalBind_dtLocalBindSpan : Base_dLoc.t_Span; f_DtLocalBind_dtLocalBindType : Core_dTerm.t_Term; f_DtLocalBind_dtLocalBindCtx : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List }
and t_DtSplit = C_DtSplit_DtSplitData of ((string, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) | C_DtSplit_DtSplitRecord of (string Vuna_dCore.t_List)
and t_DtClass = { f_DtClass_dtClassName : string; f_DtClass_dtClassParams : string Vuna_dCore.t_List; f_DtClass_dtClassSupers : Core_dTerm.t_Term Vuna_dCore.t_List; f_DtClass_dtClassMethods : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_DtClass_dtClassFieldTys : Core_dTerm.t_Term Vuna_dCore.t_List; f_DtClass_dtClassMethodSpans : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List }
and t_DtInst = { f_DtInst_dtInstName : string; f_DtInst_dtInstSym : string; f_DtInst_dtInstKey : string; f_DtInst_dtInstTele : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_DtInst_dtInstCtx : Core_dTerm.t_Term Vuna_dCore.t_List; f_DtInst_dtInstHead : Core_dTerm.t_Term; f_DtInst_dtInstSpan : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe }
and t_InstStore = { f_InstStore_instsList : t_DtInst Vuna_dCore.t_List; f_InstStore_instsByFamily : (string, t_DtInst Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap }
and t_ConstraintKind = C_ConstraintKind_CkDict | C_ConstraintKind_CkRow
and t_Constraint = { f_Constraint_conId : int; f_Constraint_conKind : t_ConstraintKind; f_Constraint_conMeta : int; f_Constraint_conDom : Core_dTerm.t_Value; f_Constraint_conSpan : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe; f_Constraint_conDepth : int }
and t_PendQueue = { f_PendQueue_pqItems : t_Constraint B_dContainer_dQueue.t_Queue }
and t_IdAlloc = { f_IdAlloc_iaNext : int }
and t_RetryTbl = { f_RetryTbl_rtTried : (int, int) B_dContainer_dHashMap.t_HashMap }
and t_PassMarker = { f_PassMarker_pmNext : int; f_PassMarker_pmSols : int }
and t_ConstraintStore = { f_ConstraintStore_csPending : t_PendQueue; f_ConstraintStore_csIds : t_IdAlloc; f_ConstraintStore_csRetry : t_RetryTbl; f_ConstraintStore_csPass : t_PassMarker }
and t_Ec = { f_Ec_ecNext : int; f_Ec_ecSols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_Ec_ecDefsRev : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_Ec_ecDatas : t_DtData Vuna_dCore.t_List; f_Ec_ecDataTbl : (string, t_DtData) B_dContainer_dHashMap.t_HashMap; f_Ec_ecDepthRuns : (int, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_Ec_ecGoals : t_DtGoal Vuna_dCore.t_List; f_Ec_ecLocals : t_DtLocalBind Vuna_dCore.t_List; f_Ec_ecCollectLocals : bool; f_Ec_ecInsts : t_InstStore; f_Ec_ecClasses : t_DtClass Vuna_dCore.t_List; f_Ec_ecConstraints : t_ConstraintStore; f_Ec_ecDefTbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap; f_Ec_ecGlobalsTbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap; f_Ec_ecSolTbl : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap; f_Ec_ecGlobalsComplete : bool; f_Ec_ecClausesTbl : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap; f_Ec_ecCtorTbl : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap; f_Ec_ecCtorFamily : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List; f_Ec_ecHasLinear : bool; f_Ec_ecMetaSpans : (int, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_Ec_ecUseSpans : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_Ec_ecWarnings : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List; f_Ec_ecCounters : string Vuna_dCore.t_List; f_Ec_ecErrors : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List }
and t_Ctx = { f_Ctx_ctxItems : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_Ctx_ctxEnvF : Core_dTerm.t_Value Vuna_dCore.t_List; f_Ctx_ctxRefVals : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_Ctx_ctxDepthF : int; f_Ctx_ctxEnvRF : Core_dTerm.t_Value Vuna_dCore.t_List }
and t_CtxEnvView = C_CtxEnvView_CtxEnvDeclared | C_CtxEnvView_CtxEnvRefined
and t_DtProgram = { f_DtProgram_dtProgDatas : t_DtData Vuna_dCore.t_List; f_DtProgram_dtProgDefs : t_DtDef Vuna_dCore.t_List; f_DtProgram_dtProgGoals : t_DtGoal Vuna_dCore.t_List; f_DtProgram_dtProgSols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_DtProgram_dtProgGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_DtProgram_dtProgInsts : t_DtInst Vuna_dCore.t_List; f_DtProgram_dtProgClasses : t_DtClass Vuna_dCore.t_List; f_DtProgram_dtProgNext : int; f_DtProgram_dtProgDepths : (int, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_DtProgram_dtProgWarnings : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List }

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
  | Core_dTerm.C_Term_TGlobal (dtb__59) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__59; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }))
  | Core_dTerm.C_Term_TApp (dtb__60, dtb__61, dtb__62, dtb__63) -> (let nd_uscrut5 = (v_flattenTaggedApp dtb__60) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> (match dtb__64 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__66) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__61; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__62 }, Vuna_dCore.C_List_Nil))) }))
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
let v_instStoreEmpty = { f_InstStore_instsList = Vuna_dCore.C_List_Nil; f_InstStore_instsByFamily = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil) }

# 195 "Vuna/Compiler/Elab/Types.vuna"
let v_instStorePush = (fun (store : t_InstStore) (i : t_DtInst) -> (let fam = (v_instFamilyOf i) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> dtb__70
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in { f_InstStore_instsList = ((B_dData_dList.v_append (store).f_InstStore_instsList) (Vuna_dCore.C_List__x58__x58_ (i, Vuna_dCore.C_List_Nil))); f_InstStore_instsByFamily = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) fam) ((B_dData_dList.v_append bucket) (Vuna_dCore.C_List__x58__x58_ (i, Vuna_dCore.C_List_Nil)))) (store).f_InstStore_instsByFamily) })))

# 190 "Vuna/Compiler/Elab/Types.vuna"
let rec v_instStoreOf = (fun (mc0 : t_DtInst Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__71, dtb__72) -> ((v_instStorePush (v_instStoreOf dtb__72)) dtb__71)
  | Vuna_dCore.C_List_Nil -> v_instStoreEmpty
  | _ -> failwith "DT: impossible branch"
))

# 209 "Vuna/Compiler/Elab/Types.vuna"
let v_instStoreFamily = (fun (store : t_InstStore) (fam : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> dtb__73
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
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
let v_pendingReplace = (fun (items : t_Constraint Vuna_dCore.t_List) -> { f_PendQueue_pqItems = (B_dContainer_dQueue.v_fromList items) })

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
  | { f_RetryTbl_rtTried = dtb__79 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) mc0) dtb__79)
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vuna/Compiler/Elab/Types.vuna"
let v_retryRecord = (fun (mc0 : int) (mc1 : int) (mc2 : t_RetryTbl) -> (match mc2 with
  | { f_RetryTbl_rtTried = dtb__80 } -> { f_RetryTbl_rtTried = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) mc0) mc1) dtb__80) }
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
let v_storeAddConstraint = (fun (mc0 : t_ConstraintStore) (mc1 : t_ConstraintKind) (mc2 : int) (mc3 : Core_dTerm.t_Value) (mc4 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (mc5 : int) -> (match mc0 with
  | { f_ConstraintStore_csPending = dtb__111; f_ConstraintStore_csIds = dtb__112; f_ConstraintStore_csRetry = dtb__113; f_ConstraintStore_csPass = dtb__114 } -> (match (v_idAllocTake dtb__112) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__115; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__116 } -> { f_ConstraintStore_csPending = ((v_pendingPush { f_Constraint_conId = dtb__115; f_Constraint_conKind = mc1; f_Constraint_conMeta = mc2; f_Constraint_conDom = mc3; f_Constraint_conSpan = mc4; f_Constraint_conDepth = mc5 }) dtb__111); f_ConstraintStore_csIds = dtb__116; f_ConstraintStore_csRetry = dtb__113; f_ConstraintStore_csPass = dtb__114 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Compiler/Elab/Types.vuna"
let v_csEmpty = { f_ConstraintStore_csPending = v_pendingEmpty; f_ConstraintStore_csIds = { f_IdAlloc_iaNext = 0 }; f_ConstraintStore_csRetry = { f_RetryTbl_rtTried = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.C_List_Nil) }; f_ConstraintStore_csPass = v_passMarkerInitial }

# 385 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutNext = (fun (ec : t_Ec) (n : int) -> { ec with f_Ec_ecNext = n })

# 388 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutClausesTbl = (fun (ec : t_Ec) (ctbl2 : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecClausesTbl = ctbl2 })

# 392 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefs = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__117; f_Ec_ecSols = dtb__118; f_Ec_ecDefsRev = dtb__119; f_Ec_ecDatas = dtb__120; f_Ec_ecDataTbl = dtb__121; f_Ec_ecDepthRuns = dtb__122; f_Ec_ecGoals = dtb__123; f_Ec_ecLocals = dtb__124; f_Ec_ecCollectLocals = dtb__125; f_Ec_ecInsts = dtb__126; f_Ec_ecClasses = dtb__127; f_Ec_ecConstraints = dtb__128; f_Ec_ecDefTbl = dtb__129; f_Ec_ecGlobalsTbl = dtb__130; f_Ec_ecSolTbl = dtb__131; f_Ec_ecGlobalsComplete = dtb__132; f_Ec_ecClausesTbl = dtb__133; f_Ec_ecCtorTbl = dtb__134; f_Ec_ecCtorFamily = dtb__135; f_Ec_ecHasLinear = dtb__136; f_Ec_ecMetaSpans = dtb__137; f_Ec_ecUseSpans = dtb__138; f_Ec_ecWarnings = dtb__139; f_Ec_ecCounters = dtb__140; f_Ec_ecErrors = dtb__141 } -> (B_dData_dList.v_reverse dtb__119)
  | _ -> failwith "DT: impossible branch"
))

# 400 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutGlobalsTbl = (fun (ec : t_Ec) (gtbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecGlobalsTbl = gtbl2 })

# 406 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSetGlobalsComplete = (fun (ec : t_Ec) (g : bool) -> { ec with f_Ec_ecGlobalsComplete = g })

# 412 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstList = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__142; f_Ec_ecSols = dtb__143; f_Ec_ecDefsRev = dtb__144; f_Ec_ecDatas = dtb__145; f_Ec_ecDataTbl = dtb__146; f_Ec_ecDepthRuns = dtb__147; f_Ec_ecGoals = dtb__148; f_Ec_ecLocals = dtb__149; f_Ec_ecCollectLocals = dtb__150; f_Ec_ecInsts = dtb__151; f_Ec_ecClasses = dtb__152; f_Ec_ecConstraints = dtb__153; f_Ec_ecDefTbl = dtb__154; f_Ec_ecGlobalsTbl = dtb__155; f_Ec_ecSolTbl = dtb__156; f_Ec_ecGlobalsComplete = dtb__157; f_Ec_ecClausesTbl = dtb__158; f_Ec_ecCtorTbl = dtb__159; f_Ec_ecCtorFamily = dtb__160; f_Ec_ecHasLinear = dtb__161; f_Ec_ecMetaSpans = dtb__162; f_Ec_ecUseSpans = dtb__163; f_Ec_ecWarnings = dtb__164; f_Ec_ecCounters = dtb__165; f_Ec_ecErrors = dtb__166 } -> (dtb__151).f_InstStore_instsList
  | _ -> failwith "DT: impossible branch"
))

# 416 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsFamily = (fun (mc0 : t_Ec) (mc1 : string) -> (match mc0 with
  | { f_Ec_ecNext = dtb__167; f_Ec_ecSols = dtb__168; f_Ec_ecDefsRev = dtb__169; f_Ec_ecDatas = dtb__170; f_Ec_ecDataTbl = dtb__171; f_Ec_ecDepthRuns = dtb__172; f_Ec_ecGoals = dtb__173; f_Ec_ecLocals = dtb__174; f_Ec_ecCollectLocals = dtb__175; f_Ec_ecInsts = dtb__176; f_Ec_ecClasses = dtb__177; f_Ec_ecConstraints = dtb__178; f_Ec_ecDefTbl = dtb__179; f_Ec_ecGlobalsTbl = dtb__180; f_Ec_ecSolTbl = dtb__181; f_Ec_ecGlobalsComplete = dtb__182; f_Ec_ecClausesTbl = dtb__183; f_Ec_ecCtorTbl = dtb__184; f_Ec_ecCtorFamily = dtb__185; f_Ec_ecHasLinear = dtb__186; f_Ec_ecMetaSpans = dtb__187; f_Ec_ecUseSpans = dtb__188; f_Ec_ecWarnings = dtb__189; f_Ec_ecCounters = dtb__190; f_Ec_ecErrors = dtb__191 } -> ((v_instStoreFamily dtb__176) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vuna/Compiler/Elab/Types.vuna"
let rec v_bucketCount = (fun (mc0 : (string, t_DtInst Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__192, dtb__193) -> ((B_dData_dList.v_length (B_dData_dTuple_dOps.v_secondOf dtb__192)) + (v_bucketCount dtb__193))
  | Vuna_dCore.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 446 "Vuna/Compiler/Elab/Types.vuna"
let rec v_instNamesEq = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__194, dtb__195) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__196, dtb__197) -> (if (dtb__194 = dtb__196) then ((v_instNamesEq dtb__195) dtb__197) else false)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__198, dtb__199) -> false
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 458 "Vuna/Compiler/Elab/Types.vuna"
let rec v_hasInstKey = (fun (mc0 : string) (mc1 : t_DtInst Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__200, dtb__201) -> (if ((dtb__200).f_DtInst_dtInstKey = mc0) then true else ((v_hasInstKey mc0) dtb__201))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 463 "Vuna/Compiler/Elab/Types.vuna"
let rec v_hasInstSym = (fun (mc0 : string) (mc1 : t_DtInst Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__202, dtb__203) -> (if ((dtb__202).f_DtInst_dtInstSym = mc0) then true else ((v_hasInstSym mc0) dtb__203))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 476 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutConstraints = (fun (ec : t_Ec) (cons2 : t_ConstraintStore) -> { ec with f_Ec_ecConstraints = cons2 })

# 527 "Vuna/Compiler/Elab/Types.vuna"
let v_ecEmpty = { f_Ec_ecNext = 0; f_Ec_ecSols = Vuna_dCore.C_List_Nil; f_Ec_ecDefsRev = Vuna_dCore.C_List_Nil; f_Ec_ecDatas = Vuna_dCore.C_List_Nil; f_Ec_ecDataTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil); f_Ec_ecDepthRuns = Vuna_dCore.C_List_Nil; f_Ec_ecGoals = Vuna_dCore.C_List_Nil; f_Ec_ecLocals = Vuna_dCore.C_List_Nil; f_Ec_ecCollectLocals = false; f_Ec_ecInsts = v_instStoreEmpty; f_Ec_ecClasses = Vuna_dCore.C_List_Nil; f_Ec_ecConstraints = v_csEmpty; f_Ec_ecDefTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil); f_Ec_ecGlobalsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil); f_Ec_ecSolTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.C_List_Nil); f_Ec_ecGlobalsComplete = false; f_Ec_ecClausesTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil); f_Ec_ecCtorTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil); f_Ec_ecCtorFamily = Vuna_dCore.C_List_Nil; f_Ec_ecHasLinear = false; f_Ec_ecMetaSpans = Vuna_dCore.C_List_Nil; f_Ec_ecUseSpans = Vuna_dCore.C_List_Nil; f_Ec_ecWarnings = Vuna_dCore.C_List_Nil; f_Ec_ecCounters = Vuna_dCore.C_List_Nil; f_Ec_ecErrors = Vuna_dCore.C_List_Nil }

# 557 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSetCollectLocals = (fun (ec : t_Ec) (on : bool) -> { ec with f_Ec_ecCollectLocals = on })

# 595 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutDepths = (fun (ec : t_Ec) (ds : (int, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> { ec with f_Ec_ecDepthRuns = ds })

# 623 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_prefixUntilId = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__204, dtb__205) -> (match dtb__204 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__206; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__207 } -> (if (dtb__206 = mc0) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__206; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__207 }, ((v_prefixUntilId mc0) dtb__205))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 619 "Vuna/Compiler/Elab/Types.vuna"
let v_solsDelta = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__208, dtb__209) -> (match dtb__208 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__210; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__211 } -> ((v_prefixUntilId dtb__210) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 653 "Vuna/Compiler/Elab/Types.vuna"
let rec v_explicitPiArity = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__212, dtb__213, dtb__214, dtb__215, dtb__216) -> (if dtb__213 then (v_explicitPiArity dtb__216) else (1 + (v_explicitPiArity dtb__216)))
  | _ -> 0
))

# 673 "Vuna/Compiler/Elab/Types.vuna"
let rec v_anyNonVarArg = (fun (mc0 : Core_dTerm.t_Term Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__217, dtb__218) -> (match dtb__217 with
  | Core_dTerm.C_Term_TVar (dtb__219, dtb__220, dtb__221) -> (v_anyNonVarArg dtb__218)
  | _ -> true
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 719 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutCtorTbl = (fun (ec : t_Ec) (ctortbl2 : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecCtorTbl = ctortbl2 })

# 728 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutMetaSpans = (fun (ec : t_Ec) (mspans2 : (int, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> { ec with f_Ec_ecMetaSpans = mspans2 })

# 732 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutUseSpans = (fun (ec : t_Ec) (uspans2 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> { ec with f_Ec_ecUseSpans = uspans2 })

# 738 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutWarnings = (fun (ec : t_Ec) (warnings2 : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List) -> { ec with f_Ec_ecWarnings = warnings2 })

# 777 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepth = (fun (ctx : t_Ctx) -> (ctx).f_Ctx_ctxDepthF)

# 780 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBind = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__222; f_Ctx_ctxEnvF = dtb__223; f_Ctx_ctxRefVals = dtb__224; f_Ctx_ctxDepthF = dtb__225; f_Ctx_ctxEnvRF = dtb__226 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__225, Vuna_dCore.C_List_Nil)))) in { f_Ctx_ctxItems = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__222)); f_Ctx_ctxEnvF = (Vuna_dCore.C_List__x58__x58_ (v, dtb__223)); f_Ctx_ctxRefVals = dtb__224; f_Ctx_ctxDepthF = (dtb__225 + 1); f_Ctx_ctxEnvRF = (Vuna_dCore.C_List__x58__x58_ (v, dtb__226)) })
  | _ -> failwith "DT: impossible branch"
))

# 787 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBindValue = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__227; f_Ctx_ctxEnvF = dtb__228; f_Ctx_ctxRefVals = dtb__229; f_Ctx_ctxDepthF = dtb__230; f_Ctx_ctxEnvRF = dtb__231 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__230, Vuna_dCore.C_List_Nil)))) in { f_Ctx_ctxItems = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = ((Core_dEval.v_quote dtb__230) mc1) }, dtb__227)); f_Ctx_ctxEnvF = (Vuna_dCore.C_List__x58__x58_ (v, dtb__228)); f_Ctx_ctxRefVals = dtb__229; f_Ctx_ctxDepthF = (dtb__230 + 1); f_Ctx_ctxEnvRF = (Vuna_dCore.C_List__x58__x58_ (v, dtb__231)) })
  | _ -> failwith "DT: impossible branch"
))

# 800 "Vuna/Compiler/Elab/Types.vuna"
let rec v_ctxLookupAt = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : int) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__232, dtb__233) -> (match dtb__232 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__234; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__235 } -> (if (dtb__234 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__235 })) else (((v_ctxLookupAt mc0) dtb__233) (mc2 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 805 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxLookup = (fun (name : string) (ctx : t_Ctx) -> (((v_ctxLookupAt name) (ctx).f_Ctx_ctxItems) 0))

# 814 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_ctxEnvAt = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__236, dtb__237) -> (match dtb__236 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__238; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__239 } -> (Vuna_dCore.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__238, ((mc2 - mc1) - 1), Vuna_dCore.C_List_Nil)))), (((v_ctxEnvAt dtb__237) (mc1 + 1)) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 830 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnv = (fun (mc0 : t_CtxEnvView) (mc1 : t_Ctx) -> (match mc0 with
  | C_CtxEnvView_CtxEnvRefined -> (mc1).f_Ctx_ctxEnvRF
  | C_CtxEnvView_CtxEnvDeclared -> (match mc1 with
  | { f_Ctx_ctxItems = dtb__240; f_Ctx_ctxEnvF = dtb__241; f_Ctx_ctxRefVals = dtb__242; f_Ctx_ctxDepthF = dtb__243; f_Ctx_ctxEnvRF = dtb__244 } -> dtb__241
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 888 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineLookup = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__245, dtb__246) -> (match dtb__245 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__247; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__248 } -> (if (dtb__247 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__248)) else ((v_refineLookup mc0) dtb__246))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 837 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineValue = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) -> (match mc0 with
  | Vuna_dCore.C_List_Nil -> mc2
  | _ -> (if (mc1 <= 0) then mc2 else (match mc2 with
  | Core_dTerm.C_Value_VNeutral (dtb__249) -> (match dtb__249 with
  | Core_dTerm.C_Neutral_NVar (dtb__250, dtb__251, dtb__252) -> (let sp2 = ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__252) in (match ((v_refineLookup dtb__251) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__253) -> ((Core_dEval.v_applySpine (((v_refineValue mc0) (mc1 - 1)) dtb__253)) sp2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__250, dtb__251, sp2))))
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Neutral_NGlobal (dtb__254, dtb__255) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__254, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__255)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__256, dtb__257) -> (Core_dTerm.C_Value_VCon (dtb__256, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__257)))
  | Core_dTerm.C_Value_VApp (dtb__258, dtb__259) -> (Core_dTerm.C_Value_VApp ((((v_refineValue mc0) (mc1 - 1)) dtb__258), (((v_refineValue mc0) (mc1 - 1)) dtb__259)))
  | Core_dTerm.C_Value_VCase (dtb__260, dtb__261) -> (Core_dTerm.C_Value_VCase ((((v_refineValue mc0) (mc1 - 1)) dtb__260), ((B_dData_dList.v_map ((v_refineAlt mc0) (mc1 - 1))) dtb__261)))
  | Core_dTerm.C_Value_VProj (dtb__262, dtb__263, dtb__264, dtb__265, dtb__266) -> (((((((v_refineProj mc0) (mc1 - 1)) (((v_refineValue mc0) (mc1 - 1)) dtb__262)) dtb__263) dtb__264) dtb__265) dtb__266)
  | Core_dTerm.C_Value_VIf (dtb__267, dtb__268, dtb__269) -> (Core_dTerm.C_Value_VIf ((((v_refineValue mc0) (mc1 - 1)) dtb__267), (((v_refineClo mc0) (mc1 - 1)) dtb__268), (((v_refineClo mc0) (mc1 - 1)) dtb__269)))
  | Core_dTerm.C_Value_VMeta (dtb__270, dtb__271) -> (Core_dTerm.C_Value_VMeta (dtb__270, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__271)))
  | Core_dTerm.C_Value_VType (dtb__272) -> mc2
  | Core_dTerm.C_Value_VPi (dtb__273, dtb__274, dtb__275, dtb__276, dtb__277) -> mc2
  | Core_dTerm.C_Value_VLam (dtb__278, dtb__279, dtb__280) -> mc2
  | Core_dTerm.C_Value_VInt (dtb__281) -> mc2
  | Core_dTerm.C_Value_VNat (dtb__282) -> mc2
  | Core_dTerm.C_Value_VStr (dtb__283) -> mc2
  | Core_dTerm.C_Value_VBool (dtb__284) -> mc2
  | Core_dTerm.C_Value_VFloat (dtb__285) -> mc2
  | _ -> failwith "DT: impossible branch"
))
))
# 870 "Vuna/Compiler/Elab/Types.vuna"
and v_refineAlt = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : int) (mc2 : Core_dTerm.t_VCaseAlt) -> (match mc2 with
  | { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__286; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__287; Core_dTerm.f_VCaseAlt_vCaseAltClosure = dtb__288 } -> (match dtb__288 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__289; Core_dTerm.f_Closure_closureBody = dtb__290 } -> { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__286; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__287; Core_dTerm.f_VCaseAlt_vCaseAltClosure = { Core_dTerm.f_Closure_closureEnv = ((B_dData_dList.v_map ((v_refineValue mc0) mc1)) dtb__289); Core_dTerm.f_Closure_closureBody = dtb__290 } }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 875 "Vuna/Compiler/Elab/Types.vuna"
and v_refineClo = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Closure) -> (match mc2 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__291; Core_dTerm.f_Closure_closureBody = dtb__292 } -> { Core_dTerm.f_Closure_closureEnv = ((B_dData_dList.v_map ((v_refineValue mc0) mc1)) dtb__291); Core_dTerm.f_Closure_closureBody = dtb__292 }
  | _ -> failwith "DT: impossible branch"
))
# 881 "Vuna/Compiler/Elab/Types.vuna"
and v_refineProj = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : string) (mc4 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc5 : int) (mc6 : int) -> (match mc2 with
  | Core_dTerm.C_Value_VCon (dtb__293, dtb__294) -> (match ((Core_dEval.v_argAt mc5) dtb__294) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__295) -> (((v_refineValue mc0) mc1) dtb__295)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj ((Core_dTerm.C_Value_VCon (dtb__293, dtb__294)), mc3, mc4, mc5, mc6))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (mc2, mc3, mc4, mc5, mc6))
))

# 809 "Vuna/Compiler/Elab/Types.vuna"
let v_refinedEnv = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : Core_dTerm.t_Value Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> ((B_dData_dList.v_map ((v_refineValue mc0) Core_dTerm.v_defaultFuel)) mc1)
))

# 794 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefine = (fun (mc0 : t_Ctx) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | { f_Ctx_ctxItems = dtb__296; f_Ctx_ctxEnvF = dtb__297; f_Ctx_ctxRefVals = dtb__298; f_Ctx_ctxDepthF = dtb__299; f_Ctx_ctxEnvRF = dtb__300 } -> (let refs2 = ((B_dData_dList.v_append dtb__298) mc1) in { f_Ctx_ctxItems = dtb__296; f_Ctx_ctxEnvF = dtb__297; f_Ctx_ctxRefVals = refs2; f_Ctx_ctxDepthF = dtb__299; f_Ctx_ctxEnvRF = ((v_refinedEnv refs2) dtb__297) })
  | _ -> failwith "DT: impossible branch"
))

# 893 "Vuna/Compiler/Elab/Types.vuna"
let v_evalCtx = (fun (ctx : t_Ctx) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval ((v_ctxEnv C_CtxEnvView_CtxEnvRefined) ctx)) ty))

# 898 "Vuna/Compiler/Elab/Types.vuna"
let v_varTypeValue = (fun (ctx : t_Ctx) (idx : int) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval ((v_ctxEnv C_CtxEnvView_CtxEnvRefined) ctx)) (((Core_dTerm.v_shift 0) (idx + 1)) ty)))

# 901 "Vuna/Compiler/Elab/Types.vuna"
let v_emptyCtx = { f_Ctx_ctxItems = Vuna_dCore.C_List_Nil; f_Ctx_ctxEnvF = Vuna_dCore.C_List_Nil; f_Ctx_ctxRefVals = Vuna_dCore.C_List_Nil; f_Ctx_ctxDepthF = 0; f_Ctx_ctxEnvRF = Vuna_dCore.C_List_Nil }

# 907 "Vuna/Compiler/Elab/Types.vuna"
let v_errAt = (fun (sp : Base_dLoc.t_Span) (msg : string) -> ((Base_dDiagnostic.v_rawAt sp) msg))

# 946 "Vuna/Compiler/Elab/Types.vuna"
let v_solsToTbl = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) sols) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.C_List_Nil)))

# 949 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutDefTbl = (fun (ec : t_Ec) (deftbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecDefTbl = deftbl2 })

# 66 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorName = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__301; f_DtCtor_dtCtorFamily = dtb__302; f_DtCtor_dtCtorTelescope = dtb__303; f_DtCtor_dtCtorType = dtb__304; f_DtCtor_dtCtorSpan = dtb__305 } -> dtb__301
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorFamily = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__306; f_DtCtor_dtCtorFamily = dtb__307; f_DtCtor_dtCtorTelescope = dtb__308; f_DtCtor_dtCtorType = dtb__309; f_DtCtor_dtCtorSpan = dtb__310 } -> dtb__307
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorTelescope = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__311; f_DtCtor_dtCtorFamily = dtb__312; f_DtCtor_dtCtorTelescope = dtb__313; f_DtCtor_dtCtorType = dtb__314; f_DtCtor_dtCtorSpan = dtb__315 } -> dtb__313
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorType = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__316; f_DtCtor_dtCtorFamily = dtb__317; f_DtCtor_dtCtorTelescope = dtb__318; f_DtCtor_dtCtorType = dtb__319; f_DtCtor_dtCtorSpan = dtb__320 } -> dtb__319
  | _ -> failwith "DT: impossible branch"
))

# 668 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorResultIndexed = (fun (c : t_DtCtor) -> (match (Core_dTerm.v_resultSpine (v_dtCtorType c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__321; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__322 } -> (v_anyNonVarArg dtb__322)
  | _ -> failwith "DT: impossible branch"
))

# 664 "Vuna/Compiler/Elab/Types.vuna"
let rec v_anyCtorIndexed = (fun (mc0 : t_DtCtor Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__323, dtb__324) -> (if (v_ctorResultIndexed dtb__323) then true else (v_anyCtorIndexed dtb__324))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorSpan = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__325; f_DtCtor_dtCtorFamily = dtb__326; f_DtCtor_dtCtorTelescope = dtb__327; f_DtCtor_dtCtorType = dtb__328; f_DtCtor_dtCtorSpan = dtb__329 } -> dtb__329
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldName = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__330; f_DtFieldMeta_dtFieldIndex = dtb__331; f_DtFieldMeta_dtFieldType = dtb__332 } -> dtb__330
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldIndex = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__333; f_DtFieldMeta_dtFieldIndex = dtb__334; f_DtFieldMeta_dtFieldType = dtb__335 } -> dtb__334
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldType = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__336; f_DtFieldMeta_dtFieldIndex = dtb__337; f_DtFieldMeta_dtFieldType = dtb__338 } -> dtb__338
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataName = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__339; f_DtData_dtDataParams = dtb__340; f_DtData_dtDataCtors = dtb__341; f_DtData_dtDataKind = dtb__342; f_DtData_dtDataViaClasses = dtb__343; f_DtData_dtDataLinear = dtb__344; f_DtData_dtDataNewtype = dtb__345; f_DtData_dtDataFields = dtb__346; f_DtData_dtDataIsRecord = dtb__347 } -> dtb__339
  | _ -> failwith "DT: impossible branch"
))

# 629 "Vuna/Compiler/Elab/Types.vuna"
let rec v_memDataNameIn = (fun (mc0 : string) (mc1 : t_DtData Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__348, dtb__349) -> (if ((v_dtDataName dtb__348) = mc0) then true else ((v_memDataNameIn mc0) dtb__349))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 691 "Vuna/Compiler/Elab/Types.vuna"
let v_dataPairOf = (fun (d : t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })

# 695 "Vuna/Compiler/Elab/Types.vuna"
let v_dataTblOfDatas = (fun (datas : t_DtData Vuna_dCore.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map v_dataPairOf) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 84 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataParams = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__350; f_DtData_dtDataParams = dtb__351; f_DtData_dtDataCtors = dtb__352; f_DtData_dtDataKind = dtb__353; f_DtData_dtDataViaClasses = dtb__354; f_DtData_dtDataLinear = dtb__355; f_DtData_dtDataNewtype = dtb__356; f_DtData_dtDataFields = dtb__357; f_DtData_dtDataIsRecord = dtb__358 } -> dtb__351
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataCtors = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__359; f_DtData_dtDataParams = dtb__360; f_DtData_dtDataCtors = dtb__361; f_DtData_dtDataKind = dtb__362; f_DtData_dtDataViaClasses = dtb__363; f_DtData_dtDataLinear = dtb__364; f_DtData_dtDataNewtype = dtb__365; f_DtData_dtDataFields = dtb__366; f_DtData_dtDataIsRecord = dtb__367 } -> dtb__361
  | _ -> failwith "DT: impossible branch"
))

# 661 "Vuna/Compiler/Elab/Types.vuna"
let v_familyIndexed = (fun (d : t_DtData) -> (v_anyCtorIndexed (v_dtDataCtors d)))

# 681 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorFamilyEntryOf = (fun (d : t_DtData) -> { B_dData_dTuple.f_Tuple3_t3_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple3_t3_u1 = (if (v_familyIndexed d) then false else true); B_dData_dTuple.f_Tuple3_t3_u2 = ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = (v_explicitPiArity (v_dtCtorType c)) })) (v_dtDataCtors d)) })

# 688 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorFamilyOfDatas = (fun (datas : t_DtData Vuna_dCore.t_List) -> ((B_dData_dList.v_map v_ctorFamilyEntryOf) datas))

# 715 "Vuna/Compiler/Elab/Types.vuna"
let v_dataCtorPairs = (fun (d : t_DtData) -> ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = c })) (v_dtDataCtors d)))

# 712 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorTblOfDatas = (fun (datas : t_DtData Vuna_dCore.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_concatMap v_dataCtorPairs) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 86 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataKind = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__368; f_DtData_dtDataParams = dtb__369; f_DtData_dtDataCtors = dtb__370; f_DtData_dtDataKind = dtb__371; f_DtData_dtDataViaClasses = dtb__372; f_DtData_dtDataLinear = dtb__373; f_DtData_dtDataNewtype = dtb__374; f_DtData_dtDataFields = dtb__375; f_DtData_dtDataIsRecord = dtb__376 } -> dtb__371
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataViaClasses = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__377; f_DtData_dtDataParams = dtb__378; f_DtData_dtDataCtors = dtb__379; f_DtData_dtDataKind = dtb__380; f_DtData_dtDataViaClasses = dtb__381; f_DtData_dtDataLinear = dtb__382; f_DtData_dtDataNewtype = dtb__383; f_DtData_dtDataFields = dtb__384; f_DtData_dtDataIsRecord = dtb__385 } -> dtb__381
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataLinear = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__386; f_DtData_dtDataParams = dtb__387; f_DtData_dtDataCtors = dtb__388; f_DtData_dtDataKind = dtb__389; f_DtData_dtDataViaClasses = dtb__390; f_DtData_dtDataLinear = dtb__391; f_DtData_dtDataNewtype = dtb__392; f_DtData_dtDataFields = dtb__393; f_DtData_dtDataIsRecord = dtb__394 } -> dtb__391
  | _ -> failwith "DT: impossible branch"
))

# 753 "Vuna/Compiler/Elab/Types.vuna"
let rec v_datasHaveLinear = (fun (mc0 : t_DtData Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__395, dtb__396) -> (if (v_dtDataLinear dtb__395) then true else (v_datasHaveLinear dtb__396))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataNewtype = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__397; f_DtData_dtDataParams = dtb__398; f_DtData_dtDataCtors = dtb__399; f_DtData_dtDataKind = dtb__400; f_DtData_dtDataViaClasses = dtb__401; f_DtData_dtDataLinear = dtb__402; f_DtData_dtDataNewtype = dtb__403; f_DtData_dtDataFields = dtb__404; f_DtData_dtDataIsRecord = dtb__405 } -> dtb__403
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataFields = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__406; f_DtData_dtDataParams = dtb__407; f_DtData_dtDataCtors = dtb__408; f_DtData_dtDataKind = dtb__409; f_DtData_dtDataViaClasses = dtb__410; f_DtData_dtDataLinear = dtb__411; f_DtData_dtDataNewtype = dtb__412; f_DtData_dtDataFields = dtb__413; f_DtData_dtDataIsRecord = dtb__414 } -> dtb__413
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataIsRecord = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__415; f_DtData_dtDataParams = dtb__416; f_DtData_dtDataCtors = dtb__417; f_DtData_dtDataKind = dtb__418; f_DtData_dtDataViaClasses = dtb__419; f_DtData_dtDataLinear = dtb__420; f_DtData_dtDataNewtype = dtb__421; f_DtData_dtDataFields = dtb__422; f_DtData_dtDataIsRecord = dtb__423 } -> dtb__423
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalMeta = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__424; f_DtGoal_dtGoalSpan = dtb__425; f_DtGoal_dtGoalType = dtb__426; f_DtGoal_dtGoalCtx = dtb__427; f_DtGoal_dtGoalName = dtb__428 } -> dtb__424
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalSpan = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__429; f_DtGoal_dtGoalSpan = dtb__430; f_DtGoal_dtGoalType = dtb__431; f_DtGoal_dtGoalCtx = dtb__432; f_DtGoal_dtGoalName = dtb__433 } -> dtb__430
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalType = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__434; f_DtGoal_dtGoalSpan = dtb__435; f_DtGoal_dtGoalType = dtb__436; f_DtGoal_dtGoalCtx = dtb__437; f_DtGoal_dtGoalName = dtb__438 } -> dtb__436
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalCtx = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__439; f_DtGoal_dtGoalSpan = dtb__440; f_DtGoal_dtGoalType = dtb__441; f_DtGoal_dtGoalCtx = dtb__442; f_DtGoal_dtGoalName = dtb__443 } -> dtb__442
  | _ -> failwith "DT: impossible branch"
))

# 107 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalName = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__444; f_DtGoal_dtGoalSpan = dtb__445; f_DtGoal_dtGoalType = dtb__446; f_DtGoal_dtGoalCtx = dtb__447; f_DtGoal_dtGoalName = dtb__448 } -> dtb__448
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Elab/Types.vuna"
let v_dtLocalBindName = (fun (p : t_DtLocalBind) -> (match p with
  | { f_DtLocalBind_dtLocalBindName = dtb__449; f_DtLocalBind_dtLocalBindSpan = dtb__450; f_DtLocalBind_dtLocalBindType = dtb__451; f_DtLocalBind_dtLocalBindCtx = dtb__452 } -> dtb__449
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Elab/Types.vuna"
let v_dtLocalBindSpan = (fun (p : t_DtLocalBind) -> (match p with
  | { f_DtLocalBind_dtLocalBindName = dtb__453; f_DtLocalBind_dtLocalBindSpan = dtb__454; f_DtLocalBind_dtLocalBindType = dtb__455; f_DtLocalBind_dtLocalBindCtx = dtb__456 } -> dtb__454
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Elab/Types.vuna"
let v_dtLocalBindType = (fun (p : t_DtLocalBind) -> (match p with
  | { f_DtLocalBind_dtLocalBindName = dtb__457; f_DtLocalBind_dtLocalBindSpan = dtb__458; f_DtLocalBind_dtLocalBindType = dtb__459; f_DtLocalBind_dtLocalBindCtx = dtb__460 } -> dtb__459
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Elab/Types.vuna"
let v_dtLocalBindCtx = (fun (p : t_DtLocalBind) -> (match p with
  | { f_DtLocalBind_dtLocalBindName = dtb__461; f_DtLocalBind_dtLocalBindSpan = dtb__462; f_DtLocalBind_dtLocalBindType = dtb__463; f_DtLocalBind_dtLocalBindCtx = dtb__464 } -> dtb__464
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassName = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__465; f_DtClass_dtClassParams = dtb__466; f_DtClass_dtClassSupers = dtb__467; f_DtClass_dtClassMethods = dtb__468; f_DtClass_dtClassFieldTys = dtb__469; f_DtClass_dtClassMethodSpans = dtb__470 } -> dtb__465
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassParams = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__471; f_DtClass_dtClassParams = dtb__472; f_DtClass_dtClassSupers = dtb__473; f_DtClass_dtClassMethods = dtb__474; f_DtClass_dtClassFieldTys = dtb__475; f_DtClass_dtClassMethodSpans = dtb__476 } -> dtb__472
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassSupers = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__477; f_DtClass_dtClassParams = dtb__478; f_DtClass_dtClassSupers = dtb__479; f_DtClass_dtClassMethods = dtb__480; f_DtClass_dtClassFieldTys = dtb__481; f_DtClass_dtClassMethodSpans = dtb__482 } -> dtb__479
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethods = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__483; f_DtClass_dtClassParams = dtb__484; f_DtClass_dtClassSupers = dtb__485; f_DtClass_dtClassMethods = dtb__486; f_DtClass_dtClassFieldTys = dtb__487; f_DtClass_dtClassMethodSpans = dtb__488 } -> dtb__486
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassFieldTys = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__489; f_DtClass_dtClassParams = dtb__490; f_DtClass_dtClassSupers = dtb__491; f_DtClass_dtClassMethods = dtb__492; f_DtClass_dtClassFieldTys = dtb__493; f_DtClass_dtClassMethodSpans = dtb__494 } -> dtb__493
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethodSpans = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__495; f_DtClass_dtClassParams = dtb__496; f_DtClass_dtClassSupers = dtb__497; f_DtClass_dtClassMethods = dtb__498; f_DtClass_dtClassFieldTys = dtb__499; f_DtClass_dtClassMethodSpans = dtb__500 } -> dtb__500
  | _ -> failwith "DT: impossible branch"
))

# 141 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstName = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__501; f_DtInst_dtInstSym = dtb__502; f_DtInst_dtInstKey = dtb__503; f_DtInst_dtInstTele = dtb__504; f_DtInst_dtInstCtx = dtb__505; f_DtInst_dtInstHead = dtb__506; f_DtInst_dtInstSpan = dtb__507 } -> dtb__501
  | _ -> failwith "DT: impossible branch"
))

# 143 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSym = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__508; f_DtInst_dtInstSym = dtb__509; f_DtInst_dtInstKey = dtb__510; f_DtInst_dtInstTele = dtb__511; f_DtInst_dtInstCtx = dtb__512; f_DtInst_dtInstHead = dtb__513; f_DtInst_dtInstSpan = dtb__514 } -> dtb__509
  | _ -> failwith "DT: impossible branch"
))

# 439 "Vuna/Compiler/Elab/Types.vuna"
let rec v_allBucketsMatch = (fun (mc0 : t_DtInst Vuna_dCore.t_List) (mc1 : (string, t_DtInst Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__515, dtb__516) -> (match dtb__515 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__517; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__518 } -> (if ((v_instNamesEq ((B_dData_dList.v_map v_dtInstSym) dtb__518)) ((B_dData_dList.v_map v_dtInstSym) ((B_dData_dList.v_filter (fun (i : t_DtInst) -> ((v_instFamilyOf i) = dtb__517))) mc0))) then ((v_allBucketsMatch mc0) dtb__516) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 426 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsAudit = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__519; f_Ec_ecSols = dtb__520; f_Ec_ecDefsRev = dtb__521; f_Ec_ecDatas = dtb__522; f_Ec_ecDataTbl = dtb__523; f_Ec_ecDepthRuns = dtb__524; f_Ec_ecGoals = dtb__525; f_Ec_ecLocals = dtb__526; f_Ec_ecCollectLocals = dtb__527; f_Ec_ecInsts = dtb__528; f_Ec_ecClasses = dtb__529; f_Ec_ecConstraints = dtb__530; f_Ec_ecDefTbl = dtb__531; f_Ec_ecGlobalsTbl = dtb__532; f_Ec_ecSolTbl = dtb__533; f_Ec_ecGlobalsComplete = dtb__534; f_Ec_ecClausesTbl = dtb__535; f_Ec_ecCtorTbl = dtb__536; f_Ec_ecCtorFamily = dtb__537; f_Ec_ecHasLinear = dtb__538; f_Ec_ecMetaSpans = dtb__539; f_Ec_ecUseSpans = dtb__540; f_Ec_ecWarnings = dtb__541; f_Ec_ecCounters = dtb__542; f_Ec_ecErrors = dtb__543 } -> (let pairs = (B_dContainer_dHashMap.v_toList (dtb__528).f_InstStore_instsByFamily) in (let list = (dtb__528).f_InstStore_instsList in (if ((v_bucketCount pairs) = (B_dData_dList.v_length list)) then ((v_allBucketsMatch list) pairs) else false)))
  | _ -> failwith "DT: impossible branch"
))

# 146 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstKey = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__544; f_DtInst_dtInstSym = dtb__545; f_DtInst_dtInstKey = dtb__546; f_DtInst_dtInstTele = dtb__547; f_DtInst_dtInstCtx = dtb__548; f_DtInst_dtInstHead = dtb__549; f_DtInst_dtInstSpan = dtb__550 } -> dtb__546
  | _ -> failwith "DT: impossible branch"
))

# 147 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstTele = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__551; f_DtInst_dtInstSym = dtb__552; f_DtInst_dtInstKey = dtb__553; f_DtInst_dtInstTele = dtb__554; f_DtInst_dtInstCtx = dtb__555; f_DtInst_dtInstHead = dtb__556; f_DtInst_dtInstSpan = dtb__557 } -> dtb__554
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstCtx = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__558; f_DtInst_dtInstSym = dtb__559; f_DtInst_dtInstKey = dtb__560; f_DtInst_dtInstTele = dtb__561; f_DtInst_dtInstCtx = dtb__562; f_DtInst_dtInstHead = dtb__563; f_DtInst_dtInstSpan = dtb__564 } -> dtb__562
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstHead = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__565; f_DtInst_dtInstSym = dtb__566; f_DtInst_dtInstKey = dtb__567; f_DtInst_dtInstTele = dtb__568; f_DtInst_dtInstCtx = dtb__569; f_DtInst_dtInstHead = dtb__570; f_DtInst_dtInstSpan = dtb__571 } -> dtb__570
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSpan = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__572; f_DtInst_dtInstSym = dtb__573; f_DtInst_dtInstKey = dtb__574; f_DtInst_dtInstTele = dtb__575; f_DtInst_dtInstCtx = dtb__576; f_DtInst_dtInstHead = dtb__577; f_DtInst_dtInstSpan = dtb__578 } -> dtb__578
  | _ -> failwith "DT: impossible branch"
))

# 172 "Vuna/Compiler/Elab/Types.vuna"
let v_instsList = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__579; f_InstStore_instsByFamily = dtb__580 } -> dtb__579
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Compiler/Elab/Types.vuna"
let v_instsByFamily = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__581; f_InstStore_instsByFamily = dtb__582 } -> dtb__582
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Compiler/Elab/Types.vuna"
let v_conId = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__583; f_Constraint_conKind = dtb__584; f_Constraint_conMeta = dtb__585; f_Constraint_conDom = dtb__586; f_Constraint_conSpan = dtb__587; f_Constraint_conDepth = dtb__588 } -> dtb__583
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Elab/Types.vuna"
let v_conKind = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__589; f_Constraint_conKind = dtb__590; f_Constraint_conMeta = dtb__591; f_Constraint_conDom = dtb__592; f_Constraint_conSpan = dtb__593; f_Constraint_conDepth = dtb__594 } -> dtb__590
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Elab/Types.vuna"
let v_conMeta = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__595; f_Constraint_conKind = dtb__596; f_Constraint_conMeta = dtb__597; f_Constraint_conDom = dtb__598; f_Constraint_conSpan = dtb__599; f_Constraint_conDepth = dtb__600 } -> dtb__597
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Elab/Types.vuna"
let v_conDom = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__601; f_Constraint_conKind = dtb__602; f_Constraint_conMeta = dtb__603; f_Constraint_conDom = dtb__604; f_Constraint_conSpan = dtb__605; f_Constraint_conDepth = dtb__606 } -> dtb__604
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Compiler/Elab/Types.vuna"
let v_conSpan = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__607; f_Constraint_conKind = dtb__608; f_Constraint_conMeta = dtb__609; f_Constraint_conDom = dtb__610; f_Constraint_conSpan = dtb__611; f_Constraint_conDepth = dtb__612 } -> dtb__611
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Elab/Types.vuna"
let v_conDepth = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__613; f_Constraint_conKind = dtb__614; f_Constraint_conMeta = dtb__615; f_Constraint_conDom = dtb__616; f_Constraint_conSpan = dtb__617; f_Constraint_conDepth = dtb__618 } -> dtb__618
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Elab/Types.vuna"
let v_pqItems = (fun (p : t_PendQueue) -> (match p with
  | { f_PendQueue_pqItems = dtb__619 } -> dtb__619
  | _ -> failwith "DT: impossible branch"
))

# 239 "Vuna/Compiler/Elab/Types.vuna"
let v_iaNext = (fun (p : t_IdAlloc) -> (match p with
  | { f_IdAlloc_iaNext = dtb__620 } -> dtb__620
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Elab/Types.vuna"
let v_rtTried = (fun (p : t_RetryTbl) -> (match p with
  | { f_RetryTbl_rtTried = dtb__621 } -> dtb__621
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vuna/Compiler/Elab/Types.vuna"
let v_pmNext = (fun (p : t_PassMarker) -> (match p with
  | { f_PassMarker_pmNext = dtb__622; f_PassMarker_pmSols = dtb__623 } -> dtb__622
  | _ -> failwith "DT: impossible branch"
))

# 250 "Vuna/Compiler/Elab/Types.vuna"
let v_pmSols = (fun (p : t_PassMarker) -> (match p with
  | { f_PassMarker_pmNext = dtb__624; f_PassMarker_pmSols = dtb__625 } -> dtb__625
  | _ -> failwith "DT: impossible branch"
))

# 256 "Vuna/Compiler/Elab/Types.vuna"
let v_csPending = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__626; f_ConstraintStore_csIds = dtb__627; f_ConstraintStore_csRetry = dtb__628; f_ConstraintStore_csPass = dtb__629 } -> dtb__626
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Elab/Types.vuna"
let v_csIds = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__630; f_ConstraintStore_csIds = dtb__631; f_ConstraintStore_csRetry = dtb__632; f_ConstraintStore_csPass = dtb__633 } -> dtb__631
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vuna/Compiler/Elab/Types.vuna"
let v_csRetry = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__634; f_ConstraintStore_csIds = dtb__635; f_ConstraintStore_csRetry = dtb__636; f_ConstraintStore_csPass = dtb__637 } -> dtb__636
  | _ -> failwith "DT: impossible branch"
))

# 259 "Vuna/Compiler/Elab/Types.vuna"
let v_csPass = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__638; f_ConstraintStore_csIds = dtb__639; f_ConstraintStore_csRetry = dtb__640; f_ConstraintStore_csPass = dtb__641 } -> dtb__641
  | _ -> failwith "DT: impossible branch"
))

# 342 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNext = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__642; f_Ec_ecSols = dtb__643; f_Ec_ecDefsRev = dtb__644; f_Ec_ecDatas = dtb__645; f_Ec_ecDataTbl = dtb__646; f_Ec_ecDepthRuns = dtb__647; f_Ec_ecGoals = dtb__648; f_Ec_ecLocals = dtb__649; f_Ec_ecCollectLocals = dtb__650; f_Ec_ecInsts = dtb__651; f_Ec_ecClasses = dtb__652; f_Ec_ecConstraints = dtb__653; f_Ec_ecDefTbl = dtb__654; f_Ec_ecGlobalsTbl = dtb__655; f_Ec_ecSolTbl = dtb__656; f_Ec_ecGlobalsComplete = dtb__657; f_Ec_ecClausesTbl = dtb__658; f_Ec_ecCtorTbl = dtb__659; f_Ec_ecCtorFamily = dtb__660; f_Ec_ecHasLinear = dtb__661; f_Ec_ecMetaSpans = dtb__662; f_Ec_ecUseSpans = dtb__663; f_Ec_ecWarnings = dtb__664; f_Ec_ecCounters = dtb__665; f_Ec_ecErrors = dtb__666 } -> dtb__642
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSols = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__667; f_Ec_ecSols = dtb__668; f_Ec_ecDefsRev = dtb__669; f_Ec_ecDatas = dtb__670; f_Ec_ecDataTbl = dtb__671; f_Ec_ecDepthRuns = dtb__672; f_Ec_ecGoals = dtb__673; f_Ec_ecLocals = dtb__674; f_Ec_ecCollectLocals = dtb__675; f_Ec_ecInsts = dtb__676; f_Ec_ecClasses = dtb__677; f_Ec_ecConstraints = dtb__678; f_Ec_ecDefTbl = dtb__679; f_Ec_ecGlobalsTbl = dtb__680; f_Ec_ecSolTbl = dtb__681; f_Ec_ecGlobalsComplete = dtb__682; f_Ec_ecClausesTbl = dtb__683; f_Ec_ecCtorTbl = dtb__684; f_Ec_ecCtorFamily = dtb__685; f_Ec_ecHasLinear = dtb__686; f_Ec_ecMetaSpans = dtb__687; f_Ec_ecUseSpans = dtb__688; f_Ec_ecWarnings = dtb__689; f_Ec_ecCounters = dtb__690; f_Ec_ecErrors = dtb__691 } -> dtb__668
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefsRev = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__692; f_Ec_ecSols = dtb__693; f_Ec_ecDefsRev = dtb__694; f_Ec_ecDatas = dtb__695; f_Ec_ecDataTbl = dtb__696; f_Ec_ecDepthRuns = dtb__697; f_Ec_ecGoals = dtb__698; f_Ec_ecLocals = dtb__699; f_Ec_ecCollectLocals = dtb__700; f_Ec_ecInsts = dtb__701; f_Ec_ecClasses = dtb__702; f_Ec_ecConstraints = dtb__703; f_Ec_ecDefTbl = dtb__704; f_Ec_ecGlobalsTbl = dtb__705; f_Ec_ecSolTbl = dtb__706; f_Ec_ecGlobalsComplete = dtb__707; f_Ec_ecClausesTbl = dtb__708; f_Ec_ecCtorTbl = dtb__709; f_Ec_ecCtorFamily = dtb__710; f_Ec_ecHasLinear = dtb__711; f_Ec_ecMetaSpans = dtb__712; f_Ec_ecUseSpans = dtb__713; f_Ec_ecWarnings = dtb__714; f_Ec_ecCounters = dtb__715; f_Ec_ecErrors = dtb__716 } -> dtb__694
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDatas = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__717; f_Ec_ecSols = dtb__718; f_Ec_ecDefsRev = dtb__719; f_Ec_ecDatas = dtb__720; f_Ec_ecDataTbl = dtb__721; f_Ec_ecDepthRuns = dtb__722; f_Ec_ecGoals = dtb__723; f_Ec_ecLocals = dtb__724; f_Ec_ecCollectLocals = dtb__725; f_Ec_ecInsts = dtb__726; f_Ec_ecClasses = dtb__727; f_Ec_ecConstraints = dtb__728; f_Ec_ecDefTbl = dtb__729; f_Ec_ecGlobalsTbl = dtb__730; f_Ec_ecSolTbl = dtb__731; f_Ec_ecGlobalsComplete = dtb__732; f_Ec_ecClausesTbl = dtb__733; f_Ec_ecCtorTbl = dtb__734; f_Ec_ecCtorFamily = dtb__735; f_Ec_ecHasLinear = dtb__736; f_Ec_ecMetaSpans = dtb__737; f_Ec_ecUseSpans = dtb__738; f_Ec_ecWarnings = dtb__739; f_Ec_ecCounters = dtb__740; f_Ec_ecErrors = dtb__741 } -> dtb__720
  | _ -> failwith "DT: impossible branch"
))

# 347 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDataTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__742; f_Ec_ecSols = dtb__743; f_Ec_ecDefsRev = dtb__744; f_Ec_ecDatas = dtb__745; f_Ec_ecDataTbl = dtb__746; f_Ec_ecDepthRuns = dtb__747; f_Ec_ecGoals = dtb__748; f_Ec_ecLocals = dtb__749; f_Ec_ecCollectLocals = dtb__750; f_Ec_ecInsts = dtb__751; f_Ec_ecClasses = dtb__752; f_Ec_ecConstraints = dtb__753; f_Ec_ecDefTbl = dtb__754; f_Ec_ecGlobalsTbl = dtb__755; f_Ec_ecSolTbl = dtb__756; f_Ec_ecGlobalsComplete = dtb__757; f_Ec_ecClausesTbl = dtb__758; f_Ec_ecCtorTbl = dtb__759; f_Ec_ecCtorFamily = dtb__760; f_Ec_ecHasLinear = dtb__761; f_Ec_ecMetaSpans = dtb__762; f_Ec_ecUseSpans = dtb__763; f_Ec_ecWarnings = dtb__764; f_Ec_ecCounters = dtb__765; f_Ec_ecErrors = dtb__766 } -> dtb__746
  | _ -> failwith "DT: impossible branch"
))

# 350 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthRuns = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__767; f_Ec_ecSols = dtb__768; f_Ec_ecDefsRev = dtb__769; f_Ec_ecDatas = dtb__770; f_Ec_ecDataTbl = dtb__771; f_Ec_ecDepthRuns = dtb__772; f_Ec_ecGoals = dtb__773; f_Ec_ecLocals = dtb__774; f_Ec_ecCollectLocals = dtb__775; f_Ec_ecInsts = dtb__776; f_Ec_ecClasses = dtb__777; f_Ec_ecConstraints = dtb__778; f_Ec_ecDefTbl = dtb__779; f_Ec_ecGlobalsTbl = dtb__780; f_Ec_ecSolTbl = dtb__781; f_Ec_ecGlobalsComplete = dtb__782; f_Ec_ecClausesTbl = dtb__783; f_Ec_ecCtorTbl = dtb__784; f_Ec_ecCtorFamily = dtb__785; f_Ec_ecHasLinear = dtb__786; f_Ec_ecMetaSpans = dtb__787; f_Ec_ecUseSpans = dtb__788; f_Ec_ecWarnings = dtb__789; f_Ec_ecCounters = dtb__790; f_Ec_ecErrors = dtb__791 } -> dtb__772
  | _ -> failwith "DT: impossible branch"
))

# 912 "Vuna/Compiler/Elab/Types.vuna"
let v_newMeta = (fun (ctx : t_Ctx) (ec : t_Ec) -> (let n = (v_ecNext ec) in (let d = (v_ctxDepth ctx) in (let runs = (v_ecDepthRuns ec) in (let runs2 = (let nd_uscrut5 = runs in (match nd_uscrut5 with
  | Vuna_dCore.C_List_Nil -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = d }, Vuna_dCore.C_List_Nil))
  | Vuna_dCore.C_List__x58__x58_ (dtb__792, dtb__793) -> (match dtb__792 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__794; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__795 } -> (if (dtb__795 = d) then runs else (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = d }, runs)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TMeta (n)); B_dData_dTuple.f_Tuple2_t2_u1 = { ec with f_Ec_ecNext = (n + 1); f_Ec_ecDepthRuns = runs2 } })))))

# 351 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGoals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__796; f_Ec_ecSols = dtb__797; f_Ec_ecDefsRev = dtb__798; f_Ec_ecDatas = dtb__799; f_Ec_ecDataTbl = dtb__800; f_Ec_ecDepthRuns = dtb__801; f_Ec_ecGoals = dtb__802; f_Ec_ecLocals = dtb__803; f_Ec_ecCollectLocals = dtb__804; f_Ec_ecInsts = dtb__805; f_Ec_ecClasses = dtb__806; f_Ec_ecConstraints = dtb__807; f_Ec_ecDefTbl = dtb__808; f_Ec_ecGlobalsTbl = dtb__809; f_Ec_ecSolTbl = dtb__810; f_Ec_ecGlobalsComplete = dtb__811; f_Ec_ecClausesTbl = dtb__812; f_Ec_ecCtorTbl = dtb__813; f_Ec_ecCtorFamily = dtb__814; f_Ec_ecHasLinear = dtb__815; f_Ec_ecMetaSpans = dtb__816; f_Ec_ecUseSpans = dtb__817; f_Ec_ecWarnings = dtb__818; f_Ec_ecCounters = dtb__819; f_Ec_ecErrors = dtb__820 } -> dtb__802
  | _ -> failwith "DT: impossible branch"
))

# 452 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddGoal = (fun (ec : t_Ec) (g : t_DtGoal) -> { ec with f_Ec_ecGoals = ((B_dData_dList.v_append (v_ecGoals ec)) (Vuna_dCore.C_List__x58__x58_ (g, Vuna_dCore.C_List_Nil))) })

# 353 "Vuna/Compiler/Elab/Types.vuna"
let v_ecLocals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__821; f_Ec_ecSols = dtb__822; f_Ec_ecDefsRev = dtb__823; f_Ec_ecDatas = dtb__824; f_Ec_ecDataTbl = dtb__825; f_Ec_ecDepthRuns = dtb__826; f_Ec_ecGoals = dtb__827; f_Ec_ecLocals = dtb__828; f_Ec_ecCollectLocals = dtb__829; f_Ec_ecInsts = dtb__830; f_Ec_ecClasses = dtb__831; f_Ec_ecConstraints = dtb__832; f_Ec_ecDefTbl = dtb__833; f_Ec_ecGlobalsTbl = dtb__834; f_Ec_ecSolTbl = dtb__835; f_Ec_ecGlobalsComplete = dtb__836; f_Ec_ecClausesTbl = dtb__837; f_Ec_ecCtorTbl = dtb__838; f_Ec_ecCtorFamily = dtb__839; f_Ec_ecHasLinear = dtb__840; f_Ec_ecMetaSpans = dtb__841; f_Ec_ecUseSpans = dtb__842; f_Ec_ecWarnings = dtb__843; f_Ec_ecCounters = dtb__844; f_Ec_ecErrors = dtb__845 } -> dtb__828
  | _ -> failwith "DT: impossible branch"
))

# 561 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddLocal = (fun (ec : t_Ec) (b : t_DtLocalBind) -> { ec with f_Ec_ecLocals = (Vuna_dCore.C_List__x58__x58_ (b, (v_ecLocals ec))) })

# 566 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRecordBinder = (fun (name : string) (sp : Base_dLoc.t_Span) (ctx : t_Ctx) (ec : t_Ec) -> (if (Vuna_dCore.v_not (ec).f_Ec_ecCollectLocals) then ec else (if (if (if (name = "") then true else (name = "_")) then true else (Base_dLoc.v_isSpanEmpty sp)) then ec else (let nd_uscrut4 = (ctx).f_Ctx_ctxItems in (match nd_uscrut4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__846, dtb__847) -> (match dtb__846 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__848; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__849 } -> ((v_ecAddLocal ec) { f_DtLocalBind_dtLocalBindName = name; f_DtLocalBind_dtLocalBindSpan = sp; f_DtLocalBind_dtLocalBindType = dtb__849; f_DtLocalBind_dtLocalBindCtx = (ctx).f_Ctx_ctxItems })
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> ec
  | _ -> failwith "DT: impossible branch"
)))))

# 355 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCollectLocals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__850; f_Ec_ecSols = dtb__851; f_Ec_ecDefsRev = dtb__852; f_Ec_ecDatas = dtb__853; f_Ec_ecDataTbl = dtb__854; f_Ec_ecDepthRuns = dtb__855; f_Ec_ecGoals = dtb__856; f_Ec_ecLocals = dtb__857; f_Ec_ecCollectLocals = dtb__858; f_Ec_ecInsts = dtb__859; f_Ec_ecClasses = dtb__860; f_Ec_ecConstraints = dtb__861; f_Ec_ecDefTbl = dtb__862; f_Ec_ecGlobalsTbl = dtb__863; f_Ec_ecSolTbl = dtb__864; f_Ec_ecGlobalsComplete = dtb__865; f_Ec_ecClausesTbl = dtb__866; f_Ec_ecCtorTbl = dtb__867; f_Ec_ecCtorFamily = dtb__868; f_Ec_ecHasLinear = dtb__869; f_Ec_ecMetaSpans = dtb__870; f_Ec_ecUseSpans = dtb__871; f_Ec_ecWarnings = dtb__872; f_Ec_ecCounters = dtb__873; f_Ec_ecErrors = dtb__874 } -> dtb__858
  | _ -> failwith "DT: impossible branch"
))

# 357 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInsts = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__875; f_Ec_ecSols = dtb__876; f_Ec_ecDefsRev = dtb__877; f_Ec_ecDatas = dtb__878; f_Ec_ecDataTbl = dtb__879; f_Ec_ecDepthRuns = dtb__880; f_Ec_ecGoals = dtb__881; f_Ec_ecLocals = dtb__882; f_Ec_ecCollectLocals = dtb__883; f_Ec_ecInsts = dtb__884; f_Ec_ecClasses = dtb__885; f_Ec_ecConstraints = dtb__886; f_Ec_ecDefTbl = dtb__887; f_Ec_ecGlobalsTbl = dtb__888; f_Ec_ecSolTbl = dtb__889; f_Ec_ecGlobalsComplete = dtb__890; f_Ec_ecClausesTbl = dtb__891; f_Ec_ecCtorTbl = dtb__892; f_Ec_ecCtorFamily = dtb__893; f_Ec_ecHasLinear = dtb__894; f_Ec_ecMetaSpans = dtb__895; f_Ec_ecUseSpans = dtb__896; f_Ec_ecWarnings = dtb__897; f_Ec_ecCounters = dtb__898; f_Ec_ecErrors = dtb__899 } -> dtb__884
  | _ -> failwith "DT: impossible branch"
))

# 467 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInstRaw = (fun (ec : t_Ec) (i : t_DtInst) -> { ec with f_Ec_ecInsts = ((v_instStorePush (v_ecInsts ec)) i) })

# 455 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInst = (fun (ec : t_Ec) (i : t_DtInst) -> (if ((v_hasInstKey (i).f_DtInst_dtInstKey) (v_ecInstList ec)) then ec else ((v_ecAddInstRaw ec) i)))

# 358 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClasses = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__900; f_Ec_ecSols = dtb__901; f_Ec_ecDefsRev = dtb__902; f_Ec_ecDatas = dtb__903; f_Ec_ecDataTbl = dtb__904; f_Ec_ecDepthRuns = dtb__905; f_Ec_ecGoals = dtb__906; f_Ec_ecLocals = dtb__907; f_Ec_ecCollectLocals = dtb__908; f_Ec_ecInsts = dtb__909; f_Ec_ecClasses = dtb__910; f_Ec_ecConstraints = dtb__911; f_Ec_ecDefTbl = dtb__912; f_Ec_ecGlobalsTbl = dtb__913; f_Ec_ecSolTbl = dtb__914; f_Ec_ecGlobalsComplete = dtb__915; f_Ec_ecClausesTbl = dtb__916; f_Ec_ecCtorTbl = dtb__917; f_Ec_ecCtorFamily = dtb__918; f_Ec_ecHasLinear = dtb__919; f_Ec_ecMetaSpans = dtb__920; f_Ec_ecUseSpans = dtb__921; f_Ec_ecWarnings = dtb__922; f_Ec_ecCounters = dtb__923; f_Ec_ecErrors = dtb__924 } -> dtb__910
  | _ -> failwith "DT: impossible branch"
))

# 470 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddClass = (fun (ec : t_Ec) (c : t_DtClass) -> { ec with f_Ec_ecClasses = ((B_dData_dList.v_append (v_ecClasses ec)) (Vuna_dCore.C_List__x58__x58_ (c, Vuna_dCore.C_List_Nil))) })

# 360 "Vuna/Compiler/Elab/Types.vuna"
let v_ecConstraints = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__925; f_Ec_ecSols = dtb__926; f_Ec_ecDefsRev = dtb__927; f_Ec_ecDatas = dtb__928; f_Ec_ecDataTbl = dtb__929; f_Ec_ecDepthRuns = dtb__930; f_Ec_ecGoals = dtb__931; f_Ec_ecLocals = dtb__932; f_Ec_ecCollectLocals = dtb__933; f_Ec_ecInsts = dtb__934; f_Ec_ecClasses = dtb__935; f_Ec_ecConstraints = dtb__936; f_Ec_ecDefTbl = dtb__937; f_Ec_ecGlobalsTbl = dtb__938; f_Ec_ecSolTbl = dtb__939; f_Ec_ecGlobalsComplete = dtb__940; f_Ec_ecClausesTbl = dtb__941; f_Ec_ecCtorTbl = dtb__942; f_Ec_ecCtorFamily = dtb__943; f_Ec_ecHasLinear = dtb__944; f_Ec_ecMetaSpans = dtb__945; f_Ec_ecUseSpans = dtb__946; f_Ec_ecWarnings = dtb__947; f_Ec_ecCounters = dtb__948; f_Ec_ecErrors = dtb__949 } -> dtb__936
  | _ -> failwith "DT: impossible branch"
))

# 480 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingList = (fun (ec : t_Ec) -> (v_pendingListOf (v_queueOf (v_ecConstraints ec))))

# 484 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingCount = (fun (ec : t_Ec) -> (v_pendingCountOf (v_queueOf (v_ecConstraints ec))))

# 488 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNextConstraintId = (fun (ec : t_Ec) -> (v_idAllocNext (v_idsOf (v_ecConstraints ec))))

# 492 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPopPending = (fun (ec : t_Ec) -> (let nd_uscrut1 = (v_pendingPop (v_queueOf (v_ecConstraints ec))) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__950) -> (match dtb__950 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__951; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__952 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__951; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_ecPutConstraints ec) ((v_setQueue (v_ecConstraints ec)) dtb__952)) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 499 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPushPending = (fun (ec : t_Ec) (c : t_Constraint) -> (let cs = (v_ecConstraints ec) in ((v_ecPutConstraints ec) ((v_setQueue cs) ((v_pendingPush c) (v_queueOf cs))))))

# 506 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPending = (fun (ec : t_Ec) (pending2 : t_Constraint Vuna_dCore.t_List) -> ((v_ecPutConstraints ec) ((v_setQueue (v_ecConstraints ec)) (v_pendingReplace pending2))))

# 511 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddConstraint = (fun (ec : t_Ec) (kind : t_ConstraintKind) (meta : int) (dom : Core_dTerm.t_Value) (span : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (depth : int) -> ((v_ecPutConstraints ec) ((((((v_storeAddConstraint (v_ecConstraints ec)) kind) meta) dom) span) depth)))

# 517 "Vuna/Compiler/Elab/Types.vuna"
let v_ecTriedAt = (fun (ec : t_Ec) (cid : int) -> ((v_retryLast cid) (v_retryOf (v_ecConstraints ec))))

# 521 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRecordTried = (fun (ec : t_Ec) (cid : int) (epoch : int) -> (let cs = (v_ecConstraints ec) in ((v_ecPutConstraints ec) ((v_setRetry cs) (((v_retryRecord cid) epoch) (v_retryOf cs))))))

# 361 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__953; f_Ec_ecSols = dtb__954; f_Ec_ecDefsRev = dtb__955; f_Ec_ecDatas = dtb__956; f_Ec_ecDataTbl = dtb__957; f_Ec_ecDepthRuns = dtb__958; f_Ec_ecGoals = dtb__959; f_Ec_ecLocals = dtb__960; f_Ec_ecCollectLocals = dtb__961; f_Ec_ecInsts = dtb__962; f_Ec_ecClasses = dtb__963; f_Ec_ecConstraints = dtb__964; f_Ec_ecDefTbl = dtb__965; f_Ec_ecGlobalsTbl = dtb__966; f_Ec_ecSolTbl = dtb__967; f_Ec_ecGlobalsComplete = dtb__968; f_Ec_ecClausesTbl = dtb__969; f_Ec_ecCtorTbl = dtb__970; f_Ec_ecCtorFamily = dtb__971; f_Ec_ecHasLinear = dtb__972; f_Ec_ecMetaSpans = dtb__973; f_Ec_ecUseSpans = dtb__974; f_Ec_ecWarnings = dtb__975; f_Ec_ecCounters = dtb__976; f_Ec_ecErrors = dtb__977 } -> dtb__965
  | _ -> failwith "DT: impossible branch"
))

# 636 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddDef = (fun (ec : t_Ec) (d : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (let delta = (if ((v_memDataNameIn (B_dData_dTuple_dOps.v_firstOf d)) (v_ecDatas ec)) then (v_ecDefTbl ec) else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf d)) (B_dData_dTuple_dOps.v_secondOf d)) (v_ecDefTbl ec))) in { ec with f_Ec_ecDefsRev = (Vuna_dCore.C_List__x58__x58_ (d, (v_ecDefsRev ec))); f_Ec_ecDefTbl = delta }))

# 646 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRemoveDefTbl = (fun (name : string) (ec : t_Ec) -> (let t = ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (v_ecDefTbl ec)) in { ec with f_Ec_ecDefTbl = t }))

# 362 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__978; f_Ec_ecSols = dtb__979; f_Ec_ecDefsRev = dtb__980; f_Ec_ecDatas = dtb__981; f_Ec_ecDataTbl = dtb__982; f_Ec_ecDepthRuns = dtb__983; f_Ec_ecGoals = dtb__984; f_Ec_ecLocals = dtb__985; f_Ec_ecCollectLocals = dtb__986; f_Ec_ecInsts = dtb__987; f_Ec_ecClasses = dtb__988; f_Ec_ecConstraints = dtb__989; f_Ec_ecDefTbl = dtb__990; f_Ec_ecGlobalsTbl = dtb__991; f_Ec_ecSolTbl = dtb__992; f_Ec_ecGlobalsComplete = dtb__993; f_Ec_ecClausesTbl = dtb__994; f_Ec_ecCtorTbl = dtb__995; f_Ec_ecCtorFamily = dtb__996; f_Ec_ecHasLinear = dtb__997; f_Ec_ecMetaSpans = dtb__998; f_Ec_ecUseSpans = dtb__999; f_Ec_ecWarnings = dtb__1000; f_Ec_ecCounters = dtb__1001; f_Ec_ecErrors = dtb__1002 } -> dtb__991
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1003; f_Ec_ecSols = dtb__1004; f_Ec_ecDefsRev = dtb__1005; f_Ec_ecDatas = dtb__1006; f_Ec_ecDataTbl = dtb__1007; f_Ec_ecDepthRuns = dtb__1008; f_Ec_ecGoals = dtb__1009; f_Ec_ecLocals = dtb__1010; f_Ec_ecCollectLocals = dtb__1011; f_Ec_ecInsts = dtb__1012; f_Ec_ecClasses = dtb__1013; f_Ec_ecConstraints = dtb__1014; f_Ec_ecDefTbl = dtb__1015; f_Ec_ecGlobalsTbl = dtb__1016; f_Ec_ecSolTbl = dtb__1017; f_Ec_ecGlobalsComplete = dtb__1018; f_Ec_ecClausesTbl = dtb__1019; f_Ec_ecCtorTbl = dtb__1020; f_Ec_ecCtorFamily = dtb__1021; f_Ec_ecHasLinear = dtb__1022; f_Ec_ecMetaSpans = dtb__1023; f_Ec_ecUseSpans = dtb__1024; f_Ec_ecWarnings = dtb__1025; f_Ec_ecCounters = dtb__1026; f_Ec_ecErrors = dtb__1027 } -> dtb__1017
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsP = (fun (ec : t_Ec) -> (((Core_dTerm.v_solsOf (v_ecSolTbl ec)) (v_ecSols ec)) (v_ecDepthRuns ec)))

# 585 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutSols = (fun (ec : t_Ec) (sols2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (let delta = ((v_solsDelta (v_ecSols ec)) sols2) in (let soltbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) delta) (v_ecSolTbl ec)) in { ec with f_Ec_ecSols = sols2; f_Ec_ecSolTbl = soltbl2 })))

# 600 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsCountOf = (fun (ec : t_Ec) -> (B_dContainer_dHashMap.v_size (v_ecSolTbl ec)))

# 604 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPassMarker = (fun (ec : t_Ec) -> (let cs = (v_ecConstraints ec) in (let marker = { f_PassMarker_pmNext = (v_idAllocNext (v_idsOf cs)); f_PassMarker_pmSols = (v_ecSolsCountOf ec) } in ((v_ecPutConstraints ec) ((v_setPass cs) marker)))))

# 612 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDictPassIdle = (fun (ec : t_Ec) -> (let cs = (v_ecConstraints ec) in (((v_passIdle (v_passOf cs)) (v_idAllocNext (v_idsOf cs))) (v_ecSolsCountOf ec))))

# 924 "Vuna/Compiler/Elab/Types.vuna"
let v_forceVal = (fun (ec : t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (v_ecDefTbl ec)) (v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 364 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsComplete = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1028; f_Ec_ecSols = dtb__1029; f_Ec_ecDefsRev = dtb__1030; f_Ec_ecDatas = dtb__1031; f_Ec_ecDataTbl = dtb__1032; f_Ec_ecDepthRuns = dtb__1033; f_Ec_ecGoals = dtb__1034; f_Ec_ecLocals = dtb__1035; f_Ec_ecCollectLocals = dtb__1036; f_Ec_ecInsts = dtb__1037; f_Ec_ecClasses = dtb__1038; f_Ec_ecConstraints = dtb__1039; f_Ec_ecDefTbl = dtb__1040; f_Ec_ecGlobalsTbl = dtb__1041; f_Ec_ecSolTbl = dtb__1042; f_Ec_ecGlobalsComplete = dtb__1043; f_Ec_ecClausesTbl = dtb__1044; f_Ec_ecCtorTbl = dtb__1045; f_Ec_ecCtorFamily = dtb__1046; f_Ec_ecHasLinear = dtb__1047; f_Ec_ecMetaSpans = dtb__1048; f_Ec_ecUseSpans = dtb__1049; f_Ec_ecWarnings = dtb__1050; f_Ec_ecCounters = dtb__1051; f_Ec_ecErrors = dtb__1052 } -> dtb__1043
  | _ -> failwith "DT: impossible branch"
))

# 365 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClausesTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1053; f_Ec_ecSols = dtb__1054; f_Ec_ecDefsRev = dtb__1055; f_Ec_ecDatas = dtb__1056; f_Ec_ecDataTbl = dtb__1057; f_Ec_ecDepthRuns = dtb__1058; f_Ec_ecGoals = dtb__1059; f_Ec_ecLocals = dtb__1060; f_Ec_ecCollectLocals = dtb__1061; f_Ec_ecInsts = dtb__1062; f_Ec_ecClasses = dtb__1063; f_Ec_ecConstraints = dtb__1064; f_Ec_ecDefTbl = dtb__1065; f_Ec_ecGlobalsTbl = dtb__1066; f_Ec_ecSolTbl = dtb__1067; f_Ec_ecGlobalsComplete = dtb__1068; f_Ec_ecClausesTbl = dtb__1069; f_Ec_ecCtorTbl = dtb__1070; f_Ec_ecCtorFamily = dtb__1071; f_Ec_ecHasLinear = dtb__1072; f_Ec_ecMetaSpans = dtb__1073; f_Ec_ecUseSpans = dtb__1074; f_Ec_ecWarnings = dtb__1075; f_Ec_ecCounters = dtb__1076; f_Ec_ecErrors = dtb__1077 } -> dtb__1069
  | _ -> failwith "DT: impossible branch"
))

# 367 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1078; f_Ec_ecSols = dtb__1079; f_Ec_ecDefsRev = dtb__1080; f_Ec_ecDatas = dtb__1081; f_Ec_ecDataTbl = dtb__1082; f_Ec_ecDepthRuns = dtb__1083; f_Ec_ecGoals = dtb__1084; f_Ec_ecLocals = dtb__1085; f_Ec_ecCollectLocals = dtb__1086; f_Ec_ecInsts = dtb__1087; f_Ec_ecClasses = dtb__1088; f_Ec_ecConstraints = dtb__1089; f_Ec_ecDefTbl = dtb__1090; f_Ec_ecGlobalsTbl = dtb__1091; f_Ec_ecSolTbl = dtb__1092; f_Ec_ecGlobalsComplete = dtb__1093; f_Ec_ecClausesTbl = dtb__1094; f_Ec_ecCtorTbl = dtb__1095; f_Ec_ecCtorFamily = dtb__1096; f_Ec_ecHasLinear = dtb__1097; f_Ec_ecMetaSpans = dtb__1098; f_Ec_ecUseSpans = dtb__1099; f_Ec_ecWarnings = dtb__1100; f_Ec_ecCounters = dtb__1101; f_Ec_ecErrors = dtb__1102 } -> dtb__1095
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorFamily = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1103; f_Ec_ecSols = dtb__1104; f_Ec_ecDefsRev = dtb__1105; f_Ec_ecDatas = dtb__1106; f_Ec_ecDataTbl = dtb__1107; f_Ec_ecDepthRuns = dtb__1108; f_Ec_ecGoals = dtb__1109; f_Ec_ecLocals = dtb__1110; f_Ec_ecCollectLocals = dtb__1111; f_Ec_ecInsts = dtb__1112; f_Ec_ecClasses = dtb__1113; f_Ec_ecConstraints = dtb__1114; f_Ec_ecDefTbl = dtb__1115; f_Ec_ecGlobalsTbl = dtb__1116; f_Ec_ecSolTbl = dtb__1117; f_Ec_ecGlobalsComplete = dtb__1118; f_Ec_ecClausesTbl = dtb__1119; f_Ec_ecCtorTbl = dtb__1120; f_Ec_ecCtorFamily = dtb__1121; f_Ec_ecHasLinear = dtb__1122; f_Ec_ecMetaSpans = dtb__1123; f_Ec_ecUseSpans = dtb__1124; f_Ec_ecWarnings = dtb__1125; f_Ec_ecCounters = dtb__1126; f_Ec_ecErrors = dtb__1127 } -> dtb__1121
  | _ -> failwith "DT: impossible branch"
))

# 372 "Vuna/Compiler/Elab/Types.vuna"
let v_ecHasLinear = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1128; f_Ec_ecSols = dtb__1129; f_Ec_ecDefsRev = dtb__1130; f_Ec_ecDatas = dtb__1131; f_Ec_ecDataTbl = dtb__1132; f_Ec_ecDepthRuns = dtb__1133; f_Ec_ecGoals = dtb__1134; f_Ec_ecLocals = dtb__1135; f_Ec_ecCollectLocals = dtb__1136; f_Ec_ecInsts = dtb__1137; f_Ec_ecClasses = dtb__1138; f_Ec_ecConstraints = dtb__1139; f_Ec_ecDefTbl = dtb__1140; f_Ec_ecGlobalsTbl = dtb__1141; f_Ec_ecSolTbl = dtb__1142; f_Ec_ecGlobalsComplete = dtb__1143; f_Ec_ecClausesTbl = dtb__1144; f_Ec_ecCtorTbl = dtb__1145; f_Ec_ecCtorFamily = dtb__1146; f_Ec_ecHasLinear = dtb__1147; f_Ec_ecMetaSpans = dtb__1148; f_Ec_ecUseSpans = dtb__1149; f_Ec_ecWarnings = dtb__1150; f_Ec_ecCounters = dtb__1151; f_Ec_ecErrors = dtb__1152 } -> dtb__1147
  | _ -> failwith "DT: impossible branch"
))

# 698 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddData = (fun (ec : t_Ec) (d : t_DtData) -> (let ctortbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (v_dataCtorPairs d)) (v_ecCtorTbl ec)) in (let datatbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = d }, Vuna_dCore.C_List_Nil))) (v_ecDataTbl ec)) in { ec with f_Ec_ecDatas = ((B_dData_dList.v_append (v_ecDatas ec)) (Vuna_dCore.C_List__x58__x58_ (d, Vuna_dCore.C_List_Nil))); f_Ec_ecDataTbl = datatbl2; f_Ec_ecCtorTbl = ctortbl2; f_Ec_ecCtorFamily = ((B_dData_dList.v_append (v_ecCtorFamily ec)) (Vuna_dCore.C_List__x58__x58_ ((v_ctorFamilyEntryOf d), Vuna_dCore.C_List_Nil))); f_Ec_ecHasLinear = (if (v_dtDataLinear d) then true else (v_ecHasLinear ec)) })))

# 374 "Vuna/Compiler/Elab/Types.vuna"
let v_ecMetaSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1153; f_Ec_ecSols = dtb__1154; f_Ec_ecDefsRev = dtb__1155; f_Ec_ecDatas = dtb__1156; f_Ec_ecDataTbl = dtb__1157; f_Ec_ecDepthRuns = dtb__1158; f_Ec_ecGoals = dtb__1159; f_Ec_ecLocals = dtb__1160; f_Ec_ecCollectLocals = dtb__1161; f_Ec_ecInsts = dtb__1162; f_Ec_ecClasses = dtb__1163; f_Ec_ecConstraints = dtb__1164; f_Ec_ecDefTbl = dtb__1165; f_Ec_ecGlobalsTbl = dtb__1166; f_Ec_ecSolTbl = dtb__1167; f_Ec_ecGlobalsComplete = dtb__1168; f_Ec_ecClausesTbl = dtb__1169; f_Ec_ecCtorTbl = dtb__1170; f_Ec_ecCtorFamily = dtb__1171; f_Ec_ecHasLinear = dtb__1172; f_Ec_ecMetaSpans = dtb__1173; f_Ec_ecUseSpans = dtb__1174; f_Ec_ecWarnings = dtb__1175; f_Ec_ecCounters = dtb__1176; f_Ec_ecErrors = dtb__1177 } -> dtb__1173
  | _ -> failwith "DT: impossible branch"
))

# 375 "Vuna/Compiler/Elab/Types.vuna"
let v_ecUseSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1178; f_Ec_ecSols = dtb__1179; f_Ec_ecDefsRev = dtb__1180; f_Ec_ecDatas = dtb__1181; f_Ec_ecDataTbl = dtb__1182; f_Ec_ecDepthRuns = dtb__1183; f_Ec_ecGoals = dtb__1184; f_Ec_ecLocals = dtb__1185; f_Ec_ecCollectLocals = dtb__1186; f_Ec_ecInsts = dtb__1187; f_Ec_ecClasses = dtb__1188; f_Ec_ecConstraints = dtb__1189; f_Ec_ecDefTbl = dtb__1190; f_Ec_ecGlobalsTbl = dtb__1191; f_Ec_ecSolTbl = dtb__1192; f_Ec_ecGlobalsComplete = dtb__1193; f_Ec_ecClausesTbl = dtb__1194; f_Ec_ecCtorTbl = dtb__1195; f_Ec_ecCtorFamily = dtb__1196; f_Ec_ecHasLinear = dtb__1197; f_Ec_ecMetaSpans = dtb__1198; f_Ec_ecUseSpans = dtb__1199; f_Ec_ecWarnings = dtb__1200; f_Ec_ecCounters = dtb__1201; f_Ec_ecErrors = dtb__1202 } -> dtb__1199
  | _ -> failwith "DT: impossible branch"
))

# 377 "Vuna/Compiler/Elab/Types.vuna"
let v_ecWarnings = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1203; f_Ec_ecSols = dtb__1204; f_Ec_ecDefsRev = dtb__1205; f_Ec_ecDatas = dtb__1206; f_Ec_ecDataTbl = dtb__1207; f_Ec_ecDepthRuns = dtb__1208; f_Ec_ecGoals = dtb__1209; f_Ec_ecLocals = dtb__1210; f_Ec_ecCollectLocals = dtb__1211; f_Ec_ecInsts = dtb__1212; f_Ec_ecClasses = dtb__1213; f_Ec_ecConstraints = dtb__1214; f_Ec_ecDefTbl = dtb__1215; f_Ec_ecGlobalsTbl = dtb__1216; f_Ec_ecSolTbl = dtb__1217; f_Ec_ecGlobalsComplete = dtb__1218; f_Ec_ecClausesTbl = dtb__1219; f_Ec_ecCtorTbl = dtb__1220; f_Ec_ecCtorFamily = dtb__1221; f_Ec_ecHasLinear = dtb__1222; f_Ec_ecMetaSpans = dtb__1223; f_Ec_ecUseSpans = dtb__1224; f_Ec_ecWarnings = dtb__1225; f_Ec_ecCounters = dtb__1226; f_Ec_ecErrors = dtb__1227 } -> dtb__1225
  | _ -> failwith "DT: impossible branch"
))

# 742 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddWarning = (fun (ec : t_Ec) (d : Base_dDiagnostic.t_Diagnostic) -> ((v_ecPutWarnings ec) ((B_dData_dList.v_append (v_ecWarnings ec)) (Vuna_dCore.C_List__x58__x58_ (d, Vuna_dCore.C_List_Nil)))))

# 380 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCounters = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1228; f_Ec_ecSols = dtb__1229; f_Ec_ecDefsRev = dtb__1230; f_Ec_ecDatas = dtb__1231; f_Ec_ecDataTbl = dtb__1232; f_Ec_ecDepthRuns = dtb__1233; f_Ec_ecGoals = dtb__1234; f_Ec_ecLocals = dtb__1235; f_Ec_ecCollectLocals = dtb__1236; f_Ec_ecInsts = dtb__1237; f_Ec_ecClasses = dtb__1238; f_Ec_ecConstraints = dtb__1239; f_Ec_ecDefTbl = dtb__1240; f_Ec_ecGlobalsTbl = dtb__1241; f_Ec_ecSolTbl = dtb__1242; f_Ec_ecGlobalsComplete = dtb__1243; f_Ec_ecClausesTbl = dtb__1244; f_Ec_ecCtorTbl = dtb__1245; f_Ec_ecCtorFamily = dtb__1246; f_Ec_ecHasLinear = dtb__1247; f_Ec_ecMetaSpans = dtb__1248; f_Ec_ecUseSpans = dtb__1249; f_Ec_ecWarnings = dtb__1250; f_Ec_ecCounters = dtb__1251; f_Ec_ecErrors = dtb__1252 } -> dtb__1251
  | _ -> failwith "DT: impossible branch"
))

# 746 "Vuna/Compiler/Elab/Types.vuna"
let v_ecBump = (fun (ec : t_Ec) (k : string) -> { ec with f_Ec_ecCounters = (Vuna_dCore.C_List__x58__x58_ (k, (v_ecCounters ec))) })

# 382 "Vuna/Compiler/Elab/Types.vuna"
let v_ecErrors = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1253; f_Ec_ecSols = dtb__1254; f_Ec_ecDefsRev = dtb__1255; f_Ec_ecDatas = dtb__1256; f_Ec_ecDataTbl = dtb__1257; f_Ec_ecDepthRuns = dtb__1258; f_Ec_ecGoals = dtb__1259; f_Ec_ecLocals = dtb__1260; f_Ec_ecCollectLocals = dtb__1261; f_Ec_ecInsts = dtb__1262; f_Ec_ecClasses = dtb__1263; f_Ec_ecConstraints = dtb__1264; f_Ec_ecDefTbl = dtb__1265; f_Ec_ecGlobalsTbl = dtb__1266; f_Ec_ecSolTbl = dtb__1267; f_Ec_ecGlobalsComplete = dtb__1268; f_Ec_ecClausesTbl = dtb__1269; f_Ec_ecCtorTbl = dtb__1270; f_Ec_ecCtorFamily = dtb__1271; f_Ec_ecHasLinear = dtb__1272; f_Ec_ecMetaSpans = dtb__1273; f_Ec_ecUseSpans = dtb__1274; f_Ec_ecWarnings = dtb__1275; f_Ec_ecCounters = dtb__1276; f_Ec_ecErrors = dtb__1277 } -> dtb__1277
  | _ -> failwith "DT: impossible branch"
))

# 750 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddError = (fun (ec : t_Ec) (d : Base_dDiagnostic.t_Diagnostic) -> { ec with f_Ec_ecErrors = (Vuna_dCore.C_List__x58__x58_ (d, (v_ecErrors ec))) })

# 767 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxItems = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1278; f_Ctx_ctxEnvF = dtb__1279; f_Ctx_ctxRefVals = dtb__1280; f_Ctx_ctxDepthF = dtb__1281; f_Ctx_ctxEnvRF = dtb__1282 } -> dtb__1278
  | _ -> failwith "DT: impossible branch"
))

# 768 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1283; f_Ctx_ctxEnvF = dtb__1284; f_Ctx_ctxRefVals = dtb__1285; f_Ctx_ctxDepthF = dtb__1286; f_Ctx_ctxEnvRF = dtb__1287 } -> dtb__1284
  | _ -> failwith "DT: impossible branch"
))

# 769 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefVals = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1288; f_Ctx_ctxEnvF = dtb__1289; f_Ctx_ctxRefVals = dtb__1290; f_Ctx_ctxDepthF = dtb__1291; f_Ctx_ctxEnvRF = dtb__1292 } -> dtb__1290
  | _ -> failwith "DT: impossible branch"
))

# 772 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepthF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1293; f_Ctx_ctxEnvF = dtb__1294; f_Ctx_ctxRefVals = dtb__1295; f_Ctx_ctxDepthF = dtb__1296; f_Ctx_ctxEnvRF = dtb__1297 } -> dtb__1296
  | _ -> failwith "DT: impossible branch"
))

# 774 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvRF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1298; f_Ctx_ctxEnvF = dtb__1299; f_Ctx_ctxRefVals = dtb__1300; f_Ctx_ctxDepthF = dtb__1301; f_Ctx_ctxEnvRF = dtb__1302 } -> dtb__1302
  | _ -> failwith "DT: impossible branch"
))

# 931 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDatas = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1303; f_DtProgram_dtProgDefs = dtb__1304; f_DtProgram_dtProgGoals = dtb__1305; f_DtProgram_dtProgSols = dtb__1306; f_DtProgram_dtProgGlobals = dtb__1307; f_DtProgram_dtProgInsts = dtb__1308; f_DtProgram_dtProgClasses = dtb__1309; f_DtProgram_dtProgNext = dtb__1310; f_DtProgram_dtProgDepths = dtb__1311; f_DtProgram_dtProgWarnings = dtb__1312 } -> dtb__1303
  | _ -> failwith "DT: impossible branch"
))

# 932 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDefs = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1313; f_DtProgram_dtProgDefs = dtb__1314; f_DtProgram_dtProgGoals = dtb__1315; f_DtProgram_dtProgSols = dtb__1316; f_DtProgram_dtProgGlobals = dtb__1317; f_DtProgram_dtProgInsts = dtb__1318; f_DtProgram_dtProgClasses = dtb__1319; f_DtProgram_dtProgNext = dtb__1320; f_DtProgram_dtProgDepths = dtb__1321; f_DtProgram_dtProgWarnings = dtb__1322 } -> dtb__1314
  | _ -> failwith "DT: impossible branch"
))

# 933 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGoals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1323; f_DtProgram_dtProgDefs = dtb__1324; f_DtProgram_dtProgGoals = dtb__1325; f_DtProgram_dtProgSols = dtb__1326; f_DtProgram_dtProgGlobals = dtb__1327; f_DtProgram_dtProgInsts = dtb__1328; f_DtProgram_dtProgClasses = dtb__1329; f_DtProgram_dtProgNext = dtb__1330; f_DtProgram_dtProgDepths = dtb__1331; f_DtProgram_dtProgWarnings = dtb__1332 } -> dtb__1325
  | _ -> failwith "DT: impossible branch"
))

# 934 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgSols = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1333; f_DtProgram_dtProgDefs = dtb__1334; f_DtProgram_dtProgGoals = dtb__1335; f_DtProgram_dtProgSols = dtb__1336; f_DtProgram_dtProgGlobals = dtb__1337; f_DtProgram_dtProgInsts = dtb__1338; f_DtProgram_dtProgClasses = dtb__1339; f_DtProgram_dtProgNext = dtb__1340; f_DtProgram_dtProgDepths = dtb__1341; f_DtProgram_dtProgWarnings = dtb__1342 } -> dtb__1336
  | _ -> failwith "DT: impossible branch"
))

# 935 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGlobals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1343; f_DtProgram_dtProgDefs = dtb__1344; f_DtProgram_dtProgGoals = dtb__1345; f_DtProgram_dtProgSols = dtb__1346; f_DtProgram_dtProgGlobals = dtb__1347; f_DtProgram_dtProgInsts = dtb__1348; f_DtProgram_dtProgClasses = dtb__1349; f_DtProgram_dtProgNext = dtb__1350; f_DtProgram_dtProgDepths = dtb__1351; f_DtProgram_dtProgWarnings = dtb__1352 } -> dtb__1347
  | _ -> failwith "DT: impossible branch"
))

# 936 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgInsts = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1353; f_DtProgram_dtProgDefs = dtb__1354; f_DtProgram_dtProgGoals = dtb__1355; f_DtProgram_dtProgSols = dtb__1356; f_DtProgram_dtProgGlobals = dtb__1357; f_DtProgram_dtProgInsts = dtb__1358; f_DtProgram_dtProgClasses = dtb__1359; f_DtProgram_dtProgNext = dtb__1360; f_DtProgram_dtProgDepths = dtb__1361; f_DtProgram_dtProgWarnings = dtb__1362 } -> dtb__1358
  | _ -> failwith "DT: impossible branch"
))

# 937 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgClasses = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1363; f_DtProgram_dtProgDefs = dtb__1364; f_DtProgram_dtProgGoals = dtb__1365; f_DtProgram_dtProgSols = dtb__1366; f_DtProgram_dtProgGlobals = dtb__1367; f_DtProgram_dtProgInsts = dtb__1368; f_DtProgram_dtProgClasses = dtb__1369; f_DtProgram_dtProgNext = dtb__1370; f_DtProgram_dtProgDepths = dtb__1371; f_DtProgram_dtProgWarnings = dtb__1372 } -> dtb__1369
  | _ -> failwith "DT: impossible branch"
))

# 938 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgNext = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1373; f_DtProgram_dtProgDefs = dtb__1374; f_DtProgram_dtProgGoals = dtb__1375; f_DtProgram_dtProgSols = dtb__1376; f_DtProgram_dtProgGlobals = dtb__1377; f_DtProgram_dtProgInsts = dtb__1378; f_DtProgram_dtProgClasses = dtb__1379; f_DtProgram_dtProgNext = dtb__1380; f_DtProgram_dtProgDepths = dtb__1381; f_DtProgram_dtProgWarnings = dtb__1382 } -> dtb__1380
  | _ -> failwith "DT: impossible branch"
))

# 940 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDepths = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1383; f_DtProgram_dtProgDefs = dtb__1384; f_DtProgram_dtProgGoals = dtb__1385; f_DtProgram_dtProgSols = dtb__1386; f_DtProgram_dtProgGlobals = dtb__1387; f_DtProgram_dtProgInsts = dtb__1388; f_DtProgram_dtProgClasses = dtb__1389; f_DtProgram_dtProgNext = dtb__1390; f_DtProgram_dtProgDepths = dtb__1391; f_DtProgram_dtProgWarnings = dtb__1392 } -> dtb__1391
  | _ -> failwith "DT: impossible branch"
))

# 942 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgWarnings = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1393; f_DtProgram_dtProgDefs = dtb__1394; f_DtProgram_dtProgGoals = dtb__1395; f_DtProgram_dtProgSols = dtb__1396; f_DtProgram_dtProgGlobals = dtb__1397; f_DtProgram_dtProgInsts = dtb__1398; f_DtProgram_dtProgClasses = dtb__1399; f_DtProgram_dtProgNext = dtb__1400; f_DtProgram_dtProgDepths = dtb__1401; f_DtProgram_dtProgWarnings = dtb__1402 } -> dtb__1402
  | _ -> failwith "DT: impossible branch"
))
