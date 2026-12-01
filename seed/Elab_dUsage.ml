open Vuna_runtime
# 30 "Vuna/Compiler/Elab/Usage.vuna"
let v_isInternalBinderName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith "_") name) then true else (Frontend_dReserved.v_isInternalSyntaxName name)))

# 38 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_isTypeFormingFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (let nd_uscrut2 = v in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VFloat (dtb__0) -> false
  | Core_dTerm.C_Value_VIf (dtb__1, dtb__2, dtb__3) -> false
  | Core_dTerm.C_Value_VBool (dtb__4) -> false
  | Core_dTerm.C_Value_VStr (dtb__5) -> false
  | Core_dTerm.C_Value_VInt (dtb__6) -> false
  | Core_dTerm.C_Value_VProj (dtb__7, dtb__8, dtb__9, dtb__10, dtb__11) -> false
  | Core_dTerm.C_Value_VCase (dtb__12, dtb__13) -> false
  | Core_dTerm.C_Value_VCon (dtb__14, dtb__15) -> false
  | Core_dTerm.C_Value_VApp (dtb__16, dtb__17) -> false
  | Core_dTerm.C_Value_VMeta (dtb__18, dtb__19) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__20) -> false
  | Core_dTerm.C_Value_VLam (dtb__21, dtb__22, dtb__23) -> false
  | Core_dTerm.C_Value_VPi (dtb__24, dtb__25, dtb__26, dtb__27, dtb__28) -> ((v_isTypeFormingFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__28) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__24, 0, B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VType (dtb__29) -> true
  | _ -> failwith "DT: impossible branch"
))))

# 35 "Vuna/Compiler/Elab/Usage.vuna"
let v_isTypeForming = (fun (v : Core_dTerm.t_Value) -> ((v_isTypeFormingFuel 128) v))

# 65 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uZeroOf = (fun (n : int) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (Core_dTerm.C_Rig_Rig0, (v_uZeroOf (n - 1))))))

# 71 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uVarAtGo = (fun (n : int) (i : int) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((if (i = 0) then Core_dTerm.C_Rig_Rig1 else Core_dTerm.C_Rig_Rig0), ((v_uVarAtGo (n - 1)) (i - 1))))))

# 68 "Vuna/Compiler/Elab/Usage.vuna"
let v_uVarAt = (fun (depth : int) (i : int) -> (if (if (i < 0) then true else (i >= depth)) then (v_uZeroOf depth) else ((v_uVarAtGo depth) i)))

# 75 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uAdd = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (B_dData_dList.C_List__x58__x58_ (((Core_dTerm.v_rigAdd dtb__30) dtb__32), ((v_uAdd dtb__31) dtb__33)))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Elab/Usage.vuna"
let v_uScale = (fun (rig : Core_dTerm.t_Rig) (us : Core_dTerm.t_Rig B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (u : Core_dTerm.t_Rig) -> ((Core_dTerm.v_rigScale rig) u))) us))

# 83 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uJoin = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (B_dData_dList.C_List__x58__x58_ (((Core_dTerm.v_rigJoin dtb__34) dtb__36), ((v_uJoin dtb__35) dtb__37)))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_uDrop = (fun (n : int) (us : Core_dTerm.t_Rig B_dData_dList.t_List) -> (if (n <= 0) then us else (match us with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> ((v_uDrop (n - 1)) dtb__39)
  | _ -> failwith "DT: impossible branch"
)))

# 121 "Vuna/Compiler/Elab/Usage.vuna"
let v_resolvedBinderSpan = (fun (binderSp : Base_dSource.t_Span) (fallback : Base_dSource.t_Span) -> (if (Base_dSource.v_isSpanEmpty binderSp) then fallback else binderSp))

# 126 "Vuna/Compiler/Elab/Usage.vuna"
let v_binderEditSpan = (fun (name : string) (binderSp : Base_dSource.t_Span) -> (let width = ((Base_dSource.v_spanEndOffset binderSp) - (Base_dSource.v_spanStartOffset binderSp)) in (if (if (Base_dSource.v_isSpanEmpty binderSp) then true else (width <> (String.length name))) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (binderSp)))))

# 287 "Vuna/Compiler/Elab/Usage.vuna"
let v_isRigZero = (fun (mc0 : Core_dTerm.t_Rig) -> (match mc0 with
  | Core_dTerm.C_Rig_Rig0 -> true
  | _ -> false
))

# 153 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_shadowedByRuntime = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | { B_dData_dPair.f_Pair_first = dtb__42; B_dData_dPair.f_Pair_second = dtb__43 } -> (if (v_isRigZero dtb__43) then ((v_shadowedByRuntime mc0) dtb__41) else (if (dtb__42 = mc0) then true else ((v_shadowedByRuntime mc0) dtb__41)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Compiler/Elab/Usage.vuna"
let v_capCheckFuelMax = 1000000

# 322 "Vuna/Compiler/Elab/Usage.vuna"
let v_capCheckFuelFor = (fun (t : Core_dTerm.t_Term) -> (let scaled = (1024 + (4 * (Core_dTerm.v_termSize t))) in (if (scaled > v_capCheckFuelMax) then v_capCheckFuelMax else scaled)))

# 380 "Vuna/Compiler/Elab/Usage.vuna"
let v_ctorFamilyLinear = (fun (ec : Elab_dTypes.t_Ec) (c : string) -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) c) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> (match ((Elab_dMeta.v_dtDataLookup (Elab_dTypes.v_dtCtorFamily dtb__44)) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__45) -> (Elab_dTypes.v_dtDataLinear dtb__45)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_capCheckFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (t : Core_dTerm.t_Term) (allowed : bool) -> (if (fuel <= 0) then ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_CaptureFuel) else (match t with
  | Core_dTerm.C_Term_TVar (dtb__46, dtb__47, dtb__48) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TGlobal (dtb__49) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TInt (dtb__50) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TStr (dtb__51) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TFloat (dtb__52) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TBool (dtb__53) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TMeta (dtb__54) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TType (dtb__55) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TPi (dtb__56, dtb__57, dtb__58, dtb__59, dtb__60) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TLam (dtb__61, dtb__62, dtb__63, dtb__64, dtb__65) -> (match (Core_dTerm.v_lamMarkOf dtb__63) with
  | Core_dTerm.C_LamMark_LamLinearClosure -> (if allowed then (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__65) false) else (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_LinearCaptureEscapes (dtb__61))) dtb__61))
  | Core_dTerm.C_LamMark_LamPlain -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__65) false)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TApp (dtb__66, dtb__67, dtb__68) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__66) true)) (fun (_u : int) -> (if (v_isRigZero dtb__68) then (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__67) false) else (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__67) (Core_dTerm.v_rigIsLinear dtb__68)))))
  | Core_dTerm.C_Term_TCon (dtb__69, dtb__70) -> (((((v_capArgsFuel fuel) ec) sp) dtb__69) dtb__70)
  | Core_dTerm.C_Term_TMk (dtb__71, dtb__72) -> (((((v_capArgsFuel fuel) ec) sp) dtb__71) dtb__72)
  | Core_dTerm.C_Term_TRecord (dtb__73, dtb__74) -> (((((v_capArgsFuel fuel) ec) sp) dtb__73) dtb__74)
  | Core_dTerm.C_Term_TIf (dtb__75, dtb__76, dtb__77) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__75) true)) (fun (_u : int) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__76) allowed)) (fun (_u : int) -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__77) allowed)))))
  | Core_dTerm.C_Term_TProj (dtb__78, dtb__79, dtb__80, dtb__81, dtb__82) -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__78) true)
  | Core_dTerm.C_Term_TRecUpd (dtb__83, dtb__84, dtb__85, dtb__86, dtb__87) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__83) true)) (fun (_u : int) -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__87) allowed)))
  | Core_dTerm.C_Term_TCase (dtb__88, dtb__89) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__88) true)) (fun (_u : int) -> (((((v_capAltsFuel fuel) ec) sp) allowed) dtb__89)))
  | _ -> failwith "DT: impossible branch"
)))
# 360 "Vuna/Compiler/Elab/Usage.vuna"
and v_capArgsFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((((v_capArgsGo fuel) ec) sp) ((v_ctorFamilyLinear ec) c)) args))
# 363 "Vuna/Compiler/Elab/Usage.vuna"
and v_capArgsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Base_dSource.t_Span) (mc3 : bool) (mc4 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> (match dtb__90 with
  | { B_dData_dPair.f_Pair_first = dtb__92; B_dData_dPair.f_Pair_second = dtb__93 } -> (let allowed = (if mc3 then (Core_dTerm.v_rigIsLinear dtb__93) else false) in ((Base_dCommon.v_bind (((((v_capCheckFuel (mc0 - 1)) mc1) mc2) dtb__92) allowed)) (fun (_u : int) -> (((((v_capArgsGo (mc0 - 1)) mc1) mc2) mc3) dtb__91))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 372 "Vuna/Compiler/Elab/Usage.vuna"
and v_capAltsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Base_dSource.t_Span) (mc3 : bool) (mc4 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (match dtb__94 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__96; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__97; Core_dTerm.f_CaseAlt_caseAltBody = dtb__98 } -> ((Base_dCommon.v_bind (((((v_capCheckFuel (mc0 - 1)) mc1) mc2) dtb__98) mc3)) (fun (_u : int) -> (((((v_capAltsFuel (mc0 - 1)) mc1) mc2) mc3) dtb__95)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vuna/Compiler/Elab/Usage.vuna"
let v_capCheck = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (t : Core_dTerm.t_Term) (allowed : bool) -> (((((v_capCheckFuel (v_capCheckFuelFor t)) ec) sp) t) allowed))

# 393 "Vuna/Compiler/Elab/Usage.vuna"
let v_isTypeLevelDef = (fun (ec : Elab_dTypes.t_Ec) (d : Elab_dTypes.t_DtDef) -> (v_isTypeForming ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtDefType d)))))

# 419 "Vuna/Compiler/Elab/Usage.vuna"
let v_defSpanOf = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> dtb__99
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 390 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkDefCapture = (fun (ec : Elab_dTypes.t_Ec) (d : Elab_dTypes.t_DtDef) (body : Core_dTerm.t_Term) -> ((((v_capCheck ec) (v_defSpanOf d)) body) false))

# 431 "Vuna/Compiler/Elab/Usage.vuna"
let v_renameSuggestion = (fun (mc0 : string) (mc1 : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (mc2 : Base_dDiag.t_Diagnostic) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__100) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = (String.concat "" ["rename unused binder `"; mc0; "` to `_"; mc0; "`"]); Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ({ Base_dDiag.f_DiagEdit_editSpan = dtb__100; Base_dDiag.f_DiagEdit_editNewText = ("_" ^ mc0) }, B_dData_dList.C_List_Nil)) }) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 443 "Vuna/Compiler/Elab/Usage.vuna"
let v_resetUseSpans = (fun (ec : Elab_dTypes.t_Ec) -> ((Elab_dTypes.v_ecPutUseSpans ec) B_dData_dList.C_List_Nil))

# 447 "Vuna/Compiler/Elab/Usage.vuna"
let v_recordUseSpan = (fun (ec : Elab_dTypes.t_Ec) (name : string) (sp : Base_dSource.t_Span) -> ((Elab_dTypes.v_ecPutUseSpans ec) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = name; B_dData_dPair.f_Pair_second = sp }, (Elab_dTypes.v_ecUseSpans ec)))))

# 451 "Vuna/Compiler/Elab/Usage.vuna"
let v_usesOf = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (B_dData_dList.v_reverse ((B_dData_dList.v_map B_dData_dPair.v_secondOf) ((B_dData_dList.v_filter (fun (p : (string, Base_dSource.t_Span) B_dData_dPair.t_Pair) -> ((B_dData_dPair.v_firstOf (Obj.magic p)) = name))) (Elab_dTypes.v_ecUseSpans ec)))))

# 459 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_withUseSpans = (fun (mc0 : Base_dSource.t_Span B_dData_dList.t_List) (mc1 : Base_dDiag.t_Diagnostic) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> ((v_withUseSpans dtb__102) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldSpan ("use", dtb__101))) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Compiler/Elab/Usage.vuna"
let v_withUseFields = (fun (ec : Elab_dTypes.t_Ec) (name : string) (d : Base_dDiag.t_Diagnostic) -> ((v_withUseSpans ((v_usesOf ec) name)) d))

# 99 "Vuna/Compiler/Elab/Usage.vuna"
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

# 469 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) (args : string B_dData_dVec.t_Vec) -> ((Elab_dTypes.v_ecAddWarning ec) (((Base_dDiagnostics_dWarning.v_warnDiagAt sp) e) args)))

# 473 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt0 = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) -> ((((v_warnAt ec) sp) e) B_dData_dVec.C_Vec_Nil))

# 477 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt1 = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) (a0 : string) -> ((((v_warnAt ec) sp) e) (B_dData_dVec.C_Vec__x58__x58_ (a0, B_dData_dVec.C_Vec_Nil))))

# 481 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt1Mod = (fun (ec : Elab_dTypes.t_Ec) (f : (Base_dDiag.t_Diagnostic) -> Base_dDiag.t_Diagnostic) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) (a0 : string) -> ((Elab_dTypes.v_ecAddWarning ec) ((((Base_dDiagnostics_dWarning.v_warnDiagAtMod f) sp) e) (B_dData_dVec.C_Vec__x58__x58_ (a0, B_dData_dVec.C_Vec_Nil)))))

# 427 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnUnusedBinder = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (mEdit : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (name : string) -> (((((v_warnAt1Mod ec) ((v_renameSuggestion name) mEdit)) sp) (Base_dDiagnostics_dWarning.C_WarnErr_UnusedBinder (name))) name))

# 134 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkLamBinder = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : Core_dTerm.t_Rig) (mc5 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104) -> (let ec1 = (if (if (v_isRigZero dtb__103) then (B_dData_dBool.v_not (v_isInternalBinderName mc3)) else false) then (match mc4 with
  | Core_dTerm.C_Rig_RigOmega -> ((((v_warnUnusedBinder mc0) mc1) mc2) mc3)
  | _ -> mc0
) else mc0) in ((Base_dCommon.v_bind (((((v_checkBinderRig ec1) mc1) mc3) mc4) dtb__103)) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__104; B_dData_dPair.f_Pair_second = ec1 })))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "usage vector lost lambda binder")
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_checkAltBindersGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : Core_dTerm.t_Binder B_dData_dList.t_List) (mc3 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__105, dtb__106) -> (let name = (Core_dTerm.v_binderNameOf dtb__105) in (let rig = (Core_dTerm.v_binderRigOf dtb__105) in (let bsp = ((v_resolvedBinderSpan (Core_dTerm.v_binderSpanOf dtb__105)) mc1) in (let mEdit = ((v_binderEditSpan name) (Core_dTerm.v_binderSpanOf dtb__105)) in (let restRuntime = (Core_dTerm.v_binderPairs dtb__106) in (match mc3 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "usage vector lost case binder")
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (let ec1 = (if (if (B_dData_dBool.v_not (v_isInternalBinderName name)) then ((v_shadowedByRuntime name) restRuntime) else false) then ((((v_warnAt1 mc0) bsp) (Base_dDiagnostics_dWarning.C_WarnErr_ShadowedBinder (name))) name) else mc0) in (let ec2 = (if (if (v_isRigZero dtb__107) then (B_dData_dBool.v_not (v_isInternalBinderName name)) else false) then (match rig with
  | Core_dTerm.C_Rig_RigOmega -> ((((v_warnUnusedBinder ec1) bsp) mEdit) name)
  | _ -> ec1
) else ec1) in ((Base_dCommon.v_bind (((((v_checkBinderRig ec2) bsp) name) rig) dtb__107)) (fun (_u : int) -> ((((v_checkAltBindersGo ec2) mc1) dtb__106) dtb__108)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc3; B_dData_dPair.f_Pair_second = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 160 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkAltBinders = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (binders : Core_dTerm.t_Binder B_dData_dList.t_List) (us : Core_dTerm.t_Rig B_dData_dList.t_List) -> ((((v_checkAltBindersGo ec) sp) (B_dData_dList.v_reverse binders)) us))

# 195 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_checkTerm = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (env : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (match t with
  | Core_dTerm.C_Term_TVar (dtb__109, dtb__110, dtb__111) -> (let ec2 = (if ((dtb__111).Base_dSource.f_Span_spanStartLine = 0) then ec else (((v_recordUseSpan ec) dtb__109) dtb__111)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_uVarAt (B_dData_dList.v_length env)) dtb__110); B_dData_dPair.f_Pair_second = ec2 })))
  | Core_dTerm.C_Term_TMeta (dtb__112) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TGlobal (dtb__113) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TType (dtb__114) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TPi (dtb__115, dtb__116, dtb__117, dtb__118, dtb__119) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TLam (dtb__120, dtb__121, dtb__122, dtb__123, dtb__124) -> (let bsp = ((v_resolvedBinderSpan dtb__123) sp) in (let mEdit = ((v_binderEditSpan dtb__120) dtb__123) in (let ecW = (if (if (B_dData_dBool.v_not (v_isInternalBinderName dtb__120)) then ((v_shadowedByRuntime dtb__120) env) else false) then ((((v_warnAt1 ec) bsp) (Base_dDiagnostics_dWarning.C_WarnErr_ShadowedBinder (dtb__120))) dtb__120) else ec) in (let env2 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__120; B_dData_dPair.f_Pair_second = dtb__121 }, env)) in ((Base_dCommon.v_step ((((v_checkTerm ecW) sp) env2) dtb__124)) (fun (u : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((((v_checkLamBinder ec2) bsp) mEdit) dtb__120) dtb__121) u)) (fun (rest : Core_dTerm.t_Rig B_dData_dList.t_List) (ec3 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = rest; B_dData_dPair.f_Pair_second = ec3 }))))))))))
  | Core_dTerm.C_Term_TApp (dtb__125, dtb__126, dtb__127) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__125)) (fun (uf : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> (if (v_isRigZero dtb__127) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = uf; B_dData_dPair.f_Pair_second = ec1 })) else ((Base_dCommon.v_step ((((v_checkTerm ec1) sp) env) dtb__126)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_uAdd uf) ((v_uScale dtb__127) ua)); B_dData_dPair.f_Pair_second = ec2 })))))))
  | Core_dTerm.C_Term_TCon (dtb__128, dtb__129) -> ((((v_checkArgs ec) sp) env) dtb__129)
  | Core_dTerm.C_Term_TMk (dtb__130, dtb__131) -> ((((v_checkArgs ec) sp) env) dtb__131)
  | Core_dTerm.C_Term_TRecord (dtb__132, dtb__133) -> ((((v_checkArgs ec) sp) env) dtb__133)
  | Core_dTerm.C_Term_TProj (dtb__134, dtb__135, dtb__136, dtb__137, dtb__138) -> ((((v_checkTerm ec) sp) env) dtb__134)
  | Core_dTerm.C_Term_TRecUpd (dtb__139, dtb__140, dtb__141, dtb__142, dtb__143) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__139)) (fun (ub : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkTerm ec1) sp) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__141)) env)) dtb__143)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkAltBinders ec2) sp) (Core_dTerm.v_bindersOfPairs dtb__141)) ua)) (fun (outer : Core_dTerm.t_Rig B_dData_dList.t_List) (ec3 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_uAdd ub) outer); B_dData_dPair.f_Pair_second = ec3 }))))))))
  | Core_dTerm.C_Term_TCase (dtb__144, dtb__145) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__144)) (fun (us : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkAlts ec1) sp) env) dtb__145)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_uAdd us) ua); B_dData_dPair.f_Pair_second = ec2 }))))))
  | Core_dTerm.C_Term_TIf (dtb__146, dtb__147, dtb__148) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__146)) (fun (uc : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkTerm ec1) sp) env) dtb__147)) (fun (ut : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkTerm ec2) sp) env) dtb__148)) (fun (ue : Core_dTerm.t_Rig B_dData_dList.t_List) (ec3 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_uAdd uc) ((v_uJoin ut) ue)); B_dData_dPair.f_Pair_second = ec3 }))))))))
  | Core_dTerm.C_Term_TInt (dtb__149) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TStr (dtb__150) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TFloat (dtb__151) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | Core_dTerm.C_Term_TBool (dtb__152) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dPair.f_Pair_second = ec }))
  | _ -> failwith "DT: impossible branch"
))
# 245 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkArgs = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (env : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((((v_checkArgsGo ec) sp) env) args) (v_uZeroOf (B_dData_dList.v_length env))))
# 248 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkArgsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (match dtb__153 with
  | { B_dData_dPair.f_Pair_first = dtb__155; B_dData_dPair.f_Pair_second = dtb__156 } -> (if (v_isRigZero dtb__156) then (((((v_checkArgsGo mc0) mc1) mc2) dtb__154) mc4) else ((Base_dCommon.v_step ((((v_checkTerm mc0) mc1) mc2) dtb__155)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> (((((v_checkArgsGo ec1) mc1) mc2) dtb__154) ((v_uAdd mc4) ((v_uScale dtb__156) ua))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc0 }))
  | _ -> failwith "DT: impossible branch"
))
# 258 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkAlts = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (env : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (alts : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (((((v_checkAltsGo ec) sp) env) alts) B_dData_dMaybe.C_Maybe_Nothing))
# 261 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkAltsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (mc4 : Core_dTerm.t_Rig B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (match dtb__157 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__159; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__160; Core_dTerm.f_CaseAlt_caseAltBody = dtb__161 } -> (let env2 = ((B_dData_dList.v_append (B_dData_dList.v_reverse (Core_dTerm.v_binderPairs dtb__160))) mc2) in (let k = (B_dData_dList.v_length dtb__160) in ((Base_dCommon.v_step ((((v_checkTerm mc0) mc1) env2) dtb__161)) (fun (u : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkAltBinders ec1) mc1) dtb__160) u)) (fun (outer : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> (((((v_checkAltsGo ec2) mc1) mc2) dtb__158) (B_dData_dMaybe.C_Maybe_Just ((match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__162) -> ((v_uJoin dtb__162) outer)
  | B_dData_dMaybe.C_Maybe_Nothing -> outer
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__163; B_dData_dPair.f_Pair_second = mc0 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_uZeroOf (B_dData_dList.v_length mc2)); B_dData_dPair.f_Pair_second = mc0 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkDefUsage = (fun (ec : Elab_dTypes.t_Ec) (msp : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (name : string) (body : Core_dTerm.t_Term) -> (let sp = (match msp with
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> dtb__164
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
) in (let ec0 = (v_resetUseSpans ec) in ((Base_dCommon.v_step ((((v_checkTerm ec0) sp) B_dData_dList.C_List_Nil) body)) (fun (_urest : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC (ec1)))))))

# 402 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_checkProgramUsageGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__165, dtb__166) -> (if ((v_isTypeLevelDef mc0) dtb__165) then ((v_checkProgramUsageGo mc0) dtb__166) else (if ((Elab_dMeta.v_isLinearType mc0) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtDefType dtb__165))) then (((Base_dDiagnostics_dTc.v_tcErr1 (v_defSpanOf dtb__165)) (Base_dDiagnostics_dTc.C_TcErr_LinearTopLevel ((Elab_dTypes.v_dtDefName dtb__165)))) (Elab_dTypes.v_dtDefName dtb__165)) else (match (Elab_dTypes.v_dtDefBody dtb__165) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkProgramUsageGo mc0) dtb__166)
  | B_dData_dMaybe.C_Maybe_Just (dtb__167) -> (let ec0 = (v_resetUseSpans mc0) in ((Base_dCommon.v_bind (((v_checkDefCapture ec0) dtb__165) dtb__167)) (fun (_u : int) -> ((Base_dCommon.v_bind ((((v_checkDefUsage ec0) (Elab_dTypes.v_dtDefSpan dtb__165)) (Elab_dTypes.v_dtDefName dtb__165)) dtb__167)) (fun (ec2 : Elab_dTypes.t_Ec) -> ((v_checkProgramUsageGo ec2) dtb__166))))))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc0))
  | _ -> failwith "DT: impossible branch"
))

# 399 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkProgramUsage = (fun (ec : Elab_dTypes.t_Ec) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((v_checkProgramUsageGo ec) defs))

# 485 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt0Mod = (fun (ec : Elab_dTypes.t_Ec) (f : (Base_dDiag.t_Diagnostic) -> Base_dDiag.t_Diagnostic) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) -> ((Elab_dTypes.v_ecAddWarning ec) ((((Base_dDiagnostics_dWarning.v_warnDiagAtMod f) sp) e) B_dData_dVec.C_Vec_Nil)))
