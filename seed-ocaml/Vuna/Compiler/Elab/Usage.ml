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
  | Core_dTerm.C_Value_VNat (dtb__24) -> false
  | Core_dTerm.C_Value_VStr (dtb__25) -> false
  | Core_dTerm.C_Value_VBool (dtb__26) -> false
  | Core_dTerm.C_Value_VIf (dtb__27, dtb__28, dtb__29) -> false
  | Core_dTerm.C_Value_VFloat (dtb__30) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 35 "Vuna/Compiler/Elab/Usage.vuna"
let v_isTypeForming = (fun (v : Core_dTerm.t_Value) -> ((v_isTypeFormingFuel 128) v))

# 64 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uZeroOf = (fun (n : int) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (Core_dTerm.C_Rig_Rig0, (v_uZeroOf (n - 1))))))

# 70 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uVarAtGo = (fun (n : int) (i : int) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((if (i = 0) then Core_dTerm.C_Rig_Rig1 else Core_dTerm.C_Rig_Rig0), ((v_uVarAtGo (n - 1)) (i - 1))))))

# 67 "Vuna/Compiler/Elab/Usage.vuna"
let v_uVarAt = (fun (depth : int) (i : int) -> (if (if (i < 0) then true else (i >= depth)) then (v_uZeroOf depth) else ((v_uVarAtGo depth) i)))

# 74 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uAdd = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (B_dData_dList.C_List__x58__x58_ (((Core_dTerm.v_rigAdd dtb__31) dtb__33), ((v_uAdd dtb__32) dtb__34)))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Elab/Usage.vuna"
let v_uScale = (fun (rig : Core_dTerm.t_Rig) (us : Core_dTerm.t_Rig B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (u : Core_dTerm.t_Rig) -> ((Core_dTerm.v_rigScale rig) u))) us))

# 82 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uJoin = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__35, dtb__36) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (B_dData_dList.C_List__x58__x58_ (((Core_dTerm.v_rigJoin dtb__35) dtb__37), ((v_uJoin dtb__36) dtb__38)))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_uDrop = (fun (n : int) (us : Core_dTerm.t_Rig B_dData_dList.t_List) -> (if (n <= 0) then us else (match us with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> ((v_uDrop (n - 1)) dtb__40)
  | _ -> failwith "DT: impossible branch"
)))

# 120 "Vuna/Compiler/Elab/Usage.vuna"
let v_resolvedBinderSpan = (fun (binderSp : Base_dSource.t_Span) (fallback : Base_dSource.t_Span) -> (if (Base_dSource.v_isSpanEmpty binderSp) then fallback else binderSp))

# 125 "Vuna/Compiler/Elab/Usage.vuna"
let v_binderEditSpan = (fun (name : string) (binderSp : Base_dSource.t_Span) -> (let width = ((Base_dSource.v_spanEndOffset binderSp) - (Base_dSource.v_spanStartOffset binderSp)) in (if (if (Base_dSource.v_isSpanEmpty binderSp) then true else (width <> (String.length name))) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (binderSp)))))

# 133 "Vuna/Compiler/Elab/Usage.vuna"
let v_hasEditSpan = (fun (mc0 : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vuna/Compiler/Elab/Usage.vuna"
let v_isRigZero = (fun (mc0 : Core_dTerm.t_Rig) -> (match mc0 with
  | Core_dTerm.C_Rig_Rig0 -> true
  | _ -> false
))

# 158 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_shadowedByRuntime = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> (match dtb__42 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__44; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__45 } -> (if (v_isRigZero dtb__45) then ((v_shadowedByRuntime mc0) dtb__43) else (if (dtb__44 = mc0) then true else ((v_shadowedByRuntime mc0) dtb__43)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Elab/Usage.vuna"
let v_capCheckFuelMax = 1000000

# 328 "Vuna/Compiler/Elab/Usage.vuna"
let v_capCheckFuelFor = (fun (t : Core_dTerm.t_Term) -> (let scaled = (1024 + (4 * (Core_dTerm.v_termSize t))) in (if (scaled > v_capCheckFuelMax) then v_capCheckFuelMax else scaled)))

# 387 "Vuna/Compiler/Elab/Usage.vuna"
let v_ctorFamilyLinear = (fun (ec : Elab_dTypes.t_Ec) (c : string) -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) c) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) (Elab_dTypes.v_dtCtorFamily dtb__46)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__47) -> (Elab_dTypes.v_dtDataLinear dtb__47)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 337 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_capCheckFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (t : Core_dTerm.t_Term) (allowed : bool) -> (if (fuel <= 0) then ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_CaptureFuel) else (match t with
  | Core_dTerm.C_Term_TVar (dtb__48, dtb__49, dtb__50) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TGlobal (dtb__51) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TInt (dtb__52) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TNat (dtb__53) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TStr (dtb__54) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TFloat (dtb__55) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TBool (dtb__56) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TMeta (dtb__57) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TType (dtb__58) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TPi (dtb__59, dtb__60, dtb__61, dtb__62, dtb__63) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TLam (dtb__64, dtb__65, dtb__66, dtb__67, dtb__68) -> (match (Core_dTerm.v_lamMarkOf dtb__66) with
  | Core_dTerm.C_LamMark_LamLinearClosure -> (if allowed then (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__68) false) else (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_LinearCaptureEscapes (dtb__64))) dtb__64))
  | Core_dTerm.C_LamMark_LamPlain -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__68) false)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TApp (dtb__69, dtb__70, dtb__71) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__69) true)) (fun (_u : int) -> (if (v_isRigZero dtb__71) then (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__70) false) else (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__70) (Core_dTerm.v_rigIsLinear dtb__71)))))
  | Core_dTerm.C_Term_TCon (dtb__72, dtb__73) -> (((((v_capArgsFuel fuel) ec) sp) dtb__72) dtb__73)
  | Core_dTerm.C_Term_TMk (dtb__74, dtb__75) -> (((((v_capArgsFuel fuel) ec) sp) dtb__74) dtb__75)
  | Core_dTerm.C_Term_TRecord (dtb__76, dtb__77) -> (((((v_capArgsFuel fuel) ec) sp) dtb__76) dtb__77)
  | Core_dTerm.C_Term_TIf (dtb__78, dtb__79, dtb__80) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__78) true)) (fun (_u : int) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__79) allowed)) (fun (_u : int) -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__80) allowed)))))
  | Core_dTerm.C_Term_TProj (dtb__81, dtb__82, dtb__83, dtb__84, dtb__85) -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__81) true)
  | Core_dTerm.C_Term_TRecUpd (dtb__86, dtb__87, dtb__88, dtb__89, dtb__90) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__86) true)) (fun (_u : int) -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__90) allowed)))
  | Core_dTerm.C_Term_TCase (dtb__91, dtb__92) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__91) true)) (fun (_u : int) -> (((((v_capAltsFuel fuel) ec) sp) allowed) dtb__92)))
  | _ -> failwith "DT: impossible branch"
)))
# 367 "Vuna/Compiler/Elab/Usage.vuna"
and v_capArgsFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_capArgsGo fuel) ec) sp) ((v_ctorFamilyLinear ec) c)) args))
# 370 "Vuna/Compiler/Elab/Usage.vuna"
and v_capArgsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Base_dSource.t_Span) (mc3 : bool) (mc4 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (match dtb__93 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__95; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__96 } -> (let allowed = (if mc3 then (Core_dTerm.v_rigIsLinear dtb__96) else false) in ((Base_dCommon.v_bind (((((v_capCheckFuel (mc0 - 1)) mc1) mc2) dtb__95) allowed)) (fun (_u : int) -> (((((v_capArgsGo (mc0 - 1)) mc1) mc2) mc3) dtb__94))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 379 "Vuna/Compiler/Elab/Usage.vuna"
and v_capAltsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Base_dSource.t_Span) (mc3 : bool) (mc4 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (match dtb__97 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__99; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__100; Core_dTerm.f_CaseAlt_caseAltBody = dtb__101 } -> ((Base_dCommon.v_bind (((((v_capCheckFuel (mc0 - 1)) mc1) mc2) dtb__101) mc3)) (fun (_u : int) -> (((((v_capAltsFuel (mc0 - 1)) mc1) mc2) mc3) dtb__98)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 322 "Vuna/Compiler/Elab/Usage.vuna"
let v_capCheck = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (t : Core_dTerm.t_Term) (allowed : bool) -> (((((v_capCheckFuel (v_capCheckFuelFor t)) ec) sp) t) allowed))

# 425 "Vuna/Compiler/Elab/Usage.vuna"
let v_defSpanOf = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__102) -> dtb__102
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 397 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkDefCapture = (fun (ec : Elab_dTypes.t_Ec) (d : Elab_dTypes.t_DtDef) (body : Core_dTerm.t_Term) -> ((((v_capCheck ec) (v_defSpanOf d)) body) false))

# 437 "Vuna/Compiler/Elab/Usage.vuna"
let v_renameSuggestion = (fun (mc0 : string) (mc1 : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (mc2 : Base_dDiag.t_Diagnostic) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = (String.concat "" ["rename unused binder `"; mc0; "` to `_"; mc0; "`"]); Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ({ Base_dDiag.f_DiagEdit_editSpan = dtb__103; Base_dDiag.f_DiagEdit_editNewText = ("_" ^ mc0) }, B_dData_dList.C_List_Nil)) }) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 449 "Vuna/Compiler/Elab/Usage.vuna"
let v_resetUseSpans = (fun (ec : Elab_dTypes.t_Ec) -> ((Elab_dTypes.v_ecPutUseSpans ec) B_dData_dList.C_List_Nil))

# 453 "Vuna/Compiler/Elab/Usage.vuna"
let v_recordUseSpan = (fun (ec : Elab_dTypes.t_Ec) (name : string) (sp : Base_dSource.t_Span) -> ((Elab_dTypes.v_ecPutUseSpans ec) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = sp }, (Elab_dTypes.v_ecUseSpans ec)))))

# 457 "Vuna/Compiler/Elab/Usage.vuna"
let v_usesOf = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (B_dData_dList.v_reverse ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) ((B_dData_dList.v_filter (fun (p : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_firstOf (Obj.magic p)) = name))) (Elab_dTypes.v_ecUseSpans ec)))))

# 465 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_withUseSpans = (fun (mc0 : Base_dSource.t_Span B_dData_dList.t_List) (mc1 : Base_dDiag.t_Diagnostic) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> ((v_withUseSpans dtb__105) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldSpan ("use", dtb__104))) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 461 "Vuna/Compiler/Elab/Usage.vuna"
let v_withUseFields = (fun (ec : Elab_dTypes.t_Ec) (name : string) (d : Base_dDiag.t_Diagnostic) -> ((v_withUseSpans ((v_usesOf ec) name)) d))

# 98 "Vuna/Compiler/Elab/Usage.vuna"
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

# 475 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) (args : string B_dData_dVec.t_Vec) -> ((Elab_dTypes.v_ecAddWarning ec) (((Base_dDiagnostics_dWarning.v_warnDiagAt sp) e) args)))

# 479 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt0 = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) -> ((((v_warnAt ec) sp) e) B_dData_dVec.C_Vec_Nil))

# 483 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt1 = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) (a0 : string) -> ((((v_warnAt ec) sp) e) (B_dData_dVec.C_Vec__x58__x58_ (a0, B_dData_dVec.C_Vec_Nil))))

# 487 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt1Mod = (fun (ec : Elab_dTypes.t_Ec) (f : (Base_dDiag.t_Diagnostic) -> Base_dDiag.t_Diagnostic) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) (a0 : string) -> ((Elab_dTypes.v_ecAddWarning ec) ((((Base_dDiagnostics_dWarning.v_warnDiagAtMod f) sp) e) (B_dData_dVec.C_Vec__x58__x58_ (a0, B_dData_dVec.C_Vec_Nil)))))

# 433 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnUnusedBinder = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (mEdit : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (name : string) -> (((((v_warnAt1Mod ec) ((v_renameSuggestion name) mEdit)) sp) (Base_dDiagnostics_dWarning.C_WarnErr_UnusedBinder (name))) name))

# 139 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkLamBinder = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : Core_dTerm.t_Rig) (mc5 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (let ec1 = (if (if (if (v_isRigZero dtb__106) then (B_dData_dBool.v_not (v_isInternalBinderName mc3)) else false) then (v_hasEditSpan mc2) else false) then (match mc4 with
  | Core_dTerm.C_Rig_RigOmega -> ((((v_warnUnusedBinder mc0) mc1) mc2) mc3)
  | _ -> mc0
) else mc0) in ((Base_dCommon.v_bind (((((v_checkBinderRig ec1) mc1) mc3) mc4) dtb__106)) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__107; B_dData_dTuple.f_Tuple2_t2_u1 = ec1 })))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "usage vector lost lambda binder")
  | _ -> failwith "DT: impossible branch"
))

# 168 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_checkAltBindersGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : Core_dTerm.t_Binder B_dData_dList.t_List) (mc3 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (let name = (Core_dTerm.v_binderNameOf dtb__108) in (let rig = (Core_dTerm.v_binderRigOf dtb__108) in (let bsp = ((v_resolvedBinderSpan (Core_dTerm.v_binderSpanOf dtb__108)) mc1) in (let mEdit = ((v_binderEditSpan name) (Core_dTerm.v_binderSpanOf dtb__108)) in (let restRuntime = (Core_dTerm.v_binderPairs dtb__109) in (match mc3 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "usage vector lost case binder")
  | B_dData_dList.C_List__x58__x58_ (dtb__110, dtb__111) -> (let ec1 = (if (if (B_dData_dBool.v_not (v_isInternalBinderName name)) then ((v_shadowedByRuntime name) restRuntime) else false) then ((((v_warnAt1 mc0) bsp) (Base_dDiagnostics_dWarning.C_WarnErr_ShadowedBinder (name))) name) else mc0) in (let ec2 = (if (if (if (v_isRigZero dtb__110) then (B_dData_dBool.v_not (v_isInternalBinderName name)) else false) then (v_hasEditSpan mEdit) else false) then (match rig with
  | Core_dTerm.C_Rig_RigOmega -> ((((v_warnUnusedBinder ec1) bsp) mEdit) name)
  | _ -> ec1
) else ec1) in ((Base_dCommon.v_bind (((((v_checkBinderRig ec2) bsp) name) rig) dtb__110)) (fun (_u : int) -> ((((v_checkAltBindersGo ec2) mc1) dtb__109) dtb__111)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc3; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 165 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkAltBinders = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (binders : Core_dTerm.t_Binder B_dData_dList.t_List) (us : Core_dTerm.t_Rig B_dData_dList.t_List) -> ((((v_checkAltBindersGo ec) sp) (B_dData_dList.v_reverse binders)) us))

# 200 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_checkTerm = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (env : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (match t with
  | Core_dTerm.C_Term_TVar (dtb__112, dtb__113, dtb__114) -> (let ec2 = (if ((dtb__114).Base_dSource.f_Span_spanStartLine = 0) then ec else (((v_recordUseSpan ec) dtb__112) dtb__114)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_uVarAt (B_dData_dList.v_length env)) dtb__113); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 })))
  | Core_dTerm.C_Term_TMeta (dtb__115) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TGlobal (dtb__116) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TType (dtb__117) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TPi (dtb__118, dtb__119, dtb__120, dtb__121, dtb__122) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TLam (dtb__123, dtb__124, dtb__125, dtb__126, dtb__127) -> (let bsp = ((v_resolvedBinderSpan dtb__126) sp) in (let mEdit = ((v_binderEditSpan dtb__123) dtb__126) in (let ecW = (if (if (B_dData_dBool.v_not (v_isInternalBinderName dtb__123)) then ((v_shadowedByRuntime dtb__123) env) else false) then ((((v_warnAt1 ec) bsp) (Base_dDiagnostics_dWarning.C_WarnErr_ShadowedBinder (dtb__123))) dtb__123) else ec) in (let env2 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__123; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__124 }, env)) in ((Base_dCommon.v_step ((((v_checkTerm ecW) sp) env2) dtb__127)) (fun (u : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((((v_checkLamBinder ec2) bsp) mEdit) dtb__123) dtb__124) u)) (fun (rest : Core_dTerm.t_Rig B_dData_dList.t_List) (ec3 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = rest; B_dData_dTuple.f_Tuple2_t2_u1 = ec3 }))))))))))
  | Core_dTerm.C_Term_TApp (dtb__128, dtb__129, dtb__130) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__128)) (fun (uf : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> (if (v_isRigZero dtb__130) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = uf; B_dData_dTuple.f_Tuple2_t2_u1 = ec1 })) else ((Base_dCommon.v_step ((((v_checkTerm ec1) sp) env) dtb__129)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_uAdd uf) ((v_uScale dtb__130) ua)); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 })))))))
  | Core_dTerm.C_Term_TCon (dtb__131, dtb__132) -> ((((v_checkArgs ec) sp) env) dtb__132)
  | Core_dTerm.C_Term_TMk (dtb__133, dtb__134) -> ((((v_checkArgs ec) sp) env) dtb__134)
  | Core_dTerm.C_Term_TRecord (dtb__135, dtb__136) -> ((((v_checkArgs ec) sp) env) dtb__136)
  | Core_dTerm.C_Term_TProj (dtb__137, dtb__138, dtb__139, dtb__140, dtb__141) -> ((((v_checkTerm ec) sp) env) dtb__137)
  | Core_dTerm.C_Term_TRecUpd (dtb__142, dtb__143, dtb__144, dtb__145, dtb__146) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__142)) (fun (ub : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkTerm ec1) sp) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__144)) env)) dtb__146)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkAltBinders ec2) sp) (Core_dTerm.v_bindersOfPairs dtb__144)) ua)) (fun (outer : Core_dTerm.t_Rig B_dData_dList.t_List) (ec3 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_uAdd ub) outer); B_dData_dTuple.f_Tuple2_t2_u1 = ec3 }))))))))
  | Core_dTerm.C_Term_TCase (dtb__147, dtb__148) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__147)) (fun (us : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkAlts ec1) sp) env) dtb__148)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_uAdd us) ua); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))))
  | Core_dTerm.C_Term_TIf (dtb__149, dtb__150, dtb__151) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__149)) (fun (uc : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkTerm ec1) sp) env) dtb__150)) (fun (ut : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkTerm ec2) sp) env) dtb__151)) (fun (ue : Core_dTerm.t_Rig B_dData_dList.t_List) (ec3 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_uAdd uc) ((v_uJoin ut) ue)); B_dData_dTuple.f_Tuple2_t2_u1 = ec3 }))))))))
  | Core_dTerm.C_Term_TInt (dtb__152) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TNat (dtb__153) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TStr (dtb__154) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TFloat (dtb__155) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TBool (dtb__156) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | _ -> failwith "DT: impossible branch"
))
# 251 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkArgs = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (env : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_checkArgsGo ec) sp) env) args) (v_uZeroOf (B_dData_dList.v_length env))))
# 254 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkArgsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (match dtb__157 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__159; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__160 } -> (if (v_isRigZero dtb__160) then (((((v_checkArgsGo mc0) mc1) mc2) dtb__158) mc4) else ((Base_dCommon.v_step ((((v_checkTerm mc0) mc1) mc2) dtb__159)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> (((((v_checkArgsGo ec1) mc1) mc2) dtb__158) ((v_uAdd mc4) ((v_uScale dtb__160) ua))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))
# 264 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkAlts = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (env : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (alts : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (((((v_checkAltsGo ec) sp) env) alts) B_dData_dMaybe.C_Maybe_Nothing))
# 267 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkAltsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (mc4 : Core_dTerm.t_Rig B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (match dtb__161 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__163; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__164; Core_dTerm.f_CaseAlt_caseAltBody = dtb__165 } -> (let env2 = ((B_dData_dList.v_append (B_dData_dList.v_reverse (Core_dTerm.v_binderPairs dtb__164))) mc2) in (let _uk = (B_dData_dList.v_length dtb__164) in ((Base_dCommon.v_step ((((v_checkTerm mc0) mc1) env2) dtb__165)) (fun (u : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkAltBinders ec1) mc1) dtb__164) u)) (fun (outer : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> (((((v_checkAltsGo ec2) mc1) mc2) dtb__162) (B_dData_dMaybe.C_Maybe_Just ((match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> ((v_uJoin dtb__166) outer)
  | B_dData_dMaybe.C_Maybe_Nothing -> outer
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__167) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__167; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length mc2)); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkDefUsage = (fun (ec : Elab_dTypes.t_Ec) (msp : Base_dSource.t_Span B_dData_dMaybe.t_Maybe) (_uname : string) (body : Core_dTerm.t_Term) -> (let sp = (match msp with
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> dtb__168
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
) in (let ec0 = (v_resetUseSpans ec) in ((Base_dCommon.v_step ((((v_checkTerm ec0) sp) B_dData_dList.C_List_Nil) body)) (fun (_urest : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC (ec1)))))))

# 405 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_checkProgramUsageGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (let ty = ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtDefType dtb__169)) in (if (v_isTypeForming ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl mc0)) (Elab_dTypes.v_ecSolsP mc0)) Core_dTerm.v_defaultFuel) ty)) then ((v_checkProgramUsageGo mc0) dtb__170) else (if ((Elab_dMeta.v_isLinearType mc0) ty) then (((Base_dDiagnostics_dTc.v_tcErr1 (v_defSpanOf dtb__169)) (Base_dDiagnostics_dTc.C_TcErr_LinearTopLevel ((Elab_dTypes.v_dtDefName dtb__169)))) (Elab_dTypes.v_dtDefName dtb__169)) else (match (Elab_dTypes.v_dtDefBody dtb__169) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkProgramUsageGo mc0) dtb__170)
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> (let ec0 = (v_resetUseSpans mc0) in ((Base_dCommon.v_bind (((v_checkDefCapture ec0) dtb__169) dtb__171)) (fun (_u : int) -> ((Base_dCommon.v_bind ((((v_checkDefUsage ec0) (Elab_dTypes.v_dtDefSpan dtb__169)) (Elab_dTypes.v_dtDefName dtb__169)) dtb__171)) (fun (ec2 : Elab_dTypes.t_Ec) -> ((v_checkProgramUsageGo ec2) dtb__170))))))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc0))
  | _ -> failwith "DT: impossible branch"
))

# 402 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkProgramUsage = (fun (ec : Elab_dTypes.t_Ec) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((v_checkProgramUsageGo ec) defs))

# 491 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt0Mod = (fun (ec : Elab_dTypes.t_Ec) (f : (Base_dDiag.t_Diagnostic) -> Base_dDiag.t_Diagnostic) (sp : Base_dSource.t_Span) (e : Base_dDiagnostics_dWarning.t_WarnErr) -> ((Elab_dTypes.v_ecAddWarning ec) ((((Base_dDiagnostics_dWarning.v_warnDiagAtMod f) sp) e) B_dData_dVec.C_Vec_Nil)))
