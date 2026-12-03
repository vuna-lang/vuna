open Vuna_runtime
type t_UseFlags = { f_UseFlags_useFlagsFloat : bool; f_UseFlags_useFlagsTrace : bool; f_UseFlags_useFlagsObs : bool; f_UseFlags_useFlagsHost : bool; f_UseFlags_useFlagsSched : bool; f_UseFlags_useFlagsEff : bool }
and t_TermUse = { f_TermUse_termUseDeps : string B_dData_dList.t_List; f_TermUse_termUseFlags : t_UseFlags; f_TermUse_termUseFloatLit : bool }

# 64 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_flattenAppSpineGo = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__0, dtb__1, dtb__2) -> ((v_flattenAppSpineGo dtb__0) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2 }, mc1)))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 61 "Vuna/Compiler/Lowering/Checks.vuna"
let v_flattenAppSpine = (fun (t : Core_dTerm.t_Term) -> ((v_flattenAppSpineGo t) B_dData_dList.C_List_Nil))

# 35 "Vuna/Compiler/Lowering/Checks.vuna"
let v_flattenConApp = (fun (t : Core_dTerm.t_Term) -> (match (v_flattenAppSpine t) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__3; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__4 } -> (match dtb__3 with
  | Core_dTerm.C_Term_TCon (dtb__5, dtb__6) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__5; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__6) dtb__4) }))
  | Core_dTerm.C_Term_TMk (dtb__7, dtb__8) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__7; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__8) dtb__4) }))
  | Core_dTerm.C_Term_TVar (dtb__9, dtb__10, dtb__11) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TMeta (dtb__12) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TGlobal (dtb__13) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TType (dtb__14) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TPi (dtb__15, dtb__16, dtb__17, dtb__18, dtb__19) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TLam (dtb__20, dtb__21, dtb__22, dtb__23, dtb__24) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TApp (dtb__25, dtb__26, dtb__27) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TCase (dtb__28, dtb__29) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TProj (dtb__30, dtb__31, dtb__32, dtb__33, dtb__34) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TRecUpd (dtb__35, dtb__36, dtb__37, dtb__38, dtb__39) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TInt (dtb__40) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TNat (dtb__41) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TStr (dtb__42) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TBool (dtb__43) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TIf (dtb__44, dtb__45, dtb__46) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TFloat (dtb__47) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TRecord (dtb__48, dtb__49) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Lowering/Checks.vuna"
let[@tail_mod_cons] rec v_defTable = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match (Elab_dTypes.v_dtDefBody dtb__50) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__52) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb__50); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__52 }, (v_defTable dtb__51)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_defTable dtb__51)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__54) -> (if ((Elab_dTypes.v_dtDefName dtb__53) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__53)) else ((v_findDtDef mc0) dtb__54))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Lowering/Checks.vuna"
let v_isAxiomDef = (fun (d : Elab_dTypes.t_DtDef) -> (B_dData_dBool.v_not (Elab_dTypes.v_dtDefHasBody d)))

# 87 "Vuna/Compiler/Lowering/Checks.vuna"
let[@tail_mod_cons] rec v_axiomNamesOf = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (if (v_isAxiomDef dtb__55) then (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtDefName dtb__55), (v_axiomNamesOf dtb__56))) else (v_axiomNamesOf dtb__56))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Lowering/Checks.vuna"
let v_isTypeLevelDef = (fun (tbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (d : Elab_dTypes.t_DtDef) -> (Elab_dUsage.v_isTypeForming ((((Core_dEval.v_force tbl) Core_dTerm.v_solsEmpty) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtDefType d)))))

# 101 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_partitionDefsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (if (v_isAxiomDef dtb__57) then ((((v_partitionDefsGo mc0) dtb__58) mc2) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtDefName dtb__57), mc3))) else (if ((v_isTypeLevelDef mc0) dtb__57) then ((((v_partitionDefsGo mc0) dtb__58) mc2) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtDefName dtb__57), mc3))) else ((((v_partitionDefsGo mc0) dtb__58) (B_dData_dList.C_List__x58__x58_ (dtb__57, mc2))) mc3)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc2); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse mc3) }
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Lowering/Checks.vuna"
let v_partitionDefs = (fun (table : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((((v_partitionDefsGo (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) table)) defs) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 114 "Vuna/Compiler/Lowering/Checks.vuna"
let v_defLocDiag = (fun (d : Elab_dTypes.t_DtDef) (e : Base_dDiag.t_Diagnostic) -> (((Base_dDiag.v_withContext (Elab_dTypes.v_dtDefSpan d)) (Elab_dTypes.v_dtDefName d)) e))

# 156 "Vuna/Compiler/Lowering/Checks.vuna"
let v_showMetaHint = (fun (m : int) -> (" ?" ^ (string_of_int m)))

# 218 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_binderAt = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__59)) else ((v_binderAt (mc0 - 1)) dtb__60))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 159 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkErasureNode = (fun (fuel : int) (typeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (binders : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "erasure") else (match t with
  | Core_dTerm.C_Term_TVar (dtb__61, dtb__62, dtb__63) -> (let nd_uscrut7 = ((v_binderAt dtb__62) binders) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["unbound runtime variable "; dtb__61; " (index "; (string_of_int dtb__62); ", binders "; (string_of_int (B_dData_dList.v_length binders)); ")"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> (match dtb__64 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 } -> (if (Core_dTerm.v_rigIsErased dtb__66) then ((Base_dDiagnostics_dCg.v_cgErr1 (Base_dDiagnostics_dCg.C_CgErr_TypeLevelBindingRuntime (dtb__61))) dtb__61) else (Base_dDiag.C_Check_OkC (0)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TGlobal (dtb__67) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__67) typeNames) then ((Base_dDiagnostics_dCg.v_cgErr1 (Base_dDiagnostics_dCg.C_CgErr_TypeLevelNameRuntime (dtb__67))) dtb__67) else (Base_dDiag.C_Check_OkC (0)))
  | Core_dTerm.C_Term_TType (dtb__68) -> (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_TypeUsedAtRuntime)
  | Core_dTerm.C_Term_TPi (dtb__69, dtb__70, dtb__71, dtb__72, dtb__73) -> (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_TypeUsedAtRuntime)
  | Core_dTerm.C_Term_TMeta (dtb__74) -> ((Base_dDiagnostics_dCg.v_cgErr1 (Base_dDiagnostics_dCg.C_CgErr_UnsolvedMetavarRuntime ((v_showMetaHint dtb__74)))) (v_showMetaHint dtb__74))
  | Core_dTerm.C_Term_TLam (dtb__75, dtb__76, dtb__77, dtb__78, dtb__79) -> ((((v_checkErasureFuel (fuel - 1)) typeNames) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__75; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__76 }, binders))) dtb__79)
  | Core_dTerm.C_Term_TApp (dtb__80, dtb__81, dtb__82) -> (let nd_uscrut7 = (v_flattenConApp t) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Core_dTerm.v_rigIsErased dtb__82) then ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__80) else ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__80)) (fun (_u : int) -> ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__81))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> (match dtb__83 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__84; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__85 } -> ((((v_checkConArgsErasureFuel (fuel - 1)) typeNames) binders) dtb__85)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TCon (dtb__86, dtb__87) -> ((((v_checkConArgsErasureFuel (fuel - 1)) typeNames) binders) dtb__87)
  | Core_dTerm.C_Term_TMk (dtb__88, dtb__89) -> ((((v_checkConArgsErasureFuel (fuel - 1)) typeNames) binders) dtb__89)
  | Core_dTerm.C_Term_TRecord (dtb__90, dtb__91) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TProj (dtb__92, dtb__93, dtb__94, dtb__95, dtb__96) -> ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__92)
  | Core_dTerm.C_Term_TRecUpd (dtb__97, dtb__98, dtb__99, dtb__100, dtb__101) -> ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__97)) (fun (_u : int) -> ((((v_checkAltErasureFuel (fuel - 1)) typeNames) binders) (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__98; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__99); Core_dTerm.f_CaseAlt_caseAltBody = dtb__101 }, B_dData_dList.C_List_Nil)))))
  | Core_dTerm.C_Term_TCase (dtb__102, dtb__103) -> ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__102)) (fun (_u : int) -> ((((v_checkAltErasureFuel (fuel - 1)) typeNames) binders) dtb__103)))
  | Core_dTerm.C_Term_TInt (dtb__104) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TNat (dtb__105) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TStr (dtb__106) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TFloat (dtb__107) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TBool (dtb__108) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TIf (dtb__109, dtb__110, dtb__111) -> ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__109)) (fun (_u : int) -> ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__110)) (fun (_u : int) -> ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__111)))))
  | _ -> failwith "DT: impossible branch"
)))
# 195 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkConArgsErasureFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__112, dtb__113) -> (match dtb__112 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__114; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__115 } -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "erasure") else (if (Core_dTerm.v_rigIsErased dtb__115) then ((((v_checkConArgsErasureFuel (mc0 - 1)) mc1) mc2) dtb__113) else ((Base_dCommon.v_bind ((((v_checkErasureFuel (mc0 - 1)) mc1) mc2) dtb__114)) (fun (_u : int) -> ((((v_checkConArgsErasureFuel (mc0 - 1)) mc1) mc2) dtb__113)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "erasure") else (Base_dDiag.C_Check_OkC (0)))
  | _ -> failwith "DT: impossible branch"
))
# 207 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkAltErasureFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__116, dtb__117) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "erasure") else (let altBinders = (Core_dTerm.v_binderPairs (Core_dTerm.v_caseAltBinders dtb__116)) in (let env = ((B_dData_dList.v_append (B_dData_dList.v_reverse altBinders)) mc2) in ((Base_dCommon.v_bind ((((v_checkErasureFuel (mc0 - 1)) mc1) env) (Core_dTerm.v_caseAltBody dtb__116))) (fun (_u : int) -> ((((v_checkAltErasureFuel (mc0 - 1)) mc1) mc2) dtb__117))))))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "erasure") else (Base_dDiag.C_Check_OkC (0)))
  | _ -> failwith "DT: impossible branch"
))
# 478 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkErasureFuel = (fun (fuel : int) (typeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (binders : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "erasure") else (match (Core_dNat.v_natTermValue t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_checkErasureNode fuel) typeNames) binders) t)
  | _ -> failwith "DT: impossible branch"
)))

# 275 "Vuna/Compiler/Lowering/Checks.vuna"
let[@tail_mod_cons] rec v_addName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (if (dtb__119 = mc0) then (B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120)) else (B_dData_dList.C_List__x58__x58_ (dtb__119, ((v_addName mc0) dtb__120))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_termDepsIntoFuel = (fun (fuel : int) (runtimeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : string B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then acc else (match t with
  | Core_dTerm.C_Term_TGlobal (dtb__121) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__121) runtimeNames) then ((v_addName dtb__121) acc) else acc)
  | Core_dTerm.C_Term_TVar (dtb__122, dtb__123, dtb__124) -> acc
  | Core_dTerm.C_Term_TMeta (dtb__125) -> acc
  | Core_dTerm.C_Term_TType (dtb__126) -> acc
  | Core_dTerm.C_Term_TPi (dtb__127, dtb__128, dtb__129, dtb__130, dtb__131) -> acc
  | Core_dTerm.C_Term_TLam (dtb__132, dtb__133, dtb__134, dtb__135, dtb__136) -> ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__136)
  | Core_dTerm.C_Term_TApp (dtb__137, dtb__138, dtb__139) -> (let nd_uscrut7 = (v_flattenConApp t) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Core_dTerm.v_rigIsErased dtb__139) then ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__137) else ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__137)) dtb__138))
  | B_dData_dMaybe.C_Maybe_Just (dtb__140) -> (match dtb__140 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__141; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__142 } -> ((((v_termDepsArgsFuel (fuel - 1)) runtimeNames) acc) dtb__142)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TCon (dtb__143, dtb__144) -> ((((v_termDepsArgsFuel (fuel - 1)) runtimeNames) acc) dtb__144)
  | Core_dTerm.C_Term_TMk (dtb__145, dtb__146) -> ((((v_termDepsArgsFuel (fuel - 1)) runtimeNames) acc) dtb__146)
  | Core_dTerm.C_Term_TRecord (dtb__147, dtb__148) -> acc
  | Core_dTerm.C_Term_TProj (dtb__149, dtb__150, dtb__151, dtb__152, dtb__153) -> ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__149)
  | Core_dTerm.C_Term_TRecUpd (dtb__154, dtb__155, dtb__156, dtb__157, dtb__158) -> ((((v_termDepsAltsFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__154)) (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__155; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__156); Core_dTerm.f_CaseAlt_caseAltBody = dtb__158 }, B_dData_dList.C_List_Nil)))
  | Core_dTerm.C_Term_TCase (dtb__159, dtb__160) -> ((((v_termDepsAltsFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__159)) dtb__160)
  | Core_dTerm.C_Term_TInt (dtb__161) -> acc
  | Core_dTerm.C_Term_TNat (dtb__162) -> acc
  | Core_dTerm.C_Term_TStr (dtb__163) -> acc
  | Core_dTerm.C_Term_TFloat (dtb__164) -> acc
  | Core_dTerm.C_Term_TBool (dtb__165) -> acc
  | Core_dTerm.C_Term_TIf (dtb__166, dtb__167, dtb__168) -> ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__166)) dtb__167)) dtb__168)
  | _ -> failwith "DT: impossible branch"
)))
# 253 "Vuna/Compiler/Lowering/Checks.vuna"
and v_termDepsArgsFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : string B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (match dtb__169 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__172 } -> (if (mc0 <= 0) then mc2 else (if (Core_dTerm.v_rigIsErased dtb__172) then ((((v_termDepsArgsFuel (mc0 - 1)) mc1) mc2) dtb__170) else ((((v_termDepsArgsFuel (mc0 - 1)) mc1) ((((v_termDepsIntoFuel (mc0 - 1)) mc1) mc2) dtb__171)) dtb__170)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then mc2 else mc2)
  | _ -> failwith "DT: impossible branch"
))
# 263 "Vuna/Compiler/Lowering/Checks.vuna"
and v_termDepsAltsFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : string B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (if (mc0 <= 0) then mc2 else ((((v_termDepsAltsFuel (mc0 - 1)) mc1) ((((v_termDepsIntoFuel (mc0 - 1)) mc1) mc2) (Core_dTerm.v_caseAltBody dtb__173))) dtb__174))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then mc2 else mc2)
  | _ -> failwith "DT: impossible branch"
))

# 295 "Vuna/Compiler/Lowering/Checks.vuna"
let v_noUseFlags = { f_UseFlags_useFlagsFloat = false; f_UseFlags_useFlagsTrace = false; f_UseFlags_useFlagsObs = false; f_UseFlags_useFlagsHost = false; f_UseFlags_useFlagsSched = false; f_UseFlags_useFlagsEff = false }

# 298 "Vuna/Compiler/Lowering/Checks.vuna"
let v_orUseFlags = (fun (a : t_UseFlags) (b : t_UseFlags) -> { f_UseFlags_useFlagsFloat = (if (a).f_UseFlags_useFlagsFloat then true else (b).f_UseFlags_useFlagsFloat); f_UseFlags_useFlagsTrace = (if (a).f_UseFlags_useFlagsTrace then true else (b).f_UseFlags_useFlagsTrace); f_UseFlags_useFlagsObs = (if (a).f_UseFlags_useFlagsObs then true else (b).f_UseFlags_useFlagsObs); f_UseFlags_useFlagsHost = (if (a).f_UseFlags_useFlagsHost then true else (b).f_UseFlags_useFlagsHost); f_UseFlags_useFlagsSched = (if (a).f_UseFlags_useFlagsSched then true else (b).f_UseFlags_useFlagsSched); f_UseFlags_useFlagsEff = (if (a).f_UseFlags_useFlagsEff then true else (b).f_UseFlags_useFlagsEff) })

# 319 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useBudgetFor = (fun (size : int) -> (512 + (4 * size)))

# 322 "Vuna/Compiler/Lowering/Checks.vuna"
let v_addRuntimeDep = (fun (names : (string, bool) B_dContainer_dHashMap.t_HashMap) (live : bool) (n : string) (u : t_TermUse) -> (if (if live then ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) names) else false) then { f_TermUse_termUseDeps = ((v_addName n) (u).f_TermUse_termUseDeps); f_TermUse_termUseFlags = (u).f_TermUse_termUseFlags; f_TermUse_termUseFloatLit = (u).f_TermUse_termUseFloatLit } else u))

# 329 "Vuna/Compiler/Lowering/Checks.vuna"
let v_withFlags = (fun (f : t_UseFlags) (u : t_TermUse) -> { f_TermUse_termUseDeps = (u).f_TermUse_termUseDeps; f_TermUse_termUseFlags = ((v_orUseFlags (u).f_TermUse_termUseFlags) f); f_TermUse_termUseFloatLit = (u).f_TermUse_termUseFloatLit })

# 332 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_termUseFuel = (fun (fuel : int) (names : (string, bool) B_dContainer_dHashMap.t_HashMap) (flagOf : (string) -> t_UseFlags) (live : bool) (acc : t_TermUse) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then acc else (match t with
  | Core_dTerm.C_Term_TGlobal (dtb__175) -> ((v_withFlags (flagOf dtb__175)) ((((v_addRuntimeDep names) live) dtb__175) acc))
  | Core_dTerm.C_Term_TFloat (dtb__176) -> { f_TermUse_termUseDeps = (acc).f_TermUse_termUseDeps; f_TermUse_termUseFlags = (acc).f_TermUse_termUseFlags; f_TermUse_termUseFloatLit = true }
  | Core_dTerm.C_Term_TVar (dtb__177, dtb__178, dtb__179) -> acc
  | Core_dTerm.C_Term_TMeta (dtb__180) -> acc
  | Core_dTerm.C_Term_TType (dtb__181) -> acc
  | Core_dTerm.C_Term_TInt (dtb__182) -> acc
  | Core_dTerm.C_Term_TNat (dtb__183) -> acc
  | Core_dTerm.C_Term_TStr (dtb__184) -> acc
  | Core_dTerm.C_Term_TBool (dtb__185) -> acc
  | Core_dTerm.C_Term_TPi (dtb__186, dtb__187, dtb__188, dtb__189, dtb__190) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) false) ((((((v_termUseFuel (fuel - 1)) names) flagOf) false) acc) dtb__189)) dtb__190)
  | Core_dTerm.C_Term_TLam (dtb__191, dtb__192, dtb__193, dtb__194, dtb__195) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__195)
  | Core_dTerm.C_Term_TApp (dtb__196, dtb__197, dtb__198) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) (if live then (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__198)) else false)) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__196)) dtb__197)
  | Core_dTerm.C_Term_TCon (dtb__199, dtb__200) -> ((((((v_termUseArgsFuel (fuel - 1)) names) flagOf) live) acc) dtb__200)
  | Core_dTerm.C_Term_TMk (dtb__201, dtb__202) -> ((((((v_termUseArgsFuel (fuel - 1)) names) flagOf) live) acc) dtb__202)
  | Core_dTerm.C_Term_TRecord (dtb__203, dtb__204) -> ((((((v_termUseArgsFuel (fuel - 1)) names) flagOf) false) acc) dtb__204)
  | Core_dTerm.C_Term_TProj (dtb__205, dtb__206, dtb__207, dtb__208, dtb__209) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__205)
  | Core_dTerm.C_Term_TRecUpd (dtb__210, dtb__211, dtb__212, dtb__213, dtb__214) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__210)) dtb__214)
  | Core_dTerm.C_Term_TCase (dtb__215, dtb__216) -> ((((((v_termUseAltsFuel (fuel - 1)) names) flagOf) live) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__215)) dtb__216)
  | Core_dTerm.C_Term_TIf (dtb__217, dtb__218, dtb__219) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__217)) dtb__218)) dtb__219)
  | _ -> failwith "DT: impossible branch"
)))
# 358 "Vuna/Compiler/Lowering/Checks.vuna"
and v_termUseArgsFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string) -> t_UseFlags) (mc3 : bool) (mc4 : t_TermUse) (mc5 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (match dtb__220 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__222; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__223 } -> (if (mc0 <= 0) then mc4 else ((((((v_termUseArgsFuel (mc0 - 1)) mc1) mc2) mc3) ((((((v_termUseFuel (mc0 - 1)) mc1) mc2) (if mc3 then (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__223)) else false)) mc4) dtb__222)) dtb__221))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))
# 372 "Vuna/Compiler/Lowering/Checks.vuna"
and v_termUseAltsFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string) -> t_UseFlags) (mc3 : bool) (mc4 : t_TermUse) (mc5 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__224, dtb__225) -> (if (mc0 <= 0) then mc4 else ((((((v_termUseAltsFuel (mc0 - 1)) mc1) mc2) mc3) ((((((v_termUseFuel (mc0 - 1)) mc1) mc2) mc3) mc4) (Core_dTerm.v_caseAltBody dtb__224))) dtb__225))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termUseInto = (fun (runtimeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (flagOf : (string) -> t_UseFlags) (t : Core_dTerm.t_Term) -> ((((((v_termUseFuel (v_useBudgetFor (Core_dTerm.v_termSize t))) runtimeNames) flagOf) true) { f_TermUse_termUseDeps = B_dData_dList.C_List_Nil; f_TermUse_termUseFlags = v_noUseFlags; f_TermUse_termUseFloatLit = false }) t))

# 386 "Vuna/Compiler/Lowering/Checks.vuna"
let[@tail_mod_cons] rec v_runtimeNamesOf = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__226, dtb__227) -> (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtDefName dtb__226), (v_runtimeNamesOf dtb__227)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 395 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkTermScopes = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TCase (dtb__228, dtb__229) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__228)) (fun (_u : int) -> ((v_checkAltScopes mc0) dtb__229)))
  | Core_dTerm.C_Term_TRecUpd (dtb__230, dtb__231, dtb__232, dtb__233, dtb__234) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__230)) (fun (_u : int) -> ((v_checkTermScopes (mc0 + (B_dData_dList.v_length dtb__232))) dtb__234)))
  | Core_dTerm.C_Term_TProj (dtb__235, dtb__236, dtb__237, dtb__238, dtb__239) -> ((v_checkTermScopes mc0) dtb__235)
  | Core_dTerm.C_Term_TIf (dtb__240, dtb__241, dtb__242) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__240)) (fun (_u : int) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__241)) (fun (_u : int) -> ((v_checkTermScopes mc0) dtb__242)))))
  | Core_dTerm.C_Term_TPi (dtb__243, dtb__244, dtb__245, dtb__246, dtb__247) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__246)) (fun (_u : int) -> ((v_checkTermScopes (mc0 + 1)) dtb__247)))
  | Core_dTerm.C_Term_TLam (dtb__248, dtb__249, dtb__250, dtb__251, dtb__252) -> ((Base_dCommon.v_bind ((v_checkTermScopesSlot mc0) dtb__250)) (fun (_u : int) -> ((v_checkTermScopes (mc0 + 1)) dtb__252)))
  | Core_dTerm.C_Term_TRecord (dtb__253, dtb__254) -> ((v_checkTermScopesArgs mc0) dtb__254)
  | Core_dTerm.C_Term_TMk (dtb__255, dtb__256) -> ((v_checkTermScopesArgs mc0) dtb__256)
  | Core_dTerm.C_Term_TCon (dtb__257, dtb__258) -> ((v_checkTermScopesArgs mc0) dtb__258)
  | Core_dTerm.C_Term_TApp (dtb__259, dtb__260, dtb__261) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__259)) (fun (_u : int) -> ((v_checkTermScopes mc0) dtb__260)))
  | Core_dTerm.C_Term_TMeta (dtb__262) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TType (dtb__263) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TBool (dtb__264) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TFloat (dtb__265) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TStr (dtb__266) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TNat (dtb__267) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TInt (dtb__268) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TGlobal (dtb__269) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TVar (dtb__270, dtb__271, dtb__272) -> (if (dtb__271 >= 0) then (if (dtb__271 < mc0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal (String.concat "" ["out-of-scope de Bruijn index "; (string_of_int dtb__271); " (depth "; (string_of_int mc0); ")"]))) else (Base_dDiag.v_icInternal ("negative de Bruijn index " ^ (string_of_int dtb__271))))
  | _ -> failwith "DT: impossible branch"
))
# 434 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkTermScopesMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__273) -> ((v_checkTermScopes mc0) dtb__273)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 438 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkTermScopesSlot = (fun (mc0 : int) (mc1 : (Core_dTerm.t_LamMark, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__274) -> (match dtb__274 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__275; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__276; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__277 } -> ((Base_dCommon.v_bind ((v_checkTermScopesMaybe mc0) dtb__276)) (fun (_u : int) -> ((v_checkTermScopesMaybe (mc0 + 1)) dtb__277)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 445 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkTermScopesArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (match dtb__278 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__280; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__281 } -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__280)) (fun (_u : int) -> ((v_checkTermScopesArgs mc0) dtb__279)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 450 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkAltScopes = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__282, dtb__283) -> ((Base_dCommon.v_bind ((v_checkTermScopes (mc0 + (B_dData_dList.v_length (Core_dTerm.v_caseAltBinders dtb__282)))) (Core_dTerm.v_caseAltBody dtb__282))) (fun (_u : int) -> ((v_checkAltScopes mc0) dtb__283)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 457 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkAllDefScopes = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__284, dtb__285) -> (match (Elab_dTypes.v_dtDefBody dtb__284) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkAllDefScopes dtb__285)
  | B_dData_dMaybe.C_Maybe_Just (dtb__286) -> (match ((v_checkTermScopes 0) dtb__286) with
  | Base_dDiag.C_Check_ErrC (dtb__287) -> (Base_dDiag.C_Check_ErrC (((v_defLocDiag dtb__284) dtb__287)))
  | Base_dDiag.C_Check_OkC (dtb__288) -> (v_checkAllDefScopes dtb__285)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termDepsInto = (fun (a1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (a2 : string B_dData_dList.t_List) (a3 : Core_dTerm.t_Term) -> ((((v_termDepsIntoFuel (v_useBudgetFor (Core_dTerm.v_termSize a3))) a1) a2) a3))

# 122 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkNoAxiomRuntimeGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__289, dtb__290) -> (match (Elab_dTypes.v_dtDefBody dtb__289) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkNoAxiomRuntimeGo mc0) dtb__290)
  | B_dData_dMaybe.C_Maybe_Just (dtb__291) -> (match (((v_termDepsInto mc0) B_dData_dList.C_List_Nil) dtb__291) with
  | B_dData_dList.C_List_Nil -> ((v_checkNoAxiomRuntimeGo mc0) dtb__290)
  | B_dData_dList.C_List__x58__x58_ (dtb__292, dtb__293) -> ((((Base_dDiagnostics_dCg.v_cgErrDefAt (Elab_dTypes.v_dtDefSpan dtb__289)) (Elab_dTypes.v_dtDefName dtb__289)) (Base_dDiagnostics_dCg.C_CgErr_AxiomAtRuntime (dtb__292))) (B_dData_dVec.C_Vec__x58__x58_ (dtb__292, B_dData_dVec.C_Vec_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Compiler/Lowering/Checks.vuna"
let v_checkNoAxiomRuntime = (fun (axiomNames : string B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((v_checkNoAxiomRuntimeGo (B_dContainer_dHashMap.v_ofNames axiomNames)) defs))

# 495 "Vuna/Compiler/Lowering/Checks.vuna"
let v_erasureFuelMax = 1000000

# 489 "Vuna/Compiler/Lowering/Checks.vuna"
let v_erasureFuelFor = (fun (size : int) -> (let scaled = (512 + (4 * size)) in (if (scaled > v_erasureFuelMax) then v_erasureFuelMax else scaled)))

# 472 "Vuna/Compiler/Lowering/Checks.vuna"
let v_checkErasure = (fun (typeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (binders : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((((v_checkErasureFuel (v_erasureFuelFor (Core_dTerm.v_termSize t))) typeNames) binders) t))

# 142 "Vuna/Compiler/Lowering/Checks.vuna"
let v_checkOneErasure = (fun (typeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefExtern d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__294) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "axiom reached the runtime erasure check (partition must erase it)")
  | B_dData_dMaybe.C_Maybe_Just (dtb__295) -> (match (((v_checkErasure typeNames) B_dData_dList.C_List_Nil) dtb__295) with
  | Base_dDiag.C_Check_ErrC (dtb__296) -> (Base_dDiag.C_Check_ErrC (((v_defLocDiag d) dtb__296)))
  | Base_dDiag.C_Check_OkC (dtb__297) -> (Base_dDiag.C_Check_OkC (dtb__297))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkAllErasure = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__298, dtb__299) -> ((Base_dCommon.v_bind ((v_checkOneErasure mc0) dtb__298)) (fun (_u : int) -> ((v_checkAllErasure mc0) dtb__299)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_erasureFuelForArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__300, dtb__301) -> (match dtb__300 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__302; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__303 } -> (let total = ((Core_dTerm.v_termSize dtb__302) + (v_erasureFuelForArgs dtb__301)) in (if (total > v_erasureFuelMax) then v_erasureFuelMax else total))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 505 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_erasureFuelForAlts = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> (let total = ((Core_dTerm.v_termSize (Core_dTerm.v_caseAltBody dtb__304)) + (v_erasureFuelForAlts dtb__305)) in (if (total > v_erasureFuelMax) then v_erasureFuelMax else total))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 287 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsFloat = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__306; f_UseFlags_useFlagsTrace = dtb__307; f_UseFlags_useFlagsObs = dtb__308; f_UseFlags_useFlagsHost = dtb__309; f_UseFlags_useFlagsSched = dtb__310; f_UseFlags_useFlagsEff = dtb__311 } -> dtb__306
  | _ -> failwith "DT: impossible branch"
))

# 288 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsTrace = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__312; f_UseFlags_useFlagsTrace = dtb__313; f_UseFlags_useFlagsObs = dtb__314; f_UseFlags_useFlagsHost = dtb__315; f_UseFlags_useFlagsSched = dtb__316; f_UseFlags_useFlagsEff = dtb__317 } -> dtb__313
  | _ -> failwith "DT: impossible branch"
))

# 289 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsObs = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__318; f_UseFlags_useFlagsTrace = dtb__319; f_UseFlags_useFlagsObs = dtb__320; f_UseFlags_useFlagsHost = dtb__321; f_UseFlags_useFlagsSched = dtb__322; f_UseFlags_useFlagsEff = dtb__323 } -> dtb__320
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsHost = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__324; f_UseFlags_useFlagsTrace = dtb__325; f_UseFlags_useFlagsObs = dtb__326; f_UseFlags_useFlagsHost = dtb__327; f_UseFlags_useFlagsSched = dtb__328; f_UseFlags_useFlagsEff = dtb__329 } -> dtb__327
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsSched = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__330; f_UseFlags_useFlagsTrace = dtb__331; f_UseFlags_useFlagsObs = dtb__332; f_UseFlags_useFlagsHost = dtb__333; f_UseFlags_useFlagsSched = dtb__334; f_UseFlags_useFlagsEff = dtb__335 } -> dtb__334
  | _ -> failwith "DT: impossible branch"
))

# 292 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsEff = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__336; f_UseFlags_useFlagsTrace = dtb__337; f_UseFlags_useFlagsObs = dtb__338; f_UseFlags_useFlagsHost = dtb__339; f_UseFlags_useFlagsSched = dtb__340; f_UseFlags_useFlagsEff = dtb__341 } -> dtb__341
  | _ -> failwith "DT: impossible branch"
))

# 309 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termUseDeps = (fun (p : t_TermUse) -> (match p with
  | { f_TermUse_termUseDeps = dtb__342; f_TermUse_termUseFlags = dtb__343; f_TermUse_termUseFloatLit = dtb__344 } -> dtb__342
  | _ -> failwith "DT: impossible branch"
))

# 310 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termUseFlags = (fun (p : t_TermUse) -> (match p with
  | { f_TermUse_termUseDeps = dtb__345; f_TermUse_termUseFlags = dtb__346; f_TermUse_termUseFloatLit = dtb__347 } -> dtb__346
  | _ -> failwith "DT: impossible branch"
))

# 311 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termUseFloatLit = (fun (p : t_TermUse) -> (match p with
  | { f_TermUse_termUseDeps = dtb__348; f_TermUse_termUseFlags = dtb__349; f_TermUse_termUseFloatLit = dtb__350 } -> dtb__350
  | _ -> failwith "DT: impossible branch"
))
