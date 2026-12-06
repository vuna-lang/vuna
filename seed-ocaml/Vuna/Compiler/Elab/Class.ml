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
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__6; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__7 } -> ((Base_dCommon.v_bind ((((Elab_dTerm.v_checkType mc0) mc1) mc2) (((Elab_dSig.v_quantifyClassSig (fun (nm : string) -> (B_dData_dMaybe.v_isJust ((Elab_dTypes.v_ctxLookup nm) mc1)))) dtb__7) (Frontend_dAst.v_exprSpan dtb__7)))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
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
and v_classKindExplicit = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (kexpr : Frontend_dAst.t_Expr) (rest : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((Elab_dTerm.v_checkType globals) Elab_dTypes.v_emptyCtx) ec) kexpr)) (fun (pk : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pk with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__26; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__27; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__28 } -> ((Base_dCommon.v_bind ((((v_elabClassParamKinds globals) dtb__28) rest) methods)) (fun (pr : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__29; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__30 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__29)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__30 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
# 160 "Vuna/Compiler/Elab/Class.vuna"
and v_classKindInfer = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (pname : string) (rest : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_elabClassParamKinds globals) ec) rest) methods)) (fun (pr : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pr with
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
let v_projectionParamNames = (fun (n : int) -> (if (n = 1) then (B_dData_dList.C_List__x58__x58_ ("_p", B_dData_dList.C_List_Nil)) else ((B_dData_dList.v_map (fun (i : int) -> ("_p" ^ ((B_dClass_dInterp.v_interp (B_dClass_dInterp.v_Interp_u51011357a64af849_ua B_dData_dInt.v_Show_u5d50346ebccee41e_uInt)) (Obj.magic i))))) ((B_dData_dList.v_range 0) n))))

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

# 440 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceConstraintParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__106, dtb__107) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__106; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | Frontend_dAst.C_Expr_EApp (dtb__108, dtb__109, dtb__110) -> (match dtb__108 with
  | Frontend_dAst.C_Expr_EVar (dtb__111, dtb__112) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__111; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__109 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 432 "Vuna/Compiler/Elab/Class.vuna"
let rec v_constraintPartsOf = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (match (v_instanceConstraintParts dtb__113) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc0) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict)
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> ((Base_dCommon.v_bind ((v_constraintPartsOf mc0) dtb__114)) (fun (ps : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb__115, ps))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 532 "Vuna/Compiler/Elab/Class.vuna"
let rec v_checkArgsAtKinds = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc4 : Core_dTerm.t_Value B_dData_dList.t_List) (mc5 : Base_dLoc.t_Span) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__116, dtb__117) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__118, dtb__119) -> ((Base_dCommon.v_bind ((((((Elab_dTerm_dImpl.v_checkTypeAtKind mc0) mc1) mc2) dtb__116) dtb__118) mc5)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__120; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__121 } -> ((Base_dCommon.v_bind ((((((v_checkArgsAtKinds mc0) mc1) dtb__121) dtb__117) dtb__119) mc5)) (fun (r : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__123 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__120, dtb__122)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__123 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc5) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp)
)
  | B_dData_dList.C_List_Nil -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc5) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp)
)
  | _ -> failwith "DT: impossible branch"
))

# 560 "Vuna/Compiler/Elab/Class.vuna"
let rec v_closedTypeTerm = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__124, dtb__125, dtb__126) -> (match (v_closedTypeTerm dtb__124) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (match (v_closedTypeArgs dtb__125) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__128) -> (B_dData_dMaybe.C_Maybe_Just (((Elab_dMeta.v_foldAppTerms dtb__127) dtb__128)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_EVar (dtb__129, dtb__130) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Term_TGlobal (dtb__129))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 571 "Vuna/Compiler/Elab/Class.vuna"
and v_closedTypeArgs = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__131, dtb__132) -> (match (v_closedTypeTerm dtb__131) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__133) -> (match (v_closedTypeArgs dtb__132) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__134))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 550 "Vuna/Compiler/Elab/Class.vuna"
let rec v_closedTypeTerms = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__135, dtb__136) -> (match (v_closedTypeTerm dtb__135) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> (match (v_closedTypeTerms dtb__136) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 581 "Vuna/Compiler/Elab/Class.vuna"
let v_isLowerStart = (fun (n : string) -> (Frontend_dName.v_isLowerName n))

# 608 "Vuna/Compiler/Elab/Class.vuna"
let rec v_seedKindOf = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__139, dtb__140) -> (match dtb__139 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__141; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__142 } -> (if (dtb__141 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__142)) else ((v_seedKindOf mc0) dtb__140))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 590 "Vuna/Compiler/Elab/Class.vuna"
let rec v_teleMetasInit = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ec) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__143, dtb__144) -> (match ((v_seedKindOf dtb__143) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__145) -> (match (((v_teleMetasInit dtb__144) mc1) mc2) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__146; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__147 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__143; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__145 }, dtb__146)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__147 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut7 = ((Elab_dTypes.v_newMeta Elab_dTypes.v_emptyCtx) mc2) in (match nd_uscrut7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__148; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__149 } -> (match dtb__148 with
  | Core_dTerm.C_Term_TMeta (dtb__150) -> (match (((v_teleMetasInit dtb__144) mc1) dtb__149) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__143; B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.C_Term_TMeta (dtb__150)) }, dtb__151)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match (((v_teleMetasInit dtb__144) mc1) dtb__149) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__153; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__154 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__143; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__148 }, dtb__153)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__154 }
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

# 614 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_bareTeleSeeds = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (match dtb__155 with
  | Frontend_dAst.C_Expr_EVar (dtb__159, dtb__160) -> (if (v_isLowerStart dtb__159) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__159; B_dData_dTuple.f_Tuple2_t2_u1 = ((Core_dEval.v_quote 0) dtb__157) }, ((v_bareTeleSeeds dtb__156) dtb__158))) else ((v_bareTeleSeeds dtb__156) dtb__158))
  | _ -> ((v_bareTeleSeeds dtb__156) dtb__158)
)
  | _ -> B_dData_dList.C_List_Nil
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 626 "Vuna/Compiler/Elab/Class.vuna"
let rec v_ctxBareTeleSeeds = (fun (mc0 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (match dtb__161 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__163; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__164 } -> (match ((Elab_dDict.v_findClass dtb__163) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_ctxBareTeleSeeds mc0) mc1) dtb__162)
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> (match ((Elab_dDict.v_dictArgKinds mc1) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__165)), B_dData_dList.C_List_Nil))))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_ctxBareTeleSeeds mc0) mc1) dtb__162)
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> ((B_dData_dList.v_append ((v_bareTeleSeeds dtb__164) dtb__166)) (((v_ctxBareTeleSeeds mc0) mc1) dtb__162))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 654 "Vuna/Compiler/Elab/Class.vuna"
let v_fallbackTeleKind = (fun (scanExprs : Frontend_dAst.t_Expr B_dData_dList.t_List) (v : string) -> ((Elab_dSig.v_arityFun ((Elab_dSig.v_exprMaxAppArityIn v) scanExprs)) (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))))

# 642 "Vuna/Compiler/Elab/Class.vuna"
let v_resolveTeleKind = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : string) (mc2 : Core_dTerm.t_Term) (mc3 : Elab_dTypes.t_Ec) -> (match mc2 with
  | Core_dTerm.C_Term_TMeta (dtb__167) -> (match ((Core_dTerm.v_solsLookup dtb__167) (Elab_dTypes.v_ecSolsP mc3)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> (let q = ((Core_dEval.v_quote 0) dtb__168) in (if ((Core_dTerm.v_hasFreeTermVar 0) q) then ((v_fallbackTeleKind mc0) mc1) else q))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_fallbackTeleKind mc0) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc2
))

# 637 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_resolveTeleKinds = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ec) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (match dtb__169 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__172 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_resolveTeleKind mc0) dtb__171) dtb__172) mc2) }, (((v_resolveTeleKinds mc0) dtb__170) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vuna/Compiler/Elab/Class.vuna"
let v_addFreeLower = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__173, dtb__174) -> mc0
  | Frontend_dAst.C_Expr_EDo (dtb__175, dtb__176) -> mc0
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__177, dtb__178, dtb__179) -> mc0
  | Frontend_dAst.C_Expr_ERecord (dtb__180, dtb__181, dtb__182) -> mc0
  | Frontend_dAst.C_Expr_EField (dtb__183, dtb__184, dtb__185) -> mc0
  | Frontend_dAst.C_Expr_EIf (dtb__186, dtb__187, dtb__188, dtb__189) -> mc0
  | Frontend_dAst.C_Expr_ECase (dtb__190, dtb__191, dtb__192) -> mc0
  | Frontend_dAst.C_Expr_ELet (dtb__193, dtb__194, dtb__195, dtb__196) -> mc0
  | Frontend_dAst.C_Expr_EPi (dtb__197, dtb__198, dtb__199, dtb__200, dtb__201, dtb__202) -> mc0
  | Frontend_dAst.C_Expr_EApp (dtb__203, dtb__204, dtb__205) -> mc0
  | Frontend_dAst.C_Expr_ELam (dtb__206, dtb__207, dtb__208) -> mc0
  | Frontend_dAst.C_Expr_EFloat (dtb__209, dtb__210) -> mc0
  | Frontend_dAst.C_Expr_EStr (dtb__211, dtb__212) -> mc0
  | Frontend_dAst.C_Expr_EInt (dtb__213, dtb__214) -> mc0
  | Frontend_dAst.C_Expr_EVar (dtb__215, dtb__216) -> (if (v_isLowerStart dtb__215) then (B_dData_dList.C_List__x58__x58_ (dtb__215, mc0)) else mc0)
  | _ -> failwith "DT: impossible branch"
))

# 657 "Vuna/Compiler/Elab/Class.vuna"
let v_exprFreeLower = (fun (e : Frontend_dAst.t_Expr) -> (((Frontend_dAstWalk.v_foldExpr v_addFreeLower) B_dData_dList.C_List_Nil) e))

# 677 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_keepOutBanned = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__217, dtb__218) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__217) mc0) then ((v_keepOutBanned mc0) dtb__218) else (B_dData_dList.C_List__x58__x58_ (dtb__217, ((v_keepOutBanned mc0) dtb__218))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 586 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceTeleMetas = (fun (banned : (string, bool) B_dContainer_dHashMap.t_HashMap) (exprs : Frontend_dAst.t_Expr B_dData_dList.t_List) (seeds : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (((v_teleMetasInit (B_dData_dList.v_nubNames ((v_keepOutBanned banned) ((B_dData_dList.v_concatMap v_exprFreeLower) exprs)))) seeds) ec))

# 686 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instanceTeleCtxGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__219, dtb__220) -> (match dtb__219 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__221; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__222 } -> ((v_instanceTeleCtxGo dtb__220) (((Elab_dTypes.v_ctxBindValue dtb__221) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__222)) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 683 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceTeleCtx = (fun (tele : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_instanceTeleCtxGo tele) Elab_dTypes.v_emptyCtx))

# 732 "Vuna/Compiler/Elab/Class.vuna"
let v_ctxDictName = (fun (k : int) -> ("_ctx" ^ (string_of_int k)))

# 724 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instBodyCtxGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__223, dtb__224) -> (((v_instBodyCtxGo (((Elab_dTypes.v_ctxBindValue (v_ctxDictName mc2)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc0)) (((Core_dTerm.v_shift 0) mc2) dtb__223))) mc0)) dtb__224) (mc2 + 1))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 742 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_instTeleLam = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__225, dtb__226) -> (match dtb__225 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__227; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__228 } -> (Core_dTerm.C_Term_TLam (dtb__227, Core_dTerm.C_Rig_Rig0, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, ((v_instTeleLam mc0) dtb__226)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 749 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_instCtxLamGo = (fun (body : Core_dTerm.t_Term) (remaining : int) (k : int) -> (if (remaining <= 0) then body else (Core_dTerm.C_Term_TLam ((v_ctxDictName k), Core_dTerm.C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, (((v_instCtxLamGo body) (remaining - 1)) (k + 1))))))

# 746 "Vuna/Compiler/Elab/Class.vuna"
let v_instCtxLam = (fun (body : Core_dTerm.t_Term) (nCtx : int) (k : int) -> (((v_instCtxLamGo body) (nCtx - k)) k))

# 765 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instTypeCtx = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (((v_instTypeCtx (Core_dTerm.C_Term_TPi ((v_ctxDictName mc2), true, Core_dTerm.C_Rig_RigOmega, (((Core_dTerm.v_shift 0) mc2) dtb__229), mc0))) dtb__230) (mc2 - 1))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 770 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_instTypeTele = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__231, dtb__232) -> (match dtb__231 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__233; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__234 } -> (Core_dTerm.C_Term_TPi (dtb__233, true, Core_dTerm.C_Rig_Rig0, dtb__234, ((v_instTypeTele mc0) dtb__232)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 777 "Vuna/Compiler/Elab/Class.vuna"
let v_canonicalMethodShort = (fun (name : string) -> (if ((Elab_dMeta.v_baseNameOf name) = "eq") then "==" else (if ((Elab_dMeta.v_baseNameOf name) = "neq") then "/=" else (if ((Elab_dMeta.v_baseNameOf name) = "lt") then "<" else (if ((Elab_dMeta.v_baseNameOf name) = "le") then "<=" else (if ((Elab_dMeta.v_baseNameOf name) = "gt") then ">" else (if ((Elab_dMeta.v_baseNameOf name) = "ge") then ">=" else (if ((Elab_dMeta.v_baseNameOf name) = "add") then "+" else (if ((Elab_dMeta.v_baseNameOf name) = "sub") then "-" else (if ((Elab_dMeta.v_baseNameOf name) = "mul") then "*" else (if ((Elab_dMeta.v_baseNameOf name) = "div") then "/" else (if ((Elab_dMeta.v_baseNameOf name) = "bind") then ">>=" else (let other = (Elab_dMeta.v_baseNameOf name) in other)))))))))))))

# 793 "Vuna/Compiler/Elab/Class.vuna"
let v_sameMethodShort = (fun (a : string) (b : string) -> ((v_canonicalMethodShort a) = (v_canonicalMethodShort b)))

# 796 "Vuna/Compiler/Elab/Class.vuna"
let rec v_anySameMethod = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__235, dtb__236) -> (if ((v_sameMethodShort mc0) dtb__235) then true else ((v_anySameMethod mc0) dtb__236))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 804 "Vuna/Compiler/Elab/Class.vuna"
let rec v_firstUnknownInstanceMethodGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__237, dtb__238) -> (match dtb__237 with
  | Frontend_dAst.C_Decl_DFun (dtb__239, dtb__240, dtb__241, dtb__242) -> (if ((v_anySameMethod (Elab_dMeta.v_baseNameOf dtb__239)) mc0) then ((v_firstUnknownInstanceMethodGo mc0) dtb__238) else (B_dData_dMaybe.C_Maybe_Just (dtb__239)))
  | _ -> ((v_firstUnknownInstanceMethodGo mc0) dtb__238)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 800 "Vuna/Compiler/Elab/Class.vuna"
let v_firstUnknownInstanceMethod = (fun (cls : Elab_dTypes.t_DtClass) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_firstUnknownInstanceMethodGo ((B_dData_dList.v_map (fun (m : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (Elab_dMeta.v_baseNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic m))))) (cls).Elab_dTypes.f_DtClass_dtClassMethods)) methods))

# 819 "Vuna/Compiler/Elab/Class.vuna"
let rec v_firstDuplicateInstanceMethodGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__243, dtb__244) -> (match dtb__243 with
  | Frontend_dAst.C_Decl_DFun (dtb__245, dtb__246, dtb__247, dtb__248) -> (let short = (Elab_dMeta.v_baseNameOf dtb__245) in (if ((v_anySameMethod short) mc0) then (let canon = (v_canonicalMethodShort short) in (match ((B_dData_dList.v_lookupPair canon) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__249) -> (if (dtb__249 = short) then (((v_firstDuplicateInstanceMethodGo mc0) dtb__244) mc2) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = canon; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__248) })))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_firstDuplicateInstanceMethodGo mc0) dtb__244) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = canon; B_dData_dTuple.f_Tuple2_t2_u1 = short }, mc2)))
  | _ -> failwith "DT: impossible branch"
)) else (((v_firstDuplicateInstanceMethodGo mc0) dtb__244) mc2)))
  | _ -> (((v_firstDuplicateInstanceMethodGo mc0) dtb__244) mc2)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 815 "Vuna/Compiler/Elab/Class.vuna"
let v_firstDuplicateInstanceMethod = (fun (cls : Elab_dTypes.t_DtClass) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((v_firstDuplicateInstanceMethodGo ((B_dData_dList.v_map (fun (m : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (Elab_dMeta.v_baseNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic m))))) (cls).Elab_dTypes.f_DtClass_dtClassMethods)) methods) B_dData_dList.C_List_Nil))

# 849 "Vuna/Compiler/Elab/Class.vuna"
let rec v_hasMethodClauses = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__250, dtb__251) -> (match dtb__250 with
  | Frontend_dAst.C_Decl_DFun (dtb__252, dtb__253, dtb__254, dtb__255) -> (if ((v_sameMethodShort dtb__252) mc0) then true else ((v_hasMethodClauses mc0) dtb__251))
  | _ -> ((v_hasMethodClauses mc0) dtb__251)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 841 "Vuna/Compiler/Elab/Class.vuna"
let rec v_firstMissingInstanceMethodGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__256, dtb__257) -> (if ((v_hasMethodClauses (Elab_dMeta.v_baseNameOf (B_dData_dTuple_dOps.v_firstOf dtb__256))) mc1) then ((v_firstMissingInstanceMethodGo dtb__257) mc1) else (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__256))))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 838 "Vuna/Compiler/Elab/Class.vuna"
let v_firstMissingInstanceMethod = (fun (cls : Elab_dTypes.t_DtClass) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_firstMissingInstanceMethodGo (cls).Elab_dTypes.f_DtClass_dtClassMethods) methods))

# 860 "Vuna/Compiler/Elab/Class.vuna"
let rec v_findClassDecl = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__258, dtb__259) -> (match dtb__258 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__260; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__261 } -> (match dtb__260 with
  | Frontend_dAst.C_Decl_DClass (dtb__262, dtb__263, dtb__264, dtb__265, dtb__266) -> (if (dtb__262 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__260)) else ((v_findClassDecl mc0) dtb__259))
  | _ -> ((v_findClassDecl mc0) dtb__259)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 868 "Vuna/Compiler/Elab/Class.vuna"
let rec v_findClassMethodSpan = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__267, dtb__268) -> (if ((Frontend_dAst.v_classMethodName dtb__267) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_classMethodSpan dtb__267))) else ((v_findClassMethodSpan mc0) dtb__268))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 873 "Vuna/Compiler/Elab/Class.vuna"
let v_classMethodSpanOf = (fun (cls : Elab_dTypes.t_DtClass) (mname : string) (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let nd_uscrut3 = ((v_findClassDecl (Elab_dTypes.v_dtClassName cls)) decls) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__269) -> (match dtb__269 with
  | Frontend_dAst.C_Decl_DClass (dtb__270, dtb__271, dtb__272, dtb__273, dtb__274) -> ((v_findClassMethodSpan mname) dtb__273)
  | _ -> ((B_dData_dList.v_lookupPair mname) (cls).Elab_dTypes.f_DtClass_dtClassMethodSpans)
)
  | _ -> ((B_dData_dList.v_lookupPair mname) (cls).Elab_dTypes.f_DtClass_dtClassMethodSpans)
)))

# 880 "Vuna/Compiler/Elab/Class.vuna"
let v_ctorResultType = (fun (cls : Elab_dTypes.t_DtClass) (args : Core_dTerm.t_Term B_dData_dList.t_List) -> ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName cls))))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Term) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic a); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 })) args)))

# 692 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabConstraintDomains = (fun (mc0 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Base_dLoc.t_Span) (mc5 : Elab_dTypes.t_Ec) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__275, dtb__276) -> (match dtb__275 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__277; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__278 } -> (match ((Elab_dDict.v_findClass dtb__277) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc4) (Base_dErrorCatalog_dElab.C_TcError_UnknownClass (dtb__277))) dtb__277)
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> (match ((Elab_dDict.v_dictArgKinds mc5) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__279)), B_dData_dList.C_List_Nil))))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc4) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict)
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Class") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Class") (String.concat "" ["constraint-dom: "; dtb__277; " args="; (string_of_int (B_dData_dList.v_length dtb__278)); " kinds="; (string_of_int (B_dData_dList.v_length dtb__280))])) else 0) in (if ((B_dData_dList.v_length dtb__280) <> (B_dData_dList.v_length dtb__278)) then ((Base_dErrorCatalog_dElab.v_tcErr0 mc4) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict) else ((Base_dCommon.v_bind ((((((v_checkArgsAtKinds mc1) mc2) mc5) dtb__278) dtb__280) mc4)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__281; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__282 } -> ((Base_dCommon.v_bind ((((((v_elabConstraintDomains mc0) mc1) mc2) dtb__276) mc4) dtb__282)) (fun (r : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__283; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__284 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (((v_ctorResultType dtb__279) dtb__281), dtb__283)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__284 }))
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
let v_elabClassFinal = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (tname : string) (paramNames : string B_dData_dList.t_List) (superParts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (methodsP : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pKinds : Core_dTerm.t_Term B_dData_dList.t_List) (fieldTys : Core_dTerm.t_Term B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (let paramsKinds = ((B_dData_dList.v_zip paramNames) pKinds) in (let classCtx = ((v_bindClassParams paramsKinds) Elab_dTypes.v_emptyCtx) in ((Base_dCommon.v_bind ((((((v_elabConstraintDomains (Elab_dTypes.v_ecClasses ec)) globals) classCtx) superParts) sp) ec)) (fun (pq : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pq with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__285; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__286 } -> (let nFields = (B_dData_dList.v_length fieldTys) in (let dname = (Elab_dMeta.v_dictTypeName tname) in (let cname = (Elab_dMeta.v_dictCtorName tname) in (let dapp = ((v_dictAppTermOf dname) paramNames) in (let ctorTy = ((v_foldParamPis paramsKinds) ((v_foldPiFieldTys fieldTys) dapp)) in (let tele = (Elab_dMeta.v_teleOfType ctorTy) in (let dd = { Elab_dTypes.f_DtData_dtDataName = dname; Elab_dTypes.f_DtData_dtDataParams = tele; Elab_dTypes.f_DtData_dtDataCtors = (B_dData_dList.C_List__x58__x58_ ({ Elab_dTypes.f_DtCtor_dtCtorName = cname; Elab_dTypes.f_DtCtor_dtCtorFamily = dname; Elab_dTypes.f_DtCtor_dtCtorTelescope = tele; Elab_dTypes.f_DtCtor_dtCtorType = ctorTy; Elab_dTypes.f_DtCtor_dtCtorSpan = B_dData_dMaybe.C_Maybe_Nothing }, B_dData_dList.C_List_Nil)); Elab_dTypes.f_DtData_dtDataKind = ((v_foldParamPis paramsKinds) (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))); Elab_dTypes.f_DtData_dtDataViaClasses = B_dData_dList.C_List_Nil; Elab_dTypes.f_DtData_dtDataLinear = false; Elab_dTypes.f_DtData_dtDataNewtype = false; Elab_dTypes.f_DtData_dtDataFields = B_dData_dList.C_List_Nil; Elab_dTypes.f_DtData_dtDataIsRecord = false } in (let projs = (((((v_methodProjections tname) paramNames) pKinds) methodsP) fieldTys) in (let projSpans = ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_ClassMethod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.v_classMethodName m); B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_classMethodSpan m) })) methods) in (let fieldCtx = ((v_bindClassParams paramsKinds) Elab_dTypes.v_emptyCtx) in (let opaqueFields = ((B_dData_dList.v_map (fun (t : Core_dTerm.t_Term) -> ((Elab_dMeta.v_opaqueDeclFieldOf ((Elab_dMeta.v_isOpaqueRuntimeTyDecl dtb__286) fieldCtx)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) fieldCtx)) t)))) fieldTys) in (let projBodies = ((((((v_projectionDefsOpaque opaqueFields) tname) (B_dData_dList.v_length paramNames)) methodsP) fieldTys) nFields) in (let cls = { Elab_dTypes.f_DtClass_dtClassName = tname; Elab_dTypes.f_DtClass_dtClassParams = paramNames; Elab_dTypes.f_DtClass_dtClassSupers = dtb__285; Elab_dTypes.f_DtClass_dtClassMethods = projs; Elab_dTypes.f_DtClass_dtClassFieldTys = fieldTys; Elab_dTypes.f_DtClass_dtClassMethodSpans = projSpans } in (let ec2 = ((Elab_dTypes.v_ecAddClass ((Elab_dTypes.v_ecAddData dtb__286) dd)) cls) in (let ec3 = ((v_foldlAddDef ec2) projBodies) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple5_t5_u0 = dd; B_dData_dTuple.f_Tuple5_t5_u1 = projs; B_dData_dTuple.f_Tuple5_t5_u2 = cls; B_dData_dTuple.f_Tuple5_t5_u3 = projSpans; B_dData_dTuple.f_Tuple5_t5_u4 = ec3 })))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 90 "Vuna/Compiler/Elab/Class.vuna"
let v_elabClassKinds = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (tname : string) (params : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (supers : Frontend_dAst.t_Expr B_dData_dList.t_List) (methods : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (methodsP : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pKinds : Core_dTerm.t_Term B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (let paramNames = (v_classParamNames params) in (let paramsKinds = ((B_dData_dList.v_zip paramNames) pKinds) in ((Base_dCommon.v_bind ((v_constraintPartsOf sp) supers)) (fun (superParts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_classFieldTys globals) ec) paramsKinds) methodsP)) (fun (p : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((((((((((v_elabClassFinal globals) (B_dData_dTuple_dOps.v_secondOf p)) tname) paramNames) superParts) methods) methodsP) pKinds) (B_dData_dTuple_dOps.v_firstOf p)) sp))))))))

# 76 "Vuna/Compiler/Elab/Class.vuna"
let v_elabClass = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> (match mc2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__287; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__288 } -> (match dtb__287 with
  | Frontend_dAst.C_Decl_DClass (dtb__289, dtb__290, dtb__291, dtb__292, dtb__293) -> (if ((B_dData_dList.v_length dtb__290) = 0) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__293)) Base_dErrorCatalog_dElab.C_TcError_ClassNoParam) else (let methodsP = (v_classMethodPairs dtb__292) in ((Base_dCommon.v_bind ((((v_elabClassParamKinds mc0) mc1) dtb__290) methodsP)) (fun (pk : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (((((((((v_elabClassKinds mc0) (B_dData_dTuple_dOps.v_secondOf pk)) dtb__289) dtb__290) dtb__291) dtb__292) methodsP) (B_dData_dTuple_dOps.v_firstOf pk)) (Frontend_dAst.v_nodeRefSpan dtb__293))))))
  | _ -> ((Elab_dTypes.v_errAt dtb__288) "DT: internal: expected a class declaration")
)
  | _ -> failwith "DT: impossible branch"
))

# 492 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceConstrained = (fun (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec0 : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (cls : Elab_dTypes.t_DtClass) (argExprs : Frontend_dAst.t_Expr B_dData_dList.t_List) (ctxParts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let ctxArgs = ((B_dData_dList.v_concatMap (fun (p : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))) ctxParts) in (let banned = (Elab_dSig.v_topQuantBanned ((B_dData_dList.v_filter (fun (n : string) -> (((Elab_dMeta.v_isTypeName globals) ec0) n))) ((Elab_dSig.v_definedNamesInFile allDecls) (sp).Base_dLoc.f_Span_spanFile))) in (let scanExprs = ((B_dData_dList.v_append argExprs) ctxArgs) in (let kindMaybe = ((Elab_dDict.v_dictArgKinds ec0) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName cls)), B_dData_dList.C_List_Nil))))) in (match kindMaybe with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__294) -> (if ((B_dData_dList.v_length dtb__294) <> (B_dData_dList.v_length argExprs)) then ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp) else (let seeds = ((B_dData_dList.v_append ((v_bareTeleSeeds argExprs) dtb__294)) (((v_ctxBareTeleSeeds classes) ec0) ctxParts)) in (let init = ((((v_instanceTeleMetas banned) scanExprs) seeds) ec0) in (let tele0 = (B_dData_dTuple_dOps.v_firstOf init) in (let ec1 = (B_dData_dTuple_dOps.v_secondOf init) in (let teleCtx0 = (v_instanceTeleCtx tele0) in ((Base_dCommon.v_bind ((((((v_checkArgsAtKinds globals) teleCtx0) ec1) argExprs) dtb__294) sp)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__295; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__296 } -> ((Base_dCommon.v_bind ((((((v_elabConstraintDomains classes) globals) teleCtx0) ctxParts) sp) dtb__296)) (fun (r : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__297; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__298 } -> (let tele = (((v_resolveTeleKinds scanExprs) tele0) dtb__298) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_InstSigInfo_instSigClass = (Elab_dTypes.v_dtClassName cls); f_InstSigInfo_instSigTele = tele; f_InstSigInfo_instSigCtx = dtb__297; f_InstSigInfo_instSigArgs = dtb__295; f_InstSigInfo_instSigHead = ((v_ctorResultType cls) dtb__295) }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__298 })))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 461 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceSig = (fun (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec0 : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (headExpr : Frontend_dAst.t_Expr) (ctxE : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match (v_instanceHeadParts headExpr) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__299) -> (match ((Elab_dDict.v_findClass (B_dData_dTuple_dOps.v_firstOf dtb__299)) classes) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownClass ((B_dData_dTuple_dOps.v_firstOf dtb__299)))) (B_dData_dTuple_dOps.v_firstOf dtb__299))
  | B_dData_dMaybe.C_Maybe_Just (dtb__300) -> (match (B_dData_dTuple_dOps.v_secondOf dtb__299) with
  | dtb__301 -> (if ((B_dData_dList.v_length dtb__301) <> (B_dData_dList.v_length (dtb__300).Elab_dTypes.f_DtClass_dtClassParams)) then ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp) else ((Base_dCommon.v_bind ((v_constraintPartsOf sp) ctxE)) (fun (ctxParts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((((v_elabInstanceConstrained classes) globals) allDecls) ec0) sp) dtb__300) dtb__301) ctxParts))))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 896 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_zipMethodFields = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__302, dtb__303) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__302); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__304 }, ((v_zipMethodFields dtb__303) dtb__305)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 893 "Vuna/Compiler/Elab/Class.vuna"
let v_zipClassFields = (fun (cls : Elab_dTypes.t_DtClass) -> ((v_zipMethodFields (cls).Elab_dTypes.f_DtClass_dtClassMethods) (cls).Elab_dTypes.f_DtClass_dtClassFieldTys))

# 965 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instArgAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__306)) else ((v_instArgAt (mc0 - 1)) dtb__307))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 908 "Vuna/Compiler/Elab/Class.vuna"
let rec v_substInstParamsGo = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TIf (dtb__308, dtb__309, dtb__310) -> ((Base_dCommon.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__308)) (fun (c2 : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__309)) (fun (th2 : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__310)) (fun (el2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TIf (c2, th2, el2))))))))))
  | Core_dTerm.C_Term_TCase (dtb__311, dtb__312) -> ((Base_dCommon.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__311)) (fun (scrut2 : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (((v_substInstParamsAlt mc0) mc1) mc2)) dtb__312)) (fun (alts2 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TCase (scrut2, alts2))))))))
  | Core_dTerm.C_Term_TMk (dtb__313, dtb__314) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (((v_substInstParamsPair mc0) mc1) mc2)) dtb__314)) (fun (cs2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TMk (dtb__313, cs2))))))
  | Core_dTerm.C_Term_TCon (dtb__315, dtb__316) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (((v_substInstParamsPair mc0) mc1) mc2)) dtb__316)) (fun (cs2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TCon (dtb__315, cs2))))))
  | Core_dTerm.C_Term_TApp (dtb__317, dtb__318, dtb__319, dtb__320) -> ((Base_dCommon.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__317)) (fun (f2 : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__318)) (fun (a2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TApp (f2, a2, dtb__319, dtb__320))))))))
  | Core_dTerm.C_Term_TLam (dtb__321, dtb__322, dtb__323, dtb__324, dtb__325) -> ((Base_dCommon.v_bind ((((v_substInstParamsSlot mc0) mc1) mc2) dtb__323)) (fun (slot2 : (Core_dTerm.t_LamMark, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((((v_substInstParamsGo mc0) mc1) (mc2 + 1)) dtb__325)) (fun (body2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TLam (dtb__321, dtb__322, slot2, dtb__324, body2))))))))
  | Core_dTerm.C_Term_TPi (dtb__326, dtb__327, dtb__328, dtb__329, dtb__330) -> ((Base_dCommon.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__329)) (fun (dom2 : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind ((((v_substInstParamsGo mc0) mc1) (mc2 + 1)) dtb__330)) (fun (cod2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.C_Term_TPi (dtb__326, dtb__327, dtb__328, dom2, cod2))))))))
  | Core_dTerm.C_Term_TVar (dtb__331, dtb__332, dtb__333) -> (if (dtb__332 >= mc2) then (if ((dtb__332 - mc2) < mc0) then (match ((v_instArgAt ((mc0 - 1) - (dtb__332 - mc2))) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__334) -> (Base_dDiagnostic.C_Check_OkC ((((Core_dTerm.v_shift 0) mc2) dtb__334)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "substInstParams: instance head argument index out of range")
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiagnostic.C_Check_OkC (mc3))) else (Base_dDiagnostic.C_Check_OkC (mc3)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc3))
))
# 945 "Vuna/Compiler/Elab/Class.vuna"
and v_substInstParamsSlot = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : (Core_dTerm.t_LamMark, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__335) -> (match dtb__335 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__336; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__337; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__338 } -> ((Base_dCommon.v_bind ((((v_substInstParamsMaybe mc0) mc1) mc2) dtb__337)) (fun (bt2 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((((v_substInstParamsMaybe mc0) mc1) (mc2 + 1)) dtb__338)) (fun (rt2 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__336; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))
# 952 "Vuna/Compiler/Elab/Class.vuna"
and v_substInstParamsMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> ((Base_dCommon.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__339)) (fun (t2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (t2))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))
# 957 "Vuna/Compiler/Elab/Class.vuna"
and v_substInstParamsPair = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (match mc3 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__340; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__341 } -> ((Base_dCommon.v_bind ((((v_substInstParamsGo mc0) mc1) mc2) dtb__340)) (fun (t2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = t2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__341 }))))
  | _ -> failwith "DT: impossible branch"
))
# 961 "Vuna/Compiler/Elab/Class.vuna"
and v_substInstParamsAlt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_CaseAlt) -> (match mc3 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__342; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__343; Core_dTerm.f_CaseAlt_caseAltBody = dtb__344 } -> ((Base_dCommon.v_bind ((((v_substInstParamsGo mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__343))) dtb__344)) (fun (b2 : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__342; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__343; Core_dTerm.f_CaseAlt_caseAltBody = b2 }))))
  | _ -> failwith "DT: impossible branch"
))

# 905 "Vuna/Compiler/Elab/Class.vuna"
let v_substInstParams = (fun (args : Core_dTerm.t_Term B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((((v_substInstParamsGo (B_dData_dList.v_length args)) args) 0) t))

# 339 "Vuna/Compiler/Elab/Class.vuna"
let rec v_checkSuperClasses = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : string) (mc4 : Base_dLoc.t_Span) (mc5 : Core_dTerm.t_Term B_dData_dList.t_List) (mc6 : Core_dTerm.t_Term B_dData_dList.t_List) (mc7 : Elab_dTypes.t_Ec) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__345, dtb__346) -> ((Base_dCommon.v_bind ((v_substInstParams mc5) dtb__345)) (fun (s2 : Core_dTerm.t_Term) -> (let goal = ((Elab_dTypes.v_evalCtx mc1) (((Core_dTerm.v_shift 0) mc2) s2)) in (let nd_uscrut13 = (((((Elab_dDict.v_searchInstanceIn mc0) mc1) mc7) goal) mc4) in (match nd_uscrut13 with
  | Base_dDiagnostic.C_Check_OkC (dtb__347) -> (match dtb__347 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__348; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__349 } -> ((((((((v_checkSuperClasses mc0) mc1) mc2) mc3) mc4) mc5) dtb__346) dtb__349)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__350) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 mc4) (Base_dErrorCatalog_dElab.C_TcError_SuperclassNotSatisfied (mc3, (Core_dEval.v_showValue goal)))) mc3) (Core_dEval.v_showValue goal))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc7))
  | _ -> failwith "DT: impossible branch"
))

# 993 "Vuna/Compiler/Elab/Class.vuna"
let rec v_methodClausesGo = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__351, dtb__352) -> (match dtb__351 with
  | Frontend_dAst.C_Decl_DFun (dtb__353, dtb__354, dtb__355, dtb__356) -> (if ((v_sameMethodShort dtb__353) mc0) then (((v_methodClausesGo mc0) dtb__352) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__354; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__355 }, mc2))) else (((v_methodClausesGo mc0) dtb__352) mc2))
  | _ -> (((v_methodClausesGo mc0) dtb__352) mc2)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 990 "Vuna/Compiler/Elab/Class.vuna"
let v_methodClausesNamed = (fun (mname : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((v_methodClausesGo mname) decls) B_dData_dList.C_List_Nil))

# 1052 "Vuna/Compiler/Elab/Class.vuna"
let v_ctxDictDomEqual = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) depth) ((Elab_dTypes.v_forceVal ec) a)) ((Elab_dTypes.v_forceVal ec) b)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__357) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__358) -> false
  | _ -> failwith "DT: impossible branch"
))

# 1043 "Vuna/Compiler/Elab/Class.vuna"
let rec v_matchCtxDictIdxGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : Elab_dTypes.t_Ec) (mc4 : int) (mc5 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__359, dtb__360) -> (if (mc4 >= mc1) then B_dData_dMaybe.C_Maybe_Nothing else (match dtb__359 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__361; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__362 } -> (if ((((v_ctxDictDomEqual mc3) (Elab_dTypes.v_ctxDepth mc0)) (((Elab_dTypes.v_varTypeValue mc0) mc4) dtb__362)) mc2) then (B_dData_dMaybe.C_Maybe_Just (mc4)) else ((((((v_matchCtxDictIdxGo mc0) mc1) mc2) mc3) (mc4 + 1)) dtb__360))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1040 "Vuna/Compiler/Elab/Class.vuna"
let v_matchCtxDictIdx = (fun (ctx : Elab_dTypes.t_Ctx) (nCtx : int) (dom : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) -> ((((((v_matchCtxDictIdxGo ctx) nCtx) dom) ec) 0) (ctx).Elab_dTypes.f_Ctx_ctxItems))

# 1024 "Vuna/Compiler/Elab/Class.vuna"
let rec v_solveCtxGoalsGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : int) (mc2 : Elab_dTypes.t_Ec) (mc3 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc5 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__363, dtb__364) -> (match dtb__363 with
  | { Elab_dTypes.f_Constraint_conId = dtb__365; Elab_dTypes.f_Constraint_conKind = dtb__366; Elab_dTypes.f_Constraint_conMeta = dtb__367; Elab_dTypes.f_Constraint_conDom = dtb__368; Elab_dTypes.f_Constraint_conSpan = dtb__369; Elab_dTypes.f_Constraint_conDepth = dtb__370 } -> (match ((Core_dTerm.v_metaLookup dtb__367) (Elab_dTypes.v_ecSolTbl mc2)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__371) -> ((((((v_solveCtxGoalsGo mc0) mc1) mc2) dtb__364) mc4) mc5)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((v_matchCtxDictIdx mc0) mc1) dtb__368) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_solveCtxGoalsGo mc0) mc1) mc2) dtb__364) (B_dData_dList.C_List__x58__x58_ (dtb__363, mc4))) mc5)
  | B_dData_dMaybe.C_Maybe_Just (dtb__372) -> (let k = ((mc1 - 1) - dtb__372) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl mc2)) (Elab_dTypes.v_ecSolsP mc2)) (Elab_dTypes.v_ctxDepth mc0)) dtb__367) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ((v_ctxDictName k), (((Elab_dTypes.v_ctxDepth mc0) - mc1) + k), B_dData_dList.C_List_Nil))))) with
  | Base_dDiagnostic.C_Check_OkC (dtb__373) -> ((((((v_solveCtxGoalsGo mc0) mc1) ((Elab_dTypes.v_ecPutSols mc2) (Core_dTerm.v_solsList dtb__373))) dtb__364) mc4) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__367; B_dData_dTuple.f_Tuple2_t2_u1 = k }, mc5)))
  | Base_dDiagnostic.C_Check_ErrC (dtb__374) -> ((((((v_solveCtxGoalsGo mc0) mc1) mc2) dtb__364) mc4) mc5)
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

# 1021 "Vuna/Compiler/Elab/Class.vuna"
let v_solveCtxGoals = (fun (ctx : Elab_dTypes.t_Ctx) (nCtx : int) (_unTele : int) (ec : Elab_dTypes.t_Ec) (acc : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((v_solveCtxGoalsGo ctx) nCtx) ec) (Elab_dTypes.v_ecPendingList ec)) B_dData_dList.C_List_Nil) acc))

# 1061 "Vuna/Compiler/Elab/Class.vuna"
let rec v_applyCtxSubstsTo = (fun (mc0 : int) (mc1 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__375, dtb__376) -> (match dtb__375 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__377; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__378 } -> (((v_applyCtxSubstsTo mc0) dtb__376) ((((Core_dTerm.v_substMetaVar dtb__377) (v_ctxDictName dtb__378)) ((mc0 + dtb__378) + 1)) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1072 "Vuna/Compiler/Elab/Class.vuna"
let rec v_resolveRigidGoalsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Base_dLoc.t_Span) (mc3 : int) (mc4 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc5 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc6 : (int, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Elab_dTypes.t_Ec) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__379, dtb__380) -> (match dtb__379 with
  | { Elab_dTypes.f_Constraint_conId = dtb__381; Elab_dTypes.f_Constraint_conKind = dtb__382; Elab_dTypes.f_Constraint_conMeta = dtb__383; Elab_dTypes.f_Constraint_conDom = dtb__384; Elab_dTypes.f_Constraint_conSpan = dtb__385; Elab_dTypes.f_Constraint_conDepth = dtb__386 } -> (if (dtb__381 < mc3) then ((((((((v_resolveRigidGoalsGo mc0) mc1) mc2) mc3) dtb__380) (B_dData_dList.C_List__x58__x58_ (dtb__379, mc5))) mc6) mc7) else (if ((Elab_dDict.v_isRigidDictArg mc7) dtb__384) then (let nd_uscrut17 = (((((Elab_dDict.v_searchInstanceIn mc0) mc1) mc7) dtb__384) mc2) in (match nd_uscrut17 with
  | Base_dDiagnostic.C_Check_OkC (dtb__387) -> (match dtb__387 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__388; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__389 } -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl dtb__389)) (Elab_dTypes.v_ecSolsP dtb__389)) (Elab_dTypes.v_ctxDepth mc1)) dtb__383) B_dData_dList.C_List_Nil) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc1)) dtb__388)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__390) -> ((((((((v_resolveRigidGoalsGo mc0) mc1) mc2) mc3) dtb__380) mc5) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__383; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__388 }, mc6))) ((Elab_dTypes.v_ecPutSols dtb__389) (Core_dTerm.v_solsList dtb__390)))
  | Base_dDiagnostic.C_Check_ErrC (dtb__391) -> ((((((((v_resolveRigidGoalsGo mc0) mc1) mc2) mc3) dtb__380) (B_dData_dList.C_List__x58__x58_ (dtb__379, mc5))) mc6) dtb__389)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__392) -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_InstanceContextMissing ((Core_dEval.v_showValue dtb__384)))) (Core_dEval.v_showValue dtb__384))
  | _ -> failwith "DT: impossible branch"
)) else ((((((((v_resolveRigidGoalsGo mc0) mc1) mc2) mc3) dtb__380) (B_dData_dList.C_List__x58__x58_ (dtb__379, mc5))) mc6) mc7)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc6); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dTypes.v_ecPutPending mc7) (B_dData_dList.v_reverse mc5)) }))
  | _ -> failwith "DT: impossible branch"
))

# 1068 "Vuna/Compiler/Elab/Class.vuna"
let v_resolveRigidGoals = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (sp : Base_dLoc.t_Span) (minCid : int) (goals : Elab_dTypes.t_Constraint B_dData_dList.t_List) (acc : (int, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((((((v_resolveRigidGoalsGo globals) ctx) sp) minCid) goals) B_dData_dList.C_List_Nil) acc) ec))

# 1101 "Vuna/Compiler/Elab/Class.vuna"
let rec v_substMetaTermGo = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TIf (dtb__393, dtb__394, dtb__395) -> (Core_dTerm.C_Term_TIf (((((v_substMetaTermGo mc0) mc1) mc2) dtb__393), ((((v_substMetaTermGo mc0) mc1) mc2) dtb__394), ((((v_substMetaTermGo mc0) mc1) mc2) dtb__395)))
  | Core_dTerm.C_Term_TCase (dtb__396, dtb__397) -> (Core_dTerm.C_Term_TCase (((((v_substMetaTermGo mc0) mc1) mc2) dtb__396), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> ((((v_substMetaTermAlt mc0) mc1) mc2) alt))) dtb__397)))
  | Core_dTerm.C_Term_TRecord (dtb__398, dtb__399) -> (Core_dTerm.C_Term_TRecord (dtb__398, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetaTermGo mc0) mc1) mc2) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__399)))
  | Core_dTerm.C_Term_TMk (dtb__400, dtb__401) -> (Core_dTerm.C_Term_TMk (dtb__400, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetaTermGo mc0) mc1) mc2) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__401)))
  | Core_dTerm.C_Term_TCon (dtb__402, dtb__403) -> (Core_dTerm.C_Term_TCon (dtb__402, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetaTermGo mc0) mc1) mc2) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__403)))
  | Core_dTerm.C_Term_TApp (dtb__404, dtb__405, dtb__406, dtb__407) -> (Core_dTerm.C_Term_TApp (((((v_substMetaTermGo mc0) mc1) mc2) dtb__404), ((((v_substMetaTermGo mc0) mc1) mc2) dtb__405), dtb__406, dtb__407))
  | Core_dTerm.C_Term_TLam (dtb__408, dtb__409, dtb__410, dtb__411, dtb__412) -> (let slot2 = (let nd_uscrut9 = dtb__410 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__413) -> (match dtb__413 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__414; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__415; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__416 } -> (let bt2 = (match dtb__415 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__418) -> (B_dData_dMaybe.C_Maybe_Just (((((v_substMetaTermGo mc0) mc1) mc2) dtb__418)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__416 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__417) -> (B_dData_dMaybe.C_Maybe_Just (((((v_substMetaTermGo mc0) mc1) (mc2 + 1)) dtb__417)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__414; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__408, dtb__409, slot2, dtb__411, ((((v_substMetaTermGo mc0) mc1) (mc2 + 1)) dtb__412))))
  | Core_dTerm.C_Term_TPi (dtb__419, dtb__420, dtb__421, dtb__422, dtb__423) -> (Core_dTerm.C_Term_TPi (dtb__419, dtb__420, dtb__421, ((((v_substMetaTermGo mc0) mc1) mc2) dtb__422), ((((v_substMetaTermGo mc0) mc1) (mc2 + 1)) dtb__423)))
  | Core_dTerm.C_Term_TMeta (dtb__424) -> (if (dtb__424 = mc0) then (((Core_dTerm.v_shift 0) mc2) mc1) else mc3)
  | _ -> mc3
))
# 1139 "Vuna/Compiler/Elab/Class.vuna"
and v_substMetaTermAlt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) (mc2 : int) (mc3 : Core_dTerm.t_CaseAlt) -> (match mc3 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__425; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__426; Core_dTerm.f_CaseAlt_caseAltBody = dtb__427 } -> { Core_dTerm.f_CaseAlt_caseAltName = dtb__425; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__426; Core_dTerm.f_CaseAlt_caseAltBody = ((((v_substMetaTermGo mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__426))) dtb__427) }
  | _ -> failwith "DT: impossible branch"
))

# 1098 "Vuna/Compiler/Elab/Class.vuna"
let v_substMetaTerm = (fun (m : int) (rep : Core_dTerm.t_Term) (t : Core_dTerm.t_Term) -> ((((v_substMetaTermGo m) rep) 0) t))

# 1093 "Vuna/Compiler/Elab/Class.vuna"
let rec v_applyTermSubstsTo = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__428, dtb__429) -> (match dtb__428 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__430; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__431 } -> (((v_applyTermSubstsTo mc0) dtb__429) (((v_substMetaTerm dtb__430) dtb__431) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1143 "Vuna/Compiler/Elab/Class.vuna"
let v_clauseSpanOf = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__432, dtb__433) -> (Frontend_dAst.v_exprSpan (B_dData_dTuple_dOps.v_secondOf dtb__432))
  | B_dData_dList.C_List_Nil -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 1166 "Vuna/Compiler/Elab/Class.vuna"
let v_literalClassArg = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VFloat (dtb__434) -> true
  | Core_dTerm.C_Value_VBool (dtb__435) -> true
  | Core_dTerm.C_Value_VNat (dtb__436) -> true
  | Core_dTerm.C_Value_VInt (dtb__437) -> true
  | Core_dTerm.C_Value_VStr (dtb__438) -> true
  | _ -> false
))

# 1174 "Vuna/Compiler/Elab/Class.vuna"
let v_liftableDictDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> ((B_dData_dList.v_length ((B_dData_dList.v_filter v_literalClassArg) ((Elab_dDict.v_dictClassArgs ec) dom))) = 0))

# 1202 "Vuna/Compiler/Elab/Class.vuna"
let v_domainsEqual = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) 0) a) b) with
  | Base_dDiagnostic.C_Check_OkC (dtb__439) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__440) -> false
  | _ -> failwith "DT: impossible branch"
))

# 1194 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_addDictGoalGroup = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : t_DictGoalGroup B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__441, dtb__442) -> (match dtb__441 with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__443; f_DictGoalGroup_dictGoalGroupDom = dtb__444; f_DictGoalGroup_dictGoalGroupExtras = dtb__445 } -> (if (((v_domainsEqual mc0) dtb__444) mc2) then (B_dData_dList.C_List__x58__x58_ ({ f_DictGoalGroup_dictGoalGroupRep = dtb__443; f_DictGoalGroup_dictGoalGroupDom = dtb__444; f_DictGoalGroup_dictGoalGroupExtras = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__445)) }, dtb__442)) else (B_dData_dList.C_List__x58__x58_ ({ f_DictGoalGroup_dictGoalGroupRep = dtb__443; f_DictGoalGroup_dictGoalGroupDom = dtb__444; f_DictGoalGroup_dictGoalGroupExtras = dtb__445 }, ((((v_addDictGoalGroup mc0) mc1) mc2) dtb__442))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ f_DictGoalGroup_dictGoalGroupRep = mc1; f_DictGoalGroup_dictGoalGroupDom = mc2; f_DictGoalGroup_dictGoalGroupExtras = B_dData_dList.C_List_Nil }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1179 "Vuna/Compiler/Elab/Class.vuna"
let rec v_freeDictGoalsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc3 : t_DictGoalGroup B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__446, dtb__447) -> (match dtb__446 with
  | { Elab_dTypes.f_Constraint_conId = dtb__448; Elab_dTypes.f_Constraint_conKind = dtb__449; Elab_dTypes.f_Constraint_conMeta = dtb__450; Elab_dTypes.f_Constraint_conDom = dtb__451; Elab_dTypes.f_Constraint_conSpan = dtb__452; Elab_dTypes.f_Constraint_conDepth = dtb__453 } -> (if (if (if (dtb__448 >= mc0) then ((Elab_dDict.v_isRigidDictArg mc1) dtb__451) else false) then ((v_liftableDictDomain mc1) dtb__451) else false) then (match ((Core_dTerm.v_metaLookup dtb__450) (Elab_dTypes.v_ecSolTbl mc1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__454) -> ((((v_freeDictGoalsGo mc0) mc1) dtb__447) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_freeDictGoalsGo mc0) mc1) dtb__447) ((((v_addDictGoalGroup mc1) dtb__450) dtb__451) mc3))
  | _ -> failwith "DT: impossible branch"
) else ((((v_freeDictGoalsGo mc0) mc1) dtb__447) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 1161 "Vuna/Compiler/Elab/Class.vuna"
let v_freeDictGoals = (fun (minCid : int) (ec : Elab_dTypes.t_Ec) -> ((((v_freeDictGoalsGo minCid) ec) (Elab_dTypes.v_ecPendingList ec)) B_dData_dList.C_List_Nil))

# 1209 "Vuna/Compiler/Elab/Class.vuna"
let rec v_leadingImplicitCount = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__455, dtb__456, dtb__457, dtb__458, dtb__459) -> (if dtb__456 then (1 + (v_leadingImplicitCount dtb__459)) else 0)
  | _ -> 0
))

# 1216 "Vuna/Compiler/Elab/Class.vuna"
let v_solveLiftedMeta = (fun (ec : Elab_dTypes.t_Ec) (name : string) (level : int) (m : int) -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (level + 1)) m) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (name, level, B_dData_dList.C_List_Nil))))) with
  | Base_dDiagnostic.C_Check_OkC (dtb__460) -> ((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__460))
  | Base_dDiagnostic.C_Check_ErrC (dtb__461) -> ec
  | _ -> failwith "DT: impossible branch"
))

# 1223 "Vuna/Compiler/Elab/Class.vuna"
let rec v_solveLiftedMetas = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : int) (mc3 : int B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__462, dtb__463) -> ((((v_solveLiftedMetas ((((v_solveLiftedMeta mc0) mc1) mc2) dtb__462)) mc1) mc2) dtb__463)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1245 "Vuna/Compiler/Elab/Class.vuna"
let v_dictAnchor = (fun (ty : Core_dTerm.t_Term) -> ((Elab_dMeta.v_maxInt 1) (v_leadingImplicitCount ty)))

# 1254 "Vuna/Compiler/Elab/Class.vuna"
let rec v_planDictBindersGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : t_DictGoalGroup B_dData_dList.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__464, dtb__465) -> (match dtb__464 with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__466; f_DictGoalGroup_dictGoalGroupDom = dtb__467; f_DictGoalGroup_dictGoalGroupExtras = dtb__468 } -> (let level = (mc0 + ((mc4 - 1) - mc3)) in (let dName = (Frontend_dReserved.v_dictBinderName mc3) in (let dp = { f_DictPlan_dpName = dName; f_DictPlan_dpLevel = level; f_DictPlan_dpDom = ((((Core_dEval.v_substSolvedMetasAtTblWith (Elab_dMeta.v_argRigsOfEc mc1)) (Elab_dTypes.v_ecSolTbl mc1)) level) (((Core_dEval.v_quoteWith (Elab_dMeta.v_argRigsOfEc mc1)) level) dtb__467)); f_DictPlan_dpMetas = (B_dData_dList.C_List__x58__x58_ (dtb__466, dtb__468)) } in (let next = (((((v_planDictBindersGo mc0) ((((v_solveLiftedMetas mc1) dName) level) (B_dData_dList.C_List__x58__x58_ (dtb__466, dtb__468)))) dtb__465) (mc3 + 1)) mc4) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dp, (B_dData_dTuple_dOps.v_firstOf next))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf next) }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1251 "Vuna/Compiler/Elab/Class.vuna"
let v_planDictBinders = (fun (anchor : int) (ec : Elab_dTypes.t_Ec) (groups : t_DictGoalGroup B_dData_dList.t_List) -> (((((v_planDictBindersGo anchor) ec) groups) 0) (B_dData_dList.v_length groups)))

# 1275 "Vuna/Compiler/Elab/Class.vuna"
let v_dictPlanPi = (fun (mc0 : t_DictPlan) -> (match mc0 with
  | { f_DictPlan_dpName = dtb__469; f_DictPlan_dpLevel = dtb__470; f_DictPlan_dpDom = dtb__471; f_DictPlan_dpMetas = dtb__472 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__469; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__471 }
  | _ -> failwith "DT: impossible branch"
))

# 1278 "Vuna/Compiler/Elab/Class.vuna"
let v_dictPlanName = (fun (mc0 : t_DictPlan) -> (match mc0 with
  | { f_DictPlan_dpName = dtb__473; f_DictPlan_dpLevel = dtb__474; f_DictPlan_dpDom = dtb__475; f_DictPlan_dpMetas = dtb__476 } -> dtb__473
  | _ -> failwith "DT: impossible branch"
))

# 1295 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_wrapDictPisGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__477, dtb__478) -> (match dtb__477 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__479; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__480 } -> (Core_dTerm.C_Term_TPi (dtb__479, true, Core_dTerm.C_Rig_RigOmega, dtb__480, ((v_wrapDictPisGo dtb__478) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1292 "Vuna/Compiler/Elab/Class.vuna"
let v_wrapDictPis = (fun (dicts : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((v_wrapDictPisGo dicts) (((Core_dTerm.v_shift 0) (B_dData_dList.v_length dicts)) t)))

# 1281 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_insertPisAfter = (fun (n : int) (dicts : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (n <= 0) then ((v_wrapDictPis dicts) t) else (match t with
  | Core_dTerm.C_Term_TPi (dtb__481, dtb__482, dtb__483, dtb__484, dtb__485) -> (Core_dTerm.C_Term_TPi (dtb__481, dtb__482, dtb__483, dtb__484, (((v_insertPisAfter (n - 1)) dicts) dtb__485)))
  | _ -> ((v_wrapDictPis dicts) t)
)))

# 1272 "Vuna/Compiler/Elab/Class.vuna"
let v_insertDictPis = (fun (anchor : int) (plans : t_DictPlan B_dData_dList.t_List) (ty : Core_dTerm.t_Term) -> (((v_insertPisAfter anchor) ((B_dData_dList.v_map v_dictPlanPi) plans)) ty))

# 1315 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_wrapDictLamsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__486, dtb__487) -> (Core_dTerm.C_Term_TLam (dtb__486, Core_dTerm.C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, ((v_wrapDictLamsGo dtb__487) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1312 "Vuna/Compiler/Elab/Class.vuna"
let v_wrapDictLams = (fun (names : string B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((v_wrapDictLamsGo names) (((Core_dTerm.v_shift 0) (B_dData_dList.v_length names)) t)))

# 1303 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_insertLamsAfter = (fun (n : int) (names : string B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (n <= 0) then ((v_wrapDictLams names) t) else (match t with
  | Core_dTerm.C_Term_TLam (dtb__488, dtb__489, dtb__490, dtb__491, dtb__492) -> (Core_dTerm.C_Term_TLam (dtb__488, dtb__489, dtb__490, dtb__491, (((v_insertLamsAfter (n - 1)) names) dtb__492)))
  | _ -> ((v_wrapDictLams names) t)
)))

# 1300 "Vuna/Compiler/Elab/Class.vuna"
let v_insertDictLams = (fun (anchor : int) (plans : t_DictPlan B_dData_dList.t_List) (body : Core_dTerm.t_Term) -> (((v_insertLamsAfter anchor) ((B_dData_dList.v_map v_dictPlanName) plans)) body))

# 1325 "Vuna/Compiler/Elab/Class.vuna"
let rec v_substMetaVarList = (fun (mc0 : string) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : Core_dTerm.t_Term) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__493, dtb__494) -> ((((v_substMetaVarList mc0) mc1) dtb__494) ((((Core_dTerm.v_substMetaVar dtb__493) mc0) mc1) mc3))
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 1320 "Vuna/Compiler/Elab/Class.vuna"
let rec v_substPlannedMetas = (fun (mc0 : t_DictPlan B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__495, dtb__496) -> (match dtb__495 with
  | { f_DictPlan_dpName = dtb__497; f_DictPlan_dpLevel = dtb__498; f_DictPlan_dpDom = dtb__499; f_DictPlan_dpMetas = dtb__500 } -> ((v_substPlannedMetas dtb__496) ((((v_substMetaVarList dtb__497) (dtb__498 + 1)) dtb__500) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1366 "Vuna/Compiler/Elab/Class.vuna"
let v_injectBudgetFor = (fun (t : Core_dTerm.t_Term) -> (64 + (4 * (Core_dTerm.v_termSize t))))

# 1369 "Vuna/Compiler/Elab/Class.vuna"
let v_altBudgetFor = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__501; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__502; Core_dTerm.f_CaseAlt_caseAltBody = dtb__503 } -> ((v_injectBudgetFor dtb__503) + (B_dData_dList.v_length dtb__502))
  | _ -> failwith "DT: impossible branch"
))

# 1433 "Vuna/Compiler/Elab/Class.vuna"
let rec v_spineSize = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__504, dtb__505) -> ((Core_dTerm.v_termSize (B_dData_dTuple_dOps.v_firstOf dtb__504)) + (v_spineSize dtb__505))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1446 "Vuna/Compiler/Elab/Class.vuna"
let v_insertArgAt = (fun (n : int) x xs -> ((B_dData_dList.v_append ((B_dData_dList.v_append ((B_dData_dList.v_take n) xs)) (B_dData_dList.C_List__x58__x58_ (x, B_dData_dList.C_List_Nil)))) ((B_dData_dList.v_drop n) xs)))

# 1372 "Vuna/Compiler/Elab/Class.vuna"
let rec v_injectDictGoFuel = (fun (fuel : int) (defName : string) (dName : string) (appPos : int) (depth : int) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then t else (match t with
  | Core_dTerm.C_Term_TLam (dtb__506, dtb__507, dtb__508, dtb__509, dtb__510) -> (let slot2 = (let nd_uscrut11 = dtb__508 in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__511) -> (match dtb__511 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__512; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__513; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__514 } -> (let bt2 = (match dtb__513 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__516) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__516)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__514 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__515) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) (depth + 1)) dtb__515)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__512; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__506, dtb__507, slot2, dtb__509, ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) (depth + 1)) dtb__510))))
  | Core_dTerm.C_Term_TPi (dtb__517, dtb__518, dtb__519, dtb__520, dtb__521) -> (Core_dTerm.C_Term_TPi (dtb__517, dtb__518, dtb__519, ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__520), ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) (depth + 1)) dtb__521)))
  | Core_dTerm.C_Term_TApp (dtb__522, dtb__523, dtb__524, dtb__525) -> (let nd_uscrut10 = (Elab_dTypes.v_flattenTaggedApp t) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TApp (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__522), ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__523), dtb__524, dtb__525))
  | B_dData_dMaybe.C_Maybe_Just (dtb__526) -> (match dtb__526 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__527; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__528 } -> (((((((v_rewriteTaggedSpineFuel (fuel - 1)) defName) dName) appPos) depth) dtb__527) dtb__528)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TCon (dtb__529, dtb__530) -> (Core_dTerm.C_Term_TCon (dtb__529, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__530)))
  | Core_dTerm.C_Term_TMk (dtb__531, dtb__532) -> (Core_dTerm.C_Term_TMk (dtb__531, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__532)))
  | Core_dTerm.C_Term_TRecord (dtb__533, dtb__534) -> (Core_dTerm.C_Term_TRecord (dtb__533, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__534)))
  | Core_dTerm.C_Term_TCase (dtb__535, dtb__536) -> (Core_dTerm.C_Term_TCase (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__535), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> ((((((v_injectAltGoFuel (fuel - 1)) defName) dName) appPos) depth) alt))) dtb__536)))
  | Core_dTerm.C_Term_TIf (dtb__537, dtb__538, dtb__539) -> (Core_dTerm.C_Term_TIf (((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__537), ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__538), ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) dtb__539)))
  | Core_dTerm.C_Term_TVar (dtb__540, dtb__541, dtb__542) -> t
  | Core_dTerm.C_Term_TMeta (dtb__543) -> t
  | Core_dTerm.C_Term_TGlobal (dtb__544) -> t
  | Core_dTerm.C_Term_TType (dtb__545) -> t
  | Core_dTerm.C_Term_TProj (dtb__546, dtb__547, dtb__548, dtb__549, dtb__550) -> t
  | Core_dTerm.C_Term_TRecUpd (dtb__551, dtb__552, dtb__553, dtb__554, dtb__555) -> t
  | Core_dTerm.C_Term_TInt (dtb__556) -> t
  | Core_dTerm.C_Term_TNat (dtb__557) -> t
  | Core_dTerm.C_Term_TStr (dtb__558) -> t
  | Core_dTerm.C_Term_TBool (dtb__559) -> t
  | Core_dTerm.C_Term_TFloat (dtb__560) -> t
  | _ -> failwith "DT: impossible branch"
)))
# 1421 "Vuna/Compiler/Elab/Class.vuna"
and v_injectAltGoFuel = (fun (fuel : int) (defName : string) (dName : string) (appPos : int) (depth : int) (alt : Core_dTerm.t_CaseAlt) -> (if (fuel <= 0) then alt else (match alt with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__561; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__562; Core_dTerm.f_CaseAlt_caseAltBody = dtb__563 } -> { Core_dTerm.f_CaseAlt_caseAltName = dtb__561; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__562; Core_dTerm.f_CaseAlt_caseAltBody = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) (depth + (B_dData_dList.v_length dtb__562))) dtb__563) }
  | _ -> failwith "DT: impossible branch"
)))
# 1437 "Vuna/Compiler/Elab/Class.vuna"
and v_rewriteTaggedSpineFuel = (fun (fuel : int) (defName : string) (dName : string) (appPos : int) (depth : int) (g : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then (Core_dTerm.C_Term_TGlobal (g)) else (let args2 = ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_injectDictGoFuel (fuel - 1)) defName) dName) appPos) depth) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) args) in (if (if (if (g = defName) then ((B_dData_dList.v_length args2) > appPos) else false) then (depth > appPos) else false) then ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (g))) (((v_insertArgAt appPos) { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (dName, ((depth - appPos) - 1), { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }) args2)) else ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (g))) args2)))))

# 1360 "Vuna/Compiler/Elab/Class.vuna"
let v_injectDictGo = (fun (defName : string) (dName : string) (appPos : int) (depth : int) (t : Core_dTerm.t_Term) -> ((((((v_injectDictGoFuel (v_injectBudgetFor t)) defName) dName) appPos) depth) t))

# 1357 "Vuna/Compiler/Elab/Class.vuna"
let v_insertDictCalls = (fun (defName : string) (dName : string) (appPos : int) (t : Core_dTerm.t_Term) -> (((((v_injectDictGo defName) dName) appPos) 0) t))

# 1331 "Vuna/Compiler/Elab/Class.vuna"
let rec v_insertPlannedCalls = (fun (mc0 : string) (mc1 : t_DictPlan B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__564, dtb__565) -> (match dtb__564 with
  | { f_DictPlan_dpName = dtb__566; f_DictPlan_dpLevel = dtb__567; f_DictPlan_dpDom = dtb__568; f_DictPlan_dpMetas = dtb__569 } -> (((v_insertPlannedCalls mc0) dtb__565) ((((v_insertDictCalls mc0) dtb__566) dtb__567) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1337 "Vuna/Compiler/Elab/Class.vuna"
let v_liftFreeDictGoals = (fun (defName : string) (minCid : int) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Term) (body : Core_dTerm.t_Term) -> (match (Elab_dTypes.v_ecPendingList ec) with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple3_t3_u0 = ty; B_dData_dTuple.f_Tuple3_t3_u1 = body; B_dData_dTuple.f_Tuple3_t3_u2 = ec }
  | _ -> (let anchor = (v_dictAnchor ty) in (let planned = (((v_planDictBinders anchor) ec) ((v_freeDictGoals minCid) ec)) in (let plans = (B_dData_dTuple_dOps.v_firstOf planned) in (let outerFirst = (B_dData_dList.v_reverse plans) in (let ty2 = (((v_insertDictPis anchor) outerFirst) ty) in (let body1 = (((v_insertDictLams anchor) outerFirst) body) in (let body2 = ((v_substPlannedMetas plans) body1) in (let body3 = (((v_insertPlannedCalls defName) outerFirst) body2) in { B_dData_dTuple.f_Tuple3_t3_u0 = ty2; B_dData_dTuple.f_Tuple3_t3_u1 = body3; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf planned) }))))))))
))

# 1417 "Vuna/Compiler/Elab/Class.vuna"
let v_injectAltGo = (fun (defName : string) (dName : string) (appPos : int) (depth : int) (alt : Core_dTerm.t_CaseAlt) -> ((((((v_injectAltGoFuel (v_altBudgetFor alt)) defName) dName) appPos) depth) alt))

# 1429 "Vuna/Compiler/Elab/Class.vuna"
let v_rewriteTaggedSpine = (fun (defName : string) (dName : string) (appPos : int) (depth : int) (g : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((((v_rewriteTaggedSpineFuel (64 + (4 * (v_spineSize args)))) defName) dName) appPos) depth) g) args))

# 1450 "Vuna/Compiler/Elab/Class.vuna"
let[@tail_mod_cons] rec v_replaceGlobalType = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__570, dtb__571) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__570) = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__571)) else (B_dData_dList.C_List__x58__x58_ (dtb__570, (((v_replaceGlobalType mc0) mc1) dtb__571))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1456 "Vuna/Compiler/Elab/Class.vuna"
let rec v_foldlAddInst = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__572, dtb__573) -> ((v_foldlAddInst ((Elab_dTypes.v_ecAddInst mc0) dtb__572)) dtb__573)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1542 "Vuna/Compiler/Elab/Class.vuna"
let v_defBodyOf = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((Core_dTerm.v_defLookup name) defs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__574) -> (Base_dDiagnostic.C_Check_OkC (dtb__574))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal ("instance body missing for " ^ name))
  | _ -> failwith "DT: impossible branch"
))

# 1552 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabClassesGo = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ec) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc6 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__575, dtb__576) -> ((Base_dCommon.v_bind (((v_elabClass mc1) mc2) dtb__575)) (fun (p : (Elab_dTypes.t_DtData, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_DtClass, (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple5) -> (match p with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__577; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__578; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__579; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__580; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__581 } -> (((((((v_elabClassesGo dtb__576) ((B_dData_dList.v_append mc1) dtb__578)) dtb__581) (B_dData_dList.C_List__x58__x58_ (dtb__577, mc3))) ((B_dData_dList.v_append dtb__578) mc4)) (B_dData_dList.C_List__x58__x58_ (dtb__579, mc5))) ((B_dData_dList.v_append dtb__580) mc6))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple5_t5_u0 = (B_dData_dList.v_reverse mc3); B_dData_dTuple.f_Tuple5_t5_u1 = (B_dData_dList.v_reverse mc4); B_dData_dTuple.f_Tuple5_t5_u2 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple5_t5_u3 = (B_dData_dList.v_reverse mc6); B_dData_dTuple.f_Tuple5_t5_u4 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 1549 "Vuna/Compiler/Elab/Class.vuna"
let v_elabClasses = (fun (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (((((((v_elabClassesGo decls) globals) ec) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 1593 "Vuna/Compiler/Elab/Class.vuna"
let rec v_spanOfName = (fun (mc0 : string) (mc1 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__582, dtb__583) -> (match dtb__582 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__584; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__585 } -> (if (dtb__584 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__585)) else ((v_spanOfName mc0) dtb__583))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1597 "Vuna/Compiler/Elab/Class.vuna"
let v_defTypeOfTbl = (fun (tbl : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__586) -> (Base_dDiagnostic.C_Check_OkC (dtb__586))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal ("generated definition has no type: " ^ name))
  | _ -> failwith "DT: impossible branch"
))

# 1535 "Vuna/Compiler/Elab/Class.vuna"
let rec v_instanceDefsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (mc2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__587, dtb__588) -> ((Base_dCommon.v_bind ((v_defTypeOfTbl mc2) (B_dData_dTuple_dOps.v_firstOf dtb__587))) (fun (ty : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind ((v_defBodyOf mc3) (B_dData_dTuple_dOps.v_firstOf dtb__587))) (fun (body : Core_dTerm.t_Term) -> ((((((v_instanceDefsGo mc0) mc1) mc2) mc3) dtb__588) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtDef ((B_dData_dTuple_dOps.v_firstOf dtb__587), ty, ((Elab_dDict.v_substDictTerm mc0) body), mc1)), mc5)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc5)))
  | _ -> failwith "DT: impossible branch"
))

# 1531 "Vuna/Compiler/Elab/Class.vuna"
let v_instanceDefsOf = (fun (_uecBefore : Elab_dTypes.t_Ec) (ecAfter : Elab_dTypes.t_Ec) (srcSpan : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (gs : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((v_instanceDefsGo ecAfter) srcSpan) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) gs)) (Elab_dTypes.v_ecDefTbl ecAfter)) gs) B_dData_dList.C_List_Nil))

# 1583 "Vuna/Compiler/Elab/Class.vuna"
let rec v_extraDefsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__589, dtb__590) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dTuple_dOps.v_firstOf dtb__589)) mc1) then (((((v_extraDefsGo mc0) mc1) mc2) dtb__590) mc4) else ((Base_dCommon.v_bind ((v_defTypeOfTbl mc0) (B_dData_dTuple_dOps.v_firstOf dtb__589))) (fun (ty : Core_dTerm.t_Term) -> (((((v_extraDefsGo mc0) mc1) mc2) dtb__590) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtDef ((B_dData_dTuple_dOps.v_firstOf dtb__589), ty, (B_dData_dTuple_dOps.v_secondOf dtb__589), ((v_spanOfName (B_dData_dTuple_dOps.v_firstOf dtb__589)) mc2))), mc4))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc4)))
  | _ -> failwith "DT: impossible branch"
))

# 1579 "Vuna/Compiler/Elab/Class.vuna"
let v_extraDefsOf = (fun (_uglobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (srcSpans : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sourceDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (((((v_extraDefsGo (Elab_dTypes.v_ecGlobalsTbl ec)) (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) sourceDefs))) srcSpans) (Elab_dTypes.v_ecDefs ec)) B_dData_dList.C_List_Nil))

# 1614 "Vuna/Compiler/Elab/Class.vuna"
let rec v_bindDictBinderFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (rig : Core_dTerm.t_Rig) (name : string) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let lvl = (Elab_dTypes.v_ctxDepth ctx) in (let v = ((Elab_dMeta.v_freshVarValue name) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) dom) ctx) in (let expected2 = ((Core_dEval.v_applyClosure clo) v) in ((Base_dCommon.v_bind ((((((((v_checkBindersFuel (fuel - 1)) globals) ctx2) ec) pats) body) expected2) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__591; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__592 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, dtb__591)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__592 }))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 1631 "Vuna/Compiler/Elab/Class.vuna"
and v_bindIndexBinderFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (rig : Core_dTerm.t_Rig) (name : string) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let lvl = (Elab_dTypes.v_ctxDepth ctx) in (let v = ((Elab_dMeta.v_freshVarValue name) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) dom) ctx) in (let expected2 = ((Core_dEval.v_applyClosure clo) v) in ((Base_dCommon.v_bind ((((((((v_checkBindersFuel (fuel - 1)) globals) ctx2) ec) pats) body) expected2) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__593; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__594 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, dtb__593)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__594 }))
  | _ -> failwith "DT: impossible branch"
)))))))))
# 1651 "Vuna/Compiler/Elab/Class.vuna"
and v_checkBodyAtEndFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VPi (dtb__595, dtb__596, dtb__597, dtb__598, dtb__599) -> (if dtb__596 then (if ((Elab_dDict.v_isDictDomain ec) dtb__598) then (((((((((((v_bindDictBinderFuel (fuel - 1)) globals) ctx) ec) dtb__597) dtb__595) dtb__598) dtb__599) B_dData_dList.C_List_Nil) body) sp) else (if (((Elab_dMeta.v_isImplicitDomain ctx) ec) dtb__598) then (((((((((((v_bindIndexBinderFuel (fuel - 1)) globals) ctx) ec) dtb__597) dtb__595) dtb__598) dtb__599) B_dData_dList.C_List_Nil) body) sp) else ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind))) else ((Base_dCommon.v_bind (((((Elab_dTerm.v_checkE globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind ((((Elab_dDict.v_resolveRowGoalsCtx globals) ctx) (B_dData_dTuple_dOps.v_secondOf p)) sp)) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 })))))))
  | _ -> ((Base_dCommon.v_bind (((((Elab_dTerm.v_checkE globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind ((((Elab_dDict.v_resolveRowGoalsCtx globals) ctx) (B_dData_dTuple_dOps.v_secondOf p)) sp)) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))))
)))
# 1660 "Vuna/Compiler/Elab/Class.vuna"
and v_checkBindersFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dLoc.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__600, dtb__601) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let forced = ((Elab_dTypes.v_forceVal mc3) mc6) in (match forced with
  | Core_dTerm.C_Value_VPi (dtb__602, dtb__603, dtb__604, dtb__605, dtb__606) -> (if dtb__603 then (if ((Elab_dDict.v_isDictDomain mc3) dtb__605) then (((((((((((v_bindDictBinderFuel (mc0 - 1)) mc1) mc2) mc3) dtb__604) dtb__602) dtb__605) dtb__606) (B_dData_dList.C_List__x58__x58_ (dtb__600, dtb__601))) mc5) mc7) else (if (((Elab_dMeta.v_isImplicitDomain mc2) mc3) dtb__605) then (((((((((((v_bindIndexBinderFuel (mc0 - 1)) mc1) mc2) mc3) dtb__604) dtb__602) dtb__605) dtb__606) (B_dData_dList.C_List__x58__x58_ (dtb__600, dtb__601))) mc5) mc7) else ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind))) else (match dtb__600 with
  | Frontend_dAst.C_Pat_PVar (dtb__607, dtb__608) -> ((((((((((((v_bindOnePatternFuel (mc0 - 1)) mc1) mc2) mc3) dtb__604) dtb__607) dtb__601) mc5) dtb__605) dtb__606) ((Base_dLoc.v_spanAtName dtb__607) (Frontend_dAst.v_nodeRefSpan dtb__608))) mc7)
  | Frontend_dAst.C_Pat_PWild (dtb__609) -> ((((((((((((v_bindOnePatternFuel (mc0 - 1)) mc1) mc2) mc3) dtb__604) "_") dtb__601) mc5) dtb__605) dtb__606) (Frontend_dAst.v_nodeRefSpan dtb__609)) mc7)
  | Frontend_dAst.C_Pat_PAs (dtb__610, dtb__611, dtb__612) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__600)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | Frontend_dAst.C_Pat_PCon (dtb__613, dtb__614, dtb__615) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__600)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | Frontend_dAst.C_Pat_PInt (dtb__616, dtb__617) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__600)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | Frontend_dAst.C_Pat_PStr (dtb__618, dtb__619) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__600)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | Frontend_dAst.C_Pat_PRecord (dtb__620, dtb__621, dtb__622) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__600)) Base_dErrorCatalog_dElab.C_TcError_DefParamsMustBeVars)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_DefMoreParams)
)))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let forced = ((Elab_dTypes.v_forceVal mc3) mc6) in (match forced with
  | Core_dTerm.C_Value_VPi (dtb__623, dtb__624, dtb__625, dtb__626, dtb__627) -> (if dtb__624 then (if ((Elab_dDict.v_isDictDomain mc3) dtb__626) then (((((((((((v_bindDictBinderFuel (mc0 - 1)) mc1) mc2) mc3) dtb__625) dtb__623) dtb__626) dtb__627) B_dData_dList.C_List_Nil) mc5) mc7) else (if (((Elab_dMeta.v_isImplicitDomain mc2) mc3) dtb__626) then (((((((((((v_bindIndexBinderFuel (mc0 - 1)) mc1) mc2) mc3) dtb__625) dtb__623) dtb__626) dtb__627) B_dData_dList.C_List_Nil) mc5) mc7) else ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind))) else ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.body") (fun (_u : int) -> (((((((v_checkBodyAtEndFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) mc7)))) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.goals") (fun (_u : int) -> ((((Elab_dDict.v_resolveRowGoalsCtx mc1) mc2) (B_dData_dTuple_dOps.v_secondOf p)) mc7)))) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 })))))))
  | _ -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.body") (fun (_u : int) -> (((((Elab_dTerm.v_checkE mc1) mc2) mc3) mc5) mc6)))) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.goals") (fun (_u : int) -> ((((Elab_dDict.v_resolveRowGoalsCtx mc1) mc2) (B_dData_dTuple_dOps.v_secondOf p)) mc7)))) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))))
)))
  | _ -> failwith "DT: impossible branch"
))
# 1691 "Vuna/Compiler/Elab/Class.vuna"
and v_bindOnePatternFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (rig : Core_dTerm.t_Rig) (pname : string) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (binderSp : Base_dLoc.t_Span) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "binder check") else (let lvl = (Elab_dTypes.v_ctxDepth ctx) in (let v = ((Elab_dMeta.v_freshVarValue pname) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue pname) dom) ctx) in (let ecA = ((((Elab_dTypes.v_ctxRecordBinder pname) binderSp) ctx2) ec) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain ec) sp) pname) rig) dom)) (fun (erasure : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind ((((((((v_checkBindersFuel (fuel - 1)) globals) ctx2) ecA) pats) body) ((Core_dEval.v_applyClosure clo) v)) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__628; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__629 } -> (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__629) ctx) erasure) dom) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__628) else dtb__628) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (pname, erasure, B_dData_dMaybe.C_Maybe_Nothing, binderSp, inner2)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__629 })))
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 1773 "Vuna/Compiler/Elab/Class.vuna"
let v_checkBinders = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Pat B_dData_dList.t_List) (a5 : Frontend_dAst.t_Expr) (a6 : Core_dTerm.t_Value) (a7 : Base_dLoc.t_Span) -> ((((((((v_checkBindersFuel 512) a1) a2) a3) a4) a5) a6) a7))

# 1606 "Vuna/Compiler/Elab/Class.vuna"
let v_checkDefIn = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx0 : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (((((((v_checkBinders globals) ctx0) ec) pats) body) expected) sp))

# 1610 "Vuna/Compiler/Elab/Class.vuna"
let v_checkDef = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (((((((v_checkDefIn globals) Elab_dTypes.v_emptyCtx) ec) pats) body) expected) sp))

# 1734 "Vuna/Compiler/Elab/Class.vuna"
let v_elabFunDefMulti = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx0 : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Class") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Class") "MULTI") else 0) in ((Base_dCommon.v_bind ((((Elab_dTerm_dImpl.v_recordClauses ctx0) expected) clauses) ec)) (fun (ec0 : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.pats") (fun (_u : int) -> ((((Elab_dTerm.v_resolveOverFunPats ec0) ctx0) expected) clauses)))) (fun (r : ((Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__630; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__631 } -> (let table = (Elab_dMeta.v_ctorFamilyTable dtb__631) in (let reachCheck = (if ((Elab_dMatch.v_needsReachOracle table) dtb__630) then ((Base_dCompilerObs.v_obsCheck "vuna.elab.pats") (fun (_u : int) -> (((Elab_dCase.v_firstColumnCover dtb__631) ctx0) expected))) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))) in ((Base_dCommon.v_bind reachCheck) (fun (reach : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.pats") (fun (_u : int) -> (if (if (((Elab_dCase.v_firstColumnIsNat dtb__631) ctx0) expected) then (Elab_dMatch.v_allPIntFirstCol dtb__630) else false) then (let missing = (if (Elab_dMatch.v_firstPIntHasZero dtb__630) then (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natSuccCtor) else (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natZeroCtor)) in (((Base_dErrorCatalog_dElab.v_tcErr1 (Elab_dMatch.v_firstPatSpan dtb__630)) (Base_dErrorCatalog_dElab.C_TcError_NotExhaustive (missing))) missing)) else (((Elab_dMatch.v_multiToExprWith reach) table) dtb__630))))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Class") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Class") "CHECKDEF") else 0) in (let checked = ((Base_dCompilerObs.v_obsCheck "vuna.elab.term") (fun (_u : int) -> (((((((v_checkDefIn globals) ctx0) dtb__631) B_dData_dList.C_List_Nil) bodyExpr) expected) sp))) in ((Base_dCompilerObs.v_obsCheck "vuna.elab.coverage") (fun (_u : int) -> ((((Elab_dCoverage.v_improveExhaustive table) (fun (_u : int) -> (Elab_dMatch.v_matrixOf dtb__630))) (Elab_dMatch.v_firstPatSpan dtb__630)) checked)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1720 "Vuna/Compiler/Elab/Class.vuna"
let v_elabFunDefIn = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Core_dTerm.t_Value) (mc5 : Base_dLoc.t_Span) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__632, dtb__633) -> (match dtb__632 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__634; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__635 } -> (match dtb__633 with
  | B_dData_dList.C_List_Nil -> (if (Elab_dMatch.v_allVarPats dtb__634) then ((Base_dCompilerObs.v_obsCheck "vuna.elab.term") (fun (_u : int) -> (((((((v_checkDefIn mc0) mc1) mc2) dtb__634) dtb__635) mc4) mc5))) else ((((((v_elabFunDefMulti mc0) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__634; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__635 }, B_dData_dList.C_List_Nil))) mc4) mc5))
  | _ -> ((((((v_elabFunDefMulti mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc5) Base_dErrorCatalog_dElab.C_TcError_FunctionNoClauses)
  | _ -> failwith "DT: impossible branch"
))

# 1008 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceMethodIn = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (mty : Core_dTerm.t_Term) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((v_elabFunDefIn globals) ctx) ec) clauses) ((Elab_dTypes.v_evalCtx ctx) mty)) (v_clauseSpanOf clauses)))

# 969 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabInstanceMethodsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Elab_dTypes.t_Ec) (mc4 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Core_dTerm.t_Term B_dData_dList.t_List) (mc6 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc7 : Core_dTerm.t_Term B_dData_dList.t_List) (mc8 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc9 : Base_dLoc.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__636, dtb__637) -> (match dtb__636 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__638; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__639 } -> ((Base_dCommon.v_bind ((v_substInstParams mc5) dtb__639)) (fun (instTy0 : Core_dTerm.t_Term) -> (let clauses = ((v_methodClausesNamed dtb__638) mc6) in (let instTy = (((Core_dTerm.v_shift 0) mc2) instTy0) in (match clauses with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 mc9) Base_dErrorCatalog_dElab.C_TcError_InstanceMissingMethod))
  | _ -> ((Base_dCommon.v_bind (((((v_elabInstanceMethodIn mc0) mc1) mc3) instTy) clauses)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__640; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__641 } -> ((((((((((v_elabInstanceMethodsGo mc0) mc1) mc2) dtb__641) dtb__637) mc5) mc6) (B_dData_dList.C_List__x58__x58_ (dtb__640, mc7))) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__640; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, mc8))) mc9)
  | _ -> failwith "DT: impossible branch"
)))
)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse mc7); B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dList.v_reverse mc8); B_dData_dTuple.f_Tuple3_t3_u2 = mc3 }))
  | _ -> failwith "DT: impossible branch"
))

# 888 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceMethodsCtx = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (cls : Elab_dTypes.t_DtClass) (ctx : Elab_dTypes.t_Ctx) (nCtx : int) (headArgs : Core_dTerm.t_Term B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> ((((((((((v_elabInstanceMethodsGo globals) ctx) nCtx) ec) (v_zipClassFields cls)) headArgs) methods) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) sp))

# 1012 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceMethod = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (mty : Core_dTerm.t_Term) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_elabInstanceMethodIn globals) Elab_dTypes.v_emptyCtx) ec) mty) clauses))

# 1770 "Vuna/Compiler/Elab/Class.vuna"
let v_elabFunDef = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> ((((((v_elabFunDefIn globals) Elab_dTypes.v_emptyCtx) ec) clauses) expected) sp))

# 1776 "Vuna/Compiler/Elab/Class.vuna"
let v_bindIndexBinder = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Rig) (a5 : string) (a6 : Core_dTerm.t_Value) (a7 : Core_dTerm.t_Closure) (a8 : Frontend_dAst.t_Pat B_dData_dList.t_List) (a9 : Frontend_dAst.t_Expr) (a10 : Base_dLoc.t_Span) -> (((((((((((v_bindIndexBinderFuel 512) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10))

# 1780 "Vuna/Compiler/Elab/Class.vuna"
let v_bindOnePattern = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Rig) (a5 : string) (a6 : Frontend_dAst.t_Pat B_dData_dList.t_List) (a7 : Frontend_dAst.t_Expr) (a8 : Core_dTerm.t_Value) (a9 : Core_dTerm.t_Closure) (a10 : Base_dLoc.t_Span) (a11 : Base_dLoc.t_Span) -> ((((((((((((v_bindOnePatternFuel 512) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10) a11))

# 449 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigClass = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__642; f_InstSigInfo_instSigTele = dtb__643; f_InstSigInfo_instSigCtx = dtb__644; f_InstSigInfo_instSigArgs = dtb__645; f_InstSigInfo_instSigHead = dtb__646 } -> dtb__642
  | _ -> failwith "DT: impossible branch"
))

# 450 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigTele = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__647; f_InstSigInfo_instSigTele = dtb__648; f_InstSigInfo_instSigCtx = dtb__649; f_InstSigInfo_instSigArgs = dtb__650; f_InstSigInfo_instSigHead = dtb__651 } -> dtb__648
  | _ -> failwith "DT: impossible branch"
))

# 451 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigCtx = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__652; f_InstSigInfo_instSigTele = dtb__653; f_InstSigInfo_instSigCtx = dtb__654; f_InstSigInfo_instSigArgs = dtb__655; f_InstSigInfo_instSigHead = dtb__656 } -> dtb__654
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vuna/Compiler/Elab/Class.vuna"
let v_instBodyCtx = (fun (info : t_InstSigInfo) -> (((v_instBodyCtxGo (v_instanceTeleCtx (v_instSigTele info))) (v_instSigCtx info)) 0))

# 736 "Vuna/Compiler/Elab/Class.vuna"
let v_instValueOf = (fun (info : t_InstSigInfo) (ctor : string) (fields : Core_dTerm.t_Term B_dData_dList.t_List) -> ((v_instTeleLam (((v_instCtxLam (Core_dTerm.C_Term_TCon (ctor, ((B_dData_dList.v_map (fun (t : Core_dTerm.t_Term) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic t); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega })) fields)))) (B_dData_dList.v_length (v_instSigCtx info))) 0)) (v_instSigTele info)))

# 452 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigArgs = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__657; f_InstSigInfo_instSigTele = dtb__658; f_InstSigInfo_instSigCtx = dtb__659; f_InstSigInfo_instSigArgs = dtb__660; f_InstSigInfo_instSigHead = dtb__661 } -> dtb__660
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Elab/Class.vuna"
let v_instSigHead = (fun (p : t_InstSigInfo) -> (match p with
  | { f_InstSigInfo_instSigClass = dtb__662; f_InstSigInfo_instSigTele = dtb__663; f_InstSigInfo_instSigCtx = dtb__664; f_InstSigInfo_instSigArgs = dtb__665; f_InstSigInfo_instSigHead = dtb__666 } -> dtb__666
  | _ -> failwith "DT: impossible branch"
))

# 757 "Vuna/Compiler/Elab/Class.vuna"
let v_instTypeOf = (fun (info : t_InstSigInfo) -> (let nCtx = (B_dData_dList.v_length (v_instSigCtx info)) in (let body0 = (((Core_dTerm.v_shift 0) nCtx) (v_instSigHead info)) in (let body1 = (((v_instTypeCtx body0) (B_dData_dList.v_reverse (v_instSigCtx info))) (nCtx - 1)) in ((v_instTypeTele body1) (v_instSigTele info))))))

# 358 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceWithClassGo = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (cls : Elab_dTypes.t_DtClass) (info : t_InstSigInfo) (ec0 : Elab_dTypes.t_Ec) (headExpr : Frontend_dAst.t_Expr) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) (msp : Base_dLoc.t_Span) -> (match ((v_firstUnknownInstanceMethod cls) methods) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__667) -> (((Base_dErrorCatalog_dElab.v_tcErr1 msp) (Base_dErrorCatalog_dElab.C_TcError_InstanceUnknownMethod (dtb__667))) dtb__667)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_firstMissingInstanceMethod cls) methods) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__668) -> (match (((v_classMethodSpanOf cls) dtb__668) allDecls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__669) -> ((Base_dErrorCatalog_dElab.v_tcErr0 dtb__669) Base_dErrorCatalog_dElab.C_TcError_InstanceMissingMethod)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 msp) Base_dErrorCatalog_dElab.C_TcError_InstanceMissingMethod)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let bodyCtx = (v_instBodyCtx info) in (let nCtx = (B_dData_dList.v_length (v_instSigCtx info)) in (let nTele = (B_dData_dList.v_length (v_instSigTele info)) in (let bodyDepth = (bi_natAdd nTele nCtx) in (let iname = ((Elab_dInstName.v_instanceName (Elab_dTypes.v_dtClassName cls)) headExpr) in (let isym = ((Elab_dInstName.v_instanceSymbol (Elab_dTypes.v_dtClassName cls)) headExpr) in ((Base_dCommon.v_bind ((((((((v_checkSuperClasses globals) bodyCtx) nCtx) iname) msp) (v_instSigArgs info)) (cls).Elab_dTypes.f_DtClass_dtClassSupers) ec0)) (fun (ecSuper : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_bind ((((((((v_elabInstanceMethodsCtx globals) cls) bodyCtx) nCtx) (v_instSigArgs info)) ecSuper) methods) msp)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__670; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__671; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__672 } -> (let solvedCtx = (((((v_solveCtxGoals bodyCtx) nCtx) nTele) dtb__672) B_dData_dList.C_List_Nil) in (let ctxSubs = (B_dData_dTuple_dOps.v_firstOf solvedCtx) in (let ec2 = (B_dData_dTuple_dOps.v_secondOf solvedCtx) in (let fields1 = ((B_dData_dList.v_map ((v_applyCtxSubstsTo nTele) ctxSubs)) dtb__670) in ((Base_dCommon.v_bind (((((((v_resolveRigidGoals globals) bodyCtx) msp) (Elab_dTypes.v_ecNextConstraintId ec0)) (Elab_dTypes.v_ecPendingList ec2)) B_dData_dList.C_List_Nil) ec2)) (fun (r : ((int, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (let globSubs = (B_dData_dTuple_dOps.v_firstOf r) in (let ec3 = (B_dData_dTuple_dOps.v_secondOf r) in (let fields2 = ((B_dData_dList.v_map ((v_applyTermSubstsTo bodyDepth) globSubs)) fields1) in (let dictTerm = (((v_instValueOf info) (Elab_dMeta.v_dictCtorName (Elab_dTypes.v_dtClassName cls))) fields2) in (let dictTyTerm = (v_instTypeOf info) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = isym; B_dData_dTuple.f_Tuple2_t2_u1 = dictTyTerm }, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dTypes.v_ecAddDef ec3) { B_dData_dTuple.f_Tuple2_t2_u0 = isym; B_dData_dTuple.f_Tuple2_t2_u1 = dictTerm }) })))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceWithClass = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (cls : Elab_dTypes.t_DtClass) (info : t_InstSigInfo) (ec0 : Elab_dTypes.t_Ec) (headExpr : Frontend_dAst.t_Expr) (methods : Frontend_dAst.t_Decl B_dData_dList.t_List) (msp : Base_dLoc.t_Span) -> (let nd_uscrut8 = ((v_firstDuplicateInstanceMethod cls) methods) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_elabInstanceWithClassGo globals) allDecls) cls) info) ec0) headExpr) methods) msp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__673) -> (match dtb__673 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__674; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__675 } -> (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__675) (Base_dErrorCatalog_dElab.C_TcError_InstanceDuplicateMethod (dtb__674))) dtb__674)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 408 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstance = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) (mc5 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> (match mc5 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__676; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__677 } -> (match dtb__676 with
  | Frontend_dAst.C_Decl_DInstance (dtb__678, dtb__679, dtb__680, dtb__681) -> ((Base_dCommon.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__681))) (((((((v_elabInstanceSig mc2) mc1) mc0) mc4) (Frontend_dAst.v_nodeRefSpan dtb__681)) dtb__679) dtb__678))) (fun (p : (t_InstSigInfo, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__682; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__683 } -> (match ((Elab_dDict.v_findClass (v_instSigClass dtb__682)) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__681)) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp))
  | B_dData_dMaybe.C_Maybe_Just (dtb__684) -> (if ((((v_instanceLandingOk mc0) (Frontend_dAst.v_nodeRefSpan dtb__681)) dtb__684) dtb__679) then ((((((((v_elabInstanceWithClass mc1) mc0) dtb__684) dtb__682) dtb__683) dtb__679) dtb__680) (Frontend_dAst.v_nodeRefSpan dtb__681)) else ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__681)) Base_dErrorCatalog_dElab.C_TcError_OrphanInstance))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((Elab_dTypes.v_errAt dtb__677) "DT: internal: expected an instance declaration")
)
  | _ -> failwith "DT: impossible branch"
))

# 1468 "Vuna/Compiler/Elab/Class.vuna"
let rec v_checkInstanceHeadsGo = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) (mc5 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc6 : Elab_dTypes.t_DtInst B_dData_dList.t_List) (mc7 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__685, dtb__686) -> (match dtb__685 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__687; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__688 } -> (match dtb__687 with
  | Frontend_dAst.C_Decl_DInstance (dtb__689, dtb__690, dtb__691, dtb__692) -> ((Base_dCommon.v_bind (((((((v_elabInstanceSig mc2) mc3) mc0) mc4) (Frontend_dAst.v_nodeRefSpan dtb__692)) dtb__690) dtb__689)) (fun (p : (t_InstSigInfo, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__693; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__694 } -> (let iname = ((Elab_dInstName.v_instanceName (v_instSigClass dtb__693)) dtb__690) in (let isym = ((Elab_dInstName.v_instanceSymbol (v_instSigClass dtb__693)) dtb__690) in (let ikey = ((((Elab_dInstCoherence.v_instanceKey dtb__694) (v_instSigClass dtb__693)) (v_instSigTele dtb__693)) (v_instSigHead dtb__693)) in (let ty = (v_instTypeOf dtb__693) in (let inst = { Elab_dTypes.f_DtInst_dtInstName = iname; Elab_dTypes.f_DtInst_dtInstSym = isym; Elab_dTypes.f_DtInst_dtInstKey = ikey; Elab_dTypes.f_DtInst_dtInstTele = (v_instSigTele dtb__693); Elab_dTypes.f_DtInst_dtInstCtx = (v_instSigCtx dtb__693); Elab_dTypes.f_DtInst_dtInstHead = (v_instSigHead dtb__693); Elab_dTypes.f_DtInst_dtInstSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__692))) } in (let nd_uscrut29 = (((((((Elab_dInstCoherence.v_findInstanceClash dtb__694) iname) isym) ikey) (v_instSigTele dtb__693)) (v_instSigHead dtb__693)) ((B_dData_dList.v_append (Elab_dTypes.v_ecInstList dtb__694)) mc7)) in (match nd_uscrut29 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__695; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__696 } -> (match dtb__695 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_checkInstanceHeadsGo mc0) dtb__686) mc2) mc3) dtb__696) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = isym; B_dData_dTuple.f_Tuple2_t2_u1 = ty }, mc5))) (B_dData_dList.C_List__x58__x58_ (inst, mc6))) (B_dData_dList.C_List__x58__x58_ (inst, mc7)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__697) -> (match dtb__697 with
  | Elab_dInstCoherence.C_InstClash_ClashOverlap -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__692)) (Base_dErrorCatalog_dElab.C_TcError_OverlappingInstances (iname))) iname)
  | Elab_dInstCoherence.C_InstClash_ClashDuplicate -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__692)) (Base_dErrorCatalog_dElab.C_TcError_DuplicateInstance (iname))) iname)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkInstanceHeadsGo mc0) dtb__686) mc2) mc3) mc4) mc5) mc6) mc7)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_foldlAddInst mc4) (B_dData_dList.v_reverse mc6)) }))
  | _ -> failwith "DT: impossible branch"
))

# 1464 "Vuna/Compiler/Elab/Class.vuna"
let v_checkInstanceHeads = (fun (allDecls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((((((v_checkInstanceHeadsGo allDecls) decls) classes) globals) ec) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 1506 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabInstanceBodiesGo = (fun (mc0 : bool) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc4 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc5 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc6 : Elab_dTypes.t_Ec) (mc7 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__698, dtb__699) -> (match ((((((v_elabInstance mc2) mc5) mc3) mc4) mc6) dtb__698) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__700) -> (if mc0 then ((((((((v_elabInstanceBodiesGo mc0) dtb__699) mc2) mc3) mc4) mc5) ((Elab_dTypes.v_ecAddError mc6) dtb__700)) mc7) else (Base_dDiagnostic.C_Check_ErrC (dtb__700)))
  | Base_dDiagnostic.C_Check_OkC (dtb__701) -> (match dtb__701 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__702; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__703 } -> ((Base_dCommon.v_bind ((((v_instanceDefsOf mc6) dtb__703) (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__698)))) dtb__702)) (fun (newDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let ecTbl = ((Elab_dTypes.v_ecPutGlobalsTbl dtb__703) ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__702) (Elab_dTypes.v_ecGlobalsTbl dtb__703))) in ((((((((v_elabInstanceBodiesGo mc0) dtb__699) mc2) mc3) mc4) ((B_dData_dList.v_append mc5) dtb__702)) ecTbl) ((B_dData_dList.v_append newDefs) mc7)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc7); B_dData_dTuple.f_Tuple2_t2_u1 = mc6 }))
  | _ -> failwith "DT: impossible branch"
))

# 1494 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstanceBodies = (fun (recover : bool) (allDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((((((v_elabInstanceBodiesGo recover) ((Elab_dMeta.v_collectInstDecls allDecls) B_dData_dList.C_List_Nil)) ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_Decl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = d; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_declSpan d) })) allDecls)) classes) datas) globals) ec) B_dData_dList.C_List_Nil))

# 1565 "Vuna/Compiler/Elab/Class.vuna"
let rec v_elabInstancesGo = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc2 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) (mc5 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__704, dtb__705) -> ((Base_dCommon.v_bind ((((((v_elabInstance B_dData_dList.C_List_Nil) mc3) mc1) mc2) mc4) dtb__704)) (fun (p : ((string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__706; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__707 } -> ((((((v_elabInstancesGo dtb__705) mc1) mc2) ((B_dData_dList.v_append mc3) dtb__706)) dtb__707) ((B_dData_dList.v_append dtb__706) mc5))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }))
  | _ -> failwith "DT: impossible branch"
))

# 1562 "Vuna/Compiler/Elab/Class.vuna"
let v_elabInstances = (fun (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((((v_elabInstancesGo decls) classes) datas) globals) ec) B_dData_dList.C_List_Nil))

# 1156 "Vuna/Compiler/Elab/Class.vuna"
let v_dictGoalGroupRep = (fun (p : t_DictGoalGroup) -> (match p with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__708; f_DictGoalGroup_dictGoalGroupDom = dtb__709; f_DictGoalGroup_dictGoalGroupExtras = dtb__710 } -> dtb__708
  | _ -> failwith "DT: impossible branch"
))

# 1157 "Vuna/Compiler/Elab/Class.vuna"
let v_dictGoalGroupDom = (fun (p : t_DictGoalGroup) -> (match p with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__711; f_DictGoalGroup_dictGoalGroupDom = dtb__712; f_DictGoalGroup_dictGoalGroupExtras = dtb__713 } -> dtb__712
  | _ -> failwith "DT: impossible branch"
))

# 1158 "Vuna/Compiler/Elab/Class.vuna"
let v_dictGoalGroupExtras = (fun (p : t_DictGoalGroup) -> (match p with
  | { f_DictGoalGroup_dictGoalGroupRep = dtb__714; f_DictGoalGroup_dictGoalGroupDom = dtb__715; f_DictGoalGroup_dictGoalGroupExtras = dtb__716 } -> dtb__716
  | _ -> failwith "DT: impossible branch"
))

# 1234 "Vuna/Compiler/Elab/Class.vuna"
let v_dpName = (fun (p : t_DictPlan) -> (match p with
  | { f_DictPlan_dpName = dtb__717; f_DictPlan_dpLevel = dtb__718; f_DictPlan_dpDom = dtb__719; f_DictPlan_dpMetas = dtb__720 } -> dtb__717
  | _ -> failwith "DT: impossible branch"
))

# 1236 "Vuna/Compiler/Elab/Class.vuna"
let v_dpLevel = (fun (p : t_DictPlan) -> (match p with
  | { f_DictPlan_dpName = dtb__721; f_DictPlan_dpLevel = dtb__722; f_DictPlan_dpDom = dtb__723; f_DictPlan_dpMetas = dtb__724 } -> dtb__722
  | _ -> failwith "DT: impossible branch"
))

# 1238 "Vuna/Compiler/Elab/Class.vuna"
let v_dpDom = (fun (p : t_DictPlan) -> (match p with
  | { f_DictPlan_dpName = dtb__725; f_DictPlan_dpLevel = dtb__726; f_DictPlan_dpDom = dtb__727; f_DictPlan_dpMetas = dtb__728 } -> dtb__727
  | _ -> failwith "DT: impossible branch"
))

# 1240 "Vuna/Compiler/Elab/Class.vuna"
let v_dpMetas = (fun (p : t_DictPlan) -> (match p with
  | { f_DictPlan_dpName = dtb__729; f_DictPlan_dpLevel = dtb__730; f_DictPlan_dpDom = dtb__731; f_DictPlan_dpMetas = dtb__732 } -> dtb__732
  | _ -> failwith "DT: impossible branch"
))
