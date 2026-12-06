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

# 44 "Vuna/Compiler/Elab/Class.vuna"
let rec v_classFieldTysGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (mc4 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> ((Base_dCheck.v_bind (((((((Elab_dTerm_dImpl.v_elabLocalSigType 256) mc0) mc1) mc2) (dtb__4).Frontend_dAst.f_ClassMethod_classMethodCtx) (dtb__4).Frontend_dAst.f_ClassMethod_classMethodType) (Frontend_dAst.v_classMethodSpan dtb__4))) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__6; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__7 } -> (((((v_classFieldTysGo mc0) mc1) dtb__7) dtb__5) (B_dData_dList.C_List__x58__x58_ (dtb__6, mc4)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc4); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Elab/Class.vuna"
let v_classFieldTys = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (paramsKinds : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (((((v_classFieldTysGo globals) ((v_bindClassParams paramsKinds) Elab_dTypes.v_emptyCtx)) ec) methods) B_dData_dList.C_List_Nil))

# 56 "Vuna/Compiler/Elab/Class.vuna"
let rec v_foldlAddDef = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> ((v_foldlAddDef ((Elab_dTypes.v_ecAddDef mc0) dtb__8)) dtb__9)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_foldPiFieldTysGo = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, (((Core_dTerm.v_shift 0) mc1) dtb__10), (((v_foldPiFieldTysGo dtb__11) (mc1 + 1)) mc2)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Elab/Class.vuna"
let v_foldPiFieldTys = (fun (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) (ty : Core_dTerm.t_Term) -> (((v_foldPiFieldTysGo fieldTys) 0) ty))

# 130 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_classParamKinds = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (B_dData_dList.C_List__x58__x58_ (((Elab_dSig.v_classMethodParamKind dtb__12) mc1), ((v_classParamKinds dtb__13) mc1)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_classParamNames = (fun (mc0 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (match dtb__14 with
  | { Frontend_dAst.f_ClassParam_classParamName = dtb__16; Frontend_dAst.f_ClassParam_classParamKind = dtb__17 } -> (B_dData_dList.C_List__x58__x58_ (dtb__16, (v_classParamNames dtb__15)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabClassParamKinds = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (mc3 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (match dtb__18 with
  | { Frontend_dAst.f_ClassParam_classParamName = dtb__20; Frontend_dAst.f_ClassParam_classParamKind = dtb__21 } -> (match dtb__21 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (((((v_classKindExplicit mc0) mc1) dtb__22) dtb__19) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_classKindInfer mc0) mc1) dtb__20) dtb__19) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
# 146 "Vuna/Compiler/Elab/Class.vuna"
and v_classKindExplicit = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (kexpr : Frontend_dAst.t_Expr) (rest : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((Elab_dTerm.v_checkType globals) Elab_dTypes.v_emptyCtx) ec) kexpr)) (fun (pk : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pk with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__23; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__24; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__25 } -> ((Base_dCheck.v_bind ((((v_elabClassParamKinds globals) dtb__25) rest) methods)) (fun (pr : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__26; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__27 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__26)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__27 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
# 159 "Vuna/Compiler/Elab/Class.vuna"
and v_classKindInfer = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (pname : string) (rest : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((v_elabClassParamKinds globals) ec) rest) methods)) (fun (pr : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__28; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__29 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (((Elab_dSig.v_classMethodParamKind pname) methods), dtb__28)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__29 }))
  | _ -> failwith "DT: impossible branch"
))))

# 168 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_foldParamPis = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (match dtb__30 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__32; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__33 } -> (Core_dTerm.C_Term_TPi (dtb__32, true, Core_dTerm.C_Rig_Rig0, dtb__33, ((v_foldParamPis dtb__31) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_dictParamArgs = (fun (mc0 : string B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (dtb__34, mc1, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, ((v_dictParamArgs dtb__35) (mc1 - 1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Compiler/Elab/Class.vuna"
let v_dictAppTermOf = (fun (dname : string) (params : string B_dData_dList.t_List) -> ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (dname))) ((v_dictParamArgs params) ((B_dData_dList.v_length params) - 1))))

# 181 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_classMethodPairs = (fun (mc0 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.v_classMethodName dtb__36); B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__36).Frontend_dAst.f_ClassMethod_classMethodType }, (v_classMethodPairs dtb__37)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Elab/Class.vuna"
let v_methodProjType = (fun (tname : string) (params : string B_dData_dList.t_List) (pKinds : Core_dTerm.t_Term B_dData_dList.t_List) (methodTy : Core_dTerm.t_Term) -> (let dictPi = (Core_dTerm.C_Term_TPi ("_", true, Core_dTerm.C_Rig_RigOmega, ((v_dictAppTermOf (Elab_dMeta.v_dictTypeName tname)) params), (((Core_dTerm.v_shift 0) 1) methodTy))) in ((v_foldParamPis ((B_dData_dList.v_zip params) pKinds)) dictPi)))

# 196 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_methodProjZip = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) (mc3 : int) (mc4 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (match dtb__38 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__40; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__41 } -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__40; B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_methodProjType mc0) mc1) mc2) dtb__42) }, ((((((v_methodProjZip mc0) mc1) mc2) (mc3 + 1)) dtb__39) dtb__43)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Elab/Class.vuna"
let v_methodProjections = (fun (tname : string) (params : string B_dData_dList.t_List) (pKinds : Core_dTerm.t_Term B_dData_dList.t_List) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) -> ((((((v_methodProjZip tname) params) pKinds) 0) methods) fieldTys))

# 244 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_projectionParamLams = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (Core_dTerm.C_Term_TLam (dtb__44, Core_dTerm.C_Rig_Rig0, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, ((v_projectionParamLams dtb__45) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vuna/Compiler/Elab/Class.vuna"
let v_projectionParamNames = (fun (n : int) -> (if (n = 1) then (B_dData_dList.C_List__x58__x58_ ("_p", B_dData_dList.C_List_Nil)) else ((B_dData_dList.v_map (fun (i : int) -> ("_p" ^ ((B_dClass_dTemplate.v_interp (B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_ua B_dData_dInt.v_Show_u5d50346ebccee41e_uInt)) (Obj.magic i))))) ((B_dData_dList.v_range 0) n))))

# 225 "Vuna/Compiler/Elab/Class.vuna"
let v_projectionBodyOpaque = (fun (fieldOpaque : bool) (ctor : string) (fieldIdx : int) (rigs : Core_dTerm.t_Rig B_dData_dList.t_List) (nFields : int) (nParams : int) -> (let arity = (B_dData_dList.v_length rigs) in (let dictIdx = arity in (let fieldVar = (Core_dTerm.C_Term_TVar ((Elab_dMeta.v_fieldVarName fieldIdx), ((nFields - 1) - fieldIdx), { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })) in (let argPairs = ((Elab_dMeta.v_methodArgTerms rigs) nFields) in (let applied0 = ((Elab_dMeta.v_foldAppTerms fieldVar) argPairs) in (let applied = (if fieldOpaque then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (((nFields - 1) - fieldIdx), B_dData_dList.C_List_Nil))) applied0) else applied0) in (let binders = (Core_dTerm.v_bindersOfPairs (Elab_dMeta.v_fieldBinderNames nFields)) in (let alt = { Core_dTerm.f_CaseAlt_caseAltName = ctor; Core_dTerm.f_CaseAlt_caseAltBinders = binders; Core_dTerm.f_CaseAlt_caseAltBody = applied } in (let caseTerm = (Core_dTerm.C_Term_TCase ((Core_dTerm.C_Term_TVar ("_d", dictIdx, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })), (B_dData_dList.C_List__x58__x58_ (alt, B_dData_dList.C_List_Nil)))) in (let lamArgs = (((Elab_dMeta.v_methodArgLams rigs) 0) caseTerm) in ((v_projectionParamLams (v_projectionParamNames nParams)) (Core_dTerm.C_Term_TLam ("_d", Core_dTerm.C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, lamArgs))))))))))))))

# 217 "Vuna/Compiler/Elab/Class.vuna"
let v_projectionBody = (fun (ctor : string) (fieldIdx : int) (rigs : Core_dTerm.t_Rig B_dData_dList.t_List) (nFields : int) (nParams : int) -> ((((((v_projectionBodyOpaque false) ctor) fieldIdx) rigs) nFields) nParams))

# 269 "Vuna/Compiler/Elab/Class.vuna"
let rec v_flagAt = (fun (mc0 : int) (mc1 : bool B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__46, dtb__47) -> (if (mc0 <= 0) then dtb__46 else ((v_flagAt (mc0 - 1)) dtb__47))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 262 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_projectionDefsOpaqueGo = (fun (mc0 : bool B_dData_dList.t_List) (mc1 : string) (mc2 : int) (mc3 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Core_dTerm.t_Term B_dData_dList.t_List) (mc5 : int) (mc6 : int) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (match dtb__48 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__51 } -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = ((((((v_projectionBodyOpaque ((v_flagAt mc5) mc0)) mc1) mc5) (Elab_dSig.v_methodArgRigsOf dtb__52)) mc6) mc2) }, (((((((v_projectionDefsOpaqueGo mc0) mc1) mc2) dtb__49) dtb__53) (mc5 + 1)) mc6)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vuna/Compiler/Elab/Class.vuna"
let v_projectionDefsOpaque = (fun (flags : bool B_dData_dList.t_List) (tname : string) (nParams : int) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) (nFields : int) -> (((((((v_projectionDefsOpaqueGo flags) (Elab_dMeta.v_dictCtorName tname)) nParams) methods) fieldTys) 0) nFields))

# 253 "Vuna/Compiler/Elab/Class.vuna"
let v_projectionDefs = (fun (tname : string) (nParams : int) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) (nFields : int) -> ((((((v_projectionDefsOpaque ((B_dData_dList.v_map (fun (_u : Core_dTerm.t_Term) -> false)) fieldTys)) tname) nParams) methods) fieldTys) nFields))

# 273 "Vuna/Compiler/Elab/Class.vuna"
let v_projectionDefsGo = (fun (ctor : string) (nParams : int) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) (idx : int) (nFields : int) -> (((((((v_projectionDefsOpaqueGo ((B_dData_dList.v_map (fun (_u : Core_dTerm.t_Term) -> false)) fieldTys)) ctor) nParams) methods) fieldTys) idx) nFields))

# 283 "Vuna/Compiler/Elab/Class.vuna"
let v_declTopName = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DClass (dtb__54, dtb__55, dtb__56, dtb__57, dtb__58) -> (B_dData_dMaybe.C_Maybe_Just (dtb__54))
  | Frontend_dAst.C_Decl_DRecord (dtb__59, dtb__60, dtb__61, dtb__62, dtb__63, dtb__64, dtb__65) -> (B_dData_dMaybe.C_Maybe_Just (dtb__59))
  | Frontend_dAst.C_Decl_DData (dtb__66, dtb__67, dtb__68, dtb__69, dtb__70, dtb__71, dtb__72, dtb__73, dtb__74, dtb__75) -> (B_dData_dMaybe.C_Maybe_Just (dtb__66))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 289 "Vuna/Compiler/Elab/Class.vuna"
let rec v_declNamedInFile = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) (mc2 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__76 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__78; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__79 } -> (match (v_declTopName dtb__78) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> (if (if (dtb__80 = mc1) then ((dtb__79).Base_dLoc.f_Span_spanFile = mc2) else false) then true else (((v_declNamedInFile dtb__77) mc1) mc2))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_declNamedInFile dtb__77) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 296 "Vuna/Compiler/Elab/Class.vuna"
let rec v_headTypeNameOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__81, dtb__82, dtb__83) -> (v_headTypeNameOf dtb__81)
  | Frontend_dAst.C_Expr_EVar (dtb__84, dtb__85) -> (B_dData_dMaybe.C_Maybe_Just (dtb__84))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 301 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_headTypeNamesOf = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__86, dtb__87) -> (match (v_headTypeNameOf dtb__86) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (B_dData_dList.C_List__x58__x58_ (dtb__88, (v_headTypeNamesOf dtb__87)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_headTypeNamesOf dtb__87)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 310 "Vuna/Compiler/Elab/Class.vuna"
let v_isGlobalHeadType = Base_dIntrinsics.v_isBuiltinTypeHead

# 319 "Vuna/Compiler/Elab/Class.vuna"
let rec v_anyDeclInFile = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (if (((v_declNamedInFile mc0) dtb__89) mc2) then true else (((v_anyDeclInFile mc0) dtb__90) mc2))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 324 "Vuna/Compiler/Elab/Class.vuna"
let rec v_anyGlobalHead = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (if (v_isGlobalHeadType dtb__91) then true else (v_anyGlobalHead dtb__92))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceHeadParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__93, dtb__94, dtb__95) -> (match dtb__93 with
  | Frontend_dAst.C_Expr_EVar (dtb__96, dtb__97) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__96; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__98, dtb__99) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__98; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 313 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceHeadTypeNames = (fun (headExpr : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = (v_instanceHeadParts headExpr) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__100) -> (match dtb__100 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__101; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__102 } -> (v_headTypeNamesOf dtb__102)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))

# 328 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceLandingOk = (fun (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (cls : Elab_dTypes.t_DtClass) (headExpr : Frontend_dAst.t_Expr) -> (let file = (sp).Base_dLoc.f_Span_spanFile in (let headNames = (v_instanceHeadTypeNames headExpr) in (if (if (((v_declNamedInFile allDecls) (Elab_dTypes.v_dtClassName cls)) file) then true else (((v_anyDeclInFile allDecls) headNames) file)) then true else (v_anyGlobalHead headNames)))))

# 527 "Vuna/Compiler/Elab/Class.vuna"
let rec v_closedTypeTerm = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__103, dtb__104, dtb__105) -> (match (v_closedTypeTerm dtb__103) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__106) -> (match (v_closedTypeArgs dtb__104) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__107) -> (B_dData_dMaybe.C_Maybe_Just (((Elab_dMeta.v_foldAppTerms dtb__106) dtb__107)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_EVar (dtb__108, dtb__109) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Term_TGlobal (dtb__108))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 538 "Vuna/Compiler/Elab/Class.vuna"
and v_closedTypeArgs = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__110, dtb__111) -> (match (v_closedTypeTerm dtb__110) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__112) -> (match (v_closedTypeArgs dtb__111) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__113) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__112; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__113))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 517 "Vuna/Compiler/Elab/Class.vuna"
let rec v_closedTypeTerms = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__114, dtb__115) -> (match (v_closedTypeTerm dtb__114) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (match (v_closedTypeTerms dtb__115) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__116, dtb__117))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 548 "Vuna/Compiler/Elab/Class.vuna"
let v_isLowerStart = (fun (n : string) -> (Frontend_dName.v_isLowerName n))

# 575 "Vuna/Compiler/Elab/Class.vuna"
let rec v_seedKindOf = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__120; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__121 } -> (if (dtb__120 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__121)) else ((v_seedKindOf mc0) dtb__119))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 557 "Vuna/Compiler/Elab/Class.vuna"
let rec v_teleMetasInit = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ec) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__122, dtb__123) -> (match ((v_seedKindOf dtb__122) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__124) -> (match (((v_teleMetasInit dtb__123) mc1) mc2) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__126 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__124 }, dtb__125)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__126 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut7 = ((Elab_dTypes.v_newMeta Elab_dTypes.v_emptyCtx) mc2) in (match nd_uscrut7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__127; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__128 } -> (match dtb__127 with
  | Core_dTerm.C_Term_TMeta (dtb__129) -> (match (((v_teleMetasInit dtb__123) mc1) dtb__128) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__130; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__131 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__122; B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.C_Term_TMeta (dtb__129)) }, dtb__130)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__131 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match (((v_teleMetasInit dtb__123) mc1) dtb__128) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__132; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__133 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__127 }, dtb__132)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__133 }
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

# 581 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_bareTeleSeeds = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__134, dtb__135) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__136, dtb__137) -> (match dtb__134 with
  | Frontend_dAst.C_Expr_EVar (dtb__138, dtb__139) -> (if (v_isLowerStart dtb__138) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__138; B_dData_dTuple.f_Tuple2_t2_u1 = ((Core_dEval.v_quote 0) dtb__136) }, ((v_bareTeleSeeds dtb__135) dtb__137))) else ((v_bareTeleSeeds dtb__135) dtb__137))
  | _ -> ((v_bareTeleSeeds dtb__135) dtb__137)
)
  | _ -> B_dData_dList.C_List_Nil
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 593 "Vuna/Compiler/Elab/Class.vuna"
let rec v_ctxBareTeleSeeds = (fun (mc0 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__140, dtb__141) -> (match dtb__140 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__142; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__143 } -> (match ((Elab_dDict.v_findClass dtb__142) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_ctxBareTeleSeeds mc0) mc1) dtb__141)
  | B_dData_dMaybe.C_Maybe_Just (dtb__144) -> (match ((Elab_dDict.v_dictArgKinds mc1) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__144)), B_dData_dList.C_List_Nil))))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_ctxBareTeleSeeds mc0) mc1) dtb__141)
  | B_dData_dMaybe.C_Maybe_Just (dtb__145) -> ((B_dData_dList.v_append ((v_bareTeleSeeds dtb__143) dtb__145)) (((v_ctxBareTeleSeeds mc0) mc1) dtb__141))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 621 "Vuna/Compiler/Elab/Class.vuna"
let v_fallbackTeleKind = (fun (scanExprs : Frontend_dAst.t_Expr B_dData_dList.t_List) (v : string) -> ((Elab_dSig.v_arityFun ((Elab_dSig.v_exprMaxAppArityIn v) scanExprs)) (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))))

# 609 "Vuna/Compiler/Elab/Class.vuna"
let v_resolveTeleKind = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : string) (mc2 : Core_dTerm.t_Term) (mc3 : Elab_dTypes.t_Ec) -> (match mc2 with
  | Core_dTerm.C_Term_TMeta (dtb__146) -> (match ((Core_dTerm.v_solsLookup dtb__146) (Elab_dTypes.v_ecSolsP mc3)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__147) -> (let q = ((Core_dEval.v_quote 0) dtb__147) in (if ((Core_dTerm.v_hasFreeTermVar 0) q) then ((v_fallbackTeleKind mc0) mc1) else q))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_fallbackTeleKind mc0) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc2
))

# 604 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_resolveTeleKinds = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ec) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__148, dtb__149) -> (match dtb__148 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__150; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__151 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__150; B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_resolveTeleKind mc0) dtb__150) dtb__151) mc2) }, (((v_resolveTeleKinds mc0) dtb__149) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 627 "Vuna/Compiler/Elab/Class.vuna"
let v_addFreeLower = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__152, dtb__153) -> mc0
  | Frontend_dAst.C_Expr_EDo (dtb__154, dtb__155) -> mc0
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__156, dtb__157, dtb__158) -> mc0
  | Frontend_dAst.C_Expr_ERecord (dtb__159, dtb__160, dtb__161) -> mc0
  | Frontend_dAst.C_Expr_EField (dtb__162, dtb__163, dtb__164) -> mc0
  | Frontend_dAst.C_Expr_EIf (dtb__165, dtb__166, dtb__167, dtb__168) -> mc0
  | Frontend_dAst.C_Expr_ECase (dtb__169, dtb__170, dtb__171) -> mc0
  | Frontend_dAst.C_Expr_ELet (dtb__172, dtb__173, dtb__174, dtb__175) -> mc0
  | Frontend_dAst.C_Expr_EPi (dtb__176, dtb__177, dtb__178, dtb__179, dtb__180, dtb__181) -> mc0
  | Frontend_dAst.C_Expr_EApp (dtb__182, dtb__183, dtb__184) -> mc0
  | Frontend_dAst.C_Expr_ELam (dtb__185, dtb__186, dtb__187) -> mc0
  | Frontend_dAst.C_Expr_EFloat (dtb__188, dtb__189) -> mc0
  | Frontend_dAst.C_Expr_EStr (dtb__190, dtb__191) -> mc0
  | Frontend_dAst.C_Expr_EInt (dtb__192, dtb__193) -> mc0
  | Frontend_dAst.C_Expr_EVar (dtb__194, dtb__195) -> (if (v_isLowerStart dtb__194) then (B_dData_dList.C_List__x58__x58_ (dtb__194, mc0)) else mc0)
  | _ -> failwith "DT: impossible branch"
))

# 624 "Vuna/Compiler/Elab/Class.vuna"
let v_exprFreeLower = (fun (e : Frontend_dAst.t_Expr) -> (((Frontend_dAstWalk.v_foldExpr v_addFreeLower) B_dData_dList.C_List_Nil) e))

# 644 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_keepOutBanned = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__196, dtb__197) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__196) mc0) then ((v_keepOutBanned mc0) dtb__197) else (B_dData_dList.C_List__x58__x58_ (dtb__196, ((v_keepOutBanned mc0) dtb__197))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 553 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceTeleMetas = (fun (banned : (string, bool) B_dContainer_dHashMap.t_HashMap) (exprs : Frontend_dAst.t_Expr B_dData_dList.t_List) (seeds : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (((v_teleMetasInit (B_dData_dList.v_nubNames ((v_keepOutBanned banned) ((B_dData_dList.v_concatMap v_exprFreeLower) exprs)))) seeds) ec))

# 653 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instanceTeleCtxGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__198, dtb__199) -> (match dtb__198 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__200; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__201 } -> ((v_instanceTeleCtxGo dtb__199) (((Elab_dTypes.v_ctxBindValue dtb__200) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__201)) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 650 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceTeleCtx = (fun (tele : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_instanceTeleCtxGo tele) Elab_dTypes.v_emptyCtx))

# 699 "Vuna/Compiler/Elab/Class.vuna"
let v_ctxDictName = (fun (k : int) -> ("_ctx" ^ (string_of_int k)))

# 691 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instBodyCtxGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__202, dtb__203) -> (((v_instBodyCtxGo (((Elab_dTypes.v_ctxBindValue (v_ctxDictName mc2)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc0)) (((Core_dTerm.v_shift 0) mc2) dtb__202))) mc0)) dtb__203) (mc2 + 1))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 709 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_instTeleLam = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__204, dtb__205) -> (match dtb__204 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__206; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__207 } -> (Core_dTerm.C_Term_TLam (dtb__206, Core_dTerm.C_Rig_Rig0, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, ((v_instTeleLam mc0) dtb__205)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 716 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_instCtxLamGo = (fun (body : Core_dTerm.t_Term) (remaining : int) (k : int) -> (if (remaining <= 0) then body else (Core_dTerm.C_Term_TLam ((v_ctxDictName k), Core_dTerm.C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, (((v_instCtxLamGo body) (remaining - 1)) (k + 1))))))

# 713 "Vuna/Compiler/Elab/Class.vuna"
let v_instCtxLam = (fun (body : Core_dTerm.t_Term) (nCtx : int) (k : int) -> (((v_instCtxLamGo body) (nCtx - k)) k))

# 732 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instTypeCtx = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__208, dtb__209) -> (((v_instTypeCtx (Core_dTerm.C_Term_TPi ((v_ctxDictName mc2), true, Core_dTerm.C_Rig_RigOmega, (((Core_dTerm.v_shift 0) mc2) dtb__208), mc0))) dtb__209) (mc2 - 1))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_instTypeTele = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__210, dtb__211) -> (match dtb__210 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__212; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__213 } -> (Core_dTerm.C_Term_TPi (dtb__212, true, Core_dTerm.C_Rig_Rig0, dtb__213, ((v_instTypeTele mc0) dtb__211)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 744 "Vuna/Compiler/Elab/Class.vuna"
let v_canonicalMethodShort = (fun (name : string) -> (if ((Elab_dMeta.v_baseNameOf name) = "eq") then "==" else (if ((Elab_dMeta.v_baseNameOf name) = "neq") then "/=" else (if ((Elab_dMeta.v_baseNameOf name) = "lt") then "<" else (if ((Elab_dMeta.v_baseNameOf name) = "le") then "<=" else (if ((Elab_dMeta.v_baseNameOf name) = "gt") then ">" else (if ((Elab_dMeta.v_baseNameOf name) = "ge") then ">=" else (if ((Elab_dMeta.v_baseNameOf name) = "add") then "+" else (if ((Elab_dMeta.v_baseNameOf name) = "sub") then "-" else (if ((Elab_dMeta.v_baseNameOf name) = "mul") then "*" else (if ((Elab_dMeta.v_baseNameOf name) = "div") then "/" else (if ((Elab_dMeta.v_baseNameOf name) = "bind") then ">>=" else (let other = (Elab_dMeta.v_baseNameOf name) in other)))))))))))))

# 760 "Vuna/Compiler/Elab/Class.vuna"
let v_sameMethodShort = (fun (a : string) (b : string) -> ((v_canonicalMethodShort a) = (v_canonicalMethodShort b)))

# 763 "Vuna/Compiler/Elab/Class.vuna"
let rec v_anySameMethod = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__214, dtb__215) -> (if ((v_sameMethodShort mc0) dtb__214) then true else ((v_anySameMethod mc0) dtb__215))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 771 "Vuna/Compiler/Elab/Class.vuna"
let rec v_firstUnknownInstanceMethodGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__216, dtb__217) -> (match dtb__216 with
  | Frontend_dAst.C_Decl_DFun (dtb__218, dtb__219, dtb__220, dtb__221) -> (if ((v_anySameMethod (Elab_dMeta.v_baseNameOf dtb__218)) mc0) then ((v_firstUnknownInstanceMethodGo mc0) dtb__217) else (B_dData_dMaybe.C_Maybe_Just (dtb__218)))
  | _ -> ((v_firstUnknownInstanceMethodGo mc0) dtb__217)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 767 "Vuna/Compiler/Elab/Class.vuna"
let v_firstUnknownInstanceMethod = (fun (cls : Elab_dTypes.t_DtClass) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_firstUnknownInstanceMethodGo ((B_dData_dList.v_map (fun (m : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (Elab_dMeta.v_baseNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic m))))) (cls).Elab_dTypes.f_DtClass_dtClassMethods)) methods))

# 786 "Vuna/Compiler/Elab/Class.vuna"
let rec v_firstDuplicateInstanceMethodGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (match dtb__222 with
  | Frontend_dAst.C_Decl_DFun (dtb__224, dtb__225, dtb__226, dtb__227) -> (let short = (Elab_dMeta.v_baseNameOf dtb__224) in (if ((v_anySameMethod short) mc0) then (let canon = (v_canonicalMethodShort short) in (match ((B_dData_dList.v_lookupPair canon) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> (if (dtb__228 = short) then (((v_firstDuplicateInstanceMethodGo mc0) dtb__223) mc2) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = canon; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__227) })))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_firstDuplicateInstanceMethodGo mc0) dtb__223) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = canon; B_dData_dTuple.f_Tuple2_t2_u1 = short }, mc2)))
  | _ -> failwith "DT: impossible branch"
)) else (((v_firstDuplicateInstanceMethodGo mc0) dtb__223) mc2)))
  | _ -> (((v_firstDuplicateInstanceMethodGo mc0) dtb__223) mc2)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 782 "Vuna/Compiler/Elab/Class.vuna"
let v_firstDuplicateInstanceMethod = (fun (cls : Elab_dTypes.t_DtClass) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((v_firstDuplicateInstanceMethodGo ((B_dData_dList.v_map (fun (m : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (Elab_dMeta.v_baseNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic m))))) (cls).Elab_dTypes.f_DtClass_dtClassMethods)) methods) B_dData_dList.C_List_Nil))

# 816 "Vuna/Compiler/Elab/Class.vuna"
let rec v_hasMethodClauses = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (match dtb__229 with
  | Frontend_dAst.C_Decl_DFun (dtb__231, dtb__232, dtb__233, dtb__234) -> (if ((v_sameMethodShort dtb__231) mc0) then true else ((v_hasMethodClauses mc0) dtb__230))
  | _ -> ((v_hasMethodClauses mc0) dtb__230)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 808 "Vuna/Compiler/Elab/Class.vuna"
let rec v_firstMissingInstanceMethodGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__235, dtb__236) -> (if ((v_hasMethodClauses (Elab_dMeta.v_baseNameOf (B_dData_dTuple_dOps.v_firstOf dtb__235))) mc1) then ((v_firstMissingInstanceMethodGo dtb__236) mc1) else (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__235))))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 805 "Vuna/Compiler/Elab/Class.vuna"
let v_firstMissingInstanceMethod = (fun (cls : Elab_dTypes.t_DtClass) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_firstMissingInstanceMethodGo (cls).Elab_dTypes.f_DtClass_dtClassMethods) methods))

# 827 "Vuna/Compiler/Elab/Class.vuna"
let rec v_findClassDecl = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__237, dtb__238) -> (match dtb__237 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__239; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__240 } -> (match dtb__239 with
  | Frontend_dAst.C_Decl_DClass (dtb__241, dtb__242, dtb__243, dtb__244, dtb__245) -> (if (dtb__241 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__239)) else ((v_findClassDecl mc0) dtb__238))
  | _ -> ((v_findClassDecl mc0) dtb__238)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 835 "Vuna/Compiler/Elab/Class.vuna"
let rec v_findClassMethodSpan = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__246, dtb__247) -> (if ((Frontend_dAst.v_classMethodName dtb__246) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_classMethodSpan dtb__246))) else ((v_findClassMethodSpan mc0) dtb__247))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 840 "Vuna/Compiler/Elab/Class.vuna"
let v_classMethodSpanOf = (fun (cls : Elab_dTypes.t_DtClass) (mname : string) (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let nd_uscrut3 = ((v_findClassDecl (Elab_dTypes.v_dtClassName cls)) decls) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> (match dtb__248 with
  | Frontend_dAst.C_Decl_DClass (dtb__249, dtb__250, dtb__251, dtb__252, dtb__253) -> ((v_findClassMethodSpan mname) dtb__252)
  | _ -> ((B_dData_dList.v_lookupPair mname) (cls).Elab_dTypes.f_DtClass_dtClassMethodSpans)
)
  | _ -> ((B_dData_dList.v_lookupPair mname) (cls).Elab_dTypes.f_DtClass_dtClassMethodSpans)
)))

# 847 "Vuna/Compiler/Elab/Class.vuna"
let v_ctorResultType = (fun (cls : Elab_dTypes.t_DtClass) (args : Core_dTerm.t_Term B_dData_dList.t_List) -> ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName cls))))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Term) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic a); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 })) args)))

# 659 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabConstraintDomains = (fun (mc0 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Base_dLoc.t_Span) (mc5 : Elab_dTypes.t_Ec) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__254, dtb__255) -> (match dtb__254 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__256; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__257 } -> (match ((Elab_dDict.v_findClass dtb__256) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc4) (Base_dErrorCatalog_dElab.C_TcError_UnknownClass (dtb__256))) dtb__256)
  | B_dData_dMaybe.C_Maybe_Just (dtb__258) -> (match ((Elab_dDict.v_dictArgKinds mc5) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__258)), B_dData_dList.C_List_Nil))))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc4) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict)
  | B_dData_dMaybe.C_Maybe_Just (dtb__259) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Class") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Class") (String.concat "" ["constraint-dom: "; dtb__256; " args="; (string_of_int (B_dData_dList.v_length dtb__257)); " kinds="; (string_of_int (B_dData_dList.v_length dtb__259))])) else 0) in (if ((B_dData_dList.v_length dtb__259) <> (B_dData_dList.v_length dtb__257)) then ((Base_dErrorCatalog_dElab.v_tcErr0 mc4) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict) else ((Base_dCheck.v_bind (((((((Elab_dTerm_dImpl.v_checkArgsAtKinds 256) mc1) mc2) mc5) dtb__257) dtb__259) mc4)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__260; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__261 } -> ((Base_dCheck.v_bind ((((((v_elabConstraintDomains mc0) mc1) mc2) dtb__255) mc4) dtb__261)) (fun (r : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__262; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__263 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (((v_ctorResultType dtb__258) dtb__260), dtb__262)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__263 }))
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

# 98 "Vuna/Compiler/Elab/Class.vuna"
let v_elabClassFinal = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (tname : string) (paramNames : string B_dData_dList.t_List) (superParts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (methodsP : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pKinds : Core_dTerm.t_Term B_dData_dList.t_List) (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (let paramsKinds = ((B_dData_dList.v_zip paramNames) pKinds) in (let classCtx = ((v_bindClassParams paramsKinds) Elab_dTypes.v_emptyCtx) in ((Base_dCheck.v_bind ((((((v_elabConstraintDomains (Elab_dTypes.v_ecClasses ec)) globals) classCtx) superParts) sp) ec)) (fun (pq : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pq with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__264; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__265 } -> (let nFields = (B_dData_dList.v_length fieldTys) in (let dname = (Elab_dMeta.v_dictTypeName tname) in (let cname = (Elab_dMeta.v_dictCtorName tname) in (let dapp = ((v_dictAppTermOf dname) paramNames) in (let ctorTy = ((v_foldParamPis paramsKinds) ((v_foldPiFieldTys fieldTys) dapp)) in (let tele = (Elab_dMeta.v_teleOfType ctorTy) in (let dd = { Elab_dTypes.f_DtData_dtDataName = dname; Elab_dTypes.f_DtData_dtDataParams = tele; Elab_dTypes.f_DtData_dtDataCtors = (B_dData_dList.C_List__x58__x58_ ({ Elab_dTypes.f_DtCtor_dtCtorName = cname; Elab_dTypes.f_DtCtor_dtCtorFamily = dname; Elab_dTypes.f_DtCtor_dtCtorTelescope = tele; Elab_dTypes.f_DtCtor_dtCtorType = ctorTy; Elab_dTypes.f_DtCtor_dtCtorSpan = B_dData_dMaybe.C_Maybe_Nothing }, B_dData_dList.C_List_Nil)); Elab_dTypes.f_DtData_dtDataKind = ((v_foldParamPis paramsKinds) (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))); Elab_dTypes.f_DtData_dtDataViaClasses = B_dData_dList.C_List_Nil; Elab_dTypes.f_DtData_dtDataLinear = false; Elab_dTypes.f_DtData_dtDataNewtype = false; Elab_dTypes.f_DtData_dtDataFields = B_dData_dList.C_List_Nil; Elab_dTypes.f_DtData_dtDataIsRecord = false } in (let projs = (((((v_methodProjections tname) paramNames) pKinds) methodsP) fieldTys) in (let projSpans = ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_ClassMethod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.v_classMethodName m); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_classMethodSpan m) })) methods) in (let fieldCtx = ((v_bindClassParams paramsKinds) Elab_dTypes.v_emptyCtx) in (let opaqueFields = ((B_dData_dList.v_map (fun (t : Core_dTerm.t_Term) -> ((Elab_dMeta.v_opaqueDeclFieldOf ((Elab_dMeta.v_isOpaqueRuntimeTyDecl dtb__265) fieldCtx)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) fieldCtx)) t)))) fieldTys) in (let projBodies = ((((((v_projectionDefsOpaque opaqueFields) tname) (B_dData_dList.v_length paramNames)) methodsP) fieldTys) nFields) in (let cls = { Elab_dTypes.f_DtClass_dtClassName = tname; Elab_dTypes.f_DtClass_dtClassParams = paramNames; Elab_dTypes.f_DtClass_dtClassSupers = dtb__264; Elab_dTypes.f_DtClass_dtClassMethods = projs; Elab_dTypes.f_DtClass_dtClassFieldTys = fieldTys; Elab_dTypes.f_DtClass_dtClassMethodSpans = projSpans } in (let ec2 = ((Elab_dTypes.v_ecAddClass ((Elab_dTypes.v_ecAddData dtb__265) dd)) cls) in (let ec3 = ((v_foldlAddDef ec2) projBodies) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple5_t5_u0 = dd; B_dData_dTuple.f_Tuple5_t5_u1 = projs; B_dData_dTuple.f_Tuple5_t5_u2 = cls; B_dData_dTuple.f_Tuple5_t5_u3 = projSpans; B_dData_dTuple.f_Tuple5_t5_u4 = ec3 })))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 89 "Vuna/Compiler/Elab/Class.vuna"
let v_elabClassKinds = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (tname : string) (params : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (supers : Frontend_dAst.t_Expr B_dData_dList.t_List) (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (methodsP : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pKinds : Core_dTerm.t_Term B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (let paramNames = (v_classParamNames params) in (let paramsKinds = ((B_dData_dList.v_zip paramNames) pKinds) in ((Base_dCheck.v_bind ((Elab_dSig.v_constraintPartsOf sp) supers)) (fun (superParts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((v_classFieldTys globals) ec) paramsKinds) methods)) (fun (p : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((((((((((v_elabClassFinal globals) (B_dData_dTuple_dOps.v_secondOf p)) tname) paramNames) superParts) methods) methodsP) pKinds) (B_dData_dTuple_dOps.v_firstOf p)) sp))))))))

# 75 "Vuna/Compiler/Elab/Class.vuna"
let v_elabClass = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> (match mc2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__266; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__267 } -> (match dtb__266 with
  | Frontend_dAst.C_Decl_DClass (dtb__268, dtb__269, dtb__270, dtb__271, dtb__272) -> (if ((B_dData_dList.v_length dtb__269) = 0) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__272)) Base_dErrorCatalog_dElab.C_TcError_ClassNoParam) else (let methodsP = (v_classMethodPairs dtb__271) in ((Base_dCheck.v_bind ((((v_elabClassParamKinds mc0) mc1) dtb__269) dtb__271)) (fun (pk : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (((((((((v_elabClassKinds mc0) (B_dData_dTuple_dOps.v_secondOf pk)) dtb__268) dtb__269) dtb__270) dtb__271) methodsP) (B_dData_dTuple_dOps.v_firstOf pk)) (Frontend_dAst.v_nodeRefSpan dtb__272))))))
  | _ -> ((Elab_dTypes.v_errAt dtb__267) "DT: internal: expected a class declaration")
)
  | _ -> failwith "DT: impossible branch"
))

# 475 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceConstrained = (fun (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec0 : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (cls : Elab_dTypes.t_DtClass) (argExprs : Frontend_dAst.t_Expr B_dData_dList.t_List) (ctxParts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let ctxArgs = ((B_dData_dList.v_concatMap (fun (p : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))) ctxParts) in (let banned = (Elab_dSig.v_topQuantBanned ((B_dData_dList.v_filter (fun (n : string) -> (((Elab_dMeta.v_isTypeName globals) ec0) n))) ((Elab_dSig.v_definedNamesInFile allDecls) (sp).Base_dLoc.f_Span_spanFile))) in (let scanExprs = ((B_dData_dList.v_append argExprs) ctxArgs) in (let kindMaybe = ((Elab_dDict.v_dictArgKinds ec0) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName cls)), B_dData_dList.C_List_Nil))))) in (match kindMaybe with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__273) -> (if ((B_dData_dList.v_length dtb__273) <> (B_dData_dList.v_length argExprs)) then ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp) else (let seeds = ((B_dData_dList.v_append ((v_bareTeleSeeds argExprs) dtb__273)) (((v_ctxBareTeleSeeds classes) ec0) ctxParts)) in (let init = ((((v_instanceTeleMetas banned) scanExprs) seeds) ec0) in (let tele0 = (B_dData_dTuple_dOps.v_firstOf init) in (let ec1 = (B_dData_dTuple_dOps.v_secondOf init) in (let teleCtx0 = (v_instanceTeleCtx tele0) in ((Base_dCheck.v_bind (((((((Elab_dTerm_dImpl.v_checkArgsAtKinds 256) globals) teleCtx0) ec1) argExprs) dtb__273) sp)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__274; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__275 } -> ((Base_dCheck.v_bind ((((((v_elabConstraintDomains classes) globals) teleCtx0) ctxParts) sp) dtb__275)) (fun (r : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__276; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__277 } -> (let tele = (((v_resolveTeleKinds scanExprs) tele0) dtb__277) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_InstSigInfo_instSigClass = (Elab_dTypes.v_dtClassName cls); f_InstSigInfo_instSigTele = tele; f_InstSigInfo_instSigCtx = dtb__276; f_InstSigInfo_instSigArgs = dtb__274; f_InstSigInfo_instSigHead = ((v_ctorResultType cls) dtb__274) }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__277 })))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 444 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceSig = (fun (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec0 : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (headExpr : Frontend_dAst.t_Expr) (ctxE : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match (v_instanceHeadParts headExpr) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (match ((Elab_dDict.v_findClass (B_dData_dTuple_dOps.v_firstOf dtb__278)) classes) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownClass ((B_dData_dTuple_dOps.v_firstOf dtb__278)))) (B_dData_dTuple_dOps.v_firstOf dtb__278))
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> (match (B_dData_dTuple_dOps.v_secondOf dtb__278) with
  | dtb__280 -> (if ((B_dData_dList.v_length dtb__280) <> (B_dData_dList.v_length (dtb__279).Elab_dTypes.f_DtClass_dtClassParams)) then ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp) else ((Base_dCheck.v_bind ((Elab_dSig.v_constraintPartsOf sp) ctxE)) (fun (ctxParts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((((v_elabInstanceConstrained classes) globals) allDecls) ec0) sp) dtb__279) dtb__280) ctxParts))))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 863 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_zipMethodFields = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__281, dtb__282) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__283, dtb__284) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__281); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__283 }, ((v_zipMethodFields dtb__282) dtb__284)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 860 "Vuna/Compiler/Elab/Class.vuna"
let v_zipClassFields = (fun (cls : Elab_dTypes.t_DtClass) -> ((v_zipMethodFields (cls).Elab_dTypes.f_DtClass_dtClassMethods) (cls).Elab_dTypes.f_DtClass_dtClassFieldTys))

# 932 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instArgAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__285, dtb__286) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__285)) else ((v_instArgAt (mc0 - 1)) dtb__286))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 875 "Vuna/Compiler/Elab/Class.vuna"
let rec v_substInstParamsGo = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TIf (dtb__287, dtb__288, dtb__289) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__287)) (fun (c2 : Core_dTerm.t_Term) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__288)) (fun (th2 : Core_dTerm.t_Term) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__289)) (fun (el2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TIf (c2, th2, el2))))))))))
  | Core_dTerm.C_Term_TCase (dtb__290, dtb__291) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__290)) (fun (scrut2 : Core_dTerm.t_Term) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((v_substInstParamsAlt mc0) mc1) mc2)) dtb__291)) (fun (alts2 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TCase (scrut2, alts2))))))))
  | Core_dTerm.C_Term_TMk (dtb__292, dtb__293) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((v_substInstParamsPair mc0) mc1) mc2)) dtb__293)) (fun (cs2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TMk (dtb__292, cs2))))))
  | Core_dTerm.C_Term_TCon (dtb__294, dtb__295) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((v_substInstParamsPair mc0) mc1) mc2)) dtb__295)) (fun (cs2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TCon (dtb__294, cs2))))))
  | Core_dTerm.C_Term_TApp (dtb__296, dtb__297, dtb__298, dtb__299) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__296)) (fun (f2 : Core_dTerm.t_Term) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__297)) (fun (a2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TApp (f2, a2, dtb__298, dtb__299))))))))
  | Core_dTerm.C_Term_TLam (dtb__300, dtb__301, dtb__302, dtb__303, dtb__304) -> ((Base_dCheck.v_bind ((((v_substInstParamsSlot mc0) mc1) mc2) dtb__302)) (fun (slot2 : (Core_dTerm.t_LamMark, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) (mc2 + 1)) dtb__304)) (fun (body2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TLam (dtb__300, dtb__301, slot2, dtb__303, body2))))))))
  | Core_dTerm.C_Term_TPi (dtb__305, dtb__306, dtb__307, dtb__308, dtb__309) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__308)) (fun (dom2 : Core_dTerm.t_Term) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) (mc2 + 1)) dtb__309)) (fun (cod2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TPi (dtb__305, dtb__306, dtb__307, dom2, cod2))))))))
  | Core_dTerm.C_Term_TVar (dtb__310, dtb__311, dtb__312) -> (if (dtb__311 >= mc2) then (if ((dtb__311 - mc2) < mc0) then (match ((v_instArgAt ((mc0 - 1) - (dtb__311 - mc2))) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__313) -> (Base_dDiagnostic.C_Check_OkC ((((Core_dTerm.v_shift 0) mc2) dtb__313)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "substInstParams: instance head argument index out of range")
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiagnostic.C_Check_OkC (mc3))) else (Base_dDiagnostic.C_Check_OkC (mc3)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc3))
))
# 912 "Vuna/Compiler/Elab/Class.vuna"
and v_substInstParamsSlot = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : (Core_dTerm.t_LamMark, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__314) -> (match dtb__314 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__315; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__316; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__317 } -> ((Base_dCheck.v_bind ((((v_substInstParamsMaybe mc0) mc1) mc2) dtb__316)) (fun (bt2 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((v_substInstParamsMaybe mc0) mc1) (mc2 + 1)) dtb__317)) (fun (rt2 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__315; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))
# 919 "Vuna/Compiler/Elab/Class.vuna"
and v_substInstParamsMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__318) -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__318)) (fun (t2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (t2))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))
# 924 "Vuna/Compiler/Elab/Class.vuna"
and v_substInstParamsPair = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (match mc3 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__319; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__320 } -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__319)) (fun (t2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = t2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__320 }))))
  | _ -> failwith "DT: impossible branch"
))
# 928 "Vuna/Compiler/Elab/Class.vuna"
and v_substInstParamsAlt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_CaseAlt) -> (match mc3 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__321; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__322; Core_dTerm.f_CaseAlt_caseAltBody = dtb__323 } -> ((Base_dCheck.v_bind ((((v_substInstParamsGo mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__322))) dtb__323)) (fun (b2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__321; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__322; Core_dTerm.f_CaseAlt_caseAltBody = b2 }))))
  | _ -> failwith "DT: impossible branch"
))

# 872 "Vuna/Compiler/Elab/Class.vuna"
let v_substInstParams = (fun (args : Core_dTerm.t_Term B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((((v_substInstParamsGo (B_dData_dList.v_length args)) args) 0) t))

# 338 "Vuna/Compiler/Elab/Class.vuna"
let rec v_checkSuperClasses = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : string) (mc4 : Base_dLoc.t_Span) (mc5 : Core_dTerm.t_Term B_dData_dList.t_List) (mc6 : Core_dTerm.t_Term B_dData_dList.t_List) (mc7 : Elab_dTypes.t_Ec) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__324, dtb__325) -> ((Base_dCheck.v_bind ((v_substInstParams mc5) dtb__324)) (fun (s2 : Core_dTerm.t_Term) -> (let goal = ((Elab_dTypes.v_evalCtx mc1) (((Core_dTerm.v_shift 0) mc2) s2)) in (let nd_uscrut13 = (((((Elab_dDict.v_searchInstanceIn mc0) mc1) mc7) goal) mc4) in (match nd_uscrut13 with
  | Base_dDiagnostic.C_Check_OkC (dtb__326) -> (match dtb__326 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__327; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__328 } -> ((((((((v_checkSuperClasses mc0) mc1) mc2) mc3) mc4) mc5) dtb__325) dtb__328)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__329) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 mc4) (Base_dErrorCatalog_dElab.C_TcError_SuperclassNotSatisfied (mc3, (Core_dEval.v_showValue goal)))) mc3) (Core_dEval.v_showValue goal))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc7))
  | _ -> failwith "DT: impossible branch"
))

# 960 "Vuna/Compiler/Elab/Class.vuna"
let rec v_methodClausesGo = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__330, dtb__331) -> (match dtb__330 with
  | Frontend_dAst.C_Decl_DFun (dtb__332, dtb__333, dtb__334, dtb__335) -> (if ((v_sameMethodShort dtb__332) mc0) then (((v_methodClausesGo mc0) dtb__331) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__333; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__334 }, mc2))) else (((v_methodClausesGo mc0) dtb__331) mc2))
  | _ -> (((v_methodClausesGo mc0) dtb__331) mc2)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 957 "Vuna/Compiler/Elab/Class.vuna"
let v_methodClausesNamed = (fun (mname : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((v_methodClausesGo mname) decls) B_dData_dList.C_List_Nil))

# 1019 "Vuna/Compiler/Elab/Class.vuna"
let v_ctxDictDomEqual = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) depth) ((Elab_dTypes.v_forceVal ec) a)) ((Elab_dTypes.v_forceVal ec) b)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__336) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__337) -> false
  | _ -> failwith "DT: impossible branch"
))

# 1010 "Vuna/Compiler/Elab/Class.vuna"
let rec v_matchCtxDictIdxGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : Elab_dTypes.t_Ec) (mc4 : int) (mc5 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__338, dtb__339) -> (if (mc4 >= mc1) then B_dData_dMaybe.C_Maybe_Nothing else (match dtb__338 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__340; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__341 } -> (if ((((v_ctxDictDomEqual mc3) (Elab_dTypes.v_ctxDepth mc0)) (((Elab_dTypes.v_varTypeValue mc0) mc4) dtb__341)) mc2) then (B_dData_dMaybe.C_Maybe_Just (mc4)) else ((((((v_matchCtxDictIdxGo mc0) mc1) mc2) mc3) (mc4 + 1)) dtb__339))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1007 "Vuna/Compiler/Elab/Class.vuna"
let v_matchCtxDictIdx = (fun (ctx : Elab_dTypes.t_Ctx) (nCtx : int) (dom : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) -> ((((((v_matchCtxDictIdxGo ctx) nCtx) dom) ec) 0) (ctx).Elab_dTypes.f_Ctx_ctxItems))

# 991 "Vuna/Compiler/Elab/Class.vuna"
let rec v_solveCtxGoalsGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : int) (mc2 : Elab_dTypes.t_Ec) (mc3 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc5 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__342, dtb__343) -> (match dtb__342 with
  | { Elab_dTypes.f_Constraint_conId = dtb__344; Elab_dTypes.f_Constraint_conKind = dtb__345; Elab_dTypes.f_Constraint_conMeta = dtb__346; Elab_dTypes.f_Constraint_conDom = dtb__347; Elab_dTypes.f_Constraint_conSpan = dtb__348; Elab_dTypes.f_Constraint_conDepth = dtb__349 } -> (match ((Core_dTerm.v_metaLookup dtb__346) (Elab_dTypes.v_ecSolTbl mc2)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__350) -> ((((((v_solveCtxGoalsGo mc0) mc1) mc2) dtb__343) mc4) mc5)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((v_matchCtxDictIdx mc0) mc1) dtb__347) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_solveCtxGoalsGo mc0) mc1) mc2) dtb__343) (B_dData_dList.C_List__x58__x58_ (dtb__342, mc4))) mc5)
  | B_dData_dMaybe.C_Maybe_Just (dtb__351) -> (let k = ((mc1 - 1) - dtb__351) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl mc2)) (Elab_dTypes.v_ecSolsP mc2)) (Elab_dTypes.v_ctxDepth mc0)) dtb__346) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ((v_ctxDictName k), (((Elab_dTypes.v_ctxDepth mc0) - mc1) + k), B_dData_dList.C_List_Nil))))) with
  | Base_dDiagnostic.C_Check_OkC (dtb__352) -> ((((((v_solveCtxGoalsGo mc0) mc1) ((Elab_dTypes.v_ecPutSols mc2) (Core_dTerm.v_solsList dtb__352))) dtb__343) mc4) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__346; B_dData_dTuple.f_Tuple2_t2_u1 = k }, mc5)))
  | Base_dDiagnostic.C_Check_ErrC (dtb__353) -> ((((((v_solveCtxGoalsGo mc0) mc1) mc2) dtb__343) mc4) mc5)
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

# 988 "Vuna/Compiler/Elab/Class.vuna"
let v_solveCtxGoals = (fun (ctx : Elab_dTypes.t_Ctx) (nCtx : int) (_unTele : int) (ec : Elab_dTypes.t_Ec) (acc : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((v_solveCtxGoalsGo ctx) nCtx) ec) (Elab_dTypes.v_ecPendingList ec)) B_dData_dList.C_List_Nil) acc))

# 1028 "Vuna/Compiler/Elab/Class.vuna"
let rec v_applyCtxSubstsTo = (fun (mc0 : int) (mc1 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__354, dtb__355) -> (match dtb__354 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__356; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__357 } -> (((v_applyCtxSubstsTo mc0) dtb__355) ((((Core_dTerm.v_substMetaVar dtb__356) (v_ctxDictName dtb__357)) ((mc0 + dtb__357) + 1)) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1039 "Vuna/Compiler/Elab/Class.vuna"
let rec v_resolveRigidGoalsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Base_dLoc.t_Span) (mc3 : int) (mc4 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc5 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc6 : (int, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Elab_dTypes.t_Ec) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__358, dtb__359) -> (match dtb__358 with
  | { Elab_dTypes.f_Constraint_conId = dtb__360; Elab_dTypes.f_Constraint_conKind = dtb__361; Elab_dTypes.f_Constraint_conMeta = dtb__362; Elab_dTypes.f_Constraint_conDom = dtb__363; Elab_dTypes.f_Constraint_conSpan = dtb__364; Elab_dTypes.f_Constraint_conDepth = dtb__365 } -> (if (dtb__360 < mc3) then ((((((((v_resolveRigidGoalsGo mc0) mc1) mc2) mc3) dtb__359) (B_dData_dList.C_List__x58__x58_ (dtb__358, mc5))) mc6) mc7) else (if ((Elab_dDict.v_isRigidDictArg mc7) dtb__363) then (let nd_uscrut17 = (((((Elab_dDict.v_searchInstanceIn mc0) mc1) mc7) dtb__363) mc2) in (match nd_uscrut17 with
  | Base_dDiagnostic.C_Check_OkC (dtb__366) -> (match dtb__366 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__367; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__368 } -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl dtb__368)) (Elab_dTypes.v_ecSolsP dtb__368)) (Elab_dTypes.v_ctxDepth mc1)) dtb__362) B_dData_dList.C_List_Nil) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc1)) dtb__367)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__369) -> ((((((((v_resolveRigidGoalsGo mc0) mc1) mc2) mc3) dtb__359) mc5) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__362; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__367 }, mc6))) ((Elab_dTypes.v_ecPutSols dtb__368) (Core_dTerm.v_solsList dtb__369)))
  | Base_dDiagnostic.C_Check_ErrC (dtb__370) -> ((((((((v_resolveRigidGoalsGo mc0) mc1) mc2) mc3) dtb__359) (B_dData_dList.C_List__x58__x58_ (dtb__358, mc5))) mc6) dtb__368)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__371) -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_InstanceContextMissing ((Core_dEval.v_showValue dtb__363)))) (Core_dEval.v_showValue dtb__363))
  | _ -> failwith "DT: impossible branch"
)) else ((((((((v_resolveRigidGoalsGo mc0) mc1) mc2) mc3) dtb__359) (B_dData_dList.C_List__x58__x58_ (dtb__358, mc5))) mc6) mc7)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc6); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dTypes.v_ecPutPending mc7) (B_dData_dList.v_reverse mc5)) }))
  | _ -> failwith "DT: impossible branch"
))

# 1035 "Vuna/Compiler/Elab/Class.vuna"
let v_resolveRigidGoals = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (sp : Base_dLoc.t_Span) (minCid : int) (goals : Elab_dTypes.t_Constraint B_dData_dList.t_List) (acc : (int, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((((((v_resolveRigidGoalsGo globals) ctx) sp) minCid) goals) B_dData_dList.C_List_Nil) acc) ec))

# 1068 "Vuna/Compiler/Elab/Class.vuna"
let rec v_substMetaTermGo = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TIf (dtb__372, dtb__373, dtb__374) -> (Core_dTerm.C_Term_TIf (((((v_substMetaTermGo mc0) mc1) mc2) dtb__372), ((((v_substMetaTermGo mc0) mc1) mc2) dtb__373), ((((v_substMetaTermGo mc0) mc1) mc2) dtb__374)))
  | Core_dTerm.C_Term_TCase (dtb__375, dtb__376) -> (Core_dTerm.C_Term_TCase (((((v_substMetaTermGo mc0) mc1) mc2) dtb__375), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> ((((v_substMetaTermAlt mc0) mc1) mc2) alt))) dtb__376)))
  | Core_dTerm.C_Term_TRecord (dtb__377, dtb__378) -> (Core_dTerm.C_Term_TRecord (dtb__377, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetaTermGo mc0) mc1) mc2) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__378)))
  | Core_dTerm.C_Term_TMk (dtb__379, dtb__380) -> (Core_dTerm.C_Term_TMk (dtb__379, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetaTermGo mc0) mc1) mc2) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__380)))
  | Core_dTerm.C_Term_TCon (dtb__381, dtb__382) -> (Core_dTerm.C_Term_TCon (dtb__381, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetaTermGo mc0) mc1) mc2) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__382)))
  | Core_dTerm.C_Term_TApp (dtb__383, dtb__384, dtb__385, dtb__386) -> (Core_dTerm.C_Term_TApp (((((v_substMetaTermGo mc0) mc1) mc2) dtb__383), ((((v_substMetaTermGo mc0) mc1) mc2) dtb__384), dtb__385, dtb__386))
  | Core_dTerm.C_Term_TLam (dtb__387, dtb__388, dtb__389, dtb__390, dtb__391) -> (let slot2 = (let nd_uscrut9 = dtb__389 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__392) -> (match dtb__392 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__393; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__394; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__395 } -> (let bt2 = (match dtb__394 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__397) -> (B_dData_dMaybe.C_Maybe_Just (((((v_substMetaTermGo mc0) mc1) mc2) dtb__397)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__395 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__396) -> (B_dData_dMaybe.C_Maybe_Just (((((v_substMetaTermGo mc0) mc1) (mc2 + 1)) dtb__396)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__393; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__387, dtb__388, slot2, dtb__390, ((((v_substMetaTermGo mc0) mc1) (mc2 + 1)) dtb__391))))
  | Core_dTerm.C_Term_TPi (dtb__398, dtb__399, dtb__400, dtb__401, dtb__402) -> (Core_dTerm.C_Term_TPi (dtb__398, dtb__399, dtb__400, ((((v_substMetaTermGo mc0) mc1) mc2) dtb__401), ((((v_substMetaTermGo mc0) mc1) (mc2 + 1)) dtb__402)))
  | Core_dTerm.C_Term_TMeta (dtb__403) -> (if (dtb__403 = mc0) then (((Core_dTerm.v_shift 0) mc2) mc1) else mc3)
  | _ -> mc3
))
# 1106 "Vuna/Compiler/Elab/Class.vuna"
and v_substMetaTermAlt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) (mc2 : int) (mc3 : Core_dTerm.t_CaseAlt) -> (match mc3 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__404; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__405; Core_dTerm.f_CaseAlt_caseAltBody = dtb__406 } -> { Core_dTerm.f_CaseAlt_caseAltName = dtb__404; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__405; Core_dTerm.f_CaseAlt_caseAltBody = ((((v_substMetaTermGo mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__405))) dtb__406) }
  | _ -> failwith "DT: impossible branch"
))

# 1065 "Vuna/Compiler/Elab/Class.vuna"
let v_substMetaTerm = (fun (m : int) (rep : Core_dTerm.t_Term) (t : Core_dTerm.t_Term) -> ((((v_substMetaTermGo m) rep) 0) t))

# 1060 "Vuna/Compiler/Elab/Class.vuna"
let rec v_applyTermSubstsTo = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__407, dtb__408) -> (match dtb__407 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__409; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__410 } -> (((v_applyTermSubstsTo mc0) dtb__408) (((v_substMetaTerm dtb__409) dtb__410) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1110 "Vuna/Compiler/Elab/Class.vuna"
let v_clauseSpanOf = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__411, dtb__412) -> (Frontend_dAst.v_exprSpan (B_dData_dTuple_dOps.v_secondOf dtb__411))
  | B_dData_dList.C_List_Nil -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 1133 "Vuna/Compiler/Elab/Class.vuna"
let v_literalClassArg = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VFloat (dtb__413) -> true
  | Core_dTerm.C_Value_VBool (dtb__414) -> true
  | Core_dTerm.C_Value_VNat (dtb__415) -> true
  | Core_dTerm.C_Value_VInt (dtb__416) -> true
  | Core_dTerm.C_Value_VStr (dtb__417) -> true
  | _ -> false
))

# 1141 "Vuna/Compiler/Elab/Class.vuna"
let v_liftableDictDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> ((B_dData_dList.v_length ((B_dData_dList.v_filter v_literalClassArg) ((Elab_dDict.v_dictClassArgs ec) dom))) = 0))

# 1169 "Vuna/Compiler/Elab/Class.vuna"
let v_domainsEqual = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) 0) a) b) with
  | Base_dDiagnostic.C_Check_OkC (dtb__418) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__419) -> false
  | _ -> failwith "DT: impossible branch"
))

# 1161 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_addDictGoalGroup = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : t_DictGoalGroup B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__420, dtb__421) -> (match dtb__420 with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__422; f_DictGoalGroup_dictGoalGroupDom = dtb__423; f_DictGoalGroup_dictGoalGroupExtras = dtb__424 } -> (if (((v_domainsEqual mc0) dtb__423) mc2) then (B_dData_dList.C_List__x58__x58_ ({ f_DictGoalGroup_dictGoalGroupRep = dtb__422; f_DictGoalGroup_dictGoalGroupDom = dtb__423; f_DictGoalGroup_dictGoalGroupExtras = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__424)) }, dtb__421)) else (B_dData_dList.C_List__x58__x58_ ({ f_DictGoalGroup_dictGoalGroupRep = dtb__422; f_DictGoalGroup_dictGoalGroupDom = dtb__423; f_DictGoalGroup_dictGoalGroupExtras = dtb__424 }, ((((v_addDictGoalGroup mc0) mc1) mc2) dtb__421))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ f_DictGoalGroup_dictGoalGroupRep = mc1; f_DictGoalGroup_dictGoalGroupDom = mc2; f_DictGoalGroup_dictGoalGroupExtras = B_dData_dList.C_List_Nil }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1146 "Vuna/Compiler/Elab/Class.vuna"
let rec v_freeDictGoalsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc3 : t_DictGoalGroup B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__425, dtb__426) -> (match dtb__425 with
  | { Elab_dTypes.f_Constraint_conId = dtb__427; Elab_dTypes.f_Constraint_conKind = dtb__428; Elab_dTypes.f_Constraint_conMeta = dtb__429; Elab_dTypes.f_Constraint_conDom = dtb__430; Elab_dTypes.f_Constraint_conSpan = dtb__431; Elab_dTypes.f_Constraint_conDepth = dtb__432 } -> (if (if (if (dtb__427 >= mc0) then ((Elab_dDict.v_isRigidDictArg mc1) dtb__430) else false) then ((v_liftableDictDomain mc1) dtb__430) else false) then (match ((Core_dTerm.v_metaLookup dtb__429) (Elab_dTypes.v_ecSolTbl mc1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__433) -> ((((v_freeDictGoalsGo mc0) mc1) dtb__426) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_freeDictGoalsGo mc0) mc1) dtb__426) ((((v_addDictGoalGroup mc1) dtb__429) dtb__430) mc3))
  | _ -> failwith "DT: impossible branch"
) else ((((v_freeDictGoalsGo mc0) mc1) dtb__426) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 1128 "Vuna/Compiler/Elab/Class.vuna"
let v_freeDictGoals = (fun (minCid : int) (ec : Elab_dTypes.t_Ec) -> ((((v_freeDictGoalsGo minCid) ec) (Elab_dTypes.v_ecPendingList ec)) B_dData_dList.C_List_Nil))

# 1180 "Vuna/Compiler/Elab/Class.vuna"
let v_solveLiftedMeta = (fun (ec : Elab_dTypes.t_Ec) (name : string) (level : int) (m : int) -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (level + 1)) m) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (name, level, B_dData_dList.C_List_Nil))))) with
  | Base_dDiagnostic.C_Check_OkC (dtb__434) -> ((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__434))
  | Base_dDiagnostic.C_Check_ErrC (dtb__435) -> ec
  | _ -> failwith "DT: impossible branch"
))

# 1187 "Vuna/Compiler/Elab/Class.vuna"
let rec v_solveLiftedMetas = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : int) (mc3 : int B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__436, dtb__437) -> ((((v_solveLiftedMetas ((((v_solveLiftedMeta mc0) mc1) mc2) dtb__436)) mc1) mc2) dtb__437)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1209 "Vuna/Compiler/Elab/Class.vuna"
let v_dictAnchor = (fun (ty : Core_dTerm.t_Term) -> ((Elab_dMeta.v_maxInt 1) (Elab_dMeta.v_leadingImplicitCount ty)))

# 1218 "Vuna/Compiler/Elab/Class.vuna"
let rec v_planDictBindersGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : t_DictGoalGroup B_dData_dList.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__438, dtb__439) -> (match dtb__438 with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__440; f_DictGoalGroup_dictGoalGroupDom = dtb__441; f_DictGoalGroup_dictGoalGroupExtras = dtb__442 } -> (let level = (mc0 + ((mc4 - 1) - mc3)) in (let dName = (Frontend_dReserved.v_dictBinderName mc3) in (let dp = { f_DictPlan_dpName = dName; f_DictPlan_dpLevel = level; f_DictPlan_dpDom = ((((Core_dEval.v_substSolvedMetasAtTblWith (Elab_dMeta.v_argRigsOfEc mc1)) (Elab_dTypes.v_ecSolTbl mc1)) level) (((Core_dEval.v_quoteWith (Elab_dMeta.v_argRigsOfEc mc1)) level) dtb__441)); f_DictPlan_dpMetas = (B_dData_dList.C_List__x58__x58_ (dtb__440, dtb__442)) } in (let next = (((((v_planDictBindersGo mc0) ((((v_solveLiftedMetas mc1) dName) level) (B_dData_dList.C_List__x58__x58_ (dtb__440, dtb__442)))) dtb__439) (mc3 + 1)) mc4) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dp, (B_dData_dTuple_dOps.v_firstOf next))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf next) }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1215 "Vuna/Compiler/Elab/Class.vuna"
let v_planDictBinders = (fun (anchor : int) (ec : Elab_dTypes.t_Ec) (groups : t_DictGoalGroup B_dData_dList.t_List) -> (((((v_planDictBindersGo anchor) ec) groups) 0) (B_dData_dList.v_length groups)))

# 1239 "Vuna/Compiler/Elab/Class.vuna"
let v_dictPlanPi = (fun (mc0 : t_DictPlan) -> (match mc0 with
  | { f_DictPlan_dpName = dtb__443; f_DictPlan_dpLevel = dtb__444; f_DictPlan_dpDom = dtb__445; f_DictPlan_dpMetas = dtb__446 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__443; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__445 }
  | _ -> failwith "DT: impossible branch"
))

# 1242 "Vuna/Compiler/Elab/Class.vuna"
let v_dictPlanName = (fun (mc0 : t_DictPlan) -> (match mc0 with
  | { f_DictPlan_dpName = dtb__447; f_DictPlan_dpLevel = dtb__448; f_DictPlan_dpDom = dtb__449; f_DictPlan_dpMetas = dtb__450 } -> dtb__447
  | _ -> failwith "DT: impossible branch"
))

# 1259 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_wrapDictPisGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__451, dtb__452) -> (match dtb__451 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__453; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__454 } -> (Core_dTerm.C_Term_TPi (dtb__453, true, Core_dTerm.C_Rig_RigOmega, dtb__454, ((v_wrapDictPisGo dtb__452) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1256 "Vuna/Compiler/Elab/Class.vuna"
let v_wrapDictPis = (fun (dicts : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((v_wrapDictPisGo dicts) (((Core_dTerm.v_shift 0) (B_dData_dList.v_length dicts)) t)))

# 1245 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_insertPisAfter = (fun (n : int) (dicts : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (n <= 0) then ((v_wrapDictPis dicts) t) else (match t with
  | Core_dTerm.C_Term_TPi (dtb__455, dtb__456, dtb__457, dtb__458, dtb__459) -> (Core_dTerm.C_Term_TPi (dtb__455, dtb__456, dtb__457, dtb__458, (((v_insertPisAfter (n - 1)) dicts) dtb__459)))
  | _ -> ((v_wrapDictPis dicts) t)
)))

# 1236 "Vuna/Compiler/Elab/Class.vuna"
let v_insertDictPis = (fun (anchor : int) (plans : t_DictPlan B_dData_dList.t_List) (ty : Core_dTerm.t_Term) -> (((v_insertPisAfter anchor) ((B_dData_dList.v_map v_dictPlanPi) plans)) ty))

# 1279 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_wrapDictLamsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__460, dtb__461) -> (Core_dTerm.C_Term_TLam (dtb__460, Core_dTerm.C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, ((v_wrapDictLamsGo dtb__461) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1276 "Vuna/Compiler/Elab/Class.vuna"
let v_wrapDictLams = (fun (names : string B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((v_wrapDictLamsGo names) (((Core_dTerm.v_shift 0) (B_dData_dList.v_length names)) t)))

# 1267 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_insertLamsAfter = (fun (n : int) (names : string B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (n <= 0) then ((v_wrapDictLams names) t) else (match t with
  | Core_dTerm.C_Term_TLam (dtb__462, dtb__463, dtb__464, dtb__465, dtb__466) -> (Core_dTerm.C_Term_TLam (dtb__462, dtb__463, dtb__464, dtb__465, (((v_insertLamsAfter (n - 1)) names) dtb__466)))
  | _ -> ((v_wrapDictLams names) t)
)))

# 1264 "Vuna/Compiler/Elab/Class.vuna"
let v_insertDictLams = (fun (anchor : int) (plans : t_DictPlan B_dData_dList.t_List) (body : Core_dTerm.t_Term) -> (((v_insertLamsAfter anchor) ((B_dData_dList.v_map v_dictPlanName) plans)) body))

# 1289 "Vuna/Compiler/Elab/Class.vuna"
let rec v_substMetaVarList = (fun (mc0 : string) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : Core_dTerm.t_Term) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__467, dtb__468) -> ((((v_substMetaVarList mc0) mc1) dtb__468) ((((Core_dTerm.v_substMetaVar dtb__467) mc0) mc1) mc3))
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 1284 "Vuna/Compiler/Elab/Class.vuna"
let rec v_substPlannedMetas = (fun (mc0 : t_DictPlan B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__469, dtb__470) -> (match dtb__469 with
  | { f_DictPlan_dpName = dtb__471; f_DictPlan_dpLevel = dtb__472; f_DictPlan_dpDom = dtb__473; f_DictPlan_dpMetas = dtb__474 } -> ((v_substPlannedMetas dtb__470) ((((v_substMetaVarList dtb__471) (dtb__472 + 1)) dtb__474) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1330 "Vuna/Compiler/Elab/Class.vuna"
let v_injectBudgetFor = (fun (t : Core_dTerm.t_Term) -> (64 + (4 * (Core_dTerm.v_termSize t))))

# 1333 "Vuna/Compiler/Elab/Class.vuna"
let v_altBudgetFor = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__475; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__476; Core_dTerm.f_CaseAlt_caseAltBody = dtb__477 } -> ((v_injectBudgetFor dtb__477) + (B_dData_dList.v_length dtb__476))
  | _ -> failwith "DT: impossible branch"
))

# 1397 "Vuna/Compiler/Elab/Class.vuna"
let rec v_spineSize = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__478, dtb__479) -> ((Core_dTerm.v_termSize (B_dData_dTuple_dOps.v_firstOf dtb__478)) + (v_spineSize dtb__479))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1410 "Vuna/Compiler/Elab/Class.vuna"
let v_insertArgAt = (fun (n : int) x xs -> ((B_dData_dList.v_append ((B_dData_dList.v_append ((B_dData_dList.v_take n) xs)) (B_dData_dList.C_List__x58__x58_ (x, B_dData_dList.C_List_Nil)))) ((B_dData_dList.v_drop n) xs)))

# 1336 "Vuna/Compiler/Elab/Class.vuna"
let rec v_injectDictGoFuel = (fun (fuel : int) (defName : string) (dName : string) (appPos : int) (depth : int) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then t else (match t with
  | Core_dTerm.C_Term_TLam (dtb__480, dtb__481, dtb__482, dtb__483, dtb__484) -> (let slot2 = (let nd_uscrut11 = dtb__482 in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__485) -> (match dtb__485 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__486; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__487; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__488 } -> (let bt2 = (match dtb__487 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__490) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__490)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__488 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__489) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) (depth + 1)) dtb__489)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__486; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__480, dtb__481, slot2, dtb__483, ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) (depth + 1)) dtb__484))))
  | Core_dTerm.C_Term_TPi (dtb__491, dtb__492, dtb__493, dtb__494, dtb__495) -> (Core_dTerm.C_Term_TPi (dtb__491, dtb__492, dtb__493, ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__494), ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) (depth + 1)) dtb__495)))
  | Core_dTerm.C_Term_TApp (dtb__496, dtb__497, dtb__498, dtb__499) -> (let nd_uscrut10 = (Elab_dTypes.v_flattenTaggedApp t) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TApp (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__496), ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__497), dtb__498, dtb__499))
  | B_dData_dMaybe.C_Maybe_Just (dtb__500) -> (match dtb__500 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__501; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__502 } -> (((((((v_rewriteTaggedSpineFuel (fuel - 1)) defName) dName) appPos) depth) dtb__501) dtb__502)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TCon (dtb__503, dtb__504) -> (Core_dTerm.C_Term_TCon (dtb__503, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__504)))
  | Core_dTerm.C_Term_TMk (dtb__505, dtb__506) -> (Core_dTerm.C_Term_TMk (dtb__505, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__506)))
  | Core_dTerm.C_Term_TRecord (dtb__507, dtb__508) -> (Core_dTerm.C_Term_TRecord (dtb__507, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__508)))
  | Core_dTerm.C_Term_TCase (dtb__509, dtb__510) -> (Core_dTerm.C_Term_TCase (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__509), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> ((((((v_injectAltGoFuel (fuel - 1)) defName) dName) appPos) depth) alt))) dtb__510)))
  | Core_dTerm.C_Term_TIf (dtb__511, dtb__512, dtb__513) -> (Core_dTerm.C_Term_TIf (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__511), ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__512), ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__513)))
  | Core_dTerm.C_Term_TVar (dtb__514, dtb__515, dtb__516) -> t
  | Core_dTerm.C_Term_TMeta (dtb__517) -> t
  | Core_dTerm.C_Term_TGlobal (dtb__518) -> t
  | Core_dTerm.C_Term_TType (dtb__519) -> t
  | Core_dTerm.C_Term_TProj (dtb__520, dtb__521, dtb__522, dtb__523, dtb__524) -> t
  | Core_dTerm.C_Term_TRecUpd (dtb__525, dtb__526, dtb__527, dtb__528, dtb__529) -> t
  | Core_dTerm.C_Term_TInt (dtb__530) -> t
  | Core_dTerm.C_Term_TNat (dtb__531) -> t
  | Core_dTerm.C_Term_TStr (dtb__532) -> t
  | Core_dTerm.C_Term_TBool (dtb__533) -> t
  | Core_dTerm.C_Term_TFloat (dtb__534) -> t
  | _ -> failwith "DT: impossible branch"
)))
# 1385 "Vuna/Compiler/Elab/Class.vuna"
and v_injectAltGoFuel = (fun (fuel : int) (defName : string) (dName : string) (appPos : int) (depth : int) (alt : Core_dTerm.t_CaseAlt) -> (if (fuel <= 0) then alt else (match alt with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__535; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__536; Core_dTerm.f_CaseAlt_caseAltBody = dtb__537 } -> { Core_dTerm.f_CaseAlt_caseAltName = dtb__535; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__536; Core_dTerm.f_CaseAlt_caseAltBody = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) (depth + (B_dData_dList.v_length dtb__536))) dtb__537) }
  | _ -> failwith "DT: impossible branch"
)))
# 1401 "Vuna/Compiler/Elab/Class.vuna"
and v_rewriteTaggedSpineFuel = (fun (fuel : int) (defName : string) (dName : string) (appPos : int) (depth : int) (g : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then (Core_dTerm.C_Term_TGlobal (g)) else (let args2 = ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) args) in (if (if (if (g = defName) then ((B_dData_dList.v_length args2) > appPos) else false) then (depth > appPos) else false) then ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (g))) (((v_insertArgAt appPos) { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (dName, ((depth - appPos) - 1), { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }) args2)) else ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (g))) args2)))))

# 1324 "Vuna/Compiler/Elab/Class.vuna"
let v_injectDictGo = (fun (defName : string) (dName : string) (appPos : int) (depth : int) (t : Core_dTerm.t_Term) -> ((((((v_injectDictGoFuel (v_injectBudgetFor t)) defName) dName) appPos) depth) t))

# 1321 "Vuna/Compiler/Elab/Class.vuna"
let v_insertDictCalls = (fun (defName : string) (dName : string) (appPos : int) (t : Core_dTerm.t_Term) -> (((((v_injectDictGo defName) dName) appPos) 0) t))

# 1295 "Vuna/Compiler/Elab/Class.vuna"
let rec v_insertPlannedCalls = (fun (mc0 : string) (mc1 : t_DictPlan B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__538, dtb__539) -> (match dtb__538 with
  | { f_DictPlan_dpName = dtb__540; f_DictPlan_dpLevel = dtb__541; f_DictPlan_dpDom = dtb__542; f_DictPlan_dpMetas = dtb__543 } -> (((v_insertPlannedCalls mc0) dtb__539) ((((v_insertDictCalls mc0) dtb__540) dtb__541) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1301 "Vuna/Compiler/Elab/Class.vuna"
let v_liftFreeDictGoals = (fun (defName : string) (minCid : int) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Term) (body : Core_dTerm.t_Term) -> (match (Elab_dTypes.v_ecPendingList ec) with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple3_t3_u0 = ty; B_dData_dTuple.f_Tuple3_t3_u1 = body; B_dData_dTuple.f_Tuple3_t3_u2 = ec }
  | _ -> (let anchor = (v_dictAnchor ty) in (let planned = (((v_planDictBinders anchor) ec) ((v_freeDictGoals minCid) ec)) in (let plans = (B_dData_dTuple_dOps.v_firstOf planned) in (let outerFirst = (B_dData_dList.v_reverse plans) in (let ty2 = (((v_insertDictPis anchor) outerFirst) ty) in (let body1 = (((v_insertDictLams anchor) outerFirst) body) in (let body2 = ((v_substPlannedMetas plans) body1) in (let body3 = (((v_insertPlannedCalls defName) outerFirst) body2) in { B_dData_dTuple.f_Tuple3_t3_u0 = ty2; B_dData_dTuple.f_Tuple3_t3_u1 = body3; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf planned) }))))))))
))

# 1381 "Vuna/Compiler/Elab/Class.vuna"
let v_injectAltGo = (fun (defName : string) (dName : string) (appPos : int) (depth : int) (alt : Core_dTerm.t_CaseAlt) -> ((((((v_injectAltGoFuel (v_altBudgetFor alt)) defName) dName) appPos) depth) alt))

# 1393 "Vuna/Compiler/Elab/Class.vuna"
let v_rewriteTaggedSpine = (fun (defName : string) (dName : string) (appPos : int) (depth : int) (g : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((((v_rewriteTaggedSpineFuel (64 + (4 * (v_spineSize args)))) defName) dName) appPos) depth) g) args))

# 1414 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_replaceGlobalType = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__544, dtb__545) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__544) = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__545)) else (B_dData_dList.C_List__x58__x58_ (dtb__544, (((v_replaceGlobalType mc0) mc1) dtb__545))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1420 "Vuna/Compiler/Elab/Class.vuna"
let rec v_foldlAddInst = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__546, dtb__547) -> ((v_foldlAddInst ((Elab_dTypes.v_ecAddInst mc0) dtb__546)) dtb__547)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1506 "Vuna/Compiler/Elab/Class.vuna"
let v_defBodyOf = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((Core_dTerm.v_defLookup name) defs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__548) -> (Base_dDiagnostic.C_Check_OkC (dtb__548))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal ("instance body missing for " ^ name))
  | _ -> failwith "DT: impossible branch"
))

# 1516 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabClassesGo = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ec) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc6 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__549, dtb__550) -> ((Base_dCheck.v_bind (((v_elabClass mc1) mc2) dtb__549)) (fun (p : (Elab_dTypes.t_DtData, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_DtClass, (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple5) -> (match p with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__551; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__552; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__553; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__554; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__555 } -> (((((((v_elabClassesGo dtb__550) ((B_dData_dList.v_append mc1) dtb__552)) dtb__555) (B_dData_dList.C_List__x58__x58_ (dtb__551, mc3))) ((B_dData_dList.v_append dtb__552) mc4)) (B_dData_dList.C_List__x58__x58_ (dtb__553, mc5))) ((B_dData_dList.v_append dtb__554) mc6))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple5_t5_u0 = (B_dData_dList.v_reverse mc3); B_dData_dTuple.f_Tuple5_t5_u1 = (B_dData_dList.v_reverse mc4); B_dData_dTuple.f_Tuple5_t5_u2 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple5_t5_u3 = (B_dData_dList.v_reverse mc6); B_dData_dTuple.f_Tuple5_t5_u4 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 1513 "Vuna/Compiler/Elab/Class.vuna"
let v_elabClasses = (fun (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (((((((v_elabClassesGo decls) globals) ec) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 1557 "Vuna/Compiler/Elab/Class.vuna"
let rec v_spanOfName = (fun (mc0 : string) (mc1 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__556, dtb__557) -> (match dtb__556 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__558; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__559 } -> (if (dtb__558 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__559)) else ((v_spanOfName mc0) dtb__557))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1561 "Vuna/Compiler/Elab/Class.vuna"
let v_defTypeOfTbl = (fun (tbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__560) -> (Base_dDiagnostic.C_Check_OkC (dtb__560))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal ("generated definition has no type: " ^ name))
  | _ -> failwith "DT: impossible branch"
))

# 1499 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instanceDefsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (mc2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__561, dtb__562) -> ((Base_dCheck.v_bind ((v_defTypeOfTbl mc2) (B_dData_dTuple_dOps.v_firstOf dtb__561))) (fun (ty : Core_dTerm.t_Term) -> ((Base_dCheck.v_bind ((v_defBodyOf mc3) (B_dData_dTuple_dOps.v_firstOf dtb__561))) (fun (body : Core_dTerm.t_Term) -> ((((((v_instanceDefsGo mc0) mc1) mc2) mc3) dtb__562) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtDef ((B_dData_dTuple_dOps.v_firstOf dtb__561), ty, ((Elab_dDict.v_substDictTerm mc0) body), mc1)), mc5)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc5)))
  | _ -> failwith "DT: impossible branch"
))

# 1495 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceDefsOf = (fun (_uecBefore : Elab_dTypes.t_Ec) (ecAfter : Elab_dTypes.t_Ec) (srcSpan : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (gs : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((v_instanceDefsGo ecAfter) srcSpan) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) gs)) (Elab_dTypes.v_ecDefTbl ecAfter)) gs) B_dData_dList.C_List_Nil))

# 1547 "Vuna/Compiler/Elab/Class.vuna"
let rec v_extraDefsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__563, dtb__564) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dTuple_dOps.v_firstOf dtb__563)) mc1) then (((((v_extraDefsGo mc0) mc1) mc2) dtb__564) mc4) else ((Base_dCheck.v_bind ((v_defTypeOfTbl mc0) (B_dData_dTuple_dOps.v_firstOf dtb__563))) (fun (ty : Core_dTerm.t_Term) -> (((((v_extraDefsGo mc0) mc1) mc2) dtb__564) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtDef ((B_dData_dTuple_dOps.v_firstOf dtb__563), ty, (B_dData_dTuple_dOps.v_secondOf dtb__563), ((v_spanOfName (B_dData_dTuple_dOps.v_firstOf dtb__563)) mc2))), mc4))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc4)))
  | _ -> failwith "DT: impossible branch"
))

# 1543 "Vuna/Compiler/Elab/Class.vuna"
let v_extraDefsOf = (fun (_uglobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (srcSpans : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sourceDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (((((v_extraDefsGo (Elab_dTypes.v_ecGlobalsTbl ec)) (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) sourceDefs))) srcSpans) (Elab_dTypes.v_ecDefs ec)) B_dData_dList.C_List_Nil))

# 1578 "Vuna/Compiler/Elab/Class.vuna"
let rec v_bindDictBinderFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (rig : Core_dTerm.t_Rig) (name : string) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let lvl = (Elab_dTypes.v_ctxDepth ctx) in (let v = ((Elab_dMeta.v_freshVarValue name) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) dom) ctx) in (let expected2 = ((Core_dEval.v_applyClosure clo) v) in ((Base_dCheck.v_bind ((((((((v_checkBindersFuel (fuel - 1)) globals) ctx2) ec) pats) body) expected2) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__565; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__566 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, dtb__565)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__566 }))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 1595 "Vuna/Compiler/Elab/Class.vuna"
and v_bindIndexBinderFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (rig : Core_dTerm.t_Rig) (name : string) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let lvl = (Elab_dTypes.v_ctxDepth ctx) in (let v = ((Elab_dMeta.v_freshVarValue name) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) dom) ctx) in (let expected2 = ((Core_dEval.v_applyClosure clo) v) in ((Base_dCheck.v_bind ((((((((v_checkBindersFuel (fuel - 1)) globals) ctx2) ec) pats) body) expected2) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__567; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__568 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, dtb__567)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__568 }))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 1615 "Vuna/Compiler/Elab/Class.vuna"
and v_checkBodyAtEndFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VPi (dtb__569, dtb__570, dtb__571, dtb__572, dtb__573) -> (if dtb__570 then (if ((Elab_dDict.v_isDictDomain ec) dtb__572) then (((((((((((v_bindDictBinderFuel (fuel - 1)) globals) ctx) ec) dtb__571) dtb__569) dtb__572) dtb__573) B_dData_dList.C_List_Nil) body) sp) else (if (((Elab_dMeta.v_isImplicitDomain ctx) ec) dtb__572) then (((((((((((v_bindIndexBinderFuel (fuel - 1)) globals) ctx) ec) dtb__571) dtb__569) dtb__572) dtb__573) B_dData_dList.C_List_Nil) body) sp) else ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind))) else ((Base_dCheck.v_bind (((((Elab_dTerm.v_checkE globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((((Elab_dDict.v_resolveRowGoalsCtx globals) ctx) (B_dData_dTuple_dOps.v_secondOf p)) sp)) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 })))))))
  | _ -> ((Base_dCheck.v_bind (((((Elab_dTerm.v_checkE globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((((Elab_dDict.v_resolveRowGoalsCtx globals) ctx) (B_dData_dTuple_dOps.v_secondOf p)) sp)) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))))
)))
# 1624 "Vuna/Compiler/Elab/Class.vuna"
and v_checkBindersFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dLoc.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__574, dtb__575) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let forced = ((Elab_dTypes.v_forceVal mc3) mc6) in (match forced with
  | Core_dTerm.C_Value_VPi (dtb__576, dtb__577, dtb__578, dtb__579, dtb__580) -> (if dtb__577 then (if ((Elab_dDict.v_isDictDomain mc3) dtb__579) then (((((((((((v_bindDictBinderFuel (mc0 - 1)) mc1) mc2) mc3) dtb__578) dtb__576) dtb__579) dtb__580) (B_dData_dList.C_List__x58__x58_ (dtb__574, dtb__575))) mc5) mc7) else (if (((Elab_dMeta.v_isImplicitDomain mc2) mc3) dtb__579) then (((((((((((v_bindIndexBinderFuel (mc0 - 1)) mc1) mc2) mc3) dtb__578) dtb__576) dtb__579) dtb__580) (B_dData_dList.C_List__x58__x58_ (dtb__574, dtb__575))) mc5) mc7) else ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind))) else (match dtb__574 with
  | Frontend_dAst.C_Pat_PVar (dtb__581, dtb__582) -> ((((((((((((v_bindOnePatternFuel (mc0 - 1)) mc1) mc2) mc3) dtb__578) dtb__581) dtb__575) mc5) dtb__579) dtb__580) ((Base_dLoc.v_spanAtName dtb__581) (Frontend_dAst.v_nodeRefSpan dtb__582))) mc7)
  | Frontend_dAst.C_Pat_PWild (dtb__583) -> ((((((((((((v_bindOnePatternFuel (mc0 - 1)) mc1) mc2) mc3) dtb__578) "_") dtb__575) mc5) dtb__579) dtb__580) (Frontend_dAst.v_nodeRefSpan dtb__583)) mc7)
  | Frontend_dAst.C_Pat_PAs (dtb__584, dtb__585, dtb__586) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__574)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | Frontend_dAst.C_Pat_PCon (dtb__587, dtb__588, dtb__589) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__574)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | Frontend_dAst.C_Pat_PInt (dtb__590, dtb__591) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__574)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | Frontend_dAst.C_Pat_PStr (dtb__592, dtb__593) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__574)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | Frontend_dAst.C_Pat_PRecord (dtb__594, dtb__595, dtb__596) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__574)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_DefMoreParams)
)))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let forced = ((Elab_dTypes.v_forceVal mc3) mc6) in (match forced with
  | Core_dTerm.C_Value_VPi (dtb__597, dtb__598, dtb__599, dtb__600, dtb__601) -> (if dtb__598 then (if ((Elab_dDict.v_isDictDomain mc3) dtb__600) then (((((((((((v_bindDictBinderFuel (mc0 - 1)) mc1) mc2) mc3) dtb__599) dtb__597) dtb__600) dtb__601) B_dData_dList.C_List_Nil) mc5) mc7) else (if (((Elab_dMeta.v_isImplicitDomain mc2) mc3) dtb__600) then (((((((((((v_bindIndexBinderFuel (mc0 - 1)) mc1) mc2) mc3) dtb__599) dtb__597) dtb__600) dtb__601) B_dData_dList.C_List_Nil) mc5) mc7) else ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind))) else ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.body") (fun (_u : int) -> (((((((v_checkBodyAtEndFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) mc7)))) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.goals") (fun (_u : int) -> ((((Elab_dDict.v_resolveRowGoalsCtx mc1) mc2) (B_dData_dTuple_dOps.v_secondOf p)) mc7)))) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 })))))))
  | _ -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.body") (fun (_u : int) -> (((((Elab_dTerm.v_checkE mc1) mc2) mc3) mc5) mc6)))) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.goals") (fun (_u : int) -> ((((Elab_dDict.v_resolveRowGoalsCtx mc1) mc2) (B_dData_dTuple_dOps.v_secondOf p)) mc7)))) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))))
)))
  | _ -> failwith "DT: impossible branch"
))
# 1655 "Vuna/Compiler/Elab/Class.vuna"
and v_bindOnePatternFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (rig : Core_dTerm.t_Rig) (pname : string) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (binderSp : Base_dLoc.t_Span) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let lvl = (Elab_dTypes.v_ctxDepth ctx) in (let v = ((Elab_dMeta.v_freshVarValue pname) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue pname) dom) ctx) in (let ecA = ((((Elab_dTypes.v_ctxRecordBinder pname) binderSp) ctx2) ec) in ((Base_dCheck.v_bind (((((Elab_dMeta.v_rigForLinearDomain ec) sp) pname) rig) dom)) (fun (erasure : Core_dTerm.t_Rig) -> ((Base_dCheck.v_bind ((((((((v_checkBindersFuel (fuel - 1)) globals) ctx2) ecA) pats) body) ((Core_dEval.v_applyClosure clo) v)) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__602; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__603 } -> (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__603) ctx) erasure) dom) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__602) else dtb__602) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (pname, erasure, B_dData_dMaybe.C_Maybe_Nothing, binderSp, inner2)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__603 })))
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 1737 "Vuna/Compiler/Elab/Class.vuna"
let v_checkBinders = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Pat B_dData_dList.t_List) (a5 : Frontend_dAst.t_Expr) (a6 : Core_dTerm.t_Value) (a7 : Base_dLoc.t_Span) -> ((((((((v_checkBindersFuel 512) a1) a2) a3) a4) a5) a6) a7))

# 1570 "Vuna/Compiler/Elab/Class.vuna"
let v_checkDefIn = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx0 : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (((((((v_checkBinders globals) ctx0) ec) pats) body) expected) sp))

# 1574 "Vuna/Compiler/Elab/Class.vuna"
let v_checkDef = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (((((((v_checkDefIn globals) Elab_dTypes.v_emptyCtx) ec) pats) body) expected) sp))

# 1698 "Vuna/Compiler/Elab/Class.vuna"
let v_elabFunDefMulti = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx0 : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Class") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Class") "MULTI") else 0) in ((Base_dCheck.v_bind ((((Elab_dTerm_dImpl.v_recordClauses ctx0) expected) clauses) ec)) (fun (ec0 : Elab_dTypes.t_Ec) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.pats") (fun (_u : int) -> ((((Elab_dTerm.v_resolveOverFunPats ec0) ctx0) expected) clauses)))) (fun (r : ((Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__604; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__605 } -> (let table = (Elab_dMeta.v_ctorFamilyTable dtb__605) in (let reachCheck = (if ((Elab_dMatch.v_needsReachOracle table) dtb__604) then ((Base_dCompilerObs.v_obsCheck "vuna.elab.pats") (fun (_u : int) -> (((Elab_dCase.v_firstColumnCover dtb__605) ctx0) expected))) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))) in ((Base_dCheck.v_bind reachCheck) (fun (reach : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.pats") (fun (_u : int) -> (if (if (((Elab_dCase.v_firstColumnIsNat dtb__605) ctx0) expected) then (Elab_dMatch.v_allPIntFirstCol dtb__604) else false) then (let missing = (if (Elab_dMatch.v_firstPIntHasZero dtb__604) then (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natSuccCtor) else (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natZeroCtor)) in (((Base_dErrorCatalog_dElab.v_tcErr1 (Elab_dMatch.v_firstPatSpan dtb__604)) (Base_dErrorCatalog_dElab.C_TcError_NotExhaustive (missing))) missing)) else (((Elab_dMatch.v_multiToExprWith reach) table) dtb__604))))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Class") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Class") "CHECKDEF") else 0) in (let checked = ((Base_dCompilerObs.v_obsCheck "vuna.elab.term") (fun (_u : int) -> (((((((v_checkDefIn globals) ctx0) dtb__605) B_dData_dList.C_List_Nil) bodyExpr) expected) sp))) in ((Base_dCompilerObs.v_obsCheck "vuna.elab.coverage") (fun (_u : int) -> ((((Elab_dCoverage.v_improveExhaustive table) (fun (_u : int) -> (Elab_dMatch.v_matrixOf dtb__604))) (Elab_dMatch.v_firstPatSpan dtb__604)) checked)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1684 "Vuna/Compiler/Elab/Class.vuna"
let v_elabFunDefIn = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Core_dTerm.t_Value) (mc5 : Base_dLoc.t_Span) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__606, dtb__607) -> (match dtb__606 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__608; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__609 } -> (match dtb__607 with
  | B_dData_dList.C_List_Nil -> (if (Elab_dMatch.v_allVarPats dtb__608) then ((Base_dCompilerObs.v_obsCheck "vuna.elab.term") (fun (_u : int) -> (((((((v_checkDefIn mc0) mc1) mc2) dtb__608) dtb__609) mc4) mc5))) else ((((((v_elabFunDefMulti mc0) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__608; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__609 }, B_dData_dList.C_List_Nil))) mc4) mc5))
  | _ -> ((((((v_elabFunDefMulti mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc5) Base_dErrorCatalog_dElab.C_TcError_FunctionNoClauses)
  | _ -> failwith "DT: impossible branch"
))

# 975 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceMethodIn = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (mty : Core_dTerm.t_Term) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((v_elabFunDefIn globals) ctx) ec) clauses) ((Elab_dTypes.v_evalCtx ctx) mty)) (v_clauseSpanOf clauses)))

# 936 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabInstanceMethodsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Elab_dTypes.t_Ec) (mc4 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Core_dTerm.t_Term B_dData_dList.t_List) (mc6 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc7 : Core_dTerm.t_Term B_dData_dList.t_List) (mc8 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc9 : Base_dLoc.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__610, dtb__611) -> (match dtb__610 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__612; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__613 } -> ((Base_dCheck.v_bind ((v_substInstParams mc5) dtb__613)) (fun (instTy0 : Core_dTerm.t_Term) -> (let clauses = ((v_methodClausesNamed dtb__612) mc6) in (let instTy = (((Core_dTerm.v_shift 0) mc2) instTy0) in (match clauses with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 mc9) Base_dErrorCatalog_dElab.C_TcError_InstanceMissingMethod))
  | _ -> ((Base_dCheck.v_bind (((((v_elabInstanceMethodIn mc0) mc1) mc3) instTy) clauses)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__614; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__615 } -> ((((((((((v_elabInstanceMethodsGo mc0) mc1) mc2) dtb__615) dtb__611) mc5) mc6) (B_dData_dList.C_List__x58__x58_ (dtb__614, mc7))) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__614; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, mc8))) mc9)
  | _ -> failwith "DT: impossible branch"
)))
)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse mc7); B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dList.v_reverse mc8); B_dData_dTuple.f_Tuple3_t3_u2 = mc3 }))
  | _ -> failwith "DT: impossible branch"
))

# 855 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceMethodsCtx = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (cls : Elab_dTypes.t_DtClass) (ctx : Elab_dTypes.t_Ctx) (nCtx : int) (headArgs : Core_dTerm.t_Term B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> ((((((((((v_elabInstanceMethodsGo globals) ctx) nCtx) ec) (v_zipClassFields cls)) headArgs) methods) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) sp))

# 979 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceMethod = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (mty : Core_dTerm.t_Term) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_elabInstanceMethodIn globals) Elab_dTypes.v_emptyCtx) ec) mty) clauses))

# 1734 "Vuna/Compiler/Elab/Class.vuna"
let v_elabFunDef = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> ((((((v_elabFunDefIn globals) Elab_dTypes.v_emptyCtx) ec) clauses) expected) sp))

# 1740 "Vuna/Compiler/Elab/Class.vuna"
let v_bindIndexBinder = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Rig) (a5 : string) (a6 : Core_dTerm.t_Value) (a7 : Core_dTerm.t_Closure) (a8 : Frontend_dAst.t_Pat B_dData_dList.t_List) (a9 : Frontend_dAst.t_Expr) (a10 : Base_dLoc.t_Span) -> (((((((((((v_bindIndexBinderFuel 512) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10))

# 1744 "Vuna/Compiler/Elab/Class.vuna"
let v_bindOnePattern = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Rig) (a5 : string) (a6 : Frontend_dAst.t_Pat B_dData_dList.t_List) (a7 : Frontend_dAst.t_Expr) (a8 : Core_dTerm.t_Value) (a9 : Core_dTerm.t_Closure) (a10 : Base_dLoc.t_Span) (a11 : Base_dLoc.t_Span) -> ((((((((((((v_bindOnePatternFuel 512) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10) a11))

# 432 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigClass = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__616; f_InstSigInfo_instSigTele = dtb__617; f_InstSigInfo_instSigCtx = dtb__618; f_InstSigInfo_instSigArgs = dtb__619; f_InstSigInfo_instSigHead = dtb__620 } -> dtb__616
  | _ -> failwith "DT: impossible branch"
))

# 433 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigTele = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__621; f_InstSigInfo_instSigTele = dtb__622; f_InstSigInfo_instSigCtx = dtb__623; f_InstSigInfo_instSigArgs = dtb__624; f_InstSigInfo_instSigHead = dtb__625 } -> dtb__622
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigCtx = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__626; f_InstSigInfo_instSigTele = dtb__627; f_InstSigInfo_instSigCtx = dtb__628; f_InstSigInfo_instSigArgs = dtb__629; f_InstSigInfo_instSigHead = dtb__630 } -> dtb__628
  | _ -> failwith "DT: impossible branch"
))

# 688 "Vuna/Compiler/Elab/Class.vuna"
let v_instBodyCtx = (fun (info : t_InstSigInfo) -> (((v_instBodyCtxGo (v_instanceTeleCtx (v_instSigTele info))) (v_instSigCtx info)) 0))

# 703 "Vuna/Compiler/Elab/Class.vuna"
let v_instValueOf = (fun (info : t_InstSigInfo) (ctor : string) (fields : Core_dTerm.t_Term B_dData_dList.t_List) -> ((v_instTeleLam (((v_instCtxLam (Core_dTerm.C_Term_TCon (ctor, ((B_dData_dList.v_map (fun (t : Core_dTerm.t_Term) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic t); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega })) fields)))) (B_dData_dList.v_length (v_instSigCtx info))) 0)) (v_instSigTele info)))

# 435 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigArgs = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__631; f_InstSigInfo_instSigTele = dtb__632; f_InstSigInfo_instSigCtx = dtb__633; f_InstSigInfo_instSigArgs = dtb__634; f_InstSigInfo_instSigHead = dtb__635 } -> dtb__634
  | _ -> failwith "DT: impossible branch"
))

# 436 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigHead = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__636; f_InstSigInfo_instSigTele = dtb__637; f_InstSigInfo_instSigCtx = dtb__638; f_InstSigInfo_instSigArgs = dtb__639; f_InstSigInfo_instSigHead = dtb__640 } -> dtb__640
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Elab/Class.vuna"
let v_instTypeOf = (fun (info : t_InstSigInfo) -> (let nCtx = (B_dData_dList.v_length (v_instSigCtx info)) in (let body0 = (((Core_dTerm.v_shift 0) nCtx) (v_instSigHead info)) in (let body1 = (((v_instTypeCtx body0) (B_dData_dList.v_reverse (v_instSigCtx info))) (nCtx - 1)) in ((v_instTypeTele body1) (v_instSigTele info))))))

# 357 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceWithClassGo = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (cls : Elab_dTypes.t_DtClass) (info : t_InstSigInfo) (ec0 : Elab_dTypes.t_Ec) (headExpr : Frontend_dAst.t_Expr) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) (msp : Base_dLoc.t_Span) -> (match ((v_firstUnknownInstanceMethod cls) methods) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__641) -> (((Base_dErrorCatalog_dElab.v_tcErr1 msp) (Base_dErrorCatalog_dElab.C_TcError_InstanceUnknownMethod (dtb__641))) dtb__641)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_firstMissingInstanceMethod cls) methods) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__642) -> (match (((v_classMethodSpanOf cls) dtb__642) allDecls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__643) -> ((Base_dErrorCatalog_dElab.v_tcErr0 dtb__643) Base_dErrorCatalog_dElab.C_TcError_InstanceMissingMethod)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 msp) Base_dErrorCatalog_dElab.C_TcError_InstanceMissingMethod)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let bodyCtx = (v_instBodyCtx info) in (let nCtx = (B_dData_dList.v_length (v_instSigCtx info)) in (let nTele = (B_dData_dList.v_length (v_instSigTele info)) in (let bodyDepth = (bi_natAdd nTele nCtx) in (let iname = ((Elab_dInstName.v_instanceName (Elab_dTypes.v_dtClassName cls)) headExpr) in (let isym = ((Elab_dInstName.v_instanceSymbol (Elab_dTypes.v_dtClassName cls)) headExpr) in ((Base_dCheck.v_bind ((((((((v_checkSuperClasses globals) bodyCtx) nCtx) iname) msp) (v_instSigArgs info)) (cls).Elab_dTypes.f_DtClass_dtClassSupers) ec0)) (fun (ecSuper : Elab_dTypes.t_Ec) -> ((Base_dCheck.v_bind ((((((((v_elabInstanceMethodsCtx globals) cls) bodyCtx) nCtx) (v_instSigArgs info)) ecSuper) methods) msp)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__644; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__645; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__646 } -> (let solvedCtx = (((((v_solveCtxGoals bodyCtx) nCtx) nTele) dtb__646) B_dData_dList.C_List_Nil) in (let ctxSubs = (B_dData_dTuple_dOps.v_firstOf solvedCtx) in (let ec2 = (B_dData_dTuple_dOps.v_secondOf solvedCtx) in (let fields1 = ((B_dData_dList.v_map ((v_applyCtxSubstsTo nTele) ctxSubs)) dtb__644) in ((Base_dCheck.v_bind (((((((v_resolveRigidGoals globals) bodyCtx) msp) (Elab_dTypes.v_ecNextConstraintId ec0)) (Elab_dTypes.v_ecPendingList ec2)) B_dData_dList.C_List_Nil) ec2)) (fun (r : ((int, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (let globSubs = (B_dData_dTuple_dOps.v_firstOf r) in (let ec3 = (B_dData_dTuple_dOps.v_secondOf r) in (let fields2 = ((B_dData_dList.v_map ((v_applyTermSubstsTo bodyDepth) globSubs)) fields1) in (let dictTerm = (((v_instValueOf info) (Elab_dMeta.v_dictCtorName (Elab_dTypes.v_dtClassName cls))) fields2) in (let dictTyTerm = (v_instTypeOf info) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = isym; B_dData_dTuple.f_Tuple2_t2_u1 = dictTyTerm }, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dTypes.v_ecAddDef ec3) { B_dData_dTuple.f_Tuple2_t2_u0 = isym; B_dData_dTuple.f_Tuple2_t2_u1 = dictTerm }) })))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 351 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceWithClass = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (cls : Elab_dTypes.t_DtClass) (info : t_InstSigInfo) (ec0 : Elab_dTypes.t_Ec) (headExpr : Frontend_dAst.t_Expr) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) (msp : Base_dLoc.t_Span) -> (let nd_uscrut8 = ((v_firstDuplicateInstanceMethod cls) methods) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_elabInstanceWithClassGo globals) allDecls) cls) info) ec0) headExpr) methods) msp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__647) -> (match dtb__647 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__648; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__649 } -> (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__649) (Base_dErrorCatalog_dElab.C_TcError_InstanceDuplicateMethod (dtb__648))) dtb__648)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 407 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstance = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) (mc5 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> (match mc5 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__650; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__651 } -> (match dtb__650 with
  | Frontend_dAst.C_Decl_DInstance (dtb__652, dtb__653, dtb__654, dtb__655) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__655))) (((((((v_elabInstanceSig mc2) mc1) mc0) mc4) (Frontend_dAst.v_nodeRefSpan dtb__655)) dtb__653) dtb__652))) (fun (p : (t_InstSigInfo, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__656; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__657 } -> (match ((Elab_dDict.v_findClass (v_instSigClass dtb__656)) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__655)) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp))
  | B_dData_dMaybe.C_Maybe_Just (dtb__658) -> (if ((((v_instanceLandingOk mc0) (Frontend_dAst.v_nodeRefSpan dtb__655)) dtb__658) dtb__653) then ((((((((v_elabInstanceWithClass mc1) mc0) dtb__658) dtb__656) dtb__657) dtb__653) dtb__654) (Frontend_dAst.v_nodeRefSpan dtb__655)) else ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__655)) Base_dErrorCatalog_dElab.C_TcError_OrphanInstance))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((Elab_dTypes.v_errAt dtb__651) "DT: internal: expected an instance declaration")
)
  | _ -> failwith "DT: impossible branch"
))

# 1432 "Vuna/Compiler/Elab/Class.vuna"
let rec v_checkInstanceHeadsGo = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) (mc5 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc6 : Elab_dTypes.t_DtInst B_dData_dList.t_List) (mc7 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__659, dtb__660) -> (match dtb__659 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__661; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__662 } -> (match dtb__661 with
  | Frontend_dAst.C_Decl_DInstance (dtb__663, dtb__664, dtb__665, dtb__666) -> ((Base_dCheck.v_bind (((((((v_elabInstanceSig mc2) mc3) mc0) mc4) (Frontend_dAst.v_nodeRefSpan dtb__666)) dtb__664) dtb__663)) (fun (p : (t_InstSigInfo, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__667; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__668 } -> (let iname = ((Elab_dInstName.v_instanceName (v_instSigClass dtb__667)) dtb__664) in (let isym = ((Elab_dInstName.v_instanceSymbol (v_instSigClass dtb__667)) dtb__664) in (let ikey = ((((Elab_dInstCoherence.v_instanceKey dtb__668) (v_instSigClass dtb__667)) (v_instSigTele dtb__667)) (v_instSigHead dtb__667)) in (let ty = (v_instTypeOf dtb__667) in (let inst = { Elab_dTypes.f_DtInst_dtInstName = iname; Elab_dTypes.f_DtInst_dtInstSym = isym; Elab_dTypes.f_DtInst_dtInstKey = ikey; Elab_dTypes.f_DtInst_dtInstTele = (v_instSigTele dtb__667); Elab_dTypes.f_DtInst_dtInstCtx = (v_instSigCtx dtb__667); Elab_dTypes.f_DtInst_dtInstHead = (v_instSigHead dtb__667); Elab_dTypes.f_DtInst_dtInstSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__666))) } in (let nd_uscrut29 = (((((((Elab_dInstCoherence.v_findInstanceClash dtb__668) iname) isym) ikey) (v_instSigTele dtb__667)) (v_instSigHead dtb__667)) ((B_dData_dList.v_append (Elab_dTypes.v_ecInstList dtb__668)) mc7)) in (match nd_uscrut29 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__669; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__670 } -> (match dtb__669 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_checkInstanceHeadsGo mc0) dtb__660) mc2) mc3) dtb__670) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = isym; B_dData_dTuple.f_Tuple2_t2_u1 = ty }, mc5))) (B_dData_dList.C_List__x58__x58_ (inst, mc6))) (B_dData_dList.C_List__x58__x58_ (inst, mc7)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__671) -> (match dtb__671 with
  | Elab_dInstCoherence.C_InstClash_ClashOverlap -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__666)) (Base_dErrorCatalog_dElab.C_TcError_OverlappingInstances (iname))) iname)
  | Elab_dInstCoherence.C_InstClash_ClashDuplicate -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__666)) (Base_dErrorCatalog_dElab.C_TcError_DuplicateInstance (iname))) iname)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkInstanceHeadsGo mc0) dtb__660) mc2) mc3) mc4) mc5) mc6) mc7)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_foldlAddInst mc4) (B_dData_dList.v_reverse mc6)) }))
  | _ -> failwith "DT: impossible branch"
))

# 1428 "Vuna/Compiler/Elab/Class.vuna"
let v_checkInstanceHeads = (fun (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((((((v_checkInstanceHeadsGo allDecls) decls) classes) globals) ec) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 1470 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabInstanceBodiesGo = (fun (mc0 : bool) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc4 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc5 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc6 : Elab_dTypes.t_Ec) (mc7 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__672, dtb__673) -> (match ((((((v_elabInstance mc2) mc5) mc3) mc4) mc6) dtb__672) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__674) -> (if mc0 then ((((((((v_elabInstanceBodiesGo mc0) dtb__673) mc2) mc3) mc4) mc5) ((Elab_dTypes.v_ecAddError mc6) dtb__674)) mc7) else (Base_dDiagnostic.C_Check_ErrC (dtb__674)))
  | Base_dDiagnostic.C_Check_OkC (dtb__675) -> (match dtb__675 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__676; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__677 } -> ((Base_dCheck.v_bind ((((v_instanceDefsOf mc6) dtb__677) (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__672)))) dtb__676)) (fun (newDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let ecTbl = ((Elab_dTypes.v_ecPutGlobalsTbl dtb__677) ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__676) (Elab_dTypes.v_ecGlobalsTbl dtb__677))) in ((((((((v_elabInstanceBodiesGo mc0) dtb__673) mc2) mc3) mc4) ((B_dData_dList.v_append mc5) dtb__676)) ecTbl) ((B_dData_dList.v_append newDefs) mc7)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc7); B_dData_dTuple.f_Tuple2_t2_u1 = mc6 }))
  | _ -> failwith "DT: impossible branch"
))

# 1458 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceBodies = (fun (recover : bool) (allDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((((((v_elabInstanceBodiesGo recover) ((Elab_dMeta.v_collectInstDecls allDecls) B_dData_dList.C_List_Nil)) ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_Decl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = d; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_declSpan d) })) allDecls)) classes) datas) globals) ec) B_dData_dList.C_List_Nil))

# 1529 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabInstancesGo = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) (mc5 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__678, dtb__679) -> ((Base_dCheck.v_bind ((((((v_elabInstance B_dData_dList.C_List_Nil) mc3) mc1) mc2) mc4) dtb__678)) (fun (p : ((string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__680; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__681 } -> ((((((v_elabInstancesGo dtb__679) mc1) mc2) ((B_dData_dList.v_append mc3) dtb__680)) dtb__681) ((B_dData_dList.v_append dtb__680) mc5))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }))
  | _ -> failwith "DT: impossible branch"
))

# 1526 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstances = (fun (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((((v_elabInstancesGo decls) classes) datas) globals) ec) B_dData_dList.C_List_Nil))

# 1123 "Vuna/Compiler/Elab/Class.vuna"
let v_dictGoalGroupRep = (fun (p : t_DictGoalGroup) -> (match p with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__682; f_DictGoalGroup_dictGoalGroupDom = dtb__683; f_DictGoalGroup_dictGoalGroupExtras = dtb__684 } -> dtb__682
  | _ -> failwith "DT: impossible branch"
))

# 1124 "Vuna/Compiler/Elab/Class.vuna"
let v_dictGoalGroupDom = (fun (p : t_DictGoalGroup) -> (match p with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__685; f_DictGoalGroup_dictGoalGroupDom = dtb__686; f_DictGoalGroup_dictGoalGroupExtras = dtb__687 } -> dtb__686
  | _ -> failwith "DT: impossible branch"
))

# 1125 "Vuna/Compiler/Elab/Class.vuna"
let v_dictGoalGroupExtras = (fun (p : t_DictGoalGroup) -> (match p with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__688; f_DictGoalGroup_dictGoalGroupDom = dtb__689; f_DictGoalGroup_dictGoalGroupExtras = dtb__690 } -> dtb__690
  | _ -> failwith "DT: impossible branch"
))

# 1198 "Vuna/Compiler/Elab/Class.vuna"
let v_dpName = (fun (p : t_DictPlan) -> (match p with
  | { f_DictPlan_dpName = dtb__691; f_DictPlan_dpLevel = dtb__692; f_DictPlan_dpDom = dtb__693; f_DictPlan_dpMetas = dtb__694 } -> dtb__691
  | _ -> failwith "DT: impossible branch"
))

# 1200 "Vuna/Compiler/Elab/Class.vuna"
let v_dpLevel = (fun (p : t_DictPlan) -> (match p with
  | { f_DictPlan_dpName = dtb__695; f_DictPlan_dpLevel = dtb__696; f_DictPlan_dpDom = dtb__697; f_DictPlan_dpMetas = dtb__698 } -> dtb__696
  | _ -> failwith "DT: impossible branch"
))

# 1202 "Vuna/Compiler/Elab/Class.vuna"
let v_dpDom = (fun (p : t_DictPlan) -> (match p with
  | { f_DictPlan_dpName = dtb__699; f_DictPlan_dpLevel = dtb__700; f_DictPlan_dpDom = dtb__701; f_DictPlan_dpMetas = dtb__702 } -> dtb__701
  | _ -> failwith "DT: impossible branch"
))

# 1204 "Vuna/Compiler/Elab/Class.vuna"
let v_dpMetas = (fun (p : t_DictPlan) -> (match p with
  | { f_DictPlan_dpName = dtb__703; f_DictPlan_dpLevel = dtb__704; f_DictPlan_dpDom = dtb__705; f_DictPlan_dpMetas = dtb__706 } -> dtb__706
  | _ -> failwith "DT: impossible branch"
))
