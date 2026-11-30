open Vuna_runtime
type t_UseFlags = { f_UseFlags_useFlagsFloat : bool; f_UseFlags_useFlagsTrace : bool; f_UseFlags_useFlagsObs : bool; f_UseFlags_useFlagsHost : bool; f_UseFlags_useFlagsSched : bool; f_UseFlags_useFlagsEff : bool }
and t_TermUse = { f_TermUse_termUseDeps : string B_dData_dList.t_List; f_TermUse_termUseFlags : t_UseFlags; f_TermUse_termUseFloatLit : bool }

# 64 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_flattenAppSpineGo = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__0, dtb__1, dtb__2) -> ((v_flattenAppSpineGo dtb__0) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__1; B_dData_dPair.f_Pair_second = dtb__2 }, mc1)))
  | _ -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }
))

# 61 "Vuna/Compiler/Lowering/Checks.vuna"
let v_flattenAppSpine = (fun (t : Core_dTerm.t_Term) -> ((v_flattenAppSpineGo t) B_dData_dList.C_List_Nil))

# 34 "Vuna/Compiler/Lowering/Checks.vuna"
let v_flattenConApp = (fun (t : Core_dTerm.t_Term) -> (match (v_flattenAppSpine t) with
  | { B_dData_dPair.f_Pair_first = dtb__3; B_dData_dPair.f_Pair_second = dtb__4 } -> (let nd_uscrut5 = dtb__3 in (match nd_uscrut5 with
  | Core_dTerm.C_Term_TRecord (dtb__5, dtb__6) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TFloat (dtb__7) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TIf (dtb__8, dtb__9, dtb__10) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TBool (dtb__11) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TStr (dtb__12) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TInt (dtb__13) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TRecUpd (dtb__14, dtb__15, dtb__16, dtb__17, dtb__18) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TProj (dtb__19, dtb__20, dtb__21, dtb__22, dtb__23) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TCase (dtb__24, dtb__25) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TMk (dtb__26, dtb__27) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__26; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__27) dtb__4) }))
  | Core_dTerm.C_Term_TCon (dtb__28, dtb__29) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__28; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__29) dtb__4) }))
  | Core_dTerm.C_Term_TApp (dtb__30, dtb__31, dtb__32) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TLam (dtb__33, dtb__34, dtb__35, dtb__36, dtb__37) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TPi (dtb__38, dtb__39, dtb__40, dtb__41, dtb__42) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TType (dtb__43) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TGlobal (dtb__44) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TMeta (dtb__45) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TVar (dtb__46, dtb__47, dtb__48) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Lowering/Checks.vuna"
let[@tail_mod_cons] rec v_defTable = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> (match (Elab_dTypes.v_dtDefBody dtb__49) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName dtb__49); B_dData_dPair.f_Pair_second = dtb__51 }, (v_defTable dtb__50)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_defTable dtb__50)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> (if ((Elab_dTypes.v_dtDefName dtb__52) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__52)) else ((v_findDtDef mc0) dtb__53))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Lowering/Checks.vuna"
let v_isAxiomDef = (fun (d : Elab_dTypes.t_DtDef) -> (B_dData_dBool.v_not (Elab_dTypes.v_dtDefHasBody d)))

# 87 "Vuna/Compiler/Lowering/Checks.vuna"
let[@tail_mod_cons] rec v_axiomNamesOf = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (if (v_isAxiomDef dtb__54) then (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtDefName dtb__54), (v_axiomNamesOf dtb__55))) else (v_axiomNamesOf dtb__55))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Lowering/Checks.vuna"
let v_isTypeLevelDef = (fun (tbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (d : Elab_dTypes.t_DtDef) -> (Elab_dUsage.v_isTypeForming ((((Core_dEval.v_force tbl) Core_dTerm.v_solsEmpty) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtDefType d)))))

# 101 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_partitionDefsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__56, dtb__57) -> (if (v_isAxiomDef dtb__56) then ((((v_partitionDefsGo mc0) dtb__57) mc2) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtDefName dtb__56), mc3))) else (if ((v_isTypeLevelDef mc0) dtb__56) then ((((v_partitionDefsGo mc0) dtb__57) mc2) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtDefName dtb__56), mc3))) else ((((v_partitionDefsGo mc0) dtb__57) (B_dData_dList.C_List__x58__x58_ (dtb__56, mc2))) mc3)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc2); B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse mc3) }
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Lowering/Checks.vuna"
let v_partitionDefs = (fun (table : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((((v_partitionDefsGo (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) table)) defs) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 114 "Vuna/Compiler/Lowering/Checks.vuna"
let v_defLocDiag = (fun (d : Elab_dTypes.t_DtDef) (e : Base_dDiag.t_Diagnostic) -> (((Base_dDiag.v_withContext (Elab_dTypes.v_dtDefSpan d)) (Elab_dTypes.v_dtDefName d)) e))

# 156 "Vuna/Compiler/Lowering/Checks.vuna"
let v_showMetaHint = (fun (m : int) -> (" ?" ^ (string_of_int m)))

# 217 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_binderAt = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__58, dtb__59) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__58)) else ((v_binderAt (mc0 - 1)) dtb__59))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 159 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkErasureNode = (fun (fuel : int) (typeNames : string B_dData_dList.t_List) (binders : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "erasure") else (match t with
  | Core_dTerm.C_Term_TVar (dtb__60, dtb__61, dtb__62) -> (let nd_uscrut7 = ((v_binderAt dtb__61) binders) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["unbound runtime variable "; dtb__60; " (index "; (string_of_int dtb__61); ", binders "; (string_of_int (B_dData_dList.v_length binders)); ")"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> (match dtb__63 with
  | { B_dData_dPair.f_Pair_first = dtb__64; B_dData_dPair.f_Pair_second = dtb__65 } -> (if (Core_dTerm.v_rigIsErased dtb__65) then ((Base_dDiagnostics_dCg.v_cgErr1 (Base_dDiagnostics_dCg.C_CgErr_TypeLevelBindingRuntime (dtb__60))) dtb__60) else (Base_dDiag.C_Check_OkC (0)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TGlobal (dtb__66) -> (if ((B_dData_dList.v_memName dtb__66) typeNames) then ((Base_dDiagnostics_dCg.v_cgErr1 (Base_dDiagnostics_dCg.C_CgErr_TypeLevelNameRuntime (dtb__66))) dtb__66) else (Base_dDiag.C_Check_OkC (0)))
  | Core_dTerm.C_Term_TType (dtb__67) -> (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_TypeUsedAtRuntime)
  | Core_dTerm.C_Term_TPi (dtb__68, dtb__69, dtb__70, dtb__71, dtb__72) -> (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_TypeUsedAtRuntime)
  | Core_dTerm.C_Term_TMeta (dtb__73) -> ((Base_dDiagnostics_dCg.v_cgErr1 (Base_dDiagnostics_dCg.C_CgErr_UnsolvedMetavarRuntime ((v_showMetaHint dtb__73)))) (v_showMetaHint dtb__73))
  | Core_dTerm.C_Term_TLam (dtb__74, dtb__75, dtb__76, dtb__77, dtb__78) -> ((((v_checkErasureFuel (fuel - 1)) typeNames) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__74; B_dData_dPair.f_Pair_second = dtb__75 }, binders))) dtb__78)
  | Core_dTerm.C_Term_TApp (dtb__79, dtb__80, dtb__81) -> (let nd_uscrut7 = (v_flattenConApp t) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Core_dTerm.v_rigIsErased dtb__81) then ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__79) else ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__79)) (fun (_u : int) -> ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__80))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> (match dtb__82 with
  | { B_dData_dPair.f_Pair_first = dtb__83; B_dData_dPair.f_Pair_second = dtb__84 } -> ((((v_checkConArgsErasureFuel (fuel - 1)) typeNames) binders) dtb__84)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TCon (dtb__85, dtb__86) -> ((((v_checkConArgsErasureFuel (fuel - 1)) typeNames) binders) dtb__86)
  | Core_dTerm.C_Term_TMk (dtb__87, dtb__88) -> ((((v_checkConArgsErasureFuel (fuel - 1)) typeNames) binders) dtb__88)
  | Core_dTerm.C_Term_TRecord (dtb__89, dtb__90) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TProj (dtb__91, dtb__92, dtb__93, dtb__94, dtb__95) -> ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__91)
  | Core_dTerm.C_Term_TRecUpd (dtb__96, dtb__97, dtb__98, dtb__99, dtb__100) -> ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__96)) (fun (_u : int) -> ((((v_checkAltErasureFuel (fuel - 1)) typeNames) binders) (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__97; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__98); Core_dTerm.f_CaseAlt_caseAltBody = dtb__100 }, B_dData_dList.C_List_Nil)))))
  | Core_dTerm.C_Term_TCase (dtb__101, dtb__102) -> ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__101)) (fun (_u : int) -> ((((v_checkAltErasureFuel (fuel - 1)) typeNames) binders) dtb__102)))
  | Core_dTerm.C_Term_TInt (dtb__103) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TStr (dtb__104) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TFloat (dtb__105) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TBool (dtb__106) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TIf (dtb__107, dtb__108, dtb__109) -> ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__107)) (fun (_u : int) -> ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__108)) (fun (_u : int) -> ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__109)))))
  | _ -> failwith "DT: impossible branch"
)))
# 194 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkConArgsErasureFuel = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__110, dtb__111) -> (match dtb__110 with
  | { B_dData_dPair.f_Pair_first = dtb__112; B_dData_dPair.f_Pair_second = dtb__113 } -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "erasure") else (if (Core_dTerm.v_rigIsErased dtb__113) then ((((v_checkConArgsErasureFuel (mc0 - 1)) mc1) mc2) dtb__111) else ((Base_dCommon.v_bind ((((v_checkErasureFuel (mc0 - 1)) mc1) mc2) dtb__112)) (fun (_u : int) -> ((((v_checkConArgsErasureFuel (mc0 - 1)) mc1) mc2) dtb__111)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "erasure") else (Base_dDiag.C_Check_OkC (0)))
  | _ -> failwith "DT: impossible branch"
))
# 206 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkAltErasureFuel = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__114, dtb__115) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "erasure") else (let altBinders = (Core_dTerm.v_binderPairs (Core_dTerm.v_caseAltBinders dtb__114)) in (let env = ((B_dData_dList.v_append (B_dData_dList.v_reverse altBinders)) mc2) in ((Base_dCommon.v_bind ((((v_checkErasureFuel (mc0 - 1)) mc1) env) (Core_dTerm.v_caseAltBody dtb__114))) (fun (_u : int) -> ((((v_checkAltErasureFuel (mc0 - 1)) mc1) mc2) dtb__115))))))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "erasure") else (Base_dDiag.C_Check_OkC (0)))
  | _ -> failwith "DT: impossible branch"
))
# 480 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkErasureFuel = (fun (fuel : int) (typeNames : string B_dData_dList.t_List) (binders : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "erasure") else (match (Core_dTerm.v_natChainValue t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_checkErasureNode fuel) typeNames) binders) t)
  | _ -> failwith "DT: impossible branch"
)))

# 273 "Vuna/Compiler/Lowering/Checks.vuna"
let[@tail_mod_cons] rec v_addName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__117, dtb__118) -> (if (dtb__117 = mc0) then (B_dData_dList.C_List__x58__x58_ (dtb__117, dtb__118)) else (B_dData_dList.C_List__x58__x58_ (dtb__117, ((v_addName mc0) dtb__118))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_termDepsIntoFuel = (fun (fuel : int) (runtimeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : string B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then acc else (match t with
  | Core_dTerm.C_Term_TGlobal (dtb__119) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__119) runtimeNames) then ((v_addName dtb__119) acc) else acc)
  | Core_dTerm.C_Term_TVar (dtb__120, dtb__121, dtb__122) -> acc
  | Core_dTerm.C_Term_TMeta (dtb__123) -> acc
  | Core_dTerm.C_Term_TType (dtb__124) -> acc
  | Core_dTerm.C_Term_TPi (dtb__125, dtb__126, dtb__127, dtb__128, dtb__129) -> acc
  | Core_dTerm.C_Term_TLam (dtb__130, dtb__131, dtb__132, dtb__133, dtb__134) -> ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__134)
  | Core_dTerm.C_Term_TApp (dtb__135, dtb__136, dtb__137) -> (let nd_uscrut7 = (v_flattenConApp t) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Core_dTerm.v_rigIsErased dtb__137) then ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__135) else ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__135)) dtb__136))
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (match dtb__138 with
  | { B_dData_dPair.f_Pair_first = dtb__139; B_dData_dPair.f_Pair_second = dtb__140 } -> ((((v_termDepsArgsFuel (fuel - 1)) runtimeNames) acc) dtb__140)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TCon (dtb__141, dtb__142) -> ((((v_termDepsArgsFuel (fuel - 1)) runtimeNames) acc) dtb__142)
  | Core_dTerm.C_Term_TMk (dtb__143, dtb__144) -> ((((v_termDepsArgsFuel (fuel - 1)) runtimeNames) acc) dtb__144)
  | Core_dTerm.C_Term_TRecord (dtb__145, dtb__146) -> acc
  | Core_dTerm.C_Term_TProj (dtb__147, dtb__148, dtb__149, dtb__150, dtb__151) -> ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__147)
  | Core_dTerm.C_Term_TRecUpd (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156) -> ((((v_termDepsAltsFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__152)) (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__153; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__154); Core_dTerm.f_CaseAlt_caseAltBody = dtb__156 }, B_dData_dList.C_List_Nil)))
  | Core_dTerm.C_Term_TCase (dtb__157, dtb__158) -> ((((v_termDepsAltsFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__157)) dtb__158)
  | Core_dTerm.C_Term_TInt (dtb__159) -> acc
  | Core_dTerm.C_Term_TStr (dtb__160) -> acc
  | Core_dTerm.C_Term_TFloat (dtb__161) -> acc
  | Core_dTerm.C_Term_TBool (dtb__162) -> acc
  | Core_dTerm.C_Term_TIf (dtb__163, dtb__164, dtb__165) -> ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__163)) dtb__164)) dtb__165)
  | _ -> failwith "DT: impossible branch"
)))
# 251 "Vuna/Compiler/Lowering/Checks.vuna"
and v_termDepsArgsFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : string B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (match dtb__166 with
  | { B_dData_dPair.f_Pair_first = dtb__168; B_dData_dPair.f_Pair_second = dtb__169 } -> (if (mc0 <= 0) then mc2 else (if (Core_dTerm.v_rigIsErased dtb__169) then ((((v_termDepsArgsFuel (mc0 - 1)) mc1) mc2) dtb__167) else ((((v_termDepsArgsFuel (mc0 - 1)) mc1) ((((v_termDepsIntoFuel (mc0 - 1)) mc1) mc2) dtb__168)) dtb__167)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then mc2 else mc2)
  | _ -> failwith "DT: impossible branch"
))
# 261 "Vuna/Compiler/Lowering/Checks.vuna"
and v_termDepsAltsFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : string B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__170, dtb__171) -> (if (mc0 <= 0) then mc2 else ((((v_termDepsAltsFuel (mc0 - 1)) mc1) ((((v_termDepsIntoFuel (mc0 - 1)) mc1) mc2) (Core_dTerm.v_caseAltBody dtb__170))) dtb__171))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then mc2 else mc2)
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vuna/Compiler/Lowering/Checks.vuna"
let v_noUseFlags = { f_UseFlags_useFlagsFloat = false; f_UseFlags_useFlagsTrace = false; f_UseFlags_useFlagsObs = false; f_UseFlags_useFlagsHost = false; f_UseFlags_useFlagsSched = false; f_UseFlags_useFlagsEff = false }

# 296 "Vuna/Compiler/Lowering/Checks.vuna"
let v_orUseFlags = (fun (a : t_UseFlags) (b : t_UseFlags) -> { f_UseFlags_useFlagsFloat = (if (a).f_UseFlags_useFlagsFloat then true else (b).f_UseFlags_useFlagsFloat); f_UseFlags_useFlagsTrace = (if (a).f_UseFlags_useFlagsTrace then true else (b).f_UseFlags_useFlagsTrace); f_UseFlags_useFlagsObs = (if (a).f_UseFlags_useFlagsObs then true else (b).f_UseFlags_useFlagsObs); f_UseFlags_useFlagsHost = (if (a).f_UseFlags_useFlagsHost then true else (b).f_UseFlags_useFlagsHost); f_UseFlags_useFlagsSched = (if (a).f_UseFlags_useFlagsSched then true else (b).f_UseFlags_useFlagsSched); f_UseFlags_useFlagsEff = (if (a).f_UseFlags_useFlagsEff then true else (b).f_UseFlags_useFlagsEff) })

# 317 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useBudgetFor = (fun (size : int) -> (512 + (4 * size)))

# 320 "Vuna/Compiler/Lowering/Checks.vuna"
let v_addRuntimeDep = (fun (names : (string, bool) B_dContainer_dHashMap.t_HashMap) (live : bool) (n : string) (u : t_TermUse) -> (if (if live then ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) n) names) else false) then { f_TermUse_termUseDeps = ((v_addName n) (u).f_TermUse_termUseDeps); f_TermUse_termUseFlags = (u).f_TermUse_termUseFlags; f_TermUse_termUseFloatLit = (u).f_TermUse_termUseFloatLit } else u))

# 327 "Vuna/Compiler/Lowering/Checks.vuna"
let v_withFlags = (fun (f : t_UseFlags) (u : t_TermUse) -> { f_TermUse_termUseDeps = (u).f_TermUse_termUseDeps; f_TermUse_termUseFlags = ((v_orUseFlags (u).f_TermUse_termUseFlags) f); f_TermUse_termUseFloatLit = (u).f_TermUse_termUseFloatLit })

# 330 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_termUseFuel = (fun (fuel : int) (names : (string, bool) B_dContainer_dHashMap.t_HashMap) (flagOf : (string) -> t_UseFlags) (live : bool) (acc : t_TermUse) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then acc else (match t with
  | Core_dTerm.C_Term_TGlobal (dtb__172) -> ((v_withFlags (flagOf dtb__172)) ((((v_addRuntimeDep names) live) dtb__172) acc))
  | Core_dTerm.C_Term_TFloat (dtb__173) -> { f_TermUse_termUseDeps = (acc).f_TermUse_termUseDeps; f_TermUse_termUseFlags = (acc).f_TermUse_termUseFlags; f_TermUse_termUseFloatLit = true }
  | Core_dTerm.C_Term_TVar (dtb__174, dtb__175, dtb__176) -> acc
  | Core_dTerm.C_Term_TMeta (dtb__177) -> acc
  | Core_dTerm.C_Term_TType (dtb__178) -> acc
  | Core_dTerm.C_Term_TInt (dtb__179) -> acc
  | Core_dTerm.C_Term_TStr (dtb__180) -> acc
  | Core_dTerm.C_Term_TBool (dtb__181) -> acc
  | Core_dTerm.C_Term_TPi (dtb__182, dtb__183, dtb__184, dtb__185, dtb__186) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) false) ((((((v_termUseFuel (fuel - 1)) names) flagOf) false) acc) dtb__185)) dtb__186)
  | Core_dTerm.C_Term_TLam (dtb__187, dtb__188, dtb__189, dtb__190, dtb__191) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__191)
  | Core_dTerm.C_Term_TApp (dtb__192, dtb__193, dtb__194) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) (if live then (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__194)) else false)) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__192)) dtb__193)
  | Core_dTerm.C_Term_TCon (dtb__195, dtb__196) -> ((((((v_termUseArgsFuel (fuel - 1)) names) flagOf) live) acc) dtb__196)
  | Core_dTerm.C_Term_TMk (dtb__197, dtb__198) -> ((((((v_termUseArgsFuel (fuel - 1)) names) flagOf) live) acc) dtb__198)
  | Core_dTerm.C_Term_TRecord (dtb__199, dtb__200) -> ((((((v_termUseArgsFuel (fuel - 1)) names) flagOf) false) acc) dtb__200)
  | Core_dTerm.C_Term_TProj (dtb__201, dtb__202, dtb__203, dtb__204, dtb__205) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__201)
  | Core_dTerm.C_Term_TRecUpd (dtb__206, dtb__207, dtb__208, dtb__209, dtb__210) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__206)) dtb__210)
  | Core_dTerm.C_Term_TCase (dtb__211, dtb__212) -> ((((((v_termUseAltsFuel (fuel - 1)) names) flagOf) live) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__211)) dtb__212)
  | Core_dTerm.C_Term_TIf (dtb__213, dtb__214, dtb__215) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__213)) dtb__214)) dtb__215)
  | _ -> failwith "DT: impossible branch"
)))
# 355 "Vuna/Compiler/Lowering/Checks.vuna"
and v_termUseArgsFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string) -> t_UseFlags) (mc3 : bool) (mc4 : t_TermUse) (mc5 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__216, dtb__217) -> (match dtb__216 with
  | { B_dData_dPair.f_Pair_first = dtb__218; B_dData_dPair.f_Pair_second = dtb__219 } -> (if (mc0 <= 0) then mc4 else ((((((v_termUseArgsFuel (mc0 - 1)) mc1) mc2) mc3) ((((((v_termUseFuel (mc0 - 1)) mc1) mc2) (if mc3 then (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__219)) else false)) mc4) dtb__218)) dtb__217))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))
# 369 "Vuna/Compiler/Lowering/Checks.vuna"
and v_termUseAltsFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string) -> t_UseFlags) (mc3 : bool) (mc4 : t_TermUse) (mc5 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (if (mc0 <= 0) then mc4 else ((((((v_termUseAltsFuel (mc0 - 1)) mc1) mc2) mc3) ((((((v_termUseFuel (mc0 - 1)) mc1) mc2) mc3) mc4) (Core_dTerm.v_caseAltBody dtb__220))) dtb__221))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termUseInto = (fun (runtimeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (flagOf : (string) -> t_UseFlags) (t : Core_dTerm.t_Term) -> ((((((v_termUseFuel (v_useBudgetFor (Core_dTerm.v_termSize t))) runtimeNames) flagOf) true) { f_TermUse_termUseDeps = B_dData_dList.C_List_Nil; f_TermUse_termUseFlags = v_noUseFlags; f_TermUse_termUseFloatLit = false }) t))

# 383 "Vuna/Compiler/Lowering/Checks.vuna"
let[@tail_mod_cons] rec v_runtimeNamesOf = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtDefName dtb__222), (v_runtimeNamesOf dtb__223)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 392 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkTermScopes = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TCase (dtb__224, dtb__225) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__224)) (fun (_u : int) -> ((v_checkAltScopes mc0) dtb__225)))
  | Core_dTerm.C_Term_TRecUpd (dtb__226, dtb__227, dtb__228, dtb__229, dtb__230) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__226)) (fun (_u : int) -> ((v_checkTermScopes (mc0 + (B_dData_dList.v_length dtb__228))) dtb__230)))
  | Core_dTerm.C_Term_TProj (dtb__231, dtb__232, dtb__233, dtb__234, dtb__235) -> ((v_checkTermScopes mc0) dtb__231)
  | Core_dTerm.C_Term_TIf (dtb__236, dtb__237, dtb__238) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__236)) (fun (_u : int) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__237)) (fun (_u : int) -> ((v_checkTermScopes mc0) dtb__238)))))
  | Core_dTerm.C_Term_TPi (dtb__239, dtb__240, dtb__241, dtb__242, dtb__243) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__242)) (fun (_u : int) -> ((v_checkTermScopes (mc0 + 1)) dtb__243)))
  | Core_dTerm.C_Term_TLam (dtb__244, dtb__245, dtb__246, dtb__247, dtb__248) -> ((Base_dCommon.v_bind ((v_checkTermScopesSlot mc0) dtb__246)) (fun (_u : int) -> ((v_checkTermScopes (mc0 + 1)) dtb__248)))
  | Core_dTerm.C_Term_TRecord (dtb__249, dtb__250) -> ((v_checkTermScopesArgs mc0) dtb__250)
  | Core_dTerm.C_Term_TMk (dtb__251, dtb__252) -> ((v_checkTermScopesArgs mc0) dtb__252)
  | Core_dTerm.C_Term_TCon (dtb__253, dtb__254) -> ((v_checkTermScopesArgs mc0) dtb__254)
  | Core_dTerm.C_Term_TApp (dtb__255, dtb__256, dtb__257) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__255)) (fun (_u : int) -> ((v_checkTermScopes mc0) dtb__256)))
  | Core_dTerm.C_Term_TMeta (dtb__258) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TType (dtb__259) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TBool (dtb__260) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TFloat (dtb__261) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TStr (dtb__262) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TInt (dtb__263) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TGlobal (dtb__264) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TVar (dtb__265, dtb__266, dtb__267) -> (if (dtb__266 >= 0) then (if (dtb__266 < mc0) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal (String.concat "" ["out-of-scope de Bruijn index "; (string_of_int dtb__266); " (depth "; (string_of_int mc0); ")"]))) else (Base_dDiag.v_icInternal ("negative de Bruijn index " ^ (string_of_int dtb__266))))
  | _ -> failwith "DT: impossible branch"
))
# 430 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkTermScopesMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__268) -> ((v_checkTermScopes mc0) dtb__268)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 434 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkTermScopesSlot = (fun (mc0 : int) (mc1 : (Core_dTerm.t_LamMark, (Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__269) -> ((Base_dCommon.v_bind ((v_checkTermScopesMaybe mc0) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__269)))) (fun (_u : int) -> ((v_checkTermScopesMaybe (mc0 + 1)) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__269)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 441 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkTermScopesArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__270, dtb__271) -> (match dtb__270 with
  | { B_dData_dPair.f_Pair_first = dtb__272; B_dData_dPair.f_Pair_second = dtb__273 } -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__272)) (fun (_u : int) -> ((v_checkTermScopesArgs mc0) dtb__271)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 446 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkAltScopes = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__274, dtb__275) -> ((Base_dCommon.v_bind ((v_checkTermScopes (mc0 + (B_dData_dList.v_length (Core_dTerm.v_caseAltBinders dtb__274)))) (Core_dTerm.v_caseAltBody dtb__274))) (fun (_u : int) -> ((v_checkAltScopes mc0) dtb__275)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkAllDefScopes = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__276, dtb__277) -> (match (Elab_dTypes.v_dtDefBody dtb__276) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkAllDefScopes dtb__277)
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (match ((v_checkTermScopes 0) dtb__278) with
  | Base_dDiag.C_Check_ErrC (dtb__279) -> (Base_dDiag.C_Check_ErrC (((v_defLocDiag dtb__276) dtb__279)))
  | Base_dDiag.C_Check_OkC (dtb__280) -> (v_checkAllDefScopes dtb__277)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 465 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termDepsInto = (fun (a1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (a2 : string B_dData_dList.t_List) (a3 : Core_dTerm.t_Term) -> ((((v_termDepsIntoFuel (v_useBudgetFor (Core_dTerm.v_termSize a3))) a1) a2) a3))

# 122 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkNoAxiomRuntimeGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__281, dtb__282) -> (match (Elab_dTypes.v_dtDefBody dtb__281) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkNoAxiomRuntimeGo mc0) dtb__282)
  | B_dData_dMaybe.C_Maybe_Just (dtb__283) -> (match (((v_termDepsInto mc0) B_dData_dList.C_List_Nil) dtb__283) with
  | B_dData_dList.C_List_Nil -> ((v_checkNoAxiomRuntimeGo mc0) dtb__282)
  | B_dData_dList.C_List__x58__x58_ (dtb__284, dtb__285) -> ((((Base_dDiagnostics_dCg.v_cgErrDefAt (Elab_dTypes.v_dtDefSpan dtb__281)) (Elab_dTypes.v_dtDefName dtb__281)) (Base_dDiagnostics_dCg.C_CgErr_AxiomAtRuntime (dtb__284))) (B_dData_dVec.C_Vec__x58__x58_ (dtb__284, B_dData_dVec.C_Vec_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Compiler/Lowering/Checks.vuna"
let v_checkNoAxiomRuntime = (fun (axiomNames : string B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((v_checkNoAxiomRuntimeGo (B_dContainer_dHashMap.v_ofNames axiomNames)) defs))

# 468 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termDepsArgs = (fun (a1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (a2 : string B_dData_dList.t_List) (a3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((v_termDepsArgsFuel 100000) a1) a2) a3))

# 471 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termDepsAlts = (fun (a1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (a2 : string B_dData_dList.t_List) (a3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> ((((v_termDepsAltsFuel 100000) a1) a2) a3))

# 497 "Vuna/Compiler/Lowering/Checks.vuna"
let v_erasureFuelMax = 1000000

# 491 "Vuna/Compiler/Lowering/Checks.vuna"
let v_erasureFuelFor = (fun (size : int) -> (let scaled = (512 + (4 * size)) in (if (scaled > v_erasureFuelMax) then v_erasureFuelMax else scaled)))

# 474 "Vuna/Compiler/Lowering/Checks.vuna"
let v_checkErasure = (fun (typeNames : string B_dData_dList.t_List) (binders : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((((v_checkErasureFuel (v_erasureFuelFor (Core_dTerm.v_termSize t))) typeNames) binders) t))

# 142 "Vuna/Compiler/Lowering/Checks.vuna"
let v_checkOneErasure = (fun (typeNames : string B_dData_dList.t_List) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefExtern d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__286) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "axiom reached the runtime erasure check (partition must erase it)")
  | B_dData_dMaybe.C_Maybe_Just (dtb__287) -> (match (((v_checkErasure typeNames) B_dData_dList.C_List_Nil) dtb__287) with
  | Base_dDiag.C_Check_ErrC (dtb__288) -> (Base_dDiag.C_Check_ErrC (((v_defLocDiag d) dtb__288)))
  | Base_dDiag.C_Check_OkC (dtb__289) -> (Base_dDiag.C_Check_OkC (dtb__289))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkAllErasure = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__290, dtb__291) -> ((Base_dCommon.v_bind ((v_checkOneErasure mc0) dtb__290)) (fun (_u : int) -> ((v_checkAllErasure mc0) dtb__291)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 500 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_erasureFuelForArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__292, dtb__293) -> (match dtb__292 with
  | { B_dData_dPair.f_Pair_first = dtb__294; B_dData_dPair.f_Pair_second = dtb__295 } -> (let total = ((Core_dTerm.v_termSize dtb__294) + (v_erasureFuelForArgs dtb__293)) in (if (total > v_erasureFuelMax) then v_erasureFuelMax else total))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 507 "Vuna/Compiler/Lowering/Checks.vuna"
let v_checkConArgsErasure = (fun (a1 : string B_dData_dList.t_List) (a2 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (a3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((v_checkConArgsErasureFuel (v_erasureFuelFor (v_erasureFuelForArgs a3))) a1) a2) a3))

# 514 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_erasureFuelForAlts = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__296, dtb__297) -> (let total = ((Core_dTerm.v_termSize (Core_dTerm.v_caseAltBody dtb__296)) + (v_erasureFuelForAlts dtb__297)) in (if (total > v_erasureFuelMax) then v_erasureFuelMax else total))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 511 "Vuna/Compiler/Lowering/Checks.vuna"
let v_checkAltErasure = (fun (a1 : string B_dData_dList.t_List) (a2 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (a3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> ((((v_checkAltErasureFuel (v_erasureFuelFor (v_erasureFuelForAlts a3))) a1) a2) a3))

# 285 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsFloat = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__298; f_UseFlags_useFlagsTrace = dtb__299; f_UseFlags_useFlagsObs = dtb__300; f_UseFlags_useFlagsHost = dtb__301; f_UseFlags_useFlagsSched = dtb__302; f_UseFlags_useFlagsEff = dtb__303 } -> dtb__298
  | _ -> failwith "DT: impossible branch"
))

# 286 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsTrace = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__304; f_UseFlags_useFlagsTrace = dtb__305; f_UseFlags_useFlagsObs = dtb__306; f_UseFlags_useFlagsHost = dtb__307; f_UseFlags_useFlagsSched = dtb__308; f_UseFlags_useFlagsEff = dtb__309 } -> dtb__305
  | _ -> failwith "DT: impossible branch"
))

# 287 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsObs = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__310; f_UseFlags_useFlagsTrace = dtb__311; f_UseFlags_useFlagsObs = dtb__312; f_UseFlags_useFlagsHost = dtb__313; f_UseFlags_useFlagsSched = dtb__314; f_UseFlags_useFlagsEff = dtb__315 } -> dtb__312
  | _ -> failwith "DT: impossible branch"
))

# 288 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsHost = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__316; f_UseFlags_useFlagsTrace = dtb__317; f_UseFlags_useFlagsObs = dtb__318; f_UseFlags_useFlagsHost = dtb__319; f_UseFlags_useFlagsSched = dtb__320; f_UseFlags_useFlagsEff = dtb__321 } -> dtb__319
  | _ -> failwith "DT: impossible branch"
))

# 289 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsSched = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__322; f_UseFlags_useFlagsTrace = dtb__323; f_UseFlags_useFlagsObs = dtb__324; f_UseFlags_useFlagsHost = dtb__325; f_UseFlags_useFlagsSched = dtb__326; f_UseFlags_useFlagsEff = dtb__327 } -> dtb__326
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsEff = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__328; f_UseFlags_useFlagsTrace = dtb__329; f_UseFlags_useFlagsObs = dtb__330; f_UseFlags_useFlagsHost = dtb__331; f_UseFlags_useFlagsSched = dtb__332; f_UseFlags_useFlagsEff = dtb__333 } -> dtb__333
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termUseDeps = (fun (p : t_TermUse) -> (match p with
  | { f_TermUse_termUseDeps = dtb__334; f_TermUse_termUseFlags = dtb__335; f_TermUse_termUseFloatLit = dtb__336 } -> dtb__334
  | _ -> failwith "DT: impossible branch"
))

# 308 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termUseFlags = (fun (p : t_TermUse) -> (match p with
  | { f_TermUse_termUseDeps = dtb__337; f_TermUse_termUseFlags = dtb__338; f_TermUse_termUseFloatLit = dtb__339 } -> dtb__338
  | _ -> failwith "DT: impossible branch"
))

# 309 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termUseFloatLit = (fun (p : t_TermUse) -> (match p with
  | { f_TermUse_termUseDeps = dtb__340; f_TermUse_termUseFlags = dtb__341; f_TermUse_termUseFloatLit = dtb__342 } -> dtb__342
  | _ -> failwith "DT: impossible branch"
))
