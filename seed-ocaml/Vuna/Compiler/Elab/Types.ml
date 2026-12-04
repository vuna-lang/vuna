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
and t_ConstraintStore = { f_ConstraintStore_csPending : t_Constraint B_dContainer_dQueue.t_Queue; f_ConstraintStore_csNextId : int; f_ConstraintStore_csTried : (int, int) B_dContainer_dHashMap.t_HashMap; f_ConstraintStore_csPassNext : int; f_ConstraintStore_csPassSols : int; f_ConstraintStore_csCtorIndexComplete : bool }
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
  | Core_dTerm.C_Term_TApp (dtb__60, dtb__61, dtb__62) -> (let nd_uscrut4 = (v_flattenTaggedApp dtb__60) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> (match dtb__63 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__64; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__65 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__64; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__65) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__61; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__62 }, B_dData_dList.C_List_Nil))) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 162 "Vuna/Compiler/Elab/Types.vuna"
let v_instFamilyOf = (fun (i : t_DtInst) -> (let nd_uscrut1 = (v_flattenTaggedApp (i).f_DtInst_dtInstHead) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (match dtb__66 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__67; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__68 } -> dtb__67
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 169 "Vuna/Compiler/Elab/Types.vuna"
let v_instStoreEmpty = { f_InstStore_instsList = B_dData_dList.C_List_Nil; f_InstStore_instsByFamily = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil) }

# 179 "Vuna/Compiler/Elab/Types.vuna"
let v_instStorePush = (fun (store : t_InstStore) (i : t_DtInst) -> (let fam = (v_instFamilyOf i) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> dtb__69
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in { f_InstStore_instsList = ((B_dData_dList.v_append (store).f_InstStore_instsList) (B_dData_dList.C_List__x58__x58_ (i, B_dData_dList.C_List_Nil))); f_InstStore_instsByFamily = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) fam) ((B_dData_dList.v_append bucket) (B_dData_dList.C_List__x58__x58_ (i, B_dData_dList.C_List_Nil)))) (store).f_InstStore_instsByFamily) })))

# 174 "Vuna/Compiler/Elab/Types.vuna"
let rec v_instStoreOf = (fun (mc0 : t_DtInst B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> ((v_instStorePush (v_instStoreOf dtb__71)) dtb__70)
  | B_dData_dList.C_List_Nil -> v_instStoreEmpty
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Elab/Types.vuna"
let v_instStoreFamily = (fun (store : t_InstStore) (fam : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> dtb__72
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 236 "Vuna/Compiler/Elab/Types.vuna"
let v_csEmpty = { f_ConstraintStore_csPending = B_dContainer_dQueue.v_empty; f_ConstraintStore_csNextId = 0; f_ConstraintStore_csTried = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_ConstraintStore_csPassNext = (0 - 1); f_ConstraintStore_csPassSols = (0 - 1); f_ConstraintStore_csCtorIndexComplete = false }

# 282 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutNext = (fun (ec : t_Ec) (n : int) -> { ec with f_Ec_ecNext = n })

# 285 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutClausesTbl = (fun (ec : t_Ec) (ctbl2 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecClausesTbl = ctbl2 })

# 289 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefs = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__73; f_Ec_ecSols = dtb__74; f_Ec_ecDefsRev = dtb__75; f_Ec_ecDatas = dtb__76; f_Ec_ecDataTbl = dtb__77; f_Ec_ecDepthOfMeta = dtb__78; f_Ec_ecGoals = dtb__79; f_Ec_ecInsts = dtb__80; f_Ec_ecClasses = dtb__81; f_Ec_ecConstraints = dtb__82; f_Ec_ecDefTbl = dtb__83; f_Ec_ecGlobalsTbl = dtb__84; f_Ec_ecSolTbl = dtb__85; f_Ec_ecDepthTbl = dtb__86; f_Ec_ecGlobalsComplete = dtb__87; f_Ec_ecClausesTbl = dtb__88; f_Ec_ecCtorTbl = dtb__89; f_Ec_ecCtorFamily = dtb__90; f_Ec_ecHasLinear = dtb__91; f_Ec_ecMetaSpans = dtb__92; f_Ec_ecUseSpans = dtb__93; f_Ec_ecWarnings = dtb__94; f_Ec_ecCounters = dtb__95; f_Ec_ecErrors = dtb__96 } -> (B_dData_dList.v_reverse dtb__75)
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutGlobalsTbl = (fun (ec : t_Ec) (gtbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecGlobalsTbl = gtbl2 })

# 303 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSetGlobalsComplete = (fun (ec : t_Ec) (g : bool) -> { ec with f_Ec_ecGlobalsComplete = g })

# 309 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstList = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__97; f_Ec_ecSols = dtb__98; f_Ec_ecDefsRev = dtb__99; f_Ec_ecDatas = dtb__100; f_Ec_ecDataTbl = dtb__101; f_Ec_ecDepthOfMeta = dtb__102; f_Ec_ecGoals = dtb__103; f_Ec_ecInsts = dtb__104; f_Ec_ecClasses = dtb__105; f_Ec_ecConstraints = dtb__106; f_Ec_ecDefTbl = dtb__107; f_Ec_ecGlobalsTbl = dtb__108; f_Ec_ecSolTbl = dtb__109; f_Ec_ecDepthTbl = dtb__110; f_Ec_ecGlobalsComplete = dtb__111; f_Ec_ecClausesTbl = dtb__112; f_Ec_ecCtorTbl = dtb__113; f_Ec_ecCtorFamily = dtb__114; f_Ec_ecHasLinear = dtb__115; f_Ec_ecMetaSpans = dtb__116; f_Ec_ecUseSpans = dtb__117; f_Ec_ecWarnings = dtb__118; f_Ec_ecCounters = dtb__119; f_Ec_ecErrors = dtb__120 } -> (dtb__104).f_InstStore_instsList
  | _ -> failwith "DT: impossible branch"
))

# 313 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsFamily = (fun (mc0 : t_Ec) (mc1 : string) -> (match mc0 with
  | { f_Ec_ecNext = dtb__121; f_Ec_ecSols = dtb__122; f_Ec_ecDefsRev = dtb__123; f_Ec_ecDatas = dtb__124; f_Ec_ecDataTbl = dtb__125; f_Ec_ecDepthOfMeta = dtb__126; f_Ec_ecGoals = dtb__127; f_Ec_ecInsts = dtb__128; f_Ec_ecClasses = dtb__129; f_Ec_ecConstraints = dtb__130; f_Ec_ecDefTbl = dtb__131; f_Ec_ecGlobalsTbl = dtb__132; f_Ec_ecSolTbl = dtb__133; f_Ec_ecDepthTbl = dtb__134; f_Ec_ecGlobalsComplete = dtb__135; f_Ec_ecClausesTbl = dtb__136; f_Ec_ecCtorTbl = dtb__137; f_Ec_ecCtorFamily = dtb__138; f_Ec_ecHasLinear = dtb__139; f_Ec_ecMetaSpans = dtb__140; f_Ec_ecUseSpans = dtb__141; f_Ec_ecWarnings = dtb__142; f_Ec_ecCounters = dtb__143; f_Ec_ecErrors = dtb__144 } -> ((v_instStoreFamily dtb__128) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vuna/Compiler/Elab/Types.vuna"
let rec v_bucketCount = (fun (mc0 : (string, t_DtInst B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> ((B_dData_dList.v_length (B_dData_dTuple_dOps.v_secondOf dtb__145)) + (v_bucketCount dtb__146))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Compiler/Elab/Types.vuna"
let rec v_instNamesEq = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__147, dtb__148) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (if (dtb__147 = dtb__149) then ((v_instNamesEq dtb__148) dtb__150) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 355 "Vuna/Compiler/Elab/Types.vuna"
let rec v_hasInstKey = (fun (mc0 : string) (mc1 : t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (if ((dtb__153).f_DtInst_dtInstKey = mc0) then true else ((v_hasInstKey mc0) dtb__154))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 360 "Vuna/Compiler/Elab/Types.vuna"
let rec v_hasInstSym = (fun (mc0 : string) (mc1 : t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (if ((dtb__155).f_DtInst_dtInstSym = mc0) then true else ((v_hasInstSym mc0) dtb__156))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 373 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutConstraints = (fun (ec : t_Ec) (cons2 : t_ConstraintStore) -> { ec with f_Ec_ecConstraints = cons2 })

# 448 "Vuna/Compiler/Elab/Types.vuna"
let v_ecEmpty = { f_Ec_ecNext = 0; f_Ec_ecSols = B_dData_dList.C_List_Nil; f_Ec_ecDefsRev = B_dData_dList.C_List_Nil; f_Ec_ecDatas = B_dData_dList.C_List_Nil; f_Ec_ecDataTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecDepthOfMeta = B_dData_dList.C_List_Nil; f_Ec_ecGoals = B_dData_dList.C_List_Nil; f_Ec_ecInsts = v_instStoreEmpty; f_Ec_ecClasses = B_dData_dList.C_List_Nil; f_Ec_ecConstraints = v_csEmpty; f_Ec_ecDefTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecGlobalsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecSolTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Ec_ecDepthTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Ec_ecGlobalsComplete = false; f_Ec_ecClausesTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecCtorTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecCtorFamily = B_dData_dList.C_List_Nil; f_Ec_ecHasLinear = false; f_Ec_ecMetaSpans = B_dData_dList.C_List_Nil; f_Ec_ecUseSpans = B_dData_dList.C_List_Nil; f_Ec_ecWarnings = B_dData_dList.C_List_Nil; f_Ec_ecCounters = B_dData_dList.C_List_Nil; f_Ec_ecErrors = B_dData_dList.C_List_Nil }

# 536 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_prefixUntilId = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (match dtb__157 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__159; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__160 } -> (if (dtb__159 = mc0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__159; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__160 }, ((v_prefixUntilId mc0) dtb__158))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 532 "Vuna/Compiler/Elab/Types.vuna"
let v_solsDelta = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (match dtb__161 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__163; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__164 } -> ((v_prefixUntilId dtb__163) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 566 "Vuna/Compiler/Elab/Types.vuna"
let rec v_explicitPiArity = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__165, dtb__166, dtb__167, dtb__168, dtb__169) -> (if dtb__166 then (v_explicitPiArity dtb__169) else (1 + (v_explicitPiArity dtb__169)))
  | _ -> 0
))

# 586 "Vuna/Compiler/Elab/Types.vuna"
let rec v_anyNonVarArg = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__170, dtb__171) -> (match dtb__170 with
  | Core_dTerm.C_Term_TVar (dtb__172, dtb__173, dtb__174) -> (v_anyNonVarArg dtb__171)
  | _ -> true
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 640 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutMetaSpans = (fun (ec : t_Ec) (mspans2 : (int, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> { ec with f_Ec_ecMetaSpans = mspans2 })

# 644 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutUseSpans = (fun (ec : t_Ec) (uspans2 : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> { ec with f_Ec_ecUseSpans = uspans2 })

# 650 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutWarnings = (fun (ec : t_Ec) (warnings2 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> { ec with f_Ec_ecWarnings = warnings2 })

# 689 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepth = (fun (ctx : t_Ctx) -> (ctx).f_Ctx_ctxDepthF)

# 692 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBind = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__175; f_Ctx_ctxEnvF = dtb__176; f_Ctx_ctxRefVals = dtb__177; f_Ctx_ctxDepthF = dtb__178; f_Ctx_ctxEnvRF = dtb__179 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__178, B_dData_dList.C_List_Nil)))) in { f_Ctx_ctxItems = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__175)); f_Ctx_ctxEnvF = (B_dData_dList.C_List__x58__x58_ (v, dtb__176)); f_Ctx_ctxRefVals = dtb__177; f_Ctx_ctxDepthF = (dtb__178 + 1); f_Ctx_ctxEnvRF = (B_dData_dList.C_List__x58__x58_ (v, dtb__179)) })
  | _ -> failwith "DT: impossible branch"
))

# 699 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBindValue = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__180; f_Ctx_ctxEnvF = dtb__181; f_Ctx_ctxRefVals = dtb__182; f_Ctx_ctxDepthF = dtb__183; f_Ctx_ctxEnvRF = dtb__184 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__183, B_dData_dList.C_List_Nil)))) in { f_Ctx_ctxItems = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = ((Core_dEval.v_quote dtb__183) mc1) }, dtb__180)); f_Ctx_ctxEnvF = (B_dData_dList.C_List__x58__x58_ (v, dtb__181)); f_Ctx_ctxRefVals = dtb__182; f_Ctx_ctxDepthF = (dtb__183 + 1); f_Ctx_ctxEnvRF = (B_dData_dList.C_List__x58__x58_ (v, dtb__184)) })
  | _ -> failwith "DT: impossible branch"
))

# 712 "Vuna/Compiler/Elab/Types.vuna"
let rec v_ctxLookupAt = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__185, dtb__186) -> (match dtb__185 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__187; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__188 } -> (if (dtb__187 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__188 })) else (((v_ctxLookupAt mc0) dtb__186) (mc2 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 717 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxLookup = (fun (name : string) (ctx : t_Ctx) -> (((v_ctxLookupAt name) (ctx).f_Ctx_ctxItems) 0))

# 726 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_ctxEnvAt = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (match dtb__189 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__191; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__192 } -> (B_dData_dList.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__191, ((mc2 - mc1) - 1), B_dData_dList.C_List_Nil)))), (((v_ctxEnvAt dtb__190) (mc1 + 1)) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 742 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnv = (fun (mc0 : t_CtxEnvView) (mc1 : t_Ctx) -> (match mc0 with
  | C_CtxEnvView_CtxEnvRefined -> (mc1).f_Ctx_ctxEnvRF
  | C_CtxEnvView_CtxEnvDeclared -> (match mc1 with
  | { f_Ctx_ctxItems = dtb__193; f_Ctx_ctxEnvF = dtb__194; f_Ctx_ctxRefVals = dtb__195; f_Ctx_ctxDepthF = dtb__196; f_Ctx_ctxEnvRF = dtb__197 } -> dtb__194
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 796 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineLookup = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__198, dtb__199) -> (match dtb__198 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__200; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__201 } -> (if (dtb__200 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__201)) else ((v_refineLookup mc0) dtb__199))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 749 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineValue = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> (if (mc1 <= 0) then mc2 else (match mc2 with
  | Core_dTerm.C_Value_VNeutral (dtb__202) -> (match dtb__202 with
  | Core_dTerm.C_Neutral_NVar (dtb__203, dtb__204, dtb__205) -> (let sp2 = ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__205) in (match ((v_refineLookup dtb__204) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__206) -> ((Core_dEval.v_applySpine (((v_refineValue mc0) (mc1 - 1)) dtb__206)) sp2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__203, dtb__204, sp2))))
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Neutral_NGlobal (dtb__207, dtb__208) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__207, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__208)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__209, dtb__210) -> (Core_dTerm.C_Value_VCon (dtb__209, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__210)))
  | Core_dTerm.C_Value_VApp (dtb__211, dtb__212) -> (Core_dTerm.C_Value_VApp ((((v_refineValue mc0) (mc1 - 1)) dtb__211), (((v_refineValue mc0) (mc1 - 1)) dtb__212)))
  | Core_dTerm.C_Value_VCase (dtb__213, dtb__214) -> (Core_dTerm.C_Value_VCase ((((v_refineValue mc0) (mc1 - 1)) dtb__213), ((B_dData_dList.v_map ((v_refineAlt mc0) (mc1 - 1))) dtb__214)))
  | Core_dTerm.C_Value_VProj (dtb__215, dtb__216, dtb__217, dtb__218, dtb__219) -> (((((((v_refineProj mc0) (mc1 - 1)) (((v_refineValue mc0) (mc1 - 1)) dtb__215)) dtb__216) dtb__217) dtb__218) dtb__219)
  | Core_dTerm.C_Value_VIf (dtb__220, dtb__221, dtb__222) -> (Core_dTerm.C_Value_VIf ((((v_refineValue mc0) (mc1 - 1)) dtb__220), (((v_refineValue mc0) (mc1 - 1)) dtb__221), (((v_refineValue mc0) (mc1 - 1)) dtb__222)))
  | Core_dTerm.C_Value_VMeta (dtb__223, dtb__224) -> (Core_dTerm.C_Value_VMeta (dtb__223, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__224)))
  | Core_dTerm.C_Value_VType (dtb__225) -> mc2
  | Core_dTerm.C_Value_VPi (dtb__226, dtb__227, dtb__228, dtb__229, dtb__230) -> mc2
  | Core_dTerm.C_Value_VLam (dtb__231, dtb__232, dtb__233) -> mc2
  | Core_dTerm.C_Value_VInt (dtb__234) -> mc2
  | Core_dTerm.C_Value_VNat (dtb__235) -> mc2
  | Core_dTerm.C_Value_VStr (dtb__236) -> mc2
  | Core_dTerm.C_Value_VBool (dtb__237) -> mc2
  | Core_dTerm.C_Value_VFloat (dtb__238) -> mc2
  | _ -> failwith "DT: impossible branch"
))
))
# 782 "Vuna/Compiler/Elab/Types.vuna"
and v_refineAlt = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_VCaseAlt) -> (match mc2 with
  | { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__239; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__240; Core_dTerm.f_VCaseAlt_vCaseAltClosure = dtb__241 } -> (match dtb__241 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__242; Core_dTerm.f_Closure_closureBody = dtb__243 } -> { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__239; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__240; Core_dTerm.f_VCaseAlt_vCaseAltClosure = { Core_dTerm.f_Closure_closureEnv = ((B_dData_dList.v_map ((v_refineValue mc0) mc1)) dtb__242); Core_dTerm.f_Closure_closureBody = dtb__243 } }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 789 "Vuna/Compiler/Elab/Types.vuna"
and v_refineProj = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : string) (mc4 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : int) (mc6 : int) -> (match mc2 with
  | Core_dTerm.C_Value_VCon (dtb__244, dtb__245) -> (match ((Core_dEval.v_argAt mc5) dtb__245) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__246) -> (((v_refineValue mc0) mc1) dtb__246)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj ((Core_dTerm.C_Value_VCon (dtb__244, dtb__245)), mc3, mc4, mc5, mc6))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (mc2, mc3, mc4, mc5, mc6))
))

# 721 "Vuna/Compiler/Elab/Types.vuna"
let v_refinedEnv = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> ((B_dData_dList.v_map ((v_refineValue mc0) Core_dTerm.v_defaultFuel)) mc1)
))

# 706 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefine = (fun (mc0 : t_Ctx) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | { f_Ctx_ctxItems = dtb__247; f_Ctx_ctxEnvF = dtb__248; f_Ctx_ctxRefVals = dtb__249; f_Ctx_ctxDepthF = dtb__250; f_Ctx_ctxEnvRF = dtb__251 } -> (let refs2 = ((B_dData_dList.v_append dtb__249) mc1) in { f_Ctx_ctxItems = dtb__247; f_Ctx_ctxEnvF = dtb__248; f_Ctx_ctxRefVals = refs2; f_Ctx_ctxDepthF = dtb__250; f_Ctx_ctxEnvRF = ((v_refinedEnv refs2) dtb__248) })
  | _ -> failwith "DT: impossible branch"
))

# 801 "Vuna/Compiler/Elab/Types.vuna"
let v_evalCtx = (fun (ctx : t_Ctx) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval ((v_ctxEnv C_CtxEnvView_CtxEnvRefined) ctx)) ty))

# 806 "Vuna/Compiler/Elab/Types.vuna"
let v_varTypeValue = (fun (ctx : t_Ctx) (idx : int) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval ((v_ctxEnv C_CtxEnvView_CtxEnvRefined) ctx)) (((Core_dTerm.v_shift 0) (idx + 1)) ty)))

# 809 "Vuna/Compiler/Elab/Types.vuna"
let v_emptyCtx = { f_Ctx_ctxItems = B_dData_dList.C_List_Nil; f_Ctx_ctxEnvF = B_dData_dList.C_List_Nil; f_Ctx_ctxRefVals = B_dData_dList.C_List_Nil; f_Ctx_ctxDepthF = 0; f_Ctx_ctxEnvRF = B_dData_dList.C_List_Nil }

# 815 "Vuna/Compiler/Elab/Types.vuna"
let v_errAt = (fun (sp : Base_dSource.t_Span) (msg : string) -> ((Base_dDiag.v_rawAt sp) msg))

# 849 "Vuna/Compiler/Elab/Types.vuna"
let v_solsToTbl = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) sols) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil)))

# 852 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutDefTbl = (fun (ec : t_Ec) (deftbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecDefTbl = deftbl2 })

# 66 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorName = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__252; f_DtCtor_dtCtorFamily = dtb__253; f_DtCtor_dtCtorTelescope = dtb__254; f_DtCtor_dtCtorType = dtb__255; f_DtCtor_dtCtorSpan = dtb__256 } -> dtb__252
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorFamily = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__257; f_DtCtor_dtCtorFamily = dtb__258; f_DtCtor_dtCtorTelescope = dtb__259; f_DtCtor_dtCtorType = dtb__260; f_DtCtor_dtCtorSpan = dtb__261 } -> dtb__258
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorTelescope = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__262; f_DtCtor_dtCtorFamily = dtb__263; f_DtCtor_dtCtorTelescope = dtb__264; f_DtCtor_dtCtorType = dtb__265; f_DtCtor_dtCtorSpan = dtb__266 } -> dtb__264
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorType = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__267; f_DtCtor_dtCtorFamily = dtb__268; f_DtCtor_dtCtorTelescope = dtb__269; f_DtCtor_dtCtorType = dtb__270; f_DtCtor_dtCtorSpan = dtb__271 } -> dtb__270
  | _ -> failwith "DT: impossible branch"
))

# 581 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorResultIndexed = (fun (c : t_DtCtor) -> (match (Core_dTerm.v_resultSpine (v_dtCtorType c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__272; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__273 } -> (v_anyNonVarArg dtb__273)
  | _ -> failwith "DT: impossible branch"
))

# 577 "Vuna/Compiler/Elab/Types.vuna"
let rec v_anyCtorIndexed = (fun (mc0 : t_DtCtor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__274, dtb__275) -> (if (v_ctorResultIndexed dtb__274) then true else (v_anyCtorIndexed dtb__275))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorSpan = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__276; f_DtCtor_dtCtorFamily = dtb__277; f_DtCtor_dtCtorTelescope = dtb__278; f_DtCtor_dtCtorType = dtb__279; f_DtCtor_dtCtorSpan = dtb__280 } -> dtb__280
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldName = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__281; f_DtFieldMeta_dtFieldIndex = dtb__282; f_DtFieldMeta_dtFieldType = dtb__283 } -> dtb__281
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldIndex = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__284; f_DtFieldMeta_dtFieldIndex = dtb__285; f_DtFieldMeta_dtFieldType = dtb__286 } -> dtb__285
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldType = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__287; f_DtFieldMeta_dtFieldIndex = dtb__288; f_DtFieldMeta_dtFieldType = dtb__289 } -> dtb__289
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataName = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__290; f_DtData_dtDataParams = dtb__291; f_DtData_dtDataCtors = dtb__292; f_DtData_dtDataKind = dtb__293; f_DtData_dtDataViaClasses = dtb__294; f_DtData_dtDataLinear = dtb__295; f_DtData_dtDataNewtype = dtb__296; f_DtData_dtDataFields = dtb__297; f_DtData_dtDataIsRecord = dtb__298 } -> dtb__290
  | _ -> failwith "DT: impossible branch"
))

# 542 "Vuna/Compiler/Elab/Types.vuna"
let rec v_memDataNameIn = (fun (mc0 : string) (mc1 : t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__299, dtb__300) -> (if ((v_dtDataName dtb__299) = mc0) then true else ((v_memDataNameIn mc0) dtb__300))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 604 "Vuna/Compiler/Elab/Types.vuna"
let v_dataPairOf = (fun (d : t_DtData) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })

# 608 "Vuna/Compiler/Elab/Types.vuna"
let v_dataTblOfDatas = (fun (datas : t_DtData B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map v_dataPairOf) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 84 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataParams = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__301; f_DtData_dtDataParams = dtb__302; f_DtData_dtDataCtors = dtb__303; f_DtData_dtDataKind = dtb__304; f_DtData_dtDataViaClasses = dtb__305; f_DtData_dtDataLinear = dtb__306; f_DtData_dtDataNewtype = dtb__307; f_DtData_dtDataFields = dtb__308; f_DtData_dtDataIsRecord = dtb__309 } -> dtb__302
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataCtors = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__310; f_DtData_dtDataParams = dtb__311; f_DtData_dtDataCtors = dtb__312; f_DtData_dtDataKind = dtb__313; f_DtData_dtDataViaClasses = dtb__314; f_DtData_dtDataLinear = dtb__315; f_DtData_dtDataNewtype = dtb__316; f_DtData_dtDataFields = dtb__317; f_DtData_dtDataIsRecord = dtb__318 } -> dtb__312
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Compiler/Elab/Types.vuna"
let v_familyIndexed = (fun (d : t_DtData) -> (v_anyCtorIndexed (v_dtDataCtors d)))

# 594 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorFamilyEntryOf = (fun (d : t_DtData) -> { B_dData_dTuple.f_Tuple3_t3_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple3_t3_u1 = (if (v_familyIndexed d) then false else true); B_dData_dTuple.f_Tuple3_t3_u2 = ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = (v_explicitPiArity (v_dtCtorType c)) })) (v_dtDataCtors d)) })

# 601 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorFamilyOfDatas = (fun (datas : t_DtData B_dData_dList.t_List) -> ((B_dData_dList.v_map v_ctorFamilyEntryOf) datas))

# 628 "Vuna/Compiler/Elab/Types.vuna"
let v_dataCtorPairs = (fun (d : t_DtData) -> ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = c })) (v_dtDataCtors d)))

# 625 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorTblOfDatas = (fun (datas : t_DtData B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_concatMap v_dataCtorPairs) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 86 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataKind = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__319; f_DtData_dtDataParams = dtb__320; f_DtData_dtDataCtors = dtb__321; f_DtData_dtDataKind = dtb__322; f_DtData_dtDataViaClasses = dtb__323; f_DtData_dtDataLinear = dtb__324; f_DtData_dtDataNewtype = dtb__325; f_DtData_dtDataFields = dtb__326; f_DtData_dtDataIsRecord = dtb__327 } -> dtb__322
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataViaClasses = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__328; f_DtData_dtDataParams = dtb__329; f_DtData_dtDataCtors = dtb__330; f_DtData_dtDataKind = dtb__331; f_DtData_dtDataViaClasses = dtb__332; f_DtData_dtDataLinear = dtb__333; f_DtData_dtDataNewtype = dtb__334; f_DtData_dtDataFields = dtb__335; f_DtData_dtDataIsRecord = dtb__336 } -> dtb__332
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataLinear = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__337; f_DtData_dtDataParams = dtb__338; f_DtData_dtDataCtors = dtb__339; f_DtData_dtDataKind = dtb__340; f_DtData_dtDataViaClasses = dtb__341; f_DtData_dtDataLinear = dtb__342; f_DtData_dtDataNewtype = dtb__343; f_DtData_dtDataFields = dtb__344; f_DtData_dtDataIsRecord = dtb__345 } -> dtb__342
  | _ -> failwith "DT: impossible branch"
))

# 665 "Vuna/Compiler/Elab/Types.vuna"
let rec v_datasHaveLinear = (fun (mc0 : t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__346, dtb__347) -> (if (v_dtDataLinear dtb__346) then true else (v_datasHaveLinear dtb__347))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataNewtype = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__348; f_DtData_dtDataParams = dtb__349; f_DtData_dtDataCtors = dtb__350; f_DtData_dtDataKind = dtb__351; f_DtData_dtDataViaClasses = dtb__352; f_DtData_dtDataLinear = dtb__353; f_DtData_dtDataNewtype = dtb__354; f_DtData_dtDataFields = dtb__355; f_DtData_dtDataIsRecord = dtb__356 } -> dtb__354
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataFields = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__357; f_DtData_dtDataParams = dtb__358; f_DtData_dtDataCtors = dtb__359; f_DtData_dtDataKind = dtb__360; f_DtData_dtDataViaClasses = dtb__361; f_DtData_dtDataLinear = dtb__362; f_DtData_dtDataNewtype = dtb__363; f_DtData_dtDataFields = dtb__364; f_DtData_dtDataIsRecord = dtb__365 } -> dtb__364
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataIsRecord = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__366; f_DtData_dtDataParams = dtb__367; f_DtData_dtDataCtors = dtb__368; f_DtData_dtDataKind = dtb__369; f_DtData_dtDataViaClasses = dtb__370; f_DtData_dtDataLinear = dtb__371; f_DtData_dtDataNewtype = dtb__372; f_DtData_dtDataFields = dtb__373; f_DtData_dtDataIsRecord = dtb__374 } -> dtb__374
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalMeta = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__375; f_DtGoal_dtGoalSpan = dtb__376; f_DtGoal_dtGoalType = dtb__377; f_DtGoal_dtGoalCtx = dtb__378; f_DtGoal_dtGoalName = dtb__379 } -> dtb__375
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalSpan = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__380; f_DtGoal_dtGoalSpan = dtb__381; f_DtGoal_dtGoalType = dtb__382; f_DtGoal_dtGoalCtx = dtb__383; f_DtGoal_dtGoalName = dtb__384 } -> dtb__381
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalType = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__385; f_DtGoal_dtGoalSpan = dtb__386; f_DtGoal_dtGoalType = dtb__387; f_DtGoal_dtGoalCtx = dtb__388; f_DtGoal_dtGoalName = dtb__389 } -> dtb__387
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalCtx = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__390; f_DtGoal_dtGoalSpan = dtb__391; f_DtGoal_dtGoalType = dtb__392; f_DtGoal_dtGoalCtx = dtb__393; f_DtGoal_dtGoalName = dtb__394 } -> dtb__393
  | _ -> failwith "DT: impossible branch"
))

# 107 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalName = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__395; f_DtGoal_dtGoalSpan = dtb__396; f_DtGoal_dtGoalType = dtb__397; f_DtGoal_dtGoalCtx = dtb__398; f_DtGoal_dtGoalName = dtb__399 } -> dtb__399
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassName = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__400; f_DtClass_dtClassParams = dtb__401; f_DtClass_dtClassSupers = dtb__402; f_DtClass_dtClassMethods = dtb__403; f_DtClass_dtClassFieldTys = dtb__404; f_DtClass_dtClassMethodSpans = dtb__405 } -> dtb__400
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassParams = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__406; f_DtClass_dtClassParams = dtb__407; f_DtClass_dtClassSupers = dtb__408; f_DtClass_dtClassMethods = dtb__409; f_DtClass_dtClassFieldTys = dtb__410; f_DtClass_dtClassMethodSpans = dtb__411 } -> dtb__407
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassSupers = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__412; f_DtClass_dtClassParams = dtb__413; f_DtClass_dtClassSupers = dtb__414; f_DtClass_dtClassMethods = dtb__415; f_DtClass_dtClassFieldTys = dtb__416; f_DtClass_dtClassMethodSpans = dtb__417 } -> dtb__414
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethods = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__418; f_DtClass_dtClassParams = dtb__419; f_DtClass_dtClassSupers = dtb__420; f_DtClass_dtClassMethods = dtb__421; f_DtClass_dtClassFieldTys = dtb__422; f_DtClass_dtClassMethodSpans = dtb__423 } -> dtb__421
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassFieldTys = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__424; f_DtClass_dtClassParams = dtb__425; f_DtClass_dtClassSupers = dtb__426; f_DtClass_dtClassMethods = dtb__427; f_DtClass_dtClassFieldTys = dtb__428; f_DtClass_dtClassMethodSpans = dtb__429 } -> dtb__428
  | _ -> failwith "DT: impossible branch"
))

# 118 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethodSpans = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__430; f_DtClass_dtClassParams = dtb__431; f_DtClass_dtClassSupers = dtb__432; f_DtClass_dtClassMethods = dtb__433; f_DtClass_dtClassFieldTys = dtb__434; f_DtClass_dtClassMethodSpans = dtb__435 } -> dtb__435
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstName = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__436; f_DtInst_dtInstSym = dtb__437; f_DtInst_dtInstKey = dtb__438; f_DtInst_dtInstTele = dtb__439; f_DtInst_dtInstCtx = dtb__440; f_DtInst_dtInstHead = dtb__441; f_DtInst_dtInstSpan = dtb__442 } -> dtb__436
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSym = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__443; f_DtInst_dtInstSym = dtb__444; f_DtInst_dtInstKey = dtb__445; f_DtInst_dtInstTele = dtb__446; f_DtInst_dtInstCtx = dtb__447; f_DtInst_dtInstHead = dtb__448; f_DtInst_dtInstSpan = dtb__449 } -> dtb__444
  | _ -> failwith "DT: impossible branch"
))

# 336 "Vuna/Compiler/Elab/Types.vuna"
let rec v_allBucketsMatch = (fun (mc0 : t_DtInst B_dData_dList.t_List) (mc1 : (string, t_DtInst B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__450, dtb__451) -> (match dtb__450 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__452; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__453 } -> (if ((v_instNamesEq ((B_dData_dList.v_map v_dtInstSym) dtb__453)) ((B_dData_dList.v_map v_dtInstSym) ((B_dData_dList.v_filter (fun (i : t_DtInst) -> ((v_instFamilyOf i) = dtb__452))) mc0))) then ((v_allBucketsMatch mc0) dtb__451) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 323 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsAudit = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__454; f_Ec_ecSols = dtb__455; f_Ec_ecDefsRev = dtb__456; f_Ec_ecDatas = dtb__457; f_Ec_ecDataTbl = dtb__458; f_Ec_ecDepthOfMeta = dtb__459; f_Ec_ecGoals = dtb__460; f_Ec_ecInsts = dtb__461; f_Ec_ecClasses = dtb__462; f_Ec_ecConstraints = dtb__463; f_Ec_ecDefTbl = dtb__464; f_Ec_ecGlobalsTbl = dtb__465; f_Ec_ecSolTbl = dtb__466; f_Ec_ecDepthTbl = dtb__467; f_Ec_ecGlobalsComplete = dtb__468; f_Ec_ecClausesTbl = dtb__469; f_Ec_ecCtorTbl = dtb__470; f_Ec_ecCtorFamily = dtb__471; f_Ec_ecHasLinear = dtb__472; f_Ec_ecMetaSpans = dtb__473; f_Ec_ecUseSpans = dtb__474; f_Ec_ecWarnings = dtb__475; f_Ec_ecCounters = dtb__476; f_Ec_ecErrors = dtb__477 } -> (let pairs = (B_dContainer_dHashMap.v_toList (dtb__461).f_InstStore_instsByFamily) in (let list = (dtb__461).f_InstStore_instsList in (if ((v_bucketCount pairs) = (B_dData_dList.v_length list)) then ((v_allBucketsMatch list) pairs) else false)))
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstKey = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__478; f_DtInst_dtInstSym = dtb__479; f_DtInst_dtInstKey = dtb__480; f_DtInst_dtInstTele = dtb__481; f_DtInst_dtInstCtx = dtb__482; f_DtInst_dtInstHead = dtb__483; f_DtInst_dtInstSpan = dtb__484 } -> dtb__480
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstTele = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__485; f_DtInst_dtInstSym = dtb__486; f_DtInst_dtInstKey = dtb__487; f_DtInst_dtInstTele = dtb__488; f_DtInst_dtInstCtx = dtb__489; f_DtInst_dtInstHead = dtb__490; f_DtInst_dtInstSpan = dtb__491 } -> dtb__488
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstCtx = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__492; f_DtInst_dtInstSym = dtb__493; f_DtInst_dtInstKey = dtb__494; f_DtInst_dtInstTele = dtb__495; f_DtInst_dtInstCtx = dtb__496; f_DtInst_dtInstHead = dtb__497; f_DtInst_dtInstSpan = dtb__498 } -> dtb__496
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstHead = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__499; f_DtInst_dtInstSym = dtb__500; f_DtInst_dtInstKey = dtb__501; f_DtInst_dtInstTele = dtb__502; f_DtInst_dtInstCtx = dtb__503; f_DtInst_dtInstHead = dtb__504; f_DtInst_dtInstSpan = dtb__505 } -> dtb__504
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSpan = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__506; f_DtInst_dtInstSym = dtb__507; f_DtInst_dtInstKey = dtb__508; f_DtInst_dtInstTele = dtb__509; f_DtInst_dtInstCtx = dtb__510; f_DtInst_dtInstHead = dtb__511; f_DtInst_dtInstSpan = dtb__512 } -> dtb__512
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Elab/Types.vuna"
let v_instsList = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__513; f_InstStore_instsByFamily = dtb__514 } -> dtb__513
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vuna/Compiler/Elab/Types.vuna"
let v_instsByFamily = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__515; f_InstStore_instsByFamily = dtb__516 } -> dtb__516
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Elab/Types.vuna"
let v_conId = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__517; f_Constraint_conKind = dtb__518; f_Constraint_conMeta = dtb__519; f_Constraint_conDom = dtb__520; f_Constraint_conSpan = dtb__521; f_Constraint_conDepth = dtb__522 } -> dtb__517
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vuna/Compiler/Elab/Types.vuna"
let v_conKind = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__523; f_Constraint_conKind = dtb__524; f_Constraint_conMeta = dtb__525; f_Constraint_conDom = dtb__526; f_Constraint_conSpan = dtb__527; f_Constraint_conDepth = dtb__528 } -> dtb__524
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Compiler/Elab/Types.vuna"
let v_conMeta = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__529; f_Constraint_conKind = dtb__530; f_Constraint_conMeta = dtb__531; f_Constraint_conDom = dtb__532; f_Constraint_conSpan = dtb__533; f_Constraint_conDepth = dtb__534 } -> dtb__531
  | _ -> failwith "DT: impossible branch"
))

# 214 "Vuna/Compiler/Elab/Types.vuna"
let v_conDom = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__535; f_Constraint_conKind = dtb__536; f_Constraint_conMeta = dtb__537; f_Constraint_conDom = dtb__538; f_Constraint_conSpan = dtb__539; f_Constraint_conDepth = dtb__540 } -> dtb__538
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vuna/Compiler/Elab/Types.vuna"
let v_conSpan = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__541; f_Constraint_conKind = dtb__542; f_Constraint_conMeta = dtb__543; f_Constraint_conDom = dtb__544; f_Constraint_conSpan = dtb__545; f_Constraint_conDepth = dtb__546 } -> dtb__545
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Compiler/Elab/Types.vuna"
let v_conDepth = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__547; f_Constraint_conKind = dtb__548; f_Constraint_conMeta = dtb__549; f_Constraint_conDom = dtb__550; f_Constraint_conSpan = dtb__551; f_Constraint_conDepth = dtb__552 } -> dtb__552
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Elab/Types.vuna"
let v_csPending = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__553; f_ConstraintStore_csNextId = dtb__554; f_ConstraintStore_csTried = dtb__555; f_ConstraintStore_csPassNext = dtb__556; f_ConstraintStore_csPassSols = dtb__557; f_ConstraintStore_csCtorIndexComplete = dtb__558 } -> dtb__553
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Elab/Types.vuna"
let v_csNextId = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__559; f_ConstraintStore_csNextId = dtb__560; f_ConstraintStore_csTried = dtb__561; f_ConstraintStore_csPassNext = dtb__562; f_ConstraintStore_csPassSols = dtb__563; f_ConstraintStore_csCtorIndexComplete = dtb__564 } -> dtb__560
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Compiler/Elab/Types.vuna"
let v_csTried = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__565; f_ConstraintStore_csNextId = dtb__566; f_ConstraintStore_csTried = dtb__567; f_ConstraintStore_csPassNext = dtb__568; f_ConstraintStore_csPassSols = dtb__569; f_ConstraintStore_csCtorIndexComplete = dtb__570 } -> dtb__567
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Elab/Types.vuna"
let v_csPassNext = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__571; f_ConstraintStore_csNextId = dtb__572; f_ConstraintStore_csTried = dtb__573; f_ConstraintStore_csPassNext = dtb__574; f_ConstraintStore_csPassSols = dtb__575; f_ConstraintStore_csCtorIndexComplete = dtb__576 } -> dtb__574
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Elab/Types.vuna"
let v_csPassSols = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__577; f_ConstraintStore_csNextId = dtb__578; f_ConstraintStore_csTried = dtb__579; f_ConstraintStore_csPassNext = dtb__580; f_ConstraintStore_csPassSols = dtb__581; f_ConstraintStore_csCtorIndexComplete = dtb__582 } -> dtb__581
  | _ -> failwith "DT: impossible branch"
))

# 232 "Vuna/Compiler/Elab/Types.vuna"
let v_csCtorIndexComplete = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__583; f_ConstraintStore_csNextId = dtb__584; f_ConstraintStore_csTried = dtb__585; f_ConstraintStore_csPassNext = dtb__586; f_ConstraintStore_csPassSols = dtb__587; f_ConstraintStore_csCtorIndexComplete = dtb__588 } -> dtb__588
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNext = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__589; f_Ec_ecSols = dtb__590; f_Ec_ecDefsRev = dtb__591; f_Ec_ecDatas = dtb__592; f_Ec_ecDataTbl = dtb__593; f_Ec_ecDepthOfMeta = dtb__594; f_Ec_ecGoals = dtb__595; f_Ec_ecInsts = dtb__596; f_Ec_ecClasses = dtb__597; f_Ec_ecConstraints = dtb__598; f_Ec_ecDefTbl = dtb__599; f_Ec_ecGlobalsTbl = dtb__600; f_Ec_ecSolTbl = dtb__601; f_Ec_ecDepthTbl = dtb__602; f_Ec_ecGlobalsComplete = dtb__603; f_Ec_ecClausesTbl = dtb__604; f_Ec_ecCtorTbl = dtb__605; f_Ec_ecCtorFamily = dtb__606; f_Ec_ecHasLinear = dtb__607; f_Ec_ecMetaSpans = dtb__608; f_Ec_ecUseSpans = dtb__609; f_Ec_ecWarnings = dtb__610; f_Ec_ecCounters = dtb__611; f_Ec_ecErrors = dtb__612 } -> dtb__589
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSols = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__613; f_Ec_ecSols = dtb__614; f_Ec_ecDefsRev = dtb__615; f_Ec_ecDatas = dtb__616; f_Ec_ecDataTbl = dtb__617; f_Ec_ecDepthOfMeta = dtb__618; f_Ec_ecGoals = dtb__619; f_Ec_ecInsts = dtb__620; f_Ec_ecClasses = dtb__621; f_Ec_ecConstraints = dtb__622; f_Ec_ecDefTbl = dtb__623; f_Ec_ecGlobalsTbl = dtb__624; f_Ec_ecSolTbl = dtb__625; f_Ec_ecDepthTbl = dtb__626; f_Ec_ecGlobalsComplete = dtb__627; f_Ec_ecClausesTbl = dtb__628; f_Ec_ecCtorTbl = dtb__629; f_Ec_ecCtorFamily = dtb__630; f_Ec_ecHasLinear = dtb__631; f_Ec_ecMetaSpans = dtb__632; f_Ec_ecUseSpans = dtb__633; f_Ec_ecWarnings = dtb__634; f_Ec_ecCounters = dtb__635; f_Ec_ecErrors = dtb__636 } -> dtb__614
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefsRev = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__637; f_Ec_ecSols = dtb__638; f_Ec_ecDefsRev = dtb__639; f_Ec_ecDatas = dtb__640; f_Ec_ecDataTbl = dtb__641; f_Ec_ecDepthOfMeta = dtb__642; f_Ec_ecGoals = dtb__643; f_Ec_ecInsts = dtb__644; f_Ec_ecClasses = dtb__645; f_Ec_ecConstraints = dtb__646; f_Ec_ecDefTbl = dtb__647; f_Ec_ecGlobalsTbl = dtb__648; f_Ec_ecSolTbl = dtb__649; f_Ec_ecDepthTbl = dtb__650; f_Ec_ecGlobalsComplete = dtb__651; f_Ec_ecClausesTbl = dtb__652; f_Ec_ecCtorTbl = dtb__653; f_Ec_ecCtorFamily = dtb__654; f_Ec_ecHasLinear = dtb__655; f_Ec_ecMetaSpans = dtb__656; f_Ec_ecUseSpans = dtb__657; f_Ec_ecWarnings = dtb__658; f_Ec_ecCounters = dtb__659; f_Ec_ecErrors = dtb__660 } -> dtb__639
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDatas = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__661; f_Ec_ecSols = dtb__662; f_Ec_ecDefsRev = dtb__663; f_Ec_ecDatas = dtb__664; f_Ec_ecDataTbl = dtb__665; f_Ec_ecDepthOfMeta = dtb__666; f_Ec_ecGoals = dtb__667; f_Ec_ecInsts = dtb__668; f_Ec_ecClasses = dtb__669; f_Ec_ecConstraints = dtb__670; f_Ec_ecDefTbl = dtb__671; f_Ec_ecGlobalsTbl = dtb__672; f_Ec_ecSolTbl = dtb__673; f_Ec_ecDepthTbl = dtb__674; f_Ec_ecGlobalsComplete = dtb__675; f_Ec_ecClausesTbl = dtb__676; f_Ec_ecCtorTbl = dtb__677; f_Ec_ecCtorFamily = dtb__678; f_Ec_ecHasLinear = dtb__679; f_Ec_ecMetaSpans = dtb__680; f_Ec_ecUseSpans = dtb__681; f_Ec_ecWarnings = dtb__682; f_Ec_ecCounters = dtb__683; f_Ec_ecErrors = dtb__684 } -> dtb__664
  | _ -> failwith "DT: impossible branch"
))

# 250 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDataTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__685; f_Ec_ecSols = dtb__686; f_Ec_ecDefsRev = dtb__687; f_Ec_ecDatas = dtb__688; f_Ec_ecDataTbl = dtb__689; f_Ec_ecDepthOfMeta = dtb__690; f_Ec_ecGoals = dtb__691; f_Ec_ecInsts = dtb__692; f_Ec_ecClasses = dtb__693; f_Ec_ecConstraints = dtb__694; f_Ec_ecDefTbl = dtb__695; f_Ec_ecGlobalsTbl = dtb__696; f_Ec_ecSolTbl = dtb__697; f_Ec_ecDepthTbl = dtb__698; f_Ec_ecGlobalsComplete = dtb__699; f_Ec_ecClausesTbl = dtb__700; f_Ec_ecCtorTbl = dtb__701; f_Ec_ecCtorFamily = dtb__702; f_Ec_ecHasLinear = dtb__703; f_Ec_ecMetaSpans = dtb__704; f_Ec_ecUseSpans = dtb__705; f_Ec_ecWarnings = dtb__706; f_Ec_ecCounters = dtb__707; f_Ec_ecErrors = dtb__708 } -> dtb__689
  | _ -> failwith "DT: impossible branch"
))

# 251 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthOfMeta = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__709; f_Ec_ecSols = dtb__710; f_Ec_ecDefsRev = dtb__711; f_Ec_ecDatas = dtb__712; f_Ec_ecDataTbl = dtb__713; f_Ec_ecDepthOfMeta = dtb__714; f_Ec_ecGoals = dtb__715; f_Ec_ecInsts = dtb__716; f_Ec_ecClasses = dtb__717; f_Ec_ecConstraints = dtb__718; f_Ec_ecDefTbl = dtb__719; f_Ec_ecGlobalsTbl = dtb__720; f_Ec_ecSolTbl = dtb__721; f_Ec_ecDepthTbl = dtb__722; f_Ec_ecGlobalsComplete = dtb__723; f_Ec_ecClausesTbl = dtb__724; f_Ec_ecCtorTbl = dtb__725; f_Ec_ecCtorFamily = dtb__726; f_Ec_ecHasLinear = dtb__727; f_Ec_ecMetaSpans = dtb__728; f_Ec_ecUseSpans = dtb__729; f_Ec_ecWarnings = dtb__730; f_Ec_ecCounters = dtb__731; f_Ec_ecErrors = dtb__732 } -> dtb__714
  | _ -> failwith "DT: impossible branch"
))

# 252 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGoals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__733; f_Ec_ecSols = dtb__734; f_Ec_ecDefsRev = dtb__735; f_Ec_ecDatas = dtb__736; f_Ec_ecDataTbl = dtb__737; f_Ec_ecDepthOfMeta = dtb__738; f_Ec_ecGoals = dtb__739; f_Ec_ecInsts = dtb__740; f_Ec_ecClasses = dtb__741; f_Ec_ecConstraints = dtb__742; f_Ec_ecDefTbl = dtb__743; f_Ec_ecGlobalsTbl = dtb__744; f_Ec_ecSolTbl = dtb__745; f_Ec_ecDepthTbl = dtb__746; f_Ec_ecGlobalsComplete = dtb__747; f_Ec_ecClausesTbl = dtb__748; f_Ec_ecCtorTbl = dtb__749; f_Ec_ecCtorFamily = dtb__750; f_Ec_ecHasLinear = dtb__751; f_Ec_ecMetaSpans = dtb__752; f_Ec_ecUseSpans = dtb__753; f_Ec_ecWarnings = dtb__754; f_Ec_ecCounters = dtb__755; f_Ec_ecErrors = dtb__756 } -> dtb__739
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddGoal = (fun (ec : t_Ec) (g : t_DtGoal) -> { ec with f_Ec_ecGoals = ((B_dData_dList.v_append (v_ecGoals ec)) (B_dData_dList.C_List__x58__x58_ (g, B_dData_dList.C_List_Nil))) })

# 254 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInsts = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__757; f_Ec_ecSols = dtb__758; f_Ec_ecDefsRev = dtb__759; f_Ec_ecDatas = dtb__760; f_Ec_ecDataTbl = dtb__761; f_Ec_ecDepthOfMeta = dtb__762; f_Ec_ecGoals = dtb__763; f_Ec_ecInsts = dtb__764; f_Ec_ecClasses = dtb__765; f_Ec_ecConstraints = dtb__766; f_Ec_ecDefTbl = dtb__767; f_Ec_ecGlobalsTbl = dtb__768; f_Ec_ecSolTbl = dtb__769; f_Ec_ecDepthTbl = dtb__770; f_Ec_ecGlobalsComplete = dtb__771; f_Ec_ecClausesTbl = dtb__772; f_Ec_ecCtorTbl = dtb__773; f_Ec_ecCtorFamily = dtb__774; f_Ec_ecHasLinear = dtb__775; f_Ec_ecMetaSpans = dtb__776; f_Ec_ecUseSpans = dtb__777; f_Ec_ecWarnings = dtb__778; f_Ec_ecCounters = dtb__779; f_Ec_ecErrors = dtb__780 } -> dtb__764
  | _ -> failwith "DT: impossible branch"
))

# 364 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInstRaw = (fun (ec : t_Ec) (i : t_DtInst) -> { ec with f_Ec_ecInsts = ((v_instStorePush (v_ecInsts ec)) i) })

# 352 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInst = (fun (ec : t_Ec) (i : t_DtInst) -> (if ((v_hasInstKey (i).f_DtInst_dtInstKey) (v_ecInstList ec)) then ec else ((v_ecAddInstRaw ec) i)))

# 255 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClasses = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__781; f_Ec_ecSols = dtb__782; f_Ec_ecDefsRev = dtb__783; f_Ec_ecDatas = dtb__784; f_Ec_ecDataTbl = dtb__785; f_Ec_ecDepthOfMeta = dtb__786; f_Ec_ecGoals = dtb__787; f_Ec_ecInsts = dtb__788; f_Ec_ecClasses = dtb__789; f_Ec_ecConstraints = dtb__790; f_Ec_ecDefTbl = dtb__791; f_Ec_ecGlobalsTbl = dtb__792; f_Ec_ecSolTbl = dtb__793; f_Ec_ecDepthTbl = dtb__794; f_Ec_ecGlobalsComplete = dtb__795; f_Ec_ecClausesTbl = dtb__796; f_Ec_ecCtorTbl = dtb__797; f_Ec_ecCtorFamily = dtb__798; f_Ec_ecHasLinear = dtb__799; f_Ec_ecMetaSpans = dtb__800; f_Ec_ecUseSpans = dtb__801; f_Ec_ecWarnings = dtb__802; f_Ec_ecCounters = dtb__803; f_Ec_ecErrors = dtb__804 } -> dtb__789
  | _ -> failwith "DT: impossible branch"
))

# 367 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddClass = (fun (ec : t_Ec) (c : t_DtClass) -> { ec with f_Ec_ecClasses = ((B_dData_dList.v_append (v_ecClasses ec)) (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))) })

# 257 "Vuna/Compiler/Elab/Types.vuna"
let v_ecConstraints = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__805; f_Ec_ecSols = dtb__806; f_Ec_ecDefsRev = dtb__807; f_Ec_ecDatas = dtb__808; f_Ec_ecDataTbl = dtb__809; f_Ec_ecDepthOfMeta = dtb__810; f_Ec_ecGoals = dtb__811; f_Ec_ecInsts = dtb__812; f_Ec_ecClasses = dtb__813; f_Ec_ecConstraints = dtb__814; f_Ec_ecDefTbl = dtb__815; f_Ec_ecGlobalsTbl = dtb__816; f_Ec_ecSolTbl = dtb__817; f_Ec_ecDepthTbl = dtb__818; f_Ec_ecGlobalsComplete = dtb__819; f_Ec_ecClausesTbl = dtb__820; f_Ec_ecCtorTbl = dtb__821; f_Ec_ecCtorFamily = dtb__822; f_Ec_ecHasLinear = dtb__823; f_Ec_ecMetaSpans = dtb__824; f_Ec_ecUseSpans = dtb__825; f_Ec_ecWarnings = dtb__826; f_Ec_ecCounters = dtb__827; f_Ec_ecErrors = dtb__828 } -> dtb__814
  | _ -> failwith "DT: impossible branch"
))

# 377 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingList = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__829; f_ConstraintStore_csNextId = dtb__830; f_ConstraintStore_csTried = dtb__831; f_ConstraintStore_csPassNext = dtb__832; f_ConstraintStore_csPassSols = dtb__833; f_ConstraintStore_csCtorIndexComplete = dtb__834 } -> (B_dContainer_dQueue.v_toList dtb__829)
  | _ -> failwith "DT: impossible branch"
))

# 383 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingCount = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__835; f_ConstraintStore_csNextId = dtb__836; f_ConstraintStore_csTried = dtb__837; f_ConstraintStore_csPassNext = dtb__838; f_ConstraintStore_csPassSols = dtb__839; f_ConstraintStore_csCtorIndexComplete = dtb__840 } -> (B_dContainer_dQueue.v_size dtb__835)
  | _ -> failwith "DT: impossible branch"
))

# 390 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNextConstraintId = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__841; f_ConstraintStore_csNextId = dtb__842; f_ConstraintStore_csTried = dtb__843; f_ConstraintStore_csPassNext = dtb__844; f_ConstraintStore_csPassSols = dtb__845; f_ConstraintStore_csCtorIndexComplete = dtb__846 } -> dtb__842
  | _ -> failwith "DT: impossible branch"
))

# 396 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPopPending = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__847; f_ConstraintStore_csNextId = dtb__848; f_ConstraintStore_csTried = dtb__849; f_ConstraintStore_csPassNext = dtb__850; f_ConstraintStore_csPassSols = dtb__851; f_ConstraintStore_csCtorIndexComplete = dtb__852 } -> (let nd_uscrut7 = (B_dContainer_dQueue.v_pop dtb__847) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__853) -> (match dtb__853 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__854; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__855 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__854; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__855; f_ConstraintStore_csNextId = dtb__848; f_ConstraintStore_csTried = dtb__849; f_ConstraintStore_csPassNext = dtb__850; f_ConstraintStore_csPassSols = dtb__851; f_ConstraintStore_csCtorIndexComplete = dtb__852 }) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 406 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPushPending = (fun (ec : t_Ec) (c : t_Constraint) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__856; f_ConstraintStore_csNextId = dtb__857; f_ConstraintStore_csTried = dtb__858; f_ConstraintStore_csPassNext = dtb__859; f_ConstraintStore_csPassSols = dtb__860; f_ConstraintStore_csCtorIndexComplete = dtb__861 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = ((B_dContainer_dQueue.v_push c) dtb__856); f_ConstraintStore_csNextId = dtb__857; f_ConstraintStore_csTried = dtb__858; f_ConstraintStore_csPassNext = dtb__859; f_ConstraintStore_csPassSols = dtb__860; f_ConstraintStore_csCtorIndexComplete = dtb__861 })
  | _ -> failwith "DT: impossible branch"
))

# 415 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPending = (fun (ec : t_Ec) (pending2 : t_Constraint B_dData_dList.t_List) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__862; f_ConstraintStore_csNextId = dtb__863; f_ConstraintStore_csTried = dtb__864; f_ConstraintStore_csPassNext = dtb__865; f_ConstraintStore_csPassSols = dtb__866; f_ConstraintStore_csCtorIndexComplete = dtb__867 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = (B_dContainer_dQueue.v_fromList pending2); f_ConstraintStore_csNextId = dtb__863; f_ConstraintStore_csTried = dtb__864; f_ConstraintStore_csPassNext = dtb__865; f_ConstraintStore_csPassSols = dtb__866; f_ConstraintStore_csCtorIndexComplete = dtb__867 })
  | _ -> failwith "DT: impossible branch"
))

# 424 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddConstraint = (fun (ec : t_Ec) (kind : t_ConstraintKind) (meta : int) (dom : Core_dTerm.t_Value) (span : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (depth : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__868; f_ConstraintStore_csNextId = dtb__869; f_ConstraintStore_csTried = dtb__870; f_ConstraintStore_csPassNext = dtb__871; f_ConstraintStore_csPassSols = dtb__872; f_ConstraintStore_csCtorIndexComplete = dtb__873 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = ((B_dContainer_dQueue.v_push { f_Constraint_conId = dtb__869; f_Constraint_conKind = kind; f_Constraint_conMeta = meta; f_Constraint_conDom = dom; f_Constraint_conSpan = span; f_Constraint_conDepth = depth }) dtb__868); f_ConstraintStore_csNextId = (dtb__869 + 1); f_ConstraintStore_csTried = dtb__870; f_ConstraintStore_csPassNext = dtb__871; f_ConstraintStore_csPassSols = dtb__872; f_ConstraintStore_csCtorIndexComplete = dtb__873 })
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vuna/Compiler/Elab/Types.vuna"
let v_ecTriedAt = (fun (ec : t_Ec) (cid : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__874; f_ConstraintStore_csNextId = dtb__875; f_ConstraintStore_csTried = dtb__876; f_ConstraintStore_csPassNext = dtb__877; f_ConstraintStore_csPassSols = dtb__878; f_ConstraintStore_csCtorIndexComplete = dtb__879 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) cid) dtb__876)
  | _ -> failwith "DT: impossible branch"
))

# 440 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRecordTried = (fun (ec : t_Ec) (cid : int) (epoch : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__880; f_ConstraintStore_csNextId = dtb__881; f_ConstraintStore_csTried = dtb__882; f_ConstraintStore_csPassNext = dtb__883; f_ConstraintStore_csPassSols = dtb__884; f_ConstraintStore_csCtorIndexComplete = dtb__885 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__880; f_ConstraintStore_csNextId = dtb__881; f_ConstraintStore_csTried = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) cid) epoch) dtb__882); f_ConstraintStore_csPassNext = dtb__883; f_ConstraintStore_csPassSols = dtb__884; f_ConstraintStore_csCtorIndexComplete = dtb__885 })
  | _ -> failwith "DT: impossible branch"
))

# 513 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorIndexComplete = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__886; f_ConstraintStore_csNextId = dtb__887; f_ConstraintStore_csTried = dtb__888; f_ConstraintStore_csPassNext = dtb__889; f_ConstraintStore_csPassSols = dtb__890; f_ConstraintStore_csCtorIndexComplete = dtb__891 } -> dtb__891
  | _ -> failwith "DT: impossible branch"
))

# 518 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutCtorIndexComplete = (fun (ec : t_Ec) (ok : bool) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__892; f_ConstraintStore_csNextId = dtb__893; f_ConstraintStore_csTried = dtb__894; f_ConstraintStore_csPassNext = dtb__895; f_ConstraintStore_csPassSols = dtb__896; f_ConstraintStore_csCtorIndexComplete = dtb__897 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__892; f_ConstraintStore_csNextId = dtb__893; f_ConstraintStore_csTried = dtb__894; f_ConstraintStore_csPassNext = dtb__895; f_ConstraintStore_csPassSols = dtb__896; f_ConstraintStore_csCtorIndexComplete = ok })
  | _ -> failwith "DT: impossible branch"
))

# 631 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutCtorTbl = (fun (ec : t_Ec) (ctortbl2 : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap) -> ((v_ecPutCtorIndexComplete { ec with f_Ec_ecCtorTbl = ctortbl2 }) true))

# 258 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__898; f_Ec_ecSols = dtb__899; f_Ec_ecDefsRev = dtb__900; f_Ec_ecDatas = dtb__901; f_Ec_ecDataTbl = dtb__902; f_Ec_ecDepthOfMeta = dtb__903; f_Ec_ecGoals = dtb__904; f_Ec_ecInsts = dtb__905; f_Ec_ecClasses = dtb__906; f_Ec_ecConstraints = dtb__907; f_Ec_ecDefTbl = dtb__908; f_Ec_ecGlobalsTbl = dtb__909; f_Ec_ecSolTbl = dtb__910; f_Ec_ecDepthTbl = dtb__911; f_Ec_ecGlobalsComplete = dtb__912; f_Ec_ecClausesTbl = dtb__913; f_Ec_ecCtorTbl = dtb__914; f_Ec_ecCtorFamily = dtb__915; f_Ec_ecHasLinear = dtb__916; f_Ec_ecMetaSpans = dtb__917; f_Ec_ecUseSpans = dtb__918; f_Ec_ecWarnings = dtb__919; f_Ec_ecCounters = dtb__920; f_Ec_ecErrors = dtb__921 } -> dtb__908
  | _ -> failwith "DT: impossible branch"
))

# 549 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddDef = (fun (ec : t_Ec) (d : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (let delta = (if ((v_memDataNameIn (B_dData_dTuple_dOps.v_firstOf d)) (v_ecDatas ec)) then (v_ecDefTbl ec) else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dTuple_dOps.v_firstOf d)) (B_dData_dTuple_dOps.v_secondOf d)) (v_ecDefTbl ec))) in { ec with f_Ec_ecDefsRev = (B_dData_dList.C_List__x58__x58_ (d, (v_ecDefsRev ec))); f_Ec_ecDefTbl = delta }))

# 559 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRemoveDefTbl = (fun (name : string) (ec : t_Ec) -> (let t = ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (v_ecDefTbl ec)) in { ec with f_Ec_ecDefTbl = t }))

# 259 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__922; f_Ec_ecSols = dtb__923; f_Ec_ecDefsRev = dtb__924; f_Ec_ecDatas = dtb__925; f_Ec_ecDataTbl = dtb__926; f_Ec_ecDepthOfMeta = dtb__927; f_Ec_ecGoals = dtb__928; f_Ec_ecInsts = dtb__929; f_Ec_ecClasses = dtb__930; f_Ec_ecConstraints = dtb__931; f_Ec_ecDefTbl = dtb__932; f_Ec_ecGlobalsTbl = dtb__933; f_Ec_ecSolTbl = dtb__934; f_Ec_ecDepthTbl = dtb__935; f_Ec_ecGlobalsComplete = dtb__936; f_Ec_ecClausesTbl = dtb__937; f_Ec_ecCtorTbl = dtb__938; f_Ec_ecCtorFamily = dtb__939; f_Ec_ecHasLinear = dtb__940; f_Ec_ecMetaSpans = dtb__941; f_Ec_ecUseSpans = dtb__942; f_Ec_ecWarnings = dtb__943; f_Ec_ecCounters = dtb__944; f_Ec_ecErrors = dtb__945 } -> dtb__933
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__946; f_Ec_ecSols = dtb__947; f_Ec_ecDefsRev = dtb__948; f_Ec_ecDatas = dtb__949; f_Ec_ecDataTbl = dtb__950; f_Ec_ecDepthOfMeta = dtb__951; f_Ec_ecGoals = dtb__952; f_Ec_ecInsts = dtb__953; f_Ec_ecClasses = dtb__954; f_Ec_ecConstraints = dtb__955; f_Ec_ecDefTbl = dtb__956; f_Ec_ecGlobalsTbl = dtb__957; f_Ec_ecSolTbl = dtb__958; f_Ec_ecDepthTbl = dtb__959; f_Ec_ecGlobalsComplete = dtb__960; f_Ec_ecClausesTbl = dtb__961; f_Ec_ecCtorTbl = dtb__962; f_Ec_ecCtorFamily = dtb__963; f_Ec_ecHasLinear = dtb__964; f_Ec_ecMetaSpans = dtb__965; f_Ec_ecUseSpans = dtb__966; f_Ec_ecWarnings = dtb__967; f_Ec_ecCounters = dtb__968; f_Ec_ecErrors = dtb__969 } -> dtb__958
  | _ -> failwith "DT: impossible branch"
))

# 484 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutSols = (fun (ec : t_Ec) (sols2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let delta = ((v_solsDelta (v_ecSols ec)) sols2) in (let soltbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) delta) (v_ecSolTbl ec)) in { ec with f_Ec_ecSols = sols2; f_Ec_ecSolTbl = soltbl2 })))

# 502 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsCountOf = (fun (ec : t_Ec) -> (B_dContainer_dHashMap.v_size (v_ecSolTbl ec)))

# 506 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPassMarker = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__970; f_ConstraintStore_csNextId = dtb__971; f_ConstraintStore_csTried = dtb__972; f_ConstraintStore_csPassNext = dtb__973; f_ConstraintStore_csPassSols = dtb__974; f_ConstraintStore_csCtorIndexComplete = dtb__975 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__970; f_ConstraintStore_csNextId = dtb__971; f_ConstraintStore_csTried = dtb__972; f_ConstraintStore_csPassNext = dtb__971; f_ConstraintStore_csPassSols = (v_ecSolsCountOf ec); f_ConstraintStore_csCtorIndexComplete = dtb__975 })
  | _ -> failwith "DT: impossible branch"
))

# 525 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDictPassIdle = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__976; f_ConstraintStore_csNextId = dtb__977; f_ConstraintStore_csTried = dtb__978; f_ConstraintStore_csPassNext = dtb__979; f_ConstraintStore_csPassSols = dtb__980; f_ConstraintStore_csCtorIndexComplete = dtb__981 } -> (if (dtb__979 = dtb__977) then (dtb__980 = (v_ecSolsCountOf ec)) else false)
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__982; f_Ec_ecSols = dtb__983; f_Ec_ecDefsRev = dtb__984; f_Ec_ecDatas = dtb__985; f_Ec_ecDataTbl = dtb__986; f_Ec_ecDepthOfMeta = dtb__987; f_Ec_ecGoals = dtb__988; f_Ec_ecInsts = dtb__989; f_Ec_ecClasses = dtb__990; f_Ec_ecConstraints = dtb__991; f_Ec_ecDefTbl = dtb__992; f_Ec_ecGlobalsTbl = dtb__993; f_Ec_ecSolTbl = dtb__994; f_Ec_ecDepthTbl = dtb__995; f_Ec_ecGlobalsComplete = dtb__996; f_Ec_ecClausesTbl = dtb__997; f_Ec_ecCtorTbl = dtb__998; f_Ec_ecCtorFamily = dtb__999; f_Ec_ecHasLinear = dtb__1000; f_Ec_ecMetaSpans = dtb__1001; f_Ec_ecUseSpans = dtb__1002; f_Ec_ecWarnings = dtb__1003; f_Ec_ecCounters = dtb__1004; f_Ec_ecErrors = dtb__1005 } -> dtb__995
  | _ -> failwith "DT: impossible branch"
))

# 481 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsP = (fun (ec : t_Ec) -> (((Core_dTerm.v_solsOf (v_ecSolTbl ec)) (v_ecSols ec)) (v_ecDepthTbl ec)))

# 493 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutDepths = (fun (ec : t_Ec) (ds : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let tbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) ds) (v_ecDepthTbl ec)) in (let depths = ((B_dData_dList.v_append ds) (v_ecDepthOfMeta ec)) in { ec with f_Ec_ecDepthTbl = tbl; f_Ec_ecDepthOfMeta = depths })))

# 819 "Vuna/Compiler/Elab/Types.vuna"
let v_newMeta = (fun (ctx : t_Ctx) (ec : t_Ec) -> (let n = (v_ecNext ec) in (let d = (v_ctxDepth ctx) in (let dptbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) n) d) (v_ecDepthTbl ec)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TMeta (n)); B_dData_dTuple.f_Tuple2_t2_u1 = { ec with f_Ec_ecNext = (n + 1); f_Ec_ecDepthOfMeta = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = d }, (v_ecDepthOfMeta ec))); f_Ec_ecDepthTbl = dptbl2 } }))))

# 828 "Vuna/Compiler/Elab/Types.vuna"
let v_forceVal = (fun (ec : t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (v_ecDefTbl ec)) (v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 262 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsComplete = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1006; f_Ec_ecSols = dtb__1007; f_Ec_ecDefsRev = dtb__1008; f_Ec_ecDatas = dtb__1009; f_Ec_ecDataTbl = dtb__1010; f_Ec_ecDepthOfMeta = dtb__1011; f_Ec_ecGoals = dtb__1012; f_Ec_ecInsts = dtb__1013; f_Ec_ecClasses = dtb__1014; f_Ec_ecConstraints = dtb__1015; f_Ec_ecDefTbl = dtb__1016; f_Ec_ecGlobalsTbl = dtb__1017; f_Ec_ecSolTbl = dtb__1018; f_Ec_ecDepthTbl = dtb__1019; f_Ec_ecGlobalsComplete = dtb__1020; f_Ec_ecClausesTbl = dtb__1021; f_Ec_ecCtorTbl = dtb__1022; f_Ec_ecCtorFamily = dtb__1023; f_Ec_ecHasLinear = dtb__1024; f_Ec_ecMetaSpans = dtb__1025; f_Ec_ecUseSpans = dtb__1026; f_Ec_ecWarnings = dtb__1027; f_Ec_ecCounters = dtb__1028; f_Ec_ecErrors = dtb__1029 } -> dtb__1020
  | _ -> failwith "DT: impossible branch"
))

# 263 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClausesTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1030; f_Ec_ecSols = dtb__1031; f_Ec_ecDefsRev = dtb__1032; f_Ec_ecDatas = dtb__1033; f_Ec_ecDataTbl = dtb__1034; f_Ec_ecDepthOfMeta = dtb__1035; f_Ec_ecGoals = dtb__1036; f_Ec_ecInsts = dtb__1037; f_Ec_ecClasses = dtb__1038; f_Ec_ecConstraints = dtb__1039; f_Ec_ecDefTbl = dtb__1040; f_Ec_ecGlobalsTbl = dtb__1041; f_Ec_ecSolTbl = dtb__1042; f_Ec_ecDepthTbl = dtb__1043; f_Ec_ecGlobalsComplete = dtb__1044; f_Ec_ecClausesTbl = dtb__1045; f_Ec_ecCtorTbl = dtb__1046; f_Ec_ecCtorFamily = dtb__1047; f_Ec_ecHasLinear = dtb__1048; f_Ec_ecMetaSpans = dtb__1049; f_Ec_ecUseSpans = dtb__1050; f_Ec_ecWarnings = dtb__1051; f_Ec_ecCounters = dtb__1052; f_Ec_ecErrors = dtb__1053 } -> dtb__1045
  | _ -> failwith "DT: impossible branch"
))

# 264 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1054; f_Ec_ecSols = dtb__1055; f_Ec_ecDefsRev = dtb__1056; f_Ec_ecDatas = dtb__1057; f_Ec_ecDataTbl = dtb__1058; f_Ec_ecDepthOfMeta = dtb__1059; f_Ec_ecGoals = dtb__1060; f_Ec_ecInsts = dtb__1061; f_Ec_ecClasses = dtb__1062; f_Ec_ecConstraints = dtb__1063; f_Ec_ecDefTbl = dtb__1064; f_Ec_ecGlobalsTbl = dtb__1065; f_Ec_ecSolTbl = dtb__1066; f_Ec_ecDepthTbl = dtb__1067; f_Ec_ecGlobalsComplete = dtb__1068; f_Ec_ecClausesTbl = dtb__1069; f_Ec_ecCtorTbl = dtb__1070; f_Ec_ecCtorFamily = dtb__1071; f_Ec_ecHasLinear = dtb__1072; f_Ec_ecMetaSpans = dtb__1073; f_Ec_ecUseSpans = dtb__1074; f_Ec_ecWarnings = dtb__1075; f_Ec_ecCounters = dtb__1076; f_Ec_ecErrors = dtb__1077 } -> dtb__1070
  | _ -> failwith "DT: impossible branch"
))

# 267 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorFamily = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1078; f_Ec_ecSols = dtb__1079; f_Ec_ecDefsRev = dtb__1080; f_Ec_ecDatas = dtb__1081; f_Ec_ecDataTbl = dtb__1082; f_Ec_ecDepthOfMeta = dtb__1083; f_Ec_ecGoals = dtb__1084; f_Ec_ecInsts = dtb__1085; f_Ec_ecClasses = dtb__1086; f_Ec_ecConstraints = dtb__1087; f_Ec_ecDefTbl = dtb__1088; f_Ec_ecGlobalsTbl = dtb__1089; f_Ec_ecSolTbl = dtb__1090; f_Ec_ecDepthTbl = dtb__1091; f_Ec_ecGlobalsComplete = dtb__1092; f_Ec_ecClausesTbl = dtb__1093; f_Ec_ecCtorTbl = dtb__1094; f_Ec_ecCtorFamily = dtb__1095; f_Ec_ecHasLinear = dtb__1096; f_Ec_ecMetaSpans = dtb__1097; f_Ec_ecUseSpans = dtb__1098; f_Ec_ecWarnings = dtb__1099; f_Ec_ecCounters = dtb__1100; f_Ec_ecErrors = dtb__1101 } -> dtb__1095
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vuna/Compiler/Elab/Types.vuna"
let v_ecHasLinear = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1102; f_Ec_ecSols = dtb__1103; f_Ec_ecDefsRev = dtb__1104; f_Ec_ecDatas = dtb__1105; f_Ec_ecDataTbl = dtb__1106; f_Ec_ecDepthOfMeta = dtb__1107; f_Ec_ecGoals = dtb__1108; f_Ec_ecInsts = dtb__1109; f_Ec_ecClasses = dtb__1110; f_Ec_ecConstraints = dtb__1111; f_Ec_ecDefTbl = dtb__1112; f_Ec_ecGlobalsTbl = dtb__1113; f_Ec_ecSolTbl = dtb__1114; f_Ec_ecDepthTbl = dtb__1115; f_Ec_ecGlobalsComplete = dtb__1116; f_Ec_ecClausesTbl = dtb__1117; f_Ec_ecCtorTbl = dtb__1118; f_Ec_ecCtorFamily = dtb__1119; f_Ec_ecHasLinear = dtb__1120; f_Ec_ecMetaSpans = dtb__1121; f_Ec_ecUseSpans = dtb__1122; f_Ec_ecWarnings = dtb__1123; f_Ec_ecCounters = dtb__1124; f_Ec_ecErrors = dtb__1125 } -> dtb__1120
  | _ -> failwith "DT: impossible branch"
))

# 611 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddData = (fun (ec : t_Ec) (d : t_DtData) -> (let ctortbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (v_dataCtorPairs d)) (v_ecCtorTbl ec)) in (let datatbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_dtDataName d); B_dData_dTuple.f_Tuple2_t2_u1 = d }, B_dData_dList.C_List_Nil))) (v_ecDataTbl ec)) in { ec with f_Ec_ecDatas = ((B_dData_dList.v_append (v_ecDatas ec)) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil))); f_Ec_ecDataTbl = datatbl2; f_Ec_ecCtorTbl = ctortbl2; f_Ec_ecCtorFamily = ((B_dData_dList.v_append (v_ecCtorFamily ec)) (B_dData_dList.C_List__x58__x58_ ((v_ctorFamilyEntryOf d), B_dData_dList.C_List_Nil))); f_Ec_ecHasLinear = (if (v_dtDataLinear d) then true else (v_ecHasLinear ec)) })))

# 271 "Vuna/Compiler/Elab/Types.vuna"
let v_ecMetaSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1126; f_Ec_ecSols = dtb__1127; f_Ec_ecDefsRev = dtb__1128; f_Ec_ecDatas = dtb__1129; f_Ec_ecDataTbl = dtb__1130; f_Ec_ecDepthOfMeta = dtb__1131; f_Ec_ecGoals = dtb__1132; f_Ec_ecInsts = dtb__1133; f_Ec_ecClasses = dtb__1134; f_Ec_ecConstraints = dtb__1135; f_Ec_ecDefTbl = dtb__1136; f_Ec_ecGlobalsTbl = dtb__1137; f_Ec_ecSolTbl = dtb__1138; f_Ec_ecDepthTbl = dtb__1139; f_Ec_ecGlobalsComplete = dtb__1140; f_Ec_ecClausesTbl = dtb__1141; f_Ec_ecCtorTbl = dtb__1142; f_Ec_ecCtorFamily = dtb__1143; f_Ec_ecHasLinear = dtb__1144; f_Ec_ecMetaSpans = dtb__1145; f_Ec_ecUseSpans = dtb__1146; f_Ec_ecWarnings = dtb__1147; f_Ec_ecCounters = dtb__1148; f_Ec_ecErrors = dtb__1149 } -> dtb__1145
  | _ -> failwith "DT: impossible branch"
))

# 272 "Vuna/Compiler/Elab/Types.vuna"
let v_ecUseSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1150; f_Ec_ecSols = dtb__1151; f_Ec_ecDefsRev = dtb__1152; f_Ec_ecDatas = dtb__1153; f_Ec_ecDataTbl = dtb__1154; f_Ec_ecDepthOfMeta = dtb__1155; f_Ec_ecGoals = dtb__1156; f_Ec_ecInsts = dtb__1157; f_Ec_ecClasses = dtb__1158; f_Ec_ecConstraints = dtb__1159; f_Ec_ecDefTbl = dtb__1160; f_Ec_ecGlobalsTbl = dtb__1161; f_Ec_ecSolTbl = dtb__1162; f_Ec_ecDepthTbl = dtb__1163; f_Ec_ecGlobalsComplete = dtb__1164; f_Ec_ecClausesTbl = dtb__1165; f_Ec_ecCtorTbl = dtb__1166; f_Ec_ecCtorFamily = dtb__1167; f_Ec_ecHasLinear = dtb__1168; f_Ec_ecMetaSpans = dtb__1169; f_Ec_ecUseSpans = dtb__1170; f_Ec_ecWarnings = dtb__1171; f_Ec_ecCounters = dtb__1172; f_Ec_ecErrors = dtb__1173 } -> dtb__1170
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vuna/Compiler/Elab/Types.vuna"
let v_ecWarnings = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1174; f_Ec_ecSols = dtb__1175; f_Ec_ecDefsRev = dtb__1176; f_Ec_ecDatas = dtb__1177; f_Ec_ecDataTbl = dtb__1178; f_Ec_ecDepthOfMeta = dtb__1179; f_Ec_ecGoals = dtb__1180; f_Ec_ecInsts = dtb__1181; f_Ec_ecClasses = dtb__1182; f_Ec_ecConstraints = dtb__1183; f_Ec_ecDefTbl = dtb__1184; f_Ec_ecGlobalsTbl = dtb__1185; f_Ec_ecSolTbl = dtb__1186; f_Ec_ecDepthTbl = dtb__1187; f_Ec_ecGlobalsComplete = dtb__1188; f_Ec_ecClausesTbl = dtb__1189; f_Ec_ecCtorTbl = dtb__1190; f_Ec_ecCtorFamily = dtb__1191; f_Ec_ecHasLinear = dtb__1192; f_Ec_ecMetaSpans = dtb__1193; f_Ec_ecUseSpans = dtb__1194; f_Ec_ecWarnings = dtb__1195; f_Ec_ecCounters = dtb__1196; f_Ec_ecErrors = dtb__1197 } -> dtb__1195
  | _ -> failwith "DT: impossible branch"
))

# 654 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddWarning = (fun (ec : t_Ec) (d : Base_dDiag.t_Diagnostic) -> ((v_ecPutWarnings ec) ((B_dData_dList.v_append (v_ecWarnings ec)) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil)))))

# 277 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCounters = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1198; f_Ec_ecSols = dtb__1199; f_Ec_ecDefsRev = dtb__1200; f_Ec_ecDatas = dtb__1201; f_Ec_ecDataTbl = dtb__1202; f_Ec_ecDepthOfMeta = dtb__1203; f_Ec_ecGoals = dtb__1204; f_Ec_ecInsts = dtb__1205; f_Ec_ecClasses = dtb__1206; f_Ec_ecConstraints = dtb__1207; f_Ec_ecDefTbl = dtb__1208; f_Ec_ecGlobalsTbl = dtb__1209; f_Ec_ecSolTbl = dtb__1210; f_Ec_ecDepthTbl = dtb__1211; f_Ec_ecGlobalsComplete = dtb__1212; f_Ec_ecClausesTbl = dtb__1213; f_Ec_ecCtorTbl = dtb__1214; f_Ec_ecCtorFamily = dtb__1215; f_Ec_ecHasLinear = dtb__1216; f_Ec_ecMetaSpans = dtb__1217; f_Ec_ecUseSpans = dtb__1218; f_Ec_ecWarnings = dtb__1219; f_Ec_ecCounters = dtb__1220; f_Ec_ecErrors = dtb__1221 } -> dtb__1220
  | _ -> failwith "DT: impossible branch"
))

# 658 "Vuna/Compiler/Elab/Types.vuna"
let v_ecBump = (fun (ec : t_Ec) (k : string) -> { ec with f_Ec_ecCounters = (B_dData_dList.C_List__x58__x58_ (k, (v_ecCounters ec))) })

# 279 "Vuna/Compiler/Elab/Types.vuna"
let v_ecErrors = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1222; f_Ec_ecSols = dtb__1223; f_Ec_ecDefsRev = dtb__1224; f_Ec_ecDatas = dtb__1225; f_Ec_ecDataTbl = dtb__1226; f_Ec_ecDepthOfMeta = dtb__1227; f_Ec_ecGoals = dtb__1228; f_Ec_ecInsts = dtb__1229; f_Ec_ecClasses = dtb__1230; f_Ec_ecConstraints = dtb__1231; f_Ec_ecDefTbl = dtb__1232; f_Ec_ecGlobalsTbl = dtb__1233; f_Ec_ecSolTbl = dtb__1234; f_Ec_ecDepthTbl = dtb__1235; f_Ec_ecGlobalsComplete = dtb__1236; f_Ec_ecClausesTbl = dtb__1237; f_Ec_ecCtorTbl = dtb__1238; f_Ec_ecCtorFamily = dtb__1239; f_Ec_ecHasLinear = dtb__1240; f_Ec_ecMetaSpans = dtb__1241; f_Ec_ecUseSpans = dtb__1242; f_Ec_ecWarnings = dtb__1243; f_Ec_ecCounters = dtb__1244; f_Ec_ecErrors = dtb__1245 } -> dtb__1245
  | _ -> failwith "DT: impossible branch"
))

# 662 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddError = (fun (ec : t_Ec) (d : Base_dDiag.t_Diagnostic) -> { ec with f_Ec_ecErrors = (B_dData_dList.C_List__x58__x58_ (d, (v_ecErrors ec))) })

# 679 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxItems = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1246; f_Ctx_ctxEnvF = dtb__1247; f_Ctx_ctxRefVals = dtb__1248; f_Ctx_ctxDepthF = dtb__1249; f_Ctx_ctxEnvRF = dtb__1250 } -> dtb__1246
  | _ -> failwith "DT: impossible branch"
))

# 680 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1251; f_Ctx_ctxEnvF = dtb__1252; f_Ctx_ctxRefVals = dtb__1253; f_Ctx_ctxDepthF = dtb__1254; f_Ctx_ctxEnvRF = dtb__1255 } -> dtb__1252
  | _ -> failwith "DT: impossible branch"
))

# 681 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefVals = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1256; f_Ctx_ctxEnvF = dtb__1257; f_Ctx_ctxRefVals = dtb__1258; f_Ctx_ctxDepthF = dtb__1259; f_Ctx_ctxEnvRF = dtb__1260 } -> dtb__1258
  | _ -> failwith "DT: impossible branch"
))

# 684 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepthF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1261; f_Ctx_ctxEnvF = dtb__1262; f_Ctx_ctxRefVals = dtb__1263; f_Ctx_ctxDepthF = dtb__1264; f_Ctx_ctxEnvRF = dtb__1265 } -> dtb__1264
  | _ -> failwith "DT: impossible branch"
))

# 686 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvRF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1266; f_Ctx_ctxEnvF = dtb__1267; f_Ctx_ctxRefVals = dtb__1268; f_Ctx_ctxDepthF = dtb__1269; f_Ctx_ctxEnvRF = dtb__1270 } -> dtb__1270
  | _ -> failwith "DT: impossible branch"
))

# 835 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDatas = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1271; f_DtProgram_dtProgDefs = dtb__1272; f_DtProgram_dtProgGoals = dtb__1273; f_DtProgram_dtProgSols = dtb__1274; f_DtProgram_dtProgGlobals = dtb__1275; f_DtProgram_dtProgInsts = dtb__1276; f_DtProgram_dtProgClasses = dtb__1277; f_DtProgram_dtProgNext = dtb__1278; f_DtProgram_dtProgDepths = dtb__1279; f_DtProgram_dtProgWarnings = dtb__1280 } -> dtb__1271
  | _ -> failwith "DT: impossible branch"
))

# 836 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDefs = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1281; f_DtProgram_dtProgDefs = dtb__1282; f_DtProgram_dtProgGoals = dtb__1283; f_DtProgram_dtProgSols = dtb__1284; f_DtProgram_dtProgGlobals = dtb__1285; f_DtProgram_dtProgInsts = dtb__1286; f_DtProgram_dtProgClasses = dtb__1287; f_DtProgram_dtProgNext = dtb__1288; f_DtProgram_dtProgDepths = dtb__1289; f_DtProgram_dtProgWarnings = dtb__1290 } -> dtb__1282
  | _ -> failwith "DT: impossible branch"
))

# 837 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGoals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1291; f_DtProgram_dtProgDefs = dtb__1292; f_DtProgram_dtProgGoals = dtb__1293; f_DtProgram_dtProgSols = dtb__1294; f_DtProgram_dtProgGlobals = dtb__1295; f_DtProgram_dtProgInsts = dtb__1296; f_DtProgram_dtProgClasses = dtb__1297; f_DtProgram_dtProgNext = dtb__1298; f_DtProgram_dtProgDepths = dtb__1299; f_DtProgram_dtProgWarnings = dtb__1300 } -> dtb__1293
  | _ -> failwith "DT: impossible branch"
))

# 838 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgSols = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1301; f_DtProgram_dtProgDefs = dtb__1302; f_DtProgram_dtProgGoals = dtb__1303; f_DtProgram_dtProgSols = dtb__1304; f_DtProgram_dtProgGlobals = dtb__1305; f_DtProgram_dtProgInsts = dtb__1306; f_DtProgram_dtProgClasses = dtb__1307; f_DtProgram_dtProgNext = dtb__1308; f_DtProgram_dtProgDepths = dtb__1309; f_DtProgram_dtProgWarnings = dtb__1310 } -> dtb__1304
  | _ -> failwith "DT: impossible branch"
))

# 839 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGlobals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1311; f_DtProgram_dtProgDefs = dtb__1312; f_DtProgram_dtProgGoals = dtb__1313; f_DtProgram_dtProgSols = dtb__1314; f_DtProgram_dtProgGlobals = dtb__1315; f_DtProgram_dtProgInsts = dtb__1316; f_DtProgram_dtProgClasses = dtb__1317; f_DtProgram_dtProgNext = dtb__1318; f_DtProgram_dtProgDepths = dtb__1319; f_DtProgram_dtProgWarnings = dtb__1320 } -> dtb__1315
  | _ -> failwith "DT: impossible branch"
))

# 840 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgInsts = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1321; f_DtProgram_dtProgDefs = dtb__1322; f_DtProgram_dtProgGoals = dtb__1323; f_DtProgram_dtProgSols = dtb__1324; f_DtProgram_dtProgGlobals = dtb__1325; f_DtProgram_dtProgInsts = dtb__1326; f_DtProgram_dtProgClasses = dtb__1327; f_DtProgram_dtProgNext = dtb__1328; f_DtProgram_dtProgDepths = dtb__1329; f_DtProgram_dtProgWarnings = dtb__1330 } -> dtb__1326
  | _ -> failwith "DT: impossible branch"
))

# 841 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgClasses = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1331; f_DtProgram_dtProgDefs = dtb__1332; f_DtProgram_dtProgGoals = dtb__1333; f_DtProgram_dtProgSols = dtb__1334; f_DtProgram_dtProgGlobals = dtb__1335; f_DtProgram_dtProgInsts = dtb__1336; f_DtProgram_dtProgClasses = dtb__1337; f_DtProgram_dtProgNext = dtb__1338; f_DtProgram_dtProgDepths = dtb__1339; f_DtProgram_dtProgWarnings = dtb__1340 } -> dtb__1337
  | _ -> failwith "DT: impossible branch"
))

# 842 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgNext = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1341; f_DtProgram_dtProgDefs = dtb__1342; f_DtProgram_dtProgGoals = dtb__1343; f_DtProgram_dtProgSols = dtb__1344; f_DtProgram_dtProgGlobals = dtb__1345; f_DtProgram_dtProgInsts = dtb__1346; f_DtProgram_dtProgClasses = dtb__1347; f_DtProgram_dtProgNext = dtb__1348; f_DtProgram_dtProgDepths = dtb__1349; f_DtProgram_dtProgWarnings = dtb__1350 } -> dtb__1348
  | _ -> failwith "DT: impossible branch"
))

# 843 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDepths = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1351; f_DtProgram_dtProgDefs = dtb__1352; f_DtProgram_dtProgGoals = dtb__1353; f_DtProgram_dtProgSols = dtb__1354; f_DtProgram_dtProgGlobals = dtb__1355; f_DtProgram_dtProgInsts = dtb__1356; f_DtProgram_dtProgClasses = dtb__1357; f_DtProgram_dtProgNext = dtb__1358; f_DtProgram_dtProgDepths = dtb__1359; f_DtProgram_dtProgWarnings = dtb__1360 } -> dtb__1359
  | _ -> failwith "DT: impossible branch"
))

# 845 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgWarnings = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1361; f_DtProgram_dtProgDefs = dtb__1362; f_DtProgram_dtProgGoals = dtb__1363; f_DtProgram_dtProgSols = dtb__1364; f_DtProgram_dtProgGlobals = dtb__1365; f_DtProgram_dtProgInsts = dtb__1366; f_DtProgram_dtProgClasses = dtb__1367; f_DtProgram_dtProgNext = dtb__1368; f_DtProgram_dtProgDepths = dtb__1369; f_DtProgram_dtProgWarnings = dtb__1370 } -> dtb__1370
  | _ -> failwith "DT: impossible branch"
))
