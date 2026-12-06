open Vuna_runtime
type t_PerfFamily = C_PerfFamily_PerfFamily of (string) * (string) * (string)
and t_HandleCandidate = C_HandleCandidate_HandleAtDefault | C_HandleCandidate_HandleAtHole | C_HandleCandidate_HandleRowRem
and t_FieldAccessPlan = { f_FieldAccessPlan_planData : Elab_dTypes.t_DtData; f_FieldAccessPlan_planCtor : Elab_dTypes.t_DtCtor; f_FieldAccessPlan_planIdxs : Core_dTerm.t_Value B_dData_dList.t_List; f_FieldAccessPlan_planRecord : string; f_FieldAccessPlan_planField : int; f_FieldAccessPlan_planFieldCount : int; f_FieldAccessPlan_planType : Core_dTerm.t_Value }
and t_UpdateAccessPlan = { f_UpdateAccessPlan_upData : Elab_dTypes.t_DtData; f_UpdateAccessPlan_upCtor : Elab_dTypes.t_DtCtor; f_UpdateAccessPlan_upIdxs : Core_dTerm.t_Value B_dData_dList.t_List; f_UpdateAccessPlan_upRecord : string; f_UpdateAccessPlan_upFieldCount : int; f_UpdateAccessPlan_upFieldIndices : int B_dData_dList.t_List; f_UpdateAccessPlan_upBodyArgs : Frontend_dAst.t_Expr B_dData_dList.t_List }
and t_DoChainStep = C_DoChainStep_DoChainStep of (string) * (Frontend_dAst.t_Expr) * (Base_dLoc.t_Span) * (Base_dLoc.t_Span)
and t_DoChain = { f_DoChain_doChainCanonical : string; f_DoChain_doChainSteps : t_DoChainStep B_dData_dList.t_List; f_DoChain_doChainLast : Frontend_dAst.t_Expr; f_DoChain_doChainSpan : Base_dLoc.t_Span }
and t_DoBindShape = C_DoBindShape_DoBindShape of (Core_dTerm.t_Rig) * (Core_dTerm.t_Rig) * (Core_dTerm.t_Rig) * (bool)
and t_BindPi = { f_BindPi_bpImplicit : bool; f_BindPi_bpRig : Core_dTerm.t_Rig; f_BindPi_bpDom : Core_dTerm.t_Term }
and t_DoPlan = { f_DoPlan_planBind : string; f_DoPlan_planHead : Core_dTerm.t_Term; f_DoPlan_planMTerm : Core_dTerm.t_Term; f_DoPlan_planMVal : Core_dTerm.t_Value; f_DoPlan_planAVal : Core_dTerm.t_Value; f_DoPlan_planDictTerm : Core_dTerm.t_Term; f_DoPlan_planRigE : Core_dTerm.t_Rig; f_DoPlan_planRigL : Core_dTerm.t_Rig; f_DoPlan_planInnerRig : Core_dTerm.t_Rig; f_DoPlan_planElemFirst : bool; f_DoPlan_planEc : Elab_dTypes.t_Ec }

# 45 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_branchBinderOpaque = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (i : int) -> (let nd_uscrut3 = ((Elab_dMeta.v_ctxItemAt i) (ctx).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (match dtb__0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2 } -> (let v = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (((Core_dTerm.v_shift 0) (i + 1)) dtb__2)) in (let r = (((Elab_dMeta.v_isOpaqueRuntimeTyIn ec) ctx) v) in r))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 37 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_opaqueBranchIndicesGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : int) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> (if (if (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf dtb__3))) then (((v_branchBinderOpaque mc0) mc1) ((mc2 - 1) - mc4)) else false) then (B_dData_dList.C_List__x58__x58_ (((mc2 - 1) - mc4), (((((v_opaqueBranchIndicesGo mc0) mc1) mc2) dtb__4) (mc4 + 1)))) else (((((v_opaqueBranchIndicesGo mc0) mc1) mc2) dtb__4) (mc4 + 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_opaqueBranchIndices = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (n : int) (tele : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_opaqueBranchIndicesGo ec) ctx) n) tele) 0))

# 60 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorFieldLabels = (fun (dd : Elab_dTypes.t_DtData) (ctor : Elab_dTypes.t_DtCtor) -> (if (Elab_dTypes.v_dtDataIsRecord dd) then ((B_dData_dList.v_map Elab_dTypes.v_dtFieldName) (Elab_dTypes.v_dtDataFields dd)) else (Elab_dCase.v_ctorExplicitNames (Elab_dTypes.v_dtCtorType ctor))))

# 166 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordBinderAt = (fun (name : string) (sp : Base_dLoc.t_Span) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) -> ((((Elab_dTypes.v_ctxRecordBinder name) sp) ctx) ec))

# 171 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_binderSpanFor = (fun (name : string) (sp : Base_dLoc.t_Span) -> (let nsp = ((Base_dLoc.v_spanAtName name) sp) in (if (Base_dLoc.v_isSpanEmpty nsp) then sp else nsp)))

# 179 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordValueBinder = (fun (name : string) (sp : Base_dLoc.t_Span) (dom : Core_dTerm.t_Value) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) -> ((((v_recordBinderAt name) sp) (((Elab_dTypes.v_ctxBindValue name) dom) ctx)) ec))

# 242 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorTeleDomains = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Core_dTerm.t_Term) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TPi (dtb__5, dtb__6, dtb__7, dtb__8, dtb__9) -> (let domVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc0)) dtb__8) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__5) domVal) mc0) in (let acc2 = (if dtb__6 then mc2 else ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (domVal, B_dData_dList.C_List_Nil)))) in (((v_ctorTeleDomains ctx2) dtb__9) acc2))))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
))

# 225 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorFieldDomsFor = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ctor : Elab_dTypes.t_DtCtor) (expected : Core_dTerm.t_Value) -> (let depth = (Elab_dTypes.v_ctxDepth ctx) in (let tele = (((v_ctorTeleDomains ctx) (Elab_dTypes.v_dtCtorType ctor)) B_dData_dList.C_List_Nil) in (let ctxTele = (B_dData_dTuple_dOps.v_secondOf tele) in (let doms = (B_dData_dTuple_dOps.v_firstOf tele) in (let refs = (let nd_uscrut8 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__10) -> (match dtb__10 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__11, dtb__12) -> (match (((((Elab_dCase.v_unifyIdxListDefault ec) B_dData_dList.C_List_Nil) depth) ((Elab_dCase.v_ctorResultValsIn ctxTele) ctor)) dtb__12) with
  | Base_dDiagnostic.C_Check_OkC (dtb__13) -> dtb__13
  | Base_dDiagnostic.C_Check_ErrC (dtb__14) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) in ((B_dData_dList.v_map ((Elab_dTypes.v_refineValue refs) Core_dTerm.v_defaultFuel)) doms)))))))

# 268 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_findFieldMeta = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16) -> (if ((dtb__15).Elab_dTypes.f_DtFieldMeta_dtFieldName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__15)) else ((v_findFieldMeta mc0) dtb__16))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_needsMatrixCase = (fun (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (Elab_dCase.v_anyNestedPat alts) then true else (B_dData_dList.v_hasDupNames (Elab_dCase.v_altNames alts))))

# 366 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_hasPIntPat = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (match dtb__17 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__19; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__20 } -> (match dtb__19 with
  | Frontend_dAst.C_Pat_PInt (dtb__21, dtb__22) -> true
  | Frontend_dAst.C_Pat_PAs (dtb__23, dtb__24, dtb__25) -> (match dtb__24 with
  | Frontend_dAst.C_Pat_PInt (dtb__26, dtb__27) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__28, dtb__29) -> (v_hasPIntPat dtb__18)
  | Frontend_dAst.C_Pat_PWild (dtb__30) -> (v_hasPIntPat dtb__18)
  | Frontend_dAst.C_Pat_PCon (dtb__31, dtb__32, dtb__33) -> (v_hasPIntPat dtb__18)
  | Frontend_dAst.C_Pat_PStr (dtb__34, dtb__35) -> (v_hasPIntPat dtb__18)
  | Frontend_dAst.C_Pat_PRecord (dtb__36, dtb__37, dtb__38) -> (v_hasPIntPat dtb__18)
  | Frontend_dAst.C_Pat_PAs (dtb__39, dtb__40, dtb__41) -> (v_hasPIntPat dtb__18)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Pat_PVar (dtb__42, dtb__43) -> (v_hasPIntPat dtb__18)
  | Frontend_dAst.C_Pat_PWild (dtb__44) -> (v_hasPIntPat dtb__18)
  | Frontend_dAst.C_Pat_PCon (dtb__45, dtb__46, dtb__47) -> (v_hasPIntPat dtb__18)
  | Frontend_dAst.C_Pat_PStr (dtb__48, dtb__49) -> (v_hasPIntPat dtb__18)
  | Frontend_dAst.C_Pat_PRecord (dtb__50, dtb__51, dtb__52) -> (v_hasPIntPat dtb__18)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_allPIntAlts = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__54) -> (match dtb__53 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__55; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__56 } -> (match dtb__55 with
  | Frontend_dAst.C_Pat_PInt (dtb__57, dtb__58) -> (v_allPIntAlts dtb__54)
  | Frontend_dAst.C_Pat_PAs (dtb__59, dtb__60, dtb__61) -> (match dtb__60 with
  | Frontend_dAst.C_Pat_PInt (dtb__62, dtb__63) -> (v_allPIntAlts dtb__54)
  | Frontend_dAst.C_Pat_PVar (dtb__64, dtb__65) -> false
  | Frontend_dAst.C_Pat_PWild (dtb__66) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__67, dtb__68, dtb__69) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__70, dtb__71) -> false
  | Frontend_dAst.C_Pat_PRecord (dtb__72, dtb__73, dtb__74) -> false
  | Frontend_dAst.C_Pat_PAs (dtb__75, dtb__76, dtb__77) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Pat_PVar (dtb__78, dtb__79) -> false
  | Frontend_dAst.C_Pat_PWild (dtb__80) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__81, dtb__82, dtb__83) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__84, dtb__85) -> false
  | Frontend_dAst.C_Pat_PRecord (dtb__86, dtb__87, dtb__88) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_hasPIntZero = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (match dtb__89 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__91; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__92 } -> (match dtb__91 with
  | Frontend_dAst.C_Pat_PInt (dtb__93, dtb__94) -> (if (dtb__93 = 0) then true else (v_hasPIntZero dtb__90))
  | Frontend_dAst.C_Pat_PAs (dtb__95, dtb__96, dtb__97) -> (match dtb__96 with
  | Frontend_dAst.C_Pat_PInt (dtb__98, dtb__99) -> (if (dtb__98 = 0) then true else (v_hasPIntZero dtb__90))
  | Frontend_dAst.C_Pat_PVar (dtb__100, dtb__101) -> (v_hasPIntZero dtb__90)
  | Frontend_dAst.C_Pat_PWild (dtb__102) -> (v_hasPIntZero dtb__90)
  | Frontend_dAst.C_Pat_PCon (dtb__103, dtb__104, dtb__105) -> (v_hasPIntZero dtb__90)
  | Frontend_dAst.C_Pat_PStr (dtb__106, dtb__107) -> (v_hasPIntZero dtb__90)
  | Frontend_dAst.C_Pat_PRecord (dtb__108, dtb__109, dtb__110) -> (v_hasPIntZero dtb__90)
  | Frontend_dAst.C_Pat_PAs (dtb__111, dtb__112, dtb__113) -> (v_hasPIntZero dtb__90)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Pat_PVar (dtb__114, dtb__115) -> (v_hasPIntZero dtb__90)
  | Frontend_dAst.C_Pat_PWild (dtb__116) -> (v_hasPIntZero dtb__90)
  | Frontend_dAst.C_Pat_PCon (dtb__117, dtb__118, dtb__119) -> (v_hasPIntZero dtb__90)
  | Frontend_dAst.C_Pat_PStr (dtb__120, dtb__121) -> (v_hasPIntZero dtb__90)
  | Frontend_dAst.C_Pat_PRecord (dtb__122, dtb__123, dtb__124) -> (v_hasPIntZero dtb__90)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_natLitCaseAlts = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__127; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__128 } -> (match dtb__127 with
  | Frontend_dAst.C_Pat_PInt (dtb__129, dtb__130) -> (v_natLitCaseAlts dtb__126)
  | Frontend_dAst.C_Pat_PVar (dtb__131, dtb__132) -> (v_natLitCaseAlts dtb__126)
  | Frontend_dAst.C_Pat_PWild (dtb__133) -> (v_natLitCaseAlts dtb__126)
  | Frontend_dAst.C_Pat_PAs (dtb__134, dtb__135, dtb__136) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__137, dtb__138, dtb__139) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__140, dtb__141) -> false
  | Frontend_dAst.C_Pat_PRecord (dtb__142, dtb__143, dtb__144) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_natLitCaseHasCatchAll = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> (match dtb__145 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__147; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__148 } -> (match dtb__147 with
  | Frontend_dAst.C_Pat_PVar (dtb__149, dtb__150) -> true
  | Frontend_dAst.C_Pat_PWild (dtb__151) -> true
  | Frontend_dAst.C_Pat_PAs (dtb__152, dtb__153, dtb__154) -> (v_natLitCaseHasCatchAll dtb__146)
  | Frontend_dAst.C_Pat_PCon (dtb__155, dtb__156, dtb__157) -> (v_natLitCaseHasCatchAll dtb__146)
  | Frontend_dAst.C_Pat_PInt (dtb__158, dtb__159) -> (v_natLitCaseHasCatchAll dtb__146)
  | Frontend_dAst.C_Pat_PStr (dtb__160, dtb__161) -> (v_natLitCaseHasCatchAll dtb__146)
  | Frontend_dAst.C_Pat_PRecord (dtb__162, dtb__163, dtb__164) -> (v_natLitCaseHasCatchAll dtb__146)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 775 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_perfShortOf = (fun (last : string) -> (if ((B_dData_dString.v_endsWith "Op") last) then (let n = (String.length last) in (if (n > 2) then (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring 0) (B_dData_dNat.v_fromIntClamp (n - 2))) last))) else B_dData_dMaybe.C_Maybe_Nothing)) else B_dData_dMaybe.C_Maybe_Nothing))

# 784 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_perfFamilyOfCanonical = (fun (canon : string) -> (match (v_perfShortOf (Base_dLoc.v_lastSeg canon)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> (B_dData_dMaybe.C_Maybe_Just ((C_PerfFamily_PerfFamily (canon, (Base_dLoc.v_prefixOfName canon), dtb__165))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 792 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_perfFamilyOfValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__166) -> (match dtb__166 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__167, dtb__168) -> (v_perfFamilyOfCanonical dtb__167)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 799 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_performOperand = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__169, dtb__170, dtb__171) -> (match dtb__169 with
  | Frontend_dAst.C_Expr_EVar (dtb__172, dtb__173) -> (match dtb__170 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__175 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut10 = (Frontend_dReserved.v_classify dtb__172) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__176) -> (match dtb__176 with
  | Frontend_dReserved.C_Reserved_RsPerform -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__174; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__171) }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 807 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_instArgOperand = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__177, dtb__178, dtb__179) -> (match dtb__177 with
  | Frontend_dAst.C_Expr_EVar (dtb__180, dtb__181) -> (match dtb__178 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (match dtb__183 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut10 = (Frontend_dReserved.v_classify dtb__180) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> (match dtb__184 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> (B_dData_dMaybe.C_Maybe_Just (dtb__182))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 815 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_appAtOperand = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__185, dtb__186, dtb__187) -> (match dtb__185 with
  | Frontend_dAst.C_Expr_EVar (dtb__188, dtb__189) -> (match dtb__186 with
  | B_dData_dList.C_List__x58__x58_ (dtb__190, dtb__191) -> (match dtb__191 with
  | B_dData_dList.C_List__x58__x58_ (dtb__192, dtb__193) -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__188) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__194) -> (match dtb__194 with
  | Frontend_dReserved.C_Reserved_RsAppAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__190; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__192; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__193 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 823 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_appAtCallExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__195, dtb__196, dtb__197) -> (match dtb__195 with
  | Frontend_dAst.C_Expr_EVar (dtb__198, dtb__199) -> (match dtb__196 with
  | B_dData_dList.C_List__x58__x58_ (dtb__200, dtb__201) -> (match dtb__201 with
  | B_dData_dList.C_List__x58__x58_ (dtb__202, dtb__203) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (dtb__200, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsInstArg), dtb__197)), (B_dData_dList.C_List__x58__x58_ (dtb__202, B_dData_dList.C_List_Nil)), dtb__197)), dtb__203)), dtb__197))))
  | _ -> (Base_dDiagnostic.v_icInternal "malformed @ marker")
)
  | _ -> (Base_dDiagnostic.v_icInternal "malformed @ marker")
)
  | _ -> (Base_dDiagnostic.v_icInternal "malformed @ marker")
)
  | _ -> (Base_dDiagnostic.v_icInternal "malformed @ marker")
))

# 851 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOperand = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__204, dtb__205, dtb__206) -> (match dtb__204 with
  | Frontend_dAst.C_Expr_EVar (dtb__207, dtb__208) -> (match dtb__205 with
  | B_dData_dList.C_List__x58__x58_ (dtb__209, dtb__210) -> (match dtb__210 with
  | B_dData_dList.C_List__x58__x58_ (dtb__211, dtb__212) -> (match dtb__212 with
  | B_dData_dList.C_List__x58__x58_ (dtb__213, dtb__214) -> (match dtb__214 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut16 = (Frontend_dReserved.v_classify dtb__207) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__215) -> (match dtb__215 with
  | Frontend_dReserved.C_Reserved_RsHandle -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__209; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__211; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__213 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 869 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleFamilyOfCtor = (fun (ec : Elab_dTypes.t_Ec) (cname : string) (sp : Base_dLoc.t_Span) -> (match ((Elab_dMeta.v_ctorFamilyNameOf ec) cname) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> (Base_dDiagnostic.C_Check_OkC (dtb__216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (cname))) cname)
  | _ -> failwith "DT: impossible branch"
))

# 859 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleClauseFamily = (fun (ec : Elab_dTypes.t_Ec) (cname : string) (sp : Base_dLoc.t_Span) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify cname) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> (match dtb__217 with
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__218, dtb__219) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) sp) B_dData_dMaybe.C_Maybe_Nothing) dtb__218) dtb__219)) (fun (canon : string) -> (((v_handleFamilyOfCtor ec) canon) sp)))
  | _ -> (((v_handleFamilyOfCtor ec) cname) sp)
)
  | _ -> (((v_handleFamilyOfCtor ec) cname) sp)
)))

# 876 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleClauseFamilyOfPat = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PCon (dtb__220, dtb__221, dtb__222) -> (((v_handleClauseFamily mc0) dtb__220) (Frontend_dAst.v_nodeRefSpan dtb__222))
  | _ -> (Base_dDiagnostic.v_icInternal "handle mirror case pattern is not a constructor")
))

# 881 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_handleCheckFamilies = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__223, dtb__224) -> (match dtb__223 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__225; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__226 } -> (match ((v_handleClauseFamilyOfPat mc0) dtb__225) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__227) -> (Base_dDiagnostic.C_Check_ErrC (dtb__227))
  | Base_dDiagnostic.C_Check_OkC (dtb__228) -> (if (dtb__228 = mc1) then (((v_handleCheckFamilies mc0) mc1) dtb__224) else ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_patSpan dtb__225)) (Base_dErrorCatalog_dElab.C_TcError_HandleClauseFamilyMismatch (mc1, dtb__228))) mc1) dtb__228))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 893 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleClauseFamilies = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (match dtb__229 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__231; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__232 } -> (match ((v_handleClauseFamilyOfPat mc0) dtb__231) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__233) -> (Base_dDiagnostic.C_Check_ErrC (dtb__233))
  | Base_dDiagnostic.C_Check_OkC (dtb__234) -> (((v_handleCheckFamilies mc0) dtb__234) dtb__230)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.v_icInternal "handle marker has no operation clause")
  | _ -> failwith "DT: impossible branch"
))

# 925 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isUniverseTerm = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__235) -> true
  | _ -> false
))

# 911 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_countOpArrows = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__236) -> (B_dData_dMaybe.C_Maybe_Just (0))
  | Core_dTerm.C_Term_TPi (dtb__237, dtb__238, dtb__239, dtb__240, dtb__241) -> (if dtb__238 then (v_countOpArrows dtb__241) else (if (v_isUniverseTerm dtb__240) then (match (v_countOpArrows dtb__241) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__242 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 905 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOpArity = (fun (kind : Core_dTerm.t_Term) -> (match (v_countOpArrows kind) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> (if (dtb__243 >= 1) then (B_dData_dMaybe.C_Maybe_Just ((dtb__243 - 1))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 930 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_handleHoleArgs = (fun (k : int) (sp : Frontend_dAst.t_NodeRef) -> (if (k <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("_", sp)), ((v_handleHoleArgs (k - 1)) sp)))))

# 934 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOpArg = (fun (canon : string) (k : int) (sp : Frontend_dAst.t_NodeRef) -> (if (k <= 0) then (Frontend_dAst.C_Expr_EVar (canon, sp)) else (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (canon, sp)), ((v_handleHoleArgs k) sp), sp))))

# 940 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleSigArg = (fun (canon : string) (k : int) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effSigFnName, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleSigBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((((v_handleOpArg canon) k) sp), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleSigBinderName, sp)), B_dData_dList.C_List_Nil)), sp)), sp)), B_dData_dList.C_List_Nil)), sp)))

# 959 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOpKind = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (canon : string) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) canon) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtDataKind dtb__244)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Elab_dMeta.v_globalsLookup canon) globals) ec)
  | _ -> failwith "DT: impossible branch"
))

# 966 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleRetArg = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__245, dtb__246) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__245) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__247) -> (match dtb__247 with
  | Frontend_dReserved.C_Reserved_RsHandleNoRet -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleRetBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleRetBinderName, dtb__246)), dtb__246))
  | _ -> (Frontend_dAst.C_Expr_EVar (dtb__245, dtb__246))
)
  | _ -> (Frontend_dAst.C_Expr_EVar (dtb__245, dtb__246))
))
  | _ -> mc0
))

# 949 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCall = (fun (headMode : bool) (nameArg : Frontend_dAst.t_Expr) (canon : string) (k : int) (comp : Frontend_dAst.t_Expr) (ret : Frontend_dAst.t_Expr) (opH : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> (let fnName = (if headMode then Base_dIntrinsics.v_effHandleWithAtName else Base_dIntrinsics.v_effHandleWithName) in (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (fnName, sp)), (B_dData_dList.C_List__x58__x58_ (nameArg, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (canon, sp)), (B_dData_dList.C_List__x58__x58_ ((((v_handleSigArg canon) k) sp), (B_dData_dList.C_List__x58__x58_ (comp, (B_dData_dList.C_List__x58__x58_ ((v_handleRetArg ret), (B_dData_dList.C_List__x58__x58_ (opH, B_dData_dList.C_List_Nil)))))))))))), sp))))

# 977 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_opFamilyArityOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (canon : string) (sp : Base_dLoc.t_Span) -> (match (((v_handleOpKind globals) ec) canon) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_HandleFamilyUnsupported (canon))) canon)
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> (match (v_handleOpArity dtb__248) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_HandleFamilyUnsupported (canon))) canon)
  | B_dData_dMaybe.C_Maybe_Just (dtb__249) -> (Base_dDiagnostic.C_Check_OkC (dtb__249))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 832 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_performCallExpr = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (opTy : Core_dTerm.t_Value) (op : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (let nd_uscrut5 = ((v_perfFamilyOfValue ec) opTy) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__250) -> (match dtb__250 with
  | C_PerfFamily_PerfFamily (dtb__251, dtb__252, dtb__253) -> ((Base_dCommon.v_bind ((((v_opFamilyArityOf globals) ec) dtb__251) sp)) (fun (k : int) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effPerformCoreName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("_", (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (dtb__251, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ ((((v_handleSigArg dtb__251) k) (Frontend_dAst.v_detachedNodeRef sp)), (B_dData_dList.C_List__x58__x58_ (op, B_dData_dList.C_List_Nil)))))))), (Frontend_dAst.v_detachedNodeRef sp)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_EffResFamilyMissing (((Core_dEval.v_showValueAt 6) opTy)))) ((Core_dEval.v_showValueAt 6) opTy))
  | _ -> failwith "DT: impossible branch"
)))

# 1032 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isSimpleComp = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__254, dtb__255) -> true
  | _ -> false
))

# 1045 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCandidatesHeadFirst = (B_dData_dList.C_List__x58__x58_ (C_HandleCandidate_HandleAtDefault, (B_dData_dList.C_List__x58__x58_ (C_HandleCandidate_HandleAtHole, (B_dData_dList.C_List__x58__x58_ (C_HandleCandidate_HandleRowRem, B_dData_dList.C_List_Nil))))))

# 1050 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCandidatesRowFirst = (B_dData_dList.C_List__x58__x58_ (C_HandleCandidate_HandleRowRem, (B_dData_dList.C_List__x58__x58_ (C_HandleCandidate_HandleAtHole, (B_dData_dList.C_List__x58__x58_ (C_HandleCandidate_HandleAtDefault, B_dData_dList.C_List_Nil))))))

# 1054 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCandidateOrder = (fun (mc0 : bool) -> (if mc0 then v_handleCandidatesRowFirst else v_handleCandidatesHeadFirst))

# 1062 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstSuccessElseFirstError = (fun mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__256, dtb__257) -> (match (mc0 dtb__256) with
  | Base_dDiagnostic.C_Check_OkC (dtb__258) -> (Base_dDiagnostic.C_Check_OkC (dtb__258))
  | Base_dDiagnostic.C_Check_ErrC (dtb__259) -> (match ((v_firstSuccessElseFirstError mc0) dtb__257) with
  | Base_dDiagnostic.C_Check_OkC (dtb__260) -> (Base_dDiagnostic.C_Check_OkC (dtb__260))
  | Base_dDiagnostic.C_Check_ErrC (dtb__261) -> (Base_dDiagnostic.C_Check_ErrC (dtb__259))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.v_icInternal "handle candidate table is empty")
  | _ -> failwith "DT: impossible branch"
))

# 1210 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordTypeOf = (fun (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) ty) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__262) -> (match dtb__262 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__263, dtb__264) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) dtb__263) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__265) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__265) then (let nd_uscrut8 = (Elab_dTypes.v_dtDataCtors dtb__265) in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__266, dtb__267) -> (match dtb__267 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__265; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__266; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__264 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 184 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordPatBindings = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat) -> (let dtnat__268 = mc0 in (if (dtnat__268 = 0) then (Base_dDiagnostic.C_Check_OkC (mc2)) else (let dtb__269 = (dtnat__268 - 1) in (match mc4 with
  | Frontend_dAst.C_Pat_PVar (dtb__270, dtb__271) -> (Base_dDiagnostic.C_Check_OkC ((((((v_recordValueBinder dtb__270) ((Base_dLoc.v_spanAtName dtb__270) (Frontend_dAst.v_nodeRefSpan dtb__271))) mc3) mc1) mc2)))
  | Frontend_dAst.C_Pat_PWild (dtb__272) -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | Frontend_dAst.C_Pat_PAs (dtb__273, dtb__274, dtb__275) -> (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__273) mc3) mc1) in (let ec1 = ((((v_recordBinderAt dtb__273) (Frontend_dAst.v_nodeRefSpan dtb__275)) ctx2) mc2) in (((((v_recordPatBindings dtb__269) ctx2) ec1) mc3) dtb__274)))
  | Frontend_dAst.C_Pat_PCon (dtb__276, dtb__277, dtb__278) -> (match ((Elab_dMeta.v_dtCtorLookupEc mc2) dtb__276) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> ((((((v_recordCtorArgs dtb__269) mc1) mc2) dtb__279) mc3) dtb__277)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Pat_PRecord (dtb__280, dtb__281, dtb__282) -> (let nd_uscrut9 = ((v_recordTypeOf mc2) mc3) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | B_dData_dMaybe.C_Maybe_Just (dtb__283) -> (match dtb__283 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__284; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__285; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__286 } -> ((((((v_recordRecordFields dtb__269) mc1) mc2) dtb__284) dtb__286) dtb__281)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Pat_PInt (dtb__287, dtb__288) -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | Frontend_dAst.C_Pat_PStr (dtb__289, dtb__290) -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)))))
# 209 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_recordCtorArgs = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ctor : Elab_dTypes.t_DtCtor) (expected : Core_dTerm.t_Value) (args : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (((((v_recordArgsWithDoms fuel) ctx) ec) ((((v_ctorFieldDomsFor ec) ctx) ctor) expected)) args))
# 214 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_recordArgsWithDoms = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Core_dTerm.t_Value B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__291 = mc0 in (if (dtnat__291 = 0) then (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
) else (let dtb__292 = (dtnat__291 - 1) in (match mc3 with
  | B_dData_dList.C_List_Nil -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
)
  | B_dData_dList.C_List__x58__x58_ (dtb__293, dtb__294) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__295, dtb__296) -> ((Base_dCommon.v_bind (((((v_recordPatBindings dtb__292) mc1) mc2) dtb__293) dtb__295)) (fun (ec1 : Elab_dTypes.t_Ec) -> (((((v_recordArgsWithDoms dtb__292) mc1) ec1) dtb__294) dtb__296)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 253 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_recordRecordFields = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Elab_dTypes.t_DtData) (mc4 : Core_dTerm.t_Value B_dData_dList.t_List) (mc5 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let dtnat__297 = mc0 in (if (dtnat__297 = 0) then (match mc5 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
) else (let dtb__298 = (dtnat__297 - 1) in (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__299, dtb__300) -> (match dtb__299 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__301; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__302 } -> (match ((v_findFieldMeta dtb__301) (Elab_dTypes.v_dtDataFields mc3)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_recordRecordFields dtb__298) mc1) mc2) mc3) mc4) dtb__300)
  | B_dData_dMaybe.C_Maybe_Just (dtb__303) -> (let dom = ((Core_dEval.v_eval (B_dData_dList.v_reverse mc4)) (dtb__303).Elab_dTypes.f_DtFieldMeta_dtFieldType) in ((Base_dCommon.v_bind (((((v_recordPatBindings dtb__298) mc1) mc2) dom) dtb__302)) (fun (ec1 : Elab_dTypes.t_Ec) -> ((((((v_recordRecordFields dtb__298) mc1) ec1) mc3) mc4) dtb__300))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)))))

# 275 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordAltBindings = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Core_dTerm.t_Value) (mc3 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) -> (let dtnat__304 = mc0 in (if (dtnat__304 = 0) then (match mc3 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc4))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc4))
) else (let dtb__305 = (dtnat__304 - 1) in (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> (match dtb__306 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__308; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__309 } -> (if (B_dData_dBool.v_not (mc4).Elab_dTypes.f_Ec_ecCollectLocals) then (Base_dDiagnostic.C_Check_OkC (mc4)) else ((Base_dCommon.v_bind (((((v_recordPatBindings dtb__305) mc1) mc4) mc2) dtb__308)) (fun (ec1 : Elab_dTypes.t_Ec) -> (((((v_recordAltBindings dtb__305) mc1) mc2) dtb__307) ec1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc4))
  | _ -> failwith "DT: impossible branch"
)))))

# 288 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordClauseArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__310 = mc0 in (if (dtnat__310 = 0) then (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
) else (let dtb__311 = (dtnat__310 - 1) in (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__312, dtb__313) -> (match ((Elab_dTypes.v_forceVal mc2) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__314, dtb__315, dtb__316, dtb__317, dtb__318) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__314, (Elab_dTypes.v_ctxDepth mc1), B_dData_dList.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__314) dtb__317) mc1) in (let ty2 = ((Core_dEval.v_applyClosure dtb__318) v) in (if dtb__315 then (((((v_recordClauseArgs dtb__311) ctx2) mc2) ty2) (B_dData_dList.C_List__x58__x58_ (dtb__312, dtb__313))) else ((Base_dCommon.v_bind (((((v_recordPatBindings dtb__311) mc1) mc2) dtb__317) dtb__312)) (fun (ec1 : Elab_dTypes.t_Ec) -> (((((v_recordClauseArgs dtb__311) ctx2) ec1) ty2) dtb__313)))))))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)))))

# 311 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordClausesGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Core_dTerm.t_Value) (mc3 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) -> (let dtnat__319 = mc0 in (if (dtnat__319 = 0) then (match mc3 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc4))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc4))
) else (let dtb__320 = (dtnat__319 - 1) in (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__321, dtb__322) -> (match dtb__321 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__323; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__324 } -> ((Base_dCommon.v_bind (((((v_recordClauseArgs dtb__320) mc1) mc4) mc2) dtb__323)) (fun (ec1 : Elab_dTypes.t_Ec) -> (((((v_recordClausesGo dtb__320) mc1) mc2) dtb__322) ec1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc4))
  | _ -> failwith "DT: impossible branch"
)))))

# 306 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordClauses = (fun (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Value) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (if (B_dData_dBool.v_not (ec).Elab_dTypes.f_Ec_ecCollectLocals) then (Base_dDiagnostic.C_Check_OkC (ec)) else (((((v_recordClausesGo (bi_natFromInt 1024)) ctx) ty) clauses) ec)))

# 1230 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_recordFieldPatsFrom = (fun (i : int) (remaining : int) (sp : Base_dLoc.t_Span) -> (if (remaining <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ((Frontend_dReserved.v_recordProjBinderName i), (Frontend_dAst.v_detachedNodeRef sp))), (((v_recordFieldPatsFrom (i + 1)) (remaining - 1)) sp)))))

# 1226 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldPats = (fun (n : int) (sp : Base_dLoc.t_Span) -> (((v_recordFieldPatsFrom 0) n) sp))

# 1243 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordFieldLookupGo = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__325, dtb__326) -> (if ((dtb__325).Elab_dTypes.f_DtFieldMeta_dtFieldName = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (dtb__325).Elab_dTypes.f_DtFieldMeta_dtFieldIndex; B_dData_dTuple.f_Tuple3_t3_u1 = mc2; B_dData_dTuple.f_Tuple3_t3_u2 = (dtb__325).Elab_dTypes.f_DtFieldMeta_dtFieldType })) else (((v_recordFieldLookupGo mc0) dtb__326) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1240 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldLookup = (fun (fname : string) (dd : Elab_dTypes.t_DtData) -> (((v_recordFieldLookupGo fname) (Elab_dTypes.v_dtDataFields dd)) (B_dData_dList.v_length (Elab_dTypes.v_dtDataFields dd))))

# 1252 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdateUnknownGo = (fun (mc0 : Elab_dTypes.t_DtData) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__327, dtb__328) -> (match dtb__327 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__329; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__330 } -> (match ((v_recordFieldLookup dtb__329) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__329))
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> ((v_recordUpdateUnknownGo mc0) dtb__328)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1260 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdateUnknown = (fun (dd : Elab_dTypes.t_DtData) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_recordUpdateUnknownGo dd) fields))

# 1264 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdateValueFor = (fun (mc0 : string) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__332, dtb__333) -> (match dtb__332 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__334; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__335 } -> (if (dtb__334 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__335)) else ((v_recordUpdateValueFor mc0) dtb__333))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1270 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdateArg = (fun (i : int) (f : Elab_dTypes.t_DtFieldMeta) (provided : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (match ((v_recordUpdateValueFor (f).Elab_dTypes.f_DtFieldMeta_dtFieldName) provided) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__336) -> dtb__336
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_recordProjBinderName i), (Frontend_dAst.v_detachedNodeRef sp)))
  | _ -> failwith "DT: impossible branch"
))

# 1277 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_recordUpdateArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) (mc2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Base_dLoc.t_Span) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__337, dtb__338) -> (B_dData_dList.C_List__x58__x58_ (((((v_recordUpdateArg mc0) dtb__337) mc2) mc3), ((((v_recordUpdateArgs (mc0 + 1)) dtb__338) mc2) mc3)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1283 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdatedIndices = (fun (mc0 : Elab_dTypes.t_DtData) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__339, dtb__340) -> (match dtb__339 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__341; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__342 } -> (let nd_uscrut9 = ((v_recordFieldLookup dtb__341) mc0) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_recordUpdatedIndices mc0) dtb__340)
  | B_dData_dMaybe.C_Maybe_Just (dtb__343) -> (match dtb__343 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__344; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__345; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__346 } -> (B_dData_dList.C_List__x58__x58_ (dtb__344, ((v_recordUpdatedIndices mc0) dtb__340)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1315 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldPlan = (fun (ec : Elab_dTypes.t_Ec) (baseTy : Core_dTerm.t_Value) (fname : string) (sp : Base_dLoc.t_Span) -> (let nd_uscrut4 = ((v_recordTypeOf ec) baseTy) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__347) -> (match dtb__347 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__348; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__349; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__350 } -> (let nd_uscrut13 = ((v_recordFieldLookup fname) dtb__348) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__351) -> (match dtb__351 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__352; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__353; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__354 } -> (Base_dDiagnostic.C_Check_OkC ({ f_FieldAccessPlan_planData = dtb__348; f_FieldAccessPlan_planCtor = dtb__349; f_FieldAccessPlan_planIdxs = dtb__350; f_FieldAccessPlan_planRecord = (dtb__348).Elab_dTypes.f_DtData_dtDataName; f_FieldAccessPlan_planField = dtb__352; f_FieldAccessPlan_planFieldCount = dtb__353; f_FieldAccessPlan_planType = ((Core_dEval.v_eval (B_dData_dList.v_reverse dtb__350)) dtb__354) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) ("record type has no field " ^ fname))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["cannot resolve record type for field "; fname; "; add a type signature"]))
  | _ -> failwith "DT: impossible branch"
)))

# 1326 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdatePlan = (fun (ec : Elab_dTypes.t_Ec) (baseTy : Core_dTerm.t_Value) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (let nd_uscrut4 = ((v_recordTypeOf ec) baseTy) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__355) -> (match dtb__355 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__356; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__357; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__358 } -> (match ((v_recordUpdateUnknown dtb__356) fields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__359) -> ((Elab_dTypes.v_errAt sp) ("record type has no field " ^ dtb__359))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let fs = (Elab_dTypes.v_dtDataFields dtb__356) in (let bodyArgs = ((((v_recordUpdateArgs 0) fs) fields) sp) in (Base_dDiagnostic.C_Check_OkC ({ f_UpdateAccessPlan_upData = dtb__356; f_UpdateAccessPlan_upCtor = dtb__357; f_UpdateAccessPlan_upIdxs = dtb__358; f_UpdateAccessPlan_upRecord = (dtb__356).Elab_dTypes.f_DtData_dtDataName; f_UpdateAccessPlan_upFieldCount = (B_dData_dList.v_length fs); f_UpdateAccessPlan_upFieldIndices = ((v_recordUpdatedIndices dtb__356) fields); f_UpdateAccessPlan_upBodyArgs = bodyArgs }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) "cannot resolve record type for update; add a type signature")
  | _ -> failwith "DT: impossible branch"
)))

# 1341 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_hasFieldDictName = (Elab_dMeta.v_dictTypeName Base_dIntrinsics.v_hasFieldClassName)

# 1351 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctxHasFieldDictGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : string) (mc5 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__360, dtb__361) -> (match dtb__360 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__362; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__363 } -> (let nd_uscrut13 = ((Elab_dTypes.v_forceVal mc3) (((Elab_dTypes.v_varTypeValue mc2) mc1) dtb__363)) in (match nd_uscrut13 with
  | Core_dTerm.C_Value_VNeutral (dtb__364) -> (match dtb__364 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__365, dtb__366) -> (if (dtb__365 = v_hasFieldDictName) then (let nd_uscrut17 = dtb__366 in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__367, dtb__368) -> (match dtb__368 with
  | B_dData_dList.C_List__x58__x58_ (dtb__369, dtb__370) -> (match dtb__370 with
  | B_dData_dList.C_List__x58__x58_ (dtb__371, dtb__372) -> (let nd_uscrut27 = ((Elab_dTypes.v_forceVal mc3) dtb__367) in (match nd_uscrut27 with
  | Core_dTerm.C_Value_VNeutral (dtb__373) -> (match dtb__373 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__374, dtb__375) -> (match dtb__375 with
  | B_dData_dList.C_List__x58__x58_ (dtb__376, dtb__377) -> (match dtb__376 with
  | Core_dTerm.C_Value_VStr (dtb__378) -> (if (dtb__378 = mc4) then (match ((((Elab_dMeta.v_convEc mc3) (Elab_dTypes.v_ctxDepth mc2)) dtb__369) mc5) with
  | Base_dDiagnostic.C_Check_OkC (dtb__379) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TVar (dtb__362, mc1, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__371; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__379 }))
  | Base_dDiagnostic.C_Check_ErrC (dtb__380) -> ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
) else ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5))
  | _ -> ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5)
))
  | _ -> ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5)
)) else ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5))
  | _ -> ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5)
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1347 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctxHasFieldDict = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fname : string) (baseTy : Core_dTerm.t_Value) -> ((((((v_ctxHasFieldDictGo (ctx).Elab_dTypes.f_Ctx_ctxItems) 0) ctx) ec) fname) baseTy))

# 1379 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_hasFieldAccessFuel = (fun (_ufuel : int) (_uglobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (baseTerm : Core_dTerm.t_Term) (baseTy : Core_dTerm.t_Value) (fname : string) (sp : Base_dLoc.t_Span) -> (let nd_uscrut8 = ((Elab_dTypes.v_forceVal ec) baseTy) in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__381) -> (match dtb__381 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__382, dtb__383) -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["type "; dtb__382; " is not a record"]))
  | _ -> (let nd_uscrut10 = ((((v_ctxHasFieldDict ctx) ec) fname) baseTy) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__384) -> (match dtb__384 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__385; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__386; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__387 } -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let labelTerm = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldLabelName)), (Core_dTerm.C_Term_TStr (fname)), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)) in (let proj = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldGetFieldName)), labelTerm, Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), ((Core_dEval.v_quote d) baseTy), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), ((Core_dEval.v_quote d) dtb__386), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), dtb__385, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)), baseTerm, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__386; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__387 })))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["cannot resolve field "; fname; "; add a HasField (Field \""; fname; "\") constraint or a record type annotation"]))
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut9 = ((((v_ctxHasFieldDict ctx) ec) fname) baseTy) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> (match dtb__388 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__389; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__390; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__391 } -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let labelTerm = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldLabelName)), (Core_dTerm.C_Term_TStr (fname)), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)) in (let proj = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldGetFieldName)), labelTerm, Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), ((Core_dEval.v_quote d) baseTy), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), ((Core_dEval.v_quote d) dtb__390), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), dtb__389, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)), baseTerm, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__390; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__391 })))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["cannot resolve field "; fname; "; add a HasField (Field \""; fname; "\") constraint or a record type annotation"]))
  | _ -> failwith "DT: impossible branch"
))
)))

# 1650 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_listLitElems = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__392, dtb__393, dtb__394) -> (match dtb__392 with
  | Frontend_dAst.C_Expr_EVar (dtb__395, dtb__396) -> (match dtb__393 with
  | B_dData_dList.C_List__x58__x58_ (dtb__397, dtb__398) -> (match dtb__398 with
  | B_dData_dList.C_List__x58__x58_ (dtb__399, dtb__400) -> (match dtb__400 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut13 = (Frontend_dReserved.v_classify dtb__395) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__401) -> (match dtb__401 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((v_listLitConsTail dtb__397) dtb__399)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__402, dtb__403) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__402) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__404) -> (match dtb__404 with
  | Frontend_dReserved.C_Reserved_RsListNil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 1662 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_listLitConsTail = (fun (h : Frontend_dAst.t_Expr) (t : Frontend_dAst.t_Expr) -> (match (v_listLitElems t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__405) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (h, dtb__405))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1669 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_findCtorByShort = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__406, dtb__407) -> (if ((Frontend_dAst.v_ctorShortName (Elab_dTypes.v_dtCtorName dtb__406)) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__406)) else ((v_findCtorByShort mc0) dtb__407))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1675 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_litFamilyCtor = (fun (ec : Elab_dTypes.t_Ec) (fam : string) (short : string) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__408) -> ((v_findCtorByShort short) (Elab_dTypes.v_dtDataCtors dtb__408))
  | _ -> failwith "DT: impossible branch"
))

# 1682 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandListLitGo = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc3 : Base_dLoc.t_Span) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__409, dtb__410) -> ((Base_dCommon.v_bind ((((v_expandListLitGo mc0) mc1) dtb__410) mc3)) (fun (t : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, (Frontend_dAst.v_detachedNodeRef mc3))), (B_dData_dList.C_List__x58__x58_ (dtb__409, (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef mc3)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef mc3)))))
  | _ -> failwith "DT: impossible branch"
))

# 1693 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowAtParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__411, dtb__412, dtb__413) -> (match dtb__411 with
  | Frontend_dAst.C_Expr_EVar (dtb__414, dtb__415) -> (match dtb__412 with
  | B_dData_dList.C_List__x58__x58_ (dtb__416, dtb__417) -> (match dtb__417 with
  | B_dData_dList.C_List__x58__x58_ (dtb__418, dtb__419) -> (match dtb__419 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut13 = (Frontend_dReserved.v_classify dtb__414) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__420) -> (match dtb__420 with
  | Frontend_dReserved.C_Reserved_RsRowAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__416; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__418 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1700 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_appAtParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__421, dtb__422, dtb__423) -> (match dtb__421 with
  | Frontend_dAst.C_Expr_EVar (dtb__424, dtb__425) -> (match dtb__422 with
  | B_dData_dList.C_List__x58__x58_ (dtb__426, dtb__427) -> (match dtb__427 with
  | B_dData_dList.C_List__x58__x58_ (dtb__428, dtb__429) -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__424) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__430) -> (match dtb__430 with
  | Frontend_dReserved.C_Reserved_RsAppAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__426; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__428; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__429 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1718 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_applyExtra = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> (Frontend_dAst.C_Expr_EApp (mc0, mc1, (Frontend_dAst.v_exprRef mc0)))
))

# 1709 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryParts = (fun (e : Frontend_dAst.t_Expr) -> (match (v_rowAtParts e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__431) -> (B_dData_dMaybe.C_Maybe_Just (dtb__431))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut2 = (v_appAtParts e) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__432) -> (match dtb__432 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__433; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__434; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__435 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyExtra dtb__433) dtb__435); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__434 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 1723 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitLabel = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = (v_rowEntryParts e) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> e
  | B_dData_dMaybe.C_Maybe_Just (dtb__436) -> (match dtb__436 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__437; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__438 } -> dtb__437
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1729 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitNameArg = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = (v_rowEntryParts e) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__439) -> (match dtb__439 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__440; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__441 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__441))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1735 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitNameExpr = (fun (e : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (match (v_rowLitNameArg e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__442) -> dtb__442
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EStr (Base_dIntrinsics.v_effDefaultInstance, (Frontend_dAst.v_detachedNodeRef sp)))
  | _ -> failwith "DT: impossible branch"
))

# 1758 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_wrapRowEntry = (fun (e : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effNamedName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ (((v_rowLitNameExpr e) sp), (B_dData_dList.C_List__x58__x58_ ((v_rowLitLabel e), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef sp))))

# 1754 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowConsEntry = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Base_dLoc.t_Span) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__443, dtb__444, dtb__445) -> (match dtb__443 with
  | Frontend_dAst.C_Expr_EVar (dtb__446, dtb__447) -> (match dtb__444 with
  | B_dData_dList.C_List__x58__x58_ (dtb__448, dtb__449) -> (match dtb__449 with
  | B_dData_dList.C_List__x58__x58_ (dtb__450, dtb__451) -> (match dtb__451 with
  | B_dData_dList.C_List_Nil -> (if (dtb__446 = Base_dIntrinsics.v_effNamedName) then mc0 else ((v_wrapRowEntry mc0) mc1))
  | _ -> ((v_wrapRowEntry mc0) mc1)
)
  | _ -> ((v_wrapRowEntry mc0) mc1)
)
  | _ -> ((v_wrapRowEntry mc0) mc1)
)
  | _ -> ((v_wrapRowEntry mc0) mc1)
)
  | _ -> ((v_wrapRowEntry mc0) mc1)
))

# 1751 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowConsArgs = (fun (e : Frontend_dAst.t_Expr) (t : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (B_dData_dList.C_List__x58__x58_ (((v_rowConsEntry e) sp), (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil)))))

# 1741 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandRowListLitGo = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc3 : Base_dLoc.t_Span) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__452, dtb__453) -> ((Base_dCommon.v_bind ((((v_expandRowListLitGo mc0) mc1) dtb__453) mc3)) (fun (t : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, (Frontend_dAst.v_detachedNodeRef mc3))), (((v_rowConsArgs dtb__452) t) mc3), (Frontend_dAst.v_detachedNodeRef mc3)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef mc3)))))
  | _ -> failwith "DT: impossible branch"
))

# 1769 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstCtorOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__454, dtb__455) -> (match (((v_litFamilyCtor mc0) mc1) dtb__454) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__456) -> (B_dData_dMaybe.C_Maybe_Just (dtb__456))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_firstCtorOf mc0) mc1) dtb__455)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1766 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_litFamilyCons = (fun (ec : Elab_dTypes.t_Ec) (fam : string) -> (((v_firstCtorOf ec) fam) (B_dData_dList.C_List__x58__x58_ ("::", (B_dData_dList.C_List__x58__x58_ ("Cons", B_dData_dList.C_List_Nil))))))

# 1777 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_expandListLit = (fun (ec : Elab_dTypes.t_Ec) (fam : string) (elems : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fam = Base_dIntrinsics.v_effRowFamilyName) then (match (((v_litFamilyCtor ec) fam) "Nil") with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__457) -> (match ((v_litFamilyCons ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__458) -> ((((v_expandRowListLitGo (Elab_dTypes.v_dtCtorName dtb__457)) (Elab_dTypes.v_dtCtorName dtb__458)) elems) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (match (((v_litFamilyCtor ec) fam) "Nil") with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__459) -> (match ((v_litFamilyCons ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__460) -> ((((v_expandListLitGo (Elab_dTypes.v_dtCtorName dtb__459)) (Elab_dTypes.v_dtCtorName dtb__460)) elems) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1795 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_listLitFamily = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) -> (match ((Elab_dMeta.v_expectedFamilyOf ec) expected) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__461) -> dtb__461
  | B_dData_dMaybe.C_Maybe_Nothing -> Base_dIntrinsics.v_listFamilyName
  | _ -> failwith "DT: impossible branch"
))

# 1802 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_expandArgListLit = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (a : Frontend_dAst.t_Expr) -> (match (v_listLitElems a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__462) -> ((((v_expandListLit ec) ((v_listLitFamily ec) ((Elab_dTypes.v_forceVal ec) dom))) dtb__462) (Frontend_dAst.v_exprSpan a))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (a))
  | _ -> failwith "DT: impossible branch"
))

# 2050 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitTerm = (fun (n : int) -> (Core_dTerm.C_Term_TNat (n)))

# 2055 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitResult = (fun (sp : Base_dLoc.t_Span) (n : int) -> (if (n < 0) then ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_NatLiteralOutOfRange) else (Base_dDiagnostic.C_Check_OkC ((v_natLitTerm n)))))

# 2058 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natToIntTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("natToInt")), t, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)))

# 2061 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_intTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_intTypeName, B_dData_dList.C_List_Nil))))

# 2064 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_natTypeName, B_dData_dList.C_List_Nil))))

# 2068 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_floatTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_floatTypeName, B_dData_dList.C_List_Nil))))

# 2071 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isIntTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__463) -> (match dtb__463 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__464, dtb__465) -> (match dtb__465 with
  | B_dData_dList.C_List_Nil -> (dtb__464 = Base_dIntrinsics.v_intTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 2077 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNatTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__466) -> (match dtb__466 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__467, dtb__468) -> (match dtb__468 with
  | B_dData_dList.C_List_Nil -> (dtb__467 = Base_dIntrinsics.v_natTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 612 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitCaseFast = (fun (ec : Elab_dTypes.t_Ec) (scrutTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (if ((v_isNatTy ec) scrutTy) then (v_natLitCaseAlts alts) else false) then (v_natLitCaseHasCatchAll alts) else false))

# 2084 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isFloatTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__469) -> (match dtb__469 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__470, dtb__471) -> (match dtb__471 with
  | B_dData_dList.C_List_Nil -> (dtb__470 = Base_dIntrinsics.v_floatTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 1517 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_skipArithSpecForExpected = (fun (ec : Elab_dTypes.t_Ec) (name : string) (expected : Core_dTerm.t_Value) -> (match ((Elab_dDict.v_numMethodOpName ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__472) -> (if ((v_isIntTy ec) expected) then false else (if ((v_isNatTy ec) expected) then false else (if ((v_isFloatTy ec) expected) then false else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VMeta (dtb__473, dtb__474) -> false
  | _ -> true
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1534 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_skipArithSpecForHint = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__475) -> (((v_skipArithSpecForExpected mc0) mc1) dtb__475)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2091 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_coerceTerm = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (if (if ((v_isIntTy ec) expected) then ((v_isNatTy ec) actual) else false) then (B_dData_dMaybe.C_Maybe_Just ((v_natToIntTerm term))) else B_dData_dMaybe.C_Maybe_Nothing))

# 2096 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_coerceNatOperands = (fun (ec : Elab_dTypes.t_Ec) (aTy : Core_dTerm.t_Value) (bTy : Core_dTerm.t_Value) (aTerm : Core_dTerm.t_Term) (bTerm : Core_dTerm.t_Term) -> (if (if ((v_isNatTy ec) aTy) then ((v_isNatTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = v_intTyValue; B_dData_dTuple.f_Tuple2_t2_u1 = v_intTyValue }; B_dData_dTuple.f_Tuple3_t3_u1 = (v_natToIntTerm aTerm); B_dData_dTuple.f_Tuple3_t3_u2 = (v_natToIntTerm bTerm) })) else (if (if ((v_isNatTy ec) aTy) then ((v_isIntTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = v_intTyValue; B_dData_dTuple.f_Tuple2_t2_u1 = bTy }; B_dData_dTuple.f_Tuple3_t3_u1 = (v_natToIntTerm aTerm); B_dData_dTuple.f_Tuple3_t3_u2 = bTerm })) else (if (if ((v_isIntTy ec) aTy) then ((v_isNatTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = aTy; B_dData_dTuple.f_Tuple2_t2_u1 = v_intTyValue }; B_dData_dTuple.f_Tuple3_t3_u1 = aTerm; B_dData_dTuple.f_Tuple3_t3_u2 = (v_natToIntTerm bTerm) })) else B_dData_dMaybe.C_Maybe_Nothing))))

# 2114 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithOpNameOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) -> (if (mc1 = "+") then (B_dData_dMaybe.C_Maybe_Just ("+")) else (if (mc1 = "-") then (B_dData_dMaybe.C_Maybe_Just ("-")) else (if (mc1 = "*") then (B_dData_dMaybe.C_Maybe_Just ("*")) else (if (mc1 = "/") then (B_dData_dMaybe.C_Maybe_Just ("/")) else (if (Base_dLoc.v_containsDot mc1) then ((Elab_dDict.v_numMethodOpName mc0) mc1) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 2121 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithNatName = (fun (mc0 : string) -> (if (mc0 = "+") then "natAdd" else (if (mc0 = "-") then "natSub" else (if (mc0 = "*") then "natMul" else "natDiv"))))

# 2129 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stampAppSpan = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TApp (dtb__476, dtb__477, dtb__478, dtb__479) -> (Core_dTerm.C_Term_TApp (dtb__476, dtb__477, dtb__478, mc0))
  | _ -> mc1
))

# 2133 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_intApp2 = (fun (sp : Base_dLoc.t_Span) (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (name)), a, Core_dTerm.C_Rig_Rig1, sp)), b, Core_dTerm.C_Rig_Rig1, sp)))

# 2136 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natApp2 = (fun (sp : Base_dLoc.t_Span) (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((v_arithNatName name))), a, Core_dTerm.C_Rig_Rig1, sp)), b, Core_dTerm.C_Rig_Rig1, sp)))

# 2145 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithFloatName = (fun (mc0 : string) -> (if (mc0 = "+") then "bi_add_float" else (if (mc0 = "-") then "bi_sub_float" else (if (mc0 = "*") then "bi_mul_float" else "bi_div_float"))))

# 2141 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_floatApp2 = (fun (sp : Base_dLoc.t_Span) (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((v_arithFloatName name))), a, Core_dTerm.C_Rig_Rig1, sp)), b, Core_dTerm.C_Rig_Rig1, sp)))

# 2151 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isEIntExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__480, dtb__481) -> (B_dData_dMaybe.C_Maybe_Just (dtb__480))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2286 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_literalClassLower = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (className : string) (methodName : string) (lit : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let dictDom = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName className), (B_dData_dList.C_List__x58__x58_ (((Elab_dTypes.v_forceVal ec) expected), B_dData_dList.C_List_Nil)))))) in (let nd_uscrut9 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec) dictDom) sp) in (match nd_uscrut9 with
  | Base_dDiagnostic.C_Check_OkC (dtb__482) -> (match dtb__482 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__483; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__484 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (methodName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ (lit, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef sp))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__484 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__485) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 2296 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_exprFormName = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EFloat (dtb__486, dtb__487) -> "EFloat"
  | Frontend_dAst.C_Expr_EInterp (dtb__488, dtb__489) -> "EInterp"
  | Frontend_dAst.C_Expr_EDo (dtb__490, dtb__491) -> "EDo"
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__492, dtb__493, dtb__494) -> "ERecUpdate"
  | Frontend_dAst.C_Expr_ERecord (dtb__495, dtb__496, dtb__497) -> "ERecord"
  | Frontend_dAst.C_Expr_EField (dtb__498, dtb__499, dtb__500) -> "EField"
  | Frontend_dAst.C_Expr_ELet (dtb__501, dtb__502, dtb__503, dtb__504) -> "ELet"
  | Frontend_dAst.C_Expr_ECase (dtb__505, dtb__506, dtb__507) -> "ECase"
  | Frontend_dAst.C_Expr_EIf (dtb__508, dtb__509, dtb__510, dtb__511) -> "EIf"
  | Frontend_dAst.C_Expr_EPi (dtb__512, dtb__513, dtb__514, dtb__515, dtb__516, dtb__517) -> "EPi"
  | Frontend_dAst.C_Expr_EApp (dtb__518, dtb__519, dtb__520) -> "EApp"
  | Frontend_dAst.C_Expr_ELam (dtb__521, dtb__522, dtb__523) -> "ELam"
  | Frontend_dAst.C_Expr_EStr (dtb__524, dtb__525) -> "EStr"
  | Frontend_dAst.C_Expr_EInt (dtb__526, dtb__527) -> "EInt"
  | Frontend_dAst.C_Expr_EVar (dtb__528, dtb__529) -> "EVar"
  | _ -> failwith "DT: impossible branch"
))

# 2332 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueCandidateMatches = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (target : string) -> (let nd_uscrut5 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__530) -> (match dtb__530 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__531) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (dtb__531).Elab_dTypes.f_DtCtor_dtCtorType)) expected) with
  | Base_dDiagnostic.C_Check_OkC (dtb__532) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__533) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__534) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__534)) expected) with
  | Base_dDiagnostic.C_Check_OkC (dtb__535) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__536) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 2370 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripPiWithMetasFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec } else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__537, dtb__538, dtb__539, dtb__540, dtb__541) -> (let m = (Elab_dTypes.v_ecNext ec) in (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__542; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__543 } -> ((((v_stripPiWithMetasFuel (fuel - 1)) ctx) dtb__543) ((Core_dEval.v_applyClosure dtb__541) (Core_dTerm.C_Value_VMeta (m, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec }
)))

# 2367 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stripPiWithMetas = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_stripPiWithMetasFuel 64) ctx) ec) v))

# 2358 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueAppResultMatches = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (v : Core_dTerm.t_Value) -> (match (((v_stripPiWithMetas ctx) ec) v) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__544; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__545 } -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl dtb__545)) (Elab_dTypes.v_ecSolsP dtb__545)) (Elab_dTypes.v_ctxDepth ctx)) dtb__544) expected) with
  | Base_dDiagnostic.C_Check_OkC (dtb__546) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__547) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2349 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueAppCandidateMatches = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (target : string) -> (let nd_uscrut5 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__548) -> (match dtb__548 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__549) -> ((((v_overValueAppResultMatches ctx) ec) expected) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (dtb__549).Elab_dTypes.f_DtCtor_dtCtorType))
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__550) -> ((((v_overValueAppResultMatches ctx) ec) expected) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__550))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 2387 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripImplicitPisFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__551, dtb__552, dtb__553, dtb__554, dtb__555) -> (if dtb__552 then (let m = (Elab_dTypes.v_ecNext ec) in (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__556; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__557 } -> ((((v_stripImplicitPisFuel (fuel - 1)) ctx) dtb__557) ((Core_dEval.v_applyClosure dtb__555) (Core_dTerm.C_Value_VMeta (m, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__554; B_dData_dTuple.f_Tuple2_t2_u1 = ec })))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 2384 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stripImplicitPis = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_stripImplicitPisFuel 64) ctx) ec) v))

# 2426 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_selectByBools = (fun (mc0 : string B_dData_dList.t_List) (mc1 : bool B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__558, dtb__559) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> ((v_selectByBools dtb__559) B_dData_dList.C_List_Nil)
  | B_dData_dList.C_List__x58__x58_ (dtb__560, dtb__561) -> (if dtb__560 then (B_dData_dList.C_List__x58__x58_ (dtb__558, ((v_selectByBools dtb__559) dtb__561))) else ((v_selectByBools dtb__559) dtb__561))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2451 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverValueTarget = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (short : string) (targets : string B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let nd_uscrut7 = ((B_dData_dList.v_filter ((((v_overValueCandidateMatches globals) ctx) ec) expected)) targets) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__562, dtb__563) -> (match dtb__563 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__562))
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)))

# 2757 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_patHasOverCtor = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__564, dtb__565, dtb__566) -> (v_anyFieldHasOverCtor dtb__565)
  | Frontend_dAst.C_Pat_PAs (dtb__567, dtb__568, dtb__569) -> (v_patHasOverCtor dtb__568)
  | Frontend_dAst.C_Pat_PCon (dtb__570, dtb__571, dtb__572) -> (if (Frontend_dReserved.v_isInternalSyntaxName dtb__570) then true else (v_anyPatHasOverCtor dtb__571))
  | _ -> false
))
# 2765 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_anyPatHasOverCtor = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__573, dtb__574) -> (if (v_patHasOverCtor dtb__573) then true else (v_anyPatHasOverCtor dtb__574))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 2770 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_anyFieldHasOverCtor = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__575, dtb__576) -> (match dtb__575 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__577; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__578 } -> (if (v_patHasOverCtor dtb__578) then true else (v_anyFieldHasOverCtor dtb__576))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2775 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_clausesHaveOverCtor = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__579, dtb__580) -> (match dtb__579 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__581; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__582 } -> (if (v_anyPatHasOverCtor dtb__581) then true else (v_clausesHaveOverCtor dtb__580))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2834 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstDomExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__583, dtb__584, dtb__585) -> (match dtb__583 with
  | Frontend_dAst.C_Expr_EVar (dtb__586, dtb__587) -> (if (dtb__586 = "->") then (match dtb__584 with
  | B_dData_dList.C_List__x58__x58_ (dtb__588, dtb__589) -> (B_dData_dMaybe.C_Maybe_Just (dtb__588))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EPi (dtb__590, dtb__591, dtb__592, dtb__593, dtb__594, dtb__595) -> (if dtb__591 then (v_firstDomExpr dtb__594) else (B_dData_dMaybe.C_Maybe_Just (dtb__593)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2839 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNatDomExpr = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__596) -> (match dtb__596 with
  | Frontend_dAst.C_Expr_EVar (dtb__597, dtb__598) -> (if (if (dtb__597 = "Nat") then true else (dtb__597 = "Nat.Nat")) then true else (dtb__597 = "Base.Data.Nat.Nat"))
  | _ -> false
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2830 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_sigStartsNat = (fun (mc0 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__599) -> (v_isNatDomExpr (v_firstDomExpr (dtb__599).Frontend_dAst.f_BindingSig_sigType))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2864 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_pairsToBindings = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__600, dtb__601) -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (B_dData_dTuple_dOps.v_firstOf dtb__600); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal ((B_dData_dTuple_dOps.v_secondOf dtb__600))); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty) }, (v_pairsToBindings dtb__601)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2870 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_altsToPairs = (fun (mc0 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__602, dtb__603) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__602).Frontend_dAst.f_Alt_altPat; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__602).Frontend_dAst.f_Alt_altBody }, (v_altsToPairs dtb__603)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 988 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprWith = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) (headMode : bool) (nameArg : Frontend_dAst.t_Expr) -> (let nd_uscrut6 = (v_handleOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__604) -> (match dtb__604 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__605; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__606; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__607 } -> (let nd_uscrut15 = dtb__607 in (match nd_uscrut15 with
  | Frontend_dAst.C_Expr_ELam (dtb__608, dtb__609, dtb__610) -> (match dtb__608 with
  | B_dData_dList.C_List__x58__x58_ (dtb__611, dtb__612) -> (match dtb__612 with
  | B_dData_dList.C_List__x58__x58_ (dtb__613, dtb__614) -> (match dtb__609 with
  | Frontend_dAst.C_Expr_ECase (dtb__615, dtb__616, dtb__617) -> ((Base_dCommon.v_bind ((v_handleClauseFamilies ec) (v_altsToPairs dtb__616))) (fun (fam : string) -> (let nd_uscrut29 = (v_perfFamilyOfCanonical fam) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__618) -> (match dtb__618 with
  | C_PerfFamily_PerfFamily (dtb__619, dtb__620, dtb__621) -> ((Base_dCommon.v_bind ((((v_opFamilyArityOf globals) ec) dtb__619) (Frontend_dAst.v_nodeRefSpan sp))) (fun (k : int) -> (Base_dDiagnostic.C_Check_OkC (((((((((v_handleCall headMode) nameArg) dtb__619) k) dtb__605) dtb__606) dtb__607) sp)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan sp)) (Base_dErrorCatalog_dElab.C_TcError_HandleFamilyUnsupported (fam))) fam)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (Base_dDiagnostic.v_icInternal "malformed handle marker")
)
  | _ -> (Base_dDiagnostic.v_icInternal "malformed handle marker")
)
  | _ -> (Base_dDiagnostic.v_icInternal "malformed handle marker")
)
  | _ -> (Base_dDiagnostic.v_icInternal "malformed handle marker")
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "handle marker expected")
  | _ -> failwith "DT: impossible branch"
)))

# 1004 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExpr = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_handleCallExprWith globals) ec) expr) sp) false) (Frontend_dAst.C_Expr_EVar ("_", sp))))

# 1008 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprAt = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_handleCallExprWith globals) ec) expr) sp) true) (Frontend_dAst.C_Expr_EStr (Base_dIntrinsics.v_effDefaultInstance, sp))))

# 1013 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprAtHole = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_handleCallExprWith globals) ec) expr) sp) true) (Frontend_dAst.C_Expr_EVar ("_", sp))))

# 1037 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCandidateCall = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_Expr) (mc3 : Frontend_dAst.t_NodeRef) (mc4 : t_HandleCandidate) -> (match mc4 with
  | C_HandleCandidate_HandleRowRem -> ((((v_handleCallExpr mc0) mc1) mc2) mc3)
  | C_HandleCandidate_HandleAtHole -> ((((v_handleCallExprAtHole mc0) mc1) mc2) mc3)
  | C_HandleCandidate_HandleAtDefault -> ((((v_handleCallExprAt mc0) mc1) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
))

# 2874 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_localClausesToPairs = (fun (mc0 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__622, dtb__623) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__622).Frontend_dAst.f_LocalClause_lcPats; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__622).Frontend_dAst.f_LocalClause_lcBody }, (v_localClausesToPairs dtb__623)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2779 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandLocalFunsF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.C_Check_OkC (e)) else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__624, dtb__625) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__624, dtb__625))))
  | Frontend_dAst.C_Expr_EInt (dtb__626, dtb__627) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__626, dtb__627))))
  | Frontend_dAst.C_Expr_EStr (dtb__628, dtb__629) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__628, dtb__629))))
  | Frontend_dAst.C_Expr_EFloat (dtb__630, dtb__631) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__630, dtb__631))))
  | Frontend_dAst.C_Expr_ELam (dtb__632, dtb__633, dtb__634) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__633)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__632, b2, dtb__634))))))
  | Frontend_dAst.C_Expr_EApp (dtb__635, dtb__636, dtb__637) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__635)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandLocalFunsF (fuel - 1)) ec)) dtb__636)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__637))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__638, dtb__639, dtb__640, dtb__641, dtb__642, dtb__643) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__641)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__642)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__638, dtb__639, dtb__640, dom2, cod2, dtb__643))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__644, dtb__645, dtb__646, dtb__647) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandBindingF (fuel - 1)) ec)) dtb__644)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__645)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (binds2, body2, dtb__646, dtb__647))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__648, dtb__649, dtb__650) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__648)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandAltF (fuel - 1)) ec)) dtb__649)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__650))))))))
  | Frontend_dAst.C_Expr_EIf (dtb__651, dtb__652, dtb__653, dtb__654) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__651)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__652)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__653)) (fun (el2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, el2, dtb__654))))))))))
  | Frontend_dAst.C_Expr_EField (dtb__655, dtb__656, dtb__657) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__655)) (fun (base2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EField (base2, dtb__656, dtb__657))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__658, dtb__659, dtb__660) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (fun (fv : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (B_dData_dTuple_dOps.v_secondOf (Obj.magic fv)))) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic fv)); B_dData_dTuple.f_Tuple2_t2_u1 = v2 })))))) dtb__659)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (dtb__658, fields2, dtb__660))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__661, dtb__662, dtb__663) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__661)) (fun (base2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (fun (fv : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (B_dData_dTuple_dOps.v_secondOf (Obj.magic fv)))) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic fv)); B_dData_dTuple.f_Tuple2_t2_u1 = v2 })))))) dtb__662)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (base2, fields2, dtb__663))))))))
  | Frontend_dAst.C_Expr_EDo (dtb__664, dtb__665) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandDoStmtF (fuel - 1)) ec)) dtb__664)) (fun (stmts2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (stmts2, dtb__665))))))
  | Frontend_dAst.C_Expr_EInterp (dtb__666, dtb__667) -> (Base_dDiagnostic.C_Check_OkC (e))
  | _ -> failwith "DT: impossible branch"
)))
# 2801 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandBindingF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind (((v_expandBindingValueF (fuel - 1)) ec) b)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ b with Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (e2)) })))))
# 2812 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandBindingValueF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__668) -> (((v_expandLocalFunsF (fuel - 1)) ec) dtb__668)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__669) -> (let pairs = (v_localClausesToPairs dtb__669) in (if (v_clausesHaveOverCtor pairs) then ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan (b).Frontend_dAst.f_Binding_bindRef)) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousCtor ("constructor pattern", "local function needs an explicit signature"))) "constructor pattern") "local function needs an explicit signature") else (if (if (Elab_dMatch.v_allPIntFirstCol pairs) then (v_sigStartsNat (b).Frontend_dAst.f_Binding_bindSig) else false) then (let missing = (if (Elab_dMatch.v_firstPIntHasZero pairs) then (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natSuccCtor) else (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natZeroCtor)) in (((Base_dErrorCatalog_dElab.v_tcErr1 (Elab_dMatch.v_firstPatSpan pairs)) (Base_dErrorCatalog_dElab.C_TcError_NotExhaustive (missing))) missing)) else ((Elab_dMatch.v_multiToExpr (Elab_dMeta.v_ctorFamilyTable ec)) pairs))))
  | _ -> failwith "DT: impossible branch"
))
# 2846 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandAltF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (alt : Frontend_dAst.t_Alt) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (alt).Frontend_dAst.f_Alt_altBody)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ alt with Frontend_dAst.f_Alt_altBody = b2 })))))
# 2852 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandDoStmtF = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_DoStmt) -> (match mc2 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__670, dtb__671) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandBindingF (mc0 - 1)) mc1)) dtb__670)) (fun (b2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (b2, dtb__671))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__672, dtb__673) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (mc0 - 1)) mc1) dtb__672)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (v2, dtb__673))))))
  | Frontend_dAst.C_DoStmt_DBind (dtb__674, dtb__675, dtb__676) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (mc0 - 1)) mc1) dtb__675)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (dtb__674, v2, dtb__676))))))
  | _ -> failwith "DT: impossible branch"
))

# 2886 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindingToExpr = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind (((v_expandBindingValueF (fuel - 1)) ec) b)) (fun (value : Frontend_dAst.t_Expr) -> (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__677) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsAscribe), (dtb__677).Frontend_dAst.f_BindingSig_sigRef)), (B_dData_dList.C_List__x58__x58_ (value, (B_dData_dList.C_List__x58__x58_ ((dtb__677).Frontend_dAst.f_BindingSig_sigType, B_dData_dList.C_List_Nil)))), (dtb__677).Frontend_dAst.f_BindingSig_sigRef))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (value))
  | _ -> failwith "DT: impossible branch"
))))

# 2879 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_letBindsToPairs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__678, dtb__679) -> ((Base_dCommon.v_bind (((v_bindingToExpr mc0) mc1) dtb__678)) (fun (e : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (mc0 - 1)) mc1) dtb__679)) (fun (r : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__678).Frontend_dAst.f_Binding_bindPat; B_dData_dTuple.f_Tuple2_t2_u1 = e }, r))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 3031 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripPisWithMetas = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__680, dtb__681, dtb__682, dtb__683, dtb__684) -> (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__685; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__686 } -> ((((v_stripPisWithMetas (fuel - 1)) ctx) dtb__686) ((Core_dEval.v_applyClosure dtb__684) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__685)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
)))

# 3046 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isMetaHeadedValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VMeta (dtb__687, dtb__688) -> true
  | _ -> false
))

# 3053 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isRigidHeadValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VFloat (dtb__689) -> false
  | Core_dTerm.C_Value_VIf (dtb__690, dtb__691, dtb__692) -> false
  | Core_dTerm.C_Value_VBool (dtb__693) -> false
  | Core_dTerm.C_Value_VStr (dtb__694) -> false
  | Core_dTerm.C_Value_VNat (dtb__695) -> false
  | Core_dTerm.C_Value_VInt (dtb__696) -> false
  | Core_dTerm.C_Value_VProj (dtb__697, dtb__698, dtb__699, dtb__700, dtb__701) -> false
  | Core_dTerm.C_Value_VCase (dtb__702, dtb__703) -> false
  | Core_dTerm.C_Value_VApp (dtb__704, dtb__705) -> false
  | Core_dTerm.C_Value_VMeta (dtb__706, dtb__707) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__708) -> (match dtb__708 with
  | Core_dTerm.C_Neutral_NVar (dtb__709, dtb__710, dtb__711) -> true
  | Core_dTerm.C_Neutral_NGlobal (dtb__712, dtb__713) -> true
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VLam (dtb__714, dtb__715, dtb__716) -> false
  | Core_dTerm.C_Value_VPi (dtb__717, dtb__718, dtb__719, dtb__720, dtb__721) -> false
  | Core_dTerm.C_Value_VType (dtb__722) -> false
  | Core_dTerm.C_Value_VCon (dtb__723, dtb__724) -> true
  | _ -> failwith "DT: impossible branch"
)))

# 3077 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_remainingExplicitPis = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then 0 else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__725, dtb__726, dtb__727, dtb__728, dtb__729) -> (let v2 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__725, (Elab_dTypes.v_ctxDepth ctx), B_dData_dList.C_List_Nil)))) in (let rest = ((((v_remainingExplicitPis (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__729) v2)) in (if dtb__726 then rest else (rest + 1))))
  | _ -> (let nd_uscrut4 = ((Elab_dMeta.v_linFunArgs ec) v) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__730) -> (match dtb__730 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__731; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__732 } -> (1 + ((((v_remainingExplicitPis (fuel - 1)) ctx) ec) dtb__732))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)))

# 3098 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_tryUseHint = (fun (ctx : Elab_dTypes.t_Ctx) (expected : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) (piTy : Core_dTerm.t_Value) -> (let nd_uscrut4 = ((((v_stripPisWithMetas 64) ctx) ec) piTy) in (match nd_uscrut4 with
  | Base_dDiagnostic.C_Check_OkC (dtb__733) -> (match dtb__733 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__734; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__735 } -> (let forcedRes = ((Elab_dTypes.v_forceVal dtb__735) dtb__734) in (if ((v_isMetaHeadedValue dtb__735) forcedRes) then (if ((v_isRigidHeadValue dtb__735) expected) then (match ((((Elab_dMeta.v_convEc dtb__735) (Elab_dTypes.v_ctxDepth ctx)) expected) forcedRes) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__736) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiagnostic.C_Check_OkC (dtb__737) -> (B_dData_dMaybe.C_Maybe_Just (dtb__737))
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__738) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 3145 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_effRowAndResult = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__739) -> (match dtb__739 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__740, dtb__741) -> (match dtb__741 with
  | B_dData_dList.C_List__x58__x58_ (dtb__742, dtb__743) -> (match dtb__743 with
  | B_dData_dList.C_List__x58__x58_ (dtb__744, dtb__745) -> (if (dtb__740 = Base_dIntrinsics.v_effTypeName) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__742; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__744 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3151 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_effRowOfValue = (fun (v : Core_dTerm.t_Value) -> (match (v_effRowAndResult v) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__746) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__746)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3158 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNilRowValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VCon (dtb__747, dtb__748) -> (dtb__747 = Base_dIntrinsics.v_effRowNilCtor)
  | _ -> false
))

# 3165 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryLabelTail = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VCon (dtb__749, dtb__750) -> (if (dtb__749 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut3 = dtb__750 in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__751, dtb__752) -> (match dtb__752 with
  | B_dData_dList.C_List__x58__x58_ (dtb__753, dtb__754) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__751; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__753 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3176 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_shortGlobalName = (fun (g : string) -> (Base_dLoc.v_lastSeg g))

# 3186 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_labelHeadArgs = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__755, dtb__756) -> ((v_labelHeadArgs (String.concat "" [mc0; " "; ((Core_dEval.v_showValueAt 6) dtb__755)])) dtb__756)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 3180 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLabelText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__757) -> (match dtb__757 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__758, dtb__759) -> ((v_labelHeadArgs (v_shortGlobalName dtb__758)) dtb__759)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)))

# 3191 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowNameText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VStr (dtb__760) -> dtb__760
  | _ -> ((Core_dEval.v_showValueAt 6) v)
))

# 3198 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryText = (fun (ec : Elab_dTypes.t_Ec) (n : Core_dTerm.t_Value) (h : Core_dTerm.t_Value) -> (if (((v_rowNameText ec) n) = "default") then ((v_rowLabelText ec) h) else (String.concat "" [((v_rowLabelText ec) h); "@"; ((v_rowNameText ec) n)])))

# 3206 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_namedLabelParts = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__761) -> (match dtb__761 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__762, dtb__763) -> (if (dtb__762 = Base_dIntrinsics.v_effNamedName) then (let nd_uscrut6 = dtb__763 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__764, dtb__765) -> (match dtb__765 with
  | B_dData_dList.C_List__x58__x58_ (dtb__766, dtb__767) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__764; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__766 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 3218 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryTextOf = (fun (ec : Elab_dTypes.t_Ec) (label : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((v_namedLabelParts ec) label) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_rowLabelText ec) label)
  | B_dData_dMaybe.C_Maybe_Just (dtb__768) -> (match dtb__768 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__769; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__770 } -> (((v_rowEntryText ec) dtb__769) dtb__770)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 3225 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowEffectLabels = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (row : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) row) with
  | Core_dTerm.C_Value_VCon (dtb__771, dtb__772) -> (if (dtb__771 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) else (if (dtb__771 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut5 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__771, dtb__772))) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__773) -> (match dtb__773 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__774; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__775 } -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) dtb__774) then B_dData_dMaybe.C_Maybe_Nothing else (match (((v_rowEffectLabels (fuel - 1)) ec) dtb__775) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__776) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (((v_rowEntryTextOf ec) dtb__774), dtb__776))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 3251 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowNonDefaultHostEntries = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (row : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match ((Elab_dTypes.v_forceVal ec) row) with
  | Core_dTerm.C_Value_VCon (dtb__777, dtb__778) -> (if (dtb__777 = Base_dIntrinsics.v_effRowNilCtor) then B_dData_dList.C_List_Nil else (if (dtb__777 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut5 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__777, dtb__778))) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__779) -> (match dtb__779 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__780; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__781 } -> (let rest = (((v_rowNonDefaultHostEntries (fuel - 1)) ec) dtb__781) in (let nd_uscrut13 = ((v_namedLabelParts ec) dtb__780) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> rest
  | B_dData_dMaybe.C_Maybe_Just (dtb__782) -> (match dtb__782 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__783; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__784 } -> (let nd_uscrut20 = ((Elab_dTypes.v_forceVal ec) dtb__784) in (match nd_uscrut20 with
  | Core_dTerm.C_Value_VNeutral (dtb__785) -> (match dtb__785 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__786, dtb__787) -> (if (Base_dIntrinsics.v_isBuiltinEffectTag dtb__786) then (if (((v_rowNameText ec) dtb__783) = "default") then rest else (B_dData_dList.C_List__x58__x58_ ((((v_rowEntryText ec) dtb__783) dtb__784), rest))) else rest)
  | _ -> rest
)
  | _ -> rest
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
)))

# 3277 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_joinEffectLabels = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__788, dtb__789) -> (match dtb__789 with
  | B_dData_dList.C_List_Nil -> dtb__788
  | _ -> (String.concat "" [dtb__788; ", "; (v_joinEffectLabels dtb__789)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 3285 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_unhandledEffectLabel = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) -> (match (v_effRowOfValue ((Elab_dTypes.v_forceVal ec) expected)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__790) -> (if ((v_isNilRowValue ec) dtb__790) then (match (v_effRowOfValue ((Elab_dTypes.v_forceVal ec) actual)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__791) -> (match (((v_rowEffectLabels 64) ec) dtb__791) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__792) -> (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) dtb__792) B_dData_dList.C_List_Nil) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb__792)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 3307 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_sameLabelValue = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (let defs = (Elab_dTypes.v_ecDefTbl ec) in (let sols = (Elab_dTypes.v_ecSolsP ec) in (let fa = ((((Core_dEval.v_forceLabelArgs defs) sols) Core_dTerm.v_defaultFuel) a) in (let fb = ((((Core_dEval.v_forceLabelArgs defs) sols) Core_dTerm.v_defaultFuel) b) in (let nd_uscrut7 = (((Core_dEval.v_valueEqFuel Core_dTerm.v_defaultFuel) fa) fb) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__793) -> (if dtb__793 then true else false)
  | _ -> false
)))))))

# 3318 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowContainsValue = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (expected : Core_dTerm.t_Value) (label : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VCon (dtb__794, dtb__795) -> (if (dtb__794 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut6 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__794, dtb__795))) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__796) -> (match dtb__796 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__797; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__798 } -> (if (((v_sameLabelValue ec) label) dtb__797) then true else ((((v_rowContainsValue ec) (fuel - 1)) ((Elab_dTypes.v_forceVal ec) dtb__798)) label))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false)
  | _ -> false
)))

# 3333 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowSubValue = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (actual : Core_dTerm.t_Value) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) actual) with
  | Core_dTerm.C_Value_VCon (dtb__799, dtb__800) -> (if (dtb__799 = Base_dIntrinsics.v_effRowNilCtor) then true else (if (dtb__799 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut6 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__799, dtb__800))) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__801) -> (match dtb__801 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__802; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__803 } -> (if ((((v_rowContainsValue ec) (fuel - 1)) expected) dtb__802) then ((((v_rowSubValue ec) (fuel - 1)) ((Elab_dTypes.v_forceVal ec) dtb__803)) expected) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false))
  | _ -> false
)))

# 3397 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_weakenLabelTerm = (fun (d : int) (label : Core_dTerm.t_Value) (tailF : Core_dTerm.t_Value) (result : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_effWeakenName)), ((Core_dEval.v_quote d) label), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), ((Core_dEval.v_quote d) tailF), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), ((Core_dEval.v_quote d) result), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), term, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)))

# 3353 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_tryEffLift = (fun (ctx : Elab_dTypes.t_Ctx) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (match (((Elab_dMeta.v_globalsLookup Base_dIntrinsics.v_effWeakenName) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__804) -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (match (v_effRowAndResult ((Elab_dTypes.v_forceVal ec) expected)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__805) -> (let nd_uscrut11 = (v_rowEntryLabelTail ((Elab_dTypes.v_forceVal ec) (B_dData_dTuple_dOps.v_firstOf dtb__805))) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__806) -> (match dtb__806 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__807; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__808 } -> (let tailF = ((Elab_dTypes.v_forceVal ec) dtb__808) in (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) tailF) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_effRowAndResult ((Elab_dTypes.v_forceVal ec) actual)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__809) -> (match ((((Elab_dMeta.v_convEc ec) d) (B_dData_dTuple_dOps.v_secondOf dtb__805)) (B_dData_dTuple_dOps.v_secondOf dtb__809)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__810) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiagnostic.C_Check_OkC (dtb__811) -> (let actualRow = (B_dData_dTuple_dOps.v_firstOf dtb__809) in (if ((((v_rowSubValue dtb__811) 64) actualRow) (B_dData_dTuple_dOps.v_firstOf dtb__805)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = term; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__811 })) else (if ((v_isNilRowValue dtb__811) actualRow) then (match (((Elab_dMeta.v_globalsLookup Base_dIntrinsics.v_effRaiseName) globals) dtb__811) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__812) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_effRaiseName)), ((Core_dEval.v_quote d) (B_dData_dTuple_dOps.v_firstOf dtb__805)), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), ((Core_dEval.v_quote d) (B_dData_dTuple_dOps.v_secondOf dtb__805)), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), term, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__811 }))
  | _ -> failwith "DT: impossible branch"
) else (match ((((Elab_dMeta.v_convEc dtb__811) d) actualRow) tailF) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__813) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiagnostic.C_Check_OkC (dtb__814) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((((v_weakenLabelTerm d) dtb__807) tailF) (B_dData_dTuple_dOps.v_secondOf dtb__805)) term); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__814 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 3535 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_typeHeadTerm = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__815) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__815) then (Core_dTerm.C_Term_TRecord (name, B_dData_dList.C_List_Nil)) else (Core_dTerm.C_Term_TGlobal (name)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (name))
  | _ -> failwith "DT: impossible branch"
))

# 3542 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_typeAppTerm = (fun (ec : Elab_dTypes.t_Ec) (name : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__816) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__816) then (Core_dTerm.C_Term_TRecord (name, args)) else ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (name))) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (name))) args)
  | _ -> failwith "DT: impossible branch"
))

# 3865 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strFromIntTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("strFromInt")), t, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)))

# 3869 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strFromFloatTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("strFromFloat")), t, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)))

# 3872 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_strTypeName, B_dData_dList.C_List_Nil))))

# 3875 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isStringTyValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__817) -> (match dtb__817 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__818, dtb__819) -> (match dtb__819 with
  | B_dData_dList.C_List_Nil -> (dtb__818 = Base_dIntrinsics.v_strTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 3957 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorSpineOfType = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TGlobal (dtb__820) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__820; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | Core_dTerm.C_Term_TRecord (dtb__821, dtb__822) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__821; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__822) }
  | Core_dTerm.C_Term_TApp (dtb__823, dtb__824, dtb__825, dtb__826) -> (match (v_ctorSpineOfType dtb__823) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__827; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__828 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__827; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__828) (B_dData_dList.C_List__x58__x58_ (dtb__824, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 3953 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorResultArgs = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__829, dtb__830, dtb__831, dtb__832, dtb__833) -> (v_ctorResultArgs dtb__833)
  | _ -> (B_dData_dTuple_dOps.v_secondOf (v_ctorSpineOfType mc0))
))

# 3965 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_dropPis = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__834, dtb__835, dtb__836, dtb__837, dtb__838) -> (v_dropPis dtb__838)
  | _ -> mc0
))

# 3969 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_identityArgs = (fun (mc0 : int) (mc1 : int) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__839, dtb__840) -> (match dtb__839 with
  | Core_dTerm.C_Term_TVar (dtb__841, dtb__842, dtb__843) -> (if (dtb__842 = ((mc1 - 1) - mc0)) then (((v_identityArgs (mc0 + 1)) mc1) dtb__840) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 3979 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorIdentitySpine = (fun (fam : string) (ctor : Elab_dTypes.t_DtCtor) -> (let k = (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope ctor)) in (let args = (v_ctorResultArgs (Elab_dTypes.v_dtCtorType ctor)) in (match (v_ctorSpineOfType (v_dropPis (Elab_dTypes.v_dtCtorType ctor))) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__844; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__845 } -> (if (dtb__844 = fam) then (if ((B_dData_dList.v_length args) > 0) then (if ((B_dData_dList.v_length args) <= k) then (((v_identityArgs 0) k) args) else false) else false) else false)
  | _ -> failwith "DT: impossible branch"
))))

# 3995 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_takeRigsGo = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__846, dtb__847) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__846), ((v_takeRigsGo (mc0 - 1)) dtb__847))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3992 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_takeRigs = (fun (n : int) (bs : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_takeRigsGo n) bs))

# 4013 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorFamilyArgsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) (mc3 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc4 : int) (mc5 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__848, dtb__849) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__850, dtb__851) -> (match ((Elab_dTypes.v_forceVal mc0) mc1) with
  | Core_dTerm.C_Value_VPi (dtb__852, dtb__853, dtb__854, dtb__855, dtb__856) -> (if dtb__853 then ((((((v_ctorFamilyArgsGo mc0) ((Core_dEval.v_applyClosure dtb__856) dtb__848)) dtb__849) dtb__851) mc4) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote mc4) dtb__848); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__850 }, mc5))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple3_t3_u1 = mc1; B_dData_dTuple.f_Tuple3_t3_u2 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 3999 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorFamilyArgs = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ctor : Elab_dTypes.t_DtCtor) (expected : Core_dTerm.t_Value) -> (let fam = (Elab_dTypes.v_dtCtorFamily ctor) in (if ((v_ctorIdentitySpine fam) ctor) then (let nd_uscrut5 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut5 with
  | Core_dTerm.C_Value_VNeutral (dtb__857) -> (match dtb__857 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__858, dtb__859) -> (let arity = (B_dData_dList.v_length (v_ctorResultArgs (Elab_dTypes.v_dtCtorType ctor))) in (if (dtb__858 = fam) then (if ((B_dData_dList.v_length dtb__859) = arity) then ((((((v_ctorFamilyArgsGo ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType ctor))) dtb__859) ((v_takeRigs arity) (Elab_dTypes.v_dtCtorTelescope ctor))) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 4031 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverPatFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat) -> (let dtnat__860 = mc0 in (if (dtnat__860 = 0) then (Base_dDiagnostic.v_icFuel "pattern resolve") else (let dtb__861 = (dtnat__860 - 1) in (match mc4 with
  | Frontend_dAst.C_Pat_PCon (dtb__862, dtb__863, dtb__864) -> (let nd_uscrut9 = (Frontend_dReserved.v_classify dtb__862) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__865) -> (match dtb__865 with
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__866, dtb__867) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor mc1) (Frontend_dAst.v_nodeRefSpan dtb__864)) (B_dData_dMaybe.C_Maybe_Just (mc3))) dtb__866) dtb__867)) (fun (target : string) -> (((((((v_resolveCtorPatFuel dtb__861) mc1) mc2) mc3) target) dtb__863) (Frontend_dAst.v_nodeRefSpan dtb__864))))
  | Frontend_dReserved.C_Reserved_RsListCons -> (match ((v_litFamilyCons mc1) ((v_listLitFamily mc1) mc3)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__868) -> (((((((v_resolveCtorPatFuel dtb__861) mc1) mc2) mc3) (Elab_dTypes.v_dtCtorName dtb__868)) dtb__863) (Frontend_dAst.v_nodeRefSpan dtb__864))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("__list_literal__", dtb__863, dtb__864)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dReserved.C_Reserved_RsListNil -> (match (((v_litFamilyCtor mc1) ((v_listLitFamily mc1) mc3)) "Nil") with
  | B_dData_dMaybe.C_Maybe_Just (dtb__869) -> (((((((v_resolveCtorPatFuel dtb__861) mc1) mc2) mc3) (Elab_dTypes.v_dtCtorName dtb__869)) dtb__863) (Frontend_dAst.v_nodeRefSpan dtb__864))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("__list_literal__", dtb__863, dtb__864)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((((((v_resolveCtorPatFuel dtb__861) mc1) mc2) mc3) dtb__862) dtb__863) (Frontend_dAst.v_nodeRefSpan dtb__864))
)
  | _ -> (((((((v_resolveCtorPatFuel dtb__861) mc1) mc2) mc3) dtb__862) dtb__863) (Frontend_dAst.v_nodeRefSpan dtb__864))
))
  | Frontend_dAst.C_Pat_PInt (dtb__870, dtb__871) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PAs (dtb__872, dtb__873, dtb__874) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PRecord (dtb__875, dtb__876, dtb__877) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PVar (dtb__878, dtb__879) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PWild (dtb__880) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PStr (dtb__881, dtb__882) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)))))
# 4058 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolveCtorPatFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : string) (mc5 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc6 : Base_dLoc.t_Span) -> (let dtnat__883 = mc0 in (if (dtnat__883 = 0) then (Base_dDiagnostic.v_icFuel "pattern resolve") else (let dtb__884 = (dtnat__883 - 1) in (match ((Elab_dMeta.v_dtCtorLookupEc mc1) mc4) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, mc5, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__885) -> (let nd_uscrut10 = ((((v_ctorFamilyArgs mc1) mc2) dtb__885) mc3) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__886) -> (match dtb__886 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__887; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__888; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__889 } -> ((Base_dCommon.v_bind (((((v_resolvePatArgsFuel dtb__884) dtb__889) mc2) dtb__888) mc5)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__890; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__891 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, dtb__890, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__891 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, mc5, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
# 4074 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolvePatArgsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__892 = mc0 in (if (dtnat__892 = 0) then (Base_dDiagnostic.v_icFuel "pattern resolve") else (let dtb__893 = (dtnat__892 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dList.C_List__x58__x58_ (dtb__894, dtb__895) -> (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__896, dtb__897, dtb__898, dtb__899, dtb__900) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__896, (Elab_dTypes.v_ctxDepth mc2), B_dData_dList.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__896) dtb__899) mc2) in (let ty2 = ((Core_dEval.v_applyClosure dtb__900) v) in (if dtb__897 then (((((v_resolvePatArgsFuel dtb__893) mc1) ctx2) ty2) (B_dData_dList.C_List__x58__x58_ (dtb__894, dtb__895))) else ((Base_dCommon.v_bind (((((v_resolveOverPatFuel dtb__893) mc1) mc2) dtb__899) dtb__894)) (fun (p : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__901; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__902 } -> ((Base_dCommon.v_bind (((((v_resolvePatArgsFuel dtb__893) dtb__902) ctx2) ty2) dtb__895)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__903; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__904 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__901, dtb__903)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__904 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
)
  | _ -> failwith "DT: impossible branch"
)))))

# 4106 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverAltsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let dtnat__905 = mc0 in (if (dtnat__905 = 0) then (Base_dDiagnostic.v_icFuel "pattern resolve") else (let dtb__906 = (dtnat__905 - 1) in (let nd_uscrut6 = mc4 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__907, dtb__908) -> (match dtb__907 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__909; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__910 } -> ((Base_dCommon.v_bind (((((v_resolveOverPatFuel (bi_natFromInt 512)) mc1) mc2) mc3) dtb__909)) (fun (p : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__911; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__912 } -> ((Base_dCommon.v_bind (((((v_resolveOverAltsGo dtb__906) dtb__912) mc2) mc3) dtb__908)) (fun (q : ((Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__913; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__914 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__911; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__910 }, dtb__913)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__914 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 4102 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverAlts = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_resolveOverAltsGo (bi_natFromInt 512)) ec) ctx) ty) alts))

# 4148 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveClausePatsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__915 = mc0 in (if (dtnat__915 = 0) then (Base_dDiagnostic.v_icFuel "pattern resolve") else (let dtb__916 = (dtnat__915 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dList.C_List__x58__x58_ (dtb__917, dtb__918) -> (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__919, dtb__920, dtb__921, dtb__922, dtb__923) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__919, (Elab_dTypes.v_ctxDepth mc2), B_dData_dList.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__919) dtb__922) mc2) in (let ty2 = ((Core_dEval.v_applyClosure dtb__923) v) in (if dtb__920 then (((((v_resolveClausePatsFuel dtb__916) mc1) ctx2) ty2) (B_dData_dList.C_List__x58__x58_ (dtb__917, dtb__918))) else ((Base_dCommon.v_bind (((((v_resolveOverPatFuel dtb__916) mc1) mc2) dtb__922) dtb__917)) (fun (q : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__924; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__925 } -> ((Base_dCommon.v_bind (((((v_resolveClausePatsFuel dtb__916) dtb__925) ctx2) ty2) dtb__918)) (fun (r : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__926; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__927 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__924, dtb__926)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__927 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
)
  | _ -> failwith "DT: impossible branch"
)))))

# 4130 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverFunPatsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let dtnat__928 = mc0 in (if (dtnat__928 = 0) then (Base_dDiagnostic.v_icFuel "pattern resolve") else (let dtb__929 = (dtnat__928 - 1) in (let nd_uscrut6 = mc4 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__930, dtb__931) -> (match dtb__930 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__932; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__933 } -> ((Base_dCommon.v_bind (((((v_resolveClausePatsFuel (bi_natFromInt 512)) mc1) mc2) mc3) dtb__932)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__934; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__935 } -> ((Base_dCommon.v_bind (((((v_resolveOverFunPatsGo dtb__929) dtb__935) mc2) mc3) dtb__931)) (fun (r : ((Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__936; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__937 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__934; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__933 }, dtb__936)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__937 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 4125 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverFunPats = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (expected : Core_dTerm.t_Value) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_resolveOverFunPatsGo (bi_natFromInt 512)) ec) ctx) expected) clauses))

# 4229 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doMarkerHead = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__938, dtb__939, dtb__940) -> (match dtb__938 with
  | Frontend_dAst.C_Expr_EVar (dtb__941, dtb__942) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__941) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__943) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 4252 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_decodeDoChain = (fun (fuel : int) (canonical : string) (acc : t_DoChainStep B_dData_dList.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut4 = expr in (match nd_uscrut4 with
  | Frontend_dAst.C_Expr_EApp (dtb__944, dtb__945, dtb__946) -> (match dtb__944 with
  | Frontend_dAst.C_Expr_EVar (dtb__947, dtb__948) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__947) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = expr }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__949) -> (if (canonical <> dtb__949) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut12 = dtb__945 in (match nd_uscrut12 with
  | B_dData_dList.C_List__x58__x58_ (dtb__950, dtb__951) -> (match dtb__951 with
  | B_dData_dList.C_List__x58__x58_ (dtb__952, dtb__953) -> (match dtb__952 with
  | Frontend_dAst.C_Expr_ELam (dtb__954, dtb__955, dtb__956) -> (match dtb__954 with
  | B_dData_dList.C_List__x58__x58_ (dtb__957, dtb__958) -> (match dtb__957 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__959; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__960 } -> (match dtb__958 with
  | B_dData_dList.C_List_Nil -> (match dtb__953 with
  | B_dData_dList.C_List_Nil -> ((((v_decodeDoChain (fuel - 1)) dtb__949) (B_dData_dList.C_List__x58__x58_ ((C_DoChainStep_DoChainStep (dtb__959, dtb__950, (Frontend_dAst.v_nodeRefSpan dtb__948), dtb__960)), acc))) dtb__955)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = expr }))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = expr }))
))))

# 4271 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_decodeDoBlock = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__961, dtb__962, dtb__963) -> (match dtb__961 with
  | Frontend_dAst.C_Expr_EVar (dtb__964, dtb__965) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__964) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__966) -> (let nd_uscrut8 = ((((v_decodeDoChain 4096) dtb__966) B_dData_dList.C_List_Nil) mc0) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__967) -> (match dtb__967 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__968; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__969 } -> (B_dData_dMaybe.C_Maybe_Just ({ f_DoChain_doChainCanonical = dtb__966; f_DoChain_doChainSteps = dtb__968; f_DoChain_doChainLast = dtb__969; f_DoChain_doChainSpan = (Frontend_dAst.v_nodeRefSpan dtb__965) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4283 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_doChainBuild = (fun (mc0 : string) (mc1 : t_DoChainStep B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) (mc3 : Base_dLoc.t_Span) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__970, dtb__971) -> (match dtb__970 with
  | C_DoChainStep_DoChainStep (dtb__972, dtb__973, dtb__974, dtb__975) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef dtb__974))), (B_dData_dList.C_List__x58__x58_ (dtb__973, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__972; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__975 }, B_dData_dList.C_List_Nil)), ((((v_doChainBuild mc0) dtb__971) mc2) mc3), (Frontend_dAst.v_detachedNodeRef dtb__974))), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef dtb__974)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 4292 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainFallback = (fun (chain : t_DoChain) -> ((((v_doChainBuild (chain).f_DoChain_doChainCanonical) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast) (chain).f_DoChain_doChainSpan))

# 4299 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_splitDoSpine = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__976, dtb__977) -> (match ((v_splitDoSpine ((Core_dEval.v_applyValue mc0) dtb__976)) dtb__977) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__976 }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__978) -> (B_dData_dMaybe.C_Maybe_Just (dtb__978))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 4307 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_splitDoExpected = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VNeutral (dtb__979) -> (match dtb__979 with
  | Core_dTerm.C_Neutral_NVar (dtb__980, dtb__981, dtb__982) -> ((v_splitDoSpine (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__980, dtb__981, B_dData_dList.C_List_Nil))))) dtb__982)
  | Core_dTerm.C_Neutral_NGlobal (dtb__983, dtb__984) -> ((v_splitDoSpine (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__983, B_dData_dList.C_List_Nil))))) dtb__984)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4337 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_bindPiTele = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__985, dtb__986, dtb__987, dtb__988, dtb__989) -> (match (v_bindPiTele dtb__989) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__990; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__991 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ f_BindPi_bpImplicit = dtb__986; f_BindPi_bpRig = dtb__987; f_BindPi_bpDom = dtb__988 }, dtb__990)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__991 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
))

# 4344 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindPiRef = (fun (depth : int) (i : int) -> (if (if (i < 0) then true else (i >= depth)) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (((depth - 1) - i)))))

# 4348 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindPiRefers = (fun (pos : int) (depth : int) (i : int) -> (match ((v_bindPiRef depth) i) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__992) -> (dtb__992 = pos)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 4355 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isTypeDom0 = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__993) -> ((Core_dTerm.v_levelToInt dtb__993) = 0)
  | _ -> false
))

# 4360 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isUnaryTypeFun = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__994, dtb__995, dtb__996, dtb__997, dtb__998) -> (if (v_isTypeDom0 dtb__997) then (v_isTypeDom0 dtb__998) else false)
  | _ -> false
))

# 4365 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isDictPi = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__999, dtb__1000, dtb__1001, dtb__1002) -> (match dtb__999 with
  | Core_dTerm.C_Term_TGlobal (dtb__1003) -> (match dtb__1000 with
  | Core_dTerm.C_Term_TVar (dtb__1004, dtb__1005, dtb__1006) -> (((v_bindPiRefers 0) 1) dtb__1005)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 4370 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindArgElementPos = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__1007, dtb__1008, dtb__1009, dtb__1010) -> (match dtb__1007 with
  | Core_dTerm.C_Term_TVar (dtb__1011, dtb__1012, dtb__1013) -> (match dtb__1008 with
  | Core_dTerm.C_Term_TVar (dtb__1014, dtb__1015, dtb__1016) -> (if (((v_bindPiRefers 0) 4) dtb__1012) then (match ((v_bindPiRef 4) dtb__1015) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1017) -> (if (if (dtb__1017 = 2) then true else (dtb__1017 = 3)) then (B_dData_dMaybe.C_Maybe_Just (dtb__1017)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4381 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindLambdaRig = (fun (mc0 : Core_dTerm.t_Term) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__1018, dtb__1019, dtb__1020, dtb__1021, dtb__1022) -> (match dtb__1021 with
  | Core_dTerm.C_Term_TVar (dtb__1023, dtb__1024, dtb__1025) -> (match dtb__1022 with
  | Core_dTerm.C_Term_TApp (dtb__1026, dtb__1027, dtb__1028, dtb__1029) -> (match dtb__1026 with
  | Core_dTerm.C_Term_TVar (dtb__1030, dtb__1031, dtb__1032) -> (match dtb__1027 with
  | Core_dTerm.C_Term_TVar (dtb__1033, dtb__1034, dtb__1035) -> (if (if (if (((v_bindPiRefers mc1) 5) dtb__1024) then (((v_bindPiRefers 0) 6) dtb__1031) else false) then (((v_bindPiRefers mc2) 6) dtb__1034) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__1020)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4390 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindResultIsM = (fun (mc0 : Core_dTerm.t_Term) (mc1 : int) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__1036, dtb__1037, dtb__1038, dtb__1039) -> (match dtb__1036 with
  | Core_dTerm.C_Term_TVar (dtb__1040, dtb__1041, dtb__1042) -> (match dtb__1037 with
  | Core_dTerm.C_Term_TVar (dtb__1043, dtb__1044, dtb__1045) -> (if (((v_bindPiRefers 0) 6) dtb__1041) then (((v_bindPiRefers mc1) 6) dtb__1044) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 4398 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindShapeOf = (fun (ty : Core_dTerm.t_Term) -> (let nd_uscrut1 = (v_bindPiTele ty) in (match nd_uscrut1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1046; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1047 } -> (match dtb__1046 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1048, dtb__1049) -> (match dtb__1049 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1050, dtb__1051) -> (match dtb__1051 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1052, dtb__1053) -> (match dtb__1053 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1054, dtb__1055) -> (match dtb__1055 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1056, dtb__1057) -> (match dtb__1057 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1058, dtb__1059) -> (match dtb__1059 with
  | B_dData_dList.C_List_Nil -> (if (if (if (if (if (if (if (if (if (if (dtb__1048).f_BindPi_bpImplicit then (v_isUnaryTypeFun (dtb__1048).f_BindPi_bpDom) else false) then (dtb__1050).f_BindPi_bpImplicit else false) then (v_isDictPi (dtb__1050).f_BindPi_bpDom) else false) then (dtb__1052).f_BindPi_bpImplicit else false) then (v_isTypeDom0 (dtb__1052).f_BindPi_bpDom) else false) then (dtb__1054).f_BindPi_bpImplicit else false) then (v_isTypeDom0 (dtb__1054).f_BindPi_bpDom) else false) then (B_dData_dBool.v_not (dtb__1056).f_BindPi_bpImplicit) else false) then (B_dData_dBool.v_not (dtb__1058).f_BindPi_bpImplicit) else false) then (match (v_bindArgElementPos (dtb__1056).f_BindPi_bpDom) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1060) -> (let yPos = (if (dtb__1060 = 2) then 3 else 2) in (match (((v_bindLambdaRig (dtb__1058).f_BindPi_bpDom) dtb__1060) yPos) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1061) -> (if ((v_bindResultIsM dtb__1047) yPos) then (B_dData_dMaybe.C_Maybe_Just ((C_DoBindShape_DoBindShape ((dtb__1056).f_BindPi_bpRig, (dtb__1058).f_BindPi_bpRig, dtb__1061, (dtb__1060 = 2))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 4421 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBindHeadOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindName : string) -> (match ((Elab_dTypes.v_ctxLookup bindName) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1062) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup bindName) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1063) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TGlobal (bindName)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1063 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 4432 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBlockShapeOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindName : string) -> (let nd_uscrut4 = ((((v_doBindHeadOf globals) ctx) ec) bindName) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1064) -> (match dtb__1064 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1065; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1066 } -> (match (v_bindShapeOf dtb__1066) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1067) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1065; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1066; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1067 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 4444 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doDictDefer = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1068; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1069 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1068; B_dData_dTuple.f_Tuple2_t2_u1 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1069) Elab_dTypes.C_ConstraintKind_CkDict) m) ((Elab_dTypes.v_forceVal dtb__1069) dom)) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) }))
  | _ -> failwith "DT: impossible branch"
)))

# 4453 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doDictStep = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (dom : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if ((Elab_dDict.v_dictArgUnsolvedMeta ec) dom) then ((((v_doDictDefer ctx) ec) dom) sp) else (let nd_uscrut6 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec) ((Elab_dTypes.v_forceVal ec) dom)) sp) in (match nd_uscrut6 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__1070) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) ((Elab_dTypes.v_forceVal ec) dom)) then ((((v_doDictDefer ctx) ec) dom) sp) else (if ((Elab_dDict.v_isRigidDictArg ec) ((Elab_dTypes.v_forceVal ec) dom)) then ((((v_doDictDefer ctx) ec) dom) sp) else (Base_dDiagnostic.C_Check_ErrC (dtb__1070))))
  | Base_dDiagnostic.C_Check_OkC (dtb__1071) -> (match dtb__1071 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1072; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1073 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1072; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1073 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 4483 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planDoBlock = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (bindName : string) (headTerm : Core_dTerm.t_Term) (bindTyTerm : Core_dTerm.t_Term) (shape : t_DoBindShape) (mVal : Core_dTerm.t_Value) (aVal : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match shape with
  | C_DoBindShape_DoBindShape (dtb__1074, dtb__1075, dtb__1076, dtb__1077) -> (let nd_uscrut15 = ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) bindTyTerm)) in (match nd_uscrut15 with
  | Core_dTerm.C_Value_VPi (dtb__1078, dtb__1079, dtb__1080, dtb__1081, dtb__1082) -> (if dtb__1079 then (let nd_uscrut21 = ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_applyClosure dtb__1082) mVal)) in (match nd_uscrut21 with
  | Core_dTerm.C_Value_VPi (dtb__1083, dtb__1084, dtb__1085, dtb__1086, dtb__1087) -> (if dtb__1084 then (if ((Elab_dDict.v_isDictDomain ec) dtb__1086) then ((Base_dCommon.v_bind ((((((v_doDictStep (fuel - 1)) globals) ctx) ec) sp) dtb__1086)) (fun (dp : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match dp with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1088; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1089 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ f_DoPlan_planBind = bindName; f_DoPlan_planHead = headTerm; f_DoPlan_planMTerm = ((Core_dEval.v_quote (Elab_dTypes.v_ctxDepth ctx)) mVal); f_DoPlan_planMVal = mVal; f_DoPlan_planAVal = aVal; f_DoPlan_planDictTerm = dtb__1088; f_DoPlan_planRigE = dtb__1074; f_DoPlan_planRigL = dtb__1075; f_DoPlan_planInnerRig = dtb__1076; f_DoPlan_planElemFirst = dtb__1077; f_DoPlan_planEc = dtb__1089 }))))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))
  | _ -> failwith "DT: impossible branch"
)))

# 4510 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBindAppTerm = (fun (ecLinear : Elab_dTypes.t_Ec) (ecPaper : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (_usp : Base_dLoc.t_Span) (binderSp : Base_dLoc.t_Span) (plan : t_DoPlan) (binder : string) (aVal : Core_dTerm.t_Value) (eTerm : Core_dTerm.t_Term) (argRig : Core_dTerm.t_Rig) (lamRig : Core_dTerm.t_Rig) (inner : Core_dTerm.t_Term) -> (let depth = (Elab_dTypes.v_ctxDepth ctx) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue binder) aVal) ctx) in (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder ecPaper) ctx) lamRig) aVal) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) inner) else inner) in (let slot0 = ((Core_dTerm.v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) (B_dData_dMaybe.C_Maybe_Just ((((Core_dTerm.v_shift 0) 1) ((Core_dEval.v_quote depth) ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) (plan).f_DoPlan_planAVal)))))) in (let slot = (if ((Elab_dMeta.v_ctxHasLinear ecLinear) ctx) then (if (((Elab_dMeta.v_termHasOuterLinear ecLinear) ctx2) inner) then (Core_dTerm.v_markLamLinear slot0) else slot0) else slot0) in (let lamTerm = (Core_dTerm.C_Term_TLam (binder, lamRig, slot, binderSp, inner2)) in (let firstTyArg = (if (plan).f_DoPlan_planElemFirst then aVal else (plan).f_DoPlan_planAVal) in (let secondTyArg = (if (plan).f_DoPlan_planElemFirst then (plan).f_DoPlan_planAVal else aVal) in (let args = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (plan).f_DoPlan_planMTerm; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (plan).f_DoPlan_planDictTerm; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote depth) firstTyArg); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote depth) secondTyArg); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = eTerm; B_dData_dTuple.f_Tuple2_t2_u1 = argRig }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = lamTerm; B_dData_dTuple.f_Tuple2_t2_u1 = (plan).f_DoPlan_planRigL }, B_dData_dList.C_List_Nil)))))))))))) in ((Elab_dMeta.v_foldAppTerms (plan).f_DoPlan_planHead) args)))))))))))

# 67 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_elabConAltFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (scrutVal : Core_dTerm.t_Value) (expected : Core_dTerm.t_Value) (cname : string) (args : Frontend_dAst.t_Pat B_dData_dList.t_List) (psp : Base_dLoc.t_Span) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((Elab_dMeta.v_findCtorIn cname) (Elab_dTypes.v_dtDataCtors dd)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dElab.v_tcErr2 psp) (Base_dErrorCatalog_dElab.C_TcError_UnknownConstructorInCase ((Frontend_dAst.v_ctorDisplayName cname), (Elab_dTypes.v_dtDataName dd)))) (Frontend_dAst.v_ctorDisplayName cname)) (Elab_dTypes.v_dtDataName dd))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1090) -> ((Base_dCommon.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan psp)) (((((Elab_dCase.v_bindCtorTele (Frontend_dAst.v_ctorDisplayName cname)) ((v_ctorFieldLabels dd) dtb__1090)) ctx) (Elab_dTypes.v_dtCtorType dtb__1090)) args))) (fun (p : (Elab_dTypes.t_Ctx, Core_dTerm.t_Binder B_dData_dList.t_List, Frontend_dAst.t_Pat B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1091; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1092; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1093 } -> (if (Elab_dMeta.v_nonEmpty dtb__1093) then (((Base_dErrorCatalog_dElab.v_tcErr1 psp) (Base_dErrorCatalog_dElab.C_TcError_BranchTooManyArgs ((Frontend_dAst.v_ctorDisplayName cname)))) (Frontend_dAst.v_ctorDisplayName cname)) else ((Base_dCommon.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan psp)) (((((Elab_dCase.v_unifyIdxListDefault ec) B_dData_dList.C_List_Nil) (Elab_dTypes.v_ctxDepth dtb__1091)) ((Elab_dCase.v_ctorResultValsIn dtb__1091) dtb__1090)) ((B_dData_dList.v_map (fun (v : Core_dTerm.t_Value) -> (((Elab_dTypes.v_refineValue B_dData_dList.C_List_Nil) Core_dTerm.v_defaultFuel) v))) idxs)))) (fun (refsIdx : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match (((Elab_dCase.v_branchAfterUnify ec) dtb__1091) refsIdx) with
  | Elab_dCase.C_BranchVerdict_BranchImpossibleIndex -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 psp) Base_dErrorCatalog_dElab.C_TcError_ImpossibleBranchIndex))
  | Elab_dCase.C_BranchVerdict_BranchImpossibleEmptyCtx -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 psp) Base_dErrorCatalog_dElab.C_TcError_ImpossibleBranchEmptyCtx))
  | Elab_dCase.C_BranchVerdict_BranchOk -> ((Base_dCommon.v_bind (((((Elab_dCase.v_reflectScrutinee ec) (Elab_dTypes.v_ctxDepth dtb__1091)) refsIdx) ((Elab_dCase.v_ctorValueIn dtb__1091) dtb__1090)) scrutVal)) (fun (refs2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let refinedExpected = (((Elab_dTypes.v_refineValue refs2) Core_dTerm.v_defaultFuel) expected) in (let branchCtx2 = ((Elab_dTypes.v_ctxRefine dtb__1091) refs2) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) branchCtx2) ec) body) refinedExpected)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1094; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1095 } -> (let n = (B_dData_dList.v_length dtb__1092) in (let opaqueIdxs = ((((v_opaqueBranchIndices dtb__1095) branchCtx2) n) (Core_dTerm.v_binderPairs dtb__1092)) in (let bodyTerm1 = ((Elab_dMeta.v_wrapOpaqueUses opaqueIdxs) dtb__1094) in (let bodyTerm2 = (if (((Elab_dMeta.v_isOpaqueRuntimeTyIn dtb__1095) ctx) expected) then (Elab_dMeta.v_castErased bodyTerm1) else bodyTerm1) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Core_dTerm.f_CaseAlt_caseAltName = cname; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__1092; Core_dTerm.f_CaseAlt_caseAltBody = bodyTerm2 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1095 }))))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 108 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabCaseAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Value) (mc5 : Elab_dTypes.t_DtData) (mc6 : Core_dTerm.t_Value B_dData_dList.t_List) (mc7 : Core_dTerm.t_Value) (mc8 : Core_dTerm.t_Value) (mc9 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc10 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc9 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1096, dtb__1097) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match dtb__1096 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1098; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1099 } -> (match dtb__1098 with
  | Frontend_dAst.C_Pat_PCon (dtb__1100, dtb__1101, dtb__1102) -> ((Base_dCommon.v_bind ((((((((((((v_elabConAltFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) mc7) mc8) dtb__1100) dtb__1101) (Frontend_dAst.v_nodeRefSpan dtb__1102)) dtb__1099)) (fun (p : (Core_dTerm.t_CaseAlt, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1103; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1104 } -> (((((((((((v_elabCaseAltsFuel (mc0 - 1)) mc1) mc2) dtb__1104) mc4) mc5) mc6) mc7) mc8) dtb__1097) (B_dData_dList.C_List__x58__x58_ (dtb__1103, mc10)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PVar (dtb__1105, dtb__1106) -> (((((((((((((v_elabCatchAllFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) mc8) dtb__1097) mc10) dtb__1099) dtb__1105) (Frontend_dAst.v_nodeRefSpan dtb__1106))
  | Frontend_dAst.C_Pat_PWild (dtb__1107) -> (((((((((((((v_elabCatchAllFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) mc8) dtb__1097) mc10) dtb__1099) "_") (Frontend_dAst.v_nodeRefSpan dtb__1107))
  | Frontend_dAst.C_Pat_PAs (dtb__1108, dtb__1109, dtb__1110) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1098)) Base_dErrorCatalog_dElab.C_TcError_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PInt (dtb__1111, dtb__1112) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1098)) Base_dErrorCatalog_dElab.C_TcError_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PStr (dtb__1113, dtb__1114) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1098)) Base_dErrorCatalog_dElab.C_TcError_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PRecord (dtb__1115, dtb__1116, dtb__1117) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1098)) Base_dErrorCatalog_dElab.C_TcError_OnlyCtorPatterns)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc10); B_dData_dTuple.f_Tuple2_t2_u1 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 135 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabCatchAllFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTy : Core_dTerm.t_Value) (_udd : Elab_dTypes.t_DtData) (_uidxs : Core_dTerm.t_Value B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (pname : string) (psp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let ctx2 = (if (pname = "_") then ctx else (((Elab_dTypes.v_ctxBindValue pname) scrutTy) ctx)) in (if (Elab_dMeta.v_nonEmpty rest) then ((Base_dErrorCatalog_dElab.v_tcErr0 psp) Base_dErrorCatalog_dElab.C_TcError_CatchAllNotLast) else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1118; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1119 } -> (let binds = (if (pname = "_") then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_Binder_binderName = pname; Core_dTerm.f_Binder_binderRig = ((Elab_dMeta.v_rigOfLinearValue ec) scrutTy); Core_dTerm.f_Binder_binderSpan = ((Base_dLoc.v_spanAtName pname) psp) }, B_dData_dList.C_List_Nil))) in (let bindsRig = ((Elab_dMeta.v_rigOfLinearValue ec) scrutTy) in (let bodyTerm1 = (if (pname = "_") then dtb__1118 else (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1119) ctx) bindsRig) scrutTy) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1118) else dtb__1118)) in (let bodyTerm2 = (if (((Elab_dMeta.v_isOpaqueRuntimeTyIn dtb__1119) ctx) expected) then (Elab_dMeta.v_castErased bodyTerm1) else bodyTerm1) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = ""; Core_dTerm.f_CaseAlt_caseAltBinders = binds; Core_dTerm.f_CaseAlt_caseAltBody = bodyTerm2 }, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1119 }))))))
  | _ -> failwith "DT: impossible branch"
)))))))
# 325 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) scrut)) (fun (ps : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match ps with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1120; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1121; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1122 } -> (if (((v_natLitCaseFast dtb__1122) dtb__1121) alts) then ((Base_dCommon.v_step ((Elab_dCase.v_checkCaseAltsFlat dtb__1122) alts)) (fun (_u : int) (ec3 : Elab_dTypes.t_Ec) -> ((((((((((v_checkNatLitCaseFuel (fuel - 1)) globals) ctx) ec3) (v_natToIntTerm dtb__1120)) dtb__1120) v_natTyValue) alts) expected) sp))) else ((Base_dCommon.v_bind ((((v_resolveOverAlts dtb__1122) ctx) dtb__1121) alts)) (fun (q : ((Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1123; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1124 } -> (let caseFuel = (((B_dClass_dOrd.v_max B_dData_dInt.v_Ord_u771918f7a616b309_uInt) (fuel - 1)) (Elab_dCoverage.v_coverageFuelFor ((B_dData_dList.v_map (fun (alt : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf (Obj.magic alt)), B_dData_dList.C_List_Nil)))) dtb__1123))) in ((Base_dCommon.v_bind (((((v_recordAltBindings (bi_natFromInt 1024)) ctx) dtb__1121) dtb__1123) dtb__1124)) (fun (ec2b : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((Elab_dCase.v_checkCaseAltsFlat ec2b) dtb__1123)) (fun (_u : int) (ec3 : Elab_dTypes.t_Ec) -> (if (if ((v_isNatTy ec3) dtb__1121) then (v_allPIntAlts dtb__1123) else false) then (let missing = (if (v_hasPIntZero dtb__1123) then Base_dIntrinsics.v_natSuccCtor else Base_dIntrinsics.v_natZeroCtor) in (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_NotExhaustive ((Frontend_dAst.v_ctorDisplayName missing)))) (Frontend_dAst.v_ctorDisplayName missing))) else (if (if (v_needsMatrixCase dtb__1123) then true else (if ((v_isNatTy ec3) dtb__1121) then (v_hasPIntPat dtb__1123) else false)) then ((((((((v_checkCaseMatrixFuel caseFuel) globals) ctx) ec3) scrut) dtb__1123) expected) sp) else (((((((((v_checkCaseFamFuel caseFuel) globals) ctx) ec3) dtb__1120) dtb__1121) dtb__1123) expected) sp))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 434 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseMatrixFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let name = ("nd_scrut" ^ (string_of_int (Elab_dTypes.v_ctxDepth ctx))) in (let clauses = ((B_dData_dList.v_map (fun (alt : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf (Obj.magic alt)), B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic alt)) })) alts) in (let table = (Elab_dMeta.v_ctorFamilyTable ec) in ((Base_dCommon.v_bind (((Elab_dMatch.v_multiToCaseExpr table) clauses) name)) (fun (bodyExpr : Frontend_dAst.t_Expr) -> ((((Elab_dCoverage.v_improveExhaustive table) (fun (_u : int) -> (Elab_dMatch.v_matrixOf clauses))) sp) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ELet ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (name, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (scrut)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef sp) }, B_dData_dList.C_List_Nil)), bodyExpr, false, (Frontend_dAst.v_detachedNodeRef sp)))) expected)))))))))
# 445 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseFamFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (scrutTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) scrutTy) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VNeutral (dtb__1125) -> (match dtb__1125 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1126, dtb__1127) -> (if (if (Base_dIntrinsics.v_isBoolCanonical dtb__1126) then ((B_dData_dList.v_length dtb__1127) = 0) else false) then ((((((((v_checkBoolCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) alts) expected) sp) else (if (dtb__1126 = Base_dIntrinsics.v_intTypeName) then (((((((((v_checkLitCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) Base_dIntrinsics.v_intTypeName) alts) expected) sp) else (if (dtb__1126 = Base_dIntrinsics.v_strTypeName) then (((((((((v_checkLitCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) Base_dIntrinsics.v_strTypeName) alts) expected) sp) else (((((((((((v_checkCaseOfFuel (fuel - 1)) globals) ctx) ec) scrutTerm) scrutTy) dtb__1126) dtb__1127) alts) expected) sp))))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_NotInductiveFamily)
)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_NotInductiveFamily)
))))
# 455 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkBoolCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((((v_boolAltFuel (fuel - 1)) globals) ctx) ec) alts) Base_dIntrinsics.v_boolTrueCtor) expected) sp)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1128; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1129; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1130 } -> (match dtb__1129 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1131) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (scrutTerm, dtb__1128, dtb__1131)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1130 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_boolAltFuel (fuel - 1)) globals) ctx) dtb__1130) alts) Base_dIntrinsics.v_boolFalseCtor) expected) sp)) (fun (q : (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1132; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1133; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1134 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (scrutTerm, dtb__1128, dtb__1132)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1134 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 475 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_boolAltFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (target : string) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (((((((((v_boolAltGoFuel (fuel - 1)) globals) ctx) ec) alts) target) expected) sp) B_dData_dMaybe.C_Maybe_Nothing)))
# 482 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_boolAltGoFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : string) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dLoc.t_Span) (mc8 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1135, dtb__1136) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match dtb__1135 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1137; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1138 } -> (match dtb__1137 with
  | Frontend_dAst.C_Pat_PCon (dtb__1139, dtb__1140, dtb__1141) -> (if (dtb__1139 = mc5) then ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1138) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1142; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1143 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1142; B_dData_dTuple.f_Tuple3_t3_u1 = mc8; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1143 }))
  | _ -> failwith "DT: impossible branch"
))) else (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1136) mc5) mc6) mc7) mc8))
  | Frontend_dAst.C_Pat_PVar (dtb__1144, dtb__1145) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1138) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1146; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1147 } -> (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) dtb__1147) dtb__1136) mc5) mc6) mc7) (B_dData_dMaybe.C_Maybe_Just (dtb__1146)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1148) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1138) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1149; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1150 } -> (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) dtb__1150) dtb__1136) mc5) mc6) mc7) (B_dData_dMaybe.C_Maybe_Just (dtb__1149)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1151, dtb__1152, dtb__1153) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1137)) Base_dErrorCatalog_dElab.C_TcError_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PInt (dtb__1154, dtb__1155) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1137)) Base_dErrorCatalog_dElab.C_TcError_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PStr (dtb__1156, dtb__1157) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1137)) Base_dErrorCatalog_dElab.C_TcError_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1158, dtb__1159, dtb__1160) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1137)) Base_dErrorCatalog_dElab.C_TcError_BoolCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match mc8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1161) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1161; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc7) (Base_dErrorCatalog_dElab.C_TcError_NotExhaustive ((Frontend_dAst.v_ctorDisplayName mc5)))) (Frontend_dAst.v_ctorDisplayName mc5))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 529 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind (((((((((v_checkLitAltsFuel (fuel - 1)) globals) ctx) ec) scrutTerm) tyName) alts) expected) sp)) (fun (p : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1162; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1163; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1164 } -> (match (Elab_dCoverage.v_specializationCover dtb__1163) with
  | Elab_dCoverage.C_CoverVerdict_CoverMissing -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseNeedsFallback))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1162; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1164 }))
)
  | _ -> failwith "DT: impossible branch"
)))))
# 545 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Term) (mc5 : string) (mc6 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Core_dTerm.t_Value) (mc8 : Base_dLoc.t_Span) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1165, dtb__1166) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match dtb__1165 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1167; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1168 } -> (match dtb__1167 with
  | Frontend_dAst.C_Pat_PInt (dtb__1169, dtb__1170) -> (((((((((((v_litAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (Core_dTerm.C_Term_TInt (dtb__1169))) dtb__1168) dtb__1166) mc7) mc8)
  | Frontend_dAst.C_Pat_PStr (dtb__1171, dtb__1172) -> (((((((((((v_litAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (Core_dTerm.C_Term_TStr (dtb__1171))) dtb__1168) dtb__1166) mc7) mc8)
  | Frontend_dAst.C_Pat_PVar (dtb__1173, dtb__1174) -> ((Base_dCommon.v_bind (((((((((((v_checkLitBoundVarFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) dtb__1173) dtb__1168) mc7) ((Base_dLoc.v_spanAtName dtb__1173) (Frontend_dAst.v_nodeRefSpan dtb__1174))) mc8)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1175; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1176 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1175; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1176 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1177) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1168) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1178; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1179 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1178; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1179 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1180, dtb__1181, dtb__1182) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1167)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PCon (dtb__1183, dtb__1184, dtb__1185) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1167)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1186, dtb__1187, dtb__1188) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1167)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TBool (false)), (Core_dTerm.C_Term_TInt (0)), (Core_dTerm.C_Term_TInt (0)))); B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 574 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_litAltStepFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (litTerm : Core_dTerm.t_Term) (body : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1189; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1190 } -> ((Base_dCommon.v_bind (((((((((v_checkLitAltsFuel (fuel - 1)) globals) ctx) dtb__1190) scrutTerm) tyName) rest) expected) sp)) (fun (q : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1191; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1192; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1193 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((Elab_dMeta.v_litEqName tyName))), scrutTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), litTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), dtb__1189, dtb__1191)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1192; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1193 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 591 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitBoundVarFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (name : string) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (binderSp : Base_dLoc.t_Span) (_usp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (tyName, B_dData_dList.C_List_Nil))))) ctx) in (let rig = ((Elab_dMeta.v_piBinderRig false) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (tyName, B_dData_dList.C_List_Nil))))) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1194; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1195 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, dtb__1194)), scrutTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1195 }))
  | _ -> failwith "DT: impossible branch"
)))))))
# 640 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (cmpTerm : Core_dTerm.t_Term) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((((((v_checkNatLitAltsFuel (fuel - 1)) globals) ctx) ec) cmpTerm) bindTerm) binderTy) alts) expected) sp)) (fun (p : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1196; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1197; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1198 } -> (match (Elab_dCoverage.v_specializationCover dtb__1197) with
  | Elab_dCoverage.C_CoverVerdict_CoverMissing -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseNeedsFallback))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1196; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1198 }))
)
  | _ -> failwith "DT: impossible branch"
)))))
# 654 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Term) (mc5 : Core_dTerm.t_Term) (mc6 : Core_dTerm.t_Value) (mc7 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc8 : Core_dTerm.t_Value) (mc9 : Base_dLoc.t_Span) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1199, dtb__1200) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match dtb__1199 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1201; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1202 } -> (match dtb__1201 with
  | Frontend_dAst.C_Pat_PInt (dtb__1203, dtb__1204) -> ((((((((((((v_natLitAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (Core_dTerm.C_Term_TInt (dtb__1203))) dtb__1202) dtb__1200) mc8) mc9)
  | Frontend_dAst.C_Pat_PVar (dtb__1205, dtb__1206) -> ((Base_dCommon.v_bind (((((((((((v_checkNatLitBoundVarFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) dtb__1205) dtb__1202) mc8) ((Base_dLoc.v_spanAtName dtb__1205) (Frontend_dAst.v_nodeRefSpan dtb__1206))) mc9)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1207; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1208 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1207; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1208 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1209) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1202) mc8)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1210; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1211 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1210; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1211 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1212, dtb__1213, dtb__1214) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1201)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PCon (dtb__1215, dtb__1216, dtb__1217) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1201)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PStr (dtb__1218, dtb__1219) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1201)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1220, dtb__1221, dtb__1222) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1201)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TBool (false)), (Core_dTerm.C_Term_TInt (0)), (Core_dTerm.C_Term_TInt (0)))); B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 682 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_natLitAltStepFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (cmpTerm : Core_dTerm.t_Term) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (litTerm : Core_dTerm.t_Term) (body : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1223; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1224 } -> ((Base_dCommon.v_bind ((((((((((v_checkNatLitAltsFuel (fuel - 1)) globals) ctx) dtb__1224) cmpTerm) bindTerm) binderTy) rest) expected) sp)) (fun (q : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1225; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1226; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1227 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("bi_eq_int")), cmpTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), litTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), dtb__1223, dtb__1225)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1226; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1227 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 698 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitBoundVarFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (name : string) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (binderSp : Base_dLoc.t_Span) (_usp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) binderTy) ctx) in (let rig = ((Elab_dMeta.v_piBinderRig false) binderTy) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1228; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1229 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, dtb__1228)), bindTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1229 }))
  | _ -> failwith "DT: impossible branch"
)))))))
# 712 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseOfFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (scrutTy : Core_dTerm.t_Value) (fam : string) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((Elab_dMeta.v_dtDataLookupEc ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_NotInductiveFamily)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1230) -> ((Base_dCommon.v_bind (((((((((((v_elabCaseAltsFuel (fuel - 1)) globals) ctx) ec) scrutTy) dtb__1230) idxs) ((Elab_dTypes.v_evalCtx ctx) scrutTerm)) expected) alts) B_dData_dList.C_List_Nil)) (fun (p : (Core_dTerm.t_CaseAlt B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1231; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1232 } -> (((((((((Elab_dCase.v_checkCaseDone dtb__1232) ctx) dtb__1230) idxs) alts) expected) sp) scrutTerm) dtb__1231)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 728 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferCaseEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let pmeta = (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) in (match pmeta with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1233; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1234 } -> (let metaTy = ((Elab_dTypes.v_evalCtx ctx) dtb__1233) in ((Base_dCommon.v_bind ((((((((v_checkCaseFuel (fuel - 1)) globals) ctx) dtb__1234) scrut) alts) metaTy) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1235; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1236 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1235; B_dData_dTuple.f_Tuple3_t3_u1 = metaTy; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1236 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
# 748 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCondBoolFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (c : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) c) Elab_dPrelude.v_boolTyValue) with
  | Base_dDiagnostic.C_Check_OkC (dtb__1237) -> (Base_dDiagnostic.C_Check_OkC (dtb__1237))
  | Base_dDiagnostic.C_Check_ErrC (dtb__1238) -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) c)) (fun (pc : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pc with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1239; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1240; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1241 } -> (if (Elab_dMeta.v_isBoolType dtb__1240) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1239; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1241 })) else ((Elab_dTypes.v_errAt sp) (String.concat "" ["if condition must be "; Base_dIntrinsics.v_boolTypeName; " (got "; ((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__1240); ")"])))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 1073 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_handleInferCandidate = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (candidate : t_HandleCandidate) -> ((Base_dCommon.v_bind (((((v_handleCandidateCall globals) ec) expr) (Frontend_dAst.v_exprRef expr)) candidate)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr))))
# 1080 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_handleCheckCandidate = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (candidate : t_HandleCandidate) -> ((Base_dCommon.v_bind (((((v_handleCandidateCall globals) ec) expr) (Frontend_dAst.v_exprRef expr)) candidate)) (fun (callExpr : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr) expected))))
# 1086 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1242) -> ((v_firstSuccessElseFirstError (((((v_handleInferCandidate fuel) globals) ctx) ec) expr)) v_handleCandidatesHeadFirst)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut6 = (v_performOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1243) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_listLitElems expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1244) -> ((Base_dCommon.v_bind ((((v_expandListLit ec) Base_dIntrinsics.v_listFamilyName) dtb__1244) (Frontend_dAst.v_exprSpan expr))) (fun (e2 : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) e2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCore fuel) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1245) -> (match dtb__1245 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1246; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1247 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1246)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1248; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1249; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1250 } -> ((Base_dCommon.v_bind (((((v_performCallExpr globals) dtb__1250) dtb__1249) dtb__1246) (Frontend_dAst.v_exprSpan expr))) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1250) callExpr)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1110 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCore = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if (v_doMarkerHead expr) then (match (v_decodeDoBlock expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1251) -> ((Base_dCommon.v_bind (((((v_inferDoBlockFuel (fuel - 1)) globals) ctx) ec) dtb__1251)) (fun (r : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1252) -> (Base_dDiagnostic.C_Check_OkC (dtb__1252))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) (v_doChainFallback dtb__1251))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
) else (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) expr))))
# 1128 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCorePlain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (((((v_inferEFuelCorePlainGo fuel) globals) ctx) ec) expr)))
# 1132 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCorePlainGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut5 = expr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EInterp (dtb__1253, dtb__1254) -> (Base_dDiagnostic.v_icInternal "unreordered infix/paren in elaboration")
  | Frontend_dAst.C_Expr_EDo (dtb__1255, dtb__1256) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1256)) Base_dErrorCatalog_dElab.C_TcError_DoUnsupported)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1257, dtb__1258, dtb__1259) -> (((((((v_elabERecUpdateFuel (fuel - 1)) globals) ctx) ec) dtb__1257) dtb__1258) (Frontend_dAst.v_nodeRefSpan dtb__1259))
  | Frontend_dAst.C_Expr_ERecord (dtb__1260, dtb__1261, dtb__1262) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1262)) Base_dErrorCatalog_dElab.C_TcError_RecordsUnsupported)
  | Frontend_dAst.C_Expr_EField (dtb__1263, dtb__1264, dtb__1265) -> (((((((v_elabEFieldFuel (fuel - 1)) globals) ctx) ec) dtb__1263) dtb__1264) (Frontend_dAst.v_nodeRefSpan dtb__1265))
  | Frontend_dAst.C_Expr_ECase (dtb__1266, dtb__1267, dtb__1268) -> (((((((v_inferCaseEFuel (fuel - 1)) globals) ctx) ec) dtb__1266) (v_altsToPairs dtb__1267)) (Frontend_dAst.v_nodeRefSpan dtb__1268))
  | Frontend_dAst.C_Expr_ELet (dtb__1269, dtb__1270, dtb__1271, dtb__1272) -> ((((((((v_inferLetFuel (fuel - 1)) globals) ctx) ec) dtb__1269) dtb__1270) dtb__1271) (Frontend_dAst.v_nodeRefSpan dtb__1272))
  | Frontend_dAst.C_Expr_EIf (dtb__1273, dtb__1274, dtb__1275, dtb__1276) -> ((Base_dCommon.v_bind ((((((v_checkCondBoolFuel (fuel - 1)) globals) ctx) ec) dtb__1273) (Frontend_dAst.v_nodeRefSpan dtb__1276))) (fun (pc : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1277; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1278 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1278) dtb__1274)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1279; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1280; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1281 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1281) dtb__1275)) (fun (pe : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pe with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1282; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1283; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1284 } -> (if (if ((v_isIntTy dtb__1284) dtb__1280) then ((v_isNatTy dtb__1284) dtb__1283) else false) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1277, dtb__1279, (v_natToIntTerm dtb__1282))); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1280; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1284 })) else (if (if ((v_isNatTy dtb__1284) dtb__1280) then ((v_isIntTy dtb__1284) dtb__1283) else false) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1277, (v_natToIntTerm dtb__1279), dtb__1282)); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1284 })) else ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1284) (Elab_dTypes.v_ctxDepth ctx)) dtb__1280) dtb__1283)) (fun (ec4 : Elab_dTypes.t_Ec) -> (let branchOpaque = (((Elab_dMeta.v_isOpaqueRuntimeTyIn ec4) ctx) dtb__1280) in (let tTerm2 = (if branchOpaque then (Elab_dMeta.v_castErased dtb__1279) else dtb__1279) in (let eTerm2 = (if branchOpaque then (Elab_dMeta.v_castErased dtb__1282) else dtb__1282) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1277, tTerm2, eTerm2)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1280; B_dData_dTuple.f_Tuple3_t3_u2 = ec4 })))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_ELam (dtb__1285, dtb__1286, dtb__1287) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1287)) Base_dErrorCatalog_dElab.C_TcError_LambdaNoSignature)
  | Frontend_dAst.C_Expr_EApp (dtb__1288, dtb__1289, dtb__1290) -> (match dtb__1288 with
  | Frontend_dAst.C_Expr_EVar (dtb__1291, dtb__1292) -> (match dtb__1289 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1293, dtb__1294) -> (match dtb__1294 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1295, dtb__1296) -> (match dtb__1296 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut18 = (Frontend_dReserved.v_classify dtb__1291) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1297) -> (match dtb__1297 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1298, dtb__1299) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1290)) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (dtb__1298, (Frontend_dReserved.v_joinWithAt dtb__1299)))) dtb__1298) (Frontend_dReserved.v_joinWithAt dtb__1299))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1290)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsAscribe -> (((((((v_inferAnnFuel (fuel - 1)) globals) ctx) ec) dtb__1293) dtb__1295) (Frontend_dAst.v_nodeRefSpan dtb__1290))
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1291, dtb__1292))) (B_dData_dList.C_List__x58__x58_ (dtb__1293, (B_dData_dList.C_List__x58__x58_ (dtb__1295, B_dData_dList.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1290)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1291, dtb__1292))) (B_dData_dList.C_List__x58__x58_ (dtb__1293, (B_dData_dList.C_List__x58__x58_ (dtb__1295, B_dData_dList.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1290)) B_dData_dMaybe.C_Maybe_Nothing)
))
  | _ -> (let nd_uscrut17 = (Frontend_dReserved.v_classify dtb__1291) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1300) -> (match dtb__1300 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1301, dtb__1302) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1290)) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (dtb__1301, (Frontend_dReserved.v_joinWithAt dtb__1302)))) dtb__1301) (Frontend_dReserved.v_joinWithAt dtb__1302))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1290)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1291, dtb__1292))) dtb__1289) (Frontend_dAst.v_nodeRefSpan dtb__1290)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1291, dtb__1292))) dtb__1289) (Frontend_dAst.v_nodeRefSpan dtb__1290)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> (let nd_uscrut14 = (Frontend_dReserved.v_classify dtb__1291) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1303) -> (match dtb__1303 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1304, dtb__1305) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1290)) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (dtb__1304, (Frontend_dReserved.v_joinWithAt dtb__1305)))) dtb__1304) (Frontend_dReserved.v_joinWithAt dtb__1305))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1290)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1291, dtb__1292))) dtb__1289) (Frontend_dAst.v_nodeRefSpan dtb__1290)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1291, dtb__1292))) dtb__1289) (Frontend_dAst.v_nodeRefSpan dtb__1290)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> (let nd_uscrut11 = (Frontend_dReserved.v_classify dtb__1291) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1306) -> (match dtb__1306 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1307, dtb__1308) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1290)) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (dtb__1307, (Frontend_dReserved.v_joinWithAt dtb__1308)))) dtb__1307) (Frontend_dReserved.v_joinWithAt dtb__1308))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1290)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1291, dtb__1292))) dtb__1289) (Frontend_dAst.v_nodeRefSpan dtb__1290)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1291, dtb__1292))) dtb__1289) (Frontend_dAst.v_nodeRefSpan dtb__1290)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) dtb__1288) dtb__1289) (Frontend_dAst.v_nodeRefSpan dtb__1290)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | Frontend_dAst.C_Expr_EPi (dtb__1309, dtb__1310, dtb__1311, dtb__1312, dtb__1313, dtb__1314) -> ((((((((((v_inferPiFuel (fuel - 1)) globals) ctx) ec) dtb__1309) dtb__1310) dtb__1311) dtb__1312) dtb__1313) (Frontend_dAst.v_nodeRefSpan dtb__1314))
  | Frontend_dAst.C_Expr_EFloat (dtb__1315, dtb__1316) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TFloat (dtb__1315)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_floatTypeName, B_dData_dList.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EStr (dtb__1317, dtb__1318) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TStr (dtb__1317)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_strTypeName, B_dData_dList.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EInt (dtb__1319, dtb__1320) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TInt (dtb__1319)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_intTypeName, B_dData_dList.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EVar (dtb__1321, dtb__1322) -> (if (dtb__1321 = "Type") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType ((Core_dTerm.v_levelSucc Core_dTerm.v_levelZero))); B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let nd_uscrut8 = (Frontend_dReserved.v_classify dtb__1321) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1323) -> (match dtb__1323 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1324, dtb__1325) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1322)) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (dtb__1324, (Frontend_dReserved.v_joinWithAt dtb__1325)))) dtb__1324) (Frontend_dReserved.v_joinWithAt dtb__1325))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__1326, dtb__1327) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1322)) B_dData_dMaybe.C_Maybe_Nothing) dtb__1326) dtb__1327)) (fun (t : string) -> (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) t) (Frontend_dAst.v_nodeRefSpan dtb__1322))))
  | _ -> (if (Frontend_dReserved.v_isHoleName dtb__1321) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1322)) Base_dErrorCatalog_dElab.C_TcError_HoleNoExpectedType) else (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) dtb__1321) (Frontend_dAst.v_nodeRefSpan dtb__1322)))
)
  | _ -> (if (Frontend_dReserved.v_isHoleName dtb__1321) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1322)) Base_dErrorCatalog_dElab.C_TcError_HoleNoExpectedType) else (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) dtb__1321) (Frontend_dAst.v_nodeRefSpan dtb__1322)))
)))
  | _ -> failwith "DT: impossible branch"
))))
# 1402 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabEFieldFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (base : Frontend_dAst.t_Expr) (fname : string) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) base)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1328; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1329; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1330 } -> (match ((v_recordTypeOf dtb__1330) dtb__1329) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1331) -> ((Base_dCommon.v_bind ((((v_recordFieldPlan dtb__1330) dtb__1329) fname) sp)) (fun (plan : t_FieldAccessPlan) -> (let arity = (B_dData_dList.v_length ((plan).f_FieldAccessPlan_planData).Elab_dTypes.f_DtData_dtDataParams) in (let tele = ((B_dData_dList.v_drop arity) (Elab_dTypes.v_dtCtorTelescope (plan).f_FieldAccessPlan_planCtor)) in (let proj = (Core_dTerm.C_Term_TProj (dtb__1328, (Elab_dTypes.v_dtCtorName (plan).f_FieldAccessPlan_planCtor), tele, (arity + (plan).f_FieldAccessPlan_planField), (plan).f_FieldAccessPlan_planField)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = (plan).f_FieldAccessPlan_planType; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1330 })))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_hasFieldAccessFuel (fuel - 1)) globals) ctx) dtb__1330) dtb__1328) dtb__1329) fname) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 1428 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabERecUpdateFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (base : Frontend_dAst.t_Expr) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match fields with
  | B_dData_dList.C_List_Nil -> ((Elab_dTypes.v_errAt sp) "record update needs at least one field")
  | _ -> (if (Elab_dRecords.v_hasDuplicateFieldNames fields) then ((Elab_dTypes.v_errAt sp) "duplicate field in record update") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) base)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1332; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1333; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1334 } -> ((Base_dCommon.v_bind ((((v_recordUpdatePlan dtb__1334) dtb__1333) fields) sp)) (fun (plan : t_UpdateAccessPlan) -> (let body = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Elab_dTypes.v_dtCtorName (plan).f_UpdateAccessPlan_upCtor), (Frontend_dAst.v_detachedNodeRef sp))), (plan).f_UpdateAccessPlan_upBodyArgs, (Frontend_dAst.v_detachedNodeRef sp))) in ((Base_dCommon.v_bind ((((((((((((v_elabConAltFuel (fuel - 1)) globals) ctx) dtb__1334) (plan).f_UpdateAccessPlan_upData) (plan).f_UpdateAccessPlan_upIdxs) ((Elab_dTypes.v_evalCtx ctx) dtb__1332)) dtb__1333) (Elab_dTypes.v_dtCtorName (plan).f_UpdateAccessPlan_upCtor)) ((v_recordFieldPats (plan).f_UpdateAccessPlan_upFieldCount) sp)) sp) body)) (fun (q : (Core_dTerm.t_CaseAlt, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1335; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1336 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TRecUpd (dtb__1332, (dtb__1335).Core_dTerm.f_CaseAlt_caseAltName, (Core_dTerm.v_binderPairs (dtb__1335).Core_dTerm.f_CaseAlt_caseAltBinders), (plan).f_UpdateAccessPlan_upFieldIndices, (dtb__1335).Core_dTerm.f_CaseAlt_caseAltBody)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1333; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1336 }))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))))
)))
# 1457 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAnnFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (value : Frontend_dAst.t_Expr) (ty : Frontend_dAst.t_Expr) (_usp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) ty)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1337; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1338; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1339 } -> (let tyVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1337) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1339) value) tyVal)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1340; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1341 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1340; B_dData_dTuple.f_Tuple3_t3_u1 = tyVal; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1341 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1475 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferPiFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (implicit : bool) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (dom : Frontend_dAst.t_Expr) (cod : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) dom)) (fun (pd : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pd with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1342; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1343; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1344 } -> (let domVal = ((Elab_dTypes.v_evalCtx ctx) dtb__1342) in (let isTypeDom = (Elab_dMeta.v_isTypeDomain domVal) in (let isLinDom = ((Elab_dMeta.v_isLinearType ec) domVal) in (let _ulvl = (Elab_dTypes.v_ctxDepth ctx) in (let ctx2 = (((Elab_dTypes.v_ctxBind name) dtb__1342) ctx) in (let badQty = (match qty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1349) -> (if implicit then true else isTypeDom)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) in (let badLinQty = (match qty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1348) -> (if (Frontend_dAst.v_qtyIsZero dtb__1348) then isLinDom else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) in (if badQty then (if implicit then (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_MultiplicityImplicit (name))) name) else (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_MultiplicityTypeDomain (name))) name)) else (if badLinQty then (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_LinearTypeNeedsOne (name))) name) else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx2) dtb__1344) cod)) (fun (pc : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pc with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1345; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1346; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1347 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TPi (name, implicit, (if isLinDom then Core_dTerm.C_Rig_Rig1 else (if implicit then ((Elab_dMeta.v_implicitBinderRig ec) domVal) else (((Elab_dMeta.v_rigOfQty false) isTypeDom) qty))), dtb__1342, dtb__1345)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType (((Core_dTerm.v_levelMax dtb__1343) dtb__1346))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1347 }))
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1539 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut8 = fn in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EVar (dtb__1350, dtb__1351) -> (if (dtb__1350 = "->") then (let nd_uscrut11 = args in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1352, dtb__1353) -> (match dtb__1353 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1354, dtb__1355) -> (match dtb__1355 with
  | B_dData_dList.C_List_Nil -> ((((((((((v_inferPiFuel (fuel - 1)) globals) ctx) ec) "_") false) B_dData_dMaybe.C_Maybe_Nothing) dtb__1352) dtb__1354) sp)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InvalidArrowType)
)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InvalidArrowType)
)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InvalidArrowType)
)) else (if (dtb__1350 = "Type") then (let nd_uscrut11 = args in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1356, dtb__1357) -> (match dtb__1356 with
  | Frontend_dAst.C_Expr_EInt (dtb__1358, dtb__1359) -> (match dtb__1357 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1358 < 0) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1359)) Base_dErrorCatalog_dElab.C_TcError_UniverseLevelNonNegative) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TType ((Core_dTerm.v_levelOfInt dtb__1358))); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType ((Core_dTerm.v_levelSucc (Core_dTerm.v_levelOfInt dtb__1358)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec })))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1351)) Base_dErrorCatalog_dElab.C_TcError_TypeLevelArg)
)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1351)) Base_dErrorCatalog_dElab.C_TcError_TypeLevelArg)
)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1351)) Base_dErrorCatalog_dElab.C_TcError_TypeLevelArg)
)) else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1360, dtb__1361) -> (if (Elab_dTerm_dSupport.v_isFieldSelectorName dtb__1360) then ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint) else (if (Frontend_dReserved.v_isOverCtorName dtb__1360) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1361)) B_dData_dMaybe.C_Maybe_Nothing) (Frontend_dReserved.v_overCtorShort dtb__1360)) (Frontend_dReserved.v_overCtorTargets dtb__1360))) (fun (t : string) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1361))) args) sp) hint))) else (match ((Elab_dTypes.v_ctxLookup dtb__1360) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1362) -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) dtb__1360) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1363) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__1363))) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1364; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1365; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1366 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1366) (Core_dTerm.C_Term_TGlobal (dtb__1360))) dtb__1364)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1365; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1366 }))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup dtb__1360) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1367) -> (if (((v_skipArithSpecForHint ec) dtb__1360) hint) then ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1367)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1368; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1369; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1370 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1370) (Core_dTerm.C_Term_TGlobal (dtb__1360))) dtb__1368)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1369; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1370 }))
  | _ -> failwith "DT: impossible branch"
))) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1360) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1371) -> (Base_dDiagnostic.C_Check_OkC (dtb__1371))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1367)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1372; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1373; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1374 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1374) (Core_dTerm.C_Term_TGlobal (dtb__1360))) dtb__1372)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1373; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1374 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1360) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1375) -> (Base_dDiagnostic.C_Check_OkC (dtb__1375))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__1361)) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (dtb__1360))) dtb__1360)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
)))
  | _ -> (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1376, dtb__1377) -> (if (Elab_dTerm_dSupport.v_isFieldSelectorName dtb__1376) then ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint) else (if (Frontend_dReserved.v_isOverCtorName dtb__1376) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1377)) B_dData_dMaybe.C_Maybe_Nothing) (Frontend_dReserved.v_overCtorShort dtb__1376)) (Frontend_dReserved.v_overCtorTargets dtb__1376))) (fun (t : string) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1377))) args) sp) hint))) else (match ((Elab_dTypes.v_ctxLookup dtb__1376) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1378) -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) dtb__1376) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1379) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__1379))) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1380; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1381; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1382 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1382) (Core_dTerm.C_Term_TGlobal (dtb__1376))) dtb__1380)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1381; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1382 }))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup dtb__1376) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1383) -> (if (((v_skipArithSpecForHint ec) dtb__1376) hint) then ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1383)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1384; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1385; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1386 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1386) (Core_dTerm.C_Term_TGlobal (dtb__1376))) dtb__1384)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1385; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1386 }))
  | _ -> failwith "DT: impossible branch"
))) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1376) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1387) -> (Base_dDiagnostic.C_Check_OkC (dtb__1387))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1383)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1388; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1389; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1390 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1390) (Core_dTerm.C_Term_TGlobal (dtb__1376))) dtb__1388)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1389; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1390 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1376) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1391) -> (Base_dDiagnostic.C_Check_OkC (dtb__1391))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__1377)) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (dtb__1376))) dtb__1376)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
)
))))
# 1612 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppGeneralFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1392, dtb__1393) -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1392) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1394) -> (Base_dDiagnostic.C_Check_OkC (dtb__1394))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
)))
# 1627 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppGeneralGoFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) fn)) (fun (pf : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pf with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1395; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1396; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1397 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) dtb__1397) dtb__1396) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1398; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1399; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1400 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1400) dtb__1395) dtb__1398)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1399; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1400 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 1643 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferArgsFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((((((((v_inferArgsGo 64) globals) ctx) ec) ty) args) sp) hint)))
# 1808 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferArgsGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let forced = ((Elab_dTypes.v_forceVal ec) ty) in (match forced with
  | Core_dTerm.C_Value_VPi (dtb__1401, dtb__1402, dtb__1403, dtb__1404, dtb__1405) -> (if dtb__1402 then (if ((Elab_dDict.v_isDictDomain ec) dtb__1404) then (if ((Elab_dDict.v_dictArgUnsolvedMeta ec) dtb__1404) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec) dtb__1404) dtb__1405) args) sp) hint) else ((Base_dCommon.v_bind (((((((v_constrainDictDomFuel (fuel - 1)) globals) ec) ctx) dtb__1404) args) sp)) (fun (ec0 : Elab_dTypes.t_Ec) -> (let nd_uscrut15 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec0) ((Elab_dTypes.v_forceVal ec0) dtb__1404)) sp) in (match nd_uscrut15 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__1406) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec0)) ((Elab_dTypes.v_forceVal ec0) dtb__1404)) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec0) dtb__1404) dtb__1405) args) sp) hint) else (if ((Elab_dDict.v_isRigidDictArg ec0) ((Elab_dTypes.v_forceVal ec0) dtb__1404)) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec0) dtb__1404) dtb__1405) args) sp) hint) else (Base_dDiagnostic.C_Check_ErrC (dtb__1406))))
  | Base_dDiagnostic.C_Check_OkC (dtb__1407) -> (match dtb__1407 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1408; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1409 } -> (let ty2 = ((Core_dEval.v_applyClosure dtb__1405) ((Elab_dTypes.v_evalCtx ctx) dtb__1408)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1409) ty2) args) sp) hint)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1410; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1411; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1412 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1408; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, dtb__1410)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1411; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1412 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))) else (if ((Elab_dDict.v_isMemberDomain ec) dtb__1404) then (match ((((Elab_dDict.v_memberLookup 64) (Elab_dTypes.v_ctxDepth ctx)) ec) dtb__1404) with
  | Elab_dDict.C_MemberLookup_MemberFound (dtb__1413, dtb__1414) -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1414) ((Core_dEval.v_applyClosure dtb__1405) dtb__1413)) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1415; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1416; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1417 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote (Elab_dTypes.v_ctxDepth ctx)) dtb__1413); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1415)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1416; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1417 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Elab_dDict.C_MemberLookup_MemberAbsent -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound ("row membership"))) "row membership")
  | Elab_dDict.C_MemberLookup_MemberAmbiguous (dtb__1418) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1419; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1420 } -> (let ec2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1420) Elab_dTypes.C_ConstraintKind_CkRow) m) dtb__1404) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ec2) ((Core_dEval.v_applyClosure dtb__1405) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1419))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1421; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1422; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1423 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1419; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1421)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1422; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1423 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | Elab_dDict.C_MemberLookup_MemberStuck -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1424; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1425 } -> (let ec2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1425) Elab_dTypes.C_ConstraintKind_CkRow) m) dtb__1404) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ec2) ((Core_dEval.v_applyClosure dtb__1405) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1424))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1426; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1427; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1428 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1424; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1426)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1427; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1428 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) else (if (((Elab_dMeta.v_isImplicitDomain ctx) ec) dtb__1404) then (if ((Elab_dMeta.v_isStringImplicitDomain ec) dtb__1404) then (match args with
  | B_dData_dList.C_List__x58__x58_ (dtb__1429, dtb__1430) -> (match (v_instArgOperand dtb__1429) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1431) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1431) dtb__1404)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1432; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1433 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1433) ((Core_dEval.v_applyClosure dtb__1405) ((Elab_dTypes.v_evalCtx ctx) dtb__1432))) dtb__1430) sp) hint)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1434; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1435; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1436 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1432; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1403 }, dtb__1434)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1435; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1436 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1437; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1438 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1438) ((Core_dEval.v_applyClosure dtb__1405) ((Elab_dTypes.v_evalCtx ctx) dtb__1437))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1439; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1440; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1441 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1437; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1403 }, dtb__1439)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1440; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1441 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1442; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1443 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1443) ((Core_dEval.v_applyClosure dtb__1405) ((Elab_dTypes.v_evalCtx ctx) dtb__1442))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1444; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1445; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1446 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1442; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1403 }, dtb__1444)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1445; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1446 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1447; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1448 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1448) ((Core_dEval.v_applyClosure dtb__1405) ((Elab_dTypes.v_evalCtx ctx) dtb__1447))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1449; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1450; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1451 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1447; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1403 }, dtb__1449)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1450; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1451 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)) else ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind)))) else (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | B_dData_dList.C_List__x58__x58_ (dtb__1452, dtb__1453) -> (let ec0 = (match hint with
  | B_dData_dMaybe.C_Maybe_Nothing -> ec
  | B_dData_dMaybe.C_Maybe_Just (dtb__1459) -> (if (((((v_remainingExplicitPis 64) ctx) ec) forced) = (B_dData_dList.v_length args)) then (match ((((v_tryUseHint ctx) dtb__1459) ec) forced) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ec
  | B_dData_dMaybe.C_Maybe_Just (dtb__1460) -> dtb__1460
  | _ -> failwith "DT: impossible branch"
) else ec)
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain ec0) sp) dtb__1401) dtb__1403) dtb__1404)) (fun (argRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind (((v_expandArgListLit ec0) dtb__1404) dtb__1452)) (fun (a2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec0) a2) dtb__1404)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1454; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1455 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1455) ((Core_dEval.v_applyClosure dtb__1405) ((Elab_dTypes.v_evalCtx ctx) dtb__1454))) dtb__1453) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1456; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1457; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1458 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1454; B_dData_dTuple.f_Tuple2_t2_u1 = argRig }, dtb__1456)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1457; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1458 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1461) -> (let nd_uscrut10 = ((Elab_dMeta.v_linFunArgs ec) forced) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | B_dData_dList.C_List__x58__x58_ (dtb__1462, dtb__1463) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_exprSpan dtb__1462)) Base_dErrorCatalog_dElab.C_TcError_TooManyArgs)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1464) -> (match dtb__1464 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1465; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1466 } -> (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | B_dData_dList.C_List__x58__x58_ (dtb__1467, dtb__1468) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain ec) sp) "_") ((Elab_dMeta.v_piBinderRig false) dtb__1465)) dtb__1465)) (fun (argRig2 : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind (((v_expandArgListLit ec) dtb__1465) dtb__1467)) (fun (a2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) a2) dtb__1465)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1469; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1470 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1470) dtb__1466) dtb__1468) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1471; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1472; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1473 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1469; B_dData_dTuple.f_Tuple2_t2_u1 = argRig2 }, dtb__1471)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1472; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1473 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | B_dData_dList.C_List__x58__x58_ (dtb__1474, dtb__1475) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_exprSpan dtb__1474)) Base_dErrorCatalog_dElab.C_TcError_TooManyArgs)
  | _ -> failwith "DT: impossible branch"
)
))))
# 1977 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_deferDictBinderFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1476; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1477 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ((((((Elab_dTypes.v_ecAddConstraint dtb__1477) Elab_dTypes.C_ConstraintKind_CkDict) m) ((Elab_dTypes.v_forceVal dtb__1477) dom)) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx))) ((Core_dEval.v_applyClosure clo) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1476))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1478; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1479; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1480 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1476; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, dtb__1478)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1479; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1480 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
# 1995 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_constrainDictDomFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (dom : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((Elab_dDict.v_dictClassArg ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (ec))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1481) -> (match ((Elab_dDict.v_dictArgKind ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (ec))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1482) -> (let nd_uscrut11 = dtb__1481 in (match nd_uscrut11 with
  | Core_dTerm.C_Value_VMeta (dtb__1483, dtb__1484) -> (match dtb__1484 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1481) dtb__1482) args) sp)) (fun (ecProbe : Elab_dTypes.t_Ec) -> (match ((Core_dTerm.v_metaLookup dtb__1483) (Elab_dTypes.v_ecSolTbl ecProbe)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1485) -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) dtb__1483) B_dData_dList.C_List_Nil) dtb__1485) with
  | Base_dDiagnostic.C_Check_OkC (dtb__1486) -> (Base_dDiagnostic.C_Check_OkC (((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__1486))))
  | Base_dDiagnostic.C_Check_ErrC (dtb__1487) -> (Base_dDiagnostic.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1481) dtb__1482) args) sp)
)
  | _ -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1481) dtb__1482) args) sp)
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 2023 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_constrainDictDomGoKFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (argTy : Core_dTerm.t_Value) (argKind : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (ec))
  | B_dData_dList.C_List__x58__x58_ (dtb__1488, dtb__1489) -> (let nd_uscrut11 = (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1488) in (match nd_uscrut11 with
  | Base_dDiagnostic.C_Check_OkC (dtb__1490) -> (match dtb__1490 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1491; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1492; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1493 } -> (let forced = ((Elab_dTypes.v_forceVal dtb__1493) dtb__1492) in (if (Core_dTerm.v_isTypeValue forced) then ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1493) ctx) argTy) argKind) dtb__1489) sp) else (if (((((Elab_dDict.v_argHeadMatchesKind globals) dtb__1493) ctx) forced) argKind) then (match ((((Elab_dMeta.v_convEc dtb__1493) (Elab_dTypes.v_ctxDepth ctx)) argTy) (Elab_dDict.v_neutralHeadOrSelf forced)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__1494) -> (Base_dDiagnostic.C_Check_OkC (dtb__1494))
  | Base_dDiagnostic.C_Check_ErrC (dtb__1495) -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1493) ctx) argTy) argKind) dtb__1489) sp)
  | _ -> failwith "DT: impossible branch"
) else ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1493) ctx) argTy) argKind) dtb__1489) sp))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__1496) -> (Base_dDiagnostic.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 2158 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithCheckFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((v_arithOpNameOf ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1497) -> ((((((((v_specializeArithCheckOpFuel (fuel - 1)) globals) ctx) ec) dtb__1497) args) expected) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))
# 2168 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithCheckOpFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut8 = args in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1498, dtb__1499) -> (match dtb__1499 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1500, dtb__1501) -> (match dtb__1501 with
  | B_dData_dList.C_List_Nil -> (if ((v_isNatTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1498) v_natTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1502; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1503 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1503) dtb__1500) v_natTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1504; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1505 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_natApp2 sp) op) dtb__1502) dtb__1504); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1505 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if ((v_isIntTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1498) v_intTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1506; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1507 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1507) dtb__1500) v_intTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1508; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1509 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_intApp2 sp) op) dtb__1506) dtb__1508); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1509 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if ((v_isFloatTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1498) v_floatTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1510; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1511 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1511) dtb__1500) v_floatTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1512; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1513 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_floatApp2 sp) op) dtb__1510) dtb__1512); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1513 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))))
# 2214 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((v_arithOpNameOf ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1514) -> (((((((v_specializeArithAppOpFuel (fuel - 1)) globals) ctx) ec) dtb__1514) args) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))
# 2224 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithAppOpFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1515, dtb__1516) -> (match dtb__1516 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1517, dtb__1518) -> (match dtb__1518 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1515)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1519; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1520; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1521 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1521) dtb__1517)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1522; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1523; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1524 } -> (if (if ((v_isNatTy dtb__1524) dtb__1520) then ((v_isNatTy dtb__1524) dtb__1523) else false) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_natApp2 sp) op) dtb__1519) dtb__1522); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1524 })))) else (if (if ((v_isIntTy dtb__1524) dtb__1520) then ((v_isIntTy dtb__1524) dtb__1523) else false) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_intApp2 sp) op) dtb__1519) dtb__1522); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1524 })))) else (if (if ((v_isFloatTy dtb__1524) dtb__1520) then ((v_isFloatTy dtb__1524) dtb__1523) else false) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_floatApp2 sp) op) dtb__1519) dtb__1522); B_dData_dTuple.f_Tuple3_t3_u1 = v_floatTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1524 })))) else (if (if ((v_isNatTy dtb__1524) dtb__1520) then ((v_isIntTy dtb__1524) dtb__1523) else false) then (match (v_isEIntExpr dtb__1517) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1525) -> ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_exprSpan dtb__1517)) dtb__1525)) (fun (bNat : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_natApp2 sp) op) dtb__1519) bNat); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1524 }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_intApp2 sp) op) (v_natToIntTerm dtb__1519)) dtb__1522); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1524 }))))
  | _ -> failwith "DT: impossible branch"
) else (if (if ((v_isIntTy dtb__1524) dtb__1520) then ((v_isNatTy dtb__1524) dtb__1523) else false) then (match (v_isEIntExpr dtb__1515) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1526) -> ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_exprSpan dtb__1515)) dtb__1526)) (fun (aNat : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_natApp2 sp) op) aNat) dtb__1522); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1524 }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_intApp2 sp) op) dtb__1519) (v_natToIntTerm dtb__1522)); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1524 }))))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))))
# 2260 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut6 = (v_handleOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_performOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1527) -> ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.infer") (fun (_u : int) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1528) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_listLitElems expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1529) -> ((Base_dCommon.v_bind ((((v_expandListLit ec) ((v_listLitFamily ec) ((Elab_dTypes.v_forceVal ec) expected))) dtb__1529) (Frontend_dAst.v_exprSpan expr))) (fun (e2 : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) e2) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dCompilerObs.v_obsDefCheckAt 3) "vuna.elab.term.core") (v_exprFormName expr)) (fun (_u : int) -> ((((((v_checkEFuelNoRow fuel) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1530) -> (match dtb__1530 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1531; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1532; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1533 } -> ((v_firstSuccessElseFirstError ((((((v_handleCheckCandidate fuel) globals) ctx) ec) expr) expected)) (v_handleCandidateOrder (v_isSimpleComp dtb__1531)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 2313 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRow = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if (v_doMarkerHead expr) then (match (v_decodeDoBlock expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1534) -> ((Base_dCommon.v_bind ((((((v_checkDoBlockFuel (fuel - 1)) globals) ctx) ec) dtb__1534) expected)) (fun (r : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1535) -> (Base_dDiagnostic.C_Check_OkC (dtb__1535))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) (v_doChainFallback dtb__1534)) expected)
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
) else ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) expr) expected))))
# 2404 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_overValueAppArgMatches = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arg : Frontend_dAst.t_Expr) (target : string) -> (let nd_uscrut6 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1536) -> (match dtb__1536 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__1537) -> ((((((v_argMatchesAgainst fuel) globals) ctx) ec) arg) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (dtb__1537).Elab_dTypes.f_DtCtor_dtCtorType))
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__1538) -> ((((((v_argMatchesAgainst fuel) globals) ctx) ec) arg) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1538))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (false))
)))
# 2413 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_argMatchesAgainst = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arg : Frontend_dAst.t_Expr) (ty : Core_dTerm.t_Value) -> (let nd_uscrut6 = (((v_stripImplicitPis ctx) ec) ty) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1539) -> (match dtb__1539 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1540; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1541 } -> (match ((((((v_checkEFuel fuel) globals) ctx) dtb__1541) arg) dtb__1540) with
  | Base_dDiagnostic.C_Check_OkC (dtb__1542) -> (Base_dDiagnostic.C_Check_OkC (true))
  | Base_dDiagnostic.C_Check_ErrC (dtb__1543) -> (Base_dDiagnostic.C_Check_OkC (false))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (false))
  | _ -> failwith "DT: impossible branch"
)))
# 2422 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_overValueAppArgMatchesAll = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arg : Frontend_dAst.t_Expr) (targets : string B_dData_dList.t_List) -> (((B_dClass_dTraversable.v_mapM (B_dData_dList.v_Traversable_u8d5b00b732ee433e_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_uf Base_dDiagnostic.v_Applicative_u83f629f6859439d4_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check)) (((((v_overValueAppArgMatches fuel) globals) ctx) ec) arg)) targets))
# 2433 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolveOverValueAppTarget = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (short : string) (targets : string B_dData_dList.t_List) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let nd_uscrut9 = ((B_dData_dList.v_filter ((((v_overValueAppCandidateMatches globals) ctx) ec) expected)) targets) in (match nd_uscrut9 with
  | B_dData_dList.C_List_Nil -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
  | B_dData_dList.C_List__x58__x58_ (dtb__1544, dtb__1545) -> (match dtb__1545 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__1544))
  | _ -> (match args with
  | B_dData_dList.C_List_Nil -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
  | B_dData_dList.C_List__x58__x58_ (dtb__1546, dtb__1547) -> ((Base_dCommon.v_bind ((((((v_overValueAppArgMatchesAll (fuel - 1)) globals) ctx) ec) dtb__1546) nd_uscrut9)) (fun (oks : bool B_dData_dList.t_List) -> (let nd_uscrut17 = ((v_selectByBools nd_uscrut9) oks) in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1548, dtb__1549) -> (match dtb__1549 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__1548))
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
))))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
)))
# 2457 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRowPlain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((((((v_checkEFuelNoRowPlainGo fuel) globals) ctx) ec) expr) expected)))
# 2461 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRowPlainGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut6 = expr in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EInterp (dtb__1550, dtb__1551) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EDo (dtb__1552, dtb__1553) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1554, dtb__1555, dtb__1556) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ERecord (dtb__1557, dtb__1558, dtb__1559) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EField (dtb__1560, dtb__1561, dtb__1562) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ELet (dtb__1563, dtb__1564, dtb__1565, dtb__1566) -> (((((((((v_checkLetFuel (fuel - 1)) globals) ctx) ec) dtb__1563) dtb__1564) dtb__1565) expected) (Frontend_dAst.v_nodeRefSpan dtb__1566))
  | Frontend_dAst.C_Expr_ECase (dtb__1567, dtb__1568, dtb__1569) -> ((((((((v_checkCaseFuel (fuel - 1)) globals) ctx) ec) dtb__1567) (v_altsToPairs dtb__1568)) expected) (Frontend_dAst.v_nodeRefSpan dtb__1569))
  | Frontend_dAst.C_Expr_EIf (dtb__1570, dtb__1571, dtb__1572, dtb__1573) -> ((Base_dCommon.v_bind ((((((v_checkCondBoolFuel (fuel - 1)) globals) ctx) ec) dtb__1570) (Frontend_dAst.v_nodeRefSpan dtb__1573))) (fun (pc : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1574; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1575 } -> (let attempt = ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1575) dtb__1571) expected)) (fun (pt : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pt with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1580; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1581 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1581) dtb__1572) expected)) (fun (pe : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pe with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1582; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1583 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (dtb__1574, dtb__1580, dtb__1582)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1583 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) in (match attempt with
  | Base_dDiagnostic.C_Check_OkC (dtb__1576) -> (Base_dDiagnostic.C_Check_OkC (dtb__1576))
  | Base_dDiagnostic.C_Check_ErrC (dtb__1577) -> (match ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) dtb__1575) expr) expected) with
  | Base_dDiagnostic.C_Check_OkC (dtb__1578) -> (Base_dDiagnostic.C_Check_OkC (dtb__1578))
  | Base_dDiagnostic.C_Check_ErrC (dtb__1579) -> (Base_dDiagnostic.C_Check_ErrC (dtb__1577))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_EPi (dtb__1584, dtb__1585, dtb__1586, dtb__1587, dtb__1588, dtb__1589) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EApp (dtb__1590, dtb__1591, dtb__1592) -> (match dtb__1590 with
  | Frontend_dAst.C_Expr_EVar (dtb__1593, dtb__1594) -> (if (dtb__1593 = "->") then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (if (dtb__1593 = "Type") then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (match dtb__1591 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1595, dtb__1596) -> (match dtb__1596 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1597, dtb__1598) -> (match dtb__1598 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut19 = (Frontend_dReserved.v_classify dtb__1593) in (match nd_uscrut19 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1599) -> (match dtb__1599 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1592)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsAscribe -> ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1597)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1600; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1601; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1602 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1602) dtb__1595) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1600))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1593, dtb__1594))) (B_dData_dList.C_List__x58__x58_ (dtb__1595, (B_dData_dList.C_List__x58__x58_ (dtb__1597, B_dData_dList.C_List_Nil))))) expected) (Frontend_dAst.v_nodeRefSpan dtb__1592))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1593, dtb__1594))) (B_dData_dList.C_List__x58__x58_ (dtb__1595, (B_dData_dList.C_List__x58__x58_ (dtb__1597, B_dData_dList.C_List_Nil))))) expected) (Frontend_dAst.v_nodeRefSpan dtb__1592))
))
  | _ -> (let nd_uscrut18 = (Frontend_dReserved.v_classify dtb__1593) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1603) -> (match dtb__1603 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1592)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1593, dtb__1594))) dtb__1591) expected) (Frontend_dAst.v_nodeRefSpan dtb__1592))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1593, dtb__1594))) dtb__1591) expected) (Frontend_dAst.v_nodeRefSpan dtb__1592))
))
)
  | _ -> (let nd_uscrut15 = (Frontend_dReserved.v_classify dtb__1593) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1604) -> (match dtb__1604 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1592)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1593, dtb__1594))) dtb__1591) expected) (Frontend_dAst.v_nodeRefSpan dtb__1592))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1593, dtb__1594))) dtb__1591) expected) (Frontend_dAst.v_nodeRefSpan dtb__1592))
))
)
  | _ -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__1593) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1605) -> (match dtb__1605 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1592)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1593, dtb__1594))) dtb__1591) expected) (Frontend_dAst.v_nodeRefSpan dtb__1592))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1593, dtb__1594))) dtb__1591) expected) (Frontend_dAst.v_nodeRefSpan dtb__1592))
))
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) dtb__1590) dtb__1591) expected) (Frontend_dAst.v_nodeRefSpan dtb__1592))
)
  | Frontend_dAst.C_Expr_ELam (dtb__1606, dtb__1607, dtb__1608) -> ((((((((v_checkLamFuel (fuel - 1)) globals) ctx) ec) dtb__1606) dtb__1607) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608))
  | Frontend_dAst.C_Expr_EFloat (dtb__1609, dtb__1610) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1611) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1612) -> (match dtb__1612 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1613; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1614 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1614) dtb__1613) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1615, dtb__1616, dtb__1617) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1618) -> (match dtb__1618 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1619; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1620 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1620) dtb__1619) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1621) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1622) -> (match dtb__1622 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1623; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1624 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1624) dtb__1623) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1625) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1626) -> (match dtb__1626 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1627; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1628 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1628) dtb__1627) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1629) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1630) -> (match dtb__1630 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1631; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1632 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1632) dtb__1631) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1633) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1634) -> (match dtb__1634 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1635; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1636 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1636) dtb__1635) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1637, dtb__1638, dtb__1639, dtb__1640, dtb__1641) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1642) -> (match dtb__1642 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1643; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1644 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1644) dtb__1643) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1645, dtb__1646) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1647) -> (match dtb__1647 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1648; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1649 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1649) dtb__1648) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1650, dtb__1651) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1652) -> (match dtb__1652 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1653; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1654 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1654) dtb__1653) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1655, dtb__1656) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1657) -> (match dtb__1657 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1658; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1659 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1659) dtb__1658) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1660) -> (match dtb__1660 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1661, dtb__1662) -> (match dtb__1662 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1661 = Base_dIntrinsics.v_floatTypeName) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TFloat (dtb__1609)); B_dData_dTuple.f_Tuple2_t2_u1 = ec })) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1663) -> (match dtb__1663 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1664; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1665 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1665) dtb__1664) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1666) -> (match dtb__1666 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1667; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1668 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1668) dtb__1667) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1669) -> (match dtb__1669 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1670; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1671 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1671) dtb__1670) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1672, dtb__1673, dtb__1674) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1675) -> (match dtb__1675 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1676; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1677 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1677) dtb__1676) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1678, dtb__1679, dtb__1680, dtb__1681, dtb__1682) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1683) -> (match dtb__1683 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1684; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1685 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1685) dtb__1684) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1686) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1610)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1687) -> (match dtb__1687 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1688; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1689 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1689) dtb__1688) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1690, dtb__1691) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EStr (dtb__1692, dtb__1693) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1694) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1695) -> (match dtb__1695 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1696; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1697 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1697) dtb__1696) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1698, dtb__1699, dtb__1700) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1701) -> (match dtb__1701 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1702; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1703 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1703) dtb__1702) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1704) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1705) -> (match dtb__1705 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1706; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1707 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1707) dtb__1706) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1708) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1709) -> (match dtb__1709 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1710; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1711 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1711) dtb__1710) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1712) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1713) -> (match dtb__1713 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1714; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1715 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1715) dtb__1714) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1716) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1717) -> (match dtb__1717 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1718; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1719 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1719) dtb__1718) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1720, dtb__1721, dtb__1722, dtb__1723, dtb__1724) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1725) -> (match dtb__1725 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1726; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1727 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1727) dtb__1726) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1728, dtb__1729) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1730) -> (match dtb__1730 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1731; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1732 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1732) dtb__1731) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1733, dtb__1734) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1735) -> (match dtb__1735 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1736; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1737 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1737) dtb__1736) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1738, dtb__1739) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1740) -> (match dtb__1740 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1741; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1742 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1742) dtb__1741) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1743) -> (match dtb__1743 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1744, dtb__1745) -> (match dtb__1745 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1744 = Base_dIntrinsics.v_strTypeName) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TStr (dtb__1692)); B_dData_dTuple.f_Tuple2_t2_u1 = ec })) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1746) -> (match dtb__1746 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1747; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1748 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1748) dtb__1747) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1749) -> (match dtb__1749 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1750; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1751 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1751) dtb__1750) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1752) -> (match dtb__1752 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1753; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1754 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1754) dtb__1753) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1755, dtb__1756, dtb__1757) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1758) -> (match dtb__1758 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1759; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1760 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1760) dtb__1759) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1761, dtb__1762, dtb__1763, dtb__1764, dtb__1765) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1766) -> (match dtb__1766 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1767; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1768 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1768) dtb__1767) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1769) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1693)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1770) -> (match dtb__1770 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1771; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1772 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1772) dtb__1771) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1773, dtb__1774) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EInt (dtb__1775, dtb__1776) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1777) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1778) -> (match dtb__1778 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1779; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1780 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1780) dtb__1779) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1781, dtb__1782, dtb__1783) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1784) -> (match dtb__1784 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1785; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1786 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1786) dtb__1785) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1787) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1788) -> (match dtb__1788 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1789; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1790 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1790) dtb__1789) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1791) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1792) -> (match dtb__1792 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1793; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1794 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1794) dtb__1793) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1795) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1796) -> (match dtb__1796 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1797; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1798 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1798) dtb__1797) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1799) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1800) -> (match dtb__1800 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1801; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1802 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1802) dtb__1801) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1803, dtb__1804, dtb__1805, dtb__1806, dtb__1807) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1808) -> (match dtb__1808 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1809; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1810 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1810) dtb__1809) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1811, dtb__1812) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1813) -> (match dtb__1813 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1814; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1815 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1815) dtb__1814) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1816, dtb__1817) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1818) -> (match dtb__1818 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1819; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1820 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1820) dtb__1819) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1821, dtb__1822) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1823) -> (match dtb__1823 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1824; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1825 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1825) dtb__1824) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1826) -> (match dtb__1826 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1827, dtb__1828) -> (match dtb__1828 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1827 = Base_dIntrinsics.v_natTypeName) then ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_nodeRefSpan dtb__1776)) dtb__1775)) (fun (t : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = t; B_dData_dTuple.f_Tuple2_t2_u1 = ec })))) else (if (dtb__1827 = Base_dIntrinsics.v_intTypeName) then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1829) -> (match dtb__1829 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1830; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1831 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1831) dtb__1830) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1832) -> (match dtb__1832 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1833; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1834 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1834) dtb__1833) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1835) -> (match dtb__1835 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1836; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1837 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1837) dtb__1836) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1838, dtb__1839, dtb__1840) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1841) -> (match dtb__1841 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1842; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1843 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1843) dtb__1842) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1844, dtb__1845, dtb__1846, dtb__1847, dtb__1848) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1849) -> (match dtb__1849 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1850; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1851 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1851) dtb__1850) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1852) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1776)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1853) -> (match dtb__1853 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1854; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1855 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1855) dtb__1854) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1856, dtb__1857) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__1858, dtb__1859) -> (if (Frontend_dReserved.v_isHoleName dtb__1858) then (let pmeta = (((((Elab_dMetaSpans.v_newHoleMeta ctx) ec) (Frontend_dAst.v_nodeRefSpan dtb__1859)) expected) (Frontend_dReserved.v_holeNameOf dtb__1858)) in (match pmeta with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1860; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1861 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1860; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1861 }))
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = (Frontend_dReserved.v_classify dtb__1858) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1862) -> (match dtb__1862 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1863, dtb__1864) -> ((Base_dCommon.v_bind (((((((v_resolveOverValueTarget globals) ctx) ec) dtb__1863) dtb__1864) expected) (Frontend_dAst.v_nodeRefSpan dtb__1859))) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1859))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1859))))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__1865, dtb__1866) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1859)) (B_dData_dMaybe.C_Maybe_Just (expected))) dtb__1865) dtb__1866)) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1859))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1859))))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1858, dtb__1859))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1859))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1858, dtb__1859))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1859))
)))
  | _ -> failwith "DT: impossible branch"
))))
# 2743 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind ((Elab_dTerm_dSupport.v_checkBindingSigs rec_u) binds)) (fun (_u : int) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (fuel - 1)) ec) binds)) (fun (binds2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx) ec) binds2) body) rec_u) expected) sp)))))))
# 2896 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind ((Elab_dTerm_dSupport.v_checkBindingSigs rec_u) binds)) (fun (_u : int) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (fuel - 1)) ec) binds)) (fun (binds2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx) ec) binds2) body) rec_u) sp)))))))
# 2906 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetGoFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : bool) (mc7 : Core_dTerm.t_Value) (mc8 : Base_dLoc.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1867, dtb__1868) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((((((((((v_checkLetOneFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1867) dtb__1868) mc5) mc6) mc7) mc8))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc7))
  | _ -> failwith "DT: impossible branch"
))
# 2915 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetOneFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bnd : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match (B_dData_dTuple_dOps.v_firstOf bnd) with
  | Frontend_dAst.C_Pat_PVar (dtb__1869, dtb__1870) -> (let value = (B_dData_dTuple_dOps.v_secondOf bnd) in ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1871; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1872; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1873 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1872) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1869) dtb__1872) ctx) in (let ec1a = ((((v_recordBinderAt dtb__1869) ((v_binderSpanFor dtb__1869) (Frontend_dAst.v_nodeRefSpan dtb__1870))) ctx2) dtb__1873) in ((Base_dCommon.v_bind (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx2) ec1a) rest) body) rec_u) expected) sp)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1874; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1875 } -> (let bodyTerm2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1875) ctx) rig) dtb__1872) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1874) else dtb__1874) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (dtb__1869, rig, B_dData_dMaybe.C_Maybe_Nothing, ((Base_dLoc.v_spanAtName dtb__1869) (Frontend_dAst.v_nodeRefSpan dtb__1870)), bodyTerm2)), dtb__1871, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1875 })))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Pat_PWild (dtb__1876) -> (let value = (B_dData_dTuple_dOps.v_secondOf bnd) in ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1877; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1878; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1879 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1878) in ((Base_dCommon.v_bind (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx) dtb__1879) rest) body) rec_u) expected) sp)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1880; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1881 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam ("_", rig, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.v_nodeRefSpan dtb__1876), (((Core_dTerm.v_shift 0) 1) dtb__1880))), dtb__1877, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1881 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Pat_PAs (dtb__1882, dtb__1883, dtb__1884) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PCon (dtb__1885, dtb__1886, dtb__1887) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PInt (dtb__1888, dtb__1889) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PStr (dtb__1890, dtb__1891) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PRecord (dtb__1892, dtb__1893, dtb__1894) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | _ -> failwith "DT: impossible branch"
)))
# 2968 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetGoFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut8 = binds in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1895, dtb__1896) -> (match dtb__1895 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1897; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1898 } -> (match dtb__1897 with
  | Frontend_dAst.C_Pat_PVar (dtb__1899, dtb__1900) -> (((((((((((v_inferLetBoundFuel (fuel - 1)) globals) ctx) ec) dtb__1899) dtb__1898) dtb__1896) body) rec_u) ((v_binderSpanFor dtb__1899) (Frontend_dAst.v_nodeRefSpan dtb__1900))) sp)
  | Frontend_dAst.C_Pat_PWild (dtb__1901) -> ((((((((((v_inferLetIgnoredFuel (fuel - 1)) globals) ctx) ec) dtb__1898) dtb__1896) body) rec_u) (Frontend_dAst.v_nodeRefSpan dtb__1901)) sp)
  | Frontend_dAst.C_Pat_PAs (dtb__1902, dtb__1903, dtb__1904) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1898, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1897; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1896), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1897)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1897)))))
  | Frontend_dAst.C_Pat_PCon (dtb__1905, dtb__1906, dtb__1907) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1898, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1897; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1896), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1897)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1897)))))
  | Frontend_dAst.C_Pat_PInt (dtb__1908, dtb__1909) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1898, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1897; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1896), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1897)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1897)))))
  | Frontend_dAst.C_Pat_PStr (dtb__1910, dtb__1911) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1898, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1897; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1896), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1897)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1897)))))
  | Frontend_dAst.C_Pat_PRecord (dtb__1912, dtb__1913, dtb__1914) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1898, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1897; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1896), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1897)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1897)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) body)
  | _ -> failwith "DT: impossible branch"
))))
# 2986 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetBoundFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (value : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (binderSp : Base_dLoc.t_Span) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1915; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1916; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1917 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1916) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) dtb__1916) ctx) in (let ec1a = ((((v_recordBinderAt name) binderSp) ctx2) dtb__1917) in ((Base_dCommon.v_bind ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx2) ec1a) rest) body) rec_u) sp)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1918; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1919; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1920 } -> (let bodyTerm2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1920) ctx) rig) dtb__1916) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1918) else dtb__1918) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, bodyTerm2)), dtb__1915, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1919; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1920 })))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3009 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetIgnoredFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (value : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (binderSp : Base_dLoc.t_Span) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1921; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1922; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1923 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1922) in ((Base_dCommon.v_bind ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx) dtb__1923) rest) body) rec_u) sp)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1924; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1925; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1926 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam ("_", rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, (((Core_dTerm.v_shift 0) 1) dtb__1924))), dtb__1921, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1925; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1926 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3118 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelHint = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1927) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_performOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1928) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1929) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match expr with
  | Frontend_dAst.C_Expr_EApp (dtb__1930, dtb__1931, dtb__1932) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) dtb__1930) dtb__1931) (Frontend_dAst.v_nodeRefSpan dtb__1932)) (B_dData_dMaybe.C_Maybe_Just (expected)))
  | _ -> (((((v_inferEFuel fuel) globals) ctx) ec) expr)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 3405 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkByInferFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut6 = ((((((v_inferEFuelHint (fuel - 1)) globals) ctx) ec) expr) expected) in (match nd_uscrut6 with
  | Base_dDiagnostic.C_Check_OkC (dtb__1933) -> (match dtb__1933 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1934; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1935; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1936 } -> (match ((((v_coerceTerm dtb__1936) expected) dtb__1935) dtb__1934) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1937) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1937; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__1936) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__1936) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__1935) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__1938) -> (match ((((((v_tryEffLift ctx) globals) dtb__1936) expected) dtb__1935) dtb__1934) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1939) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1939); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) (B_dData_dTuple_dOps.v_secondOf dtb__1939)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_unhandledEffectLabel dtb__1936) expected) dtb__1935) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1940) -> ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> ((Elab_dTerm_dSupport.v_withEffectLabels dtb__1940) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldEffect (("actual: " ^ (Core_dEval.v_showValue dtb__1935))))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldEffect (("expected: " ^ (Core_dEval.v_showValue expected))))) d))))) (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dErrorCatalog_dElab.C_TcError_UnhandledEffects ((v_joinEffectLabels dtb__1940)))) (v_joinEffectLabels dtb__1940)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_exprSpan expr)) dtb__1938)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb__1941) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1934; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__1941) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__1942) -> (Base_dDiagnostic.C_Check_ErrC (dtb__1942))
  | _ -> failwith "DT: impossible branch"
))))
# 3426 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLamFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dLoc.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1943, dtb__1944) -> (match dtb__1943 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1945; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1946 } -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let forced = ((Elab_dTypes.v_forceVal mc3) mc6) in (let nd_uscrut16 = forced in (match nd_uscrut16 with
  | Core_dTerm.C_Value_VFloat (dtb__1947) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VIf (dtb__1948, dtb__1949, dtb__1950) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VBool (dtb__1951) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VStr (dtb__1952) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VNat (dtb__1953) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VInt (dtb__1954) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VProj (dtb__1955, dtb__1956, dtb__1957, dtb__1958, dtb__1959) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VCase (dtb__1960, dtb__1961) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VCon (dtb__1962, dtb__1963) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VApp (dtb__1964, dtb__1965) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VMeta (dtb__1966, dtb__1967) -> (match dtb__1967 with
  | B_dData_dList.C_List_Nil -> (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (match (((Elab_dMetaSpans.v_newMetaAt mc7) mc2) mc3) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1968; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1969 } -> (let domVal = ((Elab_dTypes.v_evalCtx mc2) dtb__1968) in (match (((Elab_dMetaSpans.v_newMetaAt mc7) mc2) dtb__1969) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1970; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1971 } -> (let piVal = (Core_dTerm.C_Value_VPi ("_", false, Core_dTerm.C_Rig_RigOmega, domVal, { Core_dTerm.f_Closure_closureEnv = B_dData_dList.C_List_Nil; Core_dTerm.f_Closure_closureBody = dtb__1970 })) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl dtb__1971)) (Elab_dTypes.v_ecSolsP dtb__1971)) lvl) dtb__1966) B_dData_dList.C_List_Nil) piVal) with
  | Base_dDiagnostic.C_Check_OkC (dtb__1972) -> ((((((((v_checkLamFuel (mc0 - 1)) mc1) mc2) ((Elab_dTypes.v_ecPutSols dtb__1971) (Core_dTerm.v_solsList dtb__1972))) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1945; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1946 }, dtb__1944))) mc5) piVal) mc7)
  | Base_dDiagnostic.C_Check_ErrC (dtb__1973) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
)
  | Core_dTerm.C_Value_VNeutral (dtb__1974) -> (let nd_uscrut18 = ((Elab_dMeta.v_linFunArgs mc3) forced) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1975) -> (match dtb__1975 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1976; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1977 } -> (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1945) dtb__1976) mc2) in (let ecA = ((((v_recordBinderAt dtb__1945) dtb__1946) ctx2) mc3) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain mc3) mc7) dtb__1945) ((Elab_dMeta.v_piBinderRig false) dtb__1976)) dtb__1976)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) ecA) dtb__1944) mc5) dtb__1977) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1978; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1979 } -> (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1979) mc2) lamRig) dtb__1976) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1978) else dtb__1978) in (let slot = ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__1976)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) dtb__1977)))) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__1945, lamRig, slot, dtb__1946, inner2)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1979 }))))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VLam (dtb__1980, dtb__1981, dtb__1982) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VType (dtb__1983) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VPi (dtb__1984, dtb__1985, dtb__1986, dtb__1987, dtb__1988) -> (if dtb__1985 then (if (if ((Elab_dDict.v_isDictDomain mc3) dtb__1987) then true else (((Elab_dMeta.v_isImplicitDomain mc2) mc3) dtb__1987)) then (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let v = ((Elab_dMeta.v_freshVarValue dtb__1984) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1984) dtb__1987) mc2) in (let expected2 = ((Core_dEval.v_applyClosure dtb__1988) v) in ((Base_dCommon.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) mc3) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1945; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1946 }, dtb__1944))) mc5) expected2) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1989; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1990 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__1984, dtb__1986, ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__1987)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) expected2)))), Base_dLoc.v_spanEmpty, dtb__1989)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1990 }))
  | _ -> failwith "DT: impossible branch"
))))))) else ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind)) else (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let v = ((Elab_dMeta.v_freshVarValue dtb__1984) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1945) dtb__1987) mc2) in (let ecA = ((((v_recordBinderAt dtb__1945) dtb__1946) ctx2) mc3) in (let expected2 = ((Core_dEval.v_applyClosure dtb__1988) v) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain mc3) mc7) dtb__1945) dtb__1986) dtb__1987)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) ecA) dtb__1944) mc5) expected2) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1991; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1992 } -> (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1992) mc2) lamRig) dtb__1987) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1991) else dtb__1991) in (let slot0 = ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__1987)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) expected2)))) in (let slot = (if ((Elab_dMeta.v_ctxHasLinear mc3) mc2) then (if (((Elab_dMeta.v_termHasOuterLinear mc3) ctx2) dtb__1991) then (Core_dTerm.v_markLamLinear slot0) else slot0) else slot0) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__1945, lamRig, slot, dtb__1946, inner2)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1992 })))))
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6))
  | _ -> failwith "DT: impossible branch"
))
# 3548 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut5 = expr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EFloat (dtb__1993, dtb__1994) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EInterp (dtb__1995, dtb__1996) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EDo (dtb__1997, dtb__1998) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1999, dtb__2000, dtb__2001) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ERecord (dtb__2002, dtb__2003, dtb__2004) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EField (dtb__2005, dtb__2006, dtb__2007) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EIf (dtb__2008, dtb__2009, dtb__2010, dtb__2011) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ECase (dtb__2012, dtb__2013, dtb__2014) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ELet (dtb__2015, dtb__2016, dtb__2017, dtb__2018) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EPi (dtb__2019, dtb__2020, dtb__2021, dtb__2022, dtb__2023, dtb__2024) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EApp (dtb__2025, dtb__2026, dtb__2027) -> (match dtb__2025 with
  | Frontend_dAst.C_Expr_EVar (dtb__2028, dtb__2029) -> (if (if (dtb__2028 = "->") then true else (dtb__2028 = "Type")) then (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr) else (match ((Elab_dTypes.v_ctxLookup dtb__2028) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2030) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2028) then (match (((((((v_inferAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__2028) dtb__2026) (Frontend_dAst.v_nodeRefSpan dtb__2029)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__2031) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Base_dDiagnostic.C_Check_OkC (dtb__2032) -> (Base_dDiagnostic.C_Check_OkC (dtb__2032))
  | _ -> failwith "DT: impossible branch"
) else (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
)
  | Frontend_dAst.C_Expr_ELam (dtb__2033, dtb__2034, dtb__2035) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EStr (dtb__2036, dtb__2037) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EInt (dtb__2038, dtb__2039) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EVar (dtb__2040, dtb__2041) -> (match ((Elab_dTypes.v_ctxLookup dtb__2040) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2042) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_typeLookup globals) ec) dtb__2040) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2043) -> (match (Core_dTerm.v_typeLevelOf ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2043))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2044) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_typeHeadTerm ec) dtb__2040); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2044; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 3594 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkTypeInferFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2045; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2046; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2047 } -> (let forced = ((Elab_dTypes.v_forceVal dtb__2047) dtb__2046) in (match (Core_dTerm.v_typeLevelOf forced) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2048) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2045; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2048; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2047 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dErrorCatalog_dElab.C_TcError_ExpectedType (((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__2046)))) ((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__2046))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
# 3612 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__2049, dtb__2050) -> (if (Frontend_dReserved.v_isOverCtorName dtb__2049) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__2050)) (B_dData_dMaybe.C_Maybe_Just (expected))) (Frontend_dReserved.v_overCtorShort dtb__2049)) (Frontend_dReserved.v_overCtorTargets dtb__2049))) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__2050))) args) expected) sp))) else (if (Frontend_dReserved.v_isOverValueName dtb__2049) then ((Base_dCommon.v_bind (((((((((v_resolveOverValueAppTarget (fuel - 1)) globals) ctx) ec) (Frontend_dReserved.v_overValueShort dtb__2049)) (Frontend_dReserved.v_overValueTargets dtb__2049)) args) expected) sp)) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__2050))) args) expected) sp))) else (match ((Elab_dTypes.v_ctxLookup dtb__2049) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2051) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((Elab_dMeta.v_isSortVal ec) expected) then (match ((Elab_dMeta.v_typeNameOfDualCtor ec) dtb__2049) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2052) -> ((((((((v_checkAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__2052) args) expected) (Frontend_dAst.v_nodeRefSpan dtb__2050))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2049) then ((((((((v_checkAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__2049) args) expected) (Frontend_dAst.v_nodeRefSpan dtb__2050)) else ((((((((((v_checkAppByValueFuel fuel) globals) ctx) ec) fn) dtb__2049) args) expected) sp) (Frontend_dAst.v_nodeRefSpan dtb__2050)))
  | _ -> failwith "DT: impossible branch"
) else ((((((((((v_checkAppByValueFuel fuel) globals) ctx) ec) fn) dtb__2049) args) expected) sp) (Frontend_dAst.v_nodeRefSpan dtb__2050)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
)))
# 3645 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppByValueFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) (vsp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut10 = (((Elab_dMeta.v_valueLookup globals) ec) name) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2053) -> (match dtb__2053 with
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__2054) -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__2055) -> ((((((((v_checkAppCtorFuel (fuel - 1)) globals) ctx) ec) name) args) expected) vsp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 3658 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppUnderTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCommon.v_bind (((((((v_inferAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2056; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2057; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2058 } -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2058) (Elab_dTypes.v_ctxDepth ctx)) expected) (Core_dTerm.C_Value_VType (dtb__2057)))) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2056; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3669 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppUnderTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match (((Elab_dMeta.v_typeHeadLookup globals) ec) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2059) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2059)) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2060; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2061; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2062 } -> (match (Core_dTerm.v_typeLevelOf ((Elab_dTypes.v_forceVal dtb__2062) dtb__2061)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2063) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((v_typeAppTerm dtb__2062) name) dtb__2060); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2063; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2062 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_AppliedNotType (name))) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 3760 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeEqAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if ((Elab_dDict.v_isEqMethod ec) name) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2064, dtb__2065) -> (match dtb__2065 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2066, dtb__2067) -> (match dtb__2067 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2064)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2068; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2069; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2070 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__2070) dtb__2066)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2071; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2072; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2073 } -> (let nd_uscrut29 = (((((v_coerceNatOperands dtb__2073) dtb__2069) dtb__2072) dtb__2068) dtb__2071) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2073) (Elab_dTypes.v_ctxDepth ctx)) dtb__2069) dtb__2072)) (fun (ec3 : Elab_dTypes.t_Ec) -> ((((((((Elab_dDict.v_specializeEqTy globals) ctx) name) dtb__2068) dtb__2071) sp) dtb__2069) ec3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2074) -> (match dtb__2074 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2075; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2076; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2077 } -> ((((((((Elab_dDict.v_specializeEqTy globals) ctx) name) dtb__2076) dtb__2077) sp) (B_dData_dTuple_dOps.v_firstOf dtb__2075)) dtb__2073)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))
# 3784 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeCmpAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if ((Elab_dDict.v_isCmpMethod ec) name) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2078, dtb__2079) -> (match dtb__2079 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2080, dtb__2081) -> (match dtb__2081 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2078)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2082; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2083; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2084 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__2084) dtb__2080)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2085; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2086; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2087 } -> (let nd_uscrut29 = (((((v_coerceNatOperands dtb__2087) dtb__2083) dtb__2086) dtb__2082) dtb__2085) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2087) (Elab_dTypes.v_ctxDepth ctx)) dtb__2083) dtb__2086)) (fun (ec3 : Elab_dTypes.t_Ec) -> ((((((((Elab_dDict.v_specializeCmpTy globals) ctx) name) dtb__2082) dtb__2085) sp) dtb__2083) ec3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2088) -> (match dtb__2088 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2089; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2090; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2091 } -> ((((((((Elab_dDict.v_specializeCmpTy globals) ctx) name) dtb__2090) dtb__2091) sp) (B_dData_dTuple_dOps.v_firstOf dtb__2089)) dtb__2087)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))
# 3810 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeOpAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if (name = Base_dIntrinsics.v_interpMethodName) then (((((((v_specializeInterpPrimApp (fuel - 1)) globals) ctx) ec) name) args) sp) else ((Base_dCommon.v_bind (((((((v_specializeEqAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2092) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2092))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeCmpAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r2 : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2093) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2093))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeBoolAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r3 : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2094) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2094))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_specializeArithAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))
# 3847 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeInterpPrimApp = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (_uname : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (_usp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2095, dtb__2096) -> (match dtb__2096 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2095)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2097; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2098; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2099 } -> (let tyv = ((Elab_dTypes.v_forceVal dtb__2099) dtb__2098) in (if (v_isStringTyValue tyv) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2097; B_dData_dTuple.f_Tuple3_t3_u1 = tyv; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2099 })))) else (if (if ((v_isIntTy dtb__2099) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2099) Base_dIntrinsics.v_intTypeName)) else false) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromIntTerm dtb__2097); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2099 })))) else (if (if ((v_isNatTy dtb__2099) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2099) Base_dIntrinsics.v_natTypeName)) else false) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromIntTerm (v_natToIntTerm dtb__2097)); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2099 })))) else (if (if ((v_isFloatTy dtb__2099) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2099) Base_dIntrinsics.v_floatTypeName)) else false) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromFloatTerm dtb__2097); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2099 })))) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))))
# 3887 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeBoolAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if (if (name = "&&") then true else (name = "||")) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2100, dtb__2101) -> (match dtb__2101 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2102, dtb__2103) -> (match dtb__2103 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__2100) Elab_dPrelude.v_boolTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2104; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2105 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__2105) dtb__2102) Elab_dPrelude.v_boolTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2106; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2107 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((Elab_dDict.v_boolShortCircuit name) dtb__2104) dtb__2106); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2107 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_NeedsTwoArgs (name))) name)
)
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_NeedsTwoArgs (name))) name)
)
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_NeedsTwoArgs (name))) name)
)) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))
# 3908 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppGeneralFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__2108, dtb__2109) -> ((Base_dCommon.v_bind ((((((((v_specializeArithCheckFuel (fuel - 1)) globals) ctx) ec) dtb__2108) args) expected) sp)) (fun (arith : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (let nd_uscrut11 = arith in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_skipArithSpecForExpected ec) dtb__2108) expected) then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__2108) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (let nd_uscrut14 = mspec in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2110) -> (match dtb__2110 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2111; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2112; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2113 } -> (match ((((v_coerceTerm dtb__2113) expected) dtb__2112) dtb__2111) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2114) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2114; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2113 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2113) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2112)) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2111; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2115) -> (match dtb__2115 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2116; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2117 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2116; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2117 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
)))
# 4175 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppCtorFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((Elab_dMeta.v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2118) -> (let nd_uscrut10 = ((((v_ctorFamilyArgs ec) ctx) dtb__2118) expected) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__2118))) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2119; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2120; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2121 } -> (let ctorTerm = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2121) (Core_dTerm.C_Term_TGlobal (name))) dtb__2119)) in (match ((((v_coerceTerm dtb__2121) expected) dtb__2120) ctorTerm) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2122) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2121 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__2121) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2120) with
  | Base_dDiagnostic.C_Check_OkC (dtb__2123) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2123) (Core_dTerm.C_Term_TGlobal (name))) dtb__2119)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2123 }))
  | Base_dDiagnostic.C_Check_ErrC (dtb__2124) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_CtorError ((Frontend_dAst.v_ctorDisplayName name), (Base_dDiagnostic.v_diagText dtb__2124)))) (Frontend_dAst.v_ctorDisplayName name)) (Base_dDiagnostic.v_diagText dtb__2124))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2125) -> (match dtb__2125 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2126; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2127; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2128 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) dtb__2128) dtb__2127) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2129; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2130; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2131 } -> (let allArgs = ((B_dData_dList.v_append dtb__2126) dtb__2129) in (match ((((v_coerceTerm dtb__2131) expected) dtb__2130) ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2131) (Core_dTerm.C_Term_TGlobal (name))) allArgs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2132) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2132; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2131 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__2131) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2130) with
  | Base_dDiagnostic.C_Check_OkC (dtb__2133) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2133) (Core_dTerm.C_Term_TGlobal (name))) allArgs)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2133 }))
  | Base_dDiagnostic.C_Check_ErrC (dtb__2134) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_CtorError ((Frontend_dAst.v_ctorDisplayName name), (Base_dDiagnostic.v_diagText dtb__2134)))) (Frontend_dAst.v_ctorDisplayName name)) (Base_dDiagnostic.v_diagText dtb__2134))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 4540 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabDoChain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (plan : t_DoPlan) (steps : t_DoChainStep B_dData_dList.t_List) (last : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut7 = steps in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2135, dtb__2136) -> (match dtb__2135 with
  | C_DoChainStep_DoChainStep (dtb__2137, dtb__2138, dtb__2139, dtb__2140) -> (match (((Elab_dMetaSpans.v_newMetaAt dtb__2139) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2141; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2142 } -> (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2141) in (let mArgTy = ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) aVal) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__2137) aVal) ctx) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain dtb__2142) dtb__2139) "_") (plan).f_DoPlan_planRigE) mArgTy)) (fun (argRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__2142) dtb__2138) mArgTy)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2143; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2144 } -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain dtb__2144) dtb__2139) dtb__2137) (plan).f_DoPlan_planInnerRig) aVal)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx2) dtb__2144) plan) dtb__2136) last)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2145; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2146 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((((((((((v_doBindAppTerm dtb__2144) dtb__2146) ctx) dtb__2139) dtb__2140) plan) dtb__2137) aVal) dtb__2143) argRig) lamRig) dtb__2145); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2146 }))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) last) ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) (plan).f_DoPlan_planAVal))
  | _ -> failwith "DT: impossible branch"
))))
# 4574 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkDoBlockFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (chain : t_DoChain) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut6 = ((((v_doBlockShapeOf globals) ctx) ec) (chain).f_DoChain_doChainCanonical) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2147) -> (match dtb__2147 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2148; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2149; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2150 } -> (let nd_uscrut15 = ((v_splitDoExpected ec) expected) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2152 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) dtb__2152) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2153; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2154 } -> (let mVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2151) in (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2153) in ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) dtb__2154) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2148) dtb__2149) dtb__2150) mVal) aVal)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2155) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2155).f_DoPlan_planEc) dtb__2155) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2156; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2157 } -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2157) (Elab_dTypes.v_ctxDepth ctx)) expected) ((Core_dEval.v_applyValue (dtb__2155).f_DoPlan_planMVal) (dtb__2155).f_DoPlan_planAVal))) (fun (ec4 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2156; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) ec4) }))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2158) -> (match dtb__2158 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2159; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2160 } -> ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) ec) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2148) dtb__2149) dtb__2150) dtb__2159) dtb__2160)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2161) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2161).f_DoPlan_planEc) dtb__2161) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2162; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2163 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2162; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__2163) }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))))
# 4617 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferDoBlockFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (chain : t_DoChain) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut5 = ((((v_doBlockShapeOf globals) ctx) ec) (chain).f_DoChain_doChainCanonical) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2164) -> (match dtb__2164 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2165; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2166; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2167 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2168; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2169 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) dtb__2169) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2170; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2171 } -> (let mVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2168) in (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2170) in (let resultTy = ((Core_dEval.v_applyValue mVal) aVal) in ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) dtb__2171) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2165) dtb__2166) dtb__2167) mVal) aVal)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2172) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2172).f_DoPlan_planEc) dtb__2172) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2173; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2174 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2173; B_dData_dTuple.f_Tuple3_t3_u1 = resultTy; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2174 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))))

# 3693 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_checkTypeAtKind = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VType (dtb__2175) -> ((Base_dCommon.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) (((((v_checkTypeFuel 256) globals) ctx) ec) expr))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2176; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2177; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2178 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2178 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut6 = expr in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EFloat (dtb__2179, dtb__2180) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EInterp (dtb__2181, dtb__2182) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EDo (dtb__2183, dtb__2184) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__2185, dtb__2186, dtb__2187) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ERecord (dtb__2188, dtb__2189, dtb__2190) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EField (dtb__2191, dtb__2192, dtb__2193) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EIf (dtb__2194, dtb__2195, dtb__2196, dtb__2197) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ECase (dtb__2198, dtb__2199, dtb__2200) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ELet (dtb__2201, dtb__2202, dtb__2203, dtb__2204) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EPi (dtb__2205, dtb__2206, dtb__2207, dtb__2208, dtb__2209, dtb__2210) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EApp (dtb__2211, dtb__2212, dtb__2213) -> (match dtb__2211 with
  | Frontend_dAst.C_Expr_EVar (dtb__2214, dtb__2215) -> (match ((Elab_dTypes.v_ctxLookup dtb__2214) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2216) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2214) then (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__2214) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (dtb__2214))) dtb__2214)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2217) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel 256) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2217)) dtb__2212) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2218; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2219; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2220 } -> (match ((((Elab_dMeta.v_convEc dtb__2220) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2219) with
  | Base_dDiagnostic.C_Check_OkC (dtb__2221) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_typeAppTerm dtb__2221) dtb__2214) dtb__2218); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2221 }))
  | Base_dDiagnostic.C_Check_ErrC (dtb__2222) -> (((Base_dErrorCatalog_dElab.v_tcTypeMismatch sp) (Core_dEval.v_showValue expected)) (Core_dEval.v_showValue dtb__2219))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
)
  | Frontend_dAst.C_Expr_ELam (dtb__2223, dtb__2224, dtb__2225) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EStr (dtb__2226, dtb__2227) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EInt (dtb__2228, dtb__2229) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EVar (dtb__2230, dtb__2231) -> (match ((Elab_dTypes.v_ctxLookup dtb__2230) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2232) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2230) then (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__2230) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (dtb__2230))) dtb__2230)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2233) -> ((Base_dCommon.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((Elab_dMeta.v_convEc ec) (Elab_dTypes.v_ctxDepth ctx)) expected) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2233)))) (fun (ec1 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_typeHeadTerm ec1) dtb__2230); B_dData_dTuple.f_Tuple2_t2_u1 = ec1 }))))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
))

# 1295 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planData = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2234; f_FieldAccessPlan_planCtor = dtb__2235; f_FieldAccessPlan_planIdxs = dtb__2236; f_FieldAccessPlan_planRecord = dtb__2237; f_FieldAccessPlan_planField = dtb__2238; f_FieldAccessPlan_planFieldCount = dtb__2239; f_FieldAccessPlan_planType = dtb__2240 } -> dtb__2234
  | _ -> failwith "DT: impossible branch"
))

# 1296 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planCtor = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2241; f_FieldAccessPlan_planCtor = dtb__2242; f_FieldAccessPlan_planIdxs = dtb__2243; f_FieldAccessPlan_planRecord = dtb__2244; f_FieldAccessPlan_planField = dtb__2245; f_FieldAccessPlan_planFieldCount = dtb__2246; f_FieldAccessPlan_planType = dtb__2247 } -> dtb__2242
  | _ -> failwith "DT: impossible branch"
))

# 1297 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planIdxs = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2248; f_FieldAccessPlan_planCtor = dtb__2249; f_FieldAccessPlan_planIdxs = dtb__2250; f_FieldAccessPlan_planRecord = dtb__2251; f_FieldAccessPlan_planField = dtb__2252; f_FieldAccessPlan_planFieldCount = dtb__2253; f_FieldAccessPlan_planType = dtb__2254 } -> dtb__2250
  | _ -> failwith "DT: impossible branch"
))

# 1298 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRecord = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2255; f_FieldAccessPlan_planCtor = dtb__2256; f_FieldAccessPlan_planIdxs = dtb__2257; f_FieldAccessPlan_planRecord = dtb__2258; f_FieldAccessPlan_planField = dtb__2259; f_FieldAccessPlan_planFieldCount = dtb__2260; f_FieldAccessPlan_planType = dtb__2261 } -> dtb__2258
  | _ -> failwith "DT: impossible branch"
))

# 1299 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planField = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2262; f_FieldAccessPlan_planCtor = dtb__2263; f_FieldAccessPlan_planIdxs = dtb__2264; f_FieldAccessPlan_planRecord = dtb__2265; f_FieldAccessPlan_planField = dtb__2266; f_FieldAccessPlan_planFieldCount = dtb__2267; f_FieldAccessPlan_planType = dtb__2268 } -> dtb__2266
  | _ -> failwith "DT: impossible branch"
))

# 1300 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planFieldCount = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2269; f_FieldAccessPlan_planCtor = dtb__2270; f_FieldAccessPlan_planIdxs = dtb__2271; f_FieldAccessPlan_planRecord = dtb__2272; f_FieldAccessPlan_planField = dtb__2273; f_FieldAccessPlan_planFieldCount = dtb__2274; f_FieldAccessPlan_planType = dtb__2275 } -> dtb__2274
  | _ -> failwith "DT: impossible branch"
))

# 1301 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planType = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2276; f_FieldAccessPlan_planCtor = dtb__2277; f_FieldAccessPlan_planIdxs = dtb__2278; f_FieldAccessPlan_planRecord = dtb__2279; f_FieldAccessPlan_planField = dtb__2280; f_FieldAccessPlan_planFieldCount = dtb__2281; f_FieldAccessPlan_planType = dtb__2282 } -> dtb__2282
  | _ -> failwith "DT: impossible branch"
))

# 1305 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upData = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2283; f_UpdateAccessPlan_upCtor = dtb__2284; f_UpdateAccessPlan_upIdxs = dtb__2285; f_UpdateAccessPlan_upRecord = dtb__2286; f_UpdateAccessPlan_upFieldCount = dtb__2287; f_UpdateAccessPlan_upFieldIndices = dtb__2288; f_UpdateAccessPlan_upBodyArgs = dtb__2289 } -> dtb__2283
  | _ -> failwith "DT: impossible branch"
))

# 1306 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upCtor = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2290; f_UpdateAccessPlan_upCtor = dtb__2291; f_UpdateAccessPlan_upIdxs = dtb__2292; f_UpdateAccessPlan_upRecord = dtb__2293; f_UpdateAccessPlan_upFieldCount = dtb__2294; f_UpdateAccessPlan_upFieldIndices = dtb__2295; f_UpdateAccessPlan_upBodyArgs = dtb__2296 } -> dtb__2291
  | _ -> failwith "DT: impossible branch"
))

# 1307 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upIdxs = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2297; f_UpdateAccessPlan_upCtor = dtb__2298; f_UpdateAccessPlan_upIdxs = dtb__2299; f_UpdateAccessPlan_upRecord = dtb__2300; f_UpdateAccessPlan_upFieldCount = dtb__2301; f_UpdateAccessPlan_upFieldIndices = dtb__2302; f_UpdateAccessPlan_upBodyArgs = dtb__2303 } -> dtb__2299
  | _ -> failwith "DT: impossible branch"
))

# 1308 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upRecord = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2304; f_UpdateAccessPlan_upCtor = dtb__2305; f_UpdateAccessPlan_upIdxs = dtb__2306; f_UpdateAccessPlan_upRecord = dtb__2307; f_UpdateAccessPlan_upFieldCount = dtb__2308; f_UpdateAccessPlan_upFieldIndices = dtb__2309; f_UpdateAccessPlan_upBodyArgs = dtb__2310 } -> dtb__2307
  | _ -> failwith "DT: impossible branch"
))

# 1309 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upFieldCount = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2311; f_UpdateAccessPlan_upCtor = dtb__2312; f_UpdateAccessPlan_upIdxs = dtb__2313; f_UpdateAccessPlan_upRecord = dtb__2314; f_UpdateAccessPlan_upFieldCount = dtb__2315; f_UpdateAccessPlan_upFieldIndices = dtb__2316; f_UpdateAccessPlan_upBodyArgs = dtb__2317 } -> dtb__2315
  | _ -> failwith "DT: impossible branch"
))

# 1310 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upFieldIndices = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2318; f_UpdateAccessPlan_upCtor = dtb__2319; f_UpdateAccessPlan_upIdxs = dtb__2320; f_UpdateAccessPlan_upRecord = dtb__2321; f_UpdateAccessPlan_upFieldCount = dtb__2322; f_UpdateAccessPlan_upFieldIndices = dtb__2323; f_UpdateAccessPlan_upBodyArgs = dtb__2324 } -> dtb__2323
  | _ -> failwith "DT: impossible branch"
))

# 1311 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upBodyArgs = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2325; f_UpdateAccessPlan_upCtor = dtb__2326; f_UpdateAccessPlan_upIdxs = dtb__2327; f_UpdateAccessPlan_upRecord = dtb__2328; f_UpdateAccessPlan_upFieldCount = dtb__2329; f_UpdateAccessPlan_upFieldIndices = dtb__2330; f_UpdateAccessPlan_upBodyArgs = dtb__2331 } -> dtb__2331
  | _ -> failwith "DT: impossible branch"
))

# 4243 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainCanonical = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2332; f_DoChain_doChainSteps = dtb__2333; f_DoChain_doChainLast = dtb__2334; f_DoChain_doChainSpan = dtb__2335 } -> dtb__2332
  | _ -> failwith "DT: impossible branch"
))

# 4244 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainSteps = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2336; f_DoChain_doChainSteps = dtb__2337; f_DoChain_doChainLast = dtb__2338; f_DoChain_doChainSpan = dtb__2339 } -> dtb__2337
  | _ -> failwith "DT: impossible branch"
))

# 4245 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainLast = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2340; f_DoChain_doChainSteps = dtb__2341; f_DoChain_doChainLast = dtb__2342; f_DoChain_doChainSpan = dtb__2343 } -> dtb__2342
  | _ -> failwith "DT: impossible branch"
))

# 4246 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainSpan = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2344; f_DoChain_doChainSteps = dtb__2345; f_DoChain_doChainLast = dtb__2346; f_DoChain_doChainSpan = dtb__2347 } -> dtb__2347
  | _ -> failwith "DT: impossible branch"
))

# 4331 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bpImplicit = (fun (p : t_BindPi) -> (match p with
  | { f_BindPi_bpImplicit = dtb__2348; f_BindPi_bpRig = dtb__2349; f_BindPi_bpDom = dtb__2350 } -> dtb__2348
  | _ -> failwith "DT: impossible branch"
))

# 4332 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bpRig = (fun (p : t_BindPi) -> (match p with
  | { f_BindPi_bpImplicit = dtb__2351; f_BindPi_bpRig = dtb__2352; f_BindPi_bpDom = dtb__2353 } -> dtb__2352
  | _ -> failwith "DT: impossible branch"
))

# 4333 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bpDom = (fun (p : t_BindPi) -> (match p with
  | { f_BindPi_bpImplicit = dtb__2354; f_BindPi_bpRig = dtb__2355; f_BindPi_bpDom = dtb__2356 } -> dtb__2356
  | _ -> failwith "DT: impossible branch"
))

# 4467 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planBind = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2357; f_DoPlan_planHead = dtb__2358; f_DoPlan_planMTerm = dtb__2359; f_DoPlan_planMVal = dtb__2360; f_DoPlan_planAVal = dtb__2361; f_DoPlan_planDictTerm = dtb__2362; f_DoPlan_planRigE = dtb__2363; f_DoPlan_planRigL = dtb__2364; f_DoPlan_planInnerRig = dtb__2365; f_DoPlan_planElemFirst = dtb__2366; f_DoPlan_planEc = dtb__2367 } -> dtb__2357
  | _ -> failwith "DT: impossible branch"
))

# 4468 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planHead = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2368; f_DoPlan_planHead = dtb__2369; f_DoPlan_planMTerm = dtb__2370; f_DoPlan_planMVal = dtb__2371; f_DoPlan_planAVal = dtb__2372; f_DoPlan_planDictTerm = dtb__2373; f_DoPlan_planRigE = dtb__2374; f_DoPlan_planRigL = dtb__2375; f_DoPlan_planInnerRig = dtb__2376; f_DoPlan_planElemFirst = dtb__2377; f_DoPlan_planEc = dtb__2378 } -> dtb__2369
  | _ -> failwith "DT: impossible branch"
))

# 4469 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planMTerm = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2379; f_DoPlan_planHead = dtb__2380; f_DoPlan_planMTerm = dtb__2381; f_DoPlan_planMVal = dtb__2382; f_DoPlan_planAVal = dtb__2383; f_DoPlan_planDictTerm = dtb__2384; f_DoPlan_planRigE = dtb__2385; f_DoPlan_planRigL = dtb__2386; f_DoPlan_planInnerRig = dtb__2387; f_DoPlan_planElemFirst = dtb__2388; f_DoPlan_planEc = dtb__2389 } -> dtb__2381
  | _ -> failwith "DT: impossible branch"
))

# 4470 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planMVal = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2390; f_DoPlan_planHead = dtb__2391; f_DoPlan_planMTerm = dtb__2392; f_DoPlan_planMVal = dtb__2393; f_DoPlan_planAVal = dtb__2394; f_DoPlan_planDictTerm = dtb__2395; f_DoPlan_planRigE = dtb__2396; f_DoPlan_planRigL = dtb__2397; f_DoPlan_planInnerRig = dtb__2398; f_DoPlan_planElemFirst = dtb__2399; f_DoPlan_planEc = dtb__2400 } -> dtb__2393
  | _ -> failwith "DT: impossible branch"
))

# 4471 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planAVal = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2401; f_DoPlan_planHead = dtb__2402; f_DoPlan_planMTerm = dtb__2403; f_DoPlan_planMVal = dtb__2404; f_DoPlan_planAVal = dtb__2405; f_DoPlan_planDictTerm = dtb__2406; f_DoPlan_planRigE = dtb__2407; f_DoPlan_planRigL = dtb__2408; f_DoPlan_planInnerRig = dtb__2409; f_DoPlan_planElemFirst = dtb__2410; f_DoPlan_planEc = dtb__2411 } -> dtb__2405
  | _ -> failwith "DT: impossible branch"
))

# 4472 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planDictTerm = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2412; f_DoPlan_planHead = dtb__2413; f_DoPlan_planMTerm = dtb__2414; f_DoPlan_planMVal = dtb__2415; f_DoPlan_planAVal = dtb__2416; f_DoPlan_planDictTerm = dtb__2417; f_DoPlan_planRigE = dtb__2418; f_DoPlan_planRigL = dtb__2419; f_DoPlan_planInnerRig = dtb__2420; f_DoPlan_planElemFirst = dtb__2421; f_DoPlan_planEc = dtb__2422 } -> dtb__2417
  | _ -> failwith "DT: impossible branch"
))

# 4473 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRigE = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2423; f_DoPlan_planHead = dtb__2424; f_DoPlan_planMTerm = dtb__2425; f_DoPlan_planMVal = dtb__2426; f_DoPlan_planAVal = dtb__2427; f_DoPlan_planDictTerm = dtb__2428; f_DoPlan_planRigE = dtb__2429; f_DoPlan_planRigL = dtb__2430; f_DoPlan_planInnerRig = dtb__2431; f_DoPlan_planElemFirst = dtb__2432; f_DoPlan_planEc = dtb__2433 } -> dtb__2429
  | _ -> failwith "DT: impossible branch"
))

# 4474 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRigL = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2434; f_DoPlan_planHead = dtb__2435; f_DoPlan_planMTerm = dtb__2436; f_DoPlan_planMVal = dtb__2437; f_DoPlan_planAVal = dtb__2438; f_DoPlan_planDictTerm = dtb__2439; f_DoPlan_planRigE = dtb__2440; f_DoPlan_planRigL = dtb__2441; f_DoPlan_planInnerRig = dtb__2442; f_DoPlan_planElemFirst = dtb__2443; f_DoPlan_planEc = dtb__2444 } -> dtb__2441
  | _ -> failwith "DT: impossible branch"
))

# 4475 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planInnerRig = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2445; f_DoPlan_planHead = dtb__2446; f_DoPlan_planMTerm = dtb__2447; f_DoPlan_planMVal = dtb__2448; f_DoPlan_planAVal = dtb__2449; f_DoPlan_planDictTerm = dtb__2450; f_DoPlan_planRigE = dtb__2451; f_DoPlan_planRigL = dtb__2452; f_DoPlan_planInnerRig = dtb__2453; f_DoPlan_planElemFirst = dtb__2454; f_DoPlan_planEc = dtb__2455 } -> dtb__2453
  | _ -> failwith "DT: impossible branch"
))

# 4477 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planElemFirst = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2456; f_DoPlan_planHead = dtb__2457; f_DoPlan_planMTerm = dtb__2458; f_DoPlan_planMVal = dtb__2459; f_DoPlan_planAVal = dtb__2460; f_DoPlan_planDictTerm = dtb__2461; f_DoPlan_planRigE = dtb__2462; f_DoPlan_planRigL = dtb__2463; f_DoPlan_planInnerRig = dtb__2464; f_DoPlan_planElemFirst = dtb__2465; f_DoPlan_planEc = dtb__2466 } -> dtb__2465
  | _ -> failwith "DT: impossible branch"
))

# 4478 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planEc = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2467; f_DoPlan_planHead = dtb__2468; f_DoPlan_planMTerm = dtb__2469; f_DoPlan_planMVal = dtb__2470; f_DoPlan_planAVal = dtb__2471; f_DoPlan_planDictTerm = dtb__2472; f_DoPlan_planRigE = dtb__2473; f_DoPlan_planRigL = dtb__2474; f_DoPlan_planInnerRig = dtb__2475; f_DoPlan_planElemFirst = dtb__2476; f_DoPlan_planEc = dtb__2477 } -> dtb__2477
  | _ -> failwith "DT: impossible branch"
))
