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
and t_ConstraintStore = { f_ConstraintStore_csPending : t_Constraint B_dContainer_dQueue.t_Queue; f_ConstraintStore_csNextId : int; f_ConstraintStore_csTried : (int, int) B_dContainer_dHashMap.t_HashMap; f_ConstraintStore_csPassNext : int; f_ConstraintStore_csPassSols : int; f_ConstraintStore_csCtorIndexComplete : bool }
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
let v_instStoreEmpty = { f_InstStore_instsList = B_dData_dList.C_List_Nil; f_InstStore_instsByFamily = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil) }

# 178 "Vuna/Compiler/Elab/Types.vuna"
let v_instStorePush = (fun (store : t_InstStore) (i : t_DtInst) -> (let fam = (v_instFamilyOf i) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> dtb__69
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in { f_InstStore_instsList = ((B_dData_dList.v_append (store).f_InstStore_instsList) (B_dData_dList.C_List__x58__x58_ (i, B_dData_dList.C_List_Nil))); f_InstStore_instsByFamily = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) fam) ((B_dData_dList.v_append bucket) (B_dData_dList.C_List__x58__x58_ (i, B_dData_dList.C_List_Nil)))) (store).f_InstStore_instsByFamily) })))

# 173 "Vuna/Compiler/Elab/Types.vuna"
let rec v_instStoreOf = (fun (mc0 : t_DtInst B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> ((v_instStorePush (v_instStoreOf dtb__71)) dtb__70)
  | B_dData_dList.C_List_Nil -> v_instStoreEmpty
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Elab/Types.vuna"
let v_instStoreFamily = (fun (store : t_InstStore) (fam : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) fam) (store).f_InstStore_instsByFamily) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> dtb__72
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Elab/Types.vuna"
let v_csEmpty = { f_ConstraintStore_csPending = B_dContainer_dQueue.v_empty; f_ConstraintStore_csNextId = 0; f_ConstraintStore_csTried = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_ConstraintStore_csPassNext = (0 - 1); f_ConstraintStore_csPassSols = (0 - 1); f_ConstraintStore_csCtorIndexComplete = false }

# 276 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutNext = (fun (ec : t_Ec) (n : int) -> { ec with f_Ec_ecNext = n })

# 279 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutClausesTbl = (fun (ec : t_Ec) (ctbl2 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecClausesTbl = ctbl2 })

# 283 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefs = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__73; f_Ec_ecSols = dtb__74; f_Ec_ecDefsRev = dtb__75; f_Ec_ecDatas = dtb__76; f_Ec_ecDepthOfMeta = dtb__77; f_Ec_ecGoals = dtb__78; f_Ec_ecInsts = dtb__79; f_Ec_ecClasses = dtb__80; f_Ec_ecConstraints = dtb__81; f_Ec_ecDefTbl = dtb__82; f_Ec_ecGlobalsTbl = dtb__83; f_Ec_ecSolTbl = dtb__84; f_Ec_ecDepthTbl = dtb__85; f_Ec_ecGlobalsComplete = dtb__86; f_Ec_ecClausesTbl = dtb__87; f_Ec_ecCtorTbl = dtb__88; f_Ec_ecHasLinear = dtb__89; f_Ec_ecMetaSpans = dtb__90; f_Ec_ecUseSpans = dtb__91; f_Ec_ecWarnings = dtb__92; f_Ec_ecCounters = dtb__93; f_Ec_ecErrors = dtb__94 } -> (B_dData_dList.v_reverse dtb__75)
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutGlobalsTbl = (fun (ec : t_Ec) (gtbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecGlobalsTbl = gtbl2 })

# 297 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSetGlobalsComplete = (fun (ec : t_Ec) (g : bool) -> { ec with f_Ec_ecGlobalsComplete = g })

# 303 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstList = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__95; f_Ec_ecSols = dtb__96; f_Ec_ecDefsRev = dtb__97; f_Ec_ecDatas = dtb__98; f_Ec_ecDepthOfMeta = dtb__99; f_Ec_ecGoals = dtb__100; f_Ec_ecInsts = dtb__101; f_Ec_ecClasses = dtb__102; f_Ec_ecConstraints = dtb__103; f_Ec_ecDefTbl = dtb__104; f_Ec_ecGlobalsTbl = dtb__105; f_Ec_ecSolTbl = dtb__106; f_Ec_ecDepthTbl = dtb__107; f_Ec_ecGlobalsComplete = dtb__108; f_Ec_ecClausesTbl = dtb__109; f_Ec_ecCtorTbl = dtb__110; f_Ec_ecHasLinear = dtb__111; f_Ec_ecMetaSpans = dtb__112; f_Ec_ecUseSpans = dtb__113; f_Ec_ecWarnings = dtb__114; f_Ec_ecCounters = dtb__115; f_Ec_ecErrors = dtb__116 } -> (dtb__101).f_InstStore_instsList
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsFamily = (fun (mc0 : t_Ec) (mc1 : string) -> (match mc0 with
  | { f_Ec_ecNext = dtb__117; f_Ec_ecSols = dtb__118; f_Ec_ecDefsRev = dtb__119; f_Ec_ecDatas = dtb__120; f_Ec_ecDepthOfMeta = dtb__121; f_Ec_ecGoals = dtb__122; f_Ec_ecInsts = dtb__123; f_Ec_ecClasses = dtb__124; f_Ec_ecConstraints = dtb__125; f_Ec_ecDefTbl = dtb__126; f_Ec_ecGlobalsTbl = dtb__127; f_Ec_ecSolTbl = dtb__128; f_Ec_ecDepthTbl = dtb__129; f_Ec_ecGlobalsComplete = dtb__130; f_Ec_ecClausesTbl = dtb__131; f_Ec_ecCtorTbl = dtb__132; f_Ec_ecHasLinear = dtb__133; f_Ec_ecMetaSpans = dtb__134; f_Ec_ecUseSpans = dtb__135; f_Ec_ecWarnings = dtb__136; f_Ec_ecCounters = dtb__137; f_Ec_ecErrors = dtb__138 } -> ((v_instStoreFamily dtb__123) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 325 "Vuna/Compiler/Elab/Types.vuna"
let rec v_bucketCount = (fun (mc0 : (string, t_DtInst B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__139, dtb__140) -> ((B_dData_dList.v_length (B_dData_dPair.v_secondOf dtb__139)) + (v_bucketCount dtb__140))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 337 "Vuna/Compiler/Elab/Types.vuna"
let rec v_instNamesEq = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__141, dtb__142) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__143, dtb__144) -> (if (dtb__141 = dtb__143) then ((v_instNamesEq dtb__142) dtb__144) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Elab/Types.vuna"
let rec v_hasInstKey = (fun (mc0 : string) (mc1 : t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__147, dtb__148) -> (if ((dtb__147).f_DtInst_dtInstKey = mc0) then true else ((v_hasInstKey mc0) dtb__148))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vuna/Compiler/Elab/Types.vuna"
let rec v_hasInstSym = (fun (mc0 : string) (mc1 : t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (if ((dtb__149).f_DtInst_dtInstSym = mc0) then true else ((v_hasInstSym mc0) dtb__150))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 367 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutConstraints = (fun (ec : t_Ec) (cons2 : t_ConstraintStore) -> { ec with f_Ec_ecConstraints = cons2 })

# 442 "Vuna/Compiler/Elab/Types.vuna"
let v_ecEmpty = { f_Ec_ecNext = 0; f_Ec_ecSols = B_dData_dList.C_List_Nil; f_Ec_ecDefsRev = B_dData_dList.C_List_Nil; f_Ec_ecDatas = B_dData_dList.C_List_Nil; f_Ec_ecDepthOfMeta = B_dData_dList.C_List_Nil; f_Ec_ecGoals = B_dData_dList.C_List_Nil; f_Ec_ecInsts = v_instStoreEmpty; f_Ec_ecClasses = B_dData_dList.C_List_Nil; f_Ec_ecConstraints = v_csEmpty; f_Ec_ecDefTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecGlobalsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecSolTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Ec_ecDepthTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Ec_ecGlobalsComplete = false; f_Ec_ecClausesTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecCtorTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); f_Ec_ecHasLinear = false; f_Ec_ecMetaSpans = B_dData_dList.C_List_Nil; f_Ec_ecUseSpans = B_dData_dList.C_List_Nil; f_Ec_ecWarnings = B_dData_dList.C_List_Nil; f_Ec_ecCounters = B_dData_dList.C_List_Nil; f_Ec_ecErrors = B_dData_dList.C_List_Nil }

# 519 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_prefixUntilId = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (match dtb__151 with
  | { B_dData_dPair.f_Pair_first = dtb__153; B_dData_dPair.f_Pair_second = dtb__154 } -> (if (dtb__153 = mc0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__153; B_dData_dPair.f_Pair_second = dtb__154 }, ((v_prefixUntilId mc0) dtb__152))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 515 "Vuna/Compiler/Elab/Types.vuna"
let v_solsDelta = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (match dtb__155 with
  | { B_dData_dPair.f_Pair_first = dtb__157; B_dData_dPair.f_Pair_second = dtb__158 } -> ((v_prefixUntilId dtb__157) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutMetaSpans = (fun (ec : t_Ec) (mspans2 : (int, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> { ec with f_Ec_ecMetaSpans = mspans2 })

# 578 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutUseSpans = (fun (ec : t_Ec) (uspans2 : (string, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> { ec with f_Ec_ecUseSpans = uspans2 })

# 584 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutWarnings = (fun (ec : t_Ec) (warnings2 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> { ec with f_Ec_ecWarnings = warnings2 })

# 623 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepth = (fun (ctx : t_Ctx) -> (ctx).f_Ctx_ctxDepthF)

# 626 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBind = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__159; f_Ctx_ctxEnvF = dtb__160; f_Ctx_ctxRefVals = dtb__161; f_Ctx_ctxDepthF = dtb__162; f_Ctx_ctxEnvRF = dtb__163 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__162, B_dData_dList.C_List_Nil)))) in { f_Ctx_ctxItems = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }, dtb__159)); f_Ctx_ctxEnvF = (B_dData_dList.C_List__x58__x58_ (v, dtb__160)); f_Ctx_ctxRefVals = dtb__161; f_Ctx_ctxDepthF = (dtb__162 + 1); f_Ctx_ctxEnvRF = (B_dData_dList.C_List__x58__x58_ (v, dtb__163)) })
  | _ -> failwith "DT: impossible branch"
))

# 633 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBindValue = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__164; f_Ctx_ctxEnvF = dtb__165; f_Ctx_ctxRefVals = dtb__166; f_Ctx_ctxDepthF = dtb__167; f_Ctx_ctxEnvRF = dtb__168 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__167, B_dData_dList.C_List_Nil)))) in { f_Ctx_ctxItems = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = ((Core_dEval.v_quote dtb__167) mc1) }, dtb__164)); f_Ctx_ctxEnvF = (B_dData_dList.C_List__x58__x58_ (v, dtb__165)); f_Ctx_ctxRefVals = dtb__166; f_Ctx_ctxDepthF = (dtb__167 + 1); f_Ctx_ctxEnvRF = (B_dData_dList.C_List__x58__x58_ (v, dtb__168)) })
  | _ -> failwith "DT: impossible branch"
))

# 646 "Vuna/Compiler/Elab/Types.vuna"
let rec v_ctxLookupAt = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (match dtb__169 with
  | { B_dData_dPair.f_Pair_first = dtb__171; B_dData_dPair.f_Pair_second = dtb__172 } -> (if (dtb__171 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = dtb__172 })) else (((v_ctxLookupAt mc0) dtb__170) (mc2 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 651 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxLookup = (fun (name : string) (ctx : t_Ctx) -> (((v_ctxLookupAt name) (ctx).f_Ctx_ctxItems) 0))

# 660 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_ctxEnvAt = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (match dtb__173 with
  | { B_dData_dPair.f_Pair_first = dtb__175; B_dData_dPair.f_Pair_second = dtb__176 } -> (B_dData_dList.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__175, ((mc2 - mc1) - 1), B_dData_dList.C_List_Nil)))), (((v_ctxEnvAt dtb__174) (mc1 + 1)) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 667 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnv = (fun (mc0 : t_Ctx) -> (match mc0 with
  | { f_Ctx_ctxItems = dtb__177; f_Ctx_ctxEnvF = dtb__178; f_Ctx_ctxRefVals = dtb__179; f_Ctx_ctxDepthF = dtb__180; f_Ctx_ctxEnvRF = dtb__181 } -> dtb__178
  | _ -> failwith "DT: impossible branch"
))

# 671 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvRefined = (fun (ctx : t_Ctx) -> (ctx).f_Ctx_ctxEnvRF)

# 724 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineLookup = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (match dtb__182 with
  | { B_dData_dPair.f_Pair_first = dtb__184; B_dData_dPair.f_Pair_second = dtb__185 } -> (if (dtb__184 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__185)) else ((v_refineLookup mc0) dtb__183))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 677 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineValue = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> (if (mc1 <= 0) then mc2 else (match mc2 with
  | Core_dTerm.C_Value_VNeutral (dtb__186) -> (match dtb__186 with
  | Core_dTerm.C_Neutral_NVar (dtb__187, dtb__188, dtb__189) -> (let sp2 = ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__189) in (match ((v_refineLookup dtb__188) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> ((Core_dEval.v_applySpine (((v_refineValue mc0) (mc1 - 1)) dtb__190)) sp2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__187, dtb__188, sp2))))
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Neutral_NGlobal (dtb__191, dtb__192) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__191, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__192)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__193, dtb__194) -> (Core_dTerm.C_Value_VCon (dtb__193, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__194)))
  | Core_dTerm.C_Value_VApp (dtb__195, dtb__196) -> (Core_dTerm.C_Value_VApp ((((v_refineValue mc0) (mc1 - 1)) dtb__195), (((v_refineValue mc0) (mc1 - 1)) dtb__196)))
  | Core_dTerm.C_Value_VCase (dtb__197, dtb__198) -> (Core_dTerm.C_Value_VCase ((((v_refineValue mc0) (mc1 - 1)) dtb__197), ((B_dData_dList.v_map ((v_refineAlt mc0) (mc1 - 1))) dtb__198)))
  | Core_dTerm.C_Value_VProj (dtb__199, dtb__200, dtb__201, dtb__202, dtb__203) -> (((((((v_refineProj mc0) (mc1 - 1)) (((v_refineValue mc0) (mc1 - 1)) dtb__199)) dtb__200) dtb__201) dtb__202) dtb__203)
  | Core_dTerm.C_Value_VIf (dtb__204, dtb__205, dtb__206) -> (Core_dTerm.C_Value_VIf ((((v_refineValue mc0) (mc1 - 1)) dtb__204), (((v_refineValue mc0) (mc1 - 1)) dtb__205), (((v_refineValue mc0) (mc1 - 1)) dtb__206)))
  | Core_dTerm.C_Value_VMeta (dtb__207, dtb__208) -> (Core_dTerm.C_Value_VMeta (dtb__207, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__208)))
  | Core_dTerm.C_Value_VType (dtb__209) -> mc2
  | Core_dTerm.C_Value_VPi (dtb__210, dtb__211, dtb__212, dtb__213, dtb__214) -> mc2
  | Core_dTerm.C_Value_VLam (dtb__215, dtb__216, dtb__217) -> mc2
  | Core_dTerm.C_Value_VInt (dtb__218) -> mc2
  | Core_dTerm.C_Value_VNat (dtb__219) -> mc2
  | Core_dTerm.C_Value_VStr (dtb__220) -> mc2
  | Core_dTerm.C_Value_VBool (dtb__221) -> mc2
  | Core_dTerm.C_Value_VFloat (dtb__222) -> mc2
  | _ -> failwith "DT: impossible branch"
))
))
# 710 "Vuna/Compiler/Elab/Types.vuna"
and v_refineAlt = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_VCaseAlt) -> (match mc2 with
  | { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__223; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__224; Core_dTerm.f_VCaseAlt_vCaseAltClosure = dtb__225 } -> (match dtb__225 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__226; Core_dTerm.f_Closure_closureBody = dtb__227 } -> { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__223; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__224; Core_dTerm.f_VCaseAlt_vCaseAltClosure = { Core_dTerm.f_Closure_closureEnv = ((B_dData_dList.v_map ((v_refineValue mc0) mc1)) dtb__226); Core_dTerm.f_Closure_closureBody = dtb__227 } }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 717 "Vuna/Compiler/Elab/Types.vuna"
and v_refineProj = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : string) (mc4 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : int) (mc6 : int) -> (match mc2 with
  | Core_dTerm.C_Value_VCon (dtb__228, dtb__229) -> (match ((Core_dEval.v_argAt mc5) dtb__229) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__230) -> (((v_refineValue mc0) mc1) dtb__230)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj ((Core_dTerm.C_Value_VCon (dtb__228, dtb__229)), mc3, mc4, mc5, mc6))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (mc2, mc3, mc4, mc5, mc6))
))

# 655 "Vuna/Compiler/Elab/Types.vuna"
let v_refinedEnv = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> ((B_dData_dList.v_map ((v_refineValue mc0) Core_dTerm.v_defaultFuel)) mc1)
))

# 640 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefine = (fun (mc0 : t_Ctx) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | { f_Ctx_ctxItems = dtb__231; f_Ctx_ctxEnvF = dtb__232; f_Ctx_ctxRefVals = dtb__233; f_Ctx_ctxDepthF = dtb__234; f_Ctx_ctxEnvRF = dtb__235 } -> (let refs2 = ((B_dData_dList.v_append dtb__233) mc1) in { f_Ctx_ctxItems = dtb__231; f_Ctx_ctxEnvF = dtb__232; f_Ctx_ctxRefVals = refs2; f_Ctx_ctxDepthF = dtb__234; f_Ctx_ctxEnvRF = ((v_refinedEnv refs2) dtb__232) })
  | _ -> failwith "DT: impossible branch"
))

# 729 "Vuna/Compiler/Elab/Types.vuna"
let v_evalCtx = (fun (ctx : t_Ctx) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval (v_ctxEnvRefined ctx)) ty))

# 734 "Vuna/Compiler/Elab/Types.vuna"
let v_varTypeValue = (fun (ctx : t_Ctx) (idx : int) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval (v_ctxEnvRefined ctx)) (((Core_dTerm.v_shift 0) (idx + 1)) ty)))

# 737 "Vuna/Compiler/Elab/Types.vuna"
let v_emptyCtx = { f_Ctx_ctxItems = B_dData_dList.C_List_Nil; f_Ctx_ctxEnvF = B_dData_dList.C_List_Nil; f_Ctx_ctxRefVals = B_dData_dList.C_List_Nil; f_Ctx_ctxDepthF = 0; f_Ctx_ctxEnvRF = B_dData_dList.C_List_Nil }

# 743 "Vuna/Compiler/Elab/Types.vuna"
let v_errAt = (fun (sp : Base_dSource.t_Span) (msg : string) -> ((Base_dDiag.v_rawAt sp) msg))

# 777 "Vuna/Compiler/Elab/Types.vuna"
let v_solsToTbl = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) sols) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil)))

# 780 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutDefTbl = (fun (ec : t_Ec) (deftbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecDefTbl = deftbl2 })

# 65 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorName = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__236; f_DtCtor_dtCtorFamily = dtb__237; f_DtCtor_dtCtorTelescope = dtb__238; f_DtCtor_dtCtorType = dtb__239; f_DtCtor_dtCtorSpan = dtb__240 } -> dtb__236
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorFamily = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__241; f_DtCtor_dtCtorFamily = dtb__242; f_DtCtor_dtCtorTelescope = dtb__243; f_DtCtor_dtCtorType = dtb__244; f_DtCtor_dtCtorSpan = dtb__245 } -> dtb__242
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorTelescope = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__246; f_DtCtor_dtCtorFamily = dtb__247; f_DtCtor_dtCtorTelescope = dtb__248; f_DtCtor_dtCtorType = dtb__249; f_DtCtor_dtCtorSpan = dtb__250 } -> dtb__248
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorType = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__251; f_DtCtor_dtCtorFamily = dtb__252; f_DtCtor_dtCtorTelescope = dtb__253; f_DtCtor_dtCtorType = dtb__254; f_DtCtor_dtCtorSpan = dtb__255 } -> dtb__254
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorSpan = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__256; f_DtCtor_dtCtorFamily = dtb__257; f_DtCtor_dtCtorTelescope = dtb__258; f_DtCtor_dtCtorType = dtb__259; f_DtCtor_dtCtorSpan = dtb__260 } -> dtb__260
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldName = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__261; f_DtFieldMeta_dtFieldIndex = dtb__262; f_DtFieldMeta_dtFieldType = dtb__263 } -> dtb__261
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldIndex = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__264; f_DtFieldMeta_dtFieldIndex = dtb__265; f_DtFieldMeta_dtFieldType = dtb__266 } -> dtb__265
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldType = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__267; f_DtFieldMeta_dtFieldIndex = dtb__268; f_DtFieldMeta_dtFieldType = dtb__269 } -> dtb__269
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataName = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__270; f_DtData_dtDataParams = dtb__271; f_DtData_dtDataCtors = dtb__272; f_DtData_dtDataKind = dtb__273; f_DtData_dtDataViaClasses = dtb__274; f_DtData_dtDataLinear = dtb__275; f_DtData_dtDataNewtype = dtb__276; f_DtData_dtDataFields = dtb__277; f_DtData_dtDataIsRecord = dtb__278 } -> dtb__270
  | _ -> failwith "DT: impossible branch"
))

# 525 "Vuna/Compiler/Elab/Types.vuna"
let rec v_memDataNameIn = (fun (mc0 : string) (mc1 : t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__279, dtb__280) -> (if ((v_dtDataName dtb__279) = mc0) then true else ((v_memDataNameIn mc0) dtb__280))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataParams = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__281; f_DtData_dtDataParams = dtb__282; f_DtData_dtDataCtors = dtb__283; f_DtData_dtDataKind = dtb__284; f_DtData_dtDataViaClasses = dtb__285; f_DtData_dtDataLinear = dtb__286; f_DtData_dtDataNewtype = dtb__287; f_DtData_dtDataFields = dtb__288; f_DtData_dtDataIsRecord = dtb__289 } -> dtb__282
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataCtors = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__290; f_DtData_dtDataParams = dtb__291; f_DtData_dtDataCtors = dtb__292; f_DtData_dtDataKind = dtb__293; f_DtData_dtDataViaClasses = dtb__294; f_DtData_dtDataLinear = dtb__295; f_DtData_dtDataNewtype = dtb__296; f_DtData_dtDataFields = dtb__297; f_DtData_dtDataIsRecord = dtb__298 } -> dtb__292
  | _ -> failwith "DT: impossible branch"
))

# 562 "Vuna/Compiler/Elab/Types.vuna"
let v_dataCtorPairs = (fun (d : t_DtData) -> ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dPair.f_Pair_first = (v_dtCtorName c); B_dData_dPair.f_Pair_second = c })) (v_dtDataCtors d)))

# 559 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorTblOfDatas = (fun (datas : t_DtData B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_concatMap v_dataCtorPairs) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 85 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataKind = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__299; f_DtData_dtDataParams = dtb__300; f_DtData_dtDataCtors = dtb__301; f_DtData_dtDataKind = dtb__302; f_DtData_dtDataViaClasses = dtb__303; f_DtData_dtDataLinear = dtb__304; f_DtData_dtDataNewtype = dtb__305; f_DtData_dtDataFields = dtb__306; f_DtData_dtDataIsRecord = dtb__307 } -> dtb__302
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataViaClasses = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__308; f_DtData_dtDataParams = dtb__309; f_DtData_dtDataCtors = dtb__310; f_DtData_dtDataKind = dtb__311; f_DtData_dtDataViaClasses = dtb__312; f_DtData_dtDataLinear = dtb__313; f_DtData_dtDataNewtype = dtb__314; f_DtData_dtDataFields = dtb__315; f_DtData_dtDataIsRecord = dtb__316 } -> dtb__312
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataLinear = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__317; f_DtData_dtDataParams = dtb__318; f_DtData_dtDataCtors = dtb__319; f_DtData_dtDataKind = dtb__320; f_DtData_dtDataViaClasses = dtb__321; f_DtData_dtDataLinear = dtb__322; f_DtData_dtDataNewtype = dtb__323; f_DtData_dtDataFields = dtb__324; f_DtData_dtDataIsRecord = dtb__325 } -> dtb__322
  | _ -> failwith "DT: impossible branch"
))

# 599 "Vuna/Compiler/Elab/Types.vuna"
let rec v_datasHaveLinear = (fun (mc0 : t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__326, dtb__327) -> (if (v_dtDataLinear dtb__326) then true else (v_datasHaveLinear dtb__327))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataNewtype = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__328; f_DtData_dtDataParams = dtb__329; f_DtData_dtDataCtors = dtb__330; f_DtData_dtDataKind = dtb__331; f_DtData_dtDataViaClasses = dtb__332; f_DtData_dtDataLinear = dtb__333; f_DtData_dtDataNewtype = dtb__334; f_DtData_dtDataFields = dtb__335; f_DtData_dtDataIsRecord = dtb__336 } -> dtb__334
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataFields = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__337; f_DtData_dtDataParams = dtb__338; f_DtData_dtDataCtors = dtb__339; f_DtData_dtDataKind = dtb__340; f_DtData_dtDataViaClasses = dtb__341; f_DtData_dtDataLinear = dtb__342; f_DtData_dtDataNewtype = dtb__343; f_DtData_dtDataFields = dtb__344; f_DtData_dtDataIsRecord = dtb__345 } -> dtb__344
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataIsRecord = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__346; f_DtData_dtDataParams = dtb__347; f_DtData_dtDataCtors = dtb__348; f_DtData_dtDataKind = dtb__349; f_DtData_dtDataViaClasses = dtb__350; f_DtData_dtDataLinear = dtb__351; f_DtData_dtDataNewtype = dtb__352; f_DtData_dtDataFields = dtb__353; f_DtData_dtDataIsRecord = dtb__354 } -> dtb__354
  | _ -> failwith "DT: impossible branch"
))

# 102 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalMeta = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__355; f_DtGoal_dtGoalSpan = dtb__356; f_DtGoal_dtGoalType = dtb__357; f_DtGoal_dtGoalCtx = dtb__358; f_DtGoal_dtGoalName = dtb__359 } -> dtb__355
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalSpan = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__360; f_DtGoal_dtGoalSpan = dtb__361; f_DtGoal_dtGoalType = dtb__362; f_DtGoal_dtGoalCtx = dtb__363; f_DtGoal_dtGoalName = dtb__364 } -> dtb__361
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalType = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__365; f_DtGoal_dtGoalSpan = dtb__366; f_DtGoal_dtGoalType = dtb__367; f_DtGoal_dtGoalCtx = dtb__368; f_DtGoal_dtGoalName = dtb__369 } -> dtb__367
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalCtx = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__370; f_DtGoal_dtGoalSpan = dtb__371; f_DtGoal_dtGoalType = dtb__372; f_DtGoal_dtGoalCtx = dtb__373; f_DtGoal_dtGoalName = dtb__374 } -> dtb__373
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalName = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__375; f_DtGoal_dtGoalSpan = dtb__376; f_DtGoal_dtGoalType = dtb__377; f_DtGoal_dtGoalCtx = dtb__378; f_DtGoal_dtGoalName = dtb__379 } -> dtb__379
  | _ -> failwith "DT: impossible branch"
))

# 110 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassName = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__380; f_DtClass_dtClassParams = dtb__381; f_DtClass_dtClassSupers = dtb__382; f_DtClass_dtClassMethods = dtb__383; f_DtClass_dtClassFieldTys = dtb__384; f_DtClass_dtClassMethodSpans = dtb__385 } -> dtb__380
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassParams = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__386; f_DtClass_dtClassParams = dtb__387; f_DtClass_dtClassSupers = dtb__388; f_DtClass_dtClassMethods = dtb__389; f_DtClass_dtClassFieldTys = dtb__390; f_DtClass_dtClassMethodSpans = dtb__391 } -> dtb__387
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassSupers = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__392; f_DtClass_dtClassParams = dtb__393; f_DtClass_dtClassSupers = dtb__394; f_DtClass_dtClassMethods = dtb__395; f_DtClass_dtClassFieldTys = dtb__396; f_DtClass_dtClassMethodSpans = dtb__397 } -> dtb__394
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethods = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__398; f_DtClass_dtClassParams = dtb__399; f_DtClass_dtClassSupers = dtb__400; f_DtClass_dtClassMethods = dtb__401; f_DtClass_dtClassFieldTys = dtb__402; f_DtClass_dtClassMethodSpans = dtb__403 } -> dtb__401
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassFieldTys = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__404; f_DtClass_dtClassParams = dtb__405; f_DtClass_dtClassSupers = dtb__406; f_DtClass_dtClassMethods = dtb__407; f_DtClass_dtClassFieldTys = dtb__408; f_DtClass_dtClassMethodSpans = dtb__409 } -> dtb__408
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethodSpans = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__410; f_DtClass_dtClassParams = dtb__411; f_DtClass_dtClassSupers = dtb__412; f_DtClass_dtClassMethods = dtb__413; f_DtClass_dtClassFieldTys = dtb__414; f_DtClass_dtClassMethodSpans = dtb__415 } -> dtb__415
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstName = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__416; f_DtInst_dtInstSym = dtb__417; f_DtInst_dtInstKey = dtb__418; f_DtInst_dtInstTele = dtb__419; f_DtInst_dtInstCtx = dtb__420; f_DtInst_dtInstHead = dtb__421; f_DtInst_dtInstSpan = dtb__422 } -> dtb__416
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSym = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__423; f_DtInst_dtInstSym = dtb__424; f_DtInst_dtInstKey = dtb__425; f_DtInst_dtInstTele = dtb__426; f_DtInst_dtInstCtx = dtb__427; f_DtInst_dtInstHead = dtb__428; f_DtInst_dtInstSpan = dtb__429 } -> dtb__424
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vuna/Compiler/Elab/Types.vuna"
let rec v_allBucketsMatch = (fun (mc0 : t_DtInst B_dData_dList.t_List) (mc1 : (string, t_DtInst B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__430, dtb__431) -> (match dtb__430 with
  | { B_dData_dPair.f_Pair_first = dtb__432; B_dData_dPair.f_Pair_second = dtb__433 } -> (if ((v_instNamesEq ((B_dData_dList.v_map v_dtInstSym) dtb__433)) ((B_dData_dList.v_map v_dtInstSym) ((B_dData_dList.v_filter (fun (i : t_DtInst) -> ((v_instFamilyOf i) = dtb__432))) mc0))) then ((v_allBucketsMatch mc0) dtb__431) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 317 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsAudit = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__434; f_Ec_ecSols = dtb__435; f_Ec_ecDefsRev = dtb__436; f_Ec_ecDatas = dtb__437; f_Ec_ecDepthOfMeta = dtb__438; f_Ec_ecGoals = dtb__439; f_Ec_ecInsts = dtb__440; f_Ec_ecClasses = dtb__441; f_Ec_ecConstraints = dtb__442; f_Ec_ecDefTbl = dtb__443; f_Ec_ecGlobalsTbl = dtb__444; f_Ec_ecSolTbl = dtb__445; f_Ec_ecDepthTbl = dtb__446; f_Ec_ecGlobalsComplete = dtb__447; f_Ec_ecClausesTbl = dtb__448; f_Ec_ecCtorTbl = dtb__449; f_Ec_ecHasLinear = dtb__450; f_Ec_ecMetaSpans = dtb__451; f_Ec_ecUseSpans = dtb__452; f_Ec_ecWarnings = dtb__453; f_Ec_ecCounters = dtb__454; f_Ec_ecErrors = dtb__455 } -> (let pairs = (B_dContainer_dHashMap.v_toList (dtb__440).f_InstStore_instsByFamily) in (let list = (dtb__440).f_InstStore_instsList in (if ((v_bucketCount pairs) = (B_dData_dList.v_length list)) then ((v_allBucketsMatch list) pairs) else false)))
  | _ -> failwith "DT: impossible branch"
))

# 129 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstKey = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__456; f_DtInst_dtInstSym = dtb__457; f_DtInst_dtInstKey = dtb__458; f_DtInst_dtInstTele = dtb__459; f_DtInst_dtInstCtx = dtb__460; f_DtInst_dtInstHead = dtb__461; f_DtInst_dtInstSpan = dtb__462 } -> dtb__458
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstTele = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__463; f_DtInst_dtInstSym = dtb__464; f_DtInst_dtInstKey = dtb__465; f_DtInst_dtInstTele = dtb__466; f_DtInst_dtInstCtx = dtb__467; f_DtInst_dtInstHead = dtb__468; f_DtInst_dtInstSpan = dtb__469 } -> dtb__466
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstCtx = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__470; f_DtInst_dtInstSym = dtb__471; f_DtInst_dtInstKey = dtb__472; f_DtInst_dtInstTele = dtb__473; f_DtInst_dtInstCtx = dtb__474; f_DtInst_dtInstHead = dtb__475; f_DtInst_dtInstSpan = dtb__476 } -> dtb__474
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstHead = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__477; f_DtInst_dtInstSym = dtb__478; f_DtInst_dtInstKey = dtb__479; f_DtInst_dtInstTele = dtb__480; f_DtInst_dtInstCtx = dtb__481; f_DtInst_dtInstHead = dtb__482; f_DtInst_dtInstSpan = dtb__483 } -> dtb__482
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSpan = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__484; f_DtInst_dtInstSym = dtb__485; f_DtInst_dtInstKey = dtb__486; f_DtInst_dtInstTele = dtb__487; f_DtInst_dtInstCtx = dtb__488; f_DtInst_dtInstHead = dtb__489; f_DtInst_dtInstSpan = dtb__490 } -> dtb__490
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Elab/Types.vuna"
let v_instsList = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__491; f_InstStore_instsByFamily = dtb__492 } -> dtb__491
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Elab/Types.vuna"
let v_instsByFamily = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__493; f_InstStore_instsByFamily = dtb__494 } -> dtb__494
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Elab/Types.vuna"
let v_conId = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__495; f_Constraint_conKind = dtb__496; f_Constraint_conMeta = dtb__497; f_Constraint_conDom = dtb__498; f_Constraint_conSpan = dtb__499; f_Constraint_conDepth = dtb__500 } -> dtb__495
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Elab/Types.vuna"
let v_conKind = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__501; f_Constraint_conKind = dtb__502; f_Constraint_conMeta = dtb__503; f_Constraint_conDom = dtb__504; f_Constraint_conSpan = dtb__505; f_Constraint_conDepth = dtb__506 } -> dtb__502
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vuna/Compiler/Elab/Types.vuna"
let v_conMeta = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__507; f_Constraint_conKind = dtb__508; f_Constraint_conMeta = dtb__509; f_Constraint_conDom = dtb__510; f_Constraint_conSpan = dtb__511; f_Constraint_conDepth = dtb__512 } -> dtb__509
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Compiler/Elab/Types.vuna"
let v_conDom = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__513; f_Constraint_conKind = dtb__514; f_Constraint_conMeta = dtb__515; f_Constraint_conDom = dtb__516; f_Constraint_conSpan = dtb__517; f_Constraint_conDepth = dtb__518 } -> dtb__516
  | _ -> failwith "DT: impossible branch"
))

# 214 "Vuna/Compiler/Elab/Types.vuna"
let v_conSpan = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__519; f_Constraint_conKind = dtb__520; f_Constraint_conMeta = dtb__521; f_Constraint_conDom = dtb__522; f_Constraint_conSpan = dtb__523; f_Constraint_conDepth = dtb__524 } -> dtb__523
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vuna/Compiler/Elab/Types.vuna"
let v_conDepth = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__525; f_Constraint_conKind = dtb__526; f_Constraint_conMeta = dtb__527; f_Constraint_conDom = dtb__528; f_Constraint_conSpan = dtb__529; f_Constraint_conDepth = dtb__530 } -> dtb__530
  | _ -> failwith "DT: impossible branch"
))

# 220 "Vuna/Compiler/Elab/Types.vuna"
let v_csPending = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__531; f_ConstraintStore_csNextId = dtb__532; f_ConstraintStore_csTried = dtb__533; f_ConstraintStore_csPassNext = dtb__534; f_ConstraintStore_csPassSols = dtb__535; f_ConstraintStore_csCtorIndexComplete = dtb__536 } -> dtb__531
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Elab/Types.vuna"
let v_csNextId = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__537; f_ConstraintStore_csNextId = dtb__538; f_ConstraintStore_csTried = dtb__539; f_ConstraintStore_csPassNext = dtb__540; f_ConstraintStore_csPassSols = dtb__541; f_ConstraintStore_csCtorIndexComplete = dtb__542 } -> dtb__538
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vuna/Compiler/Elab/Types.vuna"
let v_csTried = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__543; f_ConstraintStore_csNextId = dtb__544; f_ConstraintStore_csTried = dtb__545; f_ConstraintStore_csPassNext = dtb__546; f_ConstraintStore_csPassSols = dtb__547; f_ConstraintStore_csCtorIndexComplete = dtb__548 } -> dtb__545
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Elab/Types.vuna"
let v_csPassNext = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__549; f_ConstraintStore_csNextId = dtb__550; f_ConstraintStore_csTried = dtb__551; f_ConstraintStore_csPassNext = dtb__552; f_ConstraintStore_csPassSols = dtb__553; f_ConstraintStore_csCtorIndexComplete = dtb__554 } -> dtb__552
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Elab/Types.vuna"
let v_csPassSols = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__555; f_ConstraintStore_csNextId = dtb__556; f_ConstraintStore_csTried = dtb__557; f_ConstraintStore_csPassNext = dtb__558; f_ConstraintStore_csPassSols = dtb__559; f_ConstraintStore_csCtorIndexComplete = dtb__560 } -> dtb__559
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Elab/Types.vuna"
let v_csCtorIndexComplete = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__561; f_ConstraintStore_csNextId = dtb__562; f_ConstraintStore_csTried = dtb__563; f_ConstraintStore_csPassNext = dtb__564; f_ConstraintStore_csPassSols = dtb__565; f_ConstraintStore_csCtorIndexComplete = dtb__566 } -> dtb__566
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNext = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__567; f_Ec_ecSols = dtb__568; f_Ec_ecDefsRev = dtb__569; f_Ec_ecDatas = dtb__570; f_Ec_ecDepthOfMeta = dtb__571; f_Ec_ecGoals = dtb__572; f_Ec_ecInsts = dtb__573; f_Ec_ecClasses = dtb__574; f_Ec_ecConstraints = dtb__575; f_Ec_ecDefTbl = dtb__576; f_Ec_ecGlobalsTbl = dtb__577; f_Ec_ecSolTbl = dtb__578; f_Ec_ecDepthTbl = dtb__579; f_Ec_ecGlobalsComplete = dtb__580; f_Ec_ecClausesTbl = dtb__581; f_Ec_ecCtorTbl = dtb__582; f_Ec_ecHasLinear = dtb__583; f_Ec_ecMetaSpans = dtb__584; f_Ec_ecUseSpans = dtb__585; f_Ec_ecWarnings = dtb__586; f_Ec_ecCounters = dtb__587; f_Ec_ecErrors = dtb__588 } -> dtb__567
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSols = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__589; f_Ec_ecSols = dtb__590; f_Ec_ecDefsRev = dtb__591; f_Ec_ecDatas = dtb__592; f_Ec_ecDepthOfMeta = dtb__593; f_Ec_ecGoals = dtb__594; f_Ec_ecInsts = dtb__595; f_Ec_ecClasses = dtb__596; f_Ec_ecConstraints = dtb__597; f_Ec_ecDefTbl = dtb__598; f_Ec_ecGlobalsTbl = dtb__599; f_Ec_ecSolTbl = dtb__600; f_Ec_ecDepthTbl = dtb__601; f_Ec_ecGlobalsComplete = dtb__602; f_Ec_ecClausesTbl = dtb__603; f_Ec_ecCtorTbl = dtb__604; f_Ec_ecHasLinear = dtb__605; f_Ec_ecMetaSpans = dtb__606; f_Ec_ecUseSpans = dtb__607; f_Ec_ecWarnings = dtb__608; f_Ec_ecCounters = dtb__609; f_Ec_ecErrors = dtb__610 } -> dtb__590
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefsRev = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__611; f_Ec_ecSols = dtb__612; f_Ec_ecDefsRev = dtb__613; f_Ec_ecDatas = dtb__614; f_Ec_ecDepthOfMeta = dtb__615; f_Ec_ecGoals = dtb__616; f_Ec_ecInsts = dtb__617; f_Ec_ecClasses = dtb__618; f_Ec_ecConstraints = dtb__619; f_Ec_ecDefTbl = dtb__620; f_Ec_ecGlobalsTbl = dtb__621; f_Ec_ecSolTbl = dtb__622; f_Ec_ecDepthTbl = dtb__623; f_Ec_ecGlobalsComplete = dtb__624; f_Ec_ecClausesTbl = dtb__625; f_Ec_ecCtorTbl = dtb__626; f_Ec_ecHasLinear = dtb__627; f_Ec_ecMetaSpans = dtb__628; f_Ec_ecUseSpans = dtb__629; f_Ec_ecWarnings = dtb__630; f_Ec_ecCounters = dtb__631; f_Ec_ecErrors = dtb__632 } -> dtb__613
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDatas = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__633; f_Ec_ecSols = dtb__634; f_Ec_ecDefsRev = dtb__635; f_Ec_ecDatas = dtb__636; f_Ec_ecDepthOfMeta = dtb__637; f_Ec_ecGoals = dtb__638; f_Ec_ecInsts = dtb__639; f_Ec_ecClasses = dtb__640; f_Ec_ecConstraints = dtb__641; f_Ec_ecDefTbl = dtb__642; f_Ec_ecGlobalsTbl = dtb__643; f_Ec_ecSolTbl = dtb__644; f_Ec_ecDepthTbl = dtb__645; f_Ec_ecGlobalsComplete = dtb__646; f_Ec_ecClausesTbl = dtb__647; f_Ec_ecCtorTbl = dtb__648; f_Ec_ecHasLinear = dtb__649; f_Ec_ecMetaSpans = dtb__650; f_Ec_ecUseSpans = dtb__651; f_Ec_ecWarnings = dtb__652; f_Ec_ecCounters = dtb__653; f_Ec_ecErrors = dtb__654 } -> dtb__636
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthOfMeta = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__655; f_Ec_ecSols = dtb__656; f_Ec_ecDefsRev = dtb__657; f_Ec_ecDatas = dtb__658; f_Ec_ecDepthOfMeta = dtb__659; f_Ec_ecGoals = dtb__660; f_Ec_ecInsts = dtb__661; f_Ec_ecClasses = dtb__662; f_Ec_ecConstraints = dtb__663; f_Ec_ecDefTbl = dtb__664; f_Ec_ecGlobalsTbl = dtb__665; f_Ec_ecSolTbl = dtb__666; f_Ec_ecDepthTbl = dtb__667; f_Ec_ecGlobalsComplete = dtb__668; f_Ec_ecClausesTbl = dtb__669; f_Ec_ecCtorTbl = dtb__670; f_Ec_ecHasLinear = dtb__671; f_Ec_ecMetaSpans = dtb__672; f_Ec_ecUseSpans = dtb__673; f_Ec_ecWarnings = dtb__674; f_Ec_ecCounters = dtb__675; f_Ec_ecErrors = dtb__676 } -> dtb__659
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGoals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__677; f_Ec_ecSols = dtb__678; f_Ec_ecDefsRev = dtb__679; f_Ec_ecDatas = dtb__680; f_Ec_ecDepthOfMeta = dtb__681; f_Ec_ecGoals = dtb__682; f_Ec_ecInsts = dtb__683; f_Ec_ecClasses = dtb__684; f_Ec_ecConstraints = dtb__685; f_Ec_ecDefTbl = dtb__686; f_Ec_ecGlobalsTbl = dtb__687; f_Ec_ecSolTbl = dtb__688; f_Ec_ecDepthTbl = dtb__689; f_Ec_ecGlobalsComplete = dtb__690; f_Ec_ecClausesTbl = dtb__691; f_Ec_ecCtorTbl = dtb__692; f_Ec_ecHasLinear = dtb__693; f_Ec_ecMetaSpans = dtb__694; f_Ec_ecUseSpans = dtb__695; f_Ec_ecWarnings = dtb__696; f_Ec_ecCounters = dtb__697; f_Ec_ecErrors = dtb__698 } -> dtb__682
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddGoal = (fun (ec : t_Ec) (g : t_DtGoal) -> { ec with f_Ec_ecGoals = ((B_dData_dList.v_append (v_ecGoals ec)) (B_dData_dList.C_List__x58__x58_ (g, B_dData_dList.C_List_Nil))) })

# 251 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInsts = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__699; f_Ec_ecSols = dtb__700; f_Ec_ecDefsRev = dtb__701; f_Ec_ecDatas = dtb__702; f_Ec_ecDepthOfMeta = dtb__703; f_Ec_ecGoals = dtb__704; f_Ec_ecInsts = dtb__705; f_Ec_ecClasses = dtb__706; f_Ec_ecConstraints = dtb__707; f_Ec_ecDefTbl = dtb__708; f_Ec_ecGlobalsTbl = dtb__709; f_Ec_ecSolTbl = dtb__710; f_Ec_ecDepthTbl = dtb__711; f_Ec_ecGlobalsComplete = dtb__712; f_Ec_ecClausesTbl = dtb__713; f_Ec_ecCtorTbl = dtb__714; f_Ec_ecHasLinear = dtb__715; f_Ec_ecMetaSpans = dtb__716; f_Ec_ecUseSpans = dtb__717; f_Ec_ecWarnings = dtb__718; f_Ec_ecCounters = dtb__719; f_Ec_ecErrors = dtb__720 } -> dtb__705
  | _ -> failwith "DT: impossible branch"
))

# 358 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInstRaw = (fun (ec : t_Ec) (i : t_DtInst) -> { ec with f_Ec_ecInsts = ((v_instStorePush (v_ecInsts ec)) i) })

# 346 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInst = (fun (ec : t_Ec) (i : t_DtInst) -> (if ((v_hasInstKey (i).f_DtInst_dtInstKey) (v_ecInstList ec)) then ec else ((v_ecAddInstRaw ec) i)))

# 252 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClasses = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__721; f_Ec_ecSols = dtb__722; f_Ec_ecDefsRev = dtb__723; f_Ec_ecDatas = dtb__724; f_Ec_ecDepthOfMeta = dtb__725; f_Ec_ecGoals = dtb__726; f_Ec_ecInsts = dtb__727; f_Ec_ecClasses = dtb__728; f_Ec_ecConstraints = dtb__729; f_Ec_ecDefTbl = dtb__730; f_Ec_ecGlobalsTbl = dtb__731; f_Ec_ecSolTbl = dtb__732; f_Ec_ecDepthTbl = dtb__733; f_Ec_ecGlobalsComplete = dtb__734; f_Ec_ecClausesTbl = dtb__735; f_Ec_ecCtorTbl = dtb__736; f_Ec_ecHasLinear = dtb__737; f_Ec_ecMetaSpans = dtb__738; f_Ec_ecUseSpans = dtb__739; f_Ec_ecWarnings = dtb__740; f_Ec_ecCounters = dtb__741; f_Ec_ecErrors = dtb__742 } -> dtb__728
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddClass = (fun (ec : t_Ec) (c : t_DtClass) -> { ec with f_Ec_ecClasses = ((B_dData_dList.v_append (v_ecClasses ec)) (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))) })

# 254 "Vuna/Compiler/Elab/Types.vuna"
let v_ecConstraints = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__743; f_Ec_ecSols = dtb__744; f_Ec_ecDefsRev = dtb__745; f_Ec_ecDatas = dtb__746; f_Ec_ecDepthOfMeta = dtb__747; f_Ec_ecGoals = dtb__748; f_Ec_ecInsts = dtb__749; f_Ec_ecClasses = dtb__750; f_Ec_ecConstraints = dtb__751; f_Ec_ecDefTbl = dtb__752; f_Ec_ecGlobalsTbl = dtb__753; f_Ec_ecSolTbl = dtb__754; f_Ec_ecDepthTbl = dtb__755; f_Ec_ecGlobalsComplete = dtb__756; f_Ec_ecClausesTbl = dtb__757; f_Ec_ecCtorTbl = dtb__758; f_Ec_ecHasLinear = dtb__759; f_Ec_ecMetaSpans = dtb__760; f_Ec_ecUseSpans = dtb__761; f_Ec_ecWarnings = dtb__762; f_Ec_ecCounters = dtb__763; f_Ec_ecErrors = dtb__764 } -> dtb__751
  | _ -> failwith "DT: impossible branch"
))

# 371 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingList = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__765; f_ConstraintStore_csNextId = dtb__766; f_ConstraintStore_csTried = dtb__767; f_ConstraintStore_csPassNext = dtb__768; f_ConstraintStore_csPassSols = dtb__769; f_ConstraintStore_csCtorIndexComplete = dtb__770 } -> (B_dContainer_dQueue.v_toList dtb__765)
  | _ -> failwith "DT: impossible branch"
))

# 377 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingCount = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__771; f_ConstraintStore_csNextId = dtb__772; f_ConstraintStore_csTried = dtb__773; f_ConstraintStore_csPassNext = dtb__774; f_ConstraintStore_csPassSols = dtb__775; f_ConstraintStore_csCtorIndexComplete = dtb__776 } -> (B_dContainer_dQueue.v_size dtb__771)
  | _ -> failwith "DT: impossible branch"
))

# 384 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNextConstraintId = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__777; f_ConstraintStore_csNextId = dtb__778; f_ConstraintStore_csTried = dtb__779; f_ConstraintStore_csPassNext = dtb__780; f_ConstraintStore_csPassSols = dtb__781; f_ConstraintStore_csCtorIndexComplete = dtb__782 } -> dtb__778
  | _ -> failwith "DT: impossible branch"
))

# 390 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPopPending = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__783; f_ConstraintStore_csNextId = dtb__784; f_ConstraintStore_csTried = dtb__785; f_ConstraintStore_csPassNext = dtb__786; f_ConstraintStore_csPassSols = dtb__787; f_ConstraintStore_csCtorIndexComplete = dtb__788 } -> (let nd_uscrut7 = (B_dContainer_dQueue.v_pop dtb__783) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__789) -> (match dtb__789 with
  | { B_dData_dPair.f_Pair_first = dtb__790; B_dData_dPair.f_Pair_second = dtb__791 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__790; B_dData_dPair.f_Pair_second = ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__791; f_ConstraintStore_csNextId = dtb__784; f_ConstraintStore_csTried = dtb__785; f_ConstraintStore_csPassNext = dtb__786; f_ConstraintStore_csPassSols = dtb__787; f_ConstraintStore_csCtorIndexComplete = dtb__788 }) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 400 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPushPending = (fun (ec : t_Ec) (c : t_Constraint) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__792; f_ConstraintStore_csNextId = dtb__793; f_ConstraintStore_csTried = dtb__794; f_ConstraintStore_csPassNext = dtb__795; f_ConstraintStore_csPassSols = dtb__796; f_ConstraintStore_csCtorIndexComplete = dtb__797 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = ((B_dContainer_dQueue.v_push c) dtb__792); f_ConstraintStore_csNextId = dtb__793; f_ConstraintStore_csTried = dtb__794; f_ConstraintStore_csPassNext = dtb__795; f_ConstraintStore_csPassSols = dtb__796; f_ConstraintStore_csCtorIndexComplete = dtb__797 })
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPending = (fun (ec : t_Ec) (pending2 : t_Constraint B_dData_dList.t_List) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__798; f_ConstraintStore_csNextId = dtb__799; f_ConstraintStore_csTried = dtb__800; f_ConstraintStore_csPassNext = dtb__801; f_ConstraintStore_csPassSols = dtb__802; f_ConstraintStore_csCtorIndexComplete = dtb__803 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = (B_dContainer_dQueue.v_fromList pending2); f_ConstraintStore_csNextId = dtb__799; f_ConstraintStore_csTried = dtb__800; f_ConstraintStore_csPassNext = dtb__801; f_ConstraintStore_csPassSols = dtb__802; f_ConstraintStore_csCtorIndexComplete = dtb__803 })
  | _ -> failwith "DT: impossible branch"
))

# 418 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddConstraint = (fun (ec : t_Ec) (kind : t_ConstraintKind) (meta : int) (dom : Core_dTerm.t_Value) (span : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (depth : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__804; f_ConstraintStore_csNextId = dtb__805; f_ConstraintStore_csTried = dtb__806; f_ConstraintStore_csPassNext = dtb__807; f_ConstraintStore_csPassSols = dtb__808; f_ConstraintStore_csCtorIndexComplete = dtb__809 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = ((B_dContainer_dQueue.v_push { f_Constraint_conId = dtb__805; f_Constraint_conKind = kind; f_Constraint_conMeta = meta; f_Constraint_conDom = dom; f_Constraint_conSpan = span; f_Constraint_conDepth = depth }) dtb__804); f_ConstraintStore_csNextId = (dtb__805 + 1); f_ConstraintStore_csTried = dtb__806; f_ConstraintStore_csPassNext = dtb__807; f_ConstraintStore_csPassSols = dtb__808; f_ConstraintStore_csCtorIndexComplete = dtb__809 })
  | _ -> failwith "DT: impossible branch"
))

# 428 "Vuna/Compiler/Elab/Types.vuna"
let v_ecTriedAt = (fun (ec : t_Ec) (cid : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__810; f_ConstraintStore_csNextId = dtb__811; f_ConstraintStore_csTried = dtb__812; f_ConstraintStore_csPassNext = dtb__813; f_ConstraintStore_csPassSols = dtb__814; f_ConstraintStore_csCtorIndexComplete = dtb__815 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) cid) dtb__812)
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRecordTried = (fun (ec : t_Ec) (cid : int) (epoch : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__816; f_ConstraintStore_csNextId = dtb__817; f_ConstraintStore_csTried = dtb__818; f_ConstraintStore_csPassNext = dtb__819; f_ConstraintStore_csPassSols = dtb__820; f_ConstraintStore_csCtorIndexComplete = dtb__821 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__816; f_ConstraintStore_csNextId = dtb__817; f_ConstraintStore_csTried = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) cid) epoch) dtb__818); f_ConstraintStore_csPassNext = dtb__819; f_ConstraintStore_csPassSols = dtb__820; f_ConstraintStore_csCtorIndexComplete = dtb__821 })
  | _ -> failwith "DT: impossible branch"
))

# 496 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorIndexComplete = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__822; f_ConstraintStore_csNextId = dtb__823; f_ConstraintStore_csTried = dtb__824; f_ConstraintStore_csPassNext = dtb__825; f_ConstraintStore_csPassSols = dtb__826; f_ConstraintStore_csCtorIndexComplete = dtb__827 } -> dtb__827
  | _ -> failwith "DT: impossible branch"
))

# 501 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutCtorIndexComplete = (fun (ec : t_Ec) (ok : bool) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__828; f_ConstraintStore_csNextId = dtb__829; f_ConstraintStore_csTried = dtb__830; f_ConstraintStore_csPassNext = dtb__831; f_ConstraintStore_csPassSols = dtb__832; f_ConstraintStore_csCtorIndexComplete = dtb__833 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__828; f_ConstraintStore_csNextId = dtb__829; f_ConstraintStore_csTried = dtb__830; f_ConstraintStore_csPassNext = dtb__831; f_ConstraintStore_csPassSols = dtb__832; f_ConstraintStore_csCtorIndexComplete = ok })
  | _ -> failwith "DT: impossible branch"
))

# 565 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutCtorTbl = (fun (ec : t_Ec) (ctortbl2 : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap) -> ((v_ecPutCtorIndexComplete { ec with f_Ec_ecCtorTbl = ctortbl2 }) true))

# 255 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__834; f_Ec_ecSols = dtb__835; f_Ec_ecDefsRev = dtb__836; f_Ec_ecDatas = dtb__837; f_Ec_ecDepthOfMeta = dtb__838; f_Ec_ecGoals = dtb__839; f_Ec_ecInsts = dtb__840; f_Ec_ecClasses = dtb__841; f_Ec_ecConstraints = dtb__842; f_Ec_ecDefTbl = dtb__843; f_Ec_ecGlobalsTbl = dtb__844; f_Ec_ecSolTbl = dtb__845; f_Ec_ecDepthTbl = dtb__846; f_Ec_ecGlobalsComplete = dtb__847; f_Ec_ecClausesTbl = dtb__848; f_Ec_ecCtorTbl = dtb__849; f_Ec_ecHasLinear = dtb__850; f_Ec_ecMetaSpans = dtb__851; f_Ec_ecUseSpans = dtb__852; f_Ec_ecWarnings = dtb__853; f_Ec_ecCounters = dtb__854; f_Ec_ecErrors = dtb__855 } -> dtb__843
  | _ -> failwith "DT: impossible branch"
))

# 532 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddDef = (fun (ec : t_Ec) (d : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) -> (let delta = (if ((v_memDataNameIn (B_dData_dPair.v_firstOf d)) (v_ecDatas ec)) then (v_ecDefTbl ec) else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dPair.v_firstOf d)) (B_dData_dPair.v_secondOf d)) (v_ecDefTbl ec))) in { ec with f_Ec_ecDefsRev = (B_dData_dList.C_List__x58__x58_ (d, (v_ecDefsRev ec))); f_Ec_ecDefTbl = delta }))

# 542 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRemoveDefTbl = (fun (name : string) (ec : t_Ec) -> (let t = ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (v_ecDefTbl ec)) in { ec with f_Ec_ecDefTbl = t }))

# 256 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__856; f_Ec_ecSols = dtb__857; f_Ec_ecDefsRev = dtb__858; f_Ec_ecDatas = dtb__859; f_Ec_ecDepthOfMeta = dtb__860; f_Ec_ecGoals = dtb__861; f_Ec_ecInsts = dtb__862; f_Ec_ecClasses = dtb__863; f_Ec_ecConstraints = dtb__864; f_Ec_ecDefTbl = dtb__865; f_Ec_ecGlobalsTbl = dtb__866; f_Ec_ecSolTbl = dtb__867; f_Ec_ecDepthTbl = dtb__868; f_Ec_ecGlobalsComplete = dtb__869; f_Ec_ecClausesTbl = dtb__870; f_Ec_ecCtorTbl = dtb__871; f_Ec_ecHasLinear = dtb__872; f_Ec_ecMetaSpans = dtb__873; f_Ec_ecUseSpans = dtb__874; f_Ec_ecWarnings = dtb__875; f_Ec_ecCounters = dtb__876; f_Ec_ecErrors = dtb__877 } -> dtb__866
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__878; f_Ec_ecSols = dtb__879; f_Ec_ecDefsRev = dtb__880; f_Ec_ecDatas = dtb__881; f_Ec_ecDepthOfMeta = dtb__882; f_Ec_ecGoals = dtb__883; f_Ec_ecInsts = dtb__884; f_Ec_ecClasses = dtb__885; f_Ec_ecConstraints = dtb__886; f_Ec_ecDefTbl = dtb__887; f_Ec_ecGlobalsTbl = dtb__888; f_Ec_ecSolTbl = dtb__889; f_Ec_ecDepthTbl = dtb__890; f_Ec_ecGlobalsComplete = dtb__891; f_Ec_ecClausesTbl = dtb__892; f_Ec_ecCtorTbl = dtb__893; f_Ec_ecHasLinear = dtb__894; f_Ec_ecMetaSpans = dtb__895; f_Ec_ecUseSpans = dtb__896; f_Ec_ecWarnings = dtb__897; f_Ec_ecCounters = dtb__898; f_Ec_ecErrors = dtb__899 } -> dtb__889
  | _ -> failwith "DT: impossible branch"
))

# 476 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutSols = (fun (ec : t_Ec) (sols2 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let delta = ((v_solsDelta (v_ecSols ec)) sols2) in (let soltbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) delta) (v_ecSolTbl ec)) in { ec with f_Ec_ecSols = sols2; f_Ec_ecSolTbl = soltbl2 })))

# 485 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsCountOf = (fun (ec : t_Ec) -> (B_dContainer_dHashMap.v_size (v_ecSolTbl ec)))

# 489 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPassMarker = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__900; f_ConstraintStore_csNextId = dtb__901; f_ConstraintStore_csTried = dtb__902; f_ConstraintStore_csPassNext = dtb__903; f_ConstraintStore_csPassSols = dtb__904; f_ConstraintStore_csCtorIndexComplete = dtb__905 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__900; f_ConstraintStore_csNextId = dtb__901; f_ConstraintStore_csTried = dtb__902; f_ConstraintStore_csPassNext = dtb__901; f_ConstraintStore_csPassSols = (v_ecSolsCountOf ec); f_ConstraintStore_csCtorIndexComplete = dtb__905 })
  | _ -> failwith "DT: impossible branch"
))

# 508 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDictPassIdle = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__906; f_ConstraintStore_csNextId = dtb__907; f_ConstraintStore_csTried = dtb__908; f_ConstraintStore_csPassNext = dtb__909; f_ConstraintStore_csPassSols = dtb__910; f_ConstraintStore_csCtorIndexComplete = dtb__911 } -> (if (dtb__909 = dtb__907) then (dtb__910 = (v_ecSolsCountOf ec)) else false)
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__912; f_Ec_ecSols = dtb__913; f_Ec_ecDefsRev = dtb__914; f_Ec_ecDatas = dtb__915; f_Ec_ecDepthOfMeta = dtb__916; f_Ec_ecGoals = dtb__917; f_Ec_ecInsts = dtb__918; f_Ec_ecClasses = dtb__919; f_Ec_ecConstraints = dtb__920; f_Ec_ecDefTbl = dtb__921; f_Ec_ecGlobalsTbl = dtb__922; f_Ec_ecSolTbl = dtb__923; f_Ec_ecDepthTbl = dtb__924; f_Ec_ecGlobalsComplete = dtb__925; f_Ec_ecClausesTbl = dtb__926; f_Ec_ecCtorTbl = dtb__927; f_Ec_ecHasLinear = dtb__928; f_Ec_ecMetaSpans = dtb__929; f_Ec_ecUseSpans = dtb__930; f_Ec_ecWarnings = dtb__931; f_Ec_ecCounters = dtb__932; f_Ec_ecErrors = dtb__933 } -> dtb__924
  | _ -> failwith "DT: impossible branch"
))

# 473 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsP = (fun (ec : t_Ec) -> (((Core_dTerm.v_solsOf (v_ecSolTbl ec)) (v_ecSols ec)) (v_ecDepthTbl ec)))

# 747 "Vuna/Compiler/Elab/Types.vuna"
let v_newMeta = (fun (ctx : t_Ctx) (ec : t_Ec) -> (let n = (v_ecNext ec) in (let d = (v_ctxDepth ctx) in (let dptbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) n) d) (v_ecDepthTbl ec)) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TMeta (n)); B_dData_dPair.f_Pair_second = { ec with f_Ec_ecNext = (n + 1); f_Ec_ecDepthOfMeta = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = n; B_dData_dPair.f_Pair_second = d }, (v_ecDepthOfMeta ec))); f_Ec_ecDepthTbl = dptbl2 } }))))

# 756 "Vuna/Compiler/Elab/Types.vuna"
let v_forceVal = (fun (ec : t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (v_ecDefTbl ec)) (v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 259 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsComplete = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__934; f_Ec_ecSols = dtb__935; f_Ec_ecDefsRev = dtb__936; f_Ec_ecDatas = dtb__937; f_Ec_ecDepthOfMeta = dtb__938; f_Ec_ecGoals = dtb__939; f_Ec_ecInsts = dtb__940; f_Ec_ecClasses = dtb__941; f_Ec_ecConstraints = dtb__942; f_Ec_ecDefTbl = dtb__943; f_Ec_ecGlobalsTbl = dtb__944; f_Ec_ecSolTbl = dtb__945; f_Ec_ecDepthTbl = dtb__946; f_Ec_ecGlobalsComplete = dtb__947; f_Ec_ecClausesTbl = dtb__948; f_Ec_ecCtorTbl = dtb__949; f_Ec_ecHasLinear = dtb__950; f_Ec_ecMetaSpans = dtb__951; f_Ec_ecUseSpans = dtb__952; f_Ec_ecWarnings = dtb__953; f_Ec_ecCounters = dtb__954; f_Ec_ecErrors = dtb__955 } -> dtb__947
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClausesTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__956; f_Ec_ecSols = dtb__957; f_Ec_ecDefsRev = dtb__958; f_Ec_ecDatas = dtb__959; f_Ec_ecDepthOfMeta = dtb__960; f_Ec_ecGoals = dtb__961; f_Ec_ecInsts = dtb__962; f_Ec_ecClasses = dtb__963; f_Ec_ecConstraints = dtb__964; f_Ec_ecDefTbl = dtb__965; f_Ec_ecGlobalsTbl = dtb__966; f_Ec_ecSolTbl = dtb__967; f_Ec_ecDepthTbl = dtb__968; f_Ec_ecGlobalsComplete = dtb__969; f_Ec_ecClausesTbl = dtb__970; f_Ec_ecCtorTbl = dtb__971; f_Ec_ecHasLinear = dtb__972; f_Ec_ecMetaSpans = dtb__973; f_Ec_ecUseSpans = dtb__974; f_Ec_ecWarnings = dtb__975; f_Ec_ecCounters = dtb__976; f_Ec_ecErrors = dtb__977 } -> dtb__970
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__978; f_Ec_ecSols = dtb__979; f_Ec_ecDefsRev = dtb__980; f_Ec_ecDatas = dtb__981; f_Ec_ecDepthOfMeta = dtb__982; f_Ec_ecGoals = dtb__983; f_Ec_ecInsts = dtb__984; f_Ec_ecClasses = dtb__985; f_Ec_ecConstraints = dtb__986; f_Ec_ecDefTbl = dtb__987; f_Ec_ecGlobalsTbl = dtb__988; f_Ec_ecSolTbl = dtb__989; f_Ec_ecDepthTbl = dtb__990; f_Ec_ecGlobalsComplete = dtb__991; f_Ec_ecClausesTbl = dtb__992; f_Ec_ecCtorTbl = dtb__993; f_Ec_ecHasLinear = dtb__994; f_Ec_ecMetaSpans = dtb__995; f_Ec_ecUseSpans = dtb__996; f_Ec_ecWarnings = dtb__997; f_Ec_ecCounters = dtb__998; f_Ec_ecErrors = dtb__999 } -> dtb__993
  | _ -> failwith "DT: impossible branch"
))

# 263 "Vuna/Compiler/Elab/Types.vuna"
let v_ecHasLinear = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1000; f_Ec_ecSols = dtb__1001; f_Ec_ecDefsRev = dtb__1002; f_Ec_ecDatas = dtb__1003; f_Ec_ecDepthOfMeta = dtb__1004; f_Ec_ecGoals = dtb__1005; f_Ec_ecInsts = dtb__1006; f_Ec_ecClasses = dtb__1007; f_Ec_ecConstraints = dtb__1008; f_Ec_ecDefTbl = dtb__1009; f_Ec_ecGlobalsTbl = dtb__1010; f_Ec_ecSolTbl = dtb__1011; f_Ec_ecDepthTbl = dtb__1012; f_Ec_ecGlobalsComplete = dtb__1013; f_Ec_ecClausesTbl = dtb__1014; f_Ec_ecCtorTbl = dtb__1015; f_Ec_ecHasLinear = dtb__1016; f_Ec_ecMetaSpans = dtb__1017; f_Ec_ecUseSpans = dtb__1018; f_Ec_ecWarnings = dtb__1019; f_Ec_ecCounters = dtb__1020; f_Ec_ecErrors = dtb__1021 } -> dtb__1016
  | _ -> failwith "DT: impossible branch"
))

# 548 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddData = (fun (ec : t_Ec) (d : t_DtData) -> (let ctortbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (v_dataCtorPairs d)) (v_ecCtorTbl ec)) in { ec with f_Ec_ecDatas = ((B_dData_dList.v_append (v_ecDatas ec)) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil))); f_Ec_ecCtorTbl = ctortbl2; f_Ec_ecHasLinear = (if (v_dtDataLinear d) then true else (v_ecHasLinear ec)) }))

# 265 "Vuna/Compiler/Elab/Types.vuna"
let v_ecMetaSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1022; f_Ec_ecSols = dtb__1023; f_Ec_ecDefsRev = dtb__1024; f_Ec_ecDatas = dtb__1025; f_Ec_ecDepthOfMeta = dtb__1026; f_Ec_ecGoals = dtb__1027; f_Ec_ecInsts = dtb__1028; f_Ec_ecClasses = dtb__1029; f_Ec_ecConstraints = dtb__1030; f_Ec_ecDefTbl = dtb__1031; f_Ec_ecGlobalsTbl = dtb__1032; f_Ec_ecSolTbl = dtb__1033; f_Ec_ecDepthTbl = dtb__1034; f_Ec_ecGlobalsComplete = dtb__1035; f_Ec_ecClausesTbl = dtb__1036; f_Ec_ecCtorTbl = dtb__1037; f_Ec_ecHasLinear = dtb__1038; f_Ec_ecMetaSpans = dtb__1039; f_Ec_ecUseSpans = dtb__1040; f_Ec_ecWarnings = dtb__1041; f_Ec_ecCounters = dtb__1042; f_Ec_ecErrors = dtb__1043 } -> dtb__1039
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vuna/Compiler/Elab/Types.vuna"
let v_ecUseSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1044; f_Ec_ecSols = dtb__1045; f_Ec_ecDefsRev = dtb__1046; f_Ec_ecDatas = dtb__1047; f_Ec_ecDepthOfMeta = dtb__1048; f_Ec_ecGoals = dtb__1049; f_Ec_ecInsts = dtb__1050; f_Ec_ecClasses = dtb__1051; f_Ec_ecConstraints = dtb__1052; f_Ec_ecDefTbl = dtb__1053; f_Ec_ecGlobalsTbl = dtb__1054; f_Ec_ecSolTbl = dtb__1055; f_Ec_ecDepthTbl = dtb__1056; f_Ec_ecGlobalsComplete = dtb__1057; f_Ec_ecClausesTbl = dtb__1058; f_Ec_ecCtorTbl = dtb__1059; f_Ec_ecHasLinear = dtb__1060; f_Ec_ecMetaSpans = dtb__1061; f_Ec_ecUseSpans = dtb__1062; f_Ec_ecWarnings = dtb__1063; f_Ec_ecCounters = dtb__1064; f_Ec_ecErrors = dtb__1065 } -> dtb__1062
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Elab/Types.vuna"
let v_ecWarnings = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1066; f_Ec_ecSols = dtb__1067; f_Ec_ecDefsRev = dtb__1068; f_Ec_ecDatas = dtb__1069; f_Ec_ecDepthOfMeta = dtb__1070; f_Ec_ecGoals = dtb__1071; f_Ec_ecInsts = dtb__1072; f_Ec_ecClasses = dtb__1073; f_Ec_ecConstraints = dtb__1074; f_Ec_ecDefTbl = dtb__1075; f_Ec_ecGlobalsTbl = dtb__1076; f_Ec_ecSolTbl = dtb__1077; f_Ec_ecDepthTbl = dtb__1078; f_Ec_ecGlobalsComplete = dtb__1079; f_Ec_ecClausesTbl = dtb__1080; f_Ec_ecCtorTbl = dtb__1081; f_Ec_ecHasLinear = dtb__1082; f_Ec_ecMetaSpans = dtb__1083; f_Ec_ecUseSpans = dtb__1084; f_Ec_ecWarnings = dtb__1085; f_Ec_ecCounters = dtb__1086; f_Ec_ecErrors = dtb__1087 } -> dtb__1085
  | _ -> failwith "DT: impossible branch"
))

# 588 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddWarning = (fun (ec : t_Ec) (d : Base_dDiag.t_Diagnostic) -> ((v_ecPutWarnings ec) ((B_dData_dList.v_append (v_ecWarnings ec)) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil)))))

# 271 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCounters = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1088; f_Ec_ecSols = dtb__1089; f_Ec_ecDefsRev = dtb__1090; f_Ec_ecDatas = dtb__1091; f_Ec_ecDepthOfMeta = dtb__1092; f_Ec_ecGoals = dtb__1093; f_Ec_ecInsts = dtb__1094; f_Ec_ecClasses = dtb__1095; f_Ec_ecConstraints = dtb__1096; f_Ec_ecDefTbl = dtb__1097; f_Ec_ecGlobalsTbl = dtb__1098; f_Ec_ecSolTbl = dtb__1099; f_Ec_ecDepthTbl = dtb__1100; f_Ec_ecGlobalsComplete = dtb__1101; f_Ec_ecClausesTbl = dtb__1102; f_Ec_ecCtorTbl = dtb__1103; f_Ec_ecHasLinear = dtb__1104; f_Ec_ecMetaSpans = dtb__1105; f_Ec_ecUseSpans = dtb__1106; f_Ec_ecWarnings = dtb__1107; f_Ec_ecCounters = dtb__1108; f_Ec_ecErrors = dtb__1109 } -> dtb__1108
  | _ -> failwith "DT: impossible branch"
))

# 592 "Vuna/Compiler/Elab/Types.vuna"
let v_ecBump = (fun (ec : t_Ec) (k : string) -> { ec with f_Ec_ecCounters = (B_dData_dList.C_List__x58__x58_ (k, (v_ecCounters ec))) })

# 273 "Vuna/Compiler/Elab/Types.vuna"
let v_ecErrors = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1110; f_Ec_ecSols = dtb__1111; f_Ec_ecDefsRev = dtb__1112; f_Ec_ecDatas = dtb__1113; f_Ec_ecDepthOfMeta = dtb__1114; f_Ec_ecGoals = dtb__1115; f_Ec_ecInsts = dtb__1116; f_Ec_ecClasses = dtb__1117; f_Ec_ecConstraints = dtb__1118; f_Ec_ecDefTbl = dtb__1119; f_Ec_ecGlobalsTbl = dtb__1120; f_Ec_ecSolTbl = dtb__1121; f_Ec_ecDepthTbl = dtb__1122; f_Ec_ecGlobalsComplete = dtb__1123; f_Ec_ecClausesTbl = dtb__1124; f_Ec_ecCtorTbl = dtb__1125; f_Ec_ecHasLinear = dtb__1126; f_Ec_ecMetaSpans = dtb__1127; f_Ec_ecUseSpans = dtb__1128; f_Ec_ecWarnings = dtb__1129; f_Ec_ecCounters = dtb__1130; f_Ec_ecErrors = dtb__1131 } -> dtb__1131
  | _ -> failwith "DT: impossible branch"
))

# 596 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddError = (fun (ec : t_Ec) (d : Base_dDiag.t_Diagnostic) -> { ec with f_Ec_ecErrors = (B_dData_dList.C_List__x58__x58_ (d, (v_ecErrors ec))) })

# 613 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxItems = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1132; f_Ctx_ctxEnvF = dtb__1133; f_Ctx_ctxRefVals = dtb__1134; f_Ctx_ctxDepthF = dtb__1135; f_Ctx_ctxEnvRF = dtb__1136 } -> dtb__1132
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1137; f_Ctx_ctxEnvF = dtb__1138; f_Ctx_ctxRefVals = dtb__1139; f_Ctx_ctxDepthF = dtb__1140; f_Ctx_ctxEnvRF = dtb__1141 } -> dtb__1138
  | _ -> failwith "DT: impossible branch"
))

# 615 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefVals = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1142; f_Ctx_ctxEnvF = dtb__1143; f_Ctx_ctxRefVals = dtb__1144; f_Ctx_ctxDepthF = dtb__1145; f_Ctx_ctxEnvRF = dtb__1146 } -> dtb__1144
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepthF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1147; f_Ctx_ctxEnvF = dtb__1148; f_Ctx_ctxRefVals = dtb__1149; f_Ctx_ctxDepthF = dtb__1150; f_Ctx_ctxEnvRF = dtb__1151 } -> dtb__1150
  | _ -> failwith "DT: impossible branch"
))

# 620 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvRF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1152; f_Ctx_ctxEnvF = dtb__1153; f_Ctx_ctxRefVals = dtb__1154; f_Ctx_ctxDepthF = dtb__1155; f_Ctx_ctxEnvRF = dtb__1156 } -> dtb__1156
  | _ -> failwith "DT: impossible branch"
))

# 763 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDatas = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1157; f_DtProgram_dtProgDefs = dtb__1158; f_DtProgram_dtProgGoals = dtb__1159; f_DtProgram_dtProgSols = dtb__1160; f_DtProgram_dtProgGlobals = dtb__1161; f_DtProgram_dtProgInsts = dtb__1162; f_DtProgram_dtProgClasses = dtb__1163; f_DtProgram_dtProgNext = dtb__1164; f_DtProgram_dtProgDepths = dtb__1165; f_DtProgram_dtProgWarnings = dtb__1166 } -> dtb__1157
  | _ -> failwith "DT: impossible branch"
))

# 764 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDefs = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1167; f_DtProgram_dtProgDefs = dtb__1168; f_DtProgram_dtProgGoals = dtb__1169; f_DtProgram_dtProgSols = dtb__1170; f_DtProgram_dtProgGlobals = dtb__1171; f_DtProgram_dtProgInsts = dtb__1172; f_DtProgram_dtProgClasses = dtb__1173; f_DtProgram_dtProgNext = dtb__1174; f_DtProgram_dtProgDepths = dtb__1175; f_DtProgram_dtProgWarnings = dtb__1176 } -> dtb__1168
  | _ -> failwith "DT: impossible branch"
))

# 765 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGoals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1177; f_DtProgram_dtProgDefs = dtb__1178; f_DtProgram_dtProgGoals = dtb__1179; f_DtProgram_dtProgSols = dtb__1180; f_DtProgram_dtProgGlobals = dtb__1181; f_DtProgram_dtProgInsts = dtb__1182; f_DtProgram_dtProgClasses = dtb__1183; f_DtProgram_dtProgNext = dtb__1184; f_DtProgram_dtProgDepths = dtb__1185; f_DtProgram_dtProgWarnings = dtb__1186 } -> dtb__1179
  | _ -> failwith "DT: impossible branch"
))

# 766 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgSols = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1187; f_DtProgram_dtProgDefs = dtb__1188; f_DtProgram_dtProgGoals = dtb__1189; f_DtProgram_dtProgSols = dtb__1190; f_DtProgram_dtProgGlobals = dtb__1191; f_DtProgram_dtProgInsts = dtb__1192; f_DtProgram_dtProgClasses = dtb__1193; f_DtProgram_dtProgNext = dtb__1194; f_DtProgram_dtProgDepths = dtb__1195; f_DtProgram_dtProgWarnings = dtb__1196 } -> dtb__1190
  | _ -> failwith "DT: impossible branch"
))

# 767 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGlobals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1197; f_DtProgram_dtProgDefs = dtb__1198; f_DtProgram_dtProgGoals = dtb__1199; f_DtProgram_dtProgSols = dtb__1200; f_DtProgram_dtProgGlobals = dtb__1201; f_DtProgram_dtProgInsts = dtb__1202; f_DtProgram_dtProgClasses = dtb__1203; f_DtProgram_dtProgNext = dtb__1204; f_DtProgram_dtProgDepths = dtb__1205; f_DtProgram_dtProgWarnings = dtb__1206 } -> dtb__1201
  | _ -> failwith "DT: impossible branch"
))

# 768 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgInsts = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1207; f_DtProgram_dtProgDefs = dtb__1208; f_DtProgram_dtProgGoals = dtb__1209; f_DtProgram_dtProgSols = dtb__1210; f_DtProgram_dtProgGlobals = dtb__1211; f_DtProgram_dtProgInsts = dtb__1212; f_DtProgram_dtProgClasses = dtb__1213; f_DtProgram_dtProgNext = dtb__1214; f_DtProgram_dtProgDepths = dtb__1215; f_DtProgram_dtProgWarnings = dtb__1216 } -> dtb__1212
  | _ -> failwith "DT: impossible branch"
))

# 769 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgClasses = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1217; f_DtProgram_dtProgDefs = dtb__1218; f_DtProgram_dtProgGoals = dtb__1219; f_DtProgram_dtProgSols = dtb__1220; f_DtProgram_dtProgGlobals = dtb__1221; f_DtProgram_dtProgInsts = dtb__1222; f_DtProgram_dtProgClasses = dtb__1223; f_DtProgram_dtProgNext = dtb__1224; f_DtProgram_dtProgDepths = dtb__1225; f_DtProgram_dtProgWarnings = dtb__1226 } -> dtb__1223
  | _ -> failwith "DT: impossible branch"
))

# 770 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgNext = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1227; f_DtProgram_dtProgDefs = dtb__1228; f_DtProgram_dtProgGoals = dtb__1229; f_DtProgram_dtProgSols = dtb__1230; f_DtProgram_dtProgGlobals = dtb__1231; f_DtProgram_dtProgInsts = dtb__1232; f_DtProgram_dtProgClasses = dtb__1233; f_DtProgram_dtProgNext = dtb__1234; f_DtProgram_dtProgDepths = dtb__1235; f_DtProgram_dtProgWarnings = dtb__1236 } -> dtb__1234
  | _ -> failwith "DT: impossible branch"
))

# 771 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDepths = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1237; f_DtProgram_dtProgDefs = dtb__1238; f_DtProgram_dtProgGoals = dtb__1239; f_DtProgram_dtProgSols = dtb__1240; f_DtProgram_dtProgGlobals = dtb__1241; f_DtProgram_dtProgInsts = dtb__1242; f_DtProgram_dtProgClasses = dtb__1243; f_DtProgram_dtProgNext = dtb__1244; f_DtProgram_dtProgDepths = dtb__1245; f_DtProgram_dtProgWarnings = dtb__1246 } -> dtb__1245
  | _ -> failwith "DT: impossible branch"
))

# 773 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgWarnings = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1247; f_DtProgram_dtProgDefs = dtb__1248; f_DtProgram_dtProgGoals = dtb__1249; f_DtProgram_dtProgSols = dtb__1250; f_DtProgram_dtProgGlobals = dtb__1251; f_DtProgram_dtProgInsts = dtb__1252; f_DtProgram_dtProgClasses = dtb__1253; f_DtProgram_dtProgNext = dtb__1254; f_DtProgram_dtProgDepths = dtb__1255; f_DtProgram_dtProgWarnings = dtb__1256 } -> dtb__1256
  | _ -> failwith "DT: impossible branch"
))
