open Vuna_runtime
# 30 "Vuna/Compiler/Elab/Usage.vuna"
let v_isInternalBinderName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith "_") name) then true else (Frontend_dReserved.v_isInternalSyntaxName name)))

# 37 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uZeroOf = (fun (n : int) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (Core_dTerm.C_Rig_Rig0, (v_uZeroOf (n - 1))))))

# 43 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uVarAtGo = (fun (n : int) (i : int) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((if (i = 0) then Core_dTerm.C_Rig_Rig1 else Core_dTerm.C_Rig_Rig0), ((v_uVarAtGo (n - 1)) (i - 1))))))

# 40 "Vuna/Compiler/Elab/Usage.vuna"
let v_uVarAt = (fun (depth : int) (i : int) -> (if (if (i < 0) then true else (i >= depth)) then (v_uZeroOf depth) else ((v_uVarAtGo depth) i)))

# 47 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uAdd = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (B_dData_dList.C_List__x58__x58_ (((Core_dTerm.v_rigAdd dtb__0) dtb__2), ((v_uAdd dtb__1) dtb__3)))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Elab/Usage.vuna"
let v_uScale = (fun (rig : Core_dTerm.t_Rig) (us : Core_dTerm.t_Rig B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (u : Core_dTerm.t_Rig) -> ((Core_dTerm.v_rigScale rig) u))) us))

# 55 "Vuna/Compiler/Elab/Usage.vuna"
let[@tail_mod_cons] rec v_uJoin = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (B_dData_dList.C_List__x58__x58_ (((Core_dTerm.v_rigJoin dtb__4) dtb__6), ((v_uJoin dtb__5) dtb__7)))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_uDrop = (fun (n : int) (us : Core_dTerm.t_Rig B_dData_dList.t_List) -> (if (n <= 0) then us else (match us with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> ((v_uDrop (n - 1)) dtb__9)
  | _ -> failwith "DT: impossible branch"
)))

# 93 "Vuna/Compiler/Elab/Usage.vuna"
let v_resolvedBinderSpan = (fun (binderSp : Base_dLoc.t_Span) (fallback : Base_dLoc.t_Span) -> (if (Base_dLoc.v_isSpanEmpty binderSp) then fallback else binderSp))

# 98 "Vuna/Compiler/Elab/Usage.vuna"
let v_binderEditSpan = (fun (name : string) (binderSp : Base_dLoc.t_Span) -> (let width = ((Base_dLoc.v_spanEndOffset binderSp) - (Base_dLoc.v_spanStartOffset binderSp)) in (if (if (Base_dLoc.v_isSpanEmpty binderSp) then true else (width <> (String.length name))) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (binderSp)))))

# 106 "Vuna/Compiler/Elab/Usage.vuna"
let v_hasEditSpan = (fun (mc0 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vuna/Compiler/Elab/Usage.vuna"
let v_isRigZero = (fun (mc0 : Core_dTerm.t_Rig) -> (match mc0 with
  | Core_dTerm.C_Rig_Rig0 -> true
  | _ -> false
))

# 131 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_shadowedByRuntime = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (match dtb__11 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__13; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__14 } -> (if (v_isRigZero dtb__14) then ((v_shadowedByRuntime mc0) dtb__12) else (if (dtb__13 = mc0) then true else ((v_shadowedByRuntime mc0) dtb__12)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Elab/Usage.vuna"
let v_capCheckFuelMax = 1000000

# 301 "Vuna/Compiler/Elab/Usage.vuna"
let v_capCheckFuelFor = (fun (t : Core_dTerm.t_Term) -> (let scaled = (1024 + (4 * (Core_dTerm.v_termSize t))) in (if (scaled > v_capCheckFuelMax) then v_capCheckFuelMax else scaled)))

# 360 "Vuna/Compiler/Elab/Usage.vuna"
let v_ctorFamilyLinear = (fun (ec : Elab_dTypes.t_Ec) (c : string) -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) c) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) (Elab_dTypes.v_dtCtorFamily dtb__15)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> (Elab_dTypes.v_dtDataLinear dtb__16)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 310 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_capCheckFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (t : Core_dTerm.t_Term) (allowed : bool) -> (if (fuel <= 0) then ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_CaptureFuel) else (match t with
  | Core_dTerm.C_Term_TVar (dtb__17, dtb__18, dtb__19) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TGlobal (dtb__20) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TInt (dtb__21) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TNat (dtb__22) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TStr (dtb__23) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TFloat (dtb__24) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TBool (dtb__25) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TMeta (dtb__26) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TType (dtb__27) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TPi (dtb__28, dtb__29, dtb__30, dtb__31, dtb__32) -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Term_TLam (dtb__33, dtb__34, dtb__35, dtb__36, dtb__37) -> (match (Core_dTerm.v_lamMarkOf dtb__35) with
  | Core_dTerm.C_LamMark_LamLinearClosure -> (if allowed then (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__37) false) else (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_LinearCaptureEscapes (dtb__33))) dtb__33))
  | Core_dTerm.C_LamMark_LamPlain -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__37) false)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TApp (dtb__38, dtb__39, dtb__40, dtb__41) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__38) true)) (fun (_u : int) -> (if (v_isRigZero dtb__40) then (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__39) false) else (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__39) (Core_dTerm.v_rigIsLinear dtb__40)))))
  | Core_dTerm.C_Term_TCon (dtb__42, dtb__43) -> (((((v_capArgsFuel fuel) ec) sp) dtb__42) dtb__43)
  | Core_dTerm.C_Term_TMk (dtb__44, dtb__45) -> (((((v_capArgsFuel fuel) ec) sp) dtb__44) dtb__45)
  | Core_dTerm.C_Term_TRecord (dtb__46, dtb__47) -> (((((v_capArgsFuel fuel) ec) sp) dtb__46) dtb__47)
  | Core_dTerm.C_Term_TIf (dtb__48, dtb__49, dtb__50) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__48) true)) (fun (_u : int) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__49) allowed)) (fun (_u : int) -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__50) allowed)))))
  | Core_dTerm.C_Term_TProj (dtb__51, dtb__52, dtb__53, dtb__54, dtb__55) -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__51) true)
  | Core_dTerm.C_Term_TRecUpd (dtb__56, dtb__57, dtb__58, dtb__59, dtb__60) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__56) true)) (fun (_u : int) -> (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__60) allowed)))
  | Core_dTerm.C_Term_TCase (dtb__61, dtb__62) -> ((Base_dCommon.v_bind (((((v_capCheckFuel (fuel - 1)) ec) sp) dtb__61) true)) (fun (_u : int) -> (((((v_capAltsFuel fuel) ec) sp) allowed) dtb__62)))
  | _ -> failwith "DT: impossible branch"
)))
# 340 "Vuna/Compiler/Elab/Usage.vuna"
and v_capArgsFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_capArgsGo fuel) ec) sp) ((v_ctorFamilyLinear ec) c)) args))
# 343 "Vuna/Compiler/Elab/Usage.vuna"
and v_capArgsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Base_dLoc.t_Span) (mc3 : bool) (mc4 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__63, dtb__64) -> (match dtb__63 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 } -> (let allowed = (if mc3 then (Core_dTerm.v_rigIsLinear dtb__66) else false) in ((Base_dCommon.v_bind (((((v_capCheckFuel (mc0 - 1)) mc1) mc2) dtb__65) allowed)) (fun (_u : int) -> (((((v_capArgsGo (mc0 - 1)) mc1) mc2) mc3) dtb__64))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 352 "Vuna/Compiler/Elab/Usage.vuna"
and v_capAltsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Base_dLoc.t_Span) (mc3 : bool) (mc4 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (match dtb__67 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__69; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__70; Core_dTerm.f_CaseAlt_caseAltBody = dtb__71 } -> ((Base_dCommon.v_bind (((((v_capCheckFuel (mc0 - 1)) mc1) mc2) dtb__71) mc3)) (fun (_u : int) -> (((((v_capAltsFuel (mc0 - 1)) mc1) mc2) mc3) dtb__68)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 295 "Vuna/Compiler/Elab/Usage.vuna"
let v_capCheck = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (t : Core_dTerm.t_Term) (allowed : bool) -> (((((v_capCheckFuel (v_capCheckFuelFor t)) ec) sp) t) allowed))

# 401 "Vuna/Compiler/Elab/Usage.vuna"
let v_defSpanOf = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> dtb__72
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkDefCapture = (fun (ec : Elab_dTypes.t_Ec) (d : Elab_dTypes.t_DtDef) (body : Core_dTerm.t_Term) -> ((((v_capCheck ec) (v_defSpanOf d)) body) false))

# 413 "Vuna/Compiler/Elab/Usage.vuna"
let v_renameSuggestion = (fun (mc0 : string) (mc1 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (mc2 : Base_dDiagnostic.t_Diagnostic) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> ((Base_dDiagnostic.v_withSuggestion { Base_dDiagnostic.f_Suggestion_suggestionTitle = (String.concat "" ["rename unused binder `"; mc0; "` to `_"; mc0; "`"]); Base_dDiagnostic.f_Suggestion_suggestionApplicability = Base_dDiagnostic.C_Applicability_MachineApplicable; Base_dDiagnostic.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ({ Base_dDiagnostic.f_DiagEdit_editSpan = dtb__73; Base_dDiagnostic.f_DiagEdit_editNewText = ("_" ^ mc0) }, B_dData_dList.C_List_Nil)) }) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 425 "Vuna/Compiler/Elab/Usage.vuna"
let v_resetUseSpans = (fun (ec : Elab_dTypes.t_Ec) -> ((Elab_dTypes.v_ecPutUseSpans ec) B_dData_dList.C_List_Nil))

# 429 "Vuna/Compiler/Elab/Usage.vuna"
let v_recordUseSpan = (fun (ec : Elab_dTypes.t_Ec) (name : string) (sp : Base_dLoc.t_Span) -> ((Elab_dTypes.v_ecPutUseSpans ec) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = sp }, (Elab_dTypes.v_ecUseSpans ec)))))

# 433 "Vuna/Compiler/Elab/Usage.vuna"
let v_usesOf = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (B_dData_dList.v_reverse ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) ((B_dData_dList.v_filter (fun (p : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_firstOf (Obj.magic p)) = name))) (Elab_dTypes.v_ecUseSpans ec)))))

# 441 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_withUseSpans = (fun (mc0 : Base_dLoc.t_Span B_dData_dList.t_List) (mc1 : Base_dDiagnostic.t_Diagnostic) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> ((v_withUseSpans dtb__75) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldSpan ("use", dtb__74))) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vuna/Compiler/Elab/Usage.vuna"
let v_withUseFields = (fun (ec : Elab_dTypes.t_Ec) (name : string) (d : Base_dDiagnostic.t_Diagnostic) -> ((v_withUseSpans ((v_usesOf ec) name)) d))

# 71 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkBinderRig = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span) (mc2 : string) (mc3 : Core_dTerm.t_Rig) (mc4 : Core_dTerm.t_Rig) -> (match mc3 with
  | Core_dTerm.C_Rig_RigOmega -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Rig_Rig1 -> (match mc4 with
  | Core_dTerm.C_Rig_Rig0 -> ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> (((v_withUseFields mc0) mc2) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldQuantity (mc2, 1, 0))) d)))) (((Base_dErrorCatalog_dElab.v_tcErr1 mc1) (Base_dErrorCatalog_dElab.C_TcError_LinearUnused (mc2))) mc2))
  | Core_dTerm.C_Rig_Rig1 -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core_dTerm.C_Rig_RigOmega -> ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> (((v_withUseFields mc0) mc2) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldQuantity (mc2, 1, 2))) d)))) (((Base_dErrorCatalog_dElab.v_tcErr1 mc1) (Base_dErrorCatalog_dElab.C_TcError_LinearOverused (mc2))) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Rig_Rig0 -> (if (v_isRigZero mc4) then (Base_dDiagnostic.C_Check_OkC (0)) else ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> (((v_withUseFields mc0) mc2) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldQuantity (mc2, 0, 1))) d)))) (((Base_dErrorCatalog_dElab.v_tcErr1 mc1) (Base_dErrorCatalog_dElab.C_TcError_ErasedBinderUsed (mc2))) mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 451 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (e : Base_dErrorCatalog_dUsage.t_WarnError) (args : string B_dData_dVec.t_Vec) -> ((Elab_dTypes.v_ecAddWarning ec) (((Base_dErrorCatalog_dUsage.v_warnDiagAt sp) e) args)))

# 455 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt0 = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (e : Base_dErrorCatalog_dUsage.t_WarnError) -> ((((v_warnAt ec) sp) e) [||]))

# 459 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt1 = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (e : Base_dErrorCatalog_dUsage.t_WarnError) (a0 : string) -> ((((v_warnAt ec) sp) e) (((dtp_arrayInsertAt [||]) 0) a0)))

# 463 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt1Mod = (fun (ec : Elab_dTypes.t_Ec) (f : (Base_dDiagnostic.t_Diagnostic) -> Base_dDiagnostic.t_Diagnostic) (sp : Base_dLoc.t_Span) (e : Base_dErrorCatalog_dUsage.t_WarnError) (a0 : string) -> ((Elab_dTypes.v_ecAddWarning ec) ((((Base_dErrorCatalog_dUsage.v_warnDiagAtMod f) sp) e) (((dtp_arrayInsertAt [||]) 0) a0))))

# 409 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnUnusedBinder = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (mEdit : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (name : string) -> (((((v_warnAt1Mod ec) ((v_renameSuggestion name) mEdit)) sp) (Base_dErrorCatalog_dUsage.C_WarnError_UnusedBinder (name))) name))

# 112 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkLamBinder = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span) (mc2 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : Core_dTerm.t_Rig) (mc5 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (let ec1 = (if (if (if (v_isRigZero dtb__76) then (B_dData_dBool.v_not (v_isInternalBinderName mc3)) else false) then (v_hasEditSpan mc2) else false) then (match mc4 with
  | Core_dTerm.C_Rig_RigOmega -> ((((v_warnUnusedBinder mc0) mc1) mc2) mc3)
  | _ -> mc0
) else mc0) in ((Base_dCommon.v_bind (((((v_checkBinderRig ec1) mc1) mc3) mc4) dtb__76)) (fun (_u : int) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__77; B_dData_dTuple.f_Tuple2_t2_u1 = ec1 })))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.v_icInternal "usage vector lost lambda binder")
  | _ -> failwith "DT: impossible branch"
))

# 141 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_checkAltBindersGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span) (mc2 : Core_dTerm.t_Binder B_dData_dList.t_List) (mc3 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (let name = (Core_dTerm.v_binderNameOf dtb__78) in (let rig = (Core_dTerm.v_binderRigOf dtb__78) in (let bsp = ((v_resolvedBinderSpan (Core_dTerm.v_binderSpanOf dtb__78)) mc1) in (let mEdit = ((v_binderEditSpan name) (Core_dTerm.v_binderSpanOf dtb__78)) in (let restRuntime = (Core_dTerm.v_binderPairs dtb__79) in (match mc3 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.v_icInternal "usage vector lost case binder")
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (let ec1 = (if (if (B_dData_dBool.v_not (v_isInternalBinderName name)) then ((v_shadowedByRuntime name) restRuntime) else false) then ((((v_warnAt1 mc0) bsp) (Base_dErrorCatalog_dUsage.C_WarnError_ShadowedBinder (name))) name) else mc0) in (let ec2 = (if (if (if (v_isRigZero dtb__80) then (B_dData_dBool.v_not (v_isInternalBinderName name)) else false) then (v_hasEditSpan mEdit) else false) then (match rig with
  | Core_dTerm.C_Rig_RigOmega -> ((((v_warnUnusedBinder ec1) bsp) mEdit) name)
  | _ -> ec1
) else ec1) in ((Base_dCommon.v_bind (((((v_checkBinderRig ec2) bsp) name) rig) dtb__80)) (fun (_u : int) -> ((((v_checkAltBindersGo ec2) mc1) dtb__79) dtb__81)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc3; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkAltBinders = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (binders : Core_dTerm.t_Binder B_dData_dList.t_List) (us : Core_dTerm.t_Rig B_dData_dList.t_List) -> ((((v_checkAltBindersGo ec) sp) (B_dData_dList.v_reverse binders)) us))

# 173 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_checkTerm = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (env : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (match t with
  | Core_dTerm.C_Term_TVar (dtb__82, dtb__83, dtb__84) -> (let ec2 = (if ((dtb__84).Base_dLoc.f_Span_spanStartLine = 0) then ec else (((v_recordUseSpan ec) dtb__82) dtb__84)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_uVarAt (B_dData_dList.v_length env)) dtb__83); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 })))
  | Core_dTerm.C_Term_TMeta (dtb__85) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TGlobal (dtb__86) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TType (dtb__87) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TPi (dtb__88, dtb__89, dtb__90, dtb__91, dtb__92) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TLam (dtb__93, dtb__94, dtb__95, dtb__96, dtb__97) -> (let bsp = ((v_resolvedBinderSpan dtb__96) sp) in (let mEdit = ((v_binderEditSpan dtb__93) dtb__96) in (let ecW = (if (if (B_dData_dBool.v_not (v_isInternalBinderName dtb__93)) then ((v_shadowedByRuntime dtb__93) env) else false) then ((((v_warnAt1 ec) bsp) (Base_dErrorCatalog_dUsage.C_WarnError_ShadowedBinder (dtb__93))) dtb__93) else ec) in (let env2 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__93; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 }, env)) in ((Base_dCommon.v_step ((((v_checkTerm ecW) sp) env2) dtb__97)) (fun (u : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((((v_checkLamBinder ec2) bsp) mEdit) dtb__93) dtb__94) u)) (fun (rest : Core_dTerm.t_Rig B_dData_dList.t_List) (ec3 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = rest; B_dData_dTuple.f_Tuple2_t2_u1 = ec3 }))))))))))
  | Core_dTerm.C_Term_TApp (dtb__98, dtb__99, dtb__100, dtb__101) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__98)) (fun (uf : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> (if (v_isRigZero dtb__100) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = uf; B_dData_dTuple.f_Tuple2_t2_u1 = ec1 })) else ((Base_dCommon.v_step ((((v_checkTerm ec1) sp) env) dtb__99)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_uAdd uf) ((v_uScale dtb__100) ua)); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 })))))))
  | Core_dTerm.C_Term_TCon (dtb__102, dtb__103) -> ((((v_checkArgs ec) sp) env) dtb__103)
  | Core_dTerm.C_Term_TMk (dtb__104, dtb__105) -> ((((v_checkArgs ec) sp) env) dtb__105)
  | Core_dTerm.C_Term_TRecord (dtb__106, dtb__107) -> ((((v_checkArgs ec) sp) env) dtb__107)
  | Core_dTerm.C_Term_TProj (dtb__108, dtb__109, dtb__110, dtb__111, dtb__112) -> ((((v_checkTerm ec) sp) env) dtb__108)
  | Core_dTerm.C_Term_TRecUpd (dtb__113, dtb__114, dtb__115, dtb__116, dtb__117) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__113)) (fun (ub : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkTerm ec1) sp) ((B_dData_dList.v_append (B_dData_dList.v_reverse dtb__115)) env)) dtb__117)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkAltBinders ec2) sp) (Core_dTerm.v_bindersOfPairs dtb__115)) ua)) (fun (outer : Core_dTerm.t_Rig B_dData_dList.t_List) (ec3 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_uAdd ub) outer); B_dData_dTuple.f_Tuple2_t2_u1 = ec3 }))))))))
  | Core_dTerm.C_Term_TCase (dtb__118, dtb__119) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__118)) (fun (us : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkAlts ec1) sp) env) dtb__119)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_uAdd us) ua); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))))
  | Core_dTerm.C_Term_TIf (dtb__120, dtb__121, dtb__122) -> ((Base_dCommon.v_step ((((v_checkTerm ec) sp) env) dtb__120)) (fun (uc : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkTerm ec1) sp) env) dtb__121)) (fun (ut : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkTerm ec2) sp) env) dtb__122)) (fun (ue : Core_dTerm.t_Rig B_dData_dList.t_List) (ec3 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_uAdd uc) ((v_uJoin ut) ue)); B_dData_dTuple.f_Tuple2_t2_u1 = ec3 }))))))))
  | Core_dTerm.C_Term_TInt (dtb__123) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TNat (dtb__124) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TStr (dtb__125) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TFloat (dtb__126) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | Core_dTerm.C_Term_TBool (dtb__127) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length env)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | _ -> failwith "DT: impossible branch"
))
# 224 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkArgs = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (env : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_checkArgsGo ec) sp) env) args) (v_uZeroOf (B_dData_dList.v_length env))))
# 227 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkArgsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (match dtb__128 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__130; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__131 } -> (if (v_isRigZero dtb__131) then (((((v_checkArgsGo mc0) mc1) mc2) dtb__129) mc4) else ((Base_dCommon.v_step ((((v_checkTerm mc0) mc1) mc2) dtb__130)) (fun (ua : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> (((((v_checkArgsGo ec1) mc1) mc2) dtb__129) ((v_uAdd mc4) ((v_uScale dtb__131) ua))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))
# 237 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkAlts = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (env : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (alts : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (((((v_checkAltsGo ec) sp) env) alts) B_dData_dMaybe.C_Maybe_Nothing))
# 240 "Vuna/Compiler/Elab/Usage.vuna"
and v_checkAltsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (mc4 : Core_dTerm.t_Rig B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133) -> (match dtb__132 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__134; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__135; Core_dTerm.f_CaseAlt_caseAltBody = dtb__136 } -> (let env2 = ((B_dData_dList.v_append (B_dData_dList.v_reverse (Core_dTerm.v_binderPairs dtb__135))) mc2) in (let _uk = (B_dData_dList.v_length dtb__135) in ((Base_dCommon.v_step ((((v_checkTerm mc0) mc1) env2) dtb__136)) (fun (u : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((((v_checkAltBinders ec1) mc1) dtb__135) u)) (fun (outer : Core_dTerm.t_Rig B_dData_dList.t_List) (ec2 : Elab_dTypes.t_Ec) -> (((((v_checkAltsGo ec2) mc1) mc2) dtb__133) (B_dData_dMaybe.C_Maybe_Just ((match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> ((v_uJoin dtb__137) outer)
  | B_dData_dMaybe.C_Maybe_Nothing -> outer
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__138; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_uZeroOf (B_dData_dList.v_length mc2)); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 272 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkDefUsage = (fun (ec : Elab_dTypes.t_Ec) (msp : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (_uname : string) (body : Core_dTerm.t_Term) -> (let sp = (match msp with
  | B_dData_dMaybe.C_Maybe_Just (dtb__139) -> dtb__139
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
) in (let ec0 = (v_resetUseSpans ec) in ((Base_dCommon.v_step ((((v_checkTerm ec0) sp) B_dData_dList.C_List_Nil) body)) (fun (_urest : Core_dTerm.t_Rig B_dData_dList.t_List) (ec1 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC (ec1)))))))

# 378 "Vuna/Compiler/Elab/Usage.vuna"
let rec v_checkProgramUsageGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__140, dtb__141) -> (let ty = ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtDefType dtb__140)) in (match ((Elab_dMeta.v_containmentInType mc0) ty) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__142) -> (((Base_dErrorCatalog_dElab.v_tcErr1 (v_defSpanOf dtb__140)) (Base_dErrorCatalog_dElab.C_TcError_LinearInNonLinearType (dtb__142))) dtb__142)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Elab_dMeta.v_isTypeLayerSignature ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl mc0)) (Elab_dTypes.v_ecSolsP mc0)) Core_dTerm.v_defaultFuel) ty)) then ((v_checkProgramUsageGo mc0) dtb__141) else (if ((Elab_dMeta.v_isLinearType mc0) ty) then (((Base_dErrorCatalog_dElab.v_tcErr1 (v_defSpanOf dtb__140)) (Base_dErrorCatalog_dElab.C_TcError_LinearTopLevel ((Elab_dTypes.v_dtDefName dtb__140)))) (Elab_dTypes.v_dtDefName dtb__140)) else (match (Elab_dTypes.v_dtDefBody dtb__140) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkProgramUsageGo mc0) dtb__141)
  | B_dData_dMaybe.C_Maybe_Just (dtb__143) -> (let ec0 = (v_resetUseSpans mc0) in ((Base_dCommon.v_bind (((v_checkDefCapture ec0) dtb__140) dtb__143)) (fun (_u : int) -> ((Base_dCommon.v_bind ((((v_checkDefUsage ec0) (Elab_dTypes.v_dtDefSpan dtb__140)) (Elab_dTypes.v_dtDefName dtb__140)) dtb__143)) (fun (ec2 : Elab_dTypes.t_Ec) -> ((v_checkProgramUsageGo ec2) dtb__141))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc0))
  | _ -> failwith "DT: impossible branch"
))

# 375 "Vuna/Compiler/Elab/Usage.vuna"
let v_checkProgramUsage = (fun (ec : Elab_dTypes.t_Ec) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((v_checkProgramUsageGo ec) defs))

# 467 "Vuna/Compiler/Elab/Usage.vuna"
let v_warnAt0Mod = (fun (ec : Elab_dTypes.t_Ec) (f : (Base_dDiagnostic.t_Diagnostic) -> Base_dDiagnostic.t_Diagnostic) (sp : Base_dLoc.t_Span) (e : Base_dErrorCatalog_dUsage.t_WarnError) -> ((Elab_dTypes.v_ecAddWarning ec) ((((Base_dErrorCatalog_dUsage.v_warnDiagAtMod f) sp) e) [||])))
