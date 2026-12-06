open Vuna_runtime
type t_InstSigInfo = { f_InstSigInfo_instSigClass : string; f_InstSigInfo_instSigTele : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_InstSigInfo_instSigCtx : Core_dTerm.t_Term B_dData_dList.t_List; f_InstSigInfo_instSigArgs : Core_dTerm.t_Term B_dData_dList.t_List; f_InstSigInfo_instSigHead : Core_dTerm.t_Term }
and t_DictGoalGroup = { f_DictGoalGroup_dictGoalGroupRep : int; f_DictGoalGroup_dictGoalGroupDom : Core_dTerm.t_Value; f_DictGoalGroup_dictGoalGroupExtras : int B_dData_dList.t_List }
and t_DictPlan = { f_DictPlan_dpName : string; f_DictPlan_dpLevel : int; f_DictPlan_dpDom : Core_dTerm.t_Term; f_DictPlan_dpMetas : int B_dData_dList.t_List }

# 33 "Vuna/Compiler/Elab/Class.vuna"
let rec v_bindClassParams = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__3 } -> ((v_bindClassParams dtb__1) (((Elab_dTypes.v_ctxBind dtb__2) dtb__3) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Elab/Class.vuna"
let rec v_classFieldTysGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (match dtb__4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__6; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__7 } -> ((Base_dCheck.v_bind ((((Elab_dTerm.v_checkType mc0) mc1) mc2) (((Elab_dSig.v_quantifyClassSig (fun (nm : string) -> (B_dData_dMaybe.v_isJust ((Elab_dTypes.v_ctxLookup nm) mc1)))) dtb__7) (Frontend_dAst.v_exprSpan dtb__7)))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__8; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__9; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__10 } -> (((((v_classFieldTysGo mc0) mc1) dtb__10) dtb__5) (B_dData_dList.C_List__x58__x58_ (dtb__8, mc4)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc4); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 38 "Vuna/Compiler/Elab/Class.vuna"
let v_classFieldTys = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (paramsKinds : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_classFieldTysGo globals) ((v_bindClassParams paramsKinds) Elab_dTypes.v_emptyCtx)) ec) methods) B_dData_dList.C_List_Nil))

# 57 "Vuna/Compiler/Elab/Class.vuna"
let rec v_foldlAddDef = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> ((v_foldlAddDef ((Elab_dTypes.v_ecAddDef mc0) dtb__11)) dtb__12)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_foldPiFieldTysGo = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, (((Core_dTerm.v_shift 0) mc1) dtb__13), (((v_foldPiFieldTysGo dtb__14) (mc1 + 1)) mc2)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Elab/Class.vuna"
let v_foldPiFieldTys = (fun (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) (ty : Core_dTerm.t_Term) -> (((v_foldPiFieldTysGo fieldTys) 0) ty))

# 131 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_classParamKinds = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16) -> (B_dData_dList.C_List__x58__x58_ (((Elab_dSig.v_classParamKindOf dtb__15) mc1), ((v_classParamKinds dtb__16) mc1)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 136 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_classParamNames = (fun (mc0 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (match dtb__17 with
  | { Frontend_dAst.f_ClassParam_classParamName = dtb__19; Frontend_dAst.f_ClassParam_classParamKind = dtb__20 } -> (B_dData_dList.C_List__x58__x58_ (dtb__19, (v_classParamNames dtb__18)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabClassParamKinds = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (mc3 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> (match dtb__21 with
  | { Frontend_dAst.f_ClassParam_classParamName = dtb__23; Frontend_dAst.f_ClassParam_classParamKind = dtb__24 } -> (match dtb__24 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (((((v_classKindExplicit mc0) mc1) dtb__25) dtb__22) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_classKindInfer mc0) mc1) dtb__23) dtb__22) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
# 147 "Vuna/Compiler/Elab/Class.vuna"
and v_classKindExplicit = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (kexpr : Frontend_dAst.t_Expr) (rest : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((Elab_dTerm.v_checkType globals) Elab_dTypes.v_emptyCtx) ec) kexpr)) (fun (pk : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pk with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__26; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__27; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__28 } -> ((Base_dCheck.v_bind ((((v_elabClassParamKinds globals) dtb__28) rest) methods)) (fun (pr : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__29; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__30 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__29)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__30 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
# 160 "Vuna/Compiler/Elab/Class.vuna"
and v_classKindInfer = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (pname : string) (rest : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((v_elabClassParamKinds globals) ec) rest) methods)) (fun (pr : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__31; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__32 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (((Elab_dSig.v_classParamKindOf pname) methods), dtb__31)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__32 }))
  | _ -> failwith "DT: impossible branch"
))))

# 169 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_foldParamPis = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (match dtb__33 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__35; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__36 } -> (Core_dTerm.C_Term_TPi (dtb__35, true, Core_dTerm.C_Rig_Rig0, dtb__36, ((v_foldParamPis dtb__34) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_dictParamArgs = (fun (mc0 : string B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (dtb__37, mc1, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, ((v_dictParamArgs dtb__38) (mc1 - 1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 174 "Vuna/Compiler/Elab/Class.vuna"
let v_dictAppTermOf = (fun (dname : string) (params : string B_dData_dList.t_List) -> ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (dname))) ((v_dictParamArgs params) ((B_dData_dList.v_length params) - 1))))

# 182 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_classMethodPairs = (fun (mc0 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.v_classMethodName dtb__39); B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__39).Frontend_dAst.f_ClassMethod_classMethodType }, (v_classMethodPairs dtb__40)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Elab/Class.vuna"
let v_methodProjType = (fun (tname : string) (params : string B_dData_dList.t_List) (pKinds : Core_dTerm.t_Term B_dData_dList.t_List) (methodTy : Core_dTerm.t_Term) -> (let dictPi = (Core_dTerm.C_Term_TPi ("_", true, Core_dTerm.C_Rig_RigOmega, ((v_dictAppTermOf (Elab_dMeta.v_dictTypeName tname)) params), (((Core_dTerm.v_shift 0) 1) methodTy))) in ((v_foldParamPis ((B_dData_dList.v_zip params) pKinds)) dictPi)))

# 197 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_methodProjZip = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) (mc3 : int) (mc4 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__41, dtb__42) -> (match dtb__41 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__43; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 } -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__45, dtb__46) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__43; B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_methodProjType mc0) mc1) mc2) dtb__45) }, ((((((v_methodProjZip mc0) mc1) mc2) (mc3 + 1)) dtb__42) dtb__46)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Elab/Class.vuna"
let v_methodProjections = (fun (tname : string) (params : string B_dData_dList.t_List) (pKinds : Core_dTerm.t_Term B_dData_dList.t_List) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) -> ((((((v_methodProjZip tname) params) pKinds) 0) methods) fieldTys))

# 245 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_projectionParamLams = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__47, dtb__48) -> (Core_dTerm.C_Term_TLam (dtb__47, Core_dTerm.C_Rig_Rig0, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, ((v_projectionParamLams dtb__48) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 250 "Vuna/Compiler/Elab/Class.vuna"
let v_projectionParamNames = (fun (n : int) -> (if (n = 1) then (B_dData_dList.C_List__x58__x58_ ("_p", B_dData_dList.C_List_Nil)) else ((B_dData_dList.v_map (fun (i : int) -> ("_p" ^ ((B_dClass_dTemplate.v_interp (B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_ua B_dData_dInt.v_Show_u5d50346ebccee41e_uInt)) (Obj.magic i))))) ((B_dData_dList.v_range 0) n))))

# 226 "Vuna/Compiler/Elab/Class.vuna"
let v_projectionBodyOpaque = (fun (fieldOpaque : bool) (ctor : string) (fieldIdx : int) (rigs : Core_dTerm.t_Rig B_dData_dList.t_List) (nFields : int) (nParams : int) -> (let arity = (B_dData_dList.v_length rigs) in (let dictIdx = arity in (let fieldVar = (Core_dTerm.C_Term_TVar ((Elab_dMeta.v_fieldVarName fieldIdx), ((nFields - 1) - fieldIdx), { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })) in (let argPairs = ((Elab_dMeta.v_methodArgTerms rigs) nFields) in (let applied0 = ((Elab_dMeta.v_foldAppTerms fieldVar) argPairs) in (let applied = (if fieldOpaque then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (((nFields - 1) - fieldIdx), B_dData_dList.C_List_Nil))) applied0) else applied0) in (let binders = (Core_dTerm.v_bindersOfPairs (Elab_dMeta.v_fieldBinderNames nFields)) in (let alt = { Core_dTerm.f_CaseAlt_caseAltName = ctor; Core_dTerm.f_CaseAlt_caseAltBinders = binders; Core_dTerm.f_CaseAlt_caseAltBody = applied } in (let caseTerm = (Core_dTerm.C_Term_TCase ((Core_dTerm.C_Term_TVar ("_d", dictIdx, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })), (B_dData_dList.C_List__x58__x58_ (alt, B_dData_dList.C_List_Nil)))) in (let lamArgs = (((Elab_dMeta.v_methodArgLams rigs) 0) caseTerm) in ((v_projectionParamLams (v_projectionParamNames nParams)) (Core_dTerm.C_Term_TLam ("_d", Core_dTerm.C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, lamArgs))))))))))))))

# 218 "Vuna/Compiler/Elab/Class.vuna"
let v_projectionBody = (fun (ctor : string) (fieldIdx : int) (rigs : Core_dTerm.t_Rig B_dData_dList.t_List) (nFields : int) (nParams : int) -> ((((((v_projectionBodyOpaque false) ctor) fieldIdx) rigs) nFields) nParams))

# 270 "Vuna/Compiler/Elab/Class.vuna"
let rec v_flagAt = (fun (mc0 : int) (mc1 : bool B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> (if (mc0 <= 0) then dtb__49 else ((v_flagAt (mc0 - 1)) dtb__50))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 263 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_projectionDefsOpaqueGo = (fun (mc0 : bool B_dData_dList.t_List) (mc1 : string) (mc2 : int) (mc3 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Core_dTerm.t_Term B_dData_dList.t_List) (mc5 : int) (mc6 : int) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__51, dtb__52) -> (match dtb__51 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__53; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__54 } -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__53; B_dData_dTuple.f_Tuple2_t2_u1 = ((((((v_projectionBodyOpaque ((v_flagAt mc5) mc0)) mc1) mc5) (Elab_dSig.v_methodArgRigsOf dtb__55)) mc6) mc2) }, (((((((v_projectionDefsOpaqueGo mc0) mc1) mc2) dtb__52) dtb__56) (mc5 + 1)) mc6)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 259 "Vuna/Compiler/Elab/Class.vuna"
let v_projectionDefsOpaque = (fun (flags : bool B_dData_dList.t_List) (tname : string) (nParams : int) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) (nFields : int) -> (((((((v_projectionDefsOpaqueGo flags) (Elab_dMeta.v_dictCtorName tname)) nParams) methods) fieldTys) 0) nFields))

# 254 "Vuna/Compiler/Elab/Class.vuna"
let v_projectionDefs = (fun (tname : string) (nParams : int) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) (nFields : int) -> ((((((v_projectionDefsOpaque ((B_dData_dList.v_map (fun (_u : Core_dTerm.t_Term) -> false)) fieldTys)) tname) nParams) methods) fieldTys) nFields))

# 274 "Vuna/Compiler/Elab/Class.vuna"
let v_projectionDefsGo = (fun (ctor : string) (nParams : int) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) (idx : int) (nFields : int) -> (((((((v_projectionDefsOpaqueGo ((B_dData_dList.v_map (fun (_u : Core_dTerm.t_Term) -> false)) fieldTys)) ctor) nParams) methods) fieldTys) idx) nFields))

# 284 "Vuna/Compiler/Elab/Class.vuna"
let v_declTopName = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DClass (dtb__57, dtb__58, dtb__59, dtb__60, dtb__61) -> (B_dData_dMaybe.C_Maybe_Just (dtb__57))
  | Frontend_dAst.C_Decl_DRecord (dtb__62, dtb__63, dtb__64, dtb__65, dtb__66, dtb__67, dtb__68) -> (B_dData_dMaybe.C_Maybe_Just (dtb__62))
  | Frontend_dAst.C_Decl_DData (dtb__69, dtb__70, dtb__71, dtb__72, dtb__73, dtb__74, dtb__75, dtb__76, dtb__77, dtb__78) -> (B_dData_dMaybe.C_Maybe_Just (dtb__69))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 290 "Vuna/Compiler/Elab/Class.vuna"
let rec v_declNamedInFile = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) (mc2 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (match dtb__79 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__81; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__82 } -> (match (v_declTopName dtb__81) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> (if (if (dtb__83 = mc1) then ((dtb__82).Base_dLoc.f_Span_spanFile = mc2) else false) then true else (((v_declNamedInFile dtb__80) mc1) mc2))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_declNamedInFile dtb__80) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Elab/Class.vuna"
let rec v_headTypeNameOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__84, dtb__85, dtb__86) -> (v_headTypeNameOf dtb__84)
  | Frontend_dAst.C_Expr_EVar (dtb__87, dtb__88) -> (B_dData_dMaybe.C_Maybe_Just (dtb__87))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 302 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_headTypeNamesOf = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (match (v_headTypeNameOf dtb__89) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__91) -> (B_dData_dList.C_List__x58__x58_ (dtb__91, (v_headTypeNamesOf dtb__90)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_headTypeNamesOf dtb__90)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 311 "Vuna/Compiler/Elab/Class.vuna"
let v_isGlobalHeadType = (fun (n : string) -> (if (if (if (n = "Int") then true else (n = "String")) then true else (n = "Float")) then true else (n = "Array")))

# 320 "Vuna/Compiler/Elab/Class.vuna"
let rec v_anyDeclInFile = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__92, dtb__93) -> (if (((v_declNamedInFile mc0) dtb__92) mc2) then true else (((v_anyDeclInFile mc0) dtb__93) mc2))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 325 "Vuna/Compiler/Elab/Class.vuna"
let rec v_anyGlobalHead = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (if (v_isGlobalHeadType dtb__94) then true else (v_anyGlobalHead dtb__95))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 424 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceHeadParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__96, dtb__97, dtb__98) -> (match dtb__96 with
  | Frontend_dAst.C_Expr_EVar (dtb__99, dtb__100) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__99; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__97 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__101, dtb__102) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__101; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 314 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceHeadTypeNames = (fun (headExpr : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = (v_instanceHeadParts headExpr) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> (match dtb__103 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__104; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__105 } -> (v_headTypeNamesOf dtb__105)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))

# 329 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceLandingOk = (fun (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (cls : Elab_dTypes.t_DtClass) (headExpr : Frontend_dAst.t_Expr) -> (let file = (sp).Base_dLoc.f_Span_spanFile in (let headNames = (v_instanceHeadTypeNames headExpr) in (if (if (((v_declNamedInFile allDecls) (Elab_dTypes.v_dtClassName cls)) file) then true else (((v_anyDeclInFile allDecls) headNames) file)) then true else (v_anyGlobalHead headNames)))))

# 528 "Vuna/Compiler/Elab/Class.vuna"
let rec v_closedTypeTerm = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__106, dtb__107, dtb__108) -> (match (v_closedTypeTerm dtb__106) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__109) -> (match (v_closedTypeArgs dtb__107) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__110) -> (B_dData_dMaybe.C_Maybe_Just (((Elab_dMeta.v_foldAppTerms dtb__109) dtb__110)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_EVar (dtb__111, dtb__112) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Term_TGlobal (dtb__111))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 539 "Vuna/Compiler/Elab/Class.vuna"
and v_closedTypeArgs = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (match (v_closedTypeTerm dtb__113) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> (match (v_closedTypeArgs dtb__114) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__115; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__116))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 518 "Vuna/Compiler/Elab/Class.vuna"
let rec v_closedTypeTerms = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__117, dtb__118) -> (match (v_closedTypeTerm dtb__117) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__119) -> (match (v_closedTypeTerms dtb__118) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__120) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 549 "Vuna/Compiler/Elab/Class.vuna"
let v_isLowerStart = (fun (n : string) -> (Frontend_dName.v_isLowerName n))

# 576 "Vuna/Compiler/Elab/Class.vuna"
let rec v_seedKindOf = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> (match dtb__121 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__123; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__124 } -> (if (dtb__123 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__124)) else ((v_seedKindOf mc0) dtb__122))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 558 "Vuna/Compiler/Elab/Class.vuna"
let rec v_teleMetasInit = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ec) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (match ((v_seedKindOf dtb__125) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (match (((v_teleMetasInit dtb__126) mc1) mc2) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__128; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__129 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__127 }, dtb__128)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__129 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut7 = ((Elab_dTypes.v_newMeta Elab_dTypes.v_emptyCtx) mc2) in (match nd_uscrut7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__130; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__131 } -> (match dtb__130 with
  | Core_dTerm.C_Term_TMeta (dtb__132) -> (match (((v_teleMetasInit dtb__126) mc1) dtb__131) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__134 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.C_Term_TMeta (dtb__132)) }, dtb__133)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__134 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match (((v_teleMetasInit dtb__126) mc1) dtb__131) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__135; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__136 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__130 }, dtb__135)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__136 }
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_bareTeleSeeds = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__139, dtb__140) -> (match dtb__137 with
  | Frontend_dAst.C_Expr_EVar (dtb__141, dtb__142) -> (if (v_isLowerStart dtb__141) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__141; B_dData_dTuple.f_Tuple2_t2_u1 = ((Core_dEval.v_quote 0) dtb__139) }, ((v_bareTeleSeeds dtb__138) dtb__140))) else ((v_bareTeleSeeds dtb__138) dtb__140))
  | _ -> ((v_bareTeleSeeds dtb__138) dtb__140)
)
  | _ -> B_dData_dList.C_List_Nil
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 594 "Vuna/Compiler/Elab/Class.vuna"
let rec v_ctxBareTeleSeeds = (fun (mc0 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__143, dtb__144) -> (match dtb__143 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__145; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__146 } -> (match ((Elab_dDict.v_findClass dtb__145) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_ctxBareTeleSeeds mc0) mc1) dtb__144)
  | B_dData_dMaybe.C_Maybe_Just (dtb__147) -> (match ((Elab_dDict.v_dictArgKinds mc1) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__147)), B_dData_dList.C_List_Nil))))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_ctxBareTeleSeeds mc0) mc1) dtb__144)
  | B_dData_dMaybe.C_Maybe_Just (dtb__148) -> ((B_dData_dList.v_append ((v_bareTeleSeeds dtb__146) dtb__148)) (((v_ctxBareTeleSeeds mc0) mc1) dtb__144))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vuna/Compiler/Elab/Class.vuna"
let v_fallbackTeleKind = (fun (scanExprs : Frontend_dAst.t_Expr B_dData_dList.t_List) (v : string) -> ((Elab_dSig.v_arityFun ((Elab_dSig.v_exprMaxAppArityIn v) scanExprs)) (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))))

# 610 "Vuna/Compiler/Elab/Class.vuna"
let v_resolveTeleKind = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : string) (mc2 : Core_dTerm.t_Term) (mc3 : Elab_dTypes.t_Ec) -> (match mc2 with
  | Core_dTerm.C_Term_TMeta (dtb__149) -> (match ((Core_dTerm.v_solsLookup dtb__149) (Elab_dTypes.v_ecSolsP mc3)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__150) -> (let q = ((Core_dEval.v_quote 0) dtb__150) in (if ((Core_dTerm.v_hasFreeTermVar 0) q) then ((v_fallbackTeleKind mc0) mc1) else q))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_fallbackTeleKind mc0) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc2
))

# 605 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_resolveTeleKinds = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ec) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (match dtb__151 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__153; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__154 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__153; B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_resolveTeleKind mc0) dtb__153) dtb__154) mc2) }, (((v_resolveTeleKinds mc0) dtb__152) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vuna/Compiler/Elab/Class.vuna"
let v_addFreeLower = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__155, dtb__156) -> mc0
  | Frontend_dAst.C_Expr_EDo (dtb__157, dtb__158) -> mc0
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__159, dtb__160, dtb__161) -> mc0
  | Frontend_dAst.C_Expr_ERecord (dtb__162, dtb__163, dtb__164) -> mc0
  | Frontend_dAst.C_Expr_EField (dtb__165, dtb__166, dtb__167) -> mc0
  | Frontend_dAst.C_Expr_EIf (dtb__168, dtb__169, dtb__170, dtb__171) -> mc0
  | Frontend_dAst.C_Expr_ECase (dtb__172, dtb__173, dtb__174) -> mc0
  | Frontend_dAst.C_Expr_ELet (dtb__175, dtb__176, dtb__177, dtb__178) -> mc0
  | Frontend_dAst.C_Expr_EPi (dtb__179, dtb__180, dtb__181, dtb__182, dtb__183, dtb__184) -> mc0
  | Frontend_dAst.C_Expr_EApp (dtb__185, dtb__186, dtb__187) -> mc0
  | Frontend_dAst.C_Expr_ELam (dtb__188, dtb__189, dtb__190) -> mc0
  | Frontend_dAst.C_Expr_EFloat (dtb__191, dtb__192) -> mc0
  | Frontend_dAst.C_Expr_EStr (dtb__193, dtb__194) -> mc0
  | Frontend_dAst.C_Expr_EInt (dtb__195, dtb__196) -> mc0
  | Frontend_dAst.C_Expr_EVar (dtb__197, dtb__198) -> (if (v_isLowerStart dtb__197) then (B_dData_dList.C_List__x58__x58_ (dtb__197, mc0)) else mc0)
  | _ -> failwith "DT: impossible branch"
))

# 625 "Vuna/Compiler/Elab/Class.vuna"
let v_exprFreeLower = (fun (e : Frontend_dAst.t_Expr) -> (((Frontend_dAstWalk.v_foldExpr v_addFreeLower) B_dData_dList.C_List_Nil) e))

# 645 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_keepOutBanned = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__199, dtb__200) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__199) mc0) then ((v_keepOutBanned mc0) dtb__200) else (B_dData_dList.C_List__x58__x58_ (dtb__199, ((v_keepOutBanned mc0) dtb__200))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 554 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceTeleMetas = (fun (banned : (string, bool) B_dContainer_dHashMap.t_HashMap) (exprs : Frontend_dAst.t_Expr B_dData_dList.t_List) (seeds : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (((v_teleMetasInit (B_dData_dList.v_nubNames ((v_keepOutBanned banned) ((B_dData_dList.v_concatMap v_exprFreeLower) exprs)))) seeds) ec))

# 654 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instanceTeleCtxGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__201, dtb__202) -> (match dtb__201 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__204 } -> ((v_instanceTeleCtxGo dtb__202) (((Elab_dTypes.v_ctxBindValue dtb__203) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__204)) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 651 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceTeleCtx = (fun (tele : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_instanceTeleCtxGo tele) Elab_dTypes.v_emptyCtx))

# 700 "Vuna/Compiler/Elab/Class.vuna"
let v_ctxDictName = (fun (k : int) -> ("_ctx" ^ (string_of_int k)))

# 692 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instBodyCtxGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206) -> (((v_instBodyCtxGo (((Elab_dTypes.v_ctxBindValue (v_ctxDictName mc2)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc0)) (((Core_dTerm.v_shift 0) mc2) dtb__205))) mc0)) dtb__206) (mc2 + 1))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 710 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_instTeleLam = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__207, dtb__208) -> (match dtb__207 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__209; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__210 } -> (Core_dTerm.C_Term_TLam (dtb__209, Core_dTerm.C_Rig_Rig0, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, ((v_instTeleLam mc0) dtb__208)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 717 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_instCtxLamGo = (fun (body : Core_dTerm.t_Term) (remaining : int) (k : int) -> (if (remaining <= 0) then body else (Core_dTerm.C_Term_TLam ((v_ctxDictName k), Core_dTerm.C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, (((v_instCtxLamGo body) (remaining - 1)) (k + 1))))))

# 714 "Vuna/Compiler/Elab/Class.vuna"
let v_instCtxLam = (fun (body : Core_dTerm.t_Term) (nCtx : int) (k : int) -> (((v_instCtxLamGo body) (nCtx - k)) k))

# 733 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instTypeCtx = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__211, dtb__212) -> (((v_instTypeCtx (Core_dTerm.C_Term_TPi ((v_ctxDictName mc2), true, Core_dTerm.C_Rig_RigOmega, (((Core_dTerm.v_shift 0) mc2) dtb__211), mc0))) dtb__212) (mc2 - 1))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 738 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_instTypeTele = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__213, dtb__214) -> (match dtb__213 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__215; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__216 } -> (Core_dTerm.C_Term_TPi (dtb__215, true, Core_dTerm.C_Rig_Rig0, dtb__216, ((v_instTypeTele mc0) dtb__214)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 745 "Vuna/Compiler/Elab/Class.vuna"
let v_canonicalMethodShort = (fun (name : string) -> (if ((Elab_dMeta.v_baseNameOf name) = "eq") then "==" else (if ((Elab_dMeta.v_baseNameOf name) = "neq") then "/=" else (if ((Elab_dMeta.v_baseNameOf name) = "lt") then "<" else (if ((Elab_dMeta.v_baseNameOf name) = "le") then "<=" else (if ((Elab_dMeta.v_baseNameOf name) = "gt") then ">" else (if ((Elab_dMeta.v_baseNameOf name) = "ge") then ">=" else (if ((Elab_dMeta.v_baseNameOf name) = "add") then "+" else (if ((Elab_dMeta.v_baseNameOf name) = "sub") then "-" else (if ((Elab_dMeta.v_baseNameOf name) = "mul") then "*" else (if ((Elab_dMeta.v_baseNameOf name) = "div") then "/" else (if ((Elab_dMeta.v_baseNameOf name) = "bind") then ">>=" else (let other = (Elab_dMeta.v_baseNameOf name) in other)))))))))))))

# 761 "Vuna/Compiler/Elab/Class.vuna"
let v_sameMethodShort = (fun (a : string) (b : string) -> ((v_canonicalMethodShort a) = (v_canonicalMethodShort b)))

# 764 "Vuna/Compiler/Elab/Class.vuna"
let rec v_anySameMethod = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__217, dtb__218) -> (if ((v_sameMethodShort mc0) dtb__217) then true else ((v_anySameMethod mc0) dtb__218))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 772 "Vuna/Compiler/Elab/Class.vuna"
let rec v_firstUnknownInstanceMethodGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__219, dtb__220) -> (match dtb__219 with
  | Frontend_dAst.C_Decl_DFun (dtb__221, dtb__222, dtb__223, dtb__224) -> (if ((v_anySameMethod (Elab_dMeta.v_baseNameOf dtb__221)) mc0) then ((v_firstUnknownInstanceMethodGo mc0) dtb__220) else (B_dData_dMaybe.C_Maybe_Just (dtb__221)))
  | _ -> ((v_firstUnknownInstanceMethodGo mc0) dtb__220)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 768 "Vuna/Compiler/Elab/Class.vuna"
let v_firstUnknownInstanceMethod = (fun (cls : Elab_dTypes.t_DtClass) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_firstUnknownInstanceMethodGo ((B_dData_dList.v_map (fun (m : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (Elab_dMeta.v_baseNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic m))))) (cls).Elab_dTypes.f_DtClass_dtClassMethods)) methods))

# 787 "Vuna/Compiler/Elab/Class.vuna"
let rec v_firstDuplicateInstanceMethodGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__225, dtb__226) -> (match dtb__225 with
  | Frontend_dAst.C_Decl_DFun (dtb__227, dtb__228, dtb__229, dtb__230) -> (let short = (Elab_dMeta.v_baseNameOf dtb__227) in (if ((v_anySameMethod short) mc0) then (let canon = (v_canonicalMethodShort short) in (match ((B_dData_dList.v_lookupPair canon) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__231) -> (if (dtb__231 = short) then (((v_firstDuplicateInstanceMethodGo mc0) dtb__226) mc2) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = canon; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__230) })))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_firstDuplicateInstanceMethodGo mc0) dtb__226) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = canon; B_dData_dTuple.f_Tuple2_t2_u1 = short }, mc2)))
  | _ -> failwith "DT: impossible branch"
)) else (((v_firstDuplicateInstanceMethodGo mc0) dtb__226) mc2)))
  | _ -> (((v_firstDuplicateInstanceMethodGo mc0) dtb__226) mc2)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 783 "Vuna/Compiler/Elab/Class.vuna"
let v_firstDuplicateInstanceMethod = (fun (cls : Elab_dTypes.t_DtClass) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((v_firstDuplicateInstanceMethodGo ((B_dData_dList.v_map (fun (m : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (Elab_dMeta.v_baseNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic m))))) (cls).Elab_dTypes.f_DtClass_dtClassMethods)) methods) B_dData_dList.C_List_Nil))

# 817 "Vuna/Compiler/Elab/Class.vuna"
let rec v_hasMethodClauses = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__232, dtb__233) -> (match dtb__232 with
  | Frontend_dAst.C_Decl_DFun (dtb__234, dtb__235, dtb__236, dtb__237) -> (if ((v_sameMethodShort dtb__234) mc0) then true else ((v_hasMethodClauses mc0) dtb__233))
  | _ -> ((v_hasMethodClauses mc0) dtb__233)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 809 "Vuna/Compiler/Elab/Class.vuna"
let rec v_firstMissingInstanceMethodGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__238, dtb__239) -> (if ((v_hasMethodClauses (Elab_dMeta.v_baseNameOf (B_dData_dTuple_dOps.v_firstOf dtb__238))) mc1) then ((v_firstMissingInstanceMethodGo dtb__239) mc1) else (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__238))))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 806 "Vuna/Compiler/Elab/Class.vuna"
let v_firstMissingInstanceMethod = (fun (cls : Elab_dTypes.t_DtClass) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_firstMissingInstanceMethodGo (cls).Elab_dTypes.f_DtClass_dtClassMethods) methods))

# 828 "Vuna/Compiler/Elab/Class.vuna"
let rec v_findClassDecl = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__240, dtb__241) -> (match dtb__240 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__242; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__243 } -> (match dtb__242 with
  | Frontend_dAst.C_Decl_DClass (dtb__244, dtb__245, dtb__246, dtb__247, dtb__248) -> (if (dtb__244 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__242)) else ((v_findClassDecl mc0) dtb__241))
  | _ -> ((v_findClassDecl mc0) dtb__241)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 836 "Vuna/Compiler/Elab/Class.vuna"
let rec v_findClassMethodSpan = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__249, dtb__250) -> (if ((Frontend_dAst.v_classMethodName dtb__249) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_classMethodSpan dtb__249))) else ((v_findClassMethodSpan mc0) dtb__250))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 841 "Vuna/Compiler/Elab/Class.vuna"
let v_classMethodSpanOf = (fun (cls : Elab_dTypes.t_DtClass) (mname : string) (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let nd_uscrut3 = ((v_findClassDecl (Elab_dTypes.v_dtClassName cls)) decls) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__251) -> (match dtb__251 with
  | Frontend_dAst.C_Decl_DClass (dtb__252, dtb__253, dtb__254, dtb__255, dtb__256) -> ((v_findClassMethodSpan mname) dtb__255)
  | _ -> ((B_dData_dList.v_lookupPair mname) (cls).Elab_dTypes.f_DtClass_dtClassMethodSpans)
)
  | _ -> ((B_dData_dList.v_lookupPair mname) (cls).Elab_dTypes.f_DtClass_dtClassMethodSpans)
)))

# 848 "Vuna/Compiler/Elab/Class.vuna"
let v_ctorResultType = (fun (cls : Elab_dTypes.t_DtClass) (args : Core_dTerm.t_Term B_dData_dList.t_List) -> ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName cls))))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Term) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic a); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 })) args)))

# 660 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabConstraintDomains = (fun (mc0 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Base_dLoc.t_Span) (mc5 : Elab_dTypes.t_Ec) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__257, dtb__258) -> (match dtb__257 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__259; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__260 } -> (match ((Elab_dDict.v_findClass dtb__259) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc4) (Base_dErrorCatalog_dElab.C_TcError_UnknownClass (dtb__259))) dtb__259)
  | B_dData_dMaybe.C_Maybe_Just (dtb__261) -> (match ((Elab_dDict.v_dictArgKinds mc5) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__261)), B_dData_dList.C_List_Nil))))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc4) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict)
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Class") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Class") (String.concat "" ["constraint-dom: "; dtb__259; " args="; (string_of_int (B_dData_dList.v_length dtb__260)); " kinds="; (string_of_int (B_dData_dList.v_length dtb__262))])) else 0) in (if ((B_dData_dList.v_length dtb__262) <> (B_dData_dList.v_length dtb__260)) then ((Base_dErrorCatalog_dElab.v_tcErr0 mc4) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict) else ((Base_dCheck.v_bind (((((((Elab_dTerm_dImpl.v_checkArgsAtKinds 256) mc1) mc2) mc5) dtb__260) dtb__262) mc4)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__263; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__264 } -> ((Base_dCheck.v_bind ((((((v_elabConstraintDomains mc0) mc1) mc2) dtb__258) mc4) dtb__264)) (fun (r : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__265; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__266 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (((v_ctorResultType dtb__261) dtb__263), dtb__265)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__266 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 }))
  | _ -> failwith "DT: impossible branch"
))

# 99 "Vuna/Compiler/Elab/Class.vuna"
let v_elabClassFinal = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (tname : string) (paramNames : string B_dData_dList.t_List) (superParts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (methodsP : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pKinds : Core_dTerm.t_Term B_dData_dList.t_List) (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (let paramsKinds = ((B_dData_dList.v_zip paramNames) pKinds) in (let classCtx = ((v_bindClassParams paramsKinds) Elab_dTypes.v_emptyCtx) in ((Base_dCheck.v_bind ((((((v_elabConstraintDomains (Elab_dTypes.v_ecClasses ec)) globals) classCtx) superParts) sp) ec)) (fun (pq : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pq with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__267; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__268 } -> (let nFields = (B_dData_dList.v_length fieldTys) in (let dname = (Elab_dMeta.v_dictTypeName tname) in (let cname = (Elab_dMeta.v_dictCtorName tname) in (let dapp = ((v_dictAppTermOf dname) paramNames) in (let ctorTy = ((v_foldParamPis paramsKinds) ((v_foldPiFieldTys fieldTys) dapp)) in (let tele = (Elab_dMeta.v_teleOfType ctorTy) in (let dd = { Elab_dTypes.f_DtData_dtDataName = dname; Elab_dTypes.f_DtData_dtDataParams = tele; Elab_dTypes.f_DtData_dtDataCtors = (B_dData_dList.C_List__x58__x58_ ({ Elab_dTypes.f_DtCtor_dtCtorName = cname; Elab_dTypes.f_DtCtor_dtCtorFamily = dname; Elab_dTypes.f_DtCtor_dtCtorTelescope = tele; Elab_dTypes.f_DtCtor_dtCtorType = ctorTy; Elab_dTypes.f_DtCtor_dtCtorSpan = B_dData_dMaybe.C_Maybe_Nothing }, B_dData_dList.C_List_Nil)); Elab_dTypes.f_DtData_dtDataKind = ((v_foldParamPis paramsKinds) (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))); Elab_dTypes.f_DtData_dtDataViaClasses = B_dData_dList.C_List_Nil; Elab_dTypes.f_DtData_dtDataLinear = false; Elab_dTypes.f_DtData_dtDataNewtype = false; Elab_dTypes.f_DtData_dtDataFields = B_dData_dList.C_List_Nil; Elab_dTypes.f_DtData_dtDataIsRecord = false } in (let projs = (((((v_methodProjections tname) paramNames) pKinds) methodsP) fieldTys) in (let projSpans = ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_ClassMethod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.v_classMethodName m); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_classMethodSpan m) })) methods) in (let fieldCtx = ((v_bindClassParams paramsKinds) Elab_dTypes.v_emptyCtx) in (let opaqueFields = ((B_dData_dList.v_map (fun (t : Core_dTerm.t_Term) -> ((Elab_dMeta.v_opaqueDeclFieldOf ((Elab_dMeta.v_isOpaqueRuntimeTyDecl dtb__268) fieldCtx)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) fieldCtx)) t)))) fieldTys) in (let projBodies = ((((((v_projectionDefsOpaque opaqueFields) tname) (B_dData_dList.v_length paramNames)) methodsP) fieldTys) nFields) in (let cls = { Elab_dTypes.f_DtClass_dtClassName = tname; Elab_dTypes.f_DtClass_dtClassParams = paramNames; Elab_dTypes.f_DtClass_dtClassSupers = dtb__267; Elab_dTypes.f_DtClass_dtClassMethods = projs; Elab_dTypes.f_DtClass_dtClassFieldTys = fieldTys; Elab_dTypes.f_DtClass_dtClassMethodSpans = projSpans } in (let ec2 = ((Elab_dTypes.v_ecAddClass ((Elab_dTypes.v_ecAddData dtb__268) dd)) cls) in (let ec3 = ((v_foldlAddDef ec2) projBodies) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple5_t5_u0 = dd; B_dData_dTuple.f_Tuple5_t5_u1 = projs; B_dData_dTuple.f_Tuple5_t5_u2 = cls; B_dData_dTuple.f_Tuple5_t5_u3 = projSpans; B_dData_dTuple.f_Tuple5_t5_u4 = ec3 })))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 90 "Vuna/Compiler/Elab/Class.vuna"
let v_elabClassKinds = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (tname : string) (params : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (supers : Frontend_dAst.t_Expr B_dData_dList.t_List) (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (methodsP : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pKinds : Core_dTerm.t_Term B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (let paramNames = (v_classParamNames params) in (let paramsKinds = ((B_dData_dList.v_zip paramNames) pKinds) in ((Base_dCheck.v_bind ((Elab_dSig.v_constraintPartsOf sp) supers)) (fun (superParts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((v_classFieldTys globals) ec) paramsKinds) methodsP)) (fun (p : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((((((((((v_elabClassFinal globals) (B_dData_dTuple_dOps.v_secondOf p)) tname) paramNames) superParts) methods) methodsP) pKinds) (B_dData_dTuple_dOps.v_firstOf p)) sp))))))))

# 76 "Vuna/Compiler/Elab/Class.vuna"
let v_elabClass = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> (match mc2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__269; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__270 } -> (match dtb__269 with
  | Frontend_dAst.C_Decl_DClass (dtb__271, dtb__272, dtb__273, dtb__274, dtb__275) -> (if ((B_dData_dList.v_length dtb__272) = 0) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__275)) Base_dErrorCatalog_dElab.C_TcError_ClassNoParam) else (let methodsP = (v_classMethodPairs dtb__274) in ((Base_dCheck.v_bind ((((v_elabClassParamKinds mc0) mc1) dtb__272) methodsP)) (fun (pk : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (((((((((v_elabClassKinds mc0) (B_dData_dTuple_dOps.v_secondOf pk)) dtb__271) dtb__272) dtb__273) dtb__274) methodsP) (B_dData_dTuple_dOps.v_firstOf pk)) (Frontend_dAst.v_nodeRefSpan dtb__275))))))
  | _ -> ((Elab_dTypes.v_errAt dtb__270) "DT: internal: expected a class declaration")
)
  | _ -> failwith "DT: impossible branch"
))

# 476 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceConstrained = (fun (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec0 : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (cls : Elab_dTypes.t_DtClass) (argExprs : Frontend_dAst.t_Expr B_dData_dList.t_List) (ctxParts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let ctxArgs = ((B_dData_dList.v_concatMap (fun (p : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))) ctxParts) in (let banned = (Elab_dSig.v_topQuantBanned ((B_dData_dList.v_filter (fun (n : string) -> (((Elab_dMeta.v_isTypeName globals) ec0) n))) ((Elab_dSig.v_definedNamesInFile allDecls) (sp).Base_dLoc.f_Span_spanFile))) in (let scanExprs = ((B_dData_dList.v_append argExprs) ctxArgs) in (let kindMaybe = ((Elab_dDict.v_dictArgKinds ec0) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName cls)), B_dData_dList.C_List_Nil))))) in (match kindMaybe with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__276) -> (if ((B_dData_dList.v_length dtb__276) <> (B_dData_dList.v_length argExprs)) then ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp) else (let seeds = ((B_dData_dList.v_append ((v_bareTeleSeeds argExprs) dtb__276)) (((v_ctxBareTeleSeeds classes) ec0) ctxParts)) in (let init = ((((v_instanceTeleMetas banned) scanExprs) seeds) ec0) in (let tele0 = (B_dData_dTuple_dOps.v_firstOf init) in (let ec1 = (B_dData_dTuple_dOps.v_secondOf init) in (let teleCtx0 = (v_instanceTeleCtx tele0) in ((Base_dCheck.v_bind (((((((Elab_dTerm_dImpl.v_checkArgsAtKinds 256) globals) teleCtx0) ec1) argExprs) dtb__276) sp)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__277; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__278 } -> ((Base_dCheck.v_bind ((((((v_elabConstraintDomains classes) globals) teleCtx0) ctxParts) sp) dtb__278)) (fun (r : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__279; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__280 } -> (let tele = (((v_resolveTeleKinds scanExprs) tele0) dtb__280) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_InstSigInfo_instSigClass = (Elab_dTypes.v_dtClassName cls); f_InstSigInfo_instSigTele = tele; f_InstSigInfo_instSigCtx = dtb__279; f_InstSigInfo_instSigArgs = dtb__277; f_InstSigInfo_instSigHead = ((v_ctorResultType cls) dtb__277) }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__280 })))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 445 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceSig = (fun (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec0 : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (headExpr : Frontend_dAst.t_Expr) (ctxE : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match (v_instanceHeadParts headExpr) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (match ((Elab_dDict.v_findClass (B_dData_dTuple_dOps.v_firstOf dtb__281)) classes) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownClass ((B_dData_dTuple_dOps.v_firstOf dtb__281)))) (B_dData_dTuple_dOps.v_firstOf dtb__281))
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> (match (B_dData_dTuple_dOps.v_secondOf dtb__281) with
  | dtb__283 -> (if ((B_dData_dList.v_length dtb__283) <> (B_dData_dList.v_length (dtb__282).Elab_dTypes.f_DtClass_dtClassParams)) then ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp) else ((Base_dCheck.v_bind ((Elab_dSig.v_constraintPartsOf sp) ctxE)) (fun (ctxParts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((((v_elabInstanceConstrained classes) globals) allDecls) ec0) sp) dtb__282) dtb__283) ctxParts))))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 864 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_zipMethodFields = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__284, dtb__285) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__286, dtb__287) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__284); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__286 }, ((v_zipMethodFields dtb__285) dtb__287)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 861 "Vuna/Compiler/Elab/Class.vuna"
let v_zipClassFields = (fun (cls : Elab_dTypes.t_DtClass) -> ((v_zipMethodFields (cls).Elab_dTypes.f_DtClass_dtClassMethods) (cls).Elab_dTypes.f_DtClass_dtClassFieldTys))

# 933 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instArgAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__288, dtb__289) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__288)) else ((v_instArgAt (mc0 - 1)) dtb__289))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 876 "Vuna/Compiler/Elab/Class.vuna"
let rec v_substInstParamsGo = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TIf (dtb__290, dtb__291, dtb__292) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__290)) (fun (c2 : Core_dTerm.t_Term) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__291)) (fun (th2 : Core_dTerm.t_Term) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__292)) (fun (el2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TIf (c2, th2, el2))))))))))
  | Core_dTerm.C_Term_TCase (dtb__293, dtb__294) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__293)) (fun (scrut2 : Core_dTerm.t_Term) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((v_substInstParamsAlt mc0) mc1) mc2)) dtb__294)) (fun (alts2 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TCase (scrut2, alts2))))))))
  | Core_dTerm.C_Term_TMk (dtb__295, dtb__296) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((v_substInstParamsPair mc0) mc1) mc2)) dtb__296)) (fun (cs2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TMk (dtb__295, cs2))))))
  | Core_dTerm.C_Term_TCon (dtb__297, dtb__298) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((v_substInstParamsPair mc0) mc1) mc2)) dtb__298)) (fun (cs2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TCon (dtb__297, cs2))))))
  | Core_dTerm.C_Term_TApp (dtb__299, dtb__300, dtb__301, dtb__302) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__299)) (fun (f2 : Core_dTerm.t_Term) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__300)) (fun (a2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TApp (f2, a2, dtb__301, dtb__302))))))))
  | Core_dTerm.C_Term_TLam (dtb__303, dtb__304, dtb__305, dtb__306, dtb__307) -> ((Base_dCheck.v_bind ((((v_substInstParamsSlot mc0) mc1) mc2) dtb__305)) (fun (slot2 : (Core_dTerm.t_LamMark, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) (mc2 + 1)) dtb__307)) (fun (body2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TLam (dtb__303, dtb__304, slot2, dtb__306, body2))))))))
  | Core_dTerm.C_Term_TPi (dtb__308, dtb__309, dtb__310, dtb__311, dtb__312) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__311)) (fun (dom2 : Core_dTerm.t_Term) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) (mc2 + 1)) dtb__312)) (fun (cod2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TPi (dtb__308, dtb__309, dtb__310, dom2, cod2))))))))
  | Core_dTerm.C_Term_TVar (dtb__313, dtb__314, dtb__315) -> (if (dtb__314 >= mc2) then (if ((dtb__314 - mc2) < mc0) then (match ((v_instArgAt ((mc0 - 1) - (dtb__314 - mc2))) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__316) -> (Base_dDiagnostic.C_Check_OkC ((((Core_dTerm.v_shift 0) mc2) dtb__316)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "substInstParams: instance head argument index out of range")
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiagnostic.C_Check_OkC (mc3))) else (Base_dDiagnostic.C_Check_OkC (mc3)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc3))
))
# 913 "Vuna/Compiler/Elab/Class.vuna"
and v_substInstParamsSlot = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : (Core_dTerm.t_LamMark, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__317) -> (match dtb__317 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__318; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__319; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__320 } -> ((Base_dCheck.v_bind ((((v_substInstParamsMaybe mc0) mc1) mc2) dtb__319)) (fun (bt2 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((v_substInstParamsMaybe mc0) mc1) (mc2 + 1)) dtb__320)) (fun (rt2 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__318; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))
# 920 "Vuna/Compiler/Elab/Class.vuna"
and v_substInstParamsMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__321) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__321)) (fun (t2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (t2))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))
# 925 "Vuna/Compiler/Elab/Class.vuna"
and v_substInstParamsPair = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (match mc3 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__322; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__323 } -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__322)) (fun (t2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = t2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__323 }))))
  | _ -> failwith "DT: impossible branch"
))
# 929 "Vuna/Compiler/Elab/Class.vuna"
and v_substInstParamsAlt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_CaseAlt) -> (match mc3 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__324; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__325; Core_dTerm.f_CaseAlt_caseAltBody = dtb__326 } -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__325))) dtb__326)) (fun (b2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__324; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__325; Core_dTerm.f_CaseAlt_caseAltBody = b2 }))))
  | _ -> failwith "DT: impossible branch"
))

# 873 "Vuna/Compiler/Elab/Class.vuna"
let v_substInstParams = (fun (args : Core_dTerm.t_Term B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((((v_substInstParamsGo (B_dData_dList.v_length args)) args) 0) t))

# 339 "Vuna/Compiler/Elab/Class.vuna"
let rec v_checkSuperClasses = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : string) (mc4 : Base_dLoc.t_Span) (mc5 : Core_dTerm.t_Term B_dData_dList.t_List) (mc6 : Core_dTerm.t_Term B_dData_dList.t_List) (mc7 : Elab_dTypes.t_Ec) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__327, dtb__328) -> ((Base_dCheck.v_bind ((v_substInstParams mc5) dtb__327)) (fun (s2 : Core_dTerm.t_Term) -> (let goal = ((Elab_dTypes.v_evalCtx mc1) (((Core_dTerm.v_shift 0) mc2) s2)) in (let nd_uscrut13 = (((((Elab_dDict.v_searchInstanceIn mc0) mc1) mc7) goal) mc4) in (match nd_uscrut13 with
  | Base_dDiagnostic.C_Check_OkC (dtb__329) -> (match dtb__329 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__330; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__331 } -> ((((((((v_checkSuperClasses mc0) mc1) mc2) mc3) mc4) mc5) dtb__328) dtb__331)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__332) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 mc4) (Base_dErrorCatalog_dElab.C_TcError_SuperclassNotSatisfied (mc3, (Core_dEval.v_showValue goal)))) mc3) (Core_dEval.v_showValue goal))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc7))
  | _ -> failwith "DT: impossible branch"
))

# 961 "Vuna/Compiler/Elab/Class.vuna"
let rec v_methodClausesGo = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__333, dtb__334) -> (match dtb__333 with
  | Frontend_dAst.C_Decl_DFun (dtb__335, dtb__336, dtb__337, dtb__338) -> (if ((v_sameMethodShort dtb__335) mc0) then (((v_methodClausesGo mc0) dtb__334) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__336; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__337 }, mc2))) else (((v_methodClausesGo mc0) dtb__334) mc2))
  | _ -> (((v_methodClausesGo mc0) dtb__334) mc2)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 958 "Vuna/Compiler/Elab/Class.vuna"
let v_methodClausesNamed = (fun (mname : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((v_methodClausesGo mname) decls) B_dData_dList.C_List_Nil))

# 1020 "Vuna/Compiler/Elab/Class.vuna"
let v_ctxDictDomEqual = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) depth) ((Elab_dTypes.v_forceVal ec) a)) ((Elab_dTypes.v_forceVal ec) b)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__339) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__340) -> false
  | _ -> failwith "DT: impossible branch"
))

# 1011 "Vuna/Compiler/Elab/Class.vuna"
let rec v_matchCtxDictIdxGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : Elab_dTypes.t_Ec) (mc4 : int) (mc5 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__341, dtb__342) -> (if (mc4 >= mc1) then B_dData_dMaybe.C_Maybe_Nothing else (match dtb__341 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__343; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__344 } -> (if ((((v_ctxDictDomEqual mc3) (Elab_dTypes.v_ctxDepth mc0)) (((Elab_dTypes.v_varTypeValue mc0) mc4) dtb__344)) mc2) then (B_dData_dMaybe.C_Maybe_Just (mc4)) else ((((((v_matchCtxDictIdxGo mc0) mc1) mc2) mc3) (mc4 + 1)) dtb__342))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1008 "Vuna/Compiler/Elab/Class.vuna"
let v_matchCtxDictIdx = (fun (ctx : Elab_dTypes.t_Ctx) (nCtx : int) (dom : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) -> ((((((v_matchCtxDictIdxGo ctx) nCtx) dom) ec) 0) (ctx).Elab_dTypes.f_Ctx_ctxItems))

# 992 "Vuna/Compiler/Elab/Class.vuna"
let rec v_solveCtxGoalsGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : int) (mc2 : Elab_dTypes.t_Ec) (mc3 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc5 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__345, dtb__346) -> (match dtb__345 with
  | { Elab_dTypes.f_Constraint_conId = dtb__347; Elab_dTypes.f_Constraint_conKind = dtb__348; Elab_dTypes.f_Constraint_conMeta = dtb__349; Elab_dTypes.f_Constraint_conDom = dtb__350; Elab_dTypes.f_Constraint_conSpan = dtb__351; Elab_dTypes.f_Constraint_conDepth = dtb__352 } -> (match ((Core_dTerm.v_metaLookup dtb__349) (Elab_dTypes.v_ecSolTbl mc2)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__353) -> ((((((v_solveCtxGoalsGo mc0) mc1) mc2) dtb__346) mc4) mc5)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((v_matchCtxDictIdx mc0) mc1) dtb__350) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_solveCtxGoalsGo mc0) mc1) mc2) dtb__346) (B_dData_dList.C_List__x58__x58_ (dtb__345, mc4))) mc5)
  | B_dData_dMaybe.C_Maybe_Just (dtb__354) -> (let k = ((mc1 - 1) - dtb__354) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl mc2)) (Elab_dTypes.v_ecSolsP mc2)) (Elab_dTypes.v_ctxDepth mc0)) dtb__349) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ((v_ctxDictName k), (((Elab_dTypes.v_ctxDepth mc0) - mc1) + k), B_dData_dList.C_List_Nil))))) with
  | Base_dDiagnostic.C_Check_OkC (dtb__355) -> ((((((v_solveCtxGoalsGo mc0) mc1) ((Elab_dTypes.v_ecPutSols mc2) (Core_dTerm.v_solsList dtb__355))) dtb__346) mc4) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__349; B_dData_dTuple.f_Tuple2_t2_u1 = k }, mc5)))
  | Base_dDiagnostic.C_Check_ErrC (dtb__356) -> ((((((v_solveCtxGoalsGo mc0) mc1) mc2) dtb__346) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dTypes.v_ecPutPending mc2) (B_dData_dList.v_reverse mc4)) }
  | _ -> failwith "DT: impossible branch"
))

# 989 "Vuna/Compiler/Elab/Class.vuna"
let v_solveCtxGoals = (fun (ctx : Elab_dTypes.t_Ctx) (nCtx : int) (_unTele : int) (ec : Elab_dTypes.t_Ec) (acc : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((v_solveCtxGoalsGo ctx) nCtx) ec) (Elab_dTypes.v_ecPendingList ec)) B_dData_dList.C_List_Nil) acc))

# 1029 "Vuna/Compiler/Elab/Class.vuna"
let rec v_applyCtxSubstsTo = (fun (mc0 : int) (mc1 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__357, dtb__358) -> (match dtb__357 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__359; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__360 } -> (((v_applyCtxSubstsTo mc0) dtb__358) ((((Core_dTerm.v_substMetaVar dtb__359) (v_ctxDictName dtb__360)) ((mc0 + dtb__360) + 1)) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1040 "Vuna/Compiler/Elab/Class.vuna"
let rec v_resolveRigidGoalsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Base_dLoc.t_Span) (mc3 : int) (mc4 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc5 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc6 : (int, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Elab_dTypes.t_Ec) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__361, dtb__362) -> (match dtb__361 with
  | { Elab_dTypes.f_Constraint_conId = dtb__363; Elab_dTypes.f_Constraint_conKind = dtb__364; Elab_dTypes.f_Constraint_conMeta = dtb__365; Elab_dTypes.f_Constraint_conDom = dtb__366; Elab_dTypes.f_Constraint_conSpan = dtb__367; Elab_dTypes.f_Constraint_conDepth = dtb__368 } -> (if (dtb__363 < mc3) then ((((((((v_resolveRigidGoalsGo mc0) mc1) mc2) mc3) dtb__362) (B_dData_dList.C_List__x58__x58_ (dtb__361, mc5))) mc6) mc7) else (if ((Elab_dDict.v_isRigidDictArg mc7) dtb__366) then (let nd_uscrut17 = (((((Elab_dDict.v_searchInstanceIn mc0) mc1) mc7) dtb__366) mc2) in (match nd_uscrut17 with
  | Base_dDiagnostic.C_Check_OkC (dtb__369) -> (match dtb__369 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__370; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__371 } -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl dtb__371)) (Elab_dTypes.v_ecSolsP dtb__371)) (Elab_dTypes.v_ctxDepth mc1)) dtb__365) B_dData_dList.C_List_Nil) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc1)) dtb__370)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__372) -> ((((((((v_resolveRigidGoalsGo mc0) mc1) mc2) mc3) dtb__362) mc5) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__365; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__370 }, mc6))) ((Elab_dTypes.v_ecPutSols dtb__371) (Core_dTerm.v_solsList dtb__372)))
  | Base_dDiagnostic.C_Check_ErrC (dtb__373) -> ((((((((v_resolveRigidGoalsGo mc0) mc1) mc2) mc3) dtb__362) (B_dData_dList.C_List__x58__x58_ (dtb__361, mc5))) mc6) dtb__371)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__374) -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_InstanceContextMissing ((Core_dEval.v_showValue dtb__366)))) (Core_dEval.v_showValue dtb__366))
  | _ -> failwith "DT: impossible branch"
)) else ((((((((v_resolveRigidGoalsGo mc0) mc1) mc2) mc3) dtb__362) (B_dData_dList.C_List__x58__x58_ (dtb__361, mc5))) mc6) mc7)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc6); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dTypes.v_ecPutPending mc7) (B_dData_dList.v_reverse mc5)) }))
  | _ -> failwith "DT: impossible branch"
))

# 1036 "Vuna/Compiler/Elab/Class.vuna"
let v_resolveRigidGoals = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (sp : Base_dLoc.t_Span) (minCid : int) (goals : Elab_dTypes.t_Constraint B_dData_dList.t_List) (acc : (int, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((((((v_resolveRigidGoalsGo globals) ctx) sp) minCid) goals) B_dData_dList.C_List_Nil) acc) ec))

# 1069 "Vuna/Compiler/Elab/Class.vuna"
let rec v_substMetaTermGo = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TIf (dtb__375, dtb__376, dtb__377) -> (Core_dTerm.C_Term_TIf (((((v_substMetaTermGo mc0) mc1) mc2) dtb__375), ((((v_substMetaTermGo mc0) mc1) mc2) dtb__376), ((((v_substMetaTermGo mc0) mc1) mc2) dtb__377)))
  | Core_dTerm.C_Term_TCase (dtb__378, dtb__379) -> (Core_dTerm.C_Term_TCase (((((v_substMetaTermGo mc0) mc1) mc2) dtb__378), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> ((((v_substMetaTermAlt mc0) mc1) mc2) alt))) dtb__379)))
  | Core_dTerm.C_Term_TRecord (dtb__380, dtb__381) -> (Core_dTerm.C_Term_TRecord (dtb__380, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetaTermGo mc0) mc1) mc2) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__381)))
  | Core_dTerm.C_Term_TMk (dtb__382, dtb__383) -> (Core_dTerm.C_Term_TMk (dtb__382, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetaTermGo mc0) mc1) mc2) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__383)))
  | Core_dTerm.C_Term_TCon (dtb__384, dtb__385) -> (Core_dTerm.C_Term_TCon (dtb__384, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetaTermGo mc0) mc1) mc2) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__385)))
  | Core_dTerm.C_Term_TApp (dtb__386, dtb__387, dtb__388, dtb__389) -> (Core_dTerm.C_Term_TApp (((((v_substMetaTermGo mc0) mc1) mc2) dtb__386), ((((v_substMetaTermGo mc0) mc1) mc2) dtb__387), dtb__388, dtb__389))
  | Core_dTerm.C_Term_TLam (dtb__390, dtb__391, dtb__392, dtb__393, dtb__394) -> (let slot2 = (let nd_uscrut9 = dtb__392 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__395) -> (match dtb__395 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__396; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__397; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__398 } -> (let bt2 = (match dtb__397 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__400) -> (B_dData_dMaybe.C_Maybe_Just (((((v_substMetaTermGo mc0) mc1) mc2) dtb__400)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__398 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__399) -> (B_dData_dMaybe.C_Maybe_Just (((((v_substMetaTermGo mc0) mc1) (mc2 + 1)) dtb__399)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__396; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__390, dtb__391, slot2, dtb__393, ((((v_substMetaTermGo mc0) mc1) (mc2 + 1)) dtb__394))))
  | Core_dTerm.C_Term_TPi (dtb__401, dtb__402, dtb__403, dtb__404, dtb__405) -> (Core_dTerm.C_Term_TPi (dtb__401, dtb__402, dtb__403, ((((v_substMetaTermGo mc0) mc1) mc2) dtb__404), ((((v_substMetaTermGo mc0) mc1) (mc2 + 1)) dtb__405)))
  | Core_dTerm.C_Term_TMeta (dtb__406) -> (if (dtb__406 = mc0) then (((Core_dTerm.v_shift 0) mc2) mc1) else mc3)
  | _ -> mc3
))
# 1107 "Vuna/Compiler/Elab/Class.vuna"
and v_substMetaTermAlt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) (mc2 : int) (mc3 : Core_dTerm.t_CaseAlt) -> (match mc3 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__407; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__408; Core_dTerm.f_CaseAlt_caseAltBody = dtb__409 } -> { Core_dTerm.f_CaseAlt_caseAltName = dtb__407; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__408; Core_dTerm.f_CaseAlt_caseAltBody = ((((v_substMetaTermGo mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__408))) dtb__409) }
  | _ -> failwith "DT: impossible branch"
))

# 1066 "Vuna/Compiler/Elab/Class.vuna"
let v_substMetaTerm = (fun (m : int) (rep : Core_dTerm.t_Term) (t : Core_dTerm.t_Term) -> ((((v_substMetaTermGo m) rep) 0) t))

# 1061 "Vuna/Compiler/Elab/Class.vuna"
let rec v_applyTermSubstsTo = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__410, dtb__411) -> (match dtb__410 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__412; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__413 } -> (((v_applyTermSubstsTo mc0) dtb__411) (((v_substMetaTerm dtb__412) dtb__413) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1111 "Vuna/Compiler/Elab/Class.vuna"
let v_clauseSpanOf = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__414, dtb__415) -> (Frontend_dAst.v_exprSpan (B_dData_dTuple_dOps.v_secondOf dtb__414))
  | B_dData_dList.C_List_Nil -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 1134 "Vuna/Compiler/Elab/Class.vuna"
let v_literalClassArg = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VFloat (dtb__416) -> true
  | Core_dTerm.C_Value_VBool (dtb__417) -> true
  | Core_dTerm.C_Value_VNat (dtb__418) -> true
  | Core_dTerm.C_Value_VInt (dtb__419) -> true
  | Core_dTerm.C_Value_VStr (dtb__420) -> true
  | _ -> false
))

# 1142 "Vuna/Compiler/Elab/Class.vuna"
let v_liftableDictDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> ((B_dData_dList.v_length ((B_dData_dList.v_filter v_literalClassArg) ((Elab_dDict.v_dictClassArgs ec) dom))) = 0))

# 1170 "Vuna/Compiler/Elab/Class.vuna"
let v_domainsEqual = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) 0) a) b) with
  | Base_dDiagnostic.C_Check_OkC (dtb__421) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__422) -> false
  | _ -> failwith "DT: impossible branch"
))

# 1162 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_addDictGoalGroup = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : t_DictGoalGroup B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__423, dtb__424) -> (match dtb__423 with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__425; f_DictGoalGroup_dictGoalGroupDom = dtb__426; f_DictGoalGroup_dictGoalGroupExtras = dtb__427 } -> (if (((v_domainsEqual mc0) dtb__426) mc2) then (B_dData_dList.C_List__x58__x58_ ({ f_DictGoalGroup_dictGoalGroupRep = dtb__425; f_DictGoalGroup_dictGoalGroupDom = dtb__426; f_DictGoalGroup_dictGoalGroupExtras = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__427)) }, dtb__424)) else (B_dData_dList.C_List__x58__x58_ ({ f_DictGoalGroup_dictGoalGroupRep = dtb__425; f_DictGoalGroup_dictGoalGroupDom = dtb__426; f_DictGoalGroup_dictGoalGroupExtras = dtb__427 }, ((((v_addDictGoalGroup mc0) mc1) mc2) dtb__424))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ f_DictGoalGroup_dictGoalGroupRep = mc1; f_DictGoalGroup_dictGoalGroupDom = mc2; f_DictGoalGroup_dictGoalGroupExtras = B_dData_dList.C_List_Nil }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1147 "Vuna/Compiler/Elab/Class.vuna"
let rec v_freeDictGoalsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc3 : t_DictGoalGroup B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__428, dtb__429) -> (match dtb__428 with
  | { Elab_dTypes.f_Constraint_conId = dtb__430; Elab_dTypes.f_Constraint_conKind = dtb__431; Elab_dTypes.f_Constraint_conMeta = dtb__432; Elab_dTypes.f_Constraint_conDom = dtb__433; Elab_dTypes.f_Constraint_conSpan = dtb__434; Elab_dTypes.f_Constraint_conDepth = dtb__435 } -> (if (if (if (dtb__430 >= mc0) then ((Elab_dDict.v_isRigidDictArg mc1) dtb__433) else false) then ((v_liftableDictDomain mc1) dtb__433) else false) then (match ((Core_dTerm.v_metaLookup dtb__432) (Elab_dTypes.v_ecSolTbl mc1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__436) -> ((((v_freeDictGoalsGo mc0) mc1) dtb__429) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_freeDictGoalsGo mc0) mc1) dtb__429) ((((v_addDictGoalGroup mc1) dtb__432) dtb__433) mc3))
  | _ -> failwith "DT: impossible branch"
) else ((((v_freeDictGoalsGo mc0) mc1) dtb__429) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 1129 "Vuna/Compiler/Elab/Class.vuna"
let v_freeDictGoals = (fun (minCid : int) (ec : Elab_dTypes.t_Ec) -> ((((v_freeDictGoalsGo minCid) ec) (Elab_dTypes.v_ecPendingList ec)) B_dData_dList.C_List_Nil))

# 1181 "Vuna/Compiler/Elab/Class.vuna"
let v_solveLiftedMeta = (fun (ec : Elab_dTypes.t_Ec) (name : string) (level : int) (m : int) -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (level + 1)) m) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (name, level, B_dData_dList.C_List_Nil))))) with
  | Base_dDiagnostic.C_Check_OkC (dtb__437) -> ((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__437))
  | Base_dDiagnostic.C_Check_ErrC (dtb__438) -> ec
  | _ -> failwith "DT: impossible branch"
))

# 1188 "Vuna/Compiler/Elab/Class.vuna"
let rec v_solveLiftedMetas = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : int) (mc3 : int B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__439, dtb__440) -> ((((v_solveLiftedMetas ((((v_solveLiftedMeta mc0) mc1) mc2) dtb__439)) mc1) mc2) dtb__440)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1210 "Vuna/Compiler/Elab/Class.vuna"
let v_dictAnchor = (fun (ty : Core_dTerm.t_Term) -> ((Elab_dMeta.v_maxInt 1) (Elab_dMeta.v_leadingImplicitCount ty)))

# 1219 "Vuna/Compiler/Elab/Class.vuna"
let rec v_planDictBindersGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : t_DictGoalGroup B_dData_dList.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__441, dtb__442) -> (match dtb__441 with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__443; f_DictGoalGroup_dictGoalGroupDom = dtb__444; f_DictGoalGroup_dictGoalGroupExtras = dtb__445 } -> (let level = (mc0 + ((mc4 - 1) - mc3)) in (let dName = (Frontend_dReserved.v_dictBinderName mc3) in (let dp = { f_DictPlan_dpName = dName; f_DictPlan_dpLevel = level; f_DictPlan_dpDom = ((((Core_dEval.v_substSolvedMetasAtTblWith (Elab_dMeta.v_argRigsOfEc mc1)) (Elab_dTypes.v_ecSolTbl mc1)) level) (((Core_dEval.v_quoteWith (Elab_dMeta.v_argRigsOfEc mc1)) level) dtb__444)); f_DictPlan_dpMetas = (B_dData_dList.C_List__x58__x58_ (dtb__443, dtb__445)) } in (let next = (((((v_planDictBindersGo mc0) ((((v_solveLiftedMetas mc1) dName) level) (B_dData_dList.C_List__x58__x58_ (dtb__443, dtb__445)))) dtb__442) (mc3 + 1)) mc4) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dp, (B_dData_dTuple_dOps.v_firstOf next))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf next) }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1216 "Vuna/Compiler/Elab/Class.vuna"
let v_planDictBinders = (fun (anchor : int) (ec : Elab_dTypes.t_Ec) (groups : t_DictGoalGroup B_dData_dList.t_List) -> (((((v_planDictBindersGo anchor) ec) groups) 0) (B_dData_dList.v_length groups)))

# 1240 "Vuna/Compiler/Elab/Class.vuna"
let v_dictPlanPi = (fun (mc0 : t_DictPlan) -> (match mc0 with
  | { f_DictPlan_dpName = dtb__446; f_DictPlan_dpLevel = dtb__447; f_DictPlan_dpDom = dtb__448; f_DictPlan_dpMetas = dtb__449 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__446; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__448 }
  | _ -> failwith "DT: impossible branch"
))

# 1243 "Vuna/Compiler/Elab/Class.vuna"
let v_dictPlanName = (fun (mc0 : t_DictPlan) -> (match mc0 with
  | { f_DictPlan_dpName = dtb__450; f_DictPlan_dpLevel = dtb__451; f_DictPlan_dpDom = dtb__452; f_DictPlan_dpMetas = dtb__453 } -> dtb__450
  | _ -> failwith "DT: impossible branch"
))

# 1260 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_wrapDictPisGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__454, dtb__455) -> (match dtb__454 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__456; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__457 } -> (Core_dTerm.C_Term_TPi (dtb__456, true, Core_dTerm.C_Rig_RigOmega, dtb__457, ((v_wrapDictPisGo dtb__455) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1257 "Vuna/Compiler/Elab/Class.vuna"
let v_wrapDictPis = (fun (dicts : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((v_wrapDictPisGo dicts) (((Core_dTerm.v_shift 0) (B_dData_dList.v_length dicts)) t)))

# 1246 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_insertPisAfter = (fun (n : int) (dicts : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (n <= 0) then ((v_wrapDictPis dicts) t) else (match t with
  | Core_dTerm.C_Term_TPi (dtb__458, dtb__459, dtb__460, dtb__461, dtb__462) -> (Core_dTerm.C_Term_TPi (dtb__458, dtb__459, dtb__460, dtb__461, (((v_insertPisAfter (n - 1)) dicts) dtb__462)))
  | _ -> ((v_wrapDictPis dicts) t)
)))

# 1237 "Vuna/Compiler/Elab/Class.vuna"
let v_insertDictPis = (fun (anchor : int) (plans : t_DictPlan B_dData_dList.t_List) (ty : Core_dTerm.t_Term) -> (((v_insertPisAfter anchor) ((B_dData_dList.v_map v_dictPlanPi) plans)) ty))

# 1280 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_wrapDictLamsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__463, dtb__464) -> (Core_dTerm.C_Term_TLam (dtb__463, Core_dTerm.C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, ((v_wrapDictLamsGo dtb__464) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1277 "Vuna/Compiler/Elab/Class.vuna"
let v_wrapDictLams = (fun (names : string B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((v_wrapDictLamsGo names) (((Core_dTerm.v_shift 0) (B_dData_dList.v_length names)) t)))

# 1268 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_insertLamsAfter = (fun (n : int) (names : string B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (n <= 0) then ((v_wrapDictLams names) t) else (match t with
  | Core_dTerm.C_Term_TLam (dtb__465, dtb__466, dtb__467, dtb__468, dtb__469) -> (Core_dTerm.C_Term_TLam (dtb__465, dtb__466, dtb__467, dtb__468, (((v_insertLamsAfter (n - 1)) names) dtb__469)))
  | _ -> ((v_wrapDictLams names) t)
)))

# 1265 "Vuna/Compiler/Elab/Class.vuna"
let v_insertDictLams = (fun (anchor : int) (plans : t_DictPlan B_dData_dList.t_List) (body : Core_dTerm.t_Term) -> (((v_insertLamsAfter anchor) ((B_dData_dList.v_map v_dictPlanName) plans)) body))

# 1290 "Vuna/Compiler/Elab/Class.vuna"
let rec v_substMetaVarList = (fun (mc0 : string) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : Core_dTerm.t_Term) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__470, dtb__471) -> ((((v_substMetaVarList mc0) mc1) dtb__471) ((((Core_dTerm.v_substMetaVar dtb__470) mc0) mc1) mc3))
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 1285 "Vuna/Compiler/Elab/Class.vuna"
let rec v_substPlannedMetas = (fun (mc0 : t_DictPlan B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__472, dtb__473) -> (match dtb__472 with
  | { f_DictPlan_dpName = dtb__474; f_DictPlan_dpLevel = dtb__475; f_DictPlan_dpDom = dtb__476; f_DictPlan_dpMetas = dtb__477 } -> ((v_substPlannedMetas dtb__473) ((((v_substMetaVarList dtb__474) (dtb__475 + 1)) dtb__477) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1331 "Vuna/Compiler/Elab/Class.vuna"
let v_injectBudgetFor = (fun (t : Core_dTerm.t_Term) -> (64 + (4 * (Core_dTerm.v_termSize t))))

# 1334 "Vuna/Compiler/Elab/Class.vuna"
let v_altBudgetFor = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__478; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__479; Core_dTerm.f_CaseAlt_caseAltBody = dtb__480 } -> ((v_injectBudgetFor dtb__480) + (B_dData_dList.v_length dtb__479))
  | _ -> failwith "DT: impossible branch"
))

# 1398 "Vuna/Compiler/Elab/Class.vuna"
let rec v_spineSize = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__481, dtb__482) -> ((Core_dTerm.v_termSize (B_dData_dTuple_dOps.v_firstOf dtb__481)) + (v_spineSize dtb__482))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1411 "Vuna/Compiler/Elab/Class.vuna"
let v_insertArgAt = (fun (n : int) x xs -> ((B_dData_dList.v_append ((B_dData_dList.v_append ((B_dData_dList.v_take n) xs)) (B_dData_dList.C_List__x58__x58_ (x, B_dData_dList.C_List_Nil)))) ((B_dData_dList.v_drop n) xs)))

# 1337 "Vuna/Compiler/Elab/Class.vuna"
let rec v_injectDictGoFuel = (fun (fuel : int) (defName : string) (dName : string) (appPos : int) (depth : int) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then t else (match t with
  | Core_dTerm.C_Term_TLam (dtb__483, dtb__484, dtb__485, dtb__486, dtb__487) -> (let slot2 = (let nd_uscrut11 = dtb__485 in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__488) -> (match dtb__488 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__489; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__490; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__491 } -> (let bt2 = (match dtb__490 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__493) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__493)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__491 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__492) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) (depth + 1)) dtb__492)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__489; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__483, dtb__484, slot2, dtb__486, ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) (depth + 1)) dtb__487))))
  | Core_dTerm.C_Term_TPi (dtb__494, dtb__495, dtb__496, dtb__497, dtb__498) -> (Core_dTerm.C_Term_TPi (dtb__494, dtb__495, dtb__496, ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__497), ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) (depth + 1)) dtb__498)))
  | Core_dTerm.C_Term_TApp (dtb__499, dtb__500, dtb__501, dtb__502) -> (let nd_uscrut10 = (Elab_dTypes.v_flattenTaggedApp t) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TApp (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__499), ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__500), dtb__501, dtb__502))
  | B_dData_dMaybe.C_Maybe_Just (dtb__503) -> (match dtb__503 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__504; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__505 } -> (((((((v_rewriteTaggedSpineFuel (fuel - 1)) defName) dName) appPos) depth) dtb__504) dtb__505)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TCon (dtb__506, dtb__507) -> (Core_dTerm.C_Term_TCon (dtb__506, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__507)))
  | Core_dTerm.C_Term_TMk (dtb__508, dtb__509) -> (Core_dTerm.C_Term_TMk (dtb__508, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__509)))
  | Core_dTerm.C_Term_TRecord (dtb__510, dtb__511) -> (Core_dTerm.C_Term_TRecord (dtb__510, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__511)))
  | Core_dTerm.C_Term_TCase (dtb__512, dtb__513) -> (Core_dTerm.C_Term_TCase (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__512), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> ((((((v_injectAltGoFuel (fuel - 1)) defName) dName) appPos) depth) alt))) dtb__513)))
  | Core_dTerm.C_Term_TIf (dtb__514, dtb__515, dtb__516) -> (Core_dTerm.C_Term_TIf (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__514), ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__515), ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__516)))
  | Core_dTerm.C_Term_TVar (dtb__517, dtb__518, dtb__519) -> t
  | Core_dTerm.C_Term_TMeta (dtb__520) -> t
  | Core_dTerm.C_Term_TGlobal (dtb__521) -> t
  | Core_dTerm.C_Term_TType (dtb__522) -> t
  | Core_dTerm.C_Term_TProj (dtb__523, dtb__524, dtb__525, dtb__526, dtb__527) -> t
  | Core_dTerm.C_Term_TRecUpd (dtb__528, dtb__529, dtb__530, dtb__531, dtb__532) -> t
  | Core_dTerm.C_Term_TInt (dtb__533) -> t
  | Core_dTerm.C_Term_TNat (dtb__534) -> t
  | Core_dTerm.C_Term_TStr (dtb__535) -> t
  | Core_dTerm.C_Term_TBool (dtb__536) -> t
  | Core_dTerm.C_Term_TFloat (dtb__537) -> t
  | _ -> failwith "DT: impossible branch"
)))
# 1386 "Vuna/Compiler/Elab/Class.vuna"
and v_injectAltGoFuel = (fun (fuel : int) (defName : string) (dName : string) (appPos : int) (depth : int) (alt : Core_dTerm.t_CaseAlt) -> (if (fuel <= 0) then alt else (match alt with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__538; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__539; Core_dTerm.f_CaseAlt_caseAltBody = dtb__540 } -> { Core_dTerm.f_CaseAlt_caseAltName = dtb__538; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__539; Core_dTerm.f_CaseAlt_caseAltBody = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) (depth + (B_dData_dList.v_length dtb__539))) dtb__540) }
  | _ -> failwith "DT: impossible branch"
)))
# 1402 "Vuna/Compiler/Elab/Class.vuna"
and v_rewriteTaggedSpineFuel = (fun (fuel : int) (defName : string) (dName : string) (appPos : int) (depth : int) (g : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then (Core_dTerm.C_Term_TGlobal (g)) else (let args2 = ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) args) in (if (if (if (g = defName) then ((B_dData_dList.v_length args2) > appPos) else false) then (depth > appPos) else false) then ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (g))) (((v_insertArgAt appPos) { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (dName, ((depth - appPos) - 1), { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }) args2)) else ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (g))) args2)))))

# 1325 "Vuna/Compiler/Elab/Class.vuna"
let v_injectDictGo = (fun (defName : string) (dName : string) (appPos : int) (depth : int) (t : Core_dTerm.t_Term) -> ((((((v_injectDictGoFuel (v_injectBudgetFor t)) defName) dName) appPos) depth) t))

# 1322 "Vuna/Compiler/Elab/Class.vuna"
let v_insertDictCalls = (fun (defName : string) (dName : string) (appPos : int) (t : Core_dTerm.t_Term) -> (((((v_injectDictGo defName) dName) appPos) 0) t))

# 1296 "Vuna/Compiler/Elab/Class.vuna"
let rec v_insertPlannedCalls = (fun (mc0 : string) (mc1 : t_DictPlan B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__541, dtb__542) -> (match dtb__541 with
  | { f_DictPlan_dpName = dtb__543; f_DictPlan_dpLevel = dtb__544; f_DictPlan_dpDom = dtb__545; f_DictPlan_dpMetas = dtb__546 } -> (((v_insertPlannedCalls mc0) dtb__542) ((((v_insertDictCalls mc0) dtb__543) dtb__544) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1302 "Vuna/Compiler/Elab/Class.vuna"
let v_liftFreeDictGoals = (fun (defName : string) (minCid : int) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Term) (body : Core_dTerm.t_Term) -> (match (Elab_dTypes.v_ecPendingList ec) with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple3_t3_u0 = ty; B_dData_dTuple.f_Tuple3_t3_u1 = body; B_dData_dTuple.f_Tuple3_t3_u2 = ec }
  | _ -> (let anchor = (v_dictAnchor ty) in (let planned = (((v_planDictBinders anchor) ec) ((v_freeDictGoals minCid) ec)) in (let plans = (B_dData_dTuple_dOps.v_firstOf planned) in (let outerFirst = (B_dData_dList.v_reverse plans) in (let ty2 = (((v_insertDictPis anchor) outerFirst) ty) in (let body1 = (((v_insertDictLams anchor) outerFirst) body) in (let body2 = ((v_substPlannedMetas plans) body1) in (let body3 = (((v_insertPlannedCalls defName) outerFirst) body2) in { B_dData_dTuple.f_Tuple3_t3_u0 = ty2; B_dData_dTuple.f_Tuple3_t3_u1 = body3; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf planned) }))))))))
))

# 1382 "Vuna/Compiler/Elab/Class.vuna"
let v_injectAltGo = (fun (defName : string) (dName : string) (appPos : int) (depth : int) (alt : Core_dTerm.t_CaseAlt) -> ((((((v_injectAltGoFuel (v_altBudgetFor alt)) defName) dName) appPos) depth) alt))

# 1394 "Vuna/Compiler/Elab/Class.vuna"
let v_rewriteTaggedSpine = (fun (defName : string) (dName : string) (appPos : int) (depth : int) (g : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((((v_rewriteTaggedSpineFuel (64 + (4 * (v_spineSize args)))) defName) dName) appPos) depth) g) args))

# 1415 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_replaceGlobalType = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__547, dtb__548) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__547) = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__548)) else (B_dData_dList.C_List__x58__x58_ (dtb__547, (((v_replaceGlobalType mc0) mc1) dtb__548))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1421 "Vuna/Compiler/Elab/Class.vuna"
let rec v_foldlAddInst = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__549, dtb__550) -> ((v_foldlAddInst ((Elab_dTypes.v_ecAddInst mc0) dtb__549)) dtb__550)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1507 "Vuna/Compiler/Elab/Class.vuna"
let v_defBodyOf = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((Core_dTerm.v_defLookup name) defs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__551) -> (Base_dDiagnostic.C_Check_OkC (dtb__551))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal ("instance body missing for " ^ name))
  | _ -> failwith "DT: impossible branch"
))

# 1517 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabClassesGo = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ec) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc6 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__552, dtb__553) -> ((Base_dCheck.v_bind (((v_elabClass mc1) mc2) dtb__552)) (fun (p : (Elab_dTypes.t_DtData, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_DtClass, (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple5) -> (match p with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__554; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__555; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__556; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__557; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__558 } -> (((((((v_elabClassesGo dtb__553) ((B_dData_dList.v_append mc1) dtb__555)) dtb__558) (B_dData_dList.C_List__x58__x58_ (dtb__554, mc3))) ((B_dData_dList.v_append dtb__555) mc4)) (B_dData_dList.C_List__x58__x58_ (dtb__556, mc5))) ((B_dData_dList.v_append dtb__557) mc6))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple5_t5_u0 = (B_dData_dList.v_reverse mc3); B_dData_dTuple.f_Tuple5_t5_u1 = (B_dData_dList.v_reverse mc4); B_dData_dTuple.f_Tuple5_t5_u2 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple5_t5_u3 = (B_dData_dList.v_reverse mc6); B_dData_dTuple.f_Tuple5_t5_u4 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 1514 "Vuna/Compiler/Elab/Class.vuna"
let v_elabClasses = (fun (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (((((((v_elabClassesGo decls) globals) ec) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 1558 "Vuna/Compiler/Elab/Class.vuna"
let rec v_spanOfName = (fun (mc0 : string) (mc1 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__559, dtb__560) -> (match dtb__559 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__561; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__562 } -> (if (dtb__561 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__562)) else ((v_spanOfName mc0) dtb__560))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1562 "Vuna/Compiler/Elab/Class.vuna"
let v_defTypeOfTbl = (fun (tbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__563) -> (Base_dDiagnostic.C_Check_OkC (dtb__563))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal ("generated definition has no type: " ^ name))
  | _ -> failwith "DT: impossible branch"
))

# 1500 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instanceDefsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (mc2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__564, dtb__565) -> ((Base_dCheck.v_bind ((v_defTypeOfTbl mc2) (B_dData_dTuple_dOps.v_firstOf dtb__564))) (fun (ty : Core_dTerm.t_Term) -> ((Base_dCheck.v_bind ((v_defBodyOf mc3) (B_dData_dTuple_dOps.v_firstOf dtb__564))) (fun (body : Core_dTerm.t_Term) -> ((((((v_instanceDefsGo mc0) mc1) mc2) mc3) dtb__565) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtDef ((B_dData_dTuple_dOps.v_firstOf dtb__564), ty, ((Elab_dDict.v_substDictTerm mc0) body), mc1)), mc5)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc5)))
  | _ -> failwith "DT: impossible branch"
))

# 1496 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceDefsOf = (fun (_uecBefore : Elab_dTypes.t_Ec) (ecAfter : Elab_dTypes.t_Ec) (srcSpan : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (gs : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((v_instanceDefsGo ecAfter) srcSpan) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) gs)) (Elab_dTypes.v_ecDefTbl ecAfter)) gs) B_dData_dList.C_List_Nil))

# 1548 "Vuna/Compiler/Elab/Class.vuna"
let rec v_extraDefsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__566, dtb__567) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dTuple_dOps.v_firstOf dtb__566)) mc1) then (((((v_extraDefsGo mc0) mc1) mc2) dtb__567) mc4) else ((Base_dCheck.v_bind ((v_defTypeOfTbl mc0) (B_dData_dTuple_dOps.v_firstOf dtb__566))) (fun (ty : Core_dTerm.t_Term) -> (((((v_extraDefsGo mc0) mc1) mc2) dtb__567) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtDef ((B_dData_dTuple_dOps.v_firstOf dtb__566), ty, (B_dData_dTuple_dOps.v_secondOf dtb__566), ((v_spanOfName (B_dData_dTuple_dOps.v_firstOf dtb__566)) mc2))), mc4))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc4)))
  | _ -> failwith "DT: impossible branch"
))

# 1544 "Vuna/Compiler/Elab/Class.vuna"
let v_extraDefsOf = (fun (_uglobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (srcSpans : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sourceDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (((((v_extraDefsGo (Elab_dTypes.v_ecGlobalsTbl ec)) (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) sourceDefs))) srcSpans) (Elab_dTypes.v_ecDefs ec)) B_dData_dList.C_List_Nil))

# 1579 "Vuna/Compiler/Elab/Class.vuna"
let rec v_bindDictBinderFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (rig : Core_dTerm.t_Rig) (name : string) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let lvl = (Elab_dTypes.v_ctxDepth ctx) in (let v = ((Elab_dMeta.v_freshVarValue name) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) dom) ctx) in (let expected2 = ((Core_dEval.v_applyClosure clo) v) in ((Base_dCheck.v_bind ((((((((v_checkBindersFuel (fuel - 1)) globals) ctx2) ec) pats) body) expected2) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__568; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__569 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, dtb__568)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__569 }))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 1596 "Vuna/Compiler/Elab/Class.vuna"
and v_bindIndexBinderFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (rig : Core_dTerm.t_Rig) (name : string) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let lvl = (Elab_dTypes.v_ctxDepth ctx) in (let v = ((Elab_dMeta.v_freshVarValue name) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) dom) ctx) in (let expected2 = ((Core_dEval.v_applyClosure clo) v) in ((Base_dCheck.v_bind ((((((((v_checkBindersFuel (fuel - 1)) globals) ctx2) ec) pats) body) expected2) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__570; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__571 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, dtb__570)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__571 }))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 1616 "Vuna/Compiler/Elab/Class.vuna"
and v_checkBodyAtEndFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VPi (dtb__572, dtb__573, dtb__574, dtb__575, dtb__576) -> (if dtb__573 then (if ((Elab_dDict.v_isDictDomain ec) dtb__575) then (((((((((((v_bindDictBinderFuel (fuel - 1)) globals) ctx) ec) dtb__574) dtb__572) dtb__575) dtb__576) B_dData_dList.C_List_Nil) body) sp) else (if (((Elab_dMeta.v_isImplicitDomain ctx) ec) dtb__575) then (((((((((((v_bindIndexBinderFuel (fuel - 1)) globals) ctx) ec) dtb__574) dtb__572) dtb__575) dtb__576) B_dData_dList.C_List_Nil) body) sp) else ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind))) else ((Base_dCheck.v_bind (((((Elab_dTerm.v_checkE globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((((Elab_dDict.v_resolveRowGoalsCtx globals) ctx) (B_dData_dTuple_dOps.v_secondOf p)) sp)) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 })))))))
  | _ -> ((Base_dCheck.v_bind (((((Elab_dTerm.v_checkE globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((((Elab_dDict.v_resolveRowGoalsCtx globals) ctx) (B_dData_dTuple_dOps.v_secondOf p)) sp)) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))))
)))
# 1625 "Vuna/Compiler/Elab/Class.vuna"
and v_checkBindersFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dLoc.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__577, dtb__578) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let forced = ((Elab_dTypes.v_forceVal mc3) mc6) in (match forced with
  | Core_dTerm.C_Value_VPi (dtb__579, dtb__580, dtb__581, dtb__582, dtb__583) -> (if dtb__580 then (if ((Elab_dDict.v_isDictDomain mc3) dtb__582) then (((((((((((v_bindDictBinderFuel (mc0 - 1)) mc1) mc2) mc3) dtb__581) dtb__579) dtb__582) dtb__583) (B_dData_dList.C_List__x58__x58_ (dtb__577, dtb__578))) mc5) mc7) else (if (((Elab_dMeta.v_isImplicitDomain mc2) mc3) dtb__582) then (((((((((((v_bindIndexBinderFuel (mc0 - 1)) mc1) mc2) mc3) dtb__581) dtb__579) dtb__582) dtb__583) (B_dData_dList.C_List__x58__x58_ (dtb__577, dtb__578))) mc5) mc7) else ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind))) else (match dtb__577 with
  | Frontend_dAst.C_Pat_PVar (dtb__584, dtb__585) -> ((((((((((((v_bindOnePatternFuel (mc0 - 1)) mc1) mc2) mc3) dtb__581) dtb__584) dtb__578) mc5) dtb__582) dtb__583) ((Base_dLoc.v_spanAtName dtb__584) (Frontend_dAst.v_nodeRefSpan dtb__585))) mc7)
  | Frontend_dAst.C_Pat_PWild (dtb__586) -> ((((((((((((v_bindOnePatternFuel (mc0 - 1)) mc1) mc2) mc3) dtb__581) "_") dtb__578) mc5) dtb__582) dtb__583) (Frontend_dAst.v_nodeRefSpan dtb__586)) mc7)
  | Frontend_dAst.C_Pat_PAs (dtb__587, dtb__588, dtb__589) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__577)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | Frontend_dAst.C_Pat_PCon (dtb__590, dtb__591, dtb__592) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__577)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | Frontend_dAst.C_Pat_PInt (dtb__593, dtb__594) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__577)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | Frontend_dAst.C_Pat_PStr (dtb__595, dtb__596) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__577)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | Frontend_dAst.C_Pat_PRecord (dtb__597, dtb__598, dtb__599) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__577)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_DefMoreParams)
)))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let forced = ((Elab_dTypes.v_forceVal mc3) mc6) in (match forced with
  | Core_dTerm.C_Value_VPi (dtb__600, dtb__601, dtb__602, dtb__603, dtb__604) -> (if dtb__601 then (if ((Elab_dDict.v_isDictDomain mc3) dtb__603) then (((((((((((v_bindDictBinderFuel (mc0 - 1)) mc1) mc2) mc3) dtb__602) dtb__600) dtb__603) dtb__604) B_dData_dList.C_List_Nil) mc5) mc7) else (if (((Elab_dMeta.v_isImplicitDomain mc2) mc3) dtb__603) then (((((((((((v_bindIndexBinderFuel (mc0 - 1)) mc1) mc2) mc3) dtb__602) dtb__600) dtb__603) dtb__604) B_dData_dList.C_List_Nil) mc5) mc7) else ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind))) else ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.body") (fun (_u : int) -> (((((((v_checkBodyAtEndFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) mc7)))) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.goals") (fun (_u : int) -> ((((Elab_dDict.v_resolveRowGoalsCtx mc1) mc2) (B_dData_dTuple_dOps.v_secondOf p)) mc7)))) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 })))))))
  | _ -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.body") (fun (_u : int) -> (((((Elab_dTerm.v_checkE mc1) mc2) mc3) mc5) mc6)))) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.goals") (fun (_u : int) -> ((((Elab_dDict.v_resolveRowGoalsCtx mc1) mc2) (B_dData_dTuple_dOps.v_secondOf p)) mc7)))) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))))
)))
  | _ -> failwith "DT: impossible branch"
))
# 1656 "Vuna/Compiler/Elab/Class.vuna"
and v_bindOnePatternFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (rig : Core_dTerm.t_Rig) (pname : string) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (binderSp : Base_dLoc.t_Span) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let lvl = (Elab_dTypes.v_ctxDepth ctx) in (let v = ((Elab_dMeta.v_freshVarValue pname) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue pname) dom) ctx) in (let ecA = ((((Elab_dTypes.v_ctxRecordBinder pname) binderSp) ctx2) ec) in ((Base_dCheck.v_bind (((((Elab_dMeta.v_rigForLinearDomain ec) sp) pname) rig) dom)) (fun (erasure : Core_dTerm.t_Rig) -> ((Base_dCheck.v_bind ((((((((v_checkBindersFuel (fuel - 1)) globals) ctx2) ecA) pats) body) ((Core_dEval.v_applyClosure clo) v)) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__605; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__606 } -> (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__606) ctx) erasure) dom) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__605) else dtb__605) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (pname, erasure, B_dData_dMaybe.C_Maybe_Nothing, binderSp, inner2)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__606 })))
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 1738 "Vuna/Compiler/Elab/Class.vuna"
let v_checkBinders = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Pat B_dData_dList.t_List) (a5 : Frontend_dAst.t_Expr) (a6 : Core_dTerm.t_Value) (a7 : Base_dLoc.t_Span) -> ((((((((v_checkBindersFuel 512) a1) a2) a3) a4) a5) a6) a7))

# 1571 "Vuna/Compiler/Elab/Class.vuna"
let v_checkDefIn = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx0 : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (((((((v_checkBinders globals) ctx0) ec) pats) body) expected) sp))

# 1575 "Vuna/Compiler/Elab/Class.vuna"
let v_checkDef = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (((((((v_checkDefIn globals) Elab_dTypes.v_emptyCtx) ec) pats) body) expected) sp))

# 1699 "Vuna/Compiler/Elab/Class.vuna"
let v_elabFunDefMulti = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx0 : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Class") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Class") "MULTI") else 0) in ((Base_dCheck.v_bind ((((Elab_dTerm_dImpl.v_recordClauses ctx0) expected) clauses) ec)) (fun (ec0 : Elab_dTypes.t_Ec) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.pats") (fun (_u : int) -> ((((Elab_dTerm.v_resolveOverFunPats ec0) ctx0) expected) clauses)))) (fun (r : ((Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__607; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__608 } -> (let table = (Elab_dMeta.v_ctorFamilyTable dtb__608) in (let reachCheck = (if ((Elab_dMatch.v_needsReachOracle table) dtb__607) then ((Base_dCompilerObs.v_obsCheck "vuna.elab.pats") (fun (_u : int) -> (((Elab_dCase.v_firstColumnCover dtb__608) ctx0) expected))) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))) in ((Base_dCheck.v_bind reachCheck) (fun (reach : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.pats") (fun (_u : int) -> (if (if (((Elab_dCase.v_firstColumnIsNat dtb__608) ctx0) expected) then (Elab_dMatch.v_allPIntFirstCol dtb__607) else false) then (let missing = (if (Elab_dMatch.v_firstPIntHasZero dtb__607) then (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natSuccCtor) else (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natZeroCtor)) in (((Base_dErrorCatalog_dElab.v_tcErr1 (Elab_dMatch.v_firstPatSpan dtb__607)) (Base_dErrorCatalog_dElab.C_TcError_NotExhaustive (missing))) missing)) else (((Elab_dMatch.v_multiToExprWith reach) table) dtb__607))))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Class") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Class") "CHECKDEF") else 0) in (let checked = ((Base_dCompilerObs.v_obsCheck "vuna.elab.term") (fun (_u : int) -> (((((((v_checkDefIn globals) ctx0) dtb__608) B_dData_dList.C_List_Nil) bodyExpr) expected) sp))) in ((Base_dCompilerObs.v_obsCheck "vuna.elab.coverage") (fun (_u : int) -> ((((Elab_dCoverage.v_improveExhaustive table) (fun (_u : int) -> (Elab_dMatch.v_matrixOf dtb__607))) (Elab_dMatch.v_firstPatSpan dtb__607)) checked)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1685 "Vuna/Compiler/Elab/Class.vuna"
let v_elabFunDefIn = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Core_dTerm.t_Value) (mc5 : Base_dLoc.t_Span) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__609, dtb__610) -> (match dtb__609 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__611; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__612 } -> (match dtb__610 with
  | B_dData_dList.C_List_Nil -> (if (Elab_dMatch.v_allVarPats dtb__611) then ((Base_dCompilerObs.v_obsCheck "vuna.elab.term") (fun (_u : int) -> (((((((v_checkDefIn mc0) mc1) mc2) dtb__611) dtb__612) mc4) mc5))) else ((((((v_elabFunDefMulti mc0) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__611; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__612 }, B_dData_dList.C_List_Nil))) mc4) mc5))
  | _ -> ((((((v_elabFunDefMulti mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc5) Base_dErrorCatalog_dElab.C_TcError_FunctionNoClauses)
  | _ -> failwith "DT: impossible branch"
))

# 976 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceMethodIn = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (mty : Core_dTerm.t_Term) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((v_elabFunDefIn globals) ctx) ec) clauses) ((Elab_dTypes.v_evalCtx ctx) mty)) (v_clauseSpanOf clauses)))

# 937 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabInstanceMethodsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Elab_dTypes.t_Ec) (mc4 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Core_dTerm.t_Term B_dData_dList.t_List) (mc6 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc7 : Core_dTerm.t_Term B_dData_dList.t_List) (mc8 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc9 : Base_dLoc.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__613, dtb__614) -> (match dtb__613 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__615; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__616 } -> ((Base_dCheck.v_bind ((v_substInstParams mc5) dtb__616)) (fun (instTy0 : Core_dTerm.t_Term) -> (let clauses = ((v_methodClausesNamed dtb__615) mc6) in (let instTy = (((Core_dTerm.v_shift 0) mc2) instTy0) in (match clauses with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 mc9) Base_dErrorCatalog_dElab.C_TcError_InstanceMissingMethod))
  | _ -> ((Base_dCheck.v_bind (((((v_elabInstanceMethodIn mc0) mc1) mc3) instTy) clauses)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__617; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__618 } -> ((((((((((v_elabInstanceMethodsGo mc0) mc1) mc2) dtb__618) dtb__614) mc5) mc6) (B_dData_dList.C_List__x58__x58_ (dtb__617, mc7))) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__617; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, mc8))) mc9)
  | _ -> failwith "DT: impossible branch"
)))
)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse mc7); B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dList.v_reverse mc8); B_dData_dTuple.f_Tuple3_t3_u2 = mc3 }))
  | _ -> failwith "DT: impossible branch"
))

# 856 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceMethodsCtx = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (cls : Elab_dTypes.t_DtClass) (ctx : Elab_dTypes.t_Ctx) (nCtx : int) (headArgs : Core_dTerm.t_Term B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> ((((((((((v_elabInstanceMethodsGo globals) ctx) nCtx) ec) (v_zipClassFields cls)) headArgs) methods) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) sp))

# 980 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceMethod = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (mty : Core_dTerm.t_Term) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_elabInstanceMethodIn globals) Elab_dTypes.v_emptyCtx) ec) mty) clauses))

# 1735 "Vuna/Compiler/Elab/Class.vuna"
let v_elabFunDef = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> ((((((v_elabFunDefIn globals) Elab_dTypes.v_emptyCtx) ec) clauses) expected) sp))

# 1741 "Vuna/Compiler/Elab/Class.vuna"
let v_bindIndexBinder = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Rig) (a5 : string) (a6 : Core_dTerm.t_Value) (a7 : Core_dTerm.t_Closure) (a8 : Frontend_dAst.t_Pat B_dData_dList.t_List) (a9 : Frontend_dAst.t_Expr) (a10 : Base_dLoc.t_Span) -> (((((((((((v_bindIndexBinderFuel 512) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10))

# 1745 "Vuna/Compiler/Elab/Class.vuna"
let v_bindOnePattern = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Rig) (a5 : string) (a6 : Frontend_dAst.t_Pat B_dData_dList.t_List) (a7 : Frontend_dAst.t_Expr) (a8 : Core_dTerm.t_Value) (a9 : Core_dTerm.t_Closure) (a10 : Base_dLoc.t_Span) (a11 : Base_dLoc.t_Span) -> ((((((((((((v_bindOnePatternFuel 512) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10) a11))

# 433 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigClass = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__619; f_InstSigInfo_instSigTele = dtb__620; f_InstSigInfo_instSigCtx = dtb__621; f_InstSigInfo_instSigArgs = dtb__622; f_InstSigInfo_instSigHead = dtb__623 } -> dtb__619
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigTele = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__624; f_InstSigInfo_instSigTele = dtb__625; f_InstSigInfo_instSigCtx = dtb__626; f_InstSigInfo_instSigArgs = dtb__627; f_InstSigInfo_instSigHead = dtb__628 } -> dtb__625
  | _ -> failwith "DT: impossible branch"
))

# 435 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigCtx = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__629; f_InstSigInfo_instSigTele = dtb__630; f_InstSigInfo_instSigCtx = dtb__631; f_InstSigInfo_instSigArgs = dtb__632; f_InstSigInfo_instSigHead = dtb__633 } -> dtb__631
  | _ -> failwith "DT: impossible branch"
))

# 689 "Vuna/Compiler/Elab/Class.vuna"
let v_instBodyCtx = (fun (info : t_InstSigInfo) -> (((v_instBodyCtxGo (v_instanceTeleCtx (v_instSigTele info))) (v_instSigCtx info)) 0))

# 704 "Vuna/Compiler/Elab/Class.vuna"
let v_instValueOf = (fun (info : t_InstSigInfo) (ctor : string) (fields : Core_dTerm.t_Term B_dData_dList.t_List) -> ((v_instTeleLam (((v_instCtxLam (Core_dTerm.C_Term_TCon (ctor, ((B_dData_dList.v_map (fun (t : Core_dTerm.t_Term) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic t); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega })) fields)))) (B_dData_dList.v_length (v_instSigCtx info))) 0)) (v_instSigTele info)))

# 436 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigArgs = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__634; f_InstSigInfo_instSigTele = dtb__635; f_InstSigInfo_instSigCtx = dtb__636; f_InstSigInfo_instSigArgs = dtb__637; f_InstSigInfo_instSigHead = dtb__638 } -> dtb__637
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigHead = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__639; f_InstSigInfo_instSigTele = dtb__640; f_InstSigInfo_instSigCtx = dtb__641; f_InstSigInfo_instSigArgs = dtb__642; f_InstSigInfo_instSigHead = dtb__643 } -> dtb__643
  | _ -> failwith "DT: impossible branch"
))

# 725 "Vuna/Compiler/Elab/Class.vuna"
let v_instTypeOf = (fun (info : t_InstSigInfo) -> (let nCtx = (B_dData_dList.v_length (v_instSigCtx info)) in (let body0 = (((Core_dTerm.v_shift 0) nCtx) (v_instSigHead info)) in (let body1 = (((v_instTypeCtx body0) (B_dData_dList.v_reverse (v_instSigCtx info))) (nCtx - 1)) in ((v_instTypeTele body1) (v_instSigTele info))))))

# 358 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceWithClassGo = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (cls : Elab_dTypes.t_DtClass) (info : t_InstSigInfo) (ec0 : Elab_dTypes.t_Ec) (headExpr : Frontend_dAst.t_Expr) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) (msp : Base_dLoc.t_Span) -> (match ((v_firstUnknownInstanceMethod cls) methods) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__644) -> (((Base_dErrorCatalog_dElab.v_tcErr1 msp) (Base_dErrorCatalog_dElab.C_TcError_InstanceUnknownMethod (dtb__644))) dtb__644)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_firstMissingInstanceMethod cls) methods) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__645) -> (match (((v_classMethodSpanOf cls) dtb__645) allDecls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__646) -> ((Base_dErrorCatalog_dElab.v_tcErr0 dtb__646) Base_dErrorCatalog_dElab.C_TcError_InstanceMissingMethod)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 msp) Base_dErrorCatalog_dElab.C_TcError_InstanceMissingMethod)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let bodyCtx = (v_instBodyCtx info) in (let nCtx = (B_dData_dList.v_length (v_instSigCtx info)) in (let nTele = (B_dData_dList.v_length (v_instSigTele info)) in (let bodyDepth = (bi_natAdd nTele nCtx) in (let iname = ((Elab_dInstName.v_instanceName (Elab_dTypes.v_dtClassName cls)) headExpr) in (let isym = ((Elab_dInstName.v_instanceSymbol (Elab_dTypes.v_dtClassName cls)) headExpr) in ((Base_dCheck.v_bind ((((((((v_checkSuperClasses globals) bodyCtx) nCtx) iname) msp) (v_instSigArgs info)) (cls).Elab_dTypes.f_DtClass_dtClassSupers) ec0)) (fun (ecSuper : Elab_dTypes.t_Ec) -> ((Base_dCheck.v_bind ((((((((v_elabInstanceMethodsCtx globals) cls) bodyCtx) nCtx) (v_instSigArgs info)) ecSuper) methods) msp)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__647; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__648; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__649 } -> (let solvedCtx = (((((v_solveCtxGoals bodyCtx) nCtx) nTele) dtb__649) B_dData_dList.C_List_Nil) in (let ctxSubs = (B_dData_dTuple_dOps.v_firstOf solvedCtx) in (let ec2 = (B_dData_dTuple_dOps.v_secondOf solvedCtx) in (let fields1 = ((B_dData_dList.v_map ((v_applyCtxSubstsTo nTele) ctxSubs)) dtb__647) in ((Base_dCheck.v_bind (((((((v_resolveRigidGoals globals) bodyCtx) msp) (Elab_dTypes.v_ecNextConstraintId ec0)) (Elab_dTypes.v_ecPendingList ec2)) B_dData_dList.C_List_Nil) ec2)) (fun (r : ((int, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (let globSubs = (B_dData_dTuple_dOps.v_firstOf r) in (let ec3 = (B_dData_dTuple_dOps.v_secondOf r) in (let fields2 = ((B_dData_dList.v_map ((v_applyTermSubstsTo bodyDepth) globSubs)) fields1) in (let dictTerm = (((v_instValueOf info) (Elab_dMeta.v_dictCtorName (Elab_dTypes.v_dtClassName cls))) fields2) in (let dictTyTerm = (v_instTypeOf info) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = isym; B_dData_dTuple.f_Tuple2_t2_u1 = dictTyTerm }, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dTypes.v_ecAddDef ec3) { B_dData_dTuple.f_Tuple2_t2_u0 = isym; B_dData_dTuple.f_Tuple2_t2_u1 = dictTerm }) })))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceWithClass = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (cls : Elab_dTypes.t_DtClass) (info : t_InstSigInfo) (ec0 : Elab_dTypes.t_Ec) (headExpr : Frontend_dAst.t_Expr) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) (msp : Base_dLoc.t_Span) -> (let nd_uscrut8 = ((v_firstDuplicateInstanceMethod cls) methods) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_elabInstanceWithClassGo globals) allDecls) cls) info) ec0) headExpr) methods) msp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__650) -> (match dtb__650 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__651; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__652 } -> (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__652) (Base_dErrorCatalog_dElab.C_TcError_InstanceDuplicateMethod (dtb__651))) dtb__651)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 408 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstance = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) (mc5 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> (match mc5 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__653; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__654 } -> (match dtb__653 with
  | Frontend_dAst.C_Decl_DInstance (dtb__655, dtb__656, dtb__657, dtb__658) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__658))) (((((((v_elabInstanceSig mc2) mc1) mc0) mc4) (Frontend_dAst.v_nodeRefSpan dtb__658)) dtb__656) dtb__655))) (fun (p : (t_InstSigInfo, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__659; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__660 } -> (match ((Elab_dDict.v_findClass (v_instSigClass dtb__659)) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__658)) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp))
  | B_dData_dMaybe.C_Maybe_Just (dtb__661) -> (if ((((v_instanceLandingOk mc0) (Frontend_dAst.v_nodeRefSpan dtb__658)) dtb__661) dtb__656) then ((((((((v_elabInstanceWithClass mc1) mc0) dtb__661) dtb__659) dtb__660) dtb__656) dtb__657) (Frontend_dAst.v_nodeRefSpan dtb__658)) else ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__658)) Base_dErrorCatalog_dElab.C_TcError_OrphanInstance))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((Elab_dTypes.v_errAt dtb__654) "DT: internal: expected an instance declaration")
)
  | _ -> failwith "DT: impossible branch"
))

# 1433 "Vuna/Compiler/Elab/Class.vuna"
let rec v_checkInstanceHeadsGo = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) (mc5 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc6 : Elab_dTypes.t_DtInst B_dData_dList.t_List) (mc7 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__662, dtb__663) -> (match dtb__662 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__664; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__665 } -> (match dtb__664 with
  | Frontend_dAst.C_Decl_DInstance (dtb__666, dtb__667, dtb__668, dtb__669) -> ((Base_dCheck.v_bind (((((((v_elabInstanceSig mc2) mc3) mc0) mc4) (Frontend_dAst.v_nodeRefSpan dtb__669)) dtb__667) dtb__666)) (fun (p : (t_InstSigInfo, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__670; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__671 } -> (let iname = ((Elab_dInstName.v_instanceName (v_instSigClass dtb__670)) dtb__667) in (let isym = ((Elab_dInstName.v_instanceSymbol (v_instSigClass dtb__670)) dtb__667) in (let ikey = ((((Elab_dInstCoherence.v_instanceKey dtb__671) (v_instSigClass dtb__670)) (v_instSigTele dtb__670)) (v_instSigHead dtb__670)) in (let ty = (v_instTypeOf dtb__670) in (let inst = { Elab_dTypes.f_DtInst_dtInstName = iname; Elab_dTypes.f_DtInst_dtInstSym = isym; Elab_dTypes.f_DtInst_dtInstKey = ikey; Elab_dTypes.f_DtInst_dtInstTele = (v_instSigTele dtb__670); Elab_dTypes.f_DtInst_dtInstCtx = (v_instSigCtx dtb__670); Elab_dTypes.f_DtInst_dtInstHead = (v_instSigHead dtb__670); Elab_dTypes.f_DtInst_dtInstSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__669))) } in (let nd_uscrut29 = (((((((Elab_dInstCoherence.v_findInstanceClash dtb__671) iname) isym) ikey) (v_instSigTele dtb__670)) (v_instSigHead dtb__670)) ((B_dData_dList.v_append (Elab_dTypes.v_ecInstList dtb__671)) mc7)) in (match nd_uscrut29 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__672; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__673 } -> (match dtb__672 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_checkInstanceHeadsGo mc0) dtb__663) mc2) mc3) dtb__673) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = isym; B_dData_dTuple.f_Tuple2_t2_u1 = ty }, mc5))) (B_dData_dList.C_List__x58__x58_ (inst, mc6))) (B_dData_dList.C_List__x58__x58_ (inst, mc7)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__674) -> (match dtb__674 with
  | Elab_dInstCoherence.C_InstClash_ClashOverlap -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__669)) (Base_dErrorCatalog_dElab.C_TcError_OverlappingInstances (iname))) iname)
  | Elab_dInstCoherence.C_InstClash_ClashDuplicate -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__669)) (Base_dErrorCatalog_dElab.C_TcError_DuplicateInstance (iname))) iname)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkInstanceHeadsGo mc0) dtb__663) mc2) mc3) mc4) mc5) mc6) mc7)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_foldlAddInst mc4) (B_dData_dList.v_reverse mc6)) }))
  | _ -> failwith "DT: impossible branch"
))

# 1429 "Vuna/Compiler/Elab/Class.vuna"
let v_checkInstanceHeads = (fun (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((((((v_checkInstanceHeadsGo allDecls) decls) classes) globals) ec) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 1471 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabInstanceBodiesGo = (fun (mc0 : bool) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc4 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc5 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc6 : Elab_dTypes.t_Ec) (mc7 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__675, dtb__676) -> (match ((((((v_elabInstance mc2) mc5) mc3) mc4) mc6) dtb__675) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__677) -> (if mc0 then ((((((((v_elabInstanceBodiesGo mc0) dtb__676) mc2) mc3) mc4) mc5) ((Elab_dTypes.v_ecAddError mc6) dtb__677)) mc7) else (Base_dDiagnostic.C_Check_ErrC (dtb__677)))
  | Base_dDiagnostic.C_Check_OkC (dtb__678) -> (match dtb__678 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__679; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__680 } -> ((Base_dCheck.v_bind ((((v_instanceDefsOf mc6) dtb__680) (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__675)))) dtb__679)) (fun (newDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let ecTbl = ((Elab_dTypes.v_ecPutGlobalsTbl dtb__680) ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__679) (Elab_dTypes.v_ecGlobalsTbl dtb__680))) in ((((((((v_elabInstanceBodiesGo mc0) dtb__676) mc2) mc3) mc4) ((B_dData_dList.v_append mc5) dtb__679)) ecTbl) ((B_dData_dList.v_append newDefs) mc7)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc7); B_dData_dTuple.f_Tuple2_t2_u1 = mc6 }))
  | _ -> failwith "DT: impossible branch"
))

# 1459 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceBodies = (fun (recover : bool) (allDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((((((v_elabInstanceBodiesGo recover) ((Elab_dMeta.v_collectInstDecls allDecls) B_dData_dList.C_List_Nil)) ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_Decl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = d; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_declSpan d) })) allDecls)) classes) datas) globals) ec) B_dData_dList.C_List_Nil))

# 1530 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabInstancesGo = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) (mc5 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__681, dtb__682) -> ((Base_dCheck.v_bind ((((((v_elabInstance B_dData_dList.C_List_Nil) mc3) mc1) mc2) mc4) dtb__681)) (fun (p : ((string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__683; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__684 } -> ((((((v_elabInstancesGo dtb__682) mc1) mc2) ((B_dData_dList.v_append mc3) dtb__683)) dtb__684) ((B_dData_dList.v_append dtb__683) mc5))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }))
  | _ -> failwith "DT: impossible branch"
))

# 1527 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstances = (fun (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((((v_elabInstancesGo decls) classes) datas) globals) ec) B_dData_dList.C_List_Nil))

# 1124 "Vuna/Compiler/Elab/Class.vuna"
let v_dictGoalGroupRep = (fun (p : t_DictGoalGroup) -> (match p with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__685; f_DictGoalGroup_dictGoalGroupDom = dtb__686; f_DictGoalGroup_dictGoalGroupExtras = dtb__687 } -> dtb__685
  | _ -> failwith "DT: impossible branch"
))

# 1125 "Vuna/Compiler/Elab/Class.vuna"
let v_dictGoalGroupDom = (fun (p : t_DictGoalGroup) -> (match p with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__688; f_DictGoalGroup_dictGoalGroupDom = dtb__689; f_DictGoalGroup_dictGoalGroupExtras = dtb__690 } -> dtb__689
  | _ -> failwith "DT: impossible branch"
))

# 1126 "Vuna/Compiler/Elab/Class.vuna"
let v_dictGoalGroupExtras = (fun (p : t_DictGoalGroup) -> (match p with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__691; f_DictGoalGroup_dictGoalGroupDom = dtb__692; f_DictGoalGroup_dictGoalGroupExtras = dtb__693 } -> dtb__693
  | _ -> failwith "DT: impossible branch"
))

# 1199 "Vuna/Compiler/Elab/Class.vuna"
let v_dpName = (fun (p : t_DictPlan) -> (match p with
  | { f_DictPlan_dpName = dtb__694; f_DictPlan_dpLevel = dtb__695; f_DictPlan_dpDom = dtb__696; f_DictPlan_dpMetas = dtb__697 } -> dtb__694
  | _ -> failwith "DT: impossible branch"
))

# 1201 "Vuna/Compiler/Elab/Class.vuna"
let v_dpLevel = (fun (p : t_DictPlan) -> (match p with
  | { f_DictPlan_dpName = dtb__698; f_DictPlan_dpLevel = dtb__699; f_DictPlan_dpDom = dtb__700; f_DictPlan_dpMetas = dtb__701 } -> dtb__699
  | _ -> failwith "DT: impossible branch"
))

# 1203 "Vuna/Compiler/Elab/Class.vuna"
let v_dpDom = (fun (p : t_DictPlan) -> (match p with
  | { f_DictPlan_dpName = dtb__702; f_DictPlan_dpLevel = dtb__703; f_DictPlan_dpDom = dtb__704; f_DictPlan_dpMetas = dtb__705 } -> dtb__704
  | _ -> failwith "DT: impossible branch"
))

# 1205 "Vuna/Compiler/Elab/Class.vuna"
let v_dpMetas = (fun (p : t_DictPlan) -> (match p with
  | { f_DictPlan_dpName = dtb__706; f_DictPlan_dpLevel = dtb__707; f_DictPlan_dpDom = dtb__708; f_DictPlan_dpMetas = dtb__709 } -> dtb__709
  | _ -> failwith "DT: impossible branch"
))
