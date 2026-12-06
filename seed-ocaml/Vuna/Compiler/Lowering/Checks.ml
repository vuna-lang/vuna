open Vuna_runtime
type t_UseFlags = { f_UseFlags_useFlagsFloat : bool; f_UseFlags_useFlagsTrace : bool; f_UseFlags_useFlagsObs : bool; f_UseFlags_useFlagsHost : bool; f_UseFlags_useFlagsEff : bool }
and t_TermUse = { f_TermUse_termUseDeps : string B_dData_dList.t_List; f_TermUse_termUseFlags : t_UseFlags; f_TermUse_termUseFloatLit : bool }

# 65 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_flattenAppSpineGo = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__0, dtb__1, dtb__2, dtb__3) -> ((v_flattenAppSpineGo dtb__0) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2 }, mc1)))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 62 "Vuna/Compiler/Lowering/Checks.vuna"
let v_flattenAppSpine = (fun (t : Core_dTerm.t_Term) -> ((v_flattenAppSpineGo t) B_dData_dList.C_List_Nil))

# 36 "Vuna/Compiler/Lowering/Checks.vuna"
let v_flattenConApp = (fun (t : Core_dTerm.t_Term) -> (match (v_flattenAppSpine t) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__4; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__5 } -> (match dtb__4 with
  | Core_dTerm.C_Term_TCon (dtb__6, dtb__7) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__6; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__7) dtb__5) }))
  | Core_dTerm.C_Term_TMk (dtb__8, dtb__9) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__8; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__9) dtb__5) }))
  | Core_dTerm.C_Term_TVar (dtb__10, dtb__11, dtb__12) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TMeta (dtb__13) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TGlobal (dtb__14) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TType (dtb__15) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TPi (dtb__16, dtb__17, dtb__18, dtb__19, dtb__20) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TLam (dtb__21, dtb__22, dtb__23, dtb__24, dtb__25) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TApp (dtb__26, dtb__27, dtb__28, dtb__29) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TCase (dtb__30, dtb__31) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TProj (dtb__32, dtb__33, dtb__34, dtb__35, dtb__36) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TRecUpd (dtb__37, dtb__38, dtb__39, dtb__40, dtb__41) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TInt (dtb__42) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TNat (dtb__43) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TStr (dtb__44) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TBool (dtb__45) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TIf (dtb__46, dtb__47, dtb__48) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TFloat (dtb__49) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TRecord (dtb__50, dtb__51) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Lowering/Checks.vuna"
let[@tail_mod_cons] rec v_defTable = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> (match (Elab_dTypes.v_dtDefBody dtb__52) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb__52); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__54 }, (v_defTable dtb__53)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_defTable dtb__53)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_findDtDef = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (if ((Elab_dTypes.v_dtDefName dtb__55) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__55)) else ((v_findDtDef mc0) dtb__56))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Lowering/Checks.vuna"
let v_isAxiomDef = (fun (d : Elab_dTypes.t_DtDef) -> (B_dData_dBool.v_not (Elab_dTypes.v_dtDefHasBody d)))

# 88 "Vuna/Compiler/Lowering/Checks.vuna"
let[@tail_mod_cons] rec v_axiomNamesOf = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (if (v_isAxiomDef dtb__57) then (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtDefName dtb__57), (v_axiomNamesOf dtb__58))) else (v_axiomNamesOf dtb__58))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Lowering/Checks.vuna"
let v_isTypeLevelDef = (fun (tbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (d : Elab_dTypes.t_DtDef) -> (Elab_dMeta.v_isTypeLayerSignature ((((Core_dEval.v_force tbl) Core_dTerm.v_solsEmpty) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtDefType d)))))

# 103 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_partitionDefsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> (if (v_isAxiomDef dtb__59) then ((((v_partitionDefsGo mc0) dtb__60) mc2) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtDefName dtb__59), mc3))) else (if ((v_isTypeLevelDef mc0) dtb__59) then ((((v_partitionDefsGo mc0) dtb__60) mc2) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtDefName dtb__59), mc3))) else ((((v_partitionDefsGo mc0) dtb__60) (B_dData_dList.C_List__x58__x58_ (dtb__59, mc2))) mc3)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc2); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse mc3) }
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Lowering/Checks.vuna"
let v_partitionDefs = (fun (table : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((((v_partitionDefsGo (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) table)) defs) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 116 "Vuna/Compiler/Lowering/Checks.vuna"
let v_defLocDiag = (fun (d : Elab_dTypes.t_DtDef) (e : Base_dDiagnostic.t_Diagnostic) -> (((Base_dDiagnostic.v_withContext (Elab_dTypes.v_dtDefSpan d)) (Elab_dTypes.v_dtDefName d)) e))

# 158 "Vuna/Compiler/Lowering/Checks.vuna"
let v_showMetaHint = (fun (m : int) -> (" ?" ^ (string_of_int m)))

# 220 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_binderAt = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__61, dtb__62) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__61)) else ((v_binderAt (mc0 - 1)) dtb__62))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkErasureNode = (fun (fuel : int) (typeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (binders : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "erasure") else (match t with
  | Core_dTerm.C_Term_TVar (dtb__63, dtb__64, dtb__65) -> (let nd_uscrut7 = ((v_binderAt dtb__64) binders) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal (String.concat "" ["unbound runtime variable "; dtb__63; " (index "; (string_of_int dtb__64); ", binders "; (string_of_int (B_dData_dList.v_length binders)); ")"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (match dtb__66 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__67; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__68 } -> (if (Core_dTerm.v_rigIsErased dtb__68) then ((Base_dErrorCatalog_dCodegen.v_cgErr1 (Base_dErrorCatalog_dCodegen.C_CgError_TypeLevelBindingRuntime (dtb__63))) dtb__63) else (Base_dDiagnostic.C_Check_OkC (0)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TGlobal (dtb__69) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__69) typeNames) then ((Base_dErrorCatalog_dCodegen.v_cgErr1 (Base_dErrorCatalog_dCodegen.C_CgError_TypeLevelNameRuntime (dtb__69))) dtb__69) else (Base_dDiagnostic.C_Check_OkC (0)))
  | Core_dTerm.C_Term_TType (dtb__70) -> (Base_dErrorCatalog_dCodegen.v_cgErr0 Base_dErrorCatalog_dCodegen.C_CgError_TypeUsedAtRuntime)
  | Core_dTerm.C_Term_TPi (dtb__71, dtb__72, dtb__73, dtb__74, dtb__75) -> (Base_dErrorCatalog_dCodegen.v_cgErr0 Base_dErrorCatalog_dCodegen.C_CgError_TypeUsedAtRuntime)
  | Core_dTerm.C_Term_TMeta (dtb__76) -> ((Base_dErrorCatalog_dCodegen.v_cgErr1 (Base_dErrorCatalog_dCodegen.C_CgError_UnsolvedMetavarRuntime ((v_showMetaHint dtb__76)))) (v_showMetaHint dtb__76))
  | Core_dTerm.C_Term_TLam (dtb__77, dtb__78, dtb__79, dtb__80, dtb__81) -> ((((v_checkErasureFuel (fuel - 1)) typeNames) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__77; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__78 }, binders))) dtb__81)
  | Core_dTerm.C_Term_TApp (dtb__82, dtb__83, dtb__84, dtb__85) -> (let nd_uscrut8 = (v_flattenConApp t) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Core_dTerm.v_rigIsErased dtb__84) then ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__82) else ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__82)) (fun (_u : int) -> ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__83))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (match dtb__86 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__87; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__88 } -> ((((v_checkConArgsErasureFuel (fuel - 1)) typeNames) binders) dtb__88)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TCon (dtb__89, dtb__90) -> ((((v_checkConArgsErasureFuel (fuel - 1)) typeNames) binders) dtb__90)
  | Core_dTerm.C_Term_TMk (dtb__91, dtb__92) -> ((((v_checkConArgsErasureFuel (fuel - 1)) typeNames) binders) dtb__92)
  | Core_dTerm.C_Term_TRecord (dtb__93, dtb__94) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TProj (dtb__95, dtb__96, dtb__97, dtb__98, dtb__99) -> ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__95)
  | Core_dTerm.C_Term_TRecUpd (dtb__100, dtb__101, dtb__102, dtb__103, dtb__104) -> ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__100)) (fun (_u : int) -> ((((v_checkAltErasureFuel (fuel - 1)) typeNames) binders) (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__101; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__102); Core_dTerm.f_CaseAlt_caseAltBody = dtb__104 }, B_dData_dList.C_List_Nil)))))
  | Core_dTerm.C_Term_TCase (dtb__105, dtb__106) -> ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__105)) (fun (_u : int) -> ((((v_checkAltErasureFuel (fuel - 1)) typeNames) binders) dtb__106)))
  | Core_dTerm.C_Term_TInt (dtb__107) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TNat (dtb__108) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TStr (dtb__109) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TFloat (dtb__110) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TBool (dtb__111) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TIf (dtb__112, dtb__113, dtb__114) -> ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__112)) (fun (_u : int) -> ((Base_dCommon.v_bind ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__113)) (fun (_u : int) -> ((((v_checkErasureFuel (fuel - 1)) typeNames) binders) dtb__114)))))
  | _ -> failwith "DT: impossible branch"
)))
# 197 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkConArgsErasureFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__115, dtb__116) -> (match dtb__115 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__117; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__118 } -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "erasure") else (if (Core_dTerm.v_rigIsErased dtb__118) then ((((v_checkConArgsErasureFuel (mc0 - 1)) mc1) mc2) dtb__116) else ((Base_dCommon.v_bind ((((v_checkErasureFuel (mc0 - 1)) mc1) mc2) dtb__117)) (fun (_u : int) -> ((((v_checkConArgsErasureFuel (mc0 - 1)) mc1) mc2) dtb__116)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "erasure") else (Base_dDiagnostic.C_Check_OkC (0)))
  | _ -> failwith "DT: impossible branch"
))
# 209 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkAltErasureFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "erasure") else (let altBinders = (Core_dTerm.v_binderPairs (Core_dTerm.v_caseAltBinders dtb__119)) in (let env = ((B_dData_dList.v_append (B_dData_dList.v_reverse altBinders)) mc2) in ((Base_dCommon.v_bind ((((v_checkErasureFuel (mc0 - 1)) mc1) env) (Core_dTerm.v_caseAltBody dtb__119))) (fun (_u : int) -> ((((v_checkAltErasureFuel (mc0 - 1)) mc1) mc2) dtb__120))))))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "erasure") else (Base_dDiagnostic.C_Check_OkC (0)))
  | _ -> failwith "DT: impossible branch"
))
# 478 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkErasureFuel = (fun (fuel : int) (typeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (binders : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "erasure") else (match (Core_dNatView.v_natTermValue t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__121) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_checkErasureNode fuel) typeNames) binders) t)
  | _ -> failwith "DT: impossible branch"
)))

# 277 "Vuna/Compiler/Lowering/Checks.vuna"
let[@tail_mod_cons] rec v_addName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__122, dtb__123) -> (if (dtb__122 = mc0) then (B_dData_dList.C_List__x58__x58_ (dtb__122, dtb__123)) else (B_dData_dList.C_List__x58__x58_ (dtb__122, ((v_addName mc0) dtb__123))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_termDepsIntoFuel = (fun (fuel : int) (runtimeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : string B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then acc else (match t with
  | Core_dTerm.C_Term_TGlobal (dtb__124) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__124) runtimeNames) then ((v_addName dtb__124) acc) else acc)
  | Core_dTerm.C_Term_TVar (dtb__125, dtb__126, dtb__127) -> acc
  | Core_dTerm.C_Term_TMeta (dtb__128) -> acc
  | Core_dTerm.C_Term_TType (dtb__129) -> acc
  | Core_dTerm.C_Term_TPi (dtb__130, dtb__131, dtb__132, dtb__133, dtb__134) -> acc
  | Core_dTerm.C_Term_TLam (dtb__135, dtb__136, dtb__137, dtb__138, dtb__139) -> ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__139)
  | Core_dTerm.C_Term_TApp (dtb__140, dtb__141, dtb__142, dtb__143) -> (let nd_uscrut8 = (v_flattenConApp t) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Core_dTerm.v_rigIsErased dtb__142) then ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__140) else ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__140)) dtb__141))
  | B_dData_dMaybe.C_Maybe_Just (dtb__144) -> (match dtb__144 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__145; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__146 } -> ((((v_termDepsArgsFuel (fuel - 1)) runtimeNames) acc) dtb__146)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TCon (dtb__147, dtb__148) -> ((((v_termDepsArgsFuel (fuel - 1)) runtimeNames) acc) dtb__148)
  | Core_dTerm.C_Term_TMk (dtb__149, dtb__150) -> ((((v_termDepsArgsFuel (fuel - 1)) runtimeNames) acc) dtb__150)
  | Core_dTerm.C_Term_TRecord (dtb__151, dtb__152) -> acc
  | Core_dTerm.C_Term_TProj (dtb__153, dtb__154, dtb__155, dtb__156, dtb__157) -> ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__153)
  | Core_dTerm.C_Term_TRecUpd (dtb__158, dtb__159, dtb__160, dtb__161, dtb__162) -> ((((v_termDepsAltsFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__158)) (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__159; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__160); Core_dTerm.f_CaseAlt_caseAltBody = dtb__162 }, B_dData_dList.C_List_Nil)))
  | Core_dTerm.C_Term_TCase (dtb__163, dtb__164) -> ((((v_termDepsAltsFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__163)) dtb__164)
  | Core_dTerm.C_Term_TInt (dtb__165) -> acc
  | Core_dTerm.C_Term_TNat (dtb__166) -> acc
  | Core_dTerm.C_Term_TStr (dtb__167) -> acc
  | Core_dTerm.C_Term_TFloat (dtb__168) -> acc
  | Core_dTerm.C_Term_TBool (dtb__169) -> acc
  | Core_dTerm.C_Term_TIf (dtb__170, dtb__171, dtb__172) -> ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) ((((v_termDepsIntoFuel (fuel - 1)) runtimeNames) acc) dtb__170)) dtb__171)) dtb__172)
  | _ -> failwith "DT: impossible branch"
)))
# 255 "Vuna/Compiler/Lowering/Checks.vuna"
and v_termDepsArgsFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : string B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (match dtb__173 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__175; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__176 } -> (if (mc0 <= 0) then mc2 else (if (Core_dTerm.v_rigIsErased dtb__176) then ((((v_termDepsArgsFuel (mc0 - 1)) mc1) mc2) dtb__174) else ((((v_termDepsArgsFuel (mc0 - 1)) mc1) ((((v_termDepsIntoFuel (mc0 - 1)) mc1) mc2) dtb__175)) dtb__174)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then mc2 else mc2)
  | _ -> failwith "DT: impossible branch"
))
# 265 "Vuna/Compiler/Lowering/Checks.vuna"
and v_termDepsAltsFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : string B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__177, dtb__178) -> (if (mc0 <= 0) then mc2 else ((((v_termDepsAltsFuel (mc0 - 1)) mc1) ((((v_termDepsIntoFuel (mc0 - 1)) mc1) mc2) (Core_dTerm.v_caseAltBody dtb__177))) dtb__178))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then mc2 else mc2)
  | _ -> failwith "DT: impossible branch"
))

# 296 "Vuna/Compiler/Lowering/Checks.vuna"
let v_noUseFlags = { f_UseFlags_useFlagsFloat = false; f_UseFlags_useFlagsTrace = false; f_UseFlags_useFlagsObs = false; f_UseFlags_useFlagsHost = false; f_UseFlags_useFlagsEff = false }

# 299 "Vuna/Compiler/Lowering/Checks.vuna"
let v_orUseFlags = (fun (a : t_UseFlags) (b : t_UseFlags) -> { f_UseFlags_useFlagsFloat = (if (a).f_UseFlags_useFlagsFloat then true else (b).f_UseFlags_useFlagsFloat); f_UseFlags_useFlagsTrace = (if (a).f_UseFlags_useFlagsTrace then true else (b).f_UseFlags_useFlagsTrace); f_UseFlags_useFlagsObs = (if (a).f_UseFlags_useFlagsObs then true else (b).f_UseFlags_useFlagsObs); f_UseFlags_useFlagsHost = (if (a).f_UseFlags_useFlagsHost then true else (b).f_UseFlags_useFlagsHost); f_UseFlags_useFlagsEff = (if (a).f_UseFlags_useFlagsEff then true else (b).f_UseFlags_useFlagsEff) })

# 319 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useBudgetFor = (fun (size : int) -> (512 + (4 * size)))

# 322 "Vuna/Compiler/Lowering/Checks.vuna"
let v_addRuntimeDep = (fun (names : (string, bool) B_dContainer_dHashMap.t_HashMap) (live : bool) (n : string) (u : t_TermUse) -> (if (if live then ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) names) else false) then { f_TermUse_termUseDeps = ((v_addName n) (u).f_TermUse_termUseDeps); f_TermUse_termUseFlags = (u).f_TermUse_termUseFlags; f_TermUse_termUseFloatLit = (u).f_TermUse_termUseFloatLit } else u))

# 329 "Vuna/Compiler/Lowering/Checks.vuna"
let v_withFlags = (fun (f : t_UseFlags) (u : t_TermUse) -> { f_TermUse_termUseDeps = (u).f_TermUse_termUseDeps; f_TermUse_termUseFlags = ((v_orUseFlags (u).f_TermUse_termUseFlags) f); f_TermUse_termUseFloatLit = (u).f_TermUse_termUseFloatLit })

# 332 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_termUseFuel = (fun (fuel : int) (names : (string, bool) B_dContainer_dHashMap.t_HashMap) (flagOf : (string) -> t_UseFlags) (live : bool) (acc : t_TermUse) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then acc else (match t with
  | Core_dTerm.C_Term_TGlobal (dtb__179) -> ((v_withFlags (flagOf dtb__179)) ((((v_addRuntimeDep names) live) dtb__179) acc))
  | Core_dTerm.C_Term_TFloat (dtb__180) -> { f_TermUse_termUseDeps = (acc).f_TermUse_termUseDeps; f_TermUse_termUseFlags = (acc).f_TermUse_termUseFlags; f_TermUse_termUseFloatLit = true }
  | Core_dTerm.C_Term_TVar (dtb__181, dtb__182, dtb__183) -> acc
  | Core_dTerm.C_Term_TMeta (dtb__184) -> acc
  | Core_dTerm.C_Term_TType (dtb__185) -> acc
  | Core_dTerm.C_Term_TInt (dtb__186) -> acc
  | Core_dTerm.C_Term_TNat (dtb__187) -> acc
  | Core_dTerm.C_Term_TStr (dtb__188) -> acc
  | Core_dTerm.C_Term_TBool (dtb__189) -> acc
  | Core_dTerm.C_Term_TPi (dtb__190, dtb__191, dtb__192, dtb__193, dtb__194) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) false) ((((((v_termUseFuel (fuel - 1)) names) flagOf) false) acc) dtb__193)) dtb__194)
  | Core_dTerm.C_Term_TLam (dtb__195, dtb__196, dtb__197, dtb__198, dtb__199) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__199)
  | Core_dTerm.C_Term_TApp (dtb__200, dtb__201, dtb__202, dtb__203) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) (if live then (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__202)) else false)) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__200)) dtb__201)
  | Core_dTerm.C_Term_TCon (dtb__204, dtb__205) -> ((((((v_termUseArgsFuel (fuel - 1)) names) flagOf) live) acc) dtb__205)
  | Core_dTerm.C_Term_TMk (dtb__206, dtb__207) -> ((((((v_termUseArgsFuel (fuel - 1)) names) flagOf) live) acc) dtb__207)
  | Core_dTerm.C_Term_TRecord (dtb__208, dtb__209) -> ((((((v_termUseArgsFuel (fuel - 1)) names) flagOf) false) acc) dtb__209)
  | Core_dTerm.C_Term_TProj (dtb__210, dtb__211, dtb__212, dtb__213, dtb__214) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__210)
  | Core_dTerm.C_Term_TRecUpd (dtb__215, dtb__216, dtb__217, dtb__218, dtb__219) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__215)) dtb__219)
  | Core_dTerm.C_Term_TCase (dtb__220, dtb__221) -> ((((((v_termUseAltsFuel (fuel - 1)) names) flagOf) live) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__220)) dtb__221)
  | Core_dTerm.C_Term_TIf (dtb__222, dtb__223, dtb__224) -> ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) ((((((v_termUseFuel (fuel - 1)) names) flagOf) live) acc) dtb__222)) dtb__223)) dtb__224)
  | _ -> failwith "DT: impossible branch"
)))
# 358 "Vuna/Compiler/Lowering/Checks.vuna"
and v_termUseArgsFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string) -> t_UseFlags) (mc3 : bool) (mc4 : t_TermUse) (mc5 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__225, dtb__226) -> (match dtb__225 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__227; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__228 } -> (if (mc0 <= 0) then mc4 else ((((((v_termUseArgsFuel (mc0 - 1)) mc1) mc2) mc3) ((((((v_termUseFuel (mc0 - 1)) mc1) mc2) (if mc3 then (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__228)) else false)) mc4) dtb__227)) dtb__226))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))
# 372 "Vuna/Compiler/Lowering/Checks.vuna"
and v_termUseAltsFuel = (fun (mc0 : int) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string) -> t_UseFlags) (mc3 : bool) (mc4 : t_TermUse) (mc5 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (if (mc0 <= 0) then mc4 else ((((((v_termUseAltsFuel (mc0 - 1)) mc1) mc2) mc3) ((((((v_termUseFuel (mc0 - 1)) mc1) mc2) mc3) mc4) (Core_dTerm.v_caseAltBody dtb__229))) dtb__230))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termUseInto = (fun (runtimeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (flagOf : (string) -> t_UseFlags) (t : Core_dTerm.t_Term) -> ((((((v_termUseFuel (v_useBudgetFor (Core_dTerm.v_termSize t))) runtimeNames) flagOf) true) { f_TermUse_termUseDeps = B_dData_dList.C_List_Nil; f_TermUse_termUseFlags = v_noUseFlags; f_TermUse_termUseFloatLit = false }) t))

# 386 "Vuna/Compiler/Lowering/Checks.vuna"
let[@tail_mod_cons] rec v_runtimeNamesOf = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__231, dtb__232) -> (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtDefName dtb__231), (v_runtimeNamesOf dtb__232)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 395 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkTermScopes = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TCase (dtb__233, dtb__234) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__233)) (fun (_u : int) -> ((v_checkAltScopes mc0) dtb__234)))
  | Core_dTerm.C_Term_TRecUpd (dtb__235, dtb__236, dtb__237, dtb__238, dtb__239) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__235)) (fun (_u : int) -> ((v_checkTermScopes (mc0 + (B_dData_dList.v_length dtb__237))) dtb__239)))
  | Core_dTerm.C_Term_TProj (dtb__240, dtb__241, dtb__242, dtb__243, dtb__244) -> ((v_checkTermScopes mc0) dtb__240)
  | Core_dTerm.C_Term_TIf (dtb__245, dtb__246, dtb__247) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__245)) (fun (_u : int) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__246)) (fun (_u : int) -> ((v_checkTermScopes mc0) dtb__247)))))
  | Core_dTerm.C_Term_TPi (dtb__248, dtb__249, dtb__250, dtb__251, dtb__252) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__251)) (fun (_u : int) -> ((v_checkTermScopes (mc0 + 1)) dtb__252)))
  | Core_dTerm.C_Term_TLam (dtb__253, dtb__254, dtb__255, dtb__256, dtb__257) -> ((Base_dCommon.v_bind ((v_checkTermScopesSlot mc0) dtb__255)) (fun (_u : int) -> ((v_checkTermScopes (mc0 + 1)) dtb__257)))
  | Core_dTerm.C_Term_TRecord (dtb__258, dtb__259) -> ((v_checkTermScopesArgs mc0) dtb__259)
  | Core_dTerm.C_Term_TMk (dtb__260, dtb__261) -> ((v_checkTermScopesArgs mc0) dtb__261)
  | Core_dTerm.C_Term_TCon (dtb__262, dtb__263) -> ((v_checkTermScopesArgs mc0) dtb__263)
  | Core_dTerm.C_Term_TApp (dtb__264, dtb__265, dtb__266, dtb__267) -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__264)) (fun (_u : int) -> ((v_checkTermScopes mc0) dtb__265)))
  | Core_dTerm.C_Term_TMeta (dtb__268) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TType (dtb__269) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TBool (dtb__270) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TFloat (dtb__271) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TStr (dtb__272) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TNat (dtb__273) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TInt (dtb__274) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TGlobal (dtb__275) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TVar (dtb__276, dtb__277, dtb__278) -> (if (dtb__277 >= 0) then (if (dtb__277 < mc0) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["out-of-scope de Bruijn index "; (string_of_int dtb__277); " (depth "; (string_of_int mc0); ")"]))) else (Base_dDiagnostic.v_icInternal ("negative de Bruijn index " ^ (string_of_int dtb__277))))
  | _ -> failwith "DT: impossible branch"
))
# 434 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkTermScopesMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> ((v_checkTermScopes mc0) dtb__279)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 438 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkTermScopesSlot = (fun (mc0 : int) (mc1 : (Core_dTerm.t_LamMark, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> (match dtb__280 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__281; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__282; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__283 } -> ((Base_dCommon.v_bind ((v_checkTermScopesMaybe mc0) dtb__282)) (fun (_u : int) -> ((v_checkTermScopesMaybe (mc0 + 1)) dtb__283)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 445 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkTermScopesArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__284, dtb__285) -> (match dtb__284 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__286; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__287 } -> ((Base_dCommon.v_bind ((v_checkTermScopes mc0) dtb__286)) (fun (_u : int) -> ((v_checkTermScopesArgs mc0) dtb__285)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 450 "Vuna/Compiler/Lowering/Checks.vuna"
and v_checkAltScopes = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__288, dtb__289) -> ((Base_dCommon.v_bind ((v_checkTermScopes (mc0 + (B_dData_dList.v_length (Core_dTerm.v_caseAltBinders dtb__288)))) (Core_dTerm.v_caseAltBody dtb__288))) (fun (_u : int) -> ((v_checkAltScopes mc0) dtb__289)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 457 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkAllDefScopes = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__290, dtb__291) -> (match (Elab_dTypes.v_dtDefBody dtb__290) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkAllDefScopes dtb__291)
  | B_dData_dMaybe.C_Maybe_Just (dtb__292) -> (match ((v_checkTermScopes 0) dtb__292) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__293) -> (Base_dDiagnostic.C_Check_ErrC (((v_defLocDiag dtb__290) dtb__293)))
  | Base_dDiagnostic.C_Check_OkC (dtb__294) -> (v_checkAllDefScopes dtb__291)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termDepsInto = (fun (a1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (a2 : string B_dData_dList.t_List) (a3 : Core_dTerm.t_Term) -> ((((v_termDepsIntoFuel (v_useBudgetFor (Core_dTerm.v_termSize a3))) a1) a2) a3))

# 124 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkNoAxiomRuntimeGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__295, dtb__296) -> (match (Elab_dTypes.v_dtDefBody dtb__295) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkNoAxiomRuntimeGo mc0) dtb__296)
  | B_dData_dMaybe.C_Maybe_Just (dtb__297) -> (match (((v_termDepsInto mc0) B_dData_dList.C_List_Nil) dtb__297) with
  | B_dData_dList.C_List_Nil -> ((v_checkNoAxiomRuntimeGo mc0) dtb__296)
  | B_dData_dList.C_List__x58__x58_ (dtb__298, dtb__299) -> ((((Base_dErrorCatalog_dCodegen.v_cgErrDefAt (Elab_dTypes.v_dtDefSpan dtb__295)) (Elab_dTypes.v_dtDefName dtb__295)) (Base_dErrorCatalog_dCodegen.C_CgError_AxiomAtRuntime (dtb__298))) (((dtp_arrayInsertAt [||]) 0) dtb__298))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Lowering/Checks.vuna"
let v_checkNoAxiomRuntime = (fun (axiomNames : string B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((v_checkNoAxiomRuntimeGo (B_dContainer_dHashMap.v_ofNames axiomNames)) defs))

# 495 "Vuna/Compiler/Lowering/Checks.vuna"
let v_erasureFuelMax = 1000000

# 489 "Vuna/Compiler/Lowering/Checks.vuna"
let v_erasureFuelFor = (fun (size : int) -> (let scaled = (512 + (4 * size)) in (if (scaled > v_erasureFuelMax) then v_erasureFuelMax else scaled)))

# 472 "Vuna/Compiler/Lowering/Checks.vuna"
let v_checkErasure = (fun (typeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (binders : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((((v_checkErasureFuel (v_erasureFuelFor (Core_dTerm.v_termSize t))) typeNames) binders) t))

# 144 "Vuna/Compiler/Lowering/Checks.vuna"
let v_checkOneErasure = (fun (typeNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefExtern d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__300) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "axiom reached the runtime erasure check (partition must erase it)")
  | B_dData_dMaybe.C_Maybe_Just (dtb__301) -> (match (((v_checkErasure typeNames) B_dData_dList.C_List_Nil) dtb__301) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__302) -> (Base_dDiagnostic.C_Check_ErrC (((v_defLocDiag d) dtb__302)))
  | Base_dDiagnostic.C_Check_OkC (dtb__303) -> (Base_dDiagnostic.C_Check_OkC (dtb__303))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_checkAllErasure = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> ((Base_dCommon.v_bind ((v_checkOneErasure mc0) dtb__304)) (fun (_u : int) -> ((v_checkAllErasure mc0) dtb__305)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_erasureFuelForArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> (match dtb__306 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__308; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__309 } -> (let total = ((Core_dTerm.v_termSize dtb__308) + (v_erasureFuelForArgs dtb__307)) in (if (total > v_erasureFuelMax) then v_erasureFuelMax else total))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 505 "Vuna/Compiler/Lowering/Checks.vuna"
let rec v_erasureFuelForAlts = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__310, dtb__311) -> (let total = ((Core_dTerm.v_termSize (Core_dTerm.v_caseAltBody dtb__310)) + (v_erasureFuelForAlts dtb__311)) in (if (total > v_erasureFuelMax) then v_erasureFuelMax else total))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 289 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsFloat = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__312; f_UseFlags_useFlagsTrace = dtb__313; f_UseFlags_useFlagsObs = dtb__314; f_UseFlags_useFlagsHost = dtb__315; f_UseFlags_useFlagsEff = dtb__316 } -> dtb__312
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsTrace = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__317; f_UseFlags_useFlagsTrace = dtb__318; f_UseFlags_useFlagsObs = dtb__319; f_UseFlags_useFlagsHost = dtb__320; f_UseFlags_useFlagsEff = dtb__321 } -> dtb__318
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsObs = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__322; f_UseFlags_useFlagsTrace = dtb__323; f_UseFlags_useFlagsObs = dtb__324; f_UseFlags_useFlagsHost = dtb__325; f_UseFlags_useFlagsEff = dtb__326 } -> dtb__324
  | _ -> failwith "DT: impossible branch"
))

# 292 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsHost = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__327; f_UseFlags_useFlagsTrace = dtb__328; f_UseFlags_useFlagsObs = dtb__329; f_UseFlags_useFlagsHost = dtb__330; f_UseFlags_useFlagsEff = dtb__331 } -> dtb__330
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vuna/Compiler/Lowering/Checks.vuna"
let v_useFlagsEff = (fun (p : t_UseFlags) -> (match p with
  | { f_UseFlags_useFlagsFloat = dtb__332; f_UseFlags_useFlagsTrace = dtb__333; f_UseFlags_useFlagsObs = dtb__334; f_UseFlags_useFlagsHost = dtb__335; f_UseFlags_useFlagsEff = dtb__336 } -> dtb__336
  | _ -> failwith "DT: impossible branch"
))

# 309 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termUseDeps = (fun (p : t_TermUse) -> (match p with
  | { f_TermUse_termUseDeps = dtb__337; f_TermUse_termUseFlags = dtb__338; f_TermUse_termUseFloatLit = dtb__339 } -> dtb__337
  | _ -> failwith "DT: impossible branch"
))

# 310 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termUseFlags = (fun (p : t_TermUse) -> (match p with
  | { f_TermUse_termUseDeps = dtb__340; f_TermUse_termUseFlags = dtb__341; f_TermUse_termUseFloatLit = dtb__342 } -> dtb__341
  | _ -> failwith "DT: impossible branch"
))

# 311 "Vuna/Compiler/Lowering/Checks.vuna"
let v_termUseFloatLit = (fun (p : t_TermUse) -> (match p with
  | { f_TermUse_termUseDeps = dtb__343; f_TermUse_termUseFlags = dtb__344; f_TermUse_termUseFloatLit = dtb__345 } -> dtb__345
  | _ -> failwith "DT: impossible branch"
))
