open Vuna_runtime
# 30 "Vuna/Compiler/Elab/Usage.vuna"
let v_isInternalBinderName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith "_") name) then true else (Frontend_dReserved.v_isInternalSyntaxName name)))

# 38 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_isTypeFormingFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VType (dtb__0) -> true
  | Core_dTerm.C_Value_VPi (dtb__1, dtb__2, dtb__3, dtb__4, dtb__5) -> ((v_isTypeFormingFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__5) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__1, 0, B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VLam (dtb__6, dtb__7, dtb__8) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__9) -> false
  | Core_dTerm.C_Value_VMeta (dtb__10, dtb__11) -> false
  | Core_dTerm.C_Value_VApp (dtb__12, dtb__13) -> false
  | Core_dTerm.C_Value_VCon (dtb__14, dtb__15) -> false
  | Core_dTerm.C_Value_VCase (dtb__16, dtb__17) -> false
  | Core_dTerm.C_Value_VProj (dtb__18, dtb__19, dtb__20, dtb__21, dtb__22) -> false
  | Core_dTerm.C_Value_VInt (dtb__23) -> false
  | Core_dTerm.C_Value_VStr (dtb__24) -> false
  | Core_dTerm.C_Value_VBool (dtb__25) -> false
  | Core_dTerm.C_Value_VIf (dtb__26, dtb__27, dtb__28) -> false
  | Core_dTerm.C_Value_VFloat (dtb__29) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 35 "Vuna/Compiler/Elab/Usage.vuna"
let v_isTypeForming = (fun (v : Core_dTerm.t_Value) -> ((v_isTypeFormingFuel 128) v))

# 63 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uZeroOf = (fun (n : int) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (Core_dTerm.C_Rig_Rig0, (v_uZeroOf (n - 1))))))

# 69 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uVarAtGo = (fun (n : int) (i : int) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((if (i = 0) then Core_dTerm.C_Rig_Rig1 else Core_dTerm.C_Rig_Rig0), ((v_uVarAtGo (n - 1)) (i - 1))))))

# 66 "Vuna/Compiler/Elab/Usage.vuna"
let v_uVarAt = (fun (depth : int) (i : int) -> (if (if (i < 0) then true else (i >= depth)) then (v_uZeroOf depth) else ((v_uVarAtGo depth) i)))

# 73 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uAdd = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (B_dData_dList.C_List__x58__x58_ (((Core_dTerm.v_rigAdd dtb__30) dtb__32), ((v_uAdd dtb__31) dtb__33)))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Elab/Usage.vuna"
let v_uScale = (fun (rig : Core_dTerm.t_Rig) (us : Core_dTerm.t_Rig B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (u : Core_dTerm.t_Rig) -> ((Core_dTerm.v_rigScale rig) u))) us))

# 81 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uJoin = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (B_dData_dList.C_List__x58__x58_ (((Core_dTerm.v_rigJoin dtb__34) dtb__36), ((v_uJoin dtb__35) dtb__37)))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_uDrop = (fun (n : int) (us : Core_dTerm.t_Rig B_dData_dList.t_List) -> (if (n <= 0) then us else (match us with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> ((v_uDrop (n - 1)) dtb__39)
  | _ -> failwith "DT: impossible branch"
)))

# 119 "Vuna/Compiler/Elab/Usage.vuna"
let v_resolvedBinderSpan = (fun (binderSp : Base_dSource.t_Span) (fallback : Base_dSource.t_Span) -> (if (Base_dSource.v_isSpanEmpty binderSp) then fallback else binderSp))

# 124 "Vuna/Compiler/Elab/Usage.vuna"
let v_binderEditSpan = (fun (name : string) (binderSp : Base_dSource.t_Span) -> (let width = ((Base_dSource.v_spanEndOffset binderSp) - (Base_dSource.v_spanStartOffset binderSp)) in (if (if (Base_dSource.v_isSpanEmpty binderSp) then true else (width <> (String.length name))) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (binderSp)))))

# 132 "Vuna/Compiler/Elab/Usage.vuna"
let v_hasEditSpan = (fun (mc0 : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__40) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vuna/Compiler/Elab/Usage.vuna"
let v_isRigZero = (fun (mc0 : Core_dTerm.t_Rig) -> (match mc0 with
  | Core_dTerm.C_Rig_Rig0 -> true
  | _ -> false
))

# 157 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_shadowedByRuntime = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__41, dtb__42) -> (match dtb__41 with
  | { B_dData_dPair.f_Pair_first = dtb__43; B_dData_dPair.f_Pair_second = dtb__44 } -> (if (v_isRigZero dtb__44) then ((v_shadowedByRuntime mc0) dtb__42) else (if (dtb__43 = mc0) then true else ((v_shadowedByRuntime mc0) dtb__42)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Compiler/Elab/Usage.vuna"
let v_capCheckFuelMax = 1000000

# 326 "Vuna/Compiler/Elab/Usage.vuna"
let v_capCheckFuelFor = (fun (t : Core_dTerm.t_Term) -> (let scaled = (1024 + (4 * (Core_dTerm.v_termSize t))) in (if (scaled > v_capCheckFuelMax) then v_capCheckFuelMax else scaled)))

# 384 "Vuna/Compiler/Elab/Usage.vuna"
let v_ctorFamilyLinear = (fun (ec : Elab_dTypes.t_Ec) (c : string) -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) c) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__45) -> (match ((Elab_dMeta.v_dtDataLookup (Elab_dTypes.v_dtCtorFamily dtb__45)) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> (Elab_dTypes.v_dtDataLinear dtb__46)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 335 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_capCheckFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (t : Core_dTerm.t_Term) (allowed : bool) -> (if (fuel <= 0) then ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_CaptureFuel) else (match t with
  | Core_dTerm.C_Term_TVar (dtb__47, dtb__48, dtb__49) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TGlobal (dtb__50) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TInt (dtb__51) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TStr (dtb__52) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TFloat (dtb__53) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TBool (dtb__54) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TMeta (dtb__55) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TType (dtb__56) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TPi (dtb__57, dtb__58, dtb__59, dtb__60, dtb__61) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TLam (dtb__62, dtb__63, dtb__64, dtb__65, dtb__66) -> (match (Core_dTerm.v_lamMarkOf dtb__64) with
  | Core_dTerm.C_LamMark_LamLinearClosure -> (if allowed then (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__66) false) else (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_LinearCaptureEscapes (dtb__62))) dtb__62))
  | Core_dTerm.C_LamMark_LamPlain -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__66) false)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TApp (dtb__67, dtb__68, dtb__69) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__67) true)) (fun (_u : int) -> (if (v_isRigZero dtb__69) then (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__68) false) else (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__68) (Core_dTerm.v_rigIsLinear dtb__69)))))
  | Core_dTerm.C_Term_TCon (dtb__70, dtb__71) -> (((((v_capArgsFuel fuel) ec) sp) dtb__70) dtb__71)
  | Core_dTerm.C_Term_TMk (dtb__72, dtb__73) -> (((((v_capArgsFuel fuel) ec) sp) dtb__72) dtb__73)
  | Core_dTerm.C_Term_TRecord (dtb__74, dtb__75) -> (((((v_capArgsFuel fuel) ec) sp) dtb__74) dtb__75)
  | Core_dTerm.C_Term_TIf (dtb__76, dtb__77, dtb__78) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__76) true)) (fun (_u : int) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__77) allowed)) (fun (_u : int) -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__78) allowed)))))
  | Core_dTerm.C_Term_TProj (dtb__79, dtb__80, dtb__81, dtb__82, dtb__83) -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__79) true)
  | Core_dTerm.C_Term_TRecUpd (dtb__84, dtb__85, dtb__86, dtb__87, dtb__88) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__84) true)) (fun (_u : int) -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__88) allowed)))
  | Core_dTerm.C_Term_TCase (dtb__89, dtb__90) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__89) true)) (fun (_u : int) -> (((((v_capAltsFuel fuel) ec) sp) allowed) dtb__90)))
  | _ -> failwith "DT: impossible branch"
)))
# 364 "Vuna/Compiler/Elab/Usage.vuna"
and v_capArgsFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((((v_capArgsGo fuel) ec) sp) ((v_ctorFamilyLinear ec) c)) args))
# 367 "Vuna/Compiler/Elab/Usage.vuna"
and v_capArgsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Base_dSource.t_Span) (mc3 : bool) (mc4 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (match dtb__91 with
  | { B_dData_dPair.f_Pair_first = dtb__93; B_dData_dPair.f_Pair_second = dtb__94 } -> (let allowed = (if mc3 then (Core_dTerm.v_rigIsLinear dtb__94) else false) in ((Base_dCommon.v_bind (((((v_capCheckFuel (mc0 - 1)) mc1) mc2) dtb__93) allowed)) (fun (_u : int) -> (((((v_capArgsGo (mc0 - 1)) mc1) mc2) mc3) dtb__92))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 376 "Vuna/Compiler/Elab/Usage.vuna"
and v_capAltsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Base_dSource.t_Span) (mc3 : bool) (mc4 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__95 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__97; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__98; Core_dTerm.f_CaseAlt_caseAltBody = dtb__99 } -> ((Base_dCommon.v_bind (((((v_capCheckFuel (mc0 - 1)) mc1) mc2) dtb__99) mc3)) (fun (_u : int) -> (((((v_capAltsFuel (mc0 - 1)) mc1) mc2) mc3) dtb__96)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 320 "Vuna/Compiler/Elab/Usage.vuna"
let v_capCheck = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (t : Core_dTerm.t_Term) (allowed : bool) -> (((((v_capCheckFuel (v_capCheckFuelFor t)) ec) sp) t) allowed))

# 397 "Vuna/Compiler/Elab/Usage.vuna"
let v_isTypeLevelDef = (fun (ec : Elab_dTypes.t_Ec) (d : Elab_dTypes.t_DtDef) -> (v_isTypeForming ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtDefType d)))))

# 423 "Vuna/Compiler/Elab/Usage.vuna"
let v_defSpanOf = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__100) -> dtb__100
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkDefCapture = (fun (ec : Elab_dTypes.t_Ec) (d : Elab_dTypes.t_DtDef) (body : Core_dTerm.t_Term) -> ((((v_capCheck ec) (v_defSpanOf d)) body) false))

# 435 "Vuna/Compiler/Elab/Usage.vuna"
let v_renameSuggestion = (fun (mc0 : string) (mc1 : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (mc2 : Base_dDiag.t_Diagnostic) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__101) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = (String.concat "" ["rename unused binder `"; mc0; "` to `_"; mc0; "`"]); Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ({ Base_dDiag.f_DiagEdit_editSpan = dtb__101; Base_dDiag.f_DiagEdit_editNewText = ("_" ^ mc0) }, B_dData_dList.C_List_Nil)) }) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 447 "Vuna/Compiler/Elab/Usage.vuna"
let v_resetUseSpans = (fun (ec : Elab_dTypes.t_Ec) -> ((Elab_dTypes.v_ecPutUseSpans ec) B_dData_dList.C_List_Nil))

# 451 "Vuna/Compiler/Elab/Usage.vuna"
let v_recordUseSpan = (fun (ec : Elab_dTypes.t_Ec) (name : string) (sp : Base_dSource.t_Span) -> ((Elab_dTypes.v_ecPutUseSpans ec) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = name; B_dData_dPair.f_Pair_second = sp }, (Elab_dTypes.v_ecUseSpans ec)))))

# 455 "Vuna/Compiler/Elab/Usage.vuna"
let v_usesOf = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (B_dData_dList.v_reverse ((B_dData_dList.v_map B_dData_dPair.v_secondOf) ((B_dData_dList.v_filter (fun (p : (string, Base_dSource.t_Span) B_dData_dPair.t_Pair) -> ((B_dData_dPair.v_firstOf (Obj.magic p)) = name))) (Elab_dTypes.v_ecUseSpans ec)))))

# 463 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_withUseSpans = (fun (mc0 : Base_dSource.t_Span B_dData_dList.t_List) (mc1 : Base_dDiag.t_Diagnostic) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> ((v_withUseSpans dtb__103) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldSpan ("use", dtb__102))) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 459 "Vuna/Compiler/Elab/Usage.vuna"
let v_withUseFields = (fun (ec : Elab_dTypes.t_Ec) (name : string) (d : Base_dDiag.t_Diagnostic) -> ((v_withUseSpans ((v_usesOf ec) name)) d))

# 97 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkBinderRig = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : string) (mc3 : Core_dTerm.t_Rig) (mc4 : Core_dTerm.t_Rig) -> (match mc3 with
  | Core_dTerm.C_Rig_RigOmega -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Rig_Rig1 -> (match mc4 with
  | Core_dTerm.C_Rig_Rig0 -> ((Base_dDiag.v_onErrDiag (fun (d : Base_dDiag.t_Diagnostic) -> (((v_withUseFields mc0) mc2) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldQuantity (mc2, 1, 0))) d)))) (((Base_dDiagnostics_dTc.v_tcErr1 mc1) (Base_dDiagnostics_dTc.C_TcErr_LinearUnused (mc2))) mc2))
  | Core_dTerm.C_Rig_Rig1 -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Rig_RigOmega -> ((Base_dDiag.v_onErrDiag (fun (d : Base_dDiag.t_Diagnostic) -> (((v_withUseFields mc0) mc2) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldQuantity (mc2, 1, 2))) d)))) (((Base_dDiagnostics_dTc.v_tcErr1 mc1) (Base_dDiagnostics_dTc.C_TcErr_LinearOverused (mc2))) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Rig_Rig0 -> (if (v_isRigZero mc4) then (Base_dDiag.C_Check_OkC (0)) else ((Base_dDiag.v_onErrDiag (fun (d : Base_dDiag.t_Diagnostic) -> (((v_withUseFields mc0) mc2) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldQuantity (mc2, 0, 1))) d)))) (((Base_dDiagnostics_dTc.v_tcErr1 mc1) (Base_dDiagnostics_dTc.C_TcErr_ErasedBinderUsed (mc2))) mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 473 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) (args : string B_dData_dVec.t_Vec) -> ((Elab_dTypes.v_ecAddWarning ec) (((Base_dDiagnostics_dWarning.v_warnDiagAt sp) e) args)))

# 477 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt0 = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) -> ((((v_warnAt ec) sp) e) B_dData_dVec.C_Vec_Nil))

# 481 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt1 = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) (a0 : string) -> ((((v_warnAt ec) sp) e) (B_dData_dVec.C_Vec__x58__x58_ (a0, B_dData_dVec.C_Vec_Nil))))

# 485 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt1Mod = (fun (ec : Elab_dTypes.t_Ec) (f : (Base_dDiag.t_Diagnostic) -> Base_dDiag.t_Diagnostic) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) (a0 : string) -> ((Elab_dTypes.v_ecAddWarning ec) ((((Base_dDiagnostics_dWarning.v_warnDiagAtMod f) sp) e) (B_dData_dVec.C_Vec__x58__x58_ (a0, B_dData_dVec.C_Vec_Nil)))))

# 431 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnUnusedBinder = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (mEdit : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (name : string) -> (((((v_warnAt1Mod ec) ((v_renameSuggestion name) mEdit)) sp) (Base_dDiagnostics_dWarning.C_WarnErr_UnusedBinder (name))) name))

# 138 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkLamBinder = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : Core_dTerm.t_Rig) (mc5 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (let ec1 = (if (if (if (v_isRigZero dtb__104) then (B_dData_dBool.v_not (v_isInternalBinderName mc3)) else false) then (v_hasEditSpan mc2) else false) then (match mc4 with
  | Core_dTerm.C_Rig_RigOmega -> ((((v_warnUnusedBinder mc0) mc1) mc2) mc3)
  | _ -> mc0
) else mc0) in ((Base_dCommon.v_bind (((((v_checkBinderRig ec1) mc1) mc3) mc4) dtb__104)) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__105; B_dData_dPair.f_Pair_second = ec1 })))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "usage vector lost lambda binder")
  | _ -> failwith "DT: impossible branch"
))

# 167 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_checkAltBindersGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : Core_dTerm.t_Binder B_dData_dList.t_List) (mc3 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (let name = (Core_dTerm.v_binderNameOf dtb__106) in (let rig = (Core_dTerm.v_binderRigOf dtb__106) in (let bsp = ((v_resolvedBinderSpan (Core_dTerm.v_binderSpanOf dtb__106)) mc1) in (let mEdit = ((v_binderEditSpan name) (Core_dTerm.v_binderSpanOf dtb__106)) in (let restRuntime = (Core_dTerm.v_binderPairs dtb__107) in (match mc3 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "usage vector lost case binder")
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (let ec1 = (if (if (B_dData_dBool.v_not (v_isInternalBinderName name)) then ((v_shadowedByRuntime name) restRuntime) else false) then ((((v_warnAt1 mc0) bsp) (Base_dDiagnostics_dWarning.C_WarnErr_ShadowedBinder (name))) name) else mc0) in (let ec2 = (if (if (if (v_isRigZero dtb__108) then (B_dData_dBool.v_not (v_isInternalBinderName name)) else false) then (v_hasEditSpan mEdit) else false) then (match rig with
  | Core_dTerm.C_Rig_RigOmega -> ((((v_warnUnusedBinder ec1) bsp) mEdit) name)
  | _ -> ec1
) else ec1) in ((Base_dCommon.v_bind (((((v_checkBinderRig ec2) bsp) name) rig) dtb__108)) (fun (_u : int) -> ((((v_checkAltBindersGo ec2) mc1) dtb__107) dtb__109)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc3; B_dData_dPair.f_Pair_second = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkAltBinders = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (binders : Core_dTerm.t_Binder B_dData_dList.t_List) (us : Core_dTerm.t_Rig B_dData_dList.t_List) -> ((((v_checkAltBindersGo ec) sp) (B_dData_dList.v_reverse binders)) us))

# 199 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_checkTerm = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (env : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (match t with
  | Core_dTerm.C_Term_TVar (dtb__110, dtb__111, dtb__112) -> (let ec2 = (if ((dtb__112).Base_dSource.f_Span_spanStartLine = 0) then ec else (((v_recordUseSpan ec) dtb__110) dtb__112)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_uVarAt (B_dData_dList.v_length env)) dtb__111); B_dData_dPair.f_Pair_second = ec2 })))
  | Core_dTerm.C_Term_TMeta (dtb__113) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TGlobal (dtb__114) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TType (dtb__115) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TPi (dtb__116, dtb__117, dtb__118, dtb__119, dtb__120) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TLam (dtb__121, dtb__122, dtb__123, dtb__124, dtb__125) -> (let bsp = ((v_resolvedBinderSpan dtb__124) sp) in (let mEdit = ((v_binderEditSpan dtb__121) dtb__124) in (let ecW = (if (if (B_dData_dBool.v_not (v_isInternalBinderName dtb__121)) then ((v_shadowedByRuntime dtb__121) env) else false) then ((((v_warnAt1 ec) bsp) (Base_dDiagnostics_dWarning.C_WarnErr_ShadowedBinder (dtb__121))) dtb__121) else ec) in (let env2 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__121; B_dData_dPair.f_Pair_second = dtb__122 }, env)) in ((Base_dCommon.v_step ((((v_checkTerm ecW) sp) env2) dtb__125)) (fun (u : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((((v_checkLamBinder ec2) bsp) mEdit) dtb__121) dtb__122) u)) (fun (rest : Core_dTerm.t_Rig B_dData_dList.t_List) (ec3 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = rest; B_dData_dPair.f_Pair_second = ec3 }))))))))))
  | Core_dTerm.C_Term_TApp (dtb__126, dtb__127, dtb__128) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__126)) (fun (uf : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> (if (v_isRigZero dtb__128) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = uf; B_dData_dPair.f_Pair_second = ec1 })) else ((Base_dCommon.v_step ((((v_checkTerm ec1) sp) env) dtb__127)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_uAdd uf) ((v_uScale dtb__128) ua)); B_dData_dPair.f_Pair_second = ec2 })))))))
  | Core_dTerm.C_Term_TCon (dtb__129, dtb__130) -> ((((v_checkArgs ec) sp) env) dtb__130)
  | Core_dTerm.C_Term_TMk (dtb__131, dtb__132) -> ((((v_checkArgs ec) sp) env) dtb__132)
  | Core_dTerm.C_Term_TRecord (dtb__133, dtb__134) -> ((((v_checkArgs ec) sp) env) dtb__134)
  | Core_dTerm.C_Term_TProj (dtb__135, dtb__136, dtb__137, dtb__138, dtb__139) -> ((((v_checkTerm ec) sp) env) dtb__135)
  | Core_dTerm.C_Term_TRecUpd (dtb__140, dtb__141, dtb__142, dtb__143, dtb__144) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__140)) (fun (ub : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkTerm ec1) sp) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__142)) env)) dtb__144)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkAltBinders ec2) sp) (Core_dTerm.v_bindersOfPairs dtb__142)) ua)) (fun (outer : Core_dTerm.t_Rig B_dData_dList.t_List) (ec3 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_uAdd ub) outer); B_dData_dPair.f_Pair_second = ec3 }))))))))
  | Core_dTerm.C_Term_TCase (dtb__145, dtb__146) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__145)) (fun (us : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkAlts ec1) sp) env) dtb__146)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_uAdd us) ua); B_dData_dPair.f_Pair_second = ec2 }))))))
  | Core_dTerm.C_Term_TIf (dtb__147, dtb__148, dtb__149) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__147)) (fun (uc : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkTerm ec1) sp) env) dtb__148)) (fun (ut : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkTerm ec2) sp) env) dtb__149)) (fun (ue : Core_dTerm.t_Rig B_dData_dList.t_List) (ec3 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_uAdd uc) ((v_uJoin ut) ue)); B_dData_dPair.f_Pair_second = ec3 }))))))))
  | Core_dTerm.C_Term_TInt (dtb__150) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TStr (dtb__151) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TFloat (dtb__152) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TBool (dtb__153) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | _ -> failwith "DT: impossible branch"
))
# 249 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkArgs = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (env : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((((v_checkArgsGo ec) sp) env) args) (v_uZeroOf (B_dData_dList.v_length env))))
# 252 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkArgsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__154, dtb__155) -> (match dtb__154 with
  | { B_dData_dPair.f_Pair_first = dtb__156; B_dData_dPair.f_Pair_second = dtb__157 } -> (if (v_isRigZero dtb__157) then (((((v_checkArgsGo mc0) mc1) mc2) dtb__155) mc4) else ((Base_dCommon.v_step ((((v_checkTerm mc0) mc1) mc2) dtb__156)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> (((((v_checkArgsGo ec1) mc1) mc2) dtb__155) ((v_uAdd mc4) ((v_uScale dtb__157) ua))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc0 }))
  | _ -> failwith "DT: impossible branch"
))
# 262 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkAlts = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (env : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (alts : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (((((v_checkAltsGo ec) sp) env) alts) B_dData_dMaybe.C_Maybe_Nothing))
# 265 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkAltsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (mc4 : Core_dTerm.t_Rig B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__158, dtb__159) -> (match dtb__158 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__160; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__161; Core_dTerm.f_CaseAlt_caseAltBody = dtb__162 } -> (let env2 = ((B_dData_dList.v_append (B_dData_dList.v_reverse (Core_dTerm.v_binderPairs dtb__161))) mc2) in (let _uk = (B_dData_dList.v_length dtb__161) in ((Base_dCommon.v_step ((((v_checkTerm mc0) mc1) env2) dtb__162)) (fun (u : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkAltBinders ec1) mc1) dtb__161) u)) (fun (outer : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> (((((v_checkAltsGo ec2) mc1) mc2) dtb__159) (B_dData_dMaybe.C_Maybe_Just ((match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> ((v_uJoin dtb__163) outer)
  | B_dData_dMaybe.C_Maybe_Nothing -> outer
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__164; B_dData_dPair.f_Pair_second = mc0 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length mc2)); B_dData_dPair.f_Pair_second = mc0 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkDefUsage = (fun (ec : Elab_dTypes.t_Ec) (msp : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (_uname : string) (body : Core_dTerm.t_Term) -> (let sp = (match msp with
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> dtb__165
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
) in (let ec0 = (v_resetUseSpans ec) in ((Base_dCommon.v_step ((((v_checkTerm ec0) sp) B_dData_dList.C_List_Nil) body)) (fun (_urest : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC (ec1)))))))

# 406 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_checkProgramUsageGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (if ((v_isTypeLevelDef mc0) dtb__166) then ((v_checkProgramUsageGo mc0) dtb__167) else (if ((Elab_dMeta.v_isLinearType mc0) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtDefType dtb__166))) then (((Base_dDiagnostics_dTc.v_tcErr1 (v_defSpanOf dtb__166)) (Base_dDiagnostics_dTc.C_TcErr_LinearTopLevel ((Elab_dTypes.v_dtDefName dtb__166)))) (Elab_dTypes.v_dtDefName dtb__166)) else (match (Elab_dTypes.v_dtDefBody dtb__166) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkProgramUsageGo mc0) dtb__167)
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> (let ec0 = (v_resetUseSpans mc0) in ((Base_dCommon.v_bind (((v_checkDefCapture ec0) dtb__166) dtb__168)) (fun (_u : int) -> ((Base_dCommon.v_bind ((((v_checkDefUsage ec0) (Elab_dTypes.v_dtDefSpan dtb__166)) (Elab_dTypes.v_dtDefName dtb__166)) dtb__168)) (fun (ec2 : Elab_dTypes.t_Ec) -> ((v_checkProgramUsageGo ec2) dtb__167))))))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc0))
  | _ -> failwith "DT: impossible branch"
))

# 403 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkProgramUsage = (fun (ec : Elab_dTypes.t_Ec) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((v_checkProgramUsageGo ec) defs))

# 489 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt0Mod = (fun (ec : Elab_dTypes.t_Ec) (f : (Base_dDiag.t_Diagnostic) -> Base_dDiag.t_Diagnostic) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) -> ((Elab_dTypes.v_ecAddWarning ec) ((((Base_dDiagnostics_dWarning.v_warnDiagAtMod f) sp) e) B_dData_dVec.C_Vec_Nil)))
