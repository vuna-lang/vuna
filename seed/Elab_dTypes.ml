open Vuna_runtime
type t_DtDef = C_DtDef_DtDef of (string) * (Core_dTerm.t_Term) * (Core_dTerm.t_Term) * (Base_dSource.t_Span B_dData_dMaybe.t_Maybe) | C_DtDef_DtAxiom of (string) * (Core_dTerm.t_Term) * (Base_dSource.t_Span B_dData_dMaybe.t_Maybe) | C_DtDef_DtExtern of (string) * (Core_dTerm.t_Term) * (string) * (Base_dSource.t_Span B_dData_dMaybe.t_Maybe)
and t_DtCtor = { f_DtCtor_dtCtorName : string; f_DtCtor_dtCtorFamily : string; f_DtCtor_dtCtorTelescope : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtCtor_dtCtorType : Core_dTerm.t_Term; f_DtCtor_dtCtorSpan : Base_dSource.t_Span B_dData_dMaybe.t_Maybe }
and t_DtFieldMeta = { f_DtFieldMeta_dtFieldName : string; f_DtFieldMeta_dtFieldIndex : int; f_DtFieldMeta_dtFieldType : Core_dTerm.t_Term }
and t_DtData = { f_DtData_dtDataName : string; f_DtData_dtDataParams : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtData_dtDataCtors : t_DtCtor B_dData_dList.t_List; f_DtData_dtDataKind : Core_dTerm.t_Term; f_DtData_dtDataViaClasses : string B_dData_dList.t_List; f_DtData_dtDataLinear : bool; f_DtData_dtDataNewtype : bool; f_DtData_dtDataFields : t_DtFieldMeta B_dData_dList.t_List; f_DtData_dtDataIsRecord : bool }
and t_DtGoal = { f_DtGoal_dtGoalMeta : int; f_DtGoal_dtGoalSpan : Base_dSource.t_Span; f_DtGoal_dtGoalType : Core_dTerm.t_Value; f_DtGoal_dtGoalCtx : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtGoal_dtGoalName : string }
and t_DtClass = { f_DtClass_dtClassName : string; f_DtClass_dtClassParams : string B_dData_dList.t_List; f_DtClass_dtClassSupers : Core_dTerm.t_Term B_dData_dList.t_List; f_DtClass_dtClassMethods : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtClass_dtClassFieldTys : Core_dTerm.t_Term B_dData_dList.t_List; f_DtClass_dtClassMethodSpans : (string, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List }
and t_DtInst = { f_DtInst_dtInstName : string; f_DtInst_dtInstSym : string; f_DtInst_dtInstKey : string; f_DtInst_dtInstTele : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtInst_dtInstCtx : Core_dTerm.t_Term B_dData_dList.t_List; f_DtInst_dtInstHead : Core_dTerm.t_Term; f_DtInst_dtInstSpan : Base_dSource.t_Span B_dData_dMaybe.t_Maybe }
and t_InstStore = { f_InstStore_instsList : t_DtInst B_dData_dList.t_List; f_InstStore_instsByFamily : (string, t_DtInst B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap }
and t_ConstraintKind = C_ConstraintKind_CkDict | C_ConstraintKind_CkRow
and t_Constraint = { f_Constraint_conId : int; f_Constraint_conKind : t_ConstraintKind; f_Constraint_conMeta : int; f_Constraint_conDom : Core_dTerm.t_Value; f_Constraint_conSpan : Base_dSource.t_Span B_dData_dMaybe.t_Maybe; f_Constraint_conDepth : int }
and t_ConstraintStore = { f_ConstraintStore_csPending : t_Constraint B_dContainer_dQueue.t_Queue; f_ConstraintStore_csNextId : int; f_ConstraintStore_csTried : (int, int) B_dContainer_dHashMap.t_HashMap; f_ConstraintStore_csSolsCount : int; f_ConstraintStore_csPassNext : int; f_ConstraintStore_csPassSols : int; f_ConstraintStore_csCtorIndexComplete : bool }
and t_Ec = { f_Ec_ecNext : int; f_Ec_ecSols : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Ec_ecDefsRev : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Ec_ecDatas : t_DtData B_dData_dList.t_List; f_Ec_ecDepthOfMeta : (int, int) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Ec_ecGoals : t_DtGoal B_dData_dList.t_List; f_Ec_ecInsts : t_InstStore; f_Ec_ecClasses : t_DtClass B_dData_dList.t_List; f_Ec_ecConstraints : t_ConstraintStore; f_Ec_ecDefTbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap; f_Ec_ecGlobalsTbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap; f_Ec_ecSolTbl : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap; f_Ec_ecDepthTbl : (int, int) B_dContainer_dHashMap.t_HashMap; f_Ec_ecGlobalsComplete : bool; f_Ec_ecClausesTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_Ec_ecCtorTbl : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap; f_Ec_ecHasLinear : bool; f_Ec_ecMetaSpans : (int, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Ec_ecUseSpans : (string, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Ec_ecWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_Ec_ecCounters : string B_dData_dList.t_List; f_Ec_ecErrors : Base_dDiag.t_Diagnostic B_dData_dList.t_List }
and t_Ctx = { f_Ctx_ctxItems : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Ctx_ctxEnvF : Core_dTerm.t_Value B_dData_dList.t_List; f_Ctx_ctxRefVals : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Ctx_ctxDepthF : int; f_Ctx_ctxEnvRF : Core_dTerm.t_Value B_dData_dList.t_List }
and t_DtProgram = { f_DtProgram_dtProgDatas : t_DtData B_dData_dList.t_List; f_DtProgram_dtProgDefs : t_DtDef B_dData_dList.t_List; f_DtProgram_dtProgGoals : t_DtGoal B_dData_dList.t_List; f_DtProgram_dtProgSols : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtProgram_dtProgGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtProgram_dtProgInsts : t_DtInst B_dData_dList.t_List; f_DtProgram_dtProgClasses : t_DtClass B_dData_dList.t_List; f_DtProgram_dtProgNext : int; f_DtProgram_dtProgDepths : (int, int) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtProgram_dtProgWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List }

# 31 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDefName = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtExtern (dtb__0, dtb__1, dtb__2, dtb__3) -> dtb__0
  | C_DtDef_DtAxiom (dtb__4, dtb__5, dtb__6) -> dtb__4
  | C_DtDef_DtDef (dtb__7, dtb__8, dtb__9, dtb__10) -> dtb__7
  | _ -> failwith "DT: impossible branch"
))

# 36 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDefType = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtExtern (dtb__11, dtb__12, dtb__13, dtb__14) -> dtb__12
  | C_DtDef_DtAxiom (dtb__15, dtb__16, dtb__17) -> dtb__16
  | C_DtDef_DtDef (dtb__18, dtb__19, dtb__20, dtb__21) -> dtb__19
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDefBody = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtExtern (dtb__22, dtb__23, dtb__24, dtb__25) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_DtDef_DtAxiom (dtb__26, dtb__27, dtb__28) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_DtDef_DtDef (dtb__29, dtb__30, dtb__31, dtb__32) -> (B_dData_dMaybe.C_Maybe_Just (dtb__31))
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDefHasBody = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtExtern (dtb__33, dtb__34, dtb__35, dtb__36) -> true
  | C_DtDef_DtAxiom (dtb__37, dtb__38, dtb__39) -> false
  | C_DtDef_DtDef (dtb__40, dtb__41, dtb__42, dtb__43) -> true
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDefExtern = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtExtern (dtb__44, dtb__45, dtb__46, dtb__47) -> (B_dData_dMaybe.C_Maybe_Just (dtb__46))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 58 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDefSpan = (fun (mc0 : t_DtDef) -> (match mc0 with
  | C_DtDef_DtExtern (dtb__48, dtb__49, dtb__50, dtb__51) -> dtb__51
  | C_DtDef_DtAxiom (dtb__52, dtb__53, dtb__54) -> dtb__54
  | C_DtDef_DtDef (dtb__55, dtb__56, dtb__57, dtb__58) -> dtb__58
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Compiler/Elab/Types.vuna"
let rec v_flattenTaggedApp = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TGlobal (dtb__59) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__59; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }))
  | Core_dTerm.C_Term_TApp (dtb__60, dtb__61, dtb__62) -> (let nd_uscrut4 = (v_flattenTaggedApp dtb__60) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> (match dtb__63 with
  | { B_dData_dPair.f_Pair_first = dtb__64; B_dData_dPair.f_Pair_second = dtb__65 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__64; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__65) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__61; B_dData_dPair.f_Pair_second = dtb__62 }, B_dData_dList.C_List_Nil))) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 161 "Vuna/Compiler/Elab/Types.vuna"
let v_instFamilyOf = (fun (i : t_DtInst) -> (let nd_uscrut1 = (v_flattenTaggedApp (i).f_DtInst_dtInstHead) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (match dtb__66 with
  | { B_dData_dPair.f_Pair_first = dtb__67; B_dData_dPair.f_Pair_second = dtb__68 } -> dtb__67
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 168 "Vuna/Compiler/Elab/Types.vuna"
let v_instStoreEmpty = { f_InstStore_instsList = B_dData_dList.C_List_Nil; f_InstStore_instsByFamily = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil) }

# 178 "Vuna/Compiler/Elab/Types.vuna"
let v_instStorePush = (fun (store : t_InstStore) (i : t_DtInst) -> (let fam = (v_instFamilyOf i) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> dtb__69
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in { f_InstStore_instsList = ((B_dData_dList.v_append (store).f_InstStore_instsList) (B_dData_dList.C_List__x58__x58_ (i, B_dData_dList.C_List_Nil))); f_InstStore_instsByFamily = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) fam) ((B_dData_dList.v_append bucket) (B_dData_dList.C_List__x58__x58_ (i, B_dData_dList.C_List_Nil)))) (store).f_InstStore_instsByFamily) })))

# 173 "Vuna/Compiler/Elab/Types.vuna"
let rec v_instStoreOf = (fun (mc0 : t_DtInst B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> ((v_instStorePush (v_instStoreOf dtb__71)) dtb__70)
  | B_dData_dList.C_List_Nil -> v_instStoreEmpty
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Elab/Types.vuna"
let v_instStoreFamily = (fun (store : t_InstStore) (fam : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> dtb__72
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vuna/Compiler/Elab/Types.vuna"
let v_csEmpty = { f_ConstraintStore_csPending = B_dContainer_dQueue.v_empty; f_ConstraintStore_csNextId = 0; f_ConstraintStore_csTried = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil); f_ConstraintStore_csSolsCount = 0; f_ConstraintStore_csPassNext = (0 - 1); f_ConstraintStore_csPassSols = (0 - 1); f_ConstraintStore_csCtorIndexComplete = false }

# 276 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutNext = (fun (mc0 : t_Ec) (mc1 : int) -> (match mc0 with
  | { f_Ec_ecNext = dtb__73; f_Ec_ecSols = dtb__74; f_Ec_ecDefsRev = dtb__75; f_Ec_ecDatas = dtb__76; f_Ec_ecDepthOfMeta = dtb__77; f_Ec_ecGoals = dtb__78; f_Ec_ecInsts = dtb__79; f_Ec_ecClasses = dtb__80; f_Ec_ecConstraints = dtb__81; f_Ec_ecDefTbl = dtb__82; f_Ec_ecGlobalsTbl = dtb__83; f_Ec_ecSolTbl = dtb__84; f_Ec_ecDepthTbl = dtb__85; f_Ec_ecGlobalsComplete = dtb__86; f_Ec_ecClausesTbl = dtb__87; f_Ec_ecCtorTbl = dtb__88; f_Ec_ecHasLinear = dtb__89; f_Ec_ecMetaSpans = dtb__90; f_Ec_ecUseSpans = dtb__91; f_Ec_ecWarnings = dtb__92; f_Ec_ecCounters = dtb__93; f_Ec_ecErrors = dtb__94 } -> { f_Ec_ecNext = mc1; f_Ec_ecSols = dtb__74; f_Ec_ecDefsRev = dtb__75; f_Ec_ecDatas = dtb__76; f_Ec_ecDepthOfMeta = dtb__77; f_Ec_ecGoals = dtb__78; f_Ec_ecInsts = dtb__79; f_Ec_ecClasses = dtb__80; f_Ec_ecConstraints = dtb__81; f_Ec_ecDefTbl = dtb__82; f_Ec_ecGlobalsTbl = dtb__83; f_Ec_ecSolTbl = dtb__84; f_Ec_ecDepthTbl = dtb__85; f_Ec_ecGlobalsComplete = dtb__86; f_Ec_ecClausesTbl = dtb__87; f_Ec_ecCtorTbl = dtb__88; f_Ec_ecHasLinear = dtb__89; f_Ec_ecMetaSpans = dtb__90; f_Ec_ecUseSpans = dtb__91; f_Ec_ecWarnings = dtb__92; f_Ec_ecCounters = dtb__93; f_Ec_ecErrors = dtb__94 }
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutClausesTbl = (fun (mc0 : t_Ec) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | { f_Ec_ecNext = dtb__95; f_Ec_ecSols = dtb__96; f_Ec_ecDefsRev = dtb__97; f_Ec_ecDatas = dtb__98; f_Ec_ecDepthOfMeta = dtb__99; f_Ec_ecGoals = dtb__100; f_Ec_ecInsts = dtb__101; f_Ec_ecClasses = dtb__102; f_Ec_ecConstraints = dtb__103; f_Ec_ecDefTbl = dtb__104; f_Ec_ecGlobalsTbl = dtb__105; f_Ec_ecSolTbl = dtb__106; f_Ec_ecDepthTbl = dtb__107; f_Ec_ecGlobalsComplete = dtb__108; f_Ec_ecClausesTbl = dtb__109; f_Ec_ecCtorTbl = dtb__110; f_Ec_ecHasLinear = dtb__111; f_Ec_ecMetaSpans = dtb__112; f_Ec_ecUseSpans = dtb__113; f_Ec_ecWarnings = dtb__114; f_Ec_ecCounters = dtb__115; f_Ec_ecErrors = dtb__116 } -> { f_Ec_ecNext = dtb__95; f_Ec_ecSols = dtb__96; f_Ec_ecDefsRev = dtb__97; f_Ec_ecDatas = dtb__98; f_Ec_ecDepthOfMeta = dtb__99; f_Ec_ecGoals = dtb__100; f_Ec_ecInsts = dtb__101; f_Ec_ecClasses = dtb__102; f_Ec_ecConstraints = dtb__103; f_Ec_ecDefTbl = dtb__104; f_Ec_ecGlobalsTbl = dtb__105; f_Ec_ecSolTbl = dtb__106; f_Ec_ecDepthTbl = dtb__107; f_Ec_ecGlobalsComplete = dtb__108; f_Ec_ecClausesTbl = mc1; f_Ec_ecCtorTbl = dtb__110; f_Ec_ecHasLinear = dtb__111; f_Ec_ecMetaSpans = dtb__112; f_Ec_ecUseSpans = dtb__113; f_Ec_ecWarnings = dtb__114; f_Ec_ecCounters = dtb__115; f_Ec_ecErrors = dtb__116 }
  | _ -> failwith "DT: impossible branch"
))

# 329 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefs = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__117; f_Ec_ecSols = dtb__118; f_Ec_ecDefsRev = dtb__119; f_Ec_ecDatas = dtb__120; f_Ec_ecDepthOfMeta = dtb__121; f_Ec_ecGoals = dtb__122; f_Ec_ecInsts = dtb__123; f_Ec_ecClasses = dtb__124; f_Ec_ecConstraints = dtb__125; f_Ec_ecDefTbl = dtb__126; f_Ec_ecGlobalsTbl = dtb__127; f_Ec_ecSolTbl = dtb__128; f_Ec_ecDepthTbl = dtb__129; f_Ec_ecGlobalsComplete = dtb__130; f_Ec_ecClausesTbl = dtb__131; f_Ec_ecCtorTbl = dtb__132; f_Ec_ecHasLinear = dtb__133; f_Ec_ecMetaSpans = dtb__134; f_Ec_ecUseSpans = dtb__135; f_Ec_ecWarnings = dtb__136; f_Ec_ecCounters = dtb__137; f_Ec_ecErrors = dtb__138 } -> (B_dData_dList.v_reverse dtb__119)
  | _ -> failwith "DT: impossible branch"
))

# 337 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutGlobalsTbl = (fun (mc0 : t_Ec) (mc1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | { f_Ec_ecNext = dtb__139; f_Ec_ecSols = dtb__140; f_Ec_ecDefsRev = dtb__141; f_Ec_ecDatas = dtb__142; f_Ec_ecDepthOfMeta = dtb__143; f_Ec_ecGoals = dtb__144; f_Ec_ecInsts = dtb__145; f_Ec_ecClasses = dtb__146; f_Ec_ecConstraints = dtb__147; f_Ec_ecDefTbl = dtb__148; f_Ec_ecGlobalsTbl = dtb__149; f_Ec_ecSolTbl = dtb__150; f_Ec_ecDepthTbl = dtb__151; f_Ec_ecGlobalsComplete = dtb__152; f_Ec_ecClausesTbl = dtb__153; f_Ec_ecCtorTbl = dtb__154; f_Ec_ecHasLinear = dtb__155; f_Ec_ecMetaSpans = dtb__156; f_Ec_ecUseSpans = dtb__157; f_Ec_ecWarnings = dtb__158; f_Ec_ecCounters = dtb__159; f_Ec_ecErrors = dtb__160 } -> { f_Ec_ecNext = dtb__139; f_Ec_ecSols = dtb__140; f_Ec_ecDefsRev = dtb__141; f_Ec_ecDatas = dtb__142; f_Ec_ecDepthOfMeta = dtb__143; f_Ec_ecGoals = dtb__144; f_Ec_ecInsts = dtb__145; f_Ec_ecClasses = dtb__146; f_Ec_ecConstraints = dtb__147; f_Ec_ecDefTbl = dtb__148; f_Ec_ecGlobalsTbl = mc1; f_Ec_ecSolTbl = dtb__150; f_Ec_ecDepthTbl = dtb__151; f_Ec_ecGlobalsComplete = dtb__152; f_Ec_ecClausesTbl = dtb__153; f_Ec_ecCtorTbl = dtb__154; f_Ec_ecHasLinear = dtb__155; f_Ec_ecMetaSpans = dtb__156; f_Ec_ecUseSpans = dtb__157; f_Ec_ecWarnings = dtb__158; f_Ec_ecCounters = dtb__159; f_Ec_ecErrors = dtb__160 }
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSetGlobalsComplete = (fun (mc0 : t_Ec) (mc1 : bool) -> (match mc0 with
  | { f_Ec_ecNext = dtb__161; f_Ec_ecSols = dtb__162; f_Ec_ecDefsRev = dtb__163; f_Ec_ecDatas = dtb__164; f_Ec_ecDepthOfMeta = dtb__165; f_Ec_ecGoals = dtb__166; f_Ec_ecInsts = dtb__167; f_Ec_ecClasses = dtb__168; f_Ec_ecConstraints = dtb__169; f_Ec_ecDefTbl = dtb__170; f_Ec_ecGlobalsTbl = dtb__171; f_Ec_ecSolTbl = dtb__172; f_Ec_ecDepthTbl = dtb__173; f_Ec_ecGlobalsComplete = dtb__174; f_Ec_ecClausesTbl = dtb__175; f_Ec_ecCtorTbl = dtb__176; f_Ec_ecHasLinear = dtb__177; f_Ec_ecMetaSpans = dtb__178; f_Ec_ecUseSpans = dtb__179; f_Ec_ecWarnings = dtb__180; f_Ec_ecCounters = dtb__181; f_Ec_ecErrors = dtb__182 } -> { f_Ec_ecNext = dtb__161; f_Ec_ecSols = dtb__162; f_Ec_ecDefsRev = dtb__163; f_Ec_ecDatas = dtb__164; f_Ec_ecDepthOfMeta = dtb__165; f_Ec_ecGoals = dtb__166; f_Ec_ecInsts = dtb__167; f_Ec_ecClasses = dtb__168; f_Ec_ecConstraints = dtb__169; f_Ec_ecDefTbl = dtb__170; f_Ec_ecGlobalsTbl = dtb__171; f_Ec_ecSolTbl = dtb__172; f_Ec_ecDepthTbl = dtb__173; f_Ec_ecGlobalsComplete = mc1; f_Ec_ecClausesTbl = dtb__175; f_Ec_ecCtorTbl = dtb__176; f_Ec_ecHasLinear = dtb__177; f_Ec_ecMetaSpans = dtb__178; f_Ec_ecUseSpans = dtb__179; f_Ec_ecWarnings = dtb__180; f_Ec_ecCounters = dtb__181; f_Ec_ecErrors = dtb__182 }
  | _ -> failwith "DT: impossible branch"
))

# 395 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstList = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__183; f_Ec_ecSols = dtb__184; f_Ec_ecDefsRev = dtb__185; f_Ec_ecDatas = dtb__186; f_Ec_ecDepthOfMeta = dtb__187; f_Ec_ecGoals = dtb__188; f_Ec_ecInsts = dtb__189; f_Ec_ecClasses = dtb__190; f_Ec_ecConstraints = dtb__191; f_Ec_ecDefTbl = dtb__192; f_Ec_ecGlobalsTbl = dtb__193; f_Ec_ecSolTbl = dtb__194; f_Ec_ecDepthTbl = dtb__195; f_Ec_ecGlobalsComplete = dtb__196; f_Ec_ecClausesTbl = dtb__197; f_Ec_ecCtorTbl = dtb__198; f_Ec_ecHasLinear = dtb__199; f_Ec_ecMetaSpans = dtb__200; f_Ec_ecUseSpans = dtb__201; f_Ec_ecWarnings = dtb__202; f_Ec_ecCounters = dtb__203; f_Ec_ecErrors = dtb__204 } -> (dtb__189).f_InstStore_instsList
  | _ -> failwith "DT: impossible branch"
))

# 399 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsFamily = (fun (mc0 : t_Ec) (mc1 : string) -> (match mc0 with
  | { f_Ec_ecNext = dtb__205; f_Ec_ecSols = dtb__206; f_Ec_ecDefsRev = dtb__207; f_Ec_ecDatas = dtb__208; f_Ec_ecDepthOfMeta = dtb__209; f_Ec_ecGoals = dtb__210; f_Ec_ecInsts = dtb__211; f_Ec_ecClasses = dtb__212; f_Ec_ecConstraints = dtb__213; f_Ec_ecDefTbl = dtb__214; f_Ec_ecGlobalsTbl = dtb__215; f_Ec_ecSolTbl = dtb__216; f_Ec_ecDepthTbl = dtb__217; f_Ec_ecGlobalsComplete = dtb__218; f_Ec_ecClausesTbl = dtb__219; f_Ec_ecCtorTbl = dtb__220; f_Ec_ecHasLinear = dtb__221; f_Ec_ecMetaSpans = dtb__222; f_Ec_ecUseSpans = dtb__223; f_Ec_ecWarnings = dtb__224; f_Ec_ecCounters = dtb__225; f_Ec_ecErrors = dtb__226 } -> ((v_instStoreFamily dtb__211) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 417 "Vuna/Compiler/Elab/Types.vuna"
let rec v_bucketCount = (fun (mc0 : (string, t_DtInst B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__227, dtb__228) -> ((B_dData_dList.v_length (B_dData_dPair.v_secondOf dtb__227)) + (v_bucketCount dtb__228))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 429 "Vuna/Compiler/Elab/Types.vuna"
let rec v_instNamesEq = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__231, dtb__232) -> (if (dtb__229 = dtb__231) then ((v_instNamesEq dtb__230) dtb__232) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__233, dtb__234) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 435 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddGoal = (fun (mc0 : t_Ec) (mc1 : t_DtGoal) -> (match mc0 with
  | { f_Ec_ecNext = dtb__235; f_Ec_ecSols = dtb__236; f_Ec_ecDefsRev = dtb__237; f_Ec_ecDatas = dtb__238; f_Ec_ecDepthOfMeta = dtb__239; f_Ec_ecGoals = dtb__240; f_Ec_ecInsts = dtb__241; f_Ec_ecClasses = dtb__242; f_Ec_ecConstraints = dtb__243; f_Ec_ecDefTbl = dtb__244; f_Ec_ecGlobalsTbl = dtb__245; f_Ec_ecSolTbl = dtb__246; f_Ec_ecDepthTbl = dtb__247; f_Ec_ecGlobalsComplete = dtb__248; f_Ec_ecClausesTbl = dtb__249; f_Ec_ecCtorTbl = dtb__250; f_Ec_ecHasLinear = dtb__251; f_Ec_ecMetaSpans = dtb__252; f_Ec_ecUseSpans = dtb__253; f_Ec_ecWarnings = dtb__254; f_Ec_ecCounters = dtb__255; f_Ec_ecErrors = dtb__256 } -> { f_Ec_ecNext = dtb__235; f_Ec_ecSols = dtb__236; f_Ec_ecDefsRev = dtb__237; f_Ec_ecDatas = dtb__238; f_Ec_ecDepthOfMeta = dtb__239; f_Ec_ecGoals = ((B_dData_dList.v_append dtb__240) (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil))); f_Ec_ecInsts = dtb__241; f_Ec_ecClasses = dtb__242; f_Ec_ecConstraints = dtb__243; f_Ec_ecDefTbl = dtb__244; f_Ec_ecGlobalsTbl = dtb__245; f_Ec_ecSolTbl = dtb__246; f_Ec_ecDepthTbl = dtb__247; f_Ec_ecGlobalsComplete = dtb__248; f_Ec_ecClausesTbl = dtb__249; f_Ec_ecCtorTbl = dtb__250; f_Ec_ecHasLinear = dtb__251; f_Ec_ecMetaSpans = dtb__252; f_Ec_ecUseSpans = dtb__253; f_Ec_ecWarnings = dtb__254; f_Ec_ecCounters = dtb__255; f_Ec_ecErrors = dtb__256 }
  | _ -> failwith "DT: impossible branch"
))

# 464 "Vuna/Compiler/Elab/Types.vuna"
let rec v_hasInstKey = (fun (mc0 : string) (mc1 : t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__257, dtb__258) -> (if ((dtb__257).f_DtInst_dtInstKey = mc0) then true else ((v_hasInstKey mc0) dtb__258))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vuna/Compiler/Elab/Types.vuna"
let rec v_hasInstSym = (fun (mc0 : string) (mc1 : t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__259, dtb__260) -> (if ((dtb__259).f_DtInst_dtInstSym = mc0) then true else ((v_hasInstSym mc0) dtb__260))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 473 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInstRaw = (fun (mc0 : t_Ec) (mc1 : t_DtInst) -> (match mc0 with
  | { f_Ec_ecNext = dtb__261; f_Ec_ecSols = dtb__262; f_Ec_ecDefsRev = dtb__263; f_Ec_ecDatas = dtb__264; f_Ec_ecDepthOfMeta = dtb__265; f_Ec_ecGoals = dtb__266; f_Ec_ecInsts = dtb__267; f_Ec_ecClasses = dtb__268; f_Ec_ecConstraints = dtb__269; f_Ec_ecDefTbl = dtb__270; f_Ec_ecGlobalsTbl = dtb__271; f_Ec_ecSolTbl = dtb__272; f_Ec_ecDepthTbl = dtb__273; f_Ec_ecGlobalsComplete = dtb__274; f_Ec_ecClausesTbl = dtb__275; f_Ec_ecCtorTbl = dtb__276; f_Ec_ecHasLinear = dtb__277; f_Ec_ecMetaSpans = dtb__278; f_Ec_ecUseSpans = dtb__279; f_Ec_ecWarnings = dtb__280; f_Ec_ecCounters = dtb__281; f_Ec_ecErrors = dtb__282 } -> { f_Ec_ecNext = dtb__261; f_Ec_ecSols = dtb__262; f_Ec_ecDefsRev = dtb__263; f_Ec_ecDatas = dtb__264; f_Ec_ecDepthOfMeta = dtb__265; f_Ec_ecGoals = dtb__266; f_Ec_ecInsts = ((v_instStorePush dtb__267) mc1); f_Ec_ecClasses = dtb__268; f_Ec_ecConstraints = dtb__269; f_Ec_ecDefTbl = dtb__270; f_Ec_ecGlobalsTbl = dtb__271; f_Ec_ecSolTbl = dtb__272; f_Ec_ecDepthTbl = dtb__273; f_Ec_ecGlobalsComplete = dtb__274; f_Ec_ecClausesTbl = dtb__275; f_Ec_ecCtorTbl = dtb__276; f_Ec_ecHasLinear = dtb__277; f_Ec_ecMetaSpans = dtb__278; f_Ec_ecUseSpans = dtb__279; f_Ec_ecWarnings = dtb__280; f_Ec_ecCounters = dtb__281; f_Ec_ecErrors = dtb__282 }
  | _ -> failwith "DT: impossible branch"
))

# 461 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInst = (fun (ec : t_Ec) (i : t_DtInst) -> (if ((v_hasInstKey (i).f_DtInst_dtInstKey) (v_ecInstList ec)) then ec else ((v_ecAddInstRaw ec) i)))

# 499 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddClass = (fun (mc0 : t_Ec) (mc1 : t_DtClass) -> (match mc0 with
  | { f_Ec_ecNext = dtb__283; f_Ec_ecSols = dtb__284; f_Ec_ecDefsRev = dtb__285; f_Ec_ecDatas = dtb__286; f_Ec_ecDepthOfMeta = dtb__287; f_Ec_ecGoals = dtb__288; f_Ec_ecInsts = dtb__289; f_Ec_ecClasses = dtb__290; f_Ec_ecConstraints = dtb__291; f_Ec_ecDefTbl = dtb__292; f_Ec_ecGlobalsTbl = dtb__293; f_Ec_ecSolTbl = dtb__294; f_Ec_ecDepthTbl = dtb__295; f_Ec_ecGlobalsComplete = dtb__296; f_Ec_ecClausesTbl = dtb__297; f_Ec_ecCtorTbl = dtb__298; f_Ec_ecHasLinear = dtb__299; f_Ec_ecMetaSpans = dtb__300; f_Ec_ecUseSpans = dtb__301; f_Ec_ecWarnings = dtb__302; f_Ec_ecCounters = dtb__303; f_Ec_ecErrors = dtb__304 } -> { f_Ec_ecNext = dtb__283; f_Ec_ecSols = dtb__284; f_Ec_ecDefsRev = dtb__285; f_Ec_ecDatas = dtb__286; f_Ec_ecDepthOfMeta = dtb__287; f_Ec_ecGoals = dtb__288; f_Ec_ecInsts = dtb__289; f_Ec_ecClasses = ((B_dData_dList.v_append dtb__290) (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil))); f_Ec_ecConstraints = dtb__291; f_Ec_ecDefTbl = dtb__292; f_Ec_ecGlobalsTbl = dtb__293; f_Ec_ecSolTbl = dtb__294; f_Ec_ecDepthTbl = dtb__295; f_Ec_ecGlobalsComplete = dtb__296; f_Ec_ecClausesTbl = dtb__297; f_Ec_ecCtorTbl = dtb__298; f_Ec_ecHasLinear = dtb__299; f_Ec_ecMetaSpans = dtb__300; f_Ec_ecUseSpans = dtb__301; f_Ec_ecWarnings = dtb__302; f_Ec_ecCounters = dtb__303; f_Ec_ecErrors = dtb__304 }
  | _ -> failwith "DT: impossible branch"
))

# 528 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutConstraints = (fun (mc0 : t_Ec) (mc1 : t_ConstraintStore) -> (match mc0 with
  | { f_Ec_ecNext = dtb__305; f_Ec_ecSols = dtb__306; f_Ec_ecDefsRev = dtb__307; f_Ec_ecDatas = dtb__308; f_Ec_ecDepthOfMeta = dtb__309; f_Ec_ecGoals = dtb__310; f_Ec_ecInsts = dtb__311; f_Ec_ecClasses = dtb__312; f_Ec_ecConstraints = dtb__313; f_Ec_ecDefTbl = dtb__314; f_Ec_ecGlobalsTbl = dtb__315; f_Ec_ecSolTbl = dtb__316; f_Ec_ecDepthTbl = dtb__317; f_Ec_ecGlobalsComplete = dtb__318; f_Ec_ecClausesTbl = dtb__319; f_Ec_ecCtorTbl = dtb__320; f_Ec_ecHasLinear = dtb__321; f_Ec_ecMetaSpans = dtb__322; f_Ec_ecUseSpans = dtb__323; f_Ec_ecWarnings = dtb__324; f_Ec_ecCounters = dtb__325; f_Ec_ecErrors = dtb__326 } -> { f_Ec_ecNext = dtb__305; f_Ec_ecSols = dtb__306; f_Ec_ecDefsRev = dtb__307; f_Ec_ecDatas = dtb__308; f_Ec_ecDepthOfMeta = dtb__309; f_Ec_ecGoals = dtb__310; f_Ec_ecInsts = dtb__311; f_Ec_ecClasses = dtb__312; f_Ec_ecConstraints = mc1; f_Ec_ecDefTbl = dtb__314; f_Ec_ecGlobalsTbl = dtb__315; f_Ec_ecSolTbl = dtb__316; f_Ec_ecDepthTbl = dtb__317; f_Ec_ecGlobalsComplete = dtb__318; f_Ec_ecClausesTbl = dtb__319; f_Ec_ecCtorTbl = dtb__320; f_Ec_ecHasLinear = dtb__321; f_Ec_ecMetaSpans = dtb__322; f_Ec_ecUseSpans = dtb__323; f_Ec_ecWarnings = dtb__324; f_Ec_ecCounters = dtb__325; f_Ec_ecErrors = dtb__326 }
  | _ -> failwith "DT: impossible branch"
))

# 625 "Vuna/Compiler/Elab/Types.vuna"
let v_ecEmpty = { f_Ec_ecNext = 0; f_Ec_ecSols = B_dData_dList.C_List_Nil; f_Ec_ecDefsRev = B_dData_dList.C_List_Nil; f_Ec_ecDatas = B_dData_dList.C_List_Nil; f_Ec_ecDepthOfMeta = B_dData_dList.C_List_Nil; f_Ec_ecGoals = B_dData_dList.C_List_Nil; f_Ec_ecInsts = v_instStoreEmpty; f_Ec_ecClasses = B_dData_dList.C_List_Nil; f_Ec_ecConstraints = v_csEmpty; f_Ec_ecDefTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil); f_Ec_ecGlobalsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil); f_Ec_ecSolTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil); f_Ec_ecDepthTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil); f_Ec_ecGlobalsComplete = false; f_Ec_ecClausesTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil); f_Ec_ecCtorTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil); f_Ec_ecHasLinear = false; f_Ec_ecMetaSpans = B_dData_dList.C_List_Nil; f_Ec_ecUseSpans = B_dData_dList.C_List_Nil; f_Ec_ecWarnings = B_dData_dList.C_List_Nil; f_Ec_ecCounters = B_dData_dList.C_List_Nil; f_Ec_ecErrors = B_dData_dList.C_List_Nil }

# 679 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutSolsRaw = (fun (mc0 : t_Ec) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | { f_Ec_ecNext = dtb__327; f_Ec_ecSols = dtb__328; f_Ec_ecDefsRev = dtb__329; f_Ec_ecDatas = dtb__330; f_Ec_ecDepthOfMeta = dtb__331; f_Ec_ecGoals = dtb__332; f_Ec_ecInsts = dtb__333; f_Ec_ecClasses = dtb__334; f_Ec_ecConstraints = dtb__335; f_Ec_ecDefTbl = dtb__336; f_Ec_ecGlobalsTbl = dtb__337; f_Ec_ecSolTbl = dtb__338; f_Ec_ecDepthTbl = dtb__339; f_Ec_ecGlobalsComplete = dtb__340; f_Ec_ecClausesTbl = dtb__341; f_Ec_ecCtorTbl = dtb__342; f_Ec_ecHasLinear = dtb__343; f_Ec_ecMetaSpans = dtb__344; f_Ec_ecUseSpans = dtb__345; f_Ec_ecWarnings = dtb__346; f_Ec_ecCounters = dtb__347; f_Ec_ecErrors = dtb__348 } -> { f_Ec_ecNext = dtb__327; f_Ec_ecSols = mc1; f_Ec_ecDefsRev = dtb__329; f_Ec_ecDatas = dtb__330; f_Ec_ecDepthOfMeta = dtb__331; f_Ec_ecGoals = dtb__332; f_Ec_ecInsts = dtb__333; f_Ec_ecClasses = dtb__334; f_Ec_ecConstraints = dtb__335; f_Ec_ecDefTbl = dtb__336; f_Ec_ecGlobalsTbl = dtb__337; f_Ec_ecSolTbl = mc2; f_Ec_ecDepthTbl = dtb__339; f_Ec_ecGlobalsComplete = dtb__340; f_Ec_ecClausesTbl = dtb__341; f_Ec_ecCtorTbl = dtb__342; f_Ec_ecHasLinear = dtb__343; f_Ec_ecMetaSpans = dtb__344; f_Ec_ecUseSpans = dtb__345; f_Ec_ecWarnings = dtb__346; f_Ec_ecCounters = dtb__347; f_Ec_ecErrors = dtb__348 }
  | _ -> failwith "DT: impossible branch"
))

# 736 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_prefixUntilId = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__349, dtb__350) -> (match dtb__349 with
  | { B_dData_dPair.f_Pair_first = dtb__351; B_dData_dPair.f_Pair_second = dtb__352 } -> (if (dtb__351 = mc0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__351; B_dData_dPair.f_Pair_second = dtb__352 }, ((v_prefixUntilId mc0) dtb__350))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 732 "Vuna/Compiler/Elab/Types.vuna"
let v_solsDelta = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__353, dtb__354) -> (match dtb__353 with
  | { B_dData_dPair.f_Pair_first = dtb__355; B_dData_dPair.f_Pair_second = dtb__356 } -> ((v_prefixUntilId dtb__355) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 781 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRemoveDefTbl = (fun (mc0 : string) (mc1 : t_Ec) -> (match mc1 with
  | { f_Ec_ecNext = dtb__357; f_Ec_ecSols = dtb__358; f_Ec_ecDefsRev = dtb__359; f_Ec_ecDatas = dtb__360; f_Ec_ecDepthOfMeta = dtb__361; f_Ec_ecGoals = dtb__362; f_Ec_ecInsts = dtb__363; f_Ec_ecClasses = dtb__364; f_Ec_ecConstraints = dtb__365; f_Ec_ecDefTbl = dtb__366; f_Ec_ecGlobalsTbl = dtb__367; f_Ec_ecSolTbl = dtb__368; f_Ec_ecDepthTbl = dtb__369; f_Ec_ecGlobalsComplete = dtb__370; f_Ec_ecClausesTbl = dtb__371; f_Ec_ecCtorTbl = dtb__372; f_Ec_ecHasLinear = dtb__373; f_Ec_ecMetaSpans = dtb__374; f_Ec_ecUseSpans = dtb__375; f_Ec_ecWarnings = dtb__376; f_Ec_ecCounters = dtb__377; f_Ec_ecErrors = dtb__378 } -> { f_Ec_ecNext = dtb__357; f_Ec_ecSols = dtb__358; f_Ec_ecDefsRev = dtb__359; f_Ec_ecDatas = dtb__360; f_Ec_ecDepthOfMeta = dtb__361; f_Ec_ecGoals = dtb__362; f_Ec_ecInsts = dtb__363; f_Ec_ecClasses = dtb__364; f_Ec_ecConstraints = dtb__365; f_Ec_ecDefTbl = ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) mc0) dtb__366); f_Ec_ecGlobalsTbl = dtb__367; f_Ec_ecSolTbl = dtb__368; f_Ec_ecDepthTbl = dtb__369; f_Ec_ecGlobalsComplete = dtb__370; f_Ec_ecClausesTbl = dtb__371; f_Ec_ecCtorTbl = dtb__372; f_Ec_ecHasLinear = dtb__373; f_Ec_ecMetaSpans = dtb__374; f_Ec_ecUseSpans = dtb__375; f_Ec_ecWarnings = dtb__376; f_Ec_ecCounters = dtb__377; f_Ec_ecErrors = dtb__378 }
  | _ -> failwith "DT: impossible branch"
))

# 852 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutMetaSpans = (fun (mc0 : t_Ec) (mc1 : (int, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | { f_Ec_ecNext = dtb__379; f_Ec_ecSols = dtb__380; f_Ec_ecDefsRev = dtb__381; f_Ec_ecDatas = dtb__382; f_Ec_ecDepthOfMeta = dtb__383; f_Ec_ecGoals = dtb__384; f_Ec_ecInsts = dtb__385; f_Ec_ecClasses = dtb__386; f_Ec_ecConstraints = dtb__387; f_Ec_ecDefTbl = dtb__388; f_Ec_ecGlobalsTbl = dtb__389; f_Ec_ecSolTbl = dtb__390; f_Ec_ecDepthTbl = dtb__391; f_Ec_ecGlobalsComplete = dtb__392; f_Ec_ecClausesTbl = dtb__393; f_Ec_ecCtorTbl = dtb__394; f_Ec_ecHasLinear = dtb__395; f_Ec_ecMetaSpans = dtb__396; f_Ec_ecUseSpans = dtb__397; f_Ec_ecWarnings = dtb__398; f_Ec_ecCounters = dtb__399; f_Ec_ecErrors = dtb__400 } -> { f_Ec_ecNext = dtb__379; f_Ec_ecSols = dtb__380; f_Ec_ecDefsRev = dtb__381; f_Ec_ecDatas = dtb__382; f_Ec_ecDepthOfMeta = dtb__383; f_Ec_ecGoals = dtb__384; f_Ec_ecInsts = dtb__385; f_Ec_ecClasses = dtb__386; f_Ec_ecConstraints = dtb__387; f_Ec_ecDefTbl = dtb__388; f_Ec_ecGlobalsTbl = dtb__389; f_Ec_ecSolTbl = dtb__390; f_Ec_ecDepthTbl = dtb__391; f_Ec_ecGlobalsComplete = dtb__392; f_Ec_ecClausesTbl = dtb__393; f_Ec_ecCtorTbl = dtb__394; f_Ec_ecHasLinear = dtb__395; f_Ec_ecMetaSpans = mc1; f_Ec_ecUseSpans = dtb__397; f_Ec_ecWarnings = dtb__398; f_Ec_ecCounters = dtb__399; f_Ec_ecErrors = dtb__400 }
  | _ -> failwith "DT: impossible branch"
))

# 879 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutUseSpans = (fun (mc0 : t_Ec) (mc1 : (string, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | { f_Ec_ecNext = dtb__401; f_Ec_ecSols = dtb__402; f_Ec_ecDefsRev = dtb__403; f_Ec_ecDatas = dtb__404; f_Ec_ecDepthOfMeta = dtb__405; f_Ec_ecGoals = dtb__406; f_Ec_ecInsts = dtb__407; f_Ec_ecClasses = dtb__408; f_Ec_ecConstraints = dtb__409; f_Ec_ecDefTbl = dtb__410; f_Ec_ecGlobalsTbl = dtb__411; f_Ec_ecSolTbl = dtb__412; f_Ec_ecDepthTbl = dtb__413; f_Ec_ecGlobalsComplete = dtb__414; f_Ec_ecClausesTbl = dtb__415; f_Ec_ecCtorTbl = dtb__416; f_Ec_ecHasLinear = dtb__417; f_Ec_ecMetaSpans = dtb__418; f_Ec_ecUseSpans = dtb__419; f_Ec_ecWarnings = dtb__420; f_Ec_ecCounters = dtb__421; f_Ec_ecErrors = dtb__422 } -> { f_Ec_ecNext = dtb__401; f_Ec_ecSols = dtb__402; f_Ec_ecDefsRev = dtb__403; f_Ec_ecDatas = dtb__404; f_Ec_ecDepthOfMeta = dtb__405; f_Ec_ecGoals = dtb__406; f_Ec_ecInsts = dtb__407; f_Ec_ecClasses = dtb__408; f_Ec_ecConstraints = dtb__409; f_Ec_ecDefTbl = dtb__410; f_Ec_ecGlobalsTbl = dtb__411; f_Ec_ecSolTbl = dtb__412; f_Ec_ecDepthTbl = dtb__413; f_Ec_ecGlobalsComplete = dtb__414; f_Ec_ecClausesTbl = dtb__415; f_Ec_ecCtorTbl = dtb__416; f_Ec_ecHasLinear = dtb__417; f_Ec_ecMetaSpans = dtb__418; f_Ec_ecUseSpans = mc1; f_Ec_ecWarnings = dtb__420; f_Ec_ecCounters = dtb__421; f_Ec_ecErrors = dtb__422 }
  | _ -> failwith "DT: impossible branch"
))

# 908 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutWarnings = (fun (mc0 : t_Ec) (mc1 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match mc0 with
  | { f_Ec_ecNext = dtb__423; f_Ec_ecSols = dtb__424; f_Ec_ecDefsRev = dtb__425; f_Ec_ecDatas = dtb__426; f_Ec_ecDepthOfMeta = dtb__427; f_Ec_ecGoals = dtb__428; f_Ec_ecInsts = dtb__429; f_Ec_ecClasses = dtb__430; f_Ec_ecConstraints = dtb__431; f_Ec_ecDefTbl = dtb__432; f_Ec_ecGlobalsTbl = dtb__433; f_Ec_ecSolTbl = dtb__434; f_Ec_ecDepthTbl = dtb__435; f_Ec_ecGlobalsComplete = dtb__436; f_Ec_ecClausesTbl = dtb__437; f_Ec_ecCtorTbl = dtb__438; f_Ec_ecHasLinear = dtb__439; f_Ec_ecMetaSpans = dtb__440; f_Ec_ecUseSpans = dtb__441; f_Ec_ecWarnings = dtb__442; f_Ec_ecCounters = dtb__443; f_Ec_ecErrors = dtb__444 } -> { f_Ec_ecNext = dtb__423; f_Ec_ecSols = dtb__424; f_Ec_ecDefsRev = dtb__425; f_Ec_ecDatas = dtb__426; f_Ec_ecDepthOfMeta = dtb__427; f_Ec_ecGoals = dtb__428; f_Ec_ecInsts = dtb__429; f_Ec_ecClasses = dtb__430; f_Ec_ecConstraints = dtb__431; f_Ec_ecDefTbl = dtb__432; f_Ec_ecGlobalsTbl = dtb__433; f_Ec_ecSolTbl = dtb__434; f_Ec_ecDepthTbl = dtb__435; f_Ec_ecGlobalsComplete = dtb__436; f_Ec_ecClausesTbl = dtb__437; f_Ec_ecCtorTbl = dtb__438; f_Ec_ecHasLinear = dtb__439; f_Ec_ecMetaSpans = dtb__440; f_Ec_ecUseSpans = dtb__441; f_Ec_ecWarnings = mc1; f_Ec_ecCounters = dtb__443; f_Ec_ecErrors = dtb__444 }
  | _ -> failwith "DT: impossible branch"
))

# 939 "Vuna/Compiler/Elab/Types.vuna"
let v_ecBump = (fun (mc0 : t_Ec) (mc1 : string) -> (match mc0 with
  | { f_Ec_ecNext = dtb__445; f_Ec_ecSols = dtb__446; f_Ec_ecDefsRev = dtb__447; f_Ec_ecDatas = dtb__448; f_Ec_ecDepthOfMeta = dtb__449; f_Ec_ecGoals = dtb__450; f_Ec_ecInsts = dtb__451; f_Ec_ecClasses = dtb__452; f_Ec_ecConstraints = dtb__453; f_Ec_ecDefTbl = dtb__454; f_Ec_ecGlobalsTbl = dtb__455; f_Ec_ecSolTbl = dtb__456; f_Ec_ecDepthTbl = dtb__457; f_Ec_ecGlobalsComplete = dtb__458; f_Ec_ecClausesTbl = dtb__459; f_Ec_ecCtorTbl = dtb__460; f_Ec_ecHasLinear = dtb__461; f_Ec_ecMetaSpans = dtb__462; f_Ec_ecUseSpans = dtb__463; f_Ec_ecWarnings = dtb__464; f_Ec_ecCounters = dtb__465; f_Ec_ecErrors = dtb__466 } -> { f_Ec_ecNext = dtb__445; f_Ec_ecSols = dtb__446; f_Ec_ecDefsRev = dtb__447; f_Ec_ecDatas = dtb__448; f_Ec_ecDepthOfMeta = dtb__449; f_Ec_ecGoals = dtb__450; f_Ec_ecInsts = dtb__451; f_Ec_ecClasses = dtb__452; f_Ec_ecConstraints = dtb__453; f_Ec_ecDefTbl = dtb__454; f_Ec_ecGlobalsTbl = dtb__455; f_Ec_ecSolTbl = dtb__456; f_Ec_ecDepthTbl = dtb__457; f_Ec_ecGlobalsComplete = dtb__458; f_Ec_ecClausesTbl = dtb__459; f_Ec_ecCtorTbl = dtb__460; f_Ec_ecHasLinear = dtb__461; f_Ec_ecMetaSpans = dtb__462; f_Ec_ecUseSpans = dtb__463; f_Ec_ecWarnings = dtb__464; f_Ec_ecCounters = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__465)); f_Ec_ecErrors = dtb__466 }
  | _ -> failwith "DT: impossible branch"
))

# 966 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddError = (fun (mc0 : t_Ec) (mc1 : Base_dDiag.t_Diagnostic) -> (match mc0 with
  | { f_Ec_ecNext = dtb__467; f_Ec_ecSols = dtb__468; f_Ec_ecDefsRev = dtb__469; f_Ec_ecDatas = dtb__470; f_Ec_ecDepthOfMeta = dtb__471; f_Ec_ecGoals = dtb__472; f_Ec_ecInsts = dtb__473; f_Ec_ecClasses = dtb__474; f_Ec_ecConstraints = dtb__475; f_Ec_ecDefTbl = dtb__476; f_Ec_ecGlobalsTbl = dtb__477; f_Ec_ecSolTbl = dtb__478; f_Ec_ecDepthTbl = dtb__479; f_Ec_ecGlobalsComplete = dtb__480; f_Ec_ecClausesTbl = dtb__481; f_Ec_ecCtorTbl = dtb__482; f_Ec_ecHasLinear = dtb__483; f_Ec_ecMetaSpans = dtb__484; f_Ec_ecUseSpans = dtb__485; f_Ec_ecWarnings = dtb__486; f_Ec_ecCounters = dtb__487; f_Ec_ecErrors = dtb__488 } -> { f_Ec_ecNext = dtb__467; f_Ec_ecSols = dtb__468; f_Ec_ecDefsRev = dtb__469; f_Ec_ecDatas = dtb__470; f_Ec_ecDepthOfMeta = dtb__471; f_Ec_ecGoals = dtb__472; f_Ec_ecInsts = dtb__473; f_Ec_ecClasses = dtb__474; f_Ec_ecConstraints = dtb__475; f_Ec_ecDefTbl = dtb__476; f_Ec_ecGlobalsTbl = dtb__477; f_Ec_ecSolTbl = dtb__478; f_Ec_ecDepthTbl = dtb__479; f_Ec_ecGlobalsComplete = dtb__480; f_Ec_ecClausesTbl = dtb__481; f_Ec_ecCtorTbl = dtb__482; f_Ec_ecHasLinear = dtb__483; f_Ec_ecMetaSpans = dtb__484; f_Ec_ecUseSpans = dtb__485; f_Ec_ecWarnings = dtb__486; f_Ec_ecCounters = dtb__487; f_Ec_ecErrors = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__488)) }
  | _ -> failwith "DT: impossible branch"
))

# 1016 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepth = (fun (ctx : t_Ctx) -> (ctx).f_Ctx_ctxDepthF)

# 1019 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBind = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__489; f_Ctx_ctxEnvF = dtb__490; f_Ctx_ctxRefVals = dtb__491; f_Ctx_ctxDepthF = dtb__492; f_Ctx_ctxEnvRF = dtb__493 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__492, B_dData_dList.C_List_Nil)))) in { f_Ctx_ctxItems = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }, dtb__489)); f_Ctx_ctxEnvF = (B_dData_dList.C_List__x58__x58_ (v, dtb__490)); f_Ctx_ctxRefVals = dtb__491; f_Ctx_ctxDepthF = (dtb__492 + 1); f_Ctx_ctxEnvRF = (B_dData_dList.C_List__x58__x58_ (v, dtb__493)) })
  | _ -> failwith "DT: impossible branch"
))

# 1026 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBindValue = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__494; f_Ctx_ctxEnvF = dtb__495; f_Ctx_ctxRefVals = dtb__496; f_Ctx_ctxDepthF = dtb__497; f_Ctx_ctxEnvRF = dtb__498 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__497, B_dData_dList.C_List_Nil)))) in { f_Ctx_ctxItems = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = ((Core_dEval.v_quote dtb__497) mc1) }, dtb__494)); f_Ctx_ctxEnvF = (B_dData_dList.C_List__x58__x58_ (v, dtb__495)); f_Ctx_ctxRefVals = dtb__496; f_Ctx_ctxDepthF = (dtb__497 + 1); f_Ctx_ctxEnvRF = (B_dData_dList.C_List__x58__x58_ (v, dtb__498)) })
  | _ -> failwith "DT: impossible branch"
))

# 1039 "Vuna/Compiler/Elab/Types.vuna"
let rec v_ctxLookupAt = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__499, dtb__500) -> (match dtb__499 with
  | { B_dData_dPair.f_Pair_first = dtb__501; B_dData_dPair.f_Pair_second = dtb__502 } -> (if (dtb__501 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = dtb__502 })) else (((v_ctxLookupAt mc0) dtb__500) (mc2 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1044 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxLookup = (fun (name : string) (ctx : t_Ctx) -> (((v_ctxLookupAt name) (ctx).f_Ctx_ctxItems) 0))

# 1053 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_ctxEnvAt = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__503, dtb__504) -> (match dtb__503 with
  | { B_dData_dPair.f_Pair_first = dtb__505; B_dData_dPair.f_Pair_second = dtb__506 } -> (B_dData_dList.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__505, ((mc2 - mc1) - 1), B_dData_dList.C_List_Nil)))), (((v_ctxEnvAt dtb__504) (mc1 + 1)) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1060 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnv = (fun (mc0 : t_Ctx) -> (match mc0 with
  | { f_Ctx_ctxItems = dtb__507; f_Ctx_ctxEnvF = dtb__508; f_Ctx_ctxRefVals = dtb__509; f_Ctx_ctxDepthF = dtb__510; f_Ctx_ctxEnvRF = dtb__511 } -> dtb__508
  | _ -> failwith "DT: impossible branch"
))

# 1064 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvRefined = (fun (ctx : t_Ctx) -> (ctx).f_Ctx_ctxEnvRF)

# 1123 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineLookup = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__512, dtb__513) -> (match dtb__512 with
  | { B_dData_dPair.f_Pair_first = dtb__514; B_dData_dPair.f_Pair_second = dtb__515 } -> (if (dtb__514 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__515)) else ((v_refineLookup mc0) dtb__513))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1070 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineValue = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> (if (mc1 <= 0) then mc2 else (let nd_uscrut3 = mc2 in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__516) -> mc2
  | Core_dTerm.C_Value_VIf (dtb__517, dtb__518, dtb__519) -> (Core_dTerm.C_Value_VIf ((((v_refineValue mc0) (mc1 - 1)) dtb__517), (((v_refineValue mc0) (mc1 - 1)) dtb__518), (((v_refineValue mc0) (mc1 - 1)) dtb__519)))
  | Core_dTerm.C_Value_VBool (dtb__520) -> mc2
  | Core_dTerm.C_Value_VStr (dtb__521) -> mc2
  | Core_dTerm.C_Value_VInt (dtb__522) -> mc2
  | Core_dTerm.C_Value_VProj (dtb__523, dtb__524, dtb__525, dtb__526, dtb__527) -> (((((((v_refineProj mc0) (mc1 - 1)) (((v_refineValue mc0) (mc1 - 1)) dtb__523)) dtb__524) dtb__525) dtb__526) dtb__527)
  | Core_dTerm.C_Value_VCase (dtb__528, dtb__529) -> (Core_dTerm.C_Value_VCase ((((v_refineValue mc0) (mc1 - 1)) dtb__528), ((B_dData_dList.v_map ((v_refineAlt mc0) (mc1 - 1))) dtb__529)))
  | Core_dTerm.C_Value_VCon (dtb__530, dtb__531) -> (Core_dTerm.C_Value_VCon (dtb__530, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__531)))
  | Core_dTerm.C_Value_VApp (dtb__532, dtb__533) -> (Core_dTerm.C_Value_VApp ((((v_refineValue mc0) (mc1 - 1)) dtb__532), (((v_refineValue mc0) (mc1 - 1)) dtb__533)))
  | Core_dTerm.C_Value_VMeta (dtb__534, dtb__535) -> (Core_dTerm.C_Value_VMeta (dtb__534, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__535)))
  | Core_dTerm.C_Value_VNeutral (dtb__536) -> (match dtb__536 with
  | Core_dTerm.C_Neutral_NVar (dtb__537, dtb__538, dtb__539) -> (let sp2 = ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__539) in (match ((v_refineLookup dtb__538) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__540) -> ((Core_dEval.v_applySpine (((v_refineValue mc0) (mc1 - 1)) dtb__540)) sp2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__537, dtb__538, sp2))))
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Neutral_NGlobal (dtb__541, dtb__542) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__541, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__542)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VLam (dtb__543, dtb__544, dtb__545) -> mc2
  | Core_dTerm.C_Value_VPi (dtb__546, dtb__547, dtb__548, dtb__549, dtb__550) -> mc2
  | Core_dTerm.C_Value_VType (dtb__551) -> mc2
  | _ -> failwith "DT: impossible branch"
)))
))
# 1109 "Vuna/Compiler/Elab/Types.vuna"
and v_refineAlt = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_VCaseAlt) -> (match mc2 with
  | { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__552; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__553; Core_dTerm.f_VCaseAlt_vCaseAltClosure = dtb__554 } -> (match dtb__554 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__555; Core_dTerm.f_Closure_closureBody = dtb__556 } -> { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__552; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__553; Core_dTerm.f_VCaseAlt_vCaseAltClosure = { Core_dTerm.f_Closure_closureEnv = ((B_dData_dList.v_map ((v_refineValue mc0) mc1)) dtb__555); Core_dTerm.f_Closure_closureBody = dtb__556 } }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 1116 "Vuna/Compiler/Elab/Types.vuna"
and v_refineProj = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : string) (mc4 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : int) (mc6 : int) -> (match mc2 with
  | Core_dTerm.C_Value_VCon (dtb__557, dtb__558) -> (match ((Core_dEval.v_argAt mc5) dtb__558) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__559) -> (((v_refineValue mc0) mc1) dtb__559)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj ((Core_dTerm.C_Value_VCon (dtb__557, dtb__558)), mc3, mc4, mc5, mc6))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (mc2, mc3, mc4, mc5, mc6))
))

# 1048 "Vuna/Compiler/Elab/Types.vuna"
let v_refinedEnv = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> ((B_dData_dList.v_map ((v_refineValue mc0) Core_dTerm.v_defaultFuel)) mc1)
))

# 1033 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefine = (fun (mc0 : t_Ctx) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | { f_Ctx_ctxItems = dtb__560; f_Ctx_ctxEnvF = dtb__561; f_Ctx_ctxRefVals = dtb__562; f_Ctx_ctxDepthF = dtb__563; f_Ctx_ctxEnvRF = dtb__564 } -> (let refs2 = ((B_dData_dList.v_append dtb__562) mc1) in { f_Ctx_ctxItems = dtb__560; f_Ctx_ctxEnvF = dtb__561; f_Ctx_ctxRefVals = refs2; f_Ctx_ctxDepthF = dtb__563; f_Ctx_ctxEnvRF = ((v_refinedEnv refs2) dtb__561) })
  | _ -> failwith "DT: impossible branch"
))

# 1128 "Vuna/Compiler/Elab/Types.vuna"
let v_evalCtx = (fun (ctx : t_Ctx) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval (v_ctxEnvRefined ctx)) ty))

# 1133 "Vuna/Compiler/Elab/Types.vuna"
let v_varTypeValue = (fun (ctx : t_Ctx) (idx : int) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval (v_ctxEnvRefined ctx)) (((Core_dTerm.v_shift 0) (idx + 1)) ty)))

# 1136 "Vuna/Compiler/Elab/Types.vuna"
let v_emptyCtx = { f_Ctx_ctxItems = B_dData_dList.C_List_Nil; f_Ctx_ctxEnvF = B_dData_dList.C_List_Nil; f_Ctx_ctxRefVals = B_dData_dList.C_List_Nil; f_Ctx_ctxDepthF = 0; f_Ctx_ctxEnvRF = B_dData_dList.C_List_Nil }

# 1142 "Vuna/Compiler/Elab/Types.vuna"
let v_errAt = (fun (sp : Base_dSource.t_Span) (msg : string) -> ((Base_dDiag.v_rawAt sp) msg))

# 1146 "Vuna/Compiler/Elab/Types.vuna"
let v_newMeta = (fun (mc0 : t_Ctx) (mc1 : t_Ec) -> (match mc1 with
  | { f_Ec_ecNext = dtb__565; f_Ec_ecSols = dtb__566; f_Ec_ecDefsRev = dtb__567; f_Ec_ecDatas = dtb__568; f_Ec_ecDepthOfMeta = dtb__569; f_Ec_ecGoals = dtb__570; f_Ec_ecInsts = dtb__571; f_Ec_ecClasses = dtb__572; f_Ec_ecConstraints = dtb__573; f_Ec_ecDefTbl = dtb__574; f_Ec_ecGlobalsTbl = dtb__575; f_Ec_ecSolTbl = dtb__576; f_Ec_ecDepthTbl = dtb__577; f_Ec_ecGlobalsComplete = dtb__578; f_Ec_ecClausesTbl = dtb__579; f_Ec_ecCtorTbl = dtb__580; f_Ec_ecHasLinear = dtb__581; f_Ec_ecMetaSpans = dtb__582; f_Ec_ecUseSpans = dtb__583; f_Ec_ecWarnings = dtb__584; f_Ec_ecCounters = dtb__585; f_Ec_ecErrors = dtb__586 } -> { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TMeta (dtb__565)); B_dData_dPair.f_Pair_second = { f_Ec_ecNext = (dtb__565 + 1); f_Ec_ecSols = dtb__566; f_Ec_ecDefsRev = dtb__567; f_Ec_ecDatas = dtb__568; f_Ec_ecDepthOfMeta = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__565; B_dData_dPair.f_Pair_second = (v_ctxDepth mc0) }, dtb__569)); f_Ec_ecGoals = dtb__570; f_Ec_ecInsts = dtb__571; f_Ec_ecClasses = dtb__572; f_Ec_ecConstraints = dtb__573; f_Ec_ecDefTbl = dtb__574; f_Ec_ecGlobalsTbl = dtb__575; f_Ec_ecSolTbl = dtb__576; f_Ec_ecDepthTbl = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) dtb__565) (v_ctxDepth mc0)) dtb__577); f_Ec_ecGlobalsComplete = dtb__578; f_Ec_ecClausesTbl = dtb__579; f_Ec_ecCtorTbl = dtb__580; f_Ec_ecHasLinear = dtb__581; f_Ec_ecMetaSpans = dtb__582; f_Ec_ecUseSpans = dtb__583; f_Ec_ecWarnings = dtb__584; f_Ec_ecCounters = dtb__585; f_Ec_ecErrors = dtb__586 } }
  | _ -> failwith "DT: impossible branch"
))

# 1194 "Vuna/Compiler/Elab/Types.vuna"
let v_solsToTbl = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) sols) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil)))

# 1197 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutDefTbl = (fun (mc0 : t_Ec) (mc1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | { f_Ec_ecNext = dtb__587; f_Ec_ecSols = dtb__588; f_Ec_ecDefsRev = dtb__589; f_Ec_ecDatas = dtb__590; f_Ec_ecDepthOfMeta = dtb__591; f_Ec_ecGoals = dtb__592; f_Ec_ecInsts = dtb__593; f_Ec_ecClasses = dtb__594; f_Ec_ecConstraints = dtb__595; f_Ec_ecDefTbl = dtb__596; f_Ec_ecGlobalsTbl = dtb__597; f_Ec_ecSolTbl = dtb__598; f_Ec_ecDepthTbl = dtb__599; f_Ec_ecGlobalsComplete = dtb__600; f_Ec_ecClausesTbl = dtb__601; f_Ec_ecCtorTbl = dtb__602; f_Ec_ecHasLinear = dtb__603; f_Ec_ecMetaSpans = dtb__604; f_Ec_ecUseSpans = dtb__605; f_Ec_ecWarnings = dtb__606; f_Ec_ecCounters = dtb__607; f_Ec_ecErrors = dtb__608 } -> { f_Ec_ecNext = dtb__587; f_Ec_ecSols = dtb__588; f_Ec_ecDefsRev = dtb__589; f_Ec_ecDatas = dtb__590; f_Ec_ecDepthOfMeta = dtb__591; f_Ec_ecGoals = dtb__592; f_Ec_ecInsts = dtb__593; f_Ec_ecClasses = dtb__594; f_Ec_ecConstraints = dtb__595; f_Ec_ecDefTbl = mc1; f_Ec_ecGlobalsTbl = dtb__597; f_Ec_ecSolTbl = dtb__598; f_Ec_ecDepthTbl = dtb__599; f_Ec_ecGlobalsComplete = dtb__600; f_Ec_ecClausesTbl = dtb__601; f_Ec_ecCtorTbl = dtb__602; f_Ec_ecHasLinear = dtb__603; f_Ec_ecMetaSpans = dtb__604; f_Ec_ecUseSpans = dtb__605; f_Ec_ecWarnings = dtb__606; f_Ec_ecCounters = dtb__607; f_Ec_ecErrors = dtb__608 }
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorName = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__609; f_DtCtor_dtCtorFamily = dtb__610; f_DtCtor_dtCtorTelescope = dtb__611; f_DtCtor_dtCtorType = dtb__612; f_DtCtor_dtCtorSpan = dtb__613 } -> dtb__609
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorFamily = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__614; f_DtCtor_dtCtorFamily = dtb__615; f_DtCtor_dtCtorTelescope = dtb__616; f_DtCtor_dtCtorType = dtb__617; f_DtCtor_dtCtorSpan = dtb__618 } -> dtb__615
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorTelescope = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__619; f_DtCtor_dtCtorFamily = dtb__620; f_DtCtor_dtCtorTelescope = dtb__621; f_DtCtor_dtCtorType = dtb__622; f_DtCtor_dtCtorSpan = dtb__623 } -> dtb__621
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorType = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__624; f_DtCtor_dtCtorFamily = dtb__625; f_DtCtor_dtCtorTelescope = dtb__626; f_DtCtor_dtCtorType = dtb__627; f_DtCtor_dtCtorSpan = dtb__628 } -> dtb__627
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorSpan = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__629; f_DtCtor_dtCtorFamily = dtb__630; f_DtCtor_dtCtorTelescope = dtb__631; f_DtCtor_dtCtorType = dtb__632; f_DtCtor_dtCtorSpan = dtb__633 } -> dtb__633
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldName = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__634; f_DtFieldMeta_dtFieldIndex = dtb__635; f_DtFieldMeta_dtFieldType = dtb__636 } -> dtb__634
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldIndex = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__637; f_DtFieldMeta_dtFieldIndex = dtb__638; f_DtFieldMeta_dtFieldType = dtb__639 } -> dtb__638
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldType = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__640; f_DtFieldMeta_dtFieldIndex = dtb__641; f_DtFieldMeta_dtFieldType = dtb__642 } -> dtb__642
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataName = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__643; f_DtData_dtDataParams = dtb__644; f_DtData_dtDataCtors = dtb__645; f_DtData_dtDataKind = dtb__646; f_DtData_dtDataViaClasses = dtb__647; f_DtData_dtDataLinear = dtb__648; f_DtData_dtDataNewtype = dtb__649; f_DtData_dtDataFields = dtb__650; f_DtData_dtDataIsRecord = dtb__651 } -> dtb__643
  | _ -> failwith "DT: impossible branch"
))

# 742 "Vuna/Compiler/Elab/Types.vuna"
let rec v_memDataNameIn = (fun (mc0 : string) (mc1 : t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__652, dtb__653) -> (if ((v_dtDataName dtb__652) = mc0) then true else ((v_memDataNameIn mc0) dtb__653))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 749 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddDef = (fun (mc0 : t_Ec) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) -> (match mc0 with
  | { f_Ec_ecNext = dtb__654; f_Ec_ecSols = dtb__655; f_Ec_ecDefsRev = dtb__656; f_Ec_ecDatas = dtb__657; f_Ec_ecDepthOfMeta = dtb__658; f_Ec_ecGoals = dtb__659; f_Ec_ecInsts = dtb__660; f_Ec_ecClasses = dtb__661; f_Ec_ecConstraints = dtb__662; f_Ec_ecDefTbl = dtb__663; f_Ec_ecGlobalsTbl = dtb__664; f_Ec_ecSolTbl = dtb__665; f_Ec_ecDepthTbl = dtb__666; f_Ec_ecGlobalsComplete = dtb__667; f_Ec_ecClausesTbl = dtb__668; f_Ec_ecCtorTbl = dtb__669; f_Ec_ecHasLinear = dtb__670; f_Ec_ecMetaSpans = dtb__671; f_Ec_ecUseSpans = dtb__672; f_Ec_ecWarnings = dtb__673; f_Ec_ecCounters = dtb__674; f_Ec_ecErrors = dtb__675 } -> (let delta = (if ((v_memDataNameIn (B_dData_dPair.v_firstOf mc1)) dtb__657) then dtb__663 else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (B_dData_dPair.v_firstOf mc1)) (B_dData_dPair.v_secondOf mc1)) dtb__663)) in { f_Ec_ecNext = dtb__654; f_Ec_ecSols = dtb__655; f_Ec_ecDefsRev = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__656)); f_Ec_ecDatas = dtb__657; f_Ec_ecDepthOfMeta = dtb__658; f_Ec_ecGoals = dtb__659; f_Ec_ecInsts = dtb__660; f_Ec_ecClasses = dtb__661; f_Ec_ecConstraints = dtb__662; f_Ec_ecDefTbl = delta; f_Ec_ecGlobalsTbl = dtb__664; f_Ec_ecSolTbl = dtb__665; f_Ec_ecDepthTbl = dtb__666; f_Ec_ecGlobalsComplete = dtb__667; f_Ec_ecClausesTbl = dtb__668; f_Ec_ecCtorTbl = dtb__669; f_Ec_ecHasLinear = dtb__670; f_Ec_ecMetaSpans = dtb__671; f_Ec_ecUseSpans = dtb__672; f_Ec_ecWarnings = dtb__673; f_Ec_ecCounters = dtb__674; f_Ec_ecErrors = dtb__675 })
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataParams = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__676; f_DtData_dtDataParams = dtb__677; f_DtData_dtDataCtors = dtb__678; f_DtData_dtDataKind = dtb__679; f_DtData_dtDataViaClasses = dtb__680; f_DtData_dtDataLinear = dtb__681; f_DtData_dtDataNewtype = dtb__682; f_DtData_dtDataFields = dtb__683; f_DtData_dtDataIsRecord = dtb__684 } -> dtb__677
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataCtors = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__685; f_DtData_dtDataParams = dtb__686; f_DtData_dtDataCtors = dtb__687; f_DtData_dtDataKind = dtb__688; f_DtData_dtDataViaClasses = dtb__689; f_DtData_dtDataLinear = dtb__690; f_DtData_dtDataNewtype = dtb__691; f_DtData_dtDataFields = dtb__692; f_DtData_dtDataIsRecord = dtb__693 } -> dtb__687
  | _ -> failwith "DT: impossible branch"
))

# 837 "Vuna/Compiler/Elab/Types.vuna"
let v_dataCtorPairs = (fun (d : t_DtData) -> ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dPair.f_Pair_first = (v_dtCtorName c); B_dData_dPair.f_Pair_second = c })) (v_dtDataCtors d)))

# 834 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorTblOfDatas = (fun (datas : t_DtData B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_concatMap v_dataCtorPairs) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 85 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataKind = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__694; f_DtData_dtDataParams = dtb__695; f_DtData_dtDataCtors = dtb__696; f_DtData_dtDataKind = dtb__697; f_DtData_dtDataViaClasses = dtb__698; f_DtData_dtDataLinear = dtb__699; f_DtData_dtDataNewtype = dtb__700; f_DtData_dtDataFields = dtb__701; f_DtData_dtDataIsRecord = dtb__702 } -> dtb__697
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataViaClasses = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__703; f_DtData_dtDataParams = dtb__704; f_DtData_dtDataCtors = dtb__705; f_DtData_dtDataKind = dtb__706; f_DtData_dtDataViaClasses = dtb__707; f_DtData_dtDataLinear = dtb__708; f_DtData_dtDataNewtype = dtb__709; f_DtData_dtDataFields = dtb__710; f_DtData_dtDataIsRecord = dtb__711 } -> dtb__707
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataLinear = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__712; f_DtData_dtDataParams = dtb__713; f_DtData_dtDataCtors = dtb__714; f_DtData_dtDataKind = dtb__715; f_DtData_dtDataViaClasses = dtb__716; f_DtData_dtDataLinear = dtb__717; f_DtData_dtDataNewtype = dtb__718; f_DtData_dtDataFields = dtb__719; f_DtData_dtDataIsRecord = dtb__720 } -> dtb__717
  | _ -> failwith "DT: impossible branch"
))

# 807 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddData = (fun (mc0 : t_Ec) (mc1 : t_DtData) -> (match mc0 with
  | { f_Ec_ecNext = dtb__721; f_Ec_ecSols = dtb__722; f_Ec_ecDefsRev = dtb__723; f_Ec_ecDatas = dtb__724; f_Ec_ecDepthOfMeta = dtb__725; f_Ec_ecGoals = dtb__726; f_Ec_ecInsts = dtb__727; f_Ec_ecClasses = dtb__728; f_Ec_ecConstraints = dtb__729; f_Ec_ecDefTbl = dtb__730; f_Ec_ecGlobalsTbl = dtb__731; f_Ec_ecSolTbl = dtb__732; f_Ec_ecDepthTbl = dtb__733; f_Ec_ecGlobalsComplete = dtb__734; f_Ec_ecClausesTbl = dtb__735; f_Ec_ecCtorTbl = dtb__736; f_Ec_ecHasLinear = dtb__737; f_Ec_ecMetaSpans = dtb__738; f_Ec_ecUseSpans = dtb__739; f_Ec_ecWarnings = dtb__740; f_Ec_ecCounters = dtb__741; f_Ec_ecErrors = dtb__742 } -> { f_Ec_ecNext = dtb__721; f_Ec_ecSols = dtb__722; f_Ec_ecDefsRev = dtb__723; f_Ec_ecDatas = ((B_dData_dList.v_append dtb__724) (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil))); f_Ec_ecDepthOfMeta = dtb__725; f_Ec_ecGoals = dtb__726; f_Ec_ecInsts = dtb__727; f_Ec_ecClasses = dtb__728; f_Ec_ecConstraints = dtb__729; f_Ec_ecDefTbl = dtb__730; f_Ec_ecGlobalsTbl = dtb__731; f_Ec_ecSolTbl = dtb__732; f_Ec_ecDepthTbl = dtb__733; f_Ec_ecGlobalsComplete = dtb__734; f_Ec_ecClausesTbl = dtb__735; f_Ec_ecCtorTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (v_dataCtorPairs mc1)) dtb__736); f_Ec_ecHasLinear = (if (v_dtDataLinear mc1) then true else dtb__737); f_Ec_ecMetaSpans = dtb__738; f_Ec_ecUseSpans = dtb__739; f_Ec_ecWarnings = dtb__740; f_Ec_ecCounters = dtb__741; f_Ec_ecErrors = dtb__742 }
  | _ -> failwith "DT: impossible branch"
))

# 992 "Vuna/Compiler/Elab/Types.vuna"
let rec v_datasHaveLinear = (fun (mc0 : t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__743, dtb__744) -> (if (v_dtDataLinear dtb__743) then true else (v_datasHaveLinear dtb__744))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataNewtype = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__745; f_DtData_dtDataParams = dtb__746; f_DtData_dtDataCtors = dtb__747; f_DtData_dtDataKind = dtb__748; f_DtData_dtDataViaClasses = dtb__749; f_DtData_dtDataLinear = dtb__750; f_DtData_dtDataNewtype = dtb__751; f_DtData_dtDataFields = dtb__752; f_DtData_dtDataIsRecord = dtb__753 } -> dtb__751
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataFields = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__754; f_DtData_dtDataParams = dtb__755; f_DtData_dtDataCtors = dtb__756; f_DtData_dtDataKind = dtb__757; f_DtData_dtDataViaClasses = dtb__758; f_DtData_dtDataLinear = dtb__759; f_DtData_dtDataNewtype = dtb__760; f_DtData_dtDataFields = dtb__761; f_DtData_dtDataIsRecord = dtb__762 } -> dtb__761
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataIsRecord = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__763; f_DtData_dtDataParams = dtb__764; f_DtData_dtDataCtors = dtb__765; f_DtData_dtDataKind = dtb__766; f_DtData_dtDataViaClasses = dtb__767; f_DtData_dtDataLinear = dtb__768; f_DtData_dtDataNewtype = dtb__769; f_DtData_dtDataFields = dtb__770; f_DtData_dtDataIsRecord = dtb__771 } -> dtb__771
  | _ -> failwith "DT: impossible branch"
))

# 102 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalMeta = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__772; f_DtGoal_dtGoalSpan = dtb__773; f_DtGoal_dtGoalType = dtb__774; f_DtGoal_dtGoalCtx = dtb__775; f_DtGoal_dtGoalName = dtb__776 } -> dtb__772
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalSpan = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__777; f_DtGoal_dtGoalSpan = dtb__778; f_DtGoal_dtGoalType = dtb__779; f_DtGoal_dtGoalCtx = dtb__780; f_DtGoal_dtGoalName = dtb__781 } -> dtb__778
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalType = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__782; f_DtGoal_dtGoalSpan = dtb__783; f_DtGoal_dtGoalType = dtb__784; f_DtGoal_dtGoalCtx = dtb__785; f_DtGoal_dtGoalName = dtb__786 } -> dtb__784
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalCtx = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__787; f_DtGoal_dtGoalSpan = dtb__788; f_DtGoal_dtGoalType = dtb__789; f_DtGoal_dtGoalCtx = dtb__790; f_DtGoal_dtGoalName = dtb__791 } -> dtb__790
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalName = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__792; f_DtGoal_dtGoalSpan = dtb__793; f_DtGoal_dtGoalType = dtb__794; f_DtGoal_dtGoalCtx = dtb__795; f_DtGoal_dtGoalName = dtb__796 } -> dtb__796
  | _ -> failwith "DT: impossible branch"
))

# 110 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassName = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__797; f_DtClass_dtClassParams = dtb__798; f_DtClass_dtClassSupers = dtb__799; f_DtClass_dtClassMethods = dtb__800; f_DtClass_dtClassFieldTys = dtb__801; f_DtClass_dtClassMethodSpans = dtb__802 } -> dtb__797
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassParams = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__803; f_DtClass_dtClassParams = dtb__804; f_DtClass_dtClassSupers = dtb__805; f_DtClass_dtClassMethods = dtb__806; f_DtClass_dtClassFieldTys = dtb__807; f_DtClass_dtClassMethodSpans = dtb__808 } -> dtb__804
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassSupers = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__809; f_DtClass_dtClassParams = dtb__810; f_DtClass_dtClassSupers = dtb__811; f_DtClass_dtClassMethods = dtb__812; f_DtClass_dtClassFieldTys = dtb__813; f_DtClass_dtClassMethodSpans = dtb__814 } -> dtb__811
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethods = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__815; f_DtClass_dtClassParams = dtb__816; f_DtClass_dtClassSupers = dtb__817; f_DtClass_dtClassMethods = dtb__818; f_DtClass_dtClassFieldTys = dtb__819; f_DtClass_dtClassMethodSpans = dtb__820 } -> dtb__818
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassFieldTys = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__821; f_DtClass_dtClassParams = dtb__822; f_DtClass_dtClassSupers = dtb__823; f_DtClass_dtClassMethods = dtb__824; f_DtClass_dtClassFieldTys = dtb__825; f_DtClass_dtClassMethodSpans = dtb__826 } -> dtb__825
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethodSpans = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__827; f_DtClass_dtClassParams = dtb__828; f_DtClass_dtClassSupers = dtb__829; f_DtClass_dtClassMethods = dtb__830; f_DtClass_dtClassFieldTys = dtb__831; f_DtClass_dtClassMethodSpans = dtb__832 } -> dtb__832
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstName = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__833; f_DtInst_dtInstSym = dtb__834; f_DtInst_dtInstKey = dtb__835; f_DtInst_dtInstTele = dtb__836; f_DtInst_dtInstCtx = dtb__837; f_DtInst_dtInstHead = dtb__838; f_DtInst_dtInstSpan = dtb__839 } -> dtb__833
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSym = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__840; f_DtInst_dtInstSym = dtb__841; f_DtInst_dtInstKey = dtb__842; f_DtInst_dtInstTele = dtb__843; f_DtInst_dtInstCtx = dtb__844; f_DtInst_dtInstHead = dtb__845; f_DtInst_dtInstSpan = dtb__846 } -> dtb__841
  | _ -> failwith "DT: impossible branch"
))

# 422 "Vuna/Compiler/Elab/Types.vuna"
let rec v_allBucketsMatch = (fun (mc0 : t_DtInst B_dData_dList.t_List) (mc1 : (string, t_DtInst B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__847, dtb__848) -> (match dtb__847 with
  | { B_dData_dPair.f_Pair_first = dtb__849; B_dData_dPair.f_Pair_second = dtb__850 } -> (if ((v_instNamesEq ((B_dData_dList.v_map v_dtInstSym) dtb__850)) ((B_dData_dList.v_map v_dtInstSym) ((B_dData_dList.v_filter (fun (i : t_DtInst) -> ((v_instFamilyOf i) = dtb__849))) mc0))) then ((v_allBucketsMatch mc0) dtb__848) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsAudit = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__851; f_Ec_ecSols = dtb__852; f_Ec_ecDefsRev = dtb__853; f_Ec_ecDatas = dtb__854; f_Ec_ecDepthOfMeta = dtb__855; f_Ec_ecGoals = dtb__856; f_Ec_ecInsts = dtb__857; f_Ec_ecClasses = dtb__858; f_Ec_ecConstraints = dtb__859; f_Ec_ecDefTbl = dtb__860; f_Ec_ecGlobalsTbl = dtb__861; f_Ec_ecSolTbl = dtb__862; f_Ec_ecDepthTbl = dtb__863; f_Ec_ecGlobalsComplete = dtb__864; f_Ec_ecClausesTbl = dtb__865; f_Ec_ecCtorTbl = dtb__866; f_Ec_ecHasLinear = dtb__867; f_Ec_ecMetaSpans = dtb__868; f_Ec_ecUseSpans = dtb__869; f_Ec_ecWarnings = dtb__870; f_Ec_ecCounters = dtb__871; f_Ec_ecErrors = dtb__872 } -> (let pairs = (B_dContainer_dHashMap.v_toList (dtb__857).f_InstStore_instsByFamily) in (let list = (dtb__857).f_InstStore_instsList in (if ((v_bucketCount pairs) = (B_dData_dList.v_length list)) then ((v_allBucketsMatch list) pairs) else false)))
  | _ -> failwith "DT: impossible branch"
))

# 129 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstKey = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__873; f_DtInst_dtInstSym = dtb__874; f_DtInst_dtInstKey = dtb__875; f_DtInst_dtInstTele = dtb__876; f_DtInst_dtInstCtx = dtb__877; f_DtInst_dtInstHead = dtb__878; f_DtInst_dtInstSpan = dtb__879 } -> dtb__875
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstTele = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__880; f_DtInst_dtInstSym = dtb__881; f_DtInst_dtInstKey = dtb__882; f_DtInst_dtInstTele = dtb__883; f_DtInst_dtInstCtx = dtb__884; f_DtInst_dtInstHead = dtb__885; f_DtInst_dtInstSpan = dtb__886 } -> dtb__883
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstCtx = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__887; f_DtInst_dtInstSym = dtb__888; f_DtInst_dtInstKey = dtb__889; f_DtInst_dtInstTele = dtb__890; f_DtInst_dtInstCtx = dtb__891; f_DtInst_dtInstHead = dtb__892; f_DtInst_dtInstSpan = dtb__893 } -> dtb__891
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstHead = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__894; f_DtInst_dtInstSym = dtb__895; f_DtInst_dtInstKey = dtb__896; f_DtInst_dtInstTele = dtb__897; f_DtInst_dtInstCtx = dtb__898; f_DtInst_dtInstHead = dtb__899; f_DtInst_dtInstSpan = dtb__900 } -> dtb__899
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSpan = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__901; f_DtInst_dtInstSym = dtb__902; f_DtInst_dtInstKey = dtb__903; f_DtInst_dtInstTele = dtb__904; f_DtInst_dtInstCtx = dtb__905; f_DtInst_dtInstHead = dtb__906; f_DtInst_dtInstSpan = dtb__907 } -> dtb__907
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Elab/Types.vuna"
let v_instsList = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__908; f_InstStore_instsByFamily = dtb__909 } -> dtb__908
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Elab/Types.vuna"
let v_instsByFamily = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__910; f_InstStore_instsByFamily = dtb__911 } -> dtb__911
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Elab/Types.vuna"
let v_conId = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__912; f_Constraint_conKind = dtb__913; f_Constraint_conMeta = dtb__914; f_Constraint_conDom = dtb__915; f_Constraint_conSpan = dtb__916; f_Constraint_conDepth = dtb__917 } -> dtb__912
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Elab/Types.vuna"
let v_conKind = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__918; f_Constraint_conKind = dtb__919; f_Constraint_conMeta = dtb__920; f_Constraint_conDom = dtb__921; f_Constraint_conSpan = dtb__922; f_Constraint_conDepth = dtb__923 } -> dtb__919
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vuna/Compiler/Elab/Types.vuna"
let v_conMeta = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__924; f_Constraint_conKind = dtb__925; f_Constraint_conMeta = dtb__926; f_Constraint_conDom = dtb__927; f_Constraint_conSpan = dtb__928; f_Constraint_conDepth = dtb__929 } -> dtb__926
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Compiler/Elab/Types.vuna"
let v_conDom = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__930; f_Constraint_conKind = dtb__931; f_Constraint_conMeta = dtb__932; f_Constraint_conDom = dtb__933; f_Constraint_conSpan = dtb__934; f_Constraint_conDepth = dtb__935 } -> dtb__933
  | _ -> failwith "DT: impossible branch"
))

# 214 "Vuna/Compiler/Elab/Types.vuna"
let v_conSpan = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__936; f_Constraint_conKind = dtb__937; f_Constraint_conMeta = dtb__938; f_Constraint_conDom = dtb__939; f_Constraint_conSpan = dtb__940; f_Constraint_conDepth = dtb__941 } -> dtb__940
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vuna/Compiler/Elab/Types.vuna"
let v_conDepth = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__942; f_Constraint_conKind = dtb__943; f_Constraint_conMeta = dtb__944; f_Constraint_conDom = dtb__945; f_Constraint_conSpan = dtb__946; f_Constraint_conDepth = dtb__947 } -> dtb__947
  | _ -> failwith "DT: impossible branch"
))

# 220 "Vuna/Compiler/Elab/Types.vuna"
let v_csPending = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__948; f_ConstraintStore_csNextId = dtb__949; f_ConstraintStore_csTried = dtb__950; f_ConstraintStore_csSolsCount = dtb__951; f_ConstraintStore_csPassNext = dtb__952; f_ConstraintStore_csPassSols = dtb__953; f_ConstraintStore_csCtorIndexComplete = dtb__954 } -> dtb__948
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Elab/Types.vuna"
let v_csNextId = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__955; f_ConstraintStore_csNextId = dtb__956; f_ConstraintStore_csTried = dtb__957; f_ConstraintStore_csSolsCount = dtb__958; f_ConstraintStore_csPassNext = dtb__959; f_ConstraintStore_csPassSols = dtb__960; f_ConstraintStore_csCtorIndexComplete = dtb__961 } -> dtb__956
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vuna/Compiler/Elab/Types.vuna"
let v_csTried = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__962; f_ConstraintStore_csNextId = dtb__963; f_ConstraintStore_csTried = dtb__964; f_ConstraintStore_csSolsCount = dtb__965; f_ConstraintStore_csPassNext = dtb__966; f_ConstraintStore_csPassSols = dtb__967; f_ConstraintStore_csCtorIndexComplete = dtb__968 } -> dtb__964
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Elab/Types.vuna"
let v_csSolsCount = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__969; f_ConstraintStore_csNextId = dtb__970; f_ConstraintStore_csTried = dtb__971; f_ConstraintStore_csSolsCount = dtb__972; f_ConstraintStore_csPassNext = dtb__973; f_ConstraintStore_csPassSols = dtb__974; f_ConstraintStore_csCtorIndexComplete = dtb__975 } -> dtb__972
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Elab/Types.vuna"
let v_csPassNext = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__976; f_ConstraintStore_csNextId = dtb__977; f_ConstraintStore_csTried = dtb__978; f_ConstraintStore_csSolsCount = dtb__979; f_ConstraintStore_csPassNext = dtb__980; f_ConstraintStore_csPassSols = dtb__981; f_ConstraintStore_csCtorIndexComplete = dtb__982 } -> dtb__980
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Compiler/Elab/Types.vuna"
let v_csPassSols = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__983; f_ConstraintStore_csNextId = dtb__984; f_ConstraintStore_csTried = dtb__985; f_ConstraintStore_csSolsCount = dtb__986; f_ConstraintStore_csPassNext = dtb__987; f_ConstraintStore_csPassSols = dtb__988; f_ConstraintStore_csCtorIndexComplete = dtb__989 } -> dtb__988
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Elab/Types.vuna"
let v_csCtorIndexComplete = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__990; f_ConstraintStore_csNextId = dtb__991; f_ConstraintStore_csTried = dtb__992; f_ConstraintStore_csSolsCount = dtb__993; f_ConstraintStore_csPassNext = dtb__994; f_ConstraintStore_csPassSols = dtb__995; f_ConstraintStore_csCtorIndexComplete = dtb__996 } -> dtb__996
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNext = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__997; f_Ec_ecSols = dtb__998; f_Ec_ecDefsRev = dtb__999; f_Ec_ecDatas = dtb__1000; f_Ec_ecDepthOfMeta = dtb__1001; f_Ec_ecGoals = dtb__1002; f_Ec_ecInsts = dtb__1003; f_Ec_ecClasses = dtb__1004; f_Ec_ecConstraints = dtb__1005; f_Ec_ecDefTbl = dtb__1006; f_Ec_ecGlobalsTbl = dtb__1007; f_Ec_ecSolTbl = dtb__1008; f_Ec_ecDepthTbl = dtb__1009; f_Ec_ecGlobalsComplete = dtb__1010; f_Ec_ecClausesTbl = dtb__1011; f_Ec_ecCtorTbl = dtb__1012; f_Ec_ecHasLinear = dtb__1013; f_Ec_ecMetaSpans = dtb__1014; f_Ec_ecUseSpans = dtb__1015; f_Ec_ecWarnings = dtb__1016; f_Ec_ecCounters = dtb__1017; f_Ec_ecErrors = dtb__1018 } -> dtb__997
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSols = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1019; f_Ec_ecSols = dtb__1020; f_Ec_ecDefsRev = dtb__1021; f_Ec_ecDatas = dtb__1022; f_Ec_ecDepthOfMeta = dtb__1023; f_Ec_ecGoals = dtb__1024; f_Ec_ecInsts = dtb__1025; f_Ec_ecClasses = dtb__1026; f_Ec_ecConstraints = dtb__1027; f_Ec_ecDefTbl = dtb__1028; f_Ec_ecGlobalsTbl = dtb__1029; f_Ec_ecSolTbl = dtb__1030; f_Ec_ecDepthTbl = dtb__1031; f_Ec_ecGlobalsComplete = dtb__1032; f_Ec_ecClausesTbl = dtb__1033; f_Ec_ecCtorTbl = dtb__1034; f_Ec_ecHasLinear = dtb__1035; f_Ec_ecMetaSpans = dtb__1036; f_Ec_ecUseSpans = dtb__1037; f_Ec_ecWarnings = dtb__1038; f_Ec_ecCounters = dtb__1039; f_Ec_ecErrors = dtb__1040 } -> dtb__1020
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefsRev = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1041; f_Ec_ecSols = dtb__1042; f_Ec_ecDefsRev = dtb__1043; f_Ec_ecDatas = dtb__1044; f_Ec_ecDepthOfMeta = dtb__1045; f_Ec_ecGoals = dtb__1046; f_Ec_ecInsts = dtb__1047; f_Ec_ecClasses = dtb__1048; f_Ec_ecConstraints = dtb__1049; f_Ec_ecDefTbl = dtb__1050; f_Ec_ecGlobalsTbl = dtb__1051; f_Ec_ecSolTbl = dtb__1052; f_Ec_ecDepthTbl = dtb__1053; f_Ec_ecGlobalsComplete = dtb__1054; f_Ec_ecClausesTbl = dtb__1055; f_Ec_ecCtorTbl = dtb__1056; f_Ec_ecHasLinear = dtb__1057; f_Ec_ecMetaSpans = dtb__1058; f_Ec_ecUseSpans = dtb__1059; f_Ec_ecWarnings = dtb__1060; f_Ec_ecCounters = dtb__1061; f_Ec_ecErrors = dtb__1062 } -> dtb__1043
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDatas = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1063; f_Ec_ecSols = dtb__1064; f_Ec_ecDefsRev = dtb__1065; f_Ec_ecDatas = dtb__1066; f_Ec_ecDepthOfMeta = dtb__1067; f_Ec_ecGoals = dtb__1068; f_Ec_ecInsts = dtb__1069; f_Ec_ecClasses = dtb__1070; f_Ec_ecConstraints = dtb__1071; f_Ec_ecDefTbl = dtb__1072; f_Ec_ecGlobalsTbl = dtb__1073; f_Ec_ecSolTbl = dtb__1074; f_Ec_ecDepthTbl = dtb__1075; f_Ec_ecGlobalsComplete = dtb__1076; f_Ec_ecClausesTbl = dtb__1077; f_Ec_ecCtorTbl = dtb__1078; f_Ec_ecHasLinear = dtb__1079; f_Ec_ecMetaSpans = dtb__1080; f_Ec_ecUseSpans = dtb__1081; f_Ec_ecWarnings = dtb__1082; f_Ec_ecCounters = dtb__1083; f_Ec_ecErrors = dtb__1084 } -> dtb__1066
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthOfMeta = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1085; f_Ec_ecSols = dtb__1086; f_Ec_ecDefsRev = dtb__1087; f_Ec_ecDatas = dtb__1088; f_Ec_ecDepthOfMeta = dtb__1089; f_Ec_ecGoals = dtb__1090; f_Ec_ecInsts = dtb__1091; f_Ec_ecClasses = dtb__1092; f_Ec_ecConstraints = dtb__1093; f_Ec_ecDefTbl = dtb__1094; f_Ec_ecGlobalsTbl = dtb__1095; f_Ec_ecSolTbl = dtb__1096; f_Ec_ecDepthTbl = dtb__1097; f_Ec_ecGlobalsComplete = dtb__1098; f_Ec_ecClausesTbl = dtb__1099; f_Ec_ecCtorTbl = dtb__1100; f_Ec_ecHasLinear = dtb__1101; f_Ec_ecMetaSpans = dtb__1102; f_Ec_ecUseSpans = dtb__1103; f_Ec_ecWarnings = dtb__1104; f_Ec_ecCounters = dtb__1105; f_Ec_ecErrors = dtb__1106 } -> dtb__1089
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGoals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1107; f_Ec_ecSols = dtb__1108; f_Ec_ecDefsRev = dtb__1109; f_Ec_ecDatas = dtb__1110; f_Ec_ecDepthOfMeta = dtb__1111; f_Ec_ecGoals = dtb__1112; f_Ec_ecInsts = dtb__1113; f_Ec_ecClasses = dtb__1114; f_Ec_ecConstraints = dtb__1115; f_Ec_ecDefTbl = dtb__1116; f_Ec_ecGlobalsTbl = dtb__1117; f_Ec_ecSolTbl = dtb__1118; f_Ec_ecDepthTbl = dtb__1119; f_Ec_ecGlobalsComplete = dtb__1120; f_Ec_ecClausesTbl = dtb__1121; f_Ec_ecCtorTbl = dtb__1122; f_Ec_ecHasLinear = dtb__1123; f_Ec_ecMetaSpans = dtb__1124; f_Ec_ecUseSpans = dtb__1125; f_Ec_ecWarnings = dtb__1126; f_Ec_ecCounters = dtb__1127; f_Ec_ecErrors = dtb__1128 } -> dtb__1112
  | _ -> failwith "DT: impossible branch"
))

# 251 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInsts = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1129; f_Ec_ecSols = dtb__1130; f_Ec_ecDefsRev = dtb__1131; f_Ec_ecDatas = dtb__1132; f_Ec_ecDepthOfMeta = dtb__1133; f_Ec_ecGoals = dtb__1134; f_Ec_ecInsts = dtb__1135; f_Ec_ecClasses = dtb__1136; f_Ec_ecConstraints = dtb__1137; f_Ec_ecDefTbl = dtb__1138; f_Ec_ecGlobalsTbl = dtb__1139; f_Ec_ecSolTbl = dtb__1140; f_Ec_ecDepthTbl = dtb__1141; f_Ec_ecGlobalsComplete = dtb__1142; f_Ec_ecClausesTbl = dtb__1143; f_Ec_ecCtorTbl = dtb__1144; f_Ec_ecHasLinear = dtb__1145; f_Ec_ecMetaSpans = dtb__1146; f_Ec_ecUseSpans = dtb__1147; f_Ec_ecWarnings = dtb__1148; f_Ec_ecCounters = dtb__1149; f_Ec_ecErrors = dtb__1150 } -> dtb__1135
  | _ -> failwith "DT: impossible branch"
))

# 252 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClasses = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1151; f_Ec_ecSols = dtb__1152; f_Ec_ecDefsRev = dtb__1153; f_Ec_ecDatas = dtb__1154; f_Ec_ecDepthOfMeta = dtb__1155; f_Ec_ecGoals = dtb__1156; f_Ec_ecInsts = dtb__1157; f_Ec_ecClasses = dtb__1158; f_Ec_ecConstraints = dtb__1159; f_Ec_ecDefTbl = dtb__1160; f_Ec_ecGlobalsTbl = dtb__1161; f_Ec_ecSolTbl = dtb__1162; f_Ec_ecDepthTbl = dtb__1163; f_Ec_ecGlobalsComplete = dtb__1164; f_Ec_ecClausesTbl = dtb__1165; f_Ec_ecCtorTbl = dtb__1166; f_Ec_ecHasLinear = dtb__1167; f_Ec_ecMetaSpans = dtb__1168; f_Ec_ecUseSpans = dtb__1169; f_Ec_ecWarnings = dtb__1170; f_Ec_ecCounters = dtb__1171; f_Ec_ecErrors = dtb__1172 } -> dtb__1158
  | _ -> failwith "DT: impossible branch"
))

# 254 "Vuna/Compiler/Elab/Types.vuna"
let v_ecConstraints = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1173; f_Ec_ecSols = dtb__1174; f_Ec_ecDefsRev = dtb__1175; f_Ec_ecDatas = dtb__1176; f_Ec_ecDepthOfMeta = dtb__1177; f_Ec_ecGoals = dtb__1178; f_Ec_ecInsts = dtb__1179; f_Ec_ecClasses = dtb__1180; f_Ec_ecConstraints = dtb__1181; f_Ec_ecDefTbl = dtb__1182; f_Ec_ecGlobalsTbl = dtb__1183; f_Ec_ecSolTbl = dtb__1184; f_Ec_ecDepthTbl = dtb__1185; f_Ec_ecGlobalsComplete = dtb__1186; f_Ec_ecClausesTbl = dtb__1187; f_Ec_ecCtorTbl = dtb__1188; f_Ec_ecHasLinear = dtb__1189; f_Ec_ecMetaSpans = dtb__1190; f_Ec_ecUseSpans = dtb__1191; f_Ec_ecWarnings = dtb__1192; f_Ec_ecCounters = dtb__1193; f_Ec_ecErrors = dtb__1194 } -> dtb__1181
  | _ -> failwith "DT: impossible branch"
))

# 555 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingList = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1195; f_ConstraintStore_csNextId = dtb__1196; f_ConstraintStore_csTried = dtb__1197; f_ConstraintStore_csSolsCount = dtb__1198; f_ConstraintStore_csPassNext = dtb__1199; f_ConstraintStore_csPassSols = dtb__1200; f_ConstraintStore_csCtorIndexComplete = dtb__1201 } -> (B_dContainer_dQueue.v_toList dtb__1195)
  | _ -> failwith "DT: impossible branch"
))

# 561 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingCount = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1202; f_ConstraintStore_csNextId = dtb__1203; f_ConstraintStore_csTried = dtb__1204; f_ConstraintStore_csSolsCount = dtb__1205; f_ConstraintStore_csPassNext = dtb__1206; f_ConstraintStore_csPassSols = dtb__1207; f_ConstraintStore_csCtorIndexComplete = dtb__1208 } -> (B_dContainer_dQueue.v_size dtb__1202)
  | _ -> failwith "DT: impossible branch"
))

# 567 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNextConstraintId = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1209; f_ConstraintStore_csNextId = dtb__1210; f_ConstraintStore_csTried = dtb__1211; f_ConstraintStore_csSolsCount = dtb__1212; f_ConstraintStore_csPassNext = dtb__1213; f_ConstraintStore_csPassSols = dtb__1214; f_ConstraintStore_csCtorIndexComplete = dtb__1215 } -> dtb__1210
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPopPending = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1216; f_ConstraintStore_csNextId = dtb__1217; f_ConstraintStore_csTried = dtb__1218; f_ConstraintStore_csSolsCount = dtb__1219; f_ConstraintStore_csPassNext = dtb__1220; f_ConstraintStore_csPassSols = dtb__1221; f_ConstraintStore_csCtorIndexComplete = dtb__1222 } -> (let nd_uscrut8 = (B_dContainer_dQueue.v_pop dtb__1216) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1223) -> (match dtb__1223 with
  | { B_dData_dPair.f_Pair_first = dtb__1224; B_dData_dPair.f_Pair_second = dtb__1225 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__1224; B_dData_dPair.f_Pair_second = ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__1225; f_ConstraintStore_csNextId = dtb__1217; f_ConstraintStore_csTried = dtb__1218; f_ConstraintStore_csSolsCount = dtb__1219; f_ConstraintStore_csPassNext = dtb__1220; f_ConstraintStore_csPassSols = dtb__1221; f_ConstraintStore_csCtorIndexComplete = dtb__1222 }) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPushPending = (fun (ec : t_Ec) (c : t_Constraint) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1226; f_ConstraintStore_csNextId = dtb__1227; f_ConstraintStore_csTried = dtb__1228; f_ConstraintStore_csSolsCount = dtb__1229; f_ConstraintStore_csPassNext = dtb__1230; f_ConstraintStore_csPassSols = dtb__1231; f_ConstraintStore_csCtorIndexComplete = dtb__1232 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = ((B_dContainer_dQueue.v_push c) dtb__1226); f_ConstraintStore_csNextId = dtb__1227; f_ConstraintStore_csTried = dtb__1228; f_ConstraintStore_csSolsCount = dtb__1229; f_ConstraintStore_csPassNext = dtb__1230; f_ConstraintStore_csPassSols = dtb__1231; f_ConstraintStore_csCtorIndexComplete = dtb__1232 })
  | _ -> failwith "DT: impossible branch"
))

# 592 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPending = (fun (ec : t_Ec) (pending2 : t_Constraint B_dData_dList.t_List) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1233; f_ConstraintStore_csNextId = dtb__1234; f_ConstraintStore_csTried = dtb__1235; f_ConstraintStore_csSolsCount = dtb__1236; f_ConstraintStore_csPassNext = dtb__1237; f_ConstraintStore_csPassSols = dtb__1238; f_ConstraintStore_csCtorIndexComplete = dtb__1239 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = (B_dContainer_dQueue.v_fromList pending2); f_ConstraintStore_csNextId = dtb__1234; f_ConstraintStore_csTried = dtb__1235; f_ConstraintStore_csSolsCount = dtb__1236; f_ConstraintStore_csPassNext = dtb__1237; f_ConstraintStore_csPassSols = dtb__1238; f_ConstraintStore_csCtorIndexComplete = dtb__1239 })
  | _ -> failwith "DT: impossible branch"
))

# 601 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddConstraint = (fun (ec : t_Ec) (kind : t_ConstraintKind) (meta : int) (dom : Core_dTerm.t_Value) (span : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (depth : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1240; f_ConstraintStore_csNextId = dtb__1241; f_ConstraintStore_csTried = dtb__1242; f_ConstraintStore_csSolsCount = dtb__1243; f_ConstraintStore_csPassNext = dtb__1244; f_ConstraintStore_csPassSols = dtb__1245; f_ConstraintStore_csCtorIndexComplete = dtb__1246 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = ((B_dContainer_dQueue.v_push { f_Constraint_conId = dtb__1241; f_Constraint_conKind = kind; f_Constraint_conMeta = meta; f_Constraint_conDom = dom; f_Constraint_conSpan = span; f_Constraint_conDepth = depth }) dtb__1240); f_ConstraintStore_csNextId = (dtb__1241 + 1); f_ConstraintStore_csTried = dtb__1242; f_ConstraintStore_csSolsCount = dtb__1243; f_ConstraintStore_csPassNext = dtb__1244; f_ConstraintStore_csPassSols = dtb__1245; f_ConstraintStore_csCtorIndexComplete = dtb__1246 })
  | _ -> failwith "DT: impossible branch"
))

# 611 "Vuna/Compiler/Elab/Types.vuna"
let v_ecTriedAt = (fun (ec : t_Ec) (cid : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1247; f_ConstraintStore_csNextId = dtb__1248; f_ConstraintStore_csTried = dtb__1249; f_ConstraintStore_csSolsCount = dtb__1250; f_ConstraintStore_csPassNext = dtb__1251; f_ConstraintStore_csPassSols = dtb__1252; f_ConstraintStore_csCtorIndexComplete = dtb__1253 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) cid) dtb__1249)
  | _ -> failwith "DT: impossible branch"
))

# 617 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRecordTried = (fun (ec : t_Ec) (cid : int) (epoch : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1254; f_ConstraintStore_csNextId = dtb__1255; f_ConstraintStore_csTried = dtb__1256; f_ConstraintStore_csSolsCount = dtb__1257; f_ConstraintStore_csPassNext = dtb__1258; f_ConstraintStore_csPassSols = dtb__1259; f_ConstraintStore_csCtorIndexComplete = dtb__1260 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__1254; f_ConstraintStore_csNextId = dtb__1255; f_ConstraintStore_csTried = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) cid) epoch) dtb__1256); f_ConstraintStore_csSolsCount = dtb__1257; f_ConstraintStore_csPassNext = dtb__1258; f_ConstraintStore_csPassSols = dtb__1259; f_ConstraintStore_csCtorIndexComplete = dtb__1260 })
  | _ -> failwith "DT: impossible branch"
))

# 668 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsCountOf = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1261; f_ConstraintStore_csNextId = dtb__1262; f_ConstraintStore_csTried = dtb__1263; f_ConstraintStore_csSolsCount = dtb__1264; f_ConstraintStore_csPassNext = dtb__1265; f_ConstraintStore_csPassSols = dtb__1266; f_ConstraintStore_csCtorIndexComplete = dtb__1267 } -> dtb__1264
  | _ -> failwith "DT: impossible branch"
))

# 673 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutSolsCount = (fun (ec : t_Ec) (cnt : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1268; f_ConstraintStore_csNextId = dtb__1269; f_ConstraintStore_csTried = dtb__1270; f_ConstraintStore_csSolsCount = dtb__1271; f_ConstraintStore_csPassNext = dtb__1272; f_ConstraintStore_csPassSols = dtb__1273; f_ConstraintStore_csCtorIndexComplete = dtb__1274 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__1268; f_ConstraintStore_csNextId = dtb__1269; f_ConstraintStore_csTried = dtb__1270; f_ConstraintStore_csSolsCount = cnt; f_ConstraintStore_csPassNext = dtb__1272; f_ConstraintStore_csPassSols = dtb__1273; f_ConstraintStore_csCtorIndexComplete = dtb__1274 })
  | _ -> failwith "DT: impossible branch"
))

# 706 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPassMarker = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1275; f_ConstraintStore_csNextId = dtb__1276; f_ConstraintStore_csTried = dtb__1277; f_ConstraintStore_csSolsCount = dtb__1278; f_ConstraintStore_csPassNext = dtb__1279; f_ConstraintStore_csPassSols = dtb__1280; f_ConstraintStore_csCtorIndexComplete = dtb__1281 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__1275; f_ConstraintStore_csNextId = dtb__1276; f_ConstraintStore_csTried = dtb__1277; f_ConstraintStore_csSolsCount = dtb__1278; f_ConstraintStore_csPassNext = dtb__1276; f_ConstraintStore_csPassSols = dtb__1278; f_ConstraintStore_csCtorIndexComplete = dtb__1281 })
  | _ -> failwith "DT: impossible branch"
))

# 713 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorIndexComplete = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1282; f_ConstraintStore_csNextId = dtb__1283; f_ConstraintStore_csTried = dtb__1284; f_ConstraintStore_csSolsCount = dtb__1285; f_ConstraintStore_csPassNext = dtb__1286; f_ConstraintStore_csPassSols = dtb__1287; f_ConstraintStore_csCtorIndexComplete = dtb__1288 } -> dtb__1288
  | _ -> failwith "DT: impossible branch"
))

# 718 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutCtorIndexComplete = (fun (ec : t_Ec) (ok : bool) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1289; f_ConstraintStore_csNextId = dtb__1290; f_ConstraintStore_csTried = dtb__1291; f_ConstraintStore_csSolsCount = dtb__1292; f_ConstraintStore_csPassNext = dtb__1293; f_ConstraintStore_csPassSols = dtb__1294; f_ConstraintStore_csCtorIndexComplete = dtb__1295 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__1289; f_ConstraintStore_csNextId = dtb__1290; f_ConstraintStore_csTried = dtb__1291; f_ConstraintStore_csSolsCount = dtb__1292; f_ConstraintStore_csPassNext = dtb__1293; f_ConstraintStore_csPassSols = dtb__1294; f_ConstraintStore_csCtorIndexComplete = ok })
  | _ -> failwith "DT: impossible branch"
))

# 725 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDictPassIdle = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__1296; f_ConstraintStore_csNextId = dtb__1297; f_ConstraintStore_csTried = dtb__1298; f_ConstraintStore_csSolsCount = dtb__1299; f_ConstraintStore_csPassNext = dtb__1300; f_ConstraintStore_csPassSols = dtb__1301; f_ConstraintStore_csCtorIndexComplete = dtb__1302 } -> (if (dtb__1300 = dtb__1297) then (dtb__1301 = dtb__1299) else false)
  | _ -> failwith "DT: impossible branch"
))

# 840 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutCtorTbl = (fun (mc0 : t_Ec) (mc1 : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | { f_Ec_ecNext = dtb__1303; f_Ec_ecSols = dtb__1304; f_Ec_ecDefsRev = dtb__1305; f_Ec_ecDatas = dtb__1306; f_Ec_ecDepthOfMeta = dtb__1307; f_Ec_ecGoals = dtb__1308; f_Ec_ecInsts = dtb__1309; f_Ec_ecClasses = dtb__1310; f_Ec_ecConstraints = dtb__1311; f_Ec_ecDefTbl = dtb__1312; f_Ec_ecGlobalsTbl = dtb__1313; f_Ec_ecSolTbl = dtb__1314; f_Ec_ecDepthTbl = dtb__1315; f_Ec_ecGlobalsComplete = dtb__1316; f_Ec_ecClausesTbl = dtb__1317; f_Ec_ecCtorTbl = dtb__1318; f_Ec_ecHasLinear = dtb__1319; f_Ec_ecMetaSpans = dtb__1320; f_Ec_ecUseSpans = dtb__1321; f_Ec_ecWarnings = dtb__1322; f_Ec_ecCounters = dtb__1323; f_Ec_ecErrors = dtb__1324 } -> ((v_ecPutCtorIndexComplete { f_Ec_ecNext = dtb__1303; f_Ec_ecSols = dtb__1304; f_Ec_ecDefsRev = dtb__1305; f_Ec_ecDatas = dtb__1306; f_Ec_ecDepthOfMeta = dtb__1307; f_Ec_ecGoals = dtb__1308; f_Ec_ecInsts = dtb__1309; f_Ec_ecClasses = dtb__1310; f_Ec_ecConstraints = dtb__1311; f_Ec_ecDefTbl = dtb__1312; f_Ec_ecGlobalsTbl = dtb__1313; f_Ec_ecSolTbl = dtb__1314; f_Ec_ecDepthTbl = dtb__1315; f_Ec_ecGlobalsComplete = dtb__1316; f_Ec_ecClausesTbl = dtb__1317; f_Ec_ecCtorTbl = mc1; f_Ec_ecHasLinear = dtb__1319; f_Ec_ecMetaSpans = dtb__1320; f_Ec_ecUseSpans = dtb__1321; f_Ec_ecWarnings = dtb__1322; f_Ec_ecCounters = dtb__1323; f_Ec_ecErrors = dtb__1324 }) true)
  | _ -> failwith "DT: impossible branch"
))

# 255 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1325; f_Ec_ecSols = dtb__1326; f_Ec_ecDefsRev = dtb__1327; f_Ec_ecDatas = dtb__1328; f_Ec_ecDepthOfMeta = dtb__1329; f_Ec_ecGoals = dtb__1330; f_Ec_ecInsts = dtb__1331; f_Ec_ecClasses = dtb__1332; f_Ec_ecConstraints = dtb__1333; f_Ec_ecDefTbl = dtb__1334; f_Ec_ecGlobalsTbl = dtb__1335; f_Ec_ecSolTbl = dtb__1336; f_Ec_ecDepthTbl = dtb__1337; f_Ec_ecGlobalsComplete = dtb__1338; f_Ec_ecClausesTbl = dtb__1339; f_Ec_ecCtorTbl = dtb__1340; f_Ec_ecHasLinear = dtb__1341; f_Ec_ecMetaSpans = dtb__1342; f_Ec_ecUseSpans = dtb__1343; f_Ec_ecWarnings = dtb__1344; f_Ec_ecCounters = dtb__1345; f_Ec_ecErrors = dtb__1346 } -> dtb__1334
  | _ -> failwith "DT: impossible branch"
))

# 256 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1347; f_Ec_ecSols = dtb__1348; f_Ec_ecDefsRev = dtb__1349; f_Ec_ecDatas = dtb__1350; f_Ec_ecDepthOfMeta = dtb__1351; f_Ec_ecGoals = dtb__1352; f_Ec_ecInsts = dtb__1353; f_Ec_ecClasses = dtb__1354; f_Ec_ecConstraints = dtb__1355; f_Ec_ecDefTbl = dtb__1356; f_Ec_ecGlobalsTbl = dtb__1357; f_Ec_ecSolTbl = dtb__1358; f_Ec_ecDepthTbl = dtb__1359; f_Ec_ecGlobalsComplete = dtb__1360; f_Ec_ecClausesTbl = dtb__1361; f_Ec_ecCtorTbl = dtb__1362; f_Ec_ecHasLinear = dtb__1363; f_Ec_ecMetaSpans = dtb__1364; f_Ec_ecUseSpans = dtb__1365; f_Ec_ecWarnings = dtb__1366; f_Ec_ecCounters = dtb__1367; f_Ec_ecErrors = dtb__1368 } -> dtb__1357
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1369; f_Ec_ecSols = dtb__1370; f_Ec_ecDefsRev = dtb__1371; f_Ec_ecDatas = dtb__1372; f_Ec_ecDepthOfMeta = dtb__1373; f_Ec_ecGoals = dtb__1374; f_Ec_ecInsts = dtb__1375; f_Ec_ecClasses = dtb__1376; f_Ec_ecConstraints = dtb__1377; f_Ec_ecDefTbl = dtb__1378; f_Ec_ecGlobalsTbl = dtb__1379; f_Ec_ecSolTbl = dtb__1380; f_Ec_ecDepthTbl = dtb__1381; f_Ec_ecGlobalsComplete = dtb__1382; f_Ec_ecClausesTbl = dtb__1383; f_Ec_ecCtorTbl = dtb__1384; f_Ec_ecHasLinear = dtb__1385; f_Ec_ecMetaSpans = dtb__1386; f_Ec_ecUseSpans = dtb__1387; f_Ec_ecWarnings = dtb__1388; f_Ec_ecCounters = dtb__1389; f_Ec_ecErrors = dtb__1390 } -> dtb__1380
  | _ -> failwith "DT: impossible branch"
))

# 659 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutSols = (fun (ec : t_Ec) (sols2 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let delta = ((v_solsDelta (v_ecSols ec)) sols2) in (let soltbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) delta) (v_ecSolTbl ec)) in (let ec2 = (((v_ecPutSolsRaw ec) sols2) soltbl2) in ((v_ecPutSolsCount ec2) ((v_ecSolsCountOf ec2) + (B_dData_dList.v_length delta)))))))

# 258 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1391; f_Ec_ecSols = dtb__1392; f_Ec_ecDefsRev = dtb__1393; f_Ec_ecDatas = dtb__1394; f_Ec_ecDepthOfMeta = dtb__1395; f_Ec_ecGoals = dtb__1396; f_Ec_ecInsts = dtb__1397; f_Ec_ecClasses = dtb__1398; f_Ec_ecConstraints = dtb__1399; f_Ec_ecDefTbl = dtb__1400; f_Ec_ecGlobalsTbl = dtb__1401; f_Ec_ecSolTbl = dtb__1402; f_Ec_ecDepthTbl = dtb__1403; f_Ec_ecGlobalsComplete = dtb__1404; f_Ec_ecClausesTbl = dtb__1405; f_Ec_ecCtorTbl = dtb__1406; f_Ec_ecHasLinear = dtb__1407; f_Ec_ecMetaSpans = dtb__1408; f_Ec_ecUseSpans = dtb__1409; f_Ec_ecWarnings = dtb__1410; f_Ec_ecCounters = dtb__1411; f_Ec_ecErrors = dtb__1412 } -> dtb__1403
  | _ -> failwith "DT: impossible branch"
))

# 656 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsP = (fun (ec : t_Ec) -> (((Core_dTerm.v_solsOf (v_ecSolTbl ec)) (v_ecSols ec)) (v_ecDepthTbl ec)))

# 1173 "Vuna/Compiler/Elab/Types.vuna"
let v_forceVal = (fun (ec : t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (v_ecDefTbl ec)) (v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 259 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsComplete = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1413; f_Ec_ecSols = dtb__1414; f_Ec_ecDefsRev = dtb__1415; f_Ec_ecDatas = dtb__1416; f_Ec_ecDepthOfMeta = dtb__1417; f_Ec_ecGoals = dtb__1418; f_Ec_ecInsts = dtb__1419; f_Ec_ecClasses = dtb__1420; f_Ec_ecConstraints = dtb__1421; f_Ec_ecDefTbl = dtb__1422; f_Ec_ecGlobalsTbl = dtb__1423; f_Ec_ecSolTbl = dtb__1424; f_Ec_ecDepthTbl = dtb__1425; f_Ec_ecGlobalsComplete = dtb__1426; f_Ec_ecClausesTbl = dtb__1427; f_Ec_ecCtorTbl = dtb__1428; f_Ec_ecHasLinear = dtb__1429; f_Ec_ecMetaSpans = dtb__1430; f_Ec_ecUseSpans = dtb__1431; f_Ec_ecWarnings = dtb__1432; f_Ec_ecCounters = dtb__1433; f_Ec_ecErrors = dtb__1434 } -> dtb__1426
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClausesTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1435; f_Ec_ecSols = dtb__1436; f_Ec_ecDefsRev = dtb__1437; f_Ec_ecDatas = dtb__1438; f_Ec_ecDepthOfMeta = dtb__1439; f_Ec_ecGoals = dtb__1440; f_Ec_ecInsts = dtb__1441; f_Ec_ecClasses = dtb__1442; f_Ec_ecConstraints = dtb__1443; f_Ec_ecDefTbl = dtb__1444; f_Ec_ecGlobalsTbl = dtb__1445; f_Ec_ecSolTbl = dtb__1446; f_Ec_ecDepthTbl = dtb__1447; f_Ec_ecGlobalsComplete = dtb__1448; f_Ec_ecClausesTbl = dtb__1449; f_Ec_ecCtorTbl = dtb__1450; f_Ec_ecHasLinear = dtb__1451; f_Ec_ecMetaSpans = dtb__1452; f_Ec_ecUseSpans = dtb__1453; f_Ec_ecWarnings = dtb__1454; f_Ec_ecCounters = dtb__1455; f_Ec_ecErrors = dtb__1456 } -> dtb__1449
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1457; f_Ec_ecSols = dtb__1458; f_Ec_ecDefsRev = dtb__1459; f_Ec_ecDatas = dtb__1460; f_Ec_ecDepthOfMeta = dtb__1461; f_Ec_ecGoals = dtb__1462; f_Ec_ecInsts = dtb__1463; f_Ec_ecClasses = dtb__1464; f_Ec_ecConstraints = dtb__1465; f_Ec_ecDefTbl = dtb__1466; f_Ec_ecGlobalsTbl = dtb__1467; f_Ec_ecSolTbl = dtb__1468; f_Ec_ecDepthTbl = dtb__1469; f_Ec_ecGlobalsComplete = dtb__1470; f_Ec_ecClausesTbl = dtb__1471; f_Ec_ecCtorTbl = dtb__1472; f_Ec_ecHasLinear = dtb__1473; f_Ec_ecMetaSpans = dtb__1474; f_Ec_ecUseSpans = dtb__1475; f_Ec_ecWarnings = dtb__1476; f_Ec_ecCounters = dtb__1477; f_Ec_ecErrors = dtb__1478 } -> dtb__1472
  | _ -> failwith "DT: impossible branch"
))

# 263 "Vuna/Compiler/Elab/Types.vuna"
let v_ecHasLinear = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1479; f_Ec_ecSols = dtb__1480; f_Ec_ecDefsRev = dtb__1481; f_Ec_ecDatas = dtb__1482; f_Ec_ecDepthOfMeta = dtb__1483; f_Ec_ecGoals = dtb__1484; f_Ec_ecInsts = dtb__1485; f_Ec_ecClasses = dtb__1486; f_Ec_ecConstraints = dtb__1487; f_Ec_ecDefTbl = dtb__1488; f_Ec_ecGlobalsTbl = dtb__1489; f_Ec_ecSolTbl = dtb__1490; f_Ec_ecDepthTbl = dtb__1491; f_Ec_ecGlobalsComplete = dtb__1492; f_Ec_ecClausesTbl = dtb__1493; f_Ec_ecCtorTbl = dtb__1494; f_Ec_ecHasLinear = dtb__1495; f_Ec_ecMetaSpans = dtb__1496; f_Ec_ecUseSpans = dtb__1497; f_Ec_ecWarnings = dtb__1498; f_Ec_ecCounters = dtb__1499; f_Ec_ecErrors = dtb__1500 } -> dtb__1495
  | _ -> failwith "DT: impossible branch"
))

# 265 "Vuna/Compiler/Elab/Types.vuna"
let v_ecMetaSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1501; f_Ec_ecSols = dtb__1502; f_Ec_ecDefsRev = dtb__1503; f_Ec_ecDatas = dtb__1504; f_Ec_ecDepthOfMeta = dtb__1505; f_Ec_ecGoals = dtb__1506; f_Ec_ecInsts = dtb__1507; f_Ec_ecClasses = dtb__1508; f_Ec_ecConstraints = dtb__1509; f_Ec_ecDefTbl = dtb__1510; f_Ec_ecGlobalsTbl = dtb__1511; f_Ec_ecSolTbl = dtb__1512; f_Ec_ecDepthTbl = dtb__1513; f_Ec_ecGlobalsComplete = dtb__1514; f_Ec_ecClausesTbl = dtb__1515; f_Ec_ecCtorTbl = dtb__1516; f_Ec_ecHasLinear = dtb__1517; f_Ec_ecMetaSpans = dtb__1518; f_Ec_ecUseSpans = dtb__1519; f_Ec_ecWarnings = dtb__1520; f_Ec_ecCounters = dtb__1521; f_Ec_ecErrors = dtb__1522 } -> dtb__1518
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vuna/Compiler/Elab/Types.vuna"
let v_ecUseSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1523; f_Ec_ecSols = dtb__1524; f_Ec_ecDefsRev = dtb__1525; f_Ec_ecDatas = dtb__1526; f_Ec_ecDepthOfMeta = dtb__1527; f_Ec_ecGoals = dtb__1528; f_Ec_ecInsts = dtb__1529; f_Ec_ecClasses = dtb__1530; f_Ec_ecConstraints = dtb__1531; f_Ec_ecDefTbl = dtb__1532; f_Ec_ecGlobalsTbl = dtb__1533; f_Ec_ecSolTbl = dtb__1534; f_Ec_ecDepthTbl = dtb__1535; f_Ec_ecGlobalsComplete = dtb__1536; f_Ec_ecClausesTbl = dtb__1537; f_Ec_ecCtorTbl = dtb__1538; f_Ec_ecHasLinear = dtb__1539; f_Ec_ecMetaSpans = dtb__1540; f_Ec_ecUseSpans = dtb__1541; f_Ec_ecWarnings = dtb__1542; f_Ec_ecCounters = dtb__1543; f_Ec_ecErrors = dtb__1544 } -> dtb__1541
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Elab/Types.vuna"
let v_ecWarnings = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1545; f_Ec_ecSols = dtb__1546; f_Ec_ecDefsRev = dtb__1547; f_Ec_ecDatas = dtb__1548; f_Ec_ecDepthOfMeta = dtb__1549; f_Ec_ecGoals = dtb__1550; f_Ec_ecInsts = dtb__1551; f_Ec_ecClasses = dtb__1552; f_Ec_ecConstraints = dtb__1553; f_Ec_ecDefTbl = dtb__1554; f_Ec_ecGlobalsTbl = dtb__1555; f_Ec_ecSolTbl = dtb__1556; f_Ec_ecDepthTbl = dtb__1557; f_Ec_ecGlobalsComplete = dtb__1558; f_Ec_ecClausesTbl = dtb__1559; f_Ec_ecCtorTbl = dtb__1560; f_Ec_ecHasLinear = dtb__1561; f_Ec_ecMetaSpans = dtb__1562; f_Ec_ecUseSpans = dtb__1563; f_Ec_ecWarnings = dtb__1564; f_Ec_ecCounters = dtb__1565; f_Ec_ecErrors = dtb__1566 } -> dtb__1564
  | _ -> failwith "DT: impossible branch"
))

# 935 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddWarning = (fun (ec : t_Ec) (d : Base_dDiag.t_Diagnostic) -> ((v_ecPutWarnings ec) ((B_dData_dList.v_append (v_ecWarnings ec)) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil)))))

# 271 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCounters = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1567; f_Ec_ecSols = dtb__1568; f_Ec_ecDefsRev = dtb__1569; f_Ec_ecDatas = dtb__1570; f_Ec_ecDepthOfMeta = dtb__1571; f_Ec_ecGoals = dtb__1572; f_Ec_ecInsts = dtb__1573; f_Ec_ecClasses = dtb__1574; f_Ec_ecConstraints = dtb__1575; f_Ec_ecDefTbl = dtb__1576; f_Ec_ecGlobalsTbl = dtb__1577; f_Ec_ecSolTbl = dtb__1578; f_Ec_ecDepthTbl = dtb__1579; f_Ec_ecGlobalsComplete = dtb__1580; f_Ec_ecClausesTbl = dtb__1581; f_Ec_ecCtorTbl = dtb__1582; f_Ec_ecHasLinear = dtb__1583; f_Ec_ecMetaSpans = dtb__1584; f_Ec_ecUseSpans = dtb__1585; f_Ec_ecWarnings = dtb__1586; f_Ec_ecCounters = dtb__1587; f_Ec_ecErrors = dtb__1588 } -> dtb__1587
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Elab/Types.vuna"
let v_ecErrors = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1589; f_Ec_ecSols = dtb__1590; f_Ec_ecDefsRev = dtb__1591; f_Ec_ecDatas = dtb__1592; f_Ec_ecDepthOfMeta = dtb__1593; f_Ec_ecGoals = dtb__1594; f_Ec_ecInsts = dtb__1595; f_Ec_ecClasses = dtb__1596; f_Ec_ecConstraints = dtb__1597; f_Ec_ecDefTbl = dtb__1598; f_Ec_ecGlobalsTbl = dtb__1599; f_Ec_ecSolTbl = dtb__1600; f_Ec_ecDepthTbl = dtb__1601; f_Ec_ecGlobalsComplete = dtb__1602; f_Ec_ecClausesTbl = dtb__1603; f_Ec_ecCtorTbl = dtb__1604; f_Ec_ecHasLinear = dtb__1605; f_Ec_ecMetaSpans = dtb__1606; f_Ec_ecUseSpans = dtb__1607; f_Ec_ecWarnings = dtb__1608; f_Ec_ecCounters = dtb__1609; f_Ec_ecErrors = dtb__1610 } -> dtb__1610
  | _ -> failwith "DT: impossible branch"
))

# 1006 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxItems = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1611; f_Ctx_ctxEnvF = dtb__1612; f_Ctx_ctxRefVals = dtb__1613; f_Ctx_ctxDepthF = dtb__1614; f_Ctx_ctxEnvRF = dtb__1615 } -> dtb__1611
  | _ -> failwith "DT: impossible branch"
))

# 1007 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1616; f_Ctx_ctxEnvF = dtb__1617; f_Ctx_ctxRefVals = dtb__1618; f_Ctx_ctxDepthF = dtb__1619; f_Ctx_ctxEnvRF = dtb__1620 } -> dtb__1617
  | _ -> failwith "DT: impossible branch"
))

# 1008 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefVals = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1621; f_Ctx_ctxEnvF = dtb__1622; f_Ctx_ctxRefVals = dtb__1623; f_Ctx_ctxDepthF = dtb__1624; f_Ctx_ctxEnvRF = dtb__1625 } -> dtb__1623
  | _ -> failwith "DT: impossible branch"
))

# 1011 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepthF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1626; f_Ctx_ctxEnvF = dtb__1627; f_Ctx_ctxRefVals = dtb__1628; f_Ctx_ctxDepthF = dtb__1629; f_Ctx_ctxEnvRF = dtb__1630 } -> dtb__1629
  | _ -> failwith "DT: impossible branch"
))

# 1013 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvRF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1631; f_Ctx_ctxEnvF = dtb__1632; f_Ctx_ctxRefVals = dtb__1633; f_Ctx_ctxDepthF = dtb__1634; f_Ctx_ctxEnvRF = dtb__1635 } -> dtb__1635
  | _ -> failwith "DT: impossible branch"
))

# 1180 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDatas = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1636; f_DtProgram_dtProgDefs = dtb__1637; f_DtProgram_dtProgGoals = dtb__1638; f_DtProgram_dtProgSols = dtb__1639; f_DtProgram_dtProgGlobals = dtb__1640; f_DtProgram_dtProgInsts = dtb__1641; f_DtProgram_dtProgClasses = dtb__1642; f_DtProgram_dtProgNext = dtb__1643; f_DtProgram_dtProgDepths = dtb__1644; f_DtProgram_dtProgWarnings = dtb__1645 } -> dtb__1636
  | _ -> failwith "DT: impossible branch"
))

# 1181 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDefs = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1646; f_DtProgram_dtProgDefs = dtb__1647; f_DtProgram_dtProgGoals = dtb__1648; f_DtProgram_dtProgSols = dtb__1649; f_DtProgram_dtProgGlobals = dtb__1650; f_DtProgram_dtProgInsts = dtb__1651; f_DtProgram_dtProgClasses = dtb__1652; f_DtProgram_dtProgNext = dtb__1653; f_DtProgram_dtProgDepths = dtb__1654; f_DtProgram_dtProgWarnings = dtb__1655 } -> dtb__1647
  | _ -> failwith "DT: impossible branch"
))

# 1182 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGoals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1656; f_DtProgram_dtProgDefs = dtb__1657; f_DtProgram_dtProgGoals = dtb__1658; f_DtProgram_dtProgSols = dtb__1659; f_DtProgram_dtProgGlobals = dtb__1660; f_DtProgram_dtProgInsts = dtb__1661; f_DtProgram_dtProgClasses = dtb__1662; f_DtProgram_dtProgNext = dtb__1663; f_DtProgram_dtProgDepths = dtb__1664; f_DtProgram_dtProgWarnings = dtb__1665 } -> dtb__1658
  | _ -> failwith "DT: impossible branch"
))

# 1183 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgSols = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1666; f_DtProgram_dtProgDefs = dtb__1667; f_DtProgram_dtProgGoals = dtb__1668; f_DtProgram_dtProgSols = dtb__1669; f_DtProgram_dtProgGlobals = dtb__1670; f_DtProgram_dtProgInsts = dtb__1671; f_DtProgram_dtProgClasses = dtb__1672; f_DtProgram_dtProgNext = dtb__1673; f_DtProgram_dtProgDepths = dtb__1674; f_DtProgram_dtProgWarnings = dtb__1675 } -> dtb__1669
  | _ -> failwith "DT: impossible branch"
))

# 1184 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGlobals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1676; f_DtProgram_dtProgDefs = dtb__1677; f_DtProgram_dtProgGoals = dtb__1678; f_DtProgram_dtProgSols = dtb__1679; f_DtProgram_dtProgGlobals = dtb__1680; f_DtProgram_dtProgInsts = dtb__1681; f_DtProgram_dtProgClasses = dtb__1682; f_DtProgram_dtProgNext = dtb__1683; f_DtProgram_dtProgDepths = dtb__1684; f_DtProgram_dtProgWarnings = dtb__1685 } -> dtb__1680
  | _ -> failwith "DT: impossible branch"
))

# 1185 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgInsts = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1686; f_DtProgram_dtProgDefs = dtb__1687; f_DtProgram_dtProgGoals = dtb__1688; f_DtProgram_dtProgSols = dtb__1689; f_DtProgram_dtProgGlobals = dtb__1690; f_DtProgram_dtProgInsts = dtb__1691; f_DtProgram_dtProgClasses = dtb__1692; f_DtProgram_dtProgNext = dtb__1693; f_DtProgram_dtProgDepths = dtb__1694; f_DtProgram_dtProgWarnings = dtb__1695 } -> dtb__1691
  | _ -> failwith "DT: impossible branch"
))

# 1186 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgClasses = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1696; f_DtProgram_dtProgDefs = dtb__1697; f_DtProgram_dtProgGoals = dtb__1698; f_DtProgram_dtProgSols = dtb__1699; f_DtProgram_dtProgGlobals = dtb__1700; f_DtProgram_dtProgInsts = dtb__1701; f_DtProgram_dtProgClasses = dtb__1702; f_DtProgram_dtProgNext = dtb__1703; f_DtProgram_dtProgDepths = dtb__1704; f_DtProgram_dtProgWarnings = dtb__1705 } -> dtb__1702
  | _ -> failwith "DT: impossible branch"
))

# 1187 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgNext = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1706; f_DtProgram_dtProgDefs = dtb__1707; f_DtProgram_dtProgGoals = dtb__1708; f_DtProgram_dtProgSols = dtb__1709; f_DtProgram_dtProgGlobals = dtb__1710; f_DtProgram_dtProgInsts = dtb__1711; f_DtProgram_dtProgClasses = dtb__1712; f_DtProgram_dtProgNext = dtb__1713; f_DtProgram_dtProgDepths = dtb__1714; f_DtProgram_dtProgWarnings = dtb__1715 } -> dtb__1713
  | _ -> failwith "DT: impossible branch"
))

# 1188 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDepths = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1716; f_DtProgram_dtProgDefs = dtb__1717; f_DtProgram_dtProgGoals = dtb__1718; f_DtProgram_dtProgSols = dtb__1719; f_DtProgram_dtProgGlobals = dtb__1720; f_DtProgram_dtProgInsts = dtb__1721; f_DtProgram_dtProgClasses = dtb__1722; f_DtProgram_dtProgNext = dtb__1723; f_DtProgram_dtProgDepths = dtb__1724; f_DtProgram_dtProgWarnings = dtb__1725 } -> dtb__1724
  | _ -> failwith "DT: impossible branch"
))

# 1190 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgWarnings = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1726; f_DtProgram_dtProgDefs = dtb__1727; f_DtProgram_dtProgGoals = dtb__1728; f_DtProgram_dtProgSols = dtb__1729; f_DtProgram_dtProgGlobals = dtb__1730; f_DtProgram_dtProgInsts = dtb__1731; f_DtProgram_dtProgClasses = dtb__1732; f_DtProgram_dtProgNext = dtb__1733; f_DtProgram_dtProgDepths = dtb__1734; f_DtProgram_dtProgWarnings = dtb__1735 } -> dtb__1735
  | _ -> failwith "DT: impossible branch"
))
