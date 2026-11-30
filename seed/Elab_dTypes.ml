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

# 235 "Vuna/Compiler/Elab/Types.vuna"
let v_csEmpty = { f_ConstraintStore_csPending = B_dContainer_dQueue.v_empty; f_ConstraintStore_csNextId = 0; f_ConstraintStore_csTried = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil); f_ConstraintStore_csPassNext = (0 - 1); f_ConstraintStore_csPassSols = (0 - 1); f_ConstraintStore_csCtorIndexComplete = false }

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

# 441 "Vuna/Compiler/Elab/Types.vuna"
let v_ecEmpty = { f_Ec_ecNext = 0; f_Ec_ecSols = B_dData_dList.C_List_Nil; f_Ec_ecDefsRev = B_dData_dList.C_List_Nil; f_Ec_ecDatas = B_dData_dList.C_List_Nil; f_Ec_ecDepthOfMeta = B_dData_dList.C_List_Nil; f_Ec_ecGoals = B_dData_dList.C_List_Nil; f_Ec_ecInsts = v_instStoreEmpty; f_Ec_ecClasses = B_dData_dList.C_List_Nil; f_Ec_ecConstraints = v_csEmpty; f_Ec_ecDefTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil); f_Ec_ecGlobalsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil); f_Ec_ecSolTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil); f_Ec_ecDepthTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil); f_Ec_ecGlobalsComplete = false; f_Ec_ecClausesTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil); f_Ec_ecCtorTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil); f_Ec_ecHasLinear = false; f_Ec_ecMetaSpans = B_dData_dList.C_List_Nil; f_Ec_ecUseSpans = B_dData_dList.C_List_Nil; f_Ec_ecWarnings = B_dData_dList.C_List_Nil; f_Ec_ecCounters = B_dData_dList.C_List_Nil; f_Ec_ecErrors = B_dData_dList.C_List_Nil }

# 518 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_prefixUntilId = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (match dtb__151 with
  | { B_dData_dPair.f_Pair_first = dtb__153; B_dData_dPair.f_Pair_second = dtb__154 } -> (if (dtb__153 = mc0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__153; B_dData_dPair.f_Pair_second = dtb__154 }, ((v_prefixUntilId mc0) dtb__152))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 514 "Vuna/Compiler/Elab/Types.vuna"
let v_solsDelta = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (match dtb__155 with
  | { B_dData_dPair.f_Pair_first = dtb__157; B_dData_dPair.f_Pair_second = dtb__158 } -> ((v_prefixUntilId dtb__157) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutMetaSpans = (fun (ec : t_Ec) (mspans2 : (int, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> { ec with f_Ec_ecMetaSpans = mspans2 })

# 577 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutUseSpans = (fun (ec : t_Ec) (uspans2 : (string, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> { ec with f_Ec_ecUseSpans = uspans2 })

# 583 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutWarnings = (fun (ec : t_Ec) (warnings2 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> { ec with f_Ec_ecWarnings = warnings2 })

# 622 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepth = (fun (ctx : t_Ctx) -> (ctx).f_Ctx_ctxDepthF)

# 625 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBind = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__159; f_Ctx_ctxEnvF = dtb__160; f_Ctx_ctxRefVals = dtb__161; f_Ctx_ctxDepthF = dtb__162; f_Ctx_ctxEnvRF = dtb__163 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__162, B_dData_dList.C_List_Nil)))) in { f_Ctx_ctxItems = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }, dtb__159)); f_Ctx_ctxEnvF = (B_dData_dList.C_List__x58__x58_ (v, dtb__160)); f_Ctx_ctxRefVals = dtb__161; f_Ctx_ctxDepthF = (dtb__162 + 1); f_Ctx_ctxEnvRF = (B_dData_dList.C_List__x58__x58_ (v, dtb__163)) })
  | _ -> failwith "DT: impossible branch"
))

# 632 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxBindValue = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value) (mc2 : t_Ctx) -> (match mc2 with
  | { f_Ctx_ctxItems = dtb__164; f_Ctx_ctxEnvF = dtb__165; f_Ctx_ctxRefVals = dtb__166; f_Ctx_ctxDepthF = dtb__167; f_Ctx_ctxEnvRF = dtb__168 } -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (mc0, dtb__167, B_dData_dList.C_List_Nil)))) in { f_Ctx_ctxItems = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = ((Core_dEval.v_quote dtb__167) mc1) }, dtb__164)); f_Ctx_ctxEnvF = (B_dData_dList.C_List__x58__x58_ (v, dtb__165)); f_Ctx_ctxRefVals = dtb__166; f_Ctx_ctxDepthF = (dtb__167 + 1); f_Ctx_ctxEnvRF = (B_dData_dList.C_List__x58__x58_ (v, dtb__168)) })
  | _ -> failwith "DT: impossible branch"
))

# 645 "Vuna/Compiler/Elab/Types.vuna"
let rec v_ctxLookupAt = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (match dtb__169 with
  | { B_dData_dPair.f_Pair_first = dtb__171; B_dData_dPair.f_Pair_second = dtb__172 } -> (if (dtb__171 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = dtb__172 })) else (((v_ctxLookupAt mc0) dtb__170) (mc2 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 650 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxLookup = (fun (name : string) (ctx : t_Ctx) -> (((v_ctxLookupAt name) (ctx).f_Ctx_ctxItems) 0))

# 659 "Vuna/Compiler/Elab/Types.vuna"
let[@tail_mod_cons] rec v_ctxEnvAt = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (match dtb__173 with
  | { B_dData_dPair.f_Pair_first = dtb__175; B_dData_dPair.f_Pair_second = dtb__176 } -> (B_dData_dList.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__175, ((mc2 - mc1) - 1), B_dData_dList.C_List_Nil)))), (((v_ctxEnvAt dtb__174) (mc1 + 1)) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 666 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnv = (fun (mc0 : t_Ctx) -> (match mc0 with
  | { f_Ctx_ctxItems = dtb__177; f_Ctx_ctxEnvF = dtb__178; f_Ctx_ctxRefVals = dtb__179; f_Ctx_ctxDepthF = dtb__180; f_Ctx_ctxEnvRF = dtb__181 } -> dtb__178
  | _ -> failwith "DT: impossible branch"
))

# 670 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvRefined = (fun (ctx : t_Ctx) -> (ctx).f_Ctx_ctxEnvRF)

# 729 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineLookup = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (match dtb__182 with
  | { B_dData_dPair.f_Pair_first = dtb__184; B_dData_dPair.f_Pair_second = dtb__185 } -> (if (dtb__184 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__185)) else ((v_refineLookup mc0) dtb__183))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 676 "Vuna/Compiler/Elab/Types.vuna"
let rec v_refineValue = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> (if (mc1 <= 0) then mc2 else (let nd_uscrut3 = mc2 in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__186) -> mc2
  | Core_dTerm.C_Value_VIf (dtb__187, dtb__188, dtb__189) -> (Core_dTerm.C_Value_VIf ((((v_refineValue mc0) (mc1 - 1)) dtb__187), (((v_refineValue mc0) (mc1 - 1)) dtb__188), (((v_refineValue mc0) (mc1 - 1)) dtb__189)))
  | Core_dTerm.C_Value_VBool (dtb__190) -> mc2
  | Core_dTerm.C_Value_VStr (dtb__191) -> mc2
  | Core_dTerm.C_Value_VInt (dtb__192) -> mc2
  | Core_dTerm.C_Value_VProj (dtb__193, dtb__194, dtb__195, dtb__196, dtb__197) -> (((((((v_refineProj mc0) (mc1 - 1)) (((v_refineValue mc0) (mc1 - 1)) dtb__193)) dtb__194) dtb__195) dtb__196) dtb__197)
  | Core_dTerm.C_Value_VCase (dtb__198, dtb__199) -> (Core_dTerm.C_Value_VCase ((((v_refineValue mc0) (mc1 - 1)) dtb__198), ((B_dData_dList.v_map ((v_refineAlt mc0) (mc1 - 1))) dtb__199)))
  | Core_dTerm.C_Value_VCon (dtb__200, dtb__201) -> (Core_dTerm.C_Value_VCon (dtb__200, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__201)))
  | Core_dTerm.C_Value_VApp (dtb__202, dtb__203) -> (Core_dTerm.C_Value_VApp ((((v_refineValue mc0) (mc1 - 1)) dtb__202), (((v_refineValue mc0) (mc1 - 1)) dtb__203)))
  | Core_dTerm.C_Value_VMeta (dtb__204, dtb__205) -> (Core_dTerm.C_Value_VMeta (dtb__204, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__205)))
  | Core_dTerm.C_Value_VNeutral (dtb__206) -> (match dtb__206 with
  | Core_dTerm.C_Neutral_NVar (dtb__207, dtb__208, dtb__209) -> (let sp2 = ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__209) in (match ((v_refineLookup dtb__208) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__210) -> ((Core_dEval.v_applySpine (((v_refineValue mc0) (mc1 - 1)) dtb__210)) sp2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__207, dtb__208, sp2))))
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Neutral_NGlobal (dtb__211, dtb__212) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__211, ((B_dData_dList.v_map ((v_refineValue mc0) (mc1 - 1))) dtb__212)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VLam (dtb__213, dtb__214, dtb__215) -> mc2
  | Core_dTerm.C_Value_VPi (dtb__216, dtb__217, dtb__218, dtb__219, dtb__220) -> mc2
  | Core_dTerm.C_Value_VType (dtb__221) -> mc2
  | _ -> failwith "DT: impossible branch"
)))
))
# 715 "Vuna/Compiler/Elab/Types.vuna"
and v_refineAlt = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_VCaseAlt) -> (match mc2 with
  | { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__222; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__223; Core_dTerm.f_VCaseAlt_vCaseAltClosure = dtb__224 } -> (match dtb__224 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__225; Core_dTerm.f_Closure_closureBody = dtb__226 } -> { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__222; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__223; Core_dTerm.f_VCaseAlt_vCaseAltClosure = { Core_dTerm.f_Closure_closureEnv = ((B_dData_dList.v_map ((v_refineValue mc0) mc1)) dtb__225); Core_dTerm.f_Closure_closureBody = dtb__226 } }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 722 "Vuna/Compiler/Elab/Types.vuna"
and v_refineProj = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : string) (mc4 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : int) (mc6 : int) -> (match mc2 with
  | Core_dTerm.C_Value_VCon (dtb__227, dtb__228) -> (match ((Core_dEval.v_argAt mc5) dtb__228) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__229) -> (((v_refineValue mc0) mc1) dtb__229)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj ((Core_dTerm.C_Value_VCon (dtb__227, dtb__228)), mc3, mc4, mc5, mc6))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (mc2, mc3, mc4, mc5, mc6))
))

# 654 "Vuna/Compiler/Elab/Types.vuna"
let v_refinedEnv = (fun (mc0 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> ((B_dData_dList.v_map ((v_refineValue mc0) Core_dTerm.v_defaultFuel)) mc1)
))

# 639 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefine = (fun (mc0 : t_Ctx) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | { f_Ctx_ctxItems = dtb__230; f_Ctx_ctxEnvF = dtb__231; f_Ctx_ctxRefVals = dtb__232; f_Ctx_ctxDepthF = dtb__233; f_Ctx_ctxEnvRF = dtb__234 } -> (let refs2 = ((B_dData_dList.v_append dtb__232) mc1) in { f_Ctx_ctxItems = dtb__230; f_Ctx_ctxEnvF = dtb__231; f_Ctx_ctxRefVals = refs2; f_Ctx_ctxDepthF = dtb__233; f_Ctx_ctxEnvRF = ((v_refinedEnv refs2) dtb__231) })
  | _ -> failwith "DT: impossible branch"
))

# 734 "Vuna/Compiler/Elab/Types.vuna"
let v_evalCtx = (fun (ctx : t_Ctx) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval (v_ctxEnvRefined ctx)) ty))

# 739 "Vuna/Compiler/Elab/Types.vuna"
let v_varTypeValue = (fun (ctx : t_Ctx) (idx : int) (ty : Core_dTerm.t_Term) -> ((Core_dEval.v_eval (v_ctxEnvRefined ctx)) (((Core_dTerm.v_shift 0) (idx + 1)) ty)))

# 742 "Vuna/Compiler/Elab/Types.vuna"
let v_emptyCtx = { f_Ctx_ctxItems = B_dData_dList.C_List_Nil; f_Ctx_ctxEnvF = B_dData_dList.C_List_Nil; f_Ctx_ctxRefVals = B_dData_dList.C_List_Nil; f_Ctx_ctxDepthF = 0; f_Ctx_ctxEnvRF = B_dData_dList.C_List_Nil }

# 748 "Vuna/Compiler/Elab/Types.vuna"
let v_errAt = (fun (sp : Base_dSource.t_Span) (msg : string) -> ((Base_dDiag.v_rawAt sp) msg))

# 782 "Vuna/Compiler/Elab/Types.vuna"
let v_solsToTbl = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) sols) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil)))

# 785 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutDefTbl = (fun (ec : t_Ec) (deftbl2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) -> { ec with f_Ec_ecDefTbl = deftbl2 })

# 65 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorName = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__235; f_DtCtor_dtCtorFamily = dtb__236; f_DtCtor_dtCtorTelescope = dtb__237; f_DtCtor_dtCtorType = dtb__238; f_DtCtor_dtCtorSpan = dtb__239 } -> dtb__235
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorFamily = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__240; f_DtCtor_dtCtorFamily = dtb__241; f_DtCtor_dtCtorTelescope = dtb__242; f_DtCtor_dtCtorType = dtb__243; f_DtCtor_dtCtorSpan = dtb__244 } -> dtb__241
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorTelescope = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__245; f_DtCtor_dtCtorFamily = dtb__246; f_DtCtor_dtCtorTelescope = dtb__247; f_DtCtor_dtCtorType = dtb__248; f_DtCtor_dtCtorSpan = dtb__249 } -> dtb__247
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorType = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__250; f_DtCtor_dtCtorFamily = dtb__251; f_DtCtor_dtCtorTelescope = dtb__252; f_DtCtor_dtCtorType = dtb__253; f_DtCtor_dtCtorSpan = dtb__254 } -> dtb__253
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Elab/Types.vuna"
let v_dtCtorSpan = (fun (p : t_DtCtor) -> (match p with
  | { f_DtCtor_dtCtorName = dtb__255; f_DtCtor_dtCtorFamily = dtb__256; f_DtCtor_dtCtorTelescope = dtb__257; f_DtCtor_dtCtorType = dtb__258; f_DtCtor_dtCtorSpan = dtb__259 } -> dtb__259
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldName = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__260; f_DtFieldMeta_dtFieldIndex = dtb__261; f_DtFieldMeta_dtFieldType = dtb__262 } -> dtb__260
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldIndex = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__263; f_DtFieldMeta_dtFieldIndex = dtb__264; f_DtFieldMeta_dtFieldType = dtb__265 } -> dtb__264
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Elab/Types.vuna"
let v_dtFieldType = (fun (p : t_DtFieldMeta) -> (match p with
  | { f_DtFieldMeta_dtFieldName = dtb__266; f_DtFieldMeta_dtFieldIndex = dtb__267; f_DtFieldMeta_dtFieldType = dtb__268 } -> dtb__268
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataName = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__269; f_DtData_dtDataParams = dtb__270; f_DtData_dtDataCtors = dtb__271; f_DtData_dtDataKind = dtb__272; f_DtData_dtDataViaClasses = dtb__273; f_DtData_dtDataLinear = dtb__274; f_DtData_dtDataNewtype = dtb__275; f_DtData_dtDataFields = dtb__276; f_DtData_dtDataIsRecord = dtb__277 } -> dtb__269
  | _ -> failwith "DT: impossible branch"
))

# 524 "Vuna/Compiler/Elab/Types.vuna"
let rec v_memDataNameIn = (fun (mc0 : string) (mc1 : t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (if ((v_dtDataName dtb__278) = mc0) then true else ((v_memDataNameIn mc0) dtb__279))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataParams = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__280; f_DtData_dtDataParams = dtb__281; f_DtData_dtDataCtors = dtb__282; f_DtData_dtDataKind = dtb__283; f_DtData_dtDataViaClasses = dtb__284; f_DtData_dtDataLinear = dtb__285; f_DtData_dtDataNewtype = dtb__286; f_DtData_dtDataFields = dtb__287; f_DtData_dtDataIsRecord = dtb__288 } -> dtb__281
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataCtors = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__289; f_DtData_dtDataParams = dtb__290; f_DtData_dtDataCtors = dtb__291; f_DtData_dtDataKind = dtb__292; f_DtData_dtDataViaClasses = dtb__293; f_DtData_dtDataLinear = dtb__294; f_DtData_dtDataNewtype = dtb__295; f_DtData_dtDataFields = dtb__296; f_DtData_dtDataIsRecord = dtb__297 } -> dtb__291
  | _ -> failwith "DT: impossible branch"
))

# 561 "Vuna/Compiler/Elab/Types.vuna"
let v_dataCtorPairs = (fun (d : t_DtData) -> ((B_dData_dList.v_map (fun (c : t_DtCtor) -> { B_dData_dPair.f_Pair_first = (v_dtCtorName c); B_dData_dPair.f_Pair_second = c })) (v_dtDataCtors d)))

# 558 "Vuna/Compiler/Elab/Types.vuna"
let v_ctorTblOfDatas = (fun (datas : t_DtData B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_concatMap v_dataCtorPairs) datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 85 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataKind = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__298; f_DtData_dtDataParams = dtb__299; f_DtData_dtDataCtors = dtb__300; f_DtData_dtDataKind = dtb__301; f_DtData_dtDataViaClasses = dtb__302; f_DtData_dtDataLinear = dtb__303; f_DtData_dtDataNewtype = dtb__304; f_DtData_dtDataFields = dtb__305; f_DtData_dtDataIsRecord = dtb__306 } -> dtb__301
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataViaClasses = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__307; f_DtData_dtDataParams = dtb__308; f_DtData_dtDataCtors = dtb__309; f_DtData_dtDataKind = dtb__310; f_DtData_dtDataViaClasses = dtb__311; f_DtData_dtDataLinear = dtb__312; f_DtData_dtDataNewtype = dtb__313; f_DtData_dtDataFields = dtb__314; f_DtData_dtDataIsRecord = dtb__315 } -> dtb__311
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataLinear = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__316; f_DtData_dtDataParams = dtb__317; f_DtData_dtDataCtors = dtb__318; f_DtData_dtDataKind = dtb__319; f_DtData_dtDataViaClasses = dtb__320; f_DtData_dtDataLinear = dtb__321; f_DtData_dtDataNewtype = dtb__322; f_DtData_dtDataFields = dtb__323; f_DtData_dtDataIsRecord = dtb__324 } -> dtb__321
  | _ -> failwith "DT: impossible branch"
))

# 598 "Vuna/Compiler/Elab/Types.vuna"
let rec v_datasHaveLinear = (fun (mc0 : t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__325, dtb__326) -> (if (v_dtDataLinear dtb__325) then true else (v_datasHaveLinear dtb__326))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataNewtype = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__327; f_DtData_dtDataParams = dtb__328; f_DtData_dtDataCtors = dtb__329; f_DtData_dtDataKind = dtb__330; f_DtData_dtDataViaClasses = dtb__331; f_DtData_dtDataLinear = dtb__332; f_DtData_dtDataNewtype = dtb__333; f_DtData_dtDataFields = dtb__334; f_DtData_dtDataIsRecord = dtb__335 } -> dtb__333
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataFields = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__336; f_DtData_dtDataParams = dtb__337; f_DtData_dtDataCtors = dtb__338; f_DtData_dtDataKind = dtb__339; f_DtData_dtDataViaClasses = dtb__340; f_DtData_dtDataLinear = dtb__341; f_DtData_dtDataNewtype = dtb__342; f_DtData_dtDataFields = dtb__343; f_DtData_dtDataIsRecord = dtb__344 } -> dtb__343
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vuna/Compiler/Elab/Types.vuna"
let v_dtDataIsRecord = (fun (p : t_DtData) -> (match p with
  | { f_DtData_dtDataName = dtb__345; f_DtData_dtDataParams = dtb__346; f_DtData_dtDataCtors = dtb__347; f_DtData_dtDataKind = dtb__348; f_DtData_dtDataViaClasses = dtb__349; f_DtData_dtDataLinear = dtb__350; f_DtData_dtDataNewtype = dtb__351; f_DtData_dtDataFields = dtb__352; f_DtData_dtDataIsRecord = dtb__353 } -> dtb__353
  | _ -> failwith "DT: impossible branch"
))

# 102 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalMeta = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__354; f_DtGoal_dtGoalSpan = dtb__355; f_DtGoal_dtGoalType = dtb__356; f_DtGoal_dtGoalCtx = dtb__357; f_DtGoal_dtGoalName = dtb__358 } -> dtb__354
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalSpan = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__359; f_DtGoal_dtGoalSpan = dtb__360; f_DtGoal_dtGoalType = dtb__361; f_DtGoal_dtGoalCtx = dtb__362; f_DtGoal_dtGoalName = dtb__363 } -> dtb__360
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalType = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__364; f_DtGoal_dtGoalSpan = dtb__365; f_DtGoal_dtGoalType = dtb__366; f_DtGoal_dtGoalCtx = dtb__367; f_DtGoal_dtGoalName = dtb__368 } -> dtb__366
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalCtx = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__369; f_DtGoal_dtGoalSpan = dtb__370; f_DtGoal_dtGoalType = dtb__371; f_DtGoal_dtGoalCtx = dtb__372; f_DtGoal_dtGoalName = dtb__373 } -> dtb__372
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Compiler/Elab/Types.vuna"
let v_dtGoalName = (fun (p : t_DtGoal) -> (match p with
  | { f_DtGoal_dtGoalMeta = dtb__374; f_DtGoal_dtGoalSpan = dtb__375; f_DtGoal_dtGoalType = dtb__376; f_DtGoal_dtGoalCtx = dtb__377; f_DtGoal_dtGoalName = dtb__378 } -> dtb__378
  | _ -> failwith "DT: impossible branch"
))

# 110 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassName = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__379; f_DtClass_dtClassParams = dtb__380; f_DtClass_dtClassSupers = dtb__381; f_DtClass_dtClassMethods = dtb__382; f_DtClass_dtClassFieldTys = dtb__383; f_DtClass_dtClassMethodSpans = dtb__384 } -> dtb__379
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassParams = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__385; f_DtClass_dtClassParams = dtb__386; f_DtClass_dtClassSupers = dtb__387; f_DtClass_dtClassMethods = dtb__388; f_DtClass_dtClassFieldTys = dtb__389; f_DtClass_dtClassMethodSpans = dtb__390 } -> dtb__386
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassSupers = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__391; f_DtClass_dtClassParams = dtb__392; f_DtClass_dtClassSupers = dtb__393; f_DtClass_dtClassMethods = dtb__394; f_DtClass_dtClassFieldTys = dtb__395; f_DtClass_dtClassMethodSpans = dtb__396 } -> dtb__393
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethods = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__397; f_DtClass_dtClassParams = dtb__398; f_DtClass_dtClassSupers = dtb__399; f_DtClass_dtClassMethods = dtb__400; f_DtClass_dtClassFieldTys = dtb__401; f_DtClass_dtClassMethodSpans = dtb__402 } -> dtb__400
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassFieldTys = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__403; f_DtClass_dtClassParams = dtb__404; f_DtClass_dtClassSupers = dtb__405; f_DtClass_dtClassMethods = dtb__406; f_DtClass_dtClassFieldTys = dtb__407; f_DtClass_dtClassMethodSpans = dtb__408 } -> dtb__407
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Elab/Types.vuna"
let v_dtClassMethodSpans = (fun (p : t_DtClass) -> (match p with
  | { f_DtClass_dtClassName = dtb__409; f_DtClass_dtClassParams = dtb__410; f_DtClass_dtClassSupers = dtb__411; f_DtClass_dtClassMethods = dtb__412; f_DtClass_dtClassFieldTys = dtb__413; f_DtClass_dtClassMethodSpans = dtb__414 } -> dtb__414
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstName = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__415; f_DtInst_dtInstSym = dtb__416; f_DtInst_dtInstKey = dtb__417; f_DtInst_dtInstTele = dtb__418; f_DtInst_dtInstCtx = dtb__419; f_DtInst_dtInstHead = dtb__420; f_DtInst_dtInstSpan = dtb__421 } -> dtb__415
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSym = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__422; f_DtInst_dtInstSym = dtb__423; f_DtInst_dtInstKey = dtb__424; f_DtInst_dtInstTele = dtb__425; f_DtInst_dtInstCtx = dtb__426; f_DtInst_dtInstHead = dtb__427; f_DtInst_dtInstSpan = dtb__428 } -> dtb__423
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vuna/Compiler/Elab/Types.vuna"
let rec v_allBucketsMatch = (fun (mc0 : t_DtInst B_dData_dList.t_List) (mc1 : (string, t_DtInst B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__429, dtb__430) -> (match dtb__429 with
  | { B_dData_dPair.f_Pair_first = dtb__431; B_dData_dPair.f_Pair_second = dtb__432 } -> (if ((v_instNamesEq ((B_dData_dList.v_map v_dtInstSym) dtb__432)) ((B_dData_dList.v_map v_dtInstSym) ((B_dData_dList.v_filter (fun (i : t_DtInst) -> ((v_instFamilyOf i) = dtb__431))) mc0))) then ((v_allBucketsMatch mc0) dtb__430) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 317 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInstsAudit = (fun (mc0 : t_Ec) -> (match mc0 with
  | { f_Ec_ecNext = dtb__433; f_Ec_ecSols = dtb__434; f_Ec_ecDefsRev = dtb__435; f_Ec_ecDatas = dtb__436; f_Ec_ecDepthOfMeta = dtb__437; f_Ec_ecGoals = dtb__438; f_Ec_ecInsts = dtb__439; f_Ec_ecClasses = dtb__440; f_Ec_ecConstraints = dtb__441; f_Ec_ecDefTbl = dtb__442; f_Ec_ecGlobalsTbl = dtb__443; f_Ec_ecSolTbl = dtb__444; f_Ec_ecDepthTbl = dtb__445; f_Ec_ecGlobalsComplete = dtb__446; f_Ec_ecClausesTbl = dtb__447; f_Ec_ecCtorTbl = dtb__448; f_Ec_ecHasLinear = dtb__449; f_Ec_ecMetaSpans = dtb__450; f_Ec_ecUseSpans = dtb__451; f_Ec_ecWarnings = dtb__452; f_Ec_ecCounters = dtb__453; f_Ec_ecErrors = dtb__454 } -> (let pairs = (B_dContainer_dHashMap.v_toList (dtb__439).f_InstStore_instsByFamily) in (let list = (dtb__439).f_InstStore_instsList in (if ((v_bucketCount pairs) = (B_dData_dList.v_length list)) then ((v_allBucketsMatch list) pairs) else false)))
  | _ -> failwith "DT: impossible branch"
))

# 129 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstKey = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__455; f_DtInst_dtInstSym = dtb__456; f_DtInst_dtInstKey = dtb__457; f_DtInst_dtInstTele = dtb__458; f_DtInst_dtInstCtx = dtb__459; f_DtInst_dtInstHead = dtb__460; f_DtInst_dtInstSpan = dtb__461 } -> dtb__457
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstTele = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__462; f_DtInst_dtInstSym = dtb__463; f_DtInst_dtInstKey = dtb__464; f_DtInst_dtInstTele = dtb__465; f_DtInst_dtInstCtx = dtb__466; f_DtInst_dtInstHead = dtb__467; f_DtInst_dtInstSpan = dtb__468 } -> dtb__465
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstCtx = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__469; f_DtInst_dtInstSym = dtb__470; f_DtInst_dtInstKey = dtb__471; f_DtInst_dtInstTele = dtb__472; f_DtInst_dtInstCtx = dtb__473; f_DtInst_dtInstHead = dtb__474; f_DtInst_dtInstSpan = dtb__475 } -> dtb__473
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstHead = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__476; f_DtInst_dtInstSym = dtb__477; f_DtInst_dtInstKey = dtb__478; f_DtInst_dtInstTele = dtb__479; f_DtInst_dtInstCtx = dtb__480; f_DtInst_dtInstHead = dtb__481; f_DtInst_dtInstSpan = dtb__482 } -> dtb__481
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Compiler/Elab/Types.vuna"
let v_dtInstSpan = (fun (p : t_DtInst) -> (match p with
  | { f_DtInst_dtInstName = dtb__483; f_DtInst_dtInstSym = dtb__484; f_DtInst_dtInstKey = dtb__485; f_DtInst_dtInstTele = dtb__486; f_DtInst_dtInstCtx = dtb__487; f_DtInst_dtInstHead = dtb__488; f_DtInst_dtInstSpan = dtb__489 } -> dtb__489
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Elab/Types.vuna"
let v_instsList = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__490; f_InstStore_instsByFamily = dtb__491 } -> dtb__490
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Elab/Types.vuna"
let v_instsByFamily = (fun (p : t_InstStore) -> (match p with
  | { f_InstStore_instsList = dtb__492; f_InstStore_instsByFamily = dtb__493 } -> dtb__493
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Elab/Types.vuna"
let v_conId = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__494; f_Constraint_conKind = dtb__495; f_Constraint_conMeta = dtb__496; f_Constraint_conDom = dtb__497; f_Constraint_conSpan = dtb__498; f_Constraint_conDepth = dtb__499 } -> dtb__494
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Elab/Types.vuna"
let v_conKind = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__500; f_Constraint_conKind = dtb__501; f_Constraint_conMeta = dtb__502; f_Constraint_conDom = dtb__503; f_Constraint_conSpan = dtb__504; f_Constraint_conDepth = dtb__505 } -> dtb__501
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vuna/Compiler/Elab/Types.vuna"
let v_conMeta = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__506; f_Constraint_conKind = dtb__507; f_Constraint_conMeta = dtb__508; f_Constraint_conDom = dtb__509; f_Constraint_conSpan = dtb__510; f_Constraint_conDepth = dtb__511 } -> dtb__508
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Compiler/Elab/Types.vuna"
let v_conDom = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__512; f_Constraint_conKind = dtb__513; f_Constraint_conMeta = dtb__514; f_Constraint_conDom = dtb__515; f_Constraint_conSpan = dtb__516; f_Constraint_conDepth = dtb__517 } -> dtb__515
  | _ -> failwith "DT: impossible branch"
))

# 214 "Vuna/Compiler/Elab/Types.vuna"
let v_conSpan = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__518; f_Constraint_conKind = dtb__519; f_Constraint_conMeta = dtb__520; f_Constraint_conDom = dtb__521; f_Constraint_conSpan = dtb__522; f_Constraint_conDepth = dtb__523 } -> dtb__522
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vuna/Compiler/Elab/Types.vuna"
let v_conDepth = (fun (p : t_Constraint) -> (match p with
  | { f_Constraint_conId = dtb__524; f_Constraint_conKind = dtb__525; f_Constraint_conMeta = dtb__526; f_Constraint_conDom = dtb__527; f_Constraint_conSpan = dtb__528; f_Constraint_conDepth = dtb__529 } -> dtb__529
  | _ -> failwith "DT: impossible branch"
))

# 220 "Vuna/Compiler/Elab/Types.vuna"
let v_csPending = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__530; f_ConstraintStore_csNextId = dtb__531; f_ConstraintStore_csTried = dtb__532; f_ConstraintStore_csPassNext = dtb__533; f_ConstraintStore_csPassSols = dtb__534; f_ConstraintStore_csCtorIndexComplete = dtb__535 } -> dtb__530
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Elab/Types.vuna"
let v_csNextId = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__536; f_ConstraintStore_csNextId = dtb__537; f_ConstraintStore_csTried = dtb__538; f_ConstraintStore_csPassNext = dtb__539; f_ConstraintStore_csPassSols = dtb__540; f_ConstraintStore_csCtorIndexComplete = dtb__541 } -> dtb__537
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vuna/Compiler/Elab/Types.vuna"
let v_csTried = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__542; f_ConstraintStore_csNextId = dtb__543; f_ConstraintStore_csTried = dtb__544; f_ConstraintStore_csPassNext = dtb__545; f_ConstraintStore_csPassSols = dtb__546; f_ConstraintStore_csCtorIndexComplete = dtb__547 } -> dtb__544
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Elab/Types.vuna"
let v_csPassNext = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__548; f_ConstraintStore_csNextId = dtb__549; f_ConstraintStore_csTried = dtb__550; f_ConstraintStore_csPassNext = dtb__551; f_ConstraintStore_csPassSols = dtb__552; f_ConstraintStore_csCtorIndexComplete = dtb__553 } -> dtb__551
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Elab/Types.vuna"
let v_csPassSols = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__554; f_ConstraintStore_csNextId = dtb__555; f_ConstraintStore_csTried = dtb__556; f_ConstraintStore_csPassNext = dtb__557; f_ConstraintStore_csPassSols = dtb__558; f_ConstraintStore_csCtorIndexComplete = dtb__559 } -> dtb__558
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Elab/Types.vuna"
let v_csCtorIndexComplete = (fun (p : t_ConstraintStore) -> (match p with
  | { f_ConstraintStore_csPending = dtb__560; f_ConstraintStore_csNextId = dtb__561; f_ConstraintStore_csTried = dtb__562; f_ConstraintStore_csPassNext = dtb__563; f_ConstraintStore_csPassSols = dtb__564; f_ConstraintStore_csCtorIndexComplete = dtb__565 } -> dtb__565
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNext = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__566; f_Ec_ecSols = dtb__567; f_Ec_ecDefsRev = dtb__568; f_Ec_ecDatas = dtb__569; f_Ec_ecDepthOfMeta = dtb__570; f_Ec_ecGoals = dtb__571; f_Ec_ecInsts = dtb__572; f_Ec_ecClasses = dtb__573; f_Ec_ecConstraints = dtb__574; f_Ec_ecDefTbl = dtb__575; f_Ec_ecGlobalsTbl = dtb__576; f_Ec_ecSolTbl = dtb__577; f_Ec_ecDepthTbl = dtb__578; f_Ec_ecGlobalsComplete = dtb__579; f_Ec_ecClausesTbl = dtb__580; f_Ec_ecCtorTbl = dtb__581; f_Ec_ecHasLinear = dtb__582; f_Ec_ecMetaSpans = dtb__583; f_Ec_ecUseSpans = dtb__584; f_Ec_ecWarnings = dtb__585; f_Ec_ecCounters = dtb__586; f_Ec_ecErrors = dtb__587 } -> dtb__566
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSols = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__588; f_Ec_ecSols = dtb__589; f_Ec_ecDefsRev = dtb__590; f_Ec_ecDatas = dtb__591; f_Ec_ecDepthOfMeta = dtb__592; f_Ec_ecGoals = dtb__593; f_Ec_ecInsts = dtb__594; f_Ec_ecClasses = dtb__595; f_Ec_ecConstraints = dtb__596; f_Ec_ecDefTbl = dtb__597; f_Ec_ecGlobalsTbl = dtb__598; f_Ec_ecSolTbl = dtb__599; f_Ec_ecDepthTbl = dtb__600; f_Ec_ecGlobalsComplete = dtb__601; f_Ec_ecClausesTbl = dtb__602; f_Ec_ecCtorTbl = dtb__603; f_Ec_ecHasLinear = dtb__604; f_Ec_ecMetaSpans = dtb__605; f_Ec_ecUseSpans = dtb__606; f_Ec_ecWarnings = dtb__607; f_Ec_ecCounters = dtb__608; f_Ec_ecErrors = dtb__609 } -> dtb__589
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefsRev = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__610; f_Ec_ecSols = dtb__611; f_Ec_ecDefsRev = dtb__612; f_Ec_ecDatas = dtb__613; f_Ec_ecDepthOfMeta = dtb__614; f_Ec_ecGoals = dtb__615; f_Ec_ecInsts = dtb__616; f_Ec_ecClasses = dtb__617; f_Ec_ecConstraints = dtb__618; f_Ec_ecDefTbl = dtb__619; f_Ec_ecGlobalsTbl = dtb__620; f_Ec_ecSolTbl = dtb__621; f_Ec_ecDepthTbl = dtb__622; f_Ec_ecGlobalsComplete = dtb__623; f_Ec_ecClausesTbl = dtb__624; f_Ec_ecCtorTbl = dtb__625; f_Ec_ecHasLinear = dtb__626; f_Ec_ecMetaSpans = dtb__627; f_Ec_ecUseSpans = dtb__628; f_Ec_ecWarnings = dtb__629; f_Ec_ecCounters = dtb__630; f_Ec_ecErrors = dtb__631 } -> dtb__612
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDatas = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__632; f_Ec_ecSols = dtb__633; f_Ec_ecDefsRev = dtb__634; f_Ec_ecDatas = dtb__635; f_Ec_ecDepthOfMeta = dtb__636; f_Ec_ecGoals = dtb__637; f_Ec_ecInsts = dtb__638; f_Ec_ecClasses = dtb__639; f_Ec_ecConstraints = dtb__640; f_Ec_ecDefTbl = dtb__641; f_Ec_ecGlobalsTbl = dtb__642; f_Ec_ecSolTbl = dtb__643; f_Ec_ecDepthTbl = dtb__644; f_Ec_ecGlobalsComplete = dtb__645; f_Ec_ecClausesTbl = dtb__646; f_Ec_ecCtorTbl = dtb__647; f_Ec_ecHasLinear = dtb__648; f_Ec_ecMetaSpans = dtb__649; f_Ec_ecUseSpans = dtb__650; f_Ec_ecWarnings = dtb__651; f_Ec_ecCounters = dtb__652; f_Ec_ecErrors = dtb__653 } -> dtb__635
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthOfMeta = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__654; f_Ec_ecSols = dtb__655; f_Ec_ecDefsRev = dtb__656; f_Ec_ecDatas = dtb__657; f_Ec_ecDepthOfMeta = dtb__658; f_Ec_ecGoals = dtb__659; f_Ec_ecInsts = dtb__660; f_Ec_ecClasses = dtb__661; f_Ec_ecConstraints = dtb__662; f_Ec_ecDefTbl = dtb__663; f_Ec_ecGlobalsTbl = dtb__664; f_Ec_ecSolTbl = dtb__665; f_Ec_ecDepthTbl = dtb__666; f_Ec_ecGlobalsComplete = dtb__667; f_Ec_ecClausesTbl = dtb__668; f_Ec_ecCtorTbl = dtb__669; f_Ec_ecHasLinear = dtb__670; f_Ec_ecMetaSpans = dtb__671; f_Ec_ecUseSpans = dtb__672; f_Ec_ecWarnings = dtb__673; f_Ec_ecCounters = dtb__674; f_Ec_ecErrors = dtb__675 } -> dtb__658
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGoals = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__676; f_Ec_ecSols = dtb__677; f_Ec_ecDefsRev = dtb__678; f_Ec_ecDatas = dtb__679; f_Ec_ecDepthOfMeta = dtb__680; f_Ec_ecGoals = dtb__681; f_Ec_ecInsts = dtb__682; f_Ec_ecClasses = dtb__683; f_Ec_ecConstraints = dtb__684; f_Ec_ecDefTbl = dtb__685; f_Ec_ecGlobalsTbl = dtb__686; f_Ec_ecSolTbl = dtb__687; f_Ec_ecDepthTbl = dtb__688; f_Ec_ecGlobalsComplete = dtb__689; f_Ec_ecClausesTbl = dtb__690; f_Ec_ecCtorTbl = dtb__691; f_Ec_ecHasLinear = dtb__692; f_Ec_ecMetaSpans = dtb__693; f_Ec_ecUseSpans = dtb__694; f_Ec_ecWarnings = dtb__695; f_Ec_ecCounters = dtb__696; f_Ec_ecErrors = dtb__697 } -> dtb__681
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddGoal = (fun (ec : t_Ec) (g : t_DtGoal) -> { ec with f_Ec_ecGoals = ((B_dData_dList.v_append (v_ecGoals ec)) (B_dData_dList.C_List__x58__x58_ (g, B_dData_dList.C_List_Nil))) })

# 251 "Vuna/Compiler/Elab/Types.vuna"
let v_ecInsts = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__698; f_Ec_ecSols = dtb__699; f_Ec_ecDefsRev = dtb__700; f_Ec_ecDatas = dtb__701; f_Ec_ecDepthOfMeta = dtb__702; f_Ec_ecGoals = dtb__703; f_Ec_ecInsts = dtb__704; f_Ec_ecClasses = dtb__705; f_Ec_ecConstraints = dtb__706; f_Ec_ecDefTbl = dtb__707; f_Ec_ecGlobalsTbl = dtb__708; f_Ec_ecSolTbl = dtb__709; f_Ec_ecDepthTbl = dtb__710; f_Ec_ecGlobalsComplete = dtb__711; f_Ec_ecClausesTbl = dtb__712; f_Ec_ecCtorTbl = dtb__713; f_Ec_ecHasLinear = dtb__714; f_Ec_ecMetaSpans = dtb__715; f_Ec_ecUseSpans = dtb__716; f_Ec_ecWarnings = dtb__717; f_Ec_ecCounters = dtb__718; f_Ec_ecErrors = dtb__719 } -> dtb__704
  | _ -> failwith "DT: impossible branch"
))

# 358 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInstRaw = (fun (ec : t_Ec) (i : t_DtInst) -> { ec with f_Ec_ecInsts = ((v_instStorePush (v_ecInsts ec)) i) })

# 346 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddInst = (fun (ec : t_Ec) (i : t_DtInst) -> (if ((v_hasInstKey (i).f_DtInst_dtInstKey) (v_ecInstList ec)) then ec else ((v_ecAddInstRaw ec) i)))

# 252 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClasses = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__720; f_Ec_ecSols = dtb__721; f_Ec_ecDefsRev = dtb__722; f_Ec_ecDatas = dtb__723; f_Ec_ecDepthOfMeta = dtb__724; f_Ec_ecGoals = dtb__725; f_Ec_ecInsts = dtb__726; f_Ec_ecClasses = dtb__727; f_Ec_ecConstraints = dtb__728; f_Ec_ecDefTbl = dtb__729; f_Ec_ecGlobalsTbl = dtb__730; f_Ec_ecSolTbl = dtb__731; f_Ec_ecDepthTbl = dtb__732; f_Ec_ecGlobalsComplete = dtb__733; f_Ec_ecClausesTbl = dtb__734; f_Ec_ecCtorTbl = dtb__735; f_Ec_ecHasLinear = dtb__736; f_Ec_ecMetaSpans = dtb__737; f_Ec_ecUseSpans = dtb__738; f_Ec_ecWarnings = dtb__739; f_Ec_ecCounters = dtb__740; f_Ec_ecErrors = dtb__741 } -> dtb__727
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddClass = (fun (ec : t_Ec) (c : t_DtClass) -> { ec with f_Ec_ecClasses = ((B_dData_dList.v_append (v_ecClasses ec)) (B_dData_dList.C_List__x58__x58_ (c, B_dData_dList.C_List_Nil))) })

# 254 "Vuna/Compiler/Elab/Types.vuna"
let v_ecConstraints = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__742; f_Ec_ecSols = dtb__743; f_Ec_ecDefsRev = dtb__744; f_Ec_ecDatas = dtb__745; f_Ec_ecDepthOfMeta = dtb__746; f_Ec_ecGoals = dtb__747; f_Ec_ecInsts = dtb__748; f_Ec_ecClasses = dtb__749; f_Ec_ecConstraints = dtb__750; f_Ec_ecDefTbl = dtb__751; f_Ec_ecGlobalsTbl = dtb__752; f_Ec_ecSolTbl = dtb__753; f_Ec_ecDepthTbl = dtb__754; f_Ec_ecGlobalsComplete = dtb__755; f_Ec_ecClausesTbl = dtb__756; f_Ec_ecCtorTbl = dtb__757; f_Ec_ecHasLinear = dtb__758; f_Ec_ecMetaSpans = dtb__759; f_Ec_ecUseSpans = dtb__760; f_Ec_ecWarnings = dtb__761; f_Ec_ecCounters = dtb__762; f_Ec_ecErrors = dtb__763 } -> dtb__750
  | _ -> failwith "DT: impossible branch"
))

# 371 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingList = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__764; f_ConstraintStore_csNextId = dtb__765; f_ConstraintStore_csTried = dtb__766; f_ConstraintStore_csPassNext = dtb__767; f_ConstraintStore_csPassSols = dtb__768; f_ConstraintStore_csCtorIndexComplete = dtb__769 } -> (B_dContainer_dQueue.v_toList dtb__764)
  | _ -> failwith "DT: impossible branch"
))

# 377 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPendingCount = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__770; f_ConstraintStore_csNextId = dtb__771; f_ConstraintStore_csTried = dtb__772; f_ConstraintStore_csPassNext = dtb__773; f_ConstraintStore_csPassSols = dtb__774; f_ConstraintStore_csCtorIndexComplete = dtb__775 } -> (B_dContainer_dQueue.v_size dtb__770)
  | _ -> failwith "DT: impossible branch"
))

# 383 "Vuna/Compiler/Elab/Types.vuna"
let v_ecNextConstraintId = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__776; f_ConstraintStore_csNextId = dtb__777; f_ConstraintStore_csTried = dtb__778; f_ConstraintStore_csPassNext = dtb__779; f_ConstraintStore_csPassSols = dtb__780; f_ConstraintStore_csCtorIndexComplete = dtb__781 } -> dtb__777
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPopPending = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__782; f_ConstraintStore_csNextId = dtb__783; f_ConstraintStore_csTried = dtb__784; f_ConstraintStore_csPassNext = dtb__785; f_ConstraintStore_csPassSols = dtb__786; f_ConstraintStore_csCtorIndexComplete = dtb__787 } -> (let nd_uscrut7 = (B_dContainer_dQueue.v_pop dtb__782) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__788) -> (match dtb__788 with
  | { B_dData_dPair.f_Pair_first = dtb__789; B_dData_dPair.f_Pair_second = dtb__790 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__789; B_dData_dPair.f_Pair_second = ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__790; f_ConstraintStore_csNextId = dtb__783; f_ConstraintStore_csTried = dtb__784; f_ConstraintStore_csPassNext = dtb__785; f_ConstraintStore_csPassSols = dtb__786; f_ConstraintStore_csCtorIndexComplete = dtb__787 }) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 399 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPushPending = (fun (ec : t_Ec) (c : t_Constraint) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__791; f_ConstraintStore_csNextId = dtb__792; f_ConstraintStore_csTried = dtb__793; f_ConstraintStore_csPassNext = dtb__794; f_ConstraintStore_csPassSols = dtb__795; f_ConstraintStore_csCtorIndexComplete = dtb__796 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = ((B_dContainer_dQueue.v_push c) dtb__791); f_ConstraintStore_csNextId = dtb__792; f_ConstraintStore_csTried = dtb__793; f_ConstraintStore_csPassNext = dtb__794; f_ConstraintStore_csPassSols = dtb__795; f_ConstraintStore_csCtorIndexComplete = dtb__796 })
  | _ -> failwith "DT: impossible branch"
))

# 408 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPending = (fun (ec : t_Ec) (pending2 : t_Constraint B_dData_dList.t_List) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__797; f_ConstraintStore_csNextId = dtb__798; f_ConstraintStore_csTried = dtb__799; f_ConstraintStore_csPassNext = dtb__800; f_ConstraintStore_csPassSols = dtb__801; f_ConstraintStore_csCtorIndexComplete = dtb__802 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = (B_dContainer_dQueue.v_fromList pending2); f_ConstraintStore_csNextId = dtb__798; f_ConstraintStore_csTried = dtb__799; f_ConstraintStore_csPassNext = dtb__800; f_ConstraintStore_csPassSols = dtb__801; f_ConstraintStore_csCtorIndexComplete = dtb__802 })
  | _ -> failwith "DT: impossible branch"
))

# 417 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddConstraint = (fun (ec : t_Ec) (kind : t_ConstraintKind) (meta : int) (dom : Core_dTerm.t_Value) (span : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (depth : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__803; f_ConstraintStore_csNextId = dtb__804; f_ConstraintStore_csTried = dtb__805; f_ConstraintStore_csPassNext = dtb__806; f_ConstraintStore_csPassSols = dtb__807; f_ConstraintStore_csCtorIndexComplete = dtb__808 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = ((B_dContainer_dQueue.v_push { f_Constraint_conId = dtb__804; f_Constraint_conKind = kind; f_Constraint_conMeta = meta; f_Constraint_conDom = dom; f_Constraint_conSpan = span; f_Constraint_conDepth = depth }) dtb__803); f_ConstraintStore_csNextId = (dtb__804 + 1); f_ConstraintStore_csTried = dtb__805; f_ConstraintStore_csPassNext = dtb__806; f_ConstraintStore_csPassSols = dtb__807; f_ConstraintStore_csCtorIndexComplete = dtb__808 })
  | _ -> failwith "DT: impossible branch"
))

# 427 "Vuna/Compiler/Elab/Types.vuna"
let v_ecTriedAt = (fun (ec : t_Ec) (cid : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__809; f_ConstraintStore_csNextId = dtb__810; f_ConstraintStore_csTried = dtb__811; f_ConstraintStore_csPassNext = dtb__812; f_ConstraintStore_csPassSols = dtb__813; f_ConstraintStore_csCtorIndexComplete = dtb__814 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) cid) dtb__811)
  | _ -> failwith "DT: impossible branch"
))

# 433 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRecordTried = (fun (ec : t_Ec) (cid : int) (epoch : int) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__815; f_ConstraintStore_csNextId = dtb__816; f_ConstraintStore_csTried = dtb__817; f_ConstraintStore_csPassNext = dtb__818; f_ConstraintStore_csPassSols = dtb__819; f_ConstraintStore_csCtorIndexComplete = dtb__820 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__815; f_ConstraintStore_csNextId = dtb__816; f_ConstraintStore_csTried = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) cid) epoch) dtb__817); f_ConstraintStore_csPassNext = dtb__818; f_ConstraintStore_csPassSols = dtb__819; f_ConstraintStore_csCtorIndexComplete = dtb__820 })
  | _ -> failwith "DT: impossible branch"
))

# 495 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorIndexComplete = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__821; f_ConstraintStore_csNextId = dtb__822; f_ConstraintStore_csTried = dtb__823; f_ConstraintStore_csPassNext = dtb__824; f_ConstraintStore_csPassSols = dtb__825; f_ConstraintStore_csCtorIndexComplete = dtb__826 } -> dtb__826
  | _ -> failwith "DT: impossible branch"
))

# 500 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutCtorIndexComplete = (fun (ec : t_Ec) (ok : bool) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__827; f_ConstraintStore_csNextId = dtb__828; f_ConstraintStore_csTried = dtb__829; f_ConstraintStore_csPassNext = dtb__830; f_ConstraintStore_csPassSols = dtb__831; f_ConstraintStore_csCtorIndexComplete = dtb__832 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__827; f_ConstraintStore_csNextId = dtb__828; f_ConstraintStore_csTried = dtb__829; f_ConstraintStore_csPassNext = dtb__830; f_ConstraintStore_csPassSols = dtb__831; f_ConstraintStore_csCtorIndexComplete = ok })
  | _ -> failwith "DT: impossible branch"
))

# 564 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutCtorTbl = (fun (ec : t_Ec) (ctortbl2 : (string, t_DtCtor) B_dContainer_dHashMap.t_HashMap) -> ((v_ecPutCtorIndexComplete { ec with f_Ec_ecCtorTbl = ctortbl2 }) true))

# 255 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDefTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__833; f_Ec_ecSols = dtb__834; f_Ec_ecDefsRev = dtb__835; f_Ec_ecDatas = dtb__836; f_Ec_ecDepthOfMeta = dtb__837; f_Ec_ecGoals = dtb__838; f_Ec_ecInsts = dtb__839; f_Ec_ecClasses = dtb__840; f_Ec_ecConstraints = dtb__841; f_Ec_ecDefTbl = dtb__842; f_Ec_ecGlobalsTbl = dtb__843; f_Ec_ecSolTbl = dtb__844; f_Ec_ecDepthTbl = dtb__845; f_Ec_ecGlobalsComplete = dtb__846; f_Ec_ecClausesTbl = dtb__847; f_Ec_ecCtorTbl = dtb__848; f_Ec_ecHasLinear = dtb__849; f_Ec_ecMetaSpans = dtb__850; f_Ec_ecUseSpans = dtb__851; f_Ec_ecWarnings = dtb__852; f_Ec_ecCounters = dtb__853; f_Ec_ecErrors = dtb__854 } -> dtb__842
  | _ -> failwith "DT: impossible branch"
))

# 531 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddDef = (fun (ec : t_Ec) (d : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) -> (let delta = (if ((v_memDataNameIn (B_dData_dPair.v_firstOf d)) (v_ecDatas ec)) then (v_ecDefTbl ec) else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (B_dData_dPair.v_firstOf d)) (B_dData_dPair.v_secondOf d)) (v_ecDefTbl ec))) in { ec with f_Ec_ecDefsRev = (B_dData_dList.C_List__x58__x58_ (d, (v_ecDefsRev ec))); f_Ec_ecDefTbl = delta }))

# 541 "Vuna/Compiler/Elab/Types.vuna"
let v_ecRemoveDefTbl = (fun (name : string) (ec : t_Ec) -> (let t = ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) (v_ecDefTbl ec)) in { ec with f_Ec_ecDefTbl = t }))

# 256 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__855; f_Ec_ecSols = dtb__856; f_Ec_ecDefsRev = dtb__857; f_Ec_ecDatas = dtb__858; f_Ec_ecDepthOfMeta = dtb__859; f_Ec_ecGoals = dtb__860; f_Ec_ecInsts = dtb__861; f_Ec_ecClasses = dtb__862; f_Ec_ecConstraints = dtb__863; f_Ec_ecDefTbl = dtb__864; f_Ec_ecGlobalsTbl = dtb__865; f_Ec_ecSolTbl = dtb__866; f_Ec_ecDepthTbl = dtb__867; f_Ec_ecGlobalsComplete = dtb__868; f_Ec_ecClausesTbl = dtb__869; f_Ec_ecCtorTbl = dtb__870; f_Ec_ecHasLinear = dtb__871; f_Ec_ecMetaSpans = dtb__872; f_Ec_ecUseSpans = dtb__873; f_Ec_ecWarnings = dtb__874; f_Ec_ecCounters = dtb__875; f_Ec_ecErrors = dtb__876 } -> dtb__865
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__877; f_Ec_ecSols = dtb__878; f_Ec_ecDefsRev = dtb__879; f_Ec_ecDatas = dtb__880; f_Ec_ecDepthOfMeta = dtb__881; f_Ec_ecGoals = dtb__882; f_Ec_ecInsts = dtb__883; f_Ec_ecClasses = dtb__884; f_Ec_ecConstraints = dtb__885; f_Ec_ecDefTbl = dtb__886; f_Ec_ecGlobalsTbl = dtb__887; f_Ec_ecSolTbl = dtb__888; f_Ec_ecDepthTbl = dtb__889; f_Ec_ecGlobalsComplete = dtb__890; f_Ec_ecClausesTbl = dtb__891; f_Ec_ecCtorTbl = dtb__892; f_Ec_ecHasLinear = dtb__893; f_Ec_ecMetaSpans = dtb__894; f_Ec_ecUseSpans = dtb__895; f_Ec_ecWarnings = dtb__896; f_Ec_ecCounters = dtb__897; f_Ec_ecErrors = dtb__898 } -> dtb__888
  | _ -> failwith "DT: impossible branch"
))

# 475 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutSols = (fun (ec : t_Ec) (sols2 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let delta = ((v_solsDelta (v_ecSols ec)) sols2) in (let soltbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) delta) (v_ecSolTbl ec)) in { ec with f_Ec_ecSols = sols2; f_Ec_ecSolTbl = soltbl2 })))

# 484 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsCountOf = (fun (ec : t_Ec) -> (B_dContainer_dHashMap.v_size (v_ecSolTbl ec)))

# 488 "Vuna/Compiler/Elab/Types.vuna"
let v_ecPutPassMarker = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__899; f_ConstraintStore_csNextId = dtb__900; f_ConstraintStore_csTried = dtb__901; f_ConstraintStore_csPassNext = dtb__902; f_ConstraintStore_csPassSols = dtb__903; f_ConstraintStore_csCtorIndexComplete = dtb__904 } -> ((v_ecPutConstraints ec) { f_ConstraintStore_csPending = dtb__899; f_ConstraintStore_csNextId = dtb__900; f_ConstraintStore_csTried = dtb__901; f_ConstraintStore_csPassNext = dtb__900; f_ConstraintStore_csPassSols = (v_ecSolsCountOf ec); f_ConstraintStore_csCtorIndexComplete = dtb__904 })
  | _ -> failwith "DT: impossible branch"
))

# 507 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDictPassIdle = (fun (ec : t_Ec) -> (match (v_ecConstraints ec) with
  | { f_ConstraintStore_csPending = dtb__905; f_ConstraintStore_csNextId = dtb__906; f_ConstraintStore_csTried = dtb__907; f_ConstraintStore_csPassNext = dtb__908; f_ConstraintStore_csPassSols = dtb__909; f_ConstraintStore_csCtorIndexComplete = dtb__910 } -> (if (dtb__908 = dtb__906) then (dtb__909 = (v_ecSolsCountOf ec)) else false)
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vuna/Compiler/Elab/Types.vuna"
let v_ecDepthTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__911; f_Ec_ecSols = dtb__912; f_Ec_ecDefsRev = dtb__913; f_Ec_ecDatas = dtb__914; f_Ec_ecDepthOfMeta = dtb__915; f_Ec_ecGoals = dtb__916; f_Ec_ecInsts = dtb__917; f_Ec_ecClasses = dtb__918; f_Ec_ecConstraints = dtb__919; f_Ec_ecDefTbl = dtb__920; f_Ec_ecGlobalsTbl = dtb__921; f_Ec_ecSolTbl = dtb__922; f_Ec_ecDepthTbl = dtb__923; f_Ec_ecGlobalsComplete = dtb__924; f_Ec_ecClausesTbl = dtb__925; f_Ec_ecCtorTbl = dtb__926; f_Ec_ecHasLinear = dtb__927; f_Ec_ecMetaSpans = dtb__928; f_Ec_ecUseSpans = dtb__929; f_Ec_ecWarnings = dtb__930; f_Ec_ecCounters = dtb__931; f_Ec_ecErrors = dtb__932 } -> dtb__923
  | _ -> failwith "DT: impossible branch"
))

# 472 "Vuna/Compiler/Elab/Types.vuna"
let v_ecSolsP = (fun (ec : t_Ec) -> (((Core_dTerm.v_solsOf (v_ecSolTbl ec)) (v_ecSols ec)) (v_ecDepthTbl ec)))

# 752 "Vuna/Compiler/Elab/Types.vuna"
let v_newMeta = (fun (ctx : t_Ctx) (ec : t_Ec) -> (let n = (v_ecNext ec) in (let d = (v_ctxDepth ctx) in (let dptbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) n) d) (v_ecDepthTbl ec)) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TMeta (n)); B_dData_dPair.f_Pair_second = { ec with f_Ec_ecNext = (n + 1); f_Ec_ecDepthOfMeta = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = n; B_dData_dPair.f_Pair_second = d }, (v_ecDepthOfMeta ec))); f_Ec_ecDepthTbl = dptbl2 } }))))

# 761 "Vuna/Compiler/Elab/Types.vuna"
let v_forceVal = (fun (ec : t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (v_ecDefTbl ec)) (v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 259 "Vuna/Compiler/Elab/Types.vuna"
let v_ecGlobalsComplete = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__933; f_Ec_ecSols = dtb__934; f_Ec_ecDefsRev = dtb__935; f_Ec_ecDatas = dtb__936; f_Ec_ecDepthOfMeta = dtb__937; f_Ec_ecGoals = dtb__938; f_Ec_ecInsts = dtb__939; f_Ec_ecClasses = dtb__940; f_Ec_ecConstraints = dtb__941; f_Ec_ecDefTbl = dtb__942; f_Ec_ecGlobalsTbl = dtb__943; f_Ec_ecSolTbl = dtb__944; f_Ec_ecDepthTbl = dtb__945; f_Ec_ecGlobalsComplete = dtb__946; f_Ec_ecClausesTbl = dtb__947; f_Ec_ecCtorTbl = dtb__948; f_Ec_ecHasLinear = dtb__949; f_Ec_ecMetaSpans = dtb__950; f_Ec_ecUseSpans = dtb__951; f_Ec_ecWarnings = dtb__952; f_Ec_ecCounters = dtb__953; f_Ec_ecErrors = dtb__954 } -> dtb__946
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Compiler/Elab/Types.vuna"
let v_ecClausesTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__955; f_Ec_ecSols = dtb__956; f_Ec_ecDefsRev = dtb__957; f_Ec_ecDatas = dtb__958; f_Ec_ecDepthOfMeta = dtb__959; f_Ec_ecGoals = dtb__960; f_Ec_ecInsts = dtb__961; f_Ec_ecClasses = dtb__962; f_Ec_ecConstraints = dtb__963; f_Ec_ecDefTbl = dtb__964; f_Ec_ecGlobalsTbl = dtb__965; f_Ec_ecSolTbl = dtb__966; f_Ec_ecDepthTbl = dtb__967; f_Ec_ecGlobalsComplete = dtb__968; f_Ec_ecClausesTbl = dtb__969; f_Ec_ecCtorTbl = dtb__970; f_Ec_ecHasLinear = dtb__971; f_Ec_ecMetaSpans = dtb__972; f_Ec_ecUseSpans = dtb__973; f_Ec_ecWarnings = dtb__974; f_Ec_ecCounters = dtb__975; f_Ec_ecErrors = dtb__976 } -> dtb__969
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCtorTbl = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__977; f_Ec_ecSols = dtb__978; f_Ec_ecDefsRev = dtb__979; f_Ec_ecDatas = dtb__980; f_Ec_ecDepthOfMeta = dtb__981; f_Ec_ecGoals = dtb__982; f_Ec_ecInsts = dtb__983; f_Ec_ecClasses = dtb__984; f_Ec_ecConstraints = dtb__985; f_Ec_ecDefTbl = dtb__986; f_Ec_ecGlobalsTbl = dtb__987; f_Ec_ecSolTbl = dtb__988; f_Ec_ecDepthTbl = dtb__989; f_Ec_ecGlobalsComplete = dtb__990; f_Ec_ecClausesTbl = dtb__991; f_Ec_ecCtorTbl = dtb__992; f_Ec_ecHasLinear = dtb__993; f_Ec_ecMetaSpans = dtb__994; f_Ec_ecUseSpans = dtb__995; f_Ec_ecWarnings = dtb__996; f_Ec_ecCounters = dtb__997; f_Ec_ecErrors = dtb__998 } -> dtb__992
  | _ -> failwith "DT: impossible branch"
))

# 263 "Vuna/Compiler/Elab/Types.vuna"
let v_ecHasLinear = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__999; f_Ec_ecSols = dtb__1000; f_Ec_ecDefsRev = dtb__1001; f_Ec_ecDatas = dtb__1002; f_Ec_ecDepthOfMeta = dtb__1003; f_Ec_ecGoals = dtb__1004; f_Ec_ecInsts = dtb__1005; f_Ec_ecClasses = dtb__1006; f_Ec_ecConstraints = dtb__1007; f_Ec_ecDefTbl = dtb__1008; f_Ec_ecGlobalsTbl = dtb__1009; f_Ec_ecSolTbl = dtb__1010; f_Ec_ecDepthTbl = dtb__1011; f_Ec_ecGlobalsComplete = dtb__1012; f_Ec_ecClausesTbl = dtb__1013; f_Ec_ecCtorTbl = dtb__1014; f_Ec_ecHasLinear = dtb__1015; f_Ec_ecMetaSpans = dtb__1016; f_Ec_ecUseSpans = dtb__1017; f_Ec_ecWarnings = dtb__1018; f_Ec_ecCounters = dtb__1019; f_Ec_ecErrors = dtb__1020 } -> dtb__1015
  | _ -> failwith "DT: impossible branch"
))

# 547 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddData = (fun (ec : t_Ec) (d : t_DtData) -> (let ctortbl2 = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (v_dataCtorPairs d)) (v_ecCtorTbl ec)) in { ec with f_Ec_ecDatas = ((B_dData_dList.v_append (v_ecDatas ec)) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil))); f_Ec_ecCtorTbl = ctortbl2; f_Ec_ecHasLinear = (if (v_dtDataLinear d) then true else (v_ecHasLinear ec)) }))

# 265 "Vuna/Compiler/Elab/Types.vuna"
let v_ecMetaSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1021; f_Ec_ecSols = dtb__1022; f_Ec_ecDefsRev = dtb__1023; f_Ec_ecDatas = dtb__1024; f_Ec_ecDepthOfMeta = dtb__1025; f_Ec_ecGoals = dtb__1026; f_Ec_ecInsts = dtb__1027; f_Ec_ecClasses = dtb__1028; f_Ec_ecConstraints = dtb__1029; f_Ec_ecDefTbl = dtb__1030; f_Ec_ecGlobalsTbl = dtb__1031; f_Ec_ecSolTbl = dtb__1032; f_Ec_ecDepthTbl = dtb__1033; f_Ec_ecGlobalsComplete = dtb__1034; f_Ec_ecClausesTbl = dtb__1035; f_Ec_ecCtorTbl = dtb__1036; f_Ec_ecHasLinear = dtb__1037; f_Ec_ecMetaSpans = dtb__1038; f_Ec_ecUseSpans = dtb__1039; f_Ec_ecWarnings = dtb__1040; f_Ec_ecCounters = dtb__1041; f_Ec_ecErrors = dtb__1042 } -> dtb__1038
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vuna/Compiler/Elab/Types.vuna"
let v_ecUseSpans = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1043; f_Ec_ecSols = dtb__1044; f_Ec_ecDefsRev = dtb__1045; f_Ec_ecDatas = dtb__1046; f_Ec_ecDepthOfMeta = dtb__1047; f_Ec_ecGoals = dtb__1048; f_Ec_ecInsts = dtb__1049; f_Ec_ecClasses = dtb__1050; f_Ec_ecConstraints = dtb__1051; f_Ec_ecDefTbl = dtb__1052; f_Ec_ecGlobalsTbl = dtb__1053; f_Ec_ecSolTbl = dtb__1054; f_Ec_ecDepthTbl = dtb__1055; f_Ec_ecGlobalsComplete = dtb__1056; f_Ec_ecClausesTbl = dtb__1057; f_Ec_ecCtorTbl = dtb__1058; f_Ec_ecHasLinear = dtb__1059; f_Ec_ecMetaSpans = dtb__1060; f_Ec_ecUseSpans = dtb__1061; f_Ec_ecWarnings = dtb__1062; f_Ec_ecCounters = dtb__1063; f_Ec_ecErrors = dtb__1064 } -> dtb__1061
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Elab/Types.vuna"
let v_ecWarnings = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1065; f_Ec_ecSols = dtb__1066; f_Ec_ecDefsRev = dtb__1067; f_Ec_ecDatas = dtb__1068; f_Ec_ecDepthOfMeta = dtb__1069; f_Ec_ecGoals = dtb__1070; f_Ec_ecInsts = dtb__1071; f_Ec_ecClasses = dtb__1072; f_Ec_ecConstraints = dtb__1073; f_Ec_ecDefTbl = dtb__1074; f_Ec_ecGlobalsTbl = dtb__1075; f_Ec_ecSolTbl = dtb__1076; f_Ec_ecDepthTbl = dtb__1077; f_Ec_ecGlobalsComplete = dtb__1078; f_Ec_ecClausesTbl = dtb__1079; f_Ec_ecCtorTbl = dtb__1080; f_Ec_ecHasLinear = dtb__1081; f_Ec_ecMetaSpans = dtb__1082; f_Ec_ecUseSpans = dtb__1083; f_Ec_ecWarnings = dtb__1084; f_Ec_ecCounters = dtb__1085; f_Ec_ecErrors = dtb__1086 } -> dtb__1084
  | _ -> failwith "DT: impossible branch"
))

# 587 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddWarning = (fun (ec : t_Ec) (d : Base_dDiag.t_Diagnostic) -> ((v_ecPutWarnings ec) ((B_dData_dList.v_append (v_ecWarnings ec)) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil)))))

# 271 "Vuna/Compiler/Elab/Types.vuna"
let v_ecCounters = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1087; f_Ec_ecSols = dtb__1088; f_Ec_ecDefsRev = dtb__1089; f_Ec_ecDatas = dtb__1090; f_Ec_ecDepthOfMeta = dtb__1091; f_Ec_ecGoals = dtb__1092; f_Ec_ecInsts = dtb__1093; f_Ec_ecClasses = dtb__1094; f_Ec_ecConstraints = dtb__1095; f_Ec_ecDefTbl = dtb__1096; f_Ec_ecGlobalsTbl = dtb__1097; f_Ec_ecSolTbl = dtb__1098; f_Ec_ecDepthTbl = dtb__1099; f_Ec_ecGlobalsComplete = dtb__1100; f_Ec_ecClausesTbl = dtb__1101; f_Ec_ecCtorTbl = dtb__1102; f_Ec_ecHasLinear = dtb__1103; f_Ec_ecMetaSpans = dtb__1104; f_Ec_ecUseSpans = dtb__1105; f_Ec_ecWarnings = dtb__1106; f_Ec_ecCounters = dtb__1107; f_Ec_ecErrors = dtb__1108 } -> dtb__1107
  | _ -> failwith "DT: impossible branch"
))

# 591 "Vuna/Compiler/Elab/Types.vuna"
let v_ecBump = (fun (ec : t_Ec) (k : string) -> { ec with f_Ec_ecCounters = (B_dData_dList.C_List__x58__x58_ (k, (v_ecCounters ec))) })

# 273 "Vuna/Compiler/Elab/Types.vuna"
let v_ecErrors = (fun (p : t_Ec) -> (match p with
  | { f_Ec_ecNext = dtb__1109; f_Ec_ecSols = dtb__1110; f_Ec_ecDefsRev = dtb__1111; f_Ec_ecDatas = dtb__1112; f_Ec_ecDepthOfMeta = dtb__1113; f_Ec_ecGoals = dtb__1114; f_Ec_ecInsts = dtb__1115; f_Ec_ecClasses = dtb__1116; f_Ec_ecConstraints = dtb__1117; f_Ec_ecDefTbl = dtb__1118; f_Ec_ecGlobalsTbl = dtb__1119; f_Ec_ecSolTbl = dtb__1120; f_Ec_ecDepthTbl = dtb__1121; f_Ec_ecGlobalsComplete = dtb__1122; f_Ec_ecClausesTbl = dtb__1123; f_Ec_ecCtorTbl = dtb__1124; f_Ec_ecHasLinear = dtb__1125; f_Ec_ecMetaSpans = dtb__1126; f_Ec_ecUseSpans = dtb__1127; f_Ec_ecWarnings = dtb__1128; f_Ec_ecCounters = dtb__1129; f_Ec_ecErrors = dtb__1130 } -> dtb__1130
  | _ -> failwith "DT: impossible branch"
))

# 595 "Vuna/Compiler/Elab/Types.vuna"
let v_ecAddError = (fun (ec : t_Ec) (d : Base_dDiag.t_Diagnostic) -> { ec with f_Ec_ecErrors = (B_dData_dList.C_List__x58__x58_ (d, (v_ecErrors ec))) })

# 612 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxItems = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1131; f_Ctx_ctxEnvF = dtb__1132; f_Ctx_ctxRefVals = dtb__1133; f_Ctx_ctxDepthF = dtb__1134; f_Ctx_ctxEnvRF = dtb__1135 } -> dtb__1131
  | _ -> failwith "DT: impossible branch"
))

# 613 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1136; f_Ctx_ctxEnvF = dtb__1137; f_Ctx_ctxRefVals = dtb__1138; f_Ctx_ctxDepthF = dtb__1139; f_Ctx_ctxEnvRF = dtb__1140 } -> dtb__1137
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxRefVals = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1141; f_Ctx_ctxEnvF = dtb__1142; f_Ctx_ctxRefVals = dtb__1143; f_Ctx_ctxDepthF = dtb__1144; f_Ctx_ctxEnvRF = dtb__1145 } -> dtb__1143
  | _ -> failwith "DT: impossible branch"
))

# 617 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxDepthF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1146; f_Ctx_ctxEnvF = dtb__1147; f_Ctx_ctxRefVals = dtb__1148; f_Ctx_ctxDepthF = dtb__1149; f_Ctx_ctxEnvRF = dtb__1150 } -> dtb__1149
  | _ -> failwith "DT: impossible branch"
))

# 619 "Vuna/Compiler/Elab/Types.vuna"
let v_ctxEnvRF = (fun (p : t_Ctx) -> (match p with
  | { f_Ctx_ctxItems = dtb__1151; f_Ctx_ctxEnvF = dtb__1152; f_Ctx_ctxRefVals = dtb__1153; f_Ctx_ctxDepthF = dtb__1154; f_Ctx_ctxEnvRF = dtb__1155 } -> dtb__1155
  | _ -> failwith "DT: impossible branch"
))

# 768 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDatas = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1156; f_DtProgram_dtProgDefs = dtb__1157; f_DtProgram_dtProgGoals = dtb__1158; f_DtProgram_dtProgSols = dtb__1159; f_DtProgram_dtProgGlobals = dtb__1160; f_DtProgram_dtProgInsts = dtb__1161; f_DtProgram_dtProgClasses = dtb__1162; f_DtProgram_dtProgNext = dtb__1163; f_DtProgram_dtProgDepths = dtb__1164; f_DtProgram_dtProgWarnings = dtb__1165 } -> dtb__1156
  | _ -> failwith "DT: impossible branch"
))

# 769 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDefs = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1166; f_DtProgram_dtProgDefs = dtb__1167; f_DtProgram_dtProgGoals = dtb__1168; f_DtProgram_dtProgSols = dtb__1169; f_DtProgram_dtProgGlobals = dtb__1170; f_DtProgram_dtProgInsts = dtb__1171; f_DtProgram_dtProgClasses = dtb__1172; f_DtProgram_dtProgNext = dtb__1173; f_DtProgram_dtProgDepths = dtb__1174; f_DtProgram_dtProgWarnings = dtb__1175 } -> dtb__1167
  | _ -> failwith "DT: impossible branch"
))

# 770 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGoals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1176; f_DtProgram_dtProgDefs = dtb__1177; f_DtProgram_dtProgGoals = dtb__1178; f_DtProgram_dtProgSols = dtb__1179; f_DtProgram_dtProgGlobals = dtb__1180; f_DtProgram_dtProgInsts = dtb__1181; f_DtProgram_dtProgClasses = dtb__1182; f_DtProgram_dtProgNext = dtb__1183; f_DtProgram_dtProgDepths = dtb__1184; f_DtProgram_dtProgWarnings = dtb__1185 } -> dtb__1178
  | _ -> failwith "DT: impossible branch"
))

# 771 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgSols = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1186; f_DtProgram_dtProgDefs = dtb__1187; f_DtProgram_dtProgGoals = dtb__1188; f_DtProgram_dtProgSols = dtb__1189; f_DtProgram_dtProgGlobals = dtb__1190; f_DtProgram_dtProgInsts = dtb__1191; f_DtProgram_dtProgClasses = dtb__1192; f_DtProgram_dtProgNext = dtb__1193; f_DtProgram_dtProgDepths = dtb__1194; f_DtProgram_dtProgWarnings = dtb__1195 } -> dtb__1189
  | _ -> failwith "DT: impossible branch"
))

# 772 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgGlobals = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1196; f_DtProgram_dtProgDefs = dtb__1197; f_DtProgram_dtProgGoals = dtb__1198; f_DtProgram_dtProgSols = dtb__1199; f_DtProgram_dtProgGlobals = dtb__1200; f_DtProgram_dtProgInsts = dtb__1201; f_DtProgram_dtProgClasses = dtb__1202; f_DtProgram_dtProgNext = dtb__1203; f_DtProgram_dtProgDepths = dtb__1204; f_DtProgram_dtProgWarnings = dtb__1205 } -> dtb__1200
  | _ -> failwith "DT: impossible branch"
))

# 773 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgInsts = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1206; f_DtProgram_dtProgDefs = dtb__1207; f_DtProgram_dtProgGoals = dtb__1208; f_DtProgram_dtProgSols = dtb__1209; f_DtProgram_dtProgGlobals = dtb__1210; f_DtProgram_dtProgInsts = dtb__1211; f_DtProgram_dtProgClasses = dtb__1212; f_DtProgram_dtProgNext = dtb__1213; f_DtProgram_dtProgDepths = dtb__1214; f_DtProgram_dtProgWarnings = dtb__1215 } -> dtb__1211
  | _ -> failwith "DT: impossible branch"
))

# 774 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgClasses = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1216; f_DtProgram_dtProgDefs = dtb__1217; f_DtProgram_dtProgGoals = dtb__1218; f_DtProgram_dtProgSols = dtb__1219; f_DtProgram_dtProgGlobals = dtb__1220; f_DtProgram_dtProgInsts = dtb__1221; f_DtProgram_dtProgClasses = dtb__1222; f_DtProgram_dtProgNext = dtb__1223; f_DtProgram_dtProgDepths = dtb__1224; f_DtProgram_dtProgWarnings = dtb__1225 } -> dtb__1222
  | _ -> failwith "DT: impossible branch"
))

# 775 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgNext = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1226; f_DtProgram_dtProgDefs = dtb__1227; f_DtProgram_dtProgGoals = dtb__1228; f_DtProgram_dtProgSols = dtb__1229; f_DtProgram_dtProgGlobals = dtb__1230; f_DtProgram_dtProgInsts = dtb__1231; f_DtProgram_dtProgClasses = dtb__1232; f_DtProgram_dtProgNext = dtb__1233; f_DtProgram_dtProgDepths = dtb__1234; f_DtProgram_dtProgWarnings = dtb__1235 } -> dtb__1233
  | _ -> failwith "DT: impossible branch"
))

# 776 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgDepths = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1236; f_DtProgram_dtProgDefs = dtb__1237; f_DtProgram_dtProgGoals = dtb__1238; f_DtProgram_dtProgSols = dtb__1239; f_DtProgram_dtProgGlobals = dtb__1240; f_DtProgram_dtProgInsts = dtb__1241; f_DtProgram_dtProgClasses = dtb__1242; f_DtProgram_dtProgNext = dtb__1243; f_DtProgram_dtProgDepths = dtb__1244; f_DtProgram_dtProgWarnings = dtb__1245 } -> dtb__1244
  | _ -> failwith "DT: impossible branch"
))

# 778 "Vuna/Compiler/Elab/Types.vuna"
let v_dtProgWarnings = (fun (p : t_DtProgram) -> (match p with
  | { f_DtProgram_dtProgDatas = dtb__1246; f_DtProgram_dtProgDefs = dtb__1247; f_DtProgram_dtProgGoals = dtb__1248; f_DtProgram_dtProgSols = dtb__1249; f_DtProgram_dtProgGlobals = dtb__1250; f_DtProgram_dtProgInsts = dtb__1251; f_DtProgram_dtProgClasses = dtb__1252; f_DtProgram_dtProgNext = dtb__1253; f_DtProgram_dtProgDepths = dtb__1254; f_DtProgram_dtProgWarnings = dtb__1255 } -> dtb__1255
  | _ -> failwith "DT: impossible branch"
))
