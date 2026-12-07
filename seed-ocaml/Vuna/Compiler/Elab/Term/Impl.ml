open Vuna_runtime
type t_PerfFamily = C_PerfFamily_PerfFamily of (string) * (string) * (string)
and t_HandleCandidate = C_HandleCandidate_HandleAtDefault | C_HandleCandidate_HandleAtHole | C_HandleCandidate_HandleRowRem
and t_FieldAccessPlan = { f_FieldAccessPlan_planData : Elab_dTypes.t_DtData; f_FieldAccessPlan_planCtor : Elab_dTypes.t_DtCtor; f_FieldAccessPlan_planIdxs : Core_dTerm.t_Value Vuna_dCore.t_List; f_FieldAccessPlan_planRecord : string; f_FieldAccessPlan_planField : int; f_FieldAccessPlan_planFieldCount : int; f_FieldAccessPlan_planType : Core_dTerm.t_Value }
and t_UpdateAccessPlan = { f_UpdateAccessPlan_upData : Elab_dTypes.t_DtData; f_UpdateAccessPlan_upCtor : Elab_dTypes.t_DtCtor; f_UpdateAccessPlan_upIdxs : Core_dTerm.t_Value Vuna_dCore.t_List; f_UpdateAccessPlan_upRecord : string; f_UpdateAccessPlan_upFieldCount : int; f_UpdateAccessPlan_upFieldIndices : int Vuna_dCore.t_List; f_UpdateAccessPlan_upBodyArgs : Frontend_dAst.t_Expr Vuna_dCore.t_List }
and t_DoChainStep = C_DoChainStep_DoChainStep of (string) * (Frontend_dAst.t_Expr) * (Base_dLoc.t_Span) * (Base_dLoc.t_Span)
and t_DoChain = { f_DoChain_doChainCanonical : string; f_DoChain_doChainSteps : t_DoChainStep Vuna_dCore.t_List; f_DoChain_doChainLast : Frontend_dAst.t_Expr; f_DoChain_doChainSpan : Base_dLoc.t_Span }
and t_DoBindShape = C_DoBindShape_DoBindShape of (Core_dTerm.t_Rig) * (Core_dTerm.t_Rig) * (Core_dTerm.t_Rig) * (bool)
and t_BindPi = { f_BindPi_bpImplicit : bool; f_BindPi_bpRig : Core_dTerm.t_Rig; f_BindPi_bpDom : Core_dTerm.t_Term }
and t_DoPlan = { f_DoPlan_planBind : string; f_DoPlan_planHead : Core_dTerm.t_Term; f_DoPlan_planMTerm : Core_dTerm.t_Term; f_DoPlan_planMVal : Core_dTerm.t_Value; f_DoPlan_planAVal : Core_dTerm.t_Value; f_DoPlan_planDictTerm : Core_dTerm.t_Term; f_DoPlan_planRigE : Core_dTerm.t_Rig; f_DoPlan_planRigL : Core_dTerm.t_Rig; f_DoPlan_planInnerRig : Core_dTerm.t_Rig; f_DoPlan_planElemFirst : bool; f_DoPlan_planEc : Elab_dTypes.t_Ec }

# 47 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_branchBinderOpaque = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (i : int) -> (let nd_uscrut3 = ((Elab_dMeta.v_ctxItemAt i) (ctx).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (match dtb__0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2 } -> (let v = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (((Core_dTerm.v_shift 0) (i + 1)) dtb__2)) in (let r = (((Elab_dMeta.v_isOpaqueRuntimeTyIn ec) ctx) v) in r))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 39 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_opaqueBranchIndicesGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc4 : int) -> (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__3, dtb__4) -> (if (if (Vuna_dCore.v_not (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf dtb__3))) then (((v_branchBinderOpaque mc0) mc1) ((mc2 - 1) - mc4)) else false) then (Vuna_dCore.C_List__x58__x58_ (((mc2 - 1) - mc4), (((((v_opaqueBranchIndicesGo mc0) mc1) mc2) dtb__4) (mc4 + 1)))) else (((((v_opaqueBranchIndicesGo mc0) mc1) mc2) dtb__4) (mc4 + 1)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 36 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_opaqueBranchIndices = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (n : int) (tele : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (((((v_opaqueBranchIndicesGo ec) ctx) n) tele) 0))

# 62 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorFieldLabels = (fun (dd : Elab_dTypes.t_DtData) (ctor : Elab_dTypes.t_DtCtor) -> (if (Elab_dTypes.v_dtDataIsRecord dd) then ((B_dData_dList.v_map Elab_dTypes.v_dtFieldName) (Elab_dTypes.v_dtDataFields dd)) else (Elab_dCase.v_ctorExplicitNames (Elab_dTypes.v_dtCtorType ctor))))

# 168 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordBinderAt = (fun (name : string) (sp : Base_dLoc.t_Span) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) -> ((((Elab_dTypes.v_ctxRecordBinder name) sp) ctx) ec))

# 173 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_binderSpanFor = (fun (name : string) (sp : Base_dLoc.t_Span) -> (let nsp = ((Base_dLoc.v_spanAtName name) sp) in (if (Base_dLoc.v_isSpanEmpty nsp) then sp else nsp)))

# 181 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordValueBinder = (fun (name : string) (sp : Base_dLoc.t_Span) (dom : Core_dTerm.t_Value) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) -> ((((v_recordBinderAt name) sp) (((Elab_dTypes.v_ctxBindValue name) dom) ctx)) ec))

# 244 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorTeleDomains = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Core_dTerm.t_Term) (mc2 : Core_dTerm.t_Value Vuna_dCore.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TPi (dtb__5, dtb__6, dtb__7, dtb__8, dtb__9) -> (let domVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc0)) dtb__8) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__5) domVal) mc0) in (let acc2 = (if dtb__6 then mc2 else ((B_dData_dList.v_append mc2) (Vuna_dCore.C_List__x58__x58_ (domVal, Vuna_dCore.C_List_Nil)))) in (((v_ctorTeleDomains ctx2) dtb__9) acc2))))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
))

# 227 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorFieldDomsFor = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ctor : Elab_dTypes.t_DtCtor) (expected : Core_dTerm.t_Value) -> (let depth = (Elab_dTypes.v_ctxDepth ctx) in (let tele = (((v_ctorTeleDomains ctx) (Elab_dTypes.v_dtCtorType ctor)) Vuna_dCore.C_List_Nil) in (let ctxTele = (B_dData_dTuple_dOps.v_secondOf tele) in (let doms = (B_dData_dTuple_dOps.v_firstOf tele) in (let refs = (let nd_uscrut8 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__10) -> (match dtb__10 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__11, dtb__12) -> (match (((((Elab_dCase.v_unifyIdxListDefault ec) Vuna_dCore.C_List_Nil) depth) ((Elab_dCase.v_ctorResultValsIn ctxTele) ctor)) dtb__12) with
  | Base_dDiagnostic.C_Check_OkC (dtb__13) -> dtb__13
  | Base_dDiagnostic.C_Check_ErrC (dtb__14) -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> Vuna_dCore.C_List_Nil
)
  | _ -> Vuna_dCore.C_List_Nil
)) in ((B_dData_dList.v_map ((Elab_dTypes.v_refineValue refs) Core_dTerm.v_defaultFuel)) doms)))))))

# 270 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_findFieldMeta = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtFieldMeta Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__15, dtb__16) -> (if ((dtb__15).Elab_dTypes.f_DtFieldMeta_dtFieldName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__15)) else ((v_findFieldMeta mc0) dtb__16))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_needsMatrixCase = (fun (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (Elab_dCase.v_anyNestedPat alts) then true else (B_dData_dList.v_hasDupNames (Elab_dCase.v_altNames alts))))

# 368 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_hasPIntPat = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__17, dtb__18) -> (match dtb__17 with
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
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 391 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_allPIntAlts = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__53, dtb__54) -> (match dtb__53 with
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
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 411 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_hasPIntZero = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__89, dtb__90) -> (match dtb__89 with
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
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_natLitCaseAlts = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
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
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 630 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_natLitCaseHasCatchAll = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__145, dtb__146) -> (match dtb__145 with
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
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 777 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_perfShortOf = (fun (last : string) -> (if ((B_dData_dString.v_endsWith "Op") last) then (let n = (String.length last) in (if (n > 2) then (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring 0) (B_dData_dNat.v_fromIntClamp (n - 2))) last))) else B_dData_dMaybe.C_Maybe_Nothing)) else B_dData_dMaybe.C_Maybe_Nothing))

# 786 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_perfFamilyOfCanonical = (fun (canon : string) -> (match (v_perfShortOf (Base_dLoc.v_lastSeg canon)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> (B_dData_dMaybe.C_Maybe_Just ((C_PerfFamily_PerfFamily (canon, (Base_dLoc.v_prefixOfName canon), dtb__165))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 794 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_perfFamilyOfValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__166) -> (match dtb__166 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__167, dtb__168) -> (v_perfFamilyOfCanonical dtb__167)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 801 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_performOperand = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__169, dtb__170, dtb__171) -> (match dtb__169 with
  | Frontend_dAst.C_Expr_EVar (dtb__172, dtb__173) -> (match dtb__170 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__175 with
  | Vuna_dCore.C_List_Nil -> (let nd_uscrut10 = (Frontend_dReserved.v_classify dtb__172) in (match nd_uscrut10 with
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

# 809 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_instArgOperand = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__177, dtb__178, dtb__179) -> (match dtb__177 with
  | Frontend_dAst.C_Expr_EVar (dtb__180, dtb__181) -> (match dtb__178 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__182, dtb__183) -> (match dtb__183 with
  | Vuna_dCore.C_List_Nil -> (let nd_uscrut10 = (Frontend_dReserved.v_classify dtb__180) in (match nd_uscrut10 with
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

# 817 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_appAtOperand = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__185, dtb__186, dtb__187) -> (match dtb__185 with
  | Frontend_dAst.C_Expr_EVar (dtb__188, dtb__189) -> (match dtb__186 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__190, dtb__191) -> (match dtb__191 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__192, dtb__193) -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__188) in (match nd_uscrut12 with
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

# 825 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_appAtCallExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__195, dtb__196, dtb__197) -> (match dtb__195 with
  | Frontend_dAst.C_Expr_EVar (dtb__198, dtb__199) -> (match dtb__196 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__200, dtb__201) -> (match dtb__201 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__202, dtb__203) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (dtb__200, (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsInstArg), dtb__197)), (Vuna_dCore.C_List__x58__x58_ (dtb__202, Vuna_dCore.C_List_Nil)), dtb__197)), dtb__203)), dtb__197))))
  | _ -> (Base_dDiagnostic.v_icInternal "malformed @ marker")
)
  | _ -> (Base_dDiagnostic.v_icInternal "malformed @ marker")
)
  | _ -> (Base_dDiagnostic.v_icInternal "malformed @ marker")
)
  | _ -> (Base_dDiagnostic.v_icInternal "malformed @ marker")
))

# 853 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOperand = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__204, dtb__205, dtb__206) -> (match dtb__204 with
  | Frontend_dAst.C_Expr_EVar (dtb__207, dtb__208) -> (match dtb__205 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__209, dtb__210) -> (match dtb__210 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__211, dtb__212) -> (match dtb__212 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__213, dtb__214) -> (match dtb__214 with
  | Vuna_dCore.C_List_Nil -> (let nd_uscrut16 = (Frontend_dReserved.v_classify dtb__207) in (match nd_uscrut16 with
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

# 871 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleFamilyOfCtor = (fun (ec : Elab_dTypes.t_Ec) (cname : string) (sp : Base_dLoc.t_Span) -> (match ((Elab_dMeta.v_ctorFamilyNameOf ec) cname) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> (Base_dDiagnostic.C_Check_OkC (dtb__216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (cname))) cname)
  | _ -> failwith "DT: impossible branch"
))

# 861 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleClauseFamily = (fun (ec : Elab_dTypes.t_Ec) (cname : string) (sp : Base_dLoc.t_Span) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify cname) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> (match dtb__217 with
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__218, dtb__219) -> ((Base_dCheck.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) sp) B_dData_dMaybe.C_Maybe_Nothing) dtb__218) dtb__219)) (fun (canon : string) -> (((v_handleFamilyOfCtor ec) canon) sp)))
  | _ -> (((v_handleFamilyOfCtor ec) cname) sp)
)
  | _ -> (((v_handleFamilyOfCtor ec) cname) sp)
)))

# 878 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleClauseFamilyOfPat = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PCon (dtb__220, dtb__221, dtb__222) -> (((v_handleClauseFamily mc0) dtb__220) (Frontend_dAst.v_nodeRefSpan dtb__222))
  | _ -> (Base_dDiagnostic.v_icInternal "handle mirror case pattern is not a constructor")
))

# 883 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_handleCheckFamilies = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__223, dtb__224) -> (match dtb__223 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__225; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__226 } -> (match ((v_handleClauseFamilyOfPat mc0) dtb__225) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__227) -> (Base_dDiagnostic.C_Check_ErrC (dtb__227))
  | Base_dDiagnostic.C_Check_OkC (dtb__228) -> (if (dtb__228 = mc1) then (((v_handleCheckFamilies mc0) mc1) dtb__224) else ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_patSpan dtb__225)) (Base_dErrorCatalog_dElab.C_TcError_HandleClauseFamilyMismatch (mc1, dtb__228))) mc1) dtb__228))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 895 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleClauseFamilies = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__229, dtb__230) -> (match dtb__229 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__231; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__232 } -> (match ((v_handleClauseFamilyOfPat mc0) dtb__231) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__233) -> (Base_dDiagnostic.C_Check_ErrC (dtb__233))
  | Base_dDiagnostic.C_Check_OkC (dtb__234) -> (((v_handleCheckFamilies mc0) dtb__234) dtb__230)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.v_icInternal "handle marker has no operation clause")
  | _ -> failwith "DT: impossible branch"
))

# 927 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isUniverseTerm = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__235) -> true
  | _ -> false
))

# 913 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_countOpArrows = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__236) -> (B_dData_dMaybe.C_Maybe_Just (0))
  | Core_dTerm.C_Term_TPi (dtb__237, dtb__238, dtb__239, dtb__240, dtb__241) -> (if dtb__238 then (v_countOpArrows dtb__241) else (if (v_isUniverseTerm dtb__240) then (match (v_countOpArrows dtb__241) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__242 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 907 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOpArity = (fun (kind : Core_dTerm.t_Term) -> (match (v_countOpArrows kind) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> (if (dtb__243 >= 1) then (B_dData_dMaybe.C_Maybe_Just ((dtb__243 - 1))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 932 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_handleHoleArgs = (fun (k : int) (sp : Frontend_dAst.t_NodeRef) -> (if (k <= 0) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("_", sp)), ((v_handleHoleArgs (k - 1)) sp)))))

# 936 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOpArg = (fun (canon : string) (k : int) (sp : Frontend_dAst.t_NodeRef) -> (if (k <= 0) then (Frontend_dAst.C_Expr_EVar (canon, sp)) else (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (canon, sp)), ((v_handleHoleArgs k) sp), sp))))

# 942 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleSigArg = (fun (canon : string) (k : int) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effSigFnName, sp)), (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleSigBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((((v_handleOpArg canon) k) sp), (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleSigBinderName, sp)), Vuna_dCore.C_List_Nil)), sp)), sp)), Vuna_dCore.C_List_Nil)), sp)))

# 961 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOpKind = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) (canon : string) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) canon) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtDataKind dtb__244)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Elab_dMeta.v_globalsLookup canon) globals) ec)
  | _ -> failwith "DT: impossible branch"
))

# 968 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleRetArg = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__245, dtb__246) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__245) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__247) -> (match dtb__247 with
  | Frontend_dReserved.C_Reserved_RsHandleNoRet -> (Frontend_dAst.C_Expr_ELam ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleRetBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleRetBinderName, dtb__246)), dtb__246))
  | _ -> (Frontend_dAst.C_Expr_EVar (dtb__245, dtb__246))
)
  | _ -> (Frontend_dAst.C_Expr_EVar (dtb__245, dtb__246))
))
  | _ -> mc0
))

# 951 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCall = (fun (headMode : bool) (nameArg : Frontend_dAst.t_Expr) (canon : string) (k : int) (comp : Frontend_dAst.t_Expr) (ret : Frontend_dAst.t_Expr) (opH : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> (let fnName = (if headMode then Base_dIntrinsics.v_effHandleWithAtName else Base_dIntrinsics.v_effHandleWithName) in (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (fnName, sp)), (Vuna_dCore.C_List__x58__x58_ (nameArg, (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (canon, sp)), (Vuna_dCore.C_List__x58__x58_ ((((v_handleSigArg canon) k) sp), (Vuna_dCore.C_List__x58__x58_ (comp, (Vuna_dCore.C_List__x58__x58_ ((v_handleRetArg ret), (Vuna_dCore.C_List__x58__x58_ (opH, Vuna_dCore.C_List_Nil)))))))))))), sp))))

# 979 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_opFamilyArityOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) (canon : string) (sp : Base_dLoc.t_Span) -> (match (((v_handleOpKind globals) ec) canon) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_HandleFamilyUnsupported (canon))) canon)
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> (match (v_handleOpArity dtb__248) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_HandleFamilyUnsupported (canon))) canon)
  | B_dData_dMaybe.C_Maybe_Just (dtb__249) -> (Base_dDiagnostic.C_Check_OkC (dtb__249))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 834 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_performCallExpr = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) (opTy : Core_dTerm.t_Value) (op : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (let nd_uscrut5 = ((v_perfFamilyOfValue ec) opTy) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__250) -> (match dtb__250 with
  | C_PerfFamily_PerfFamily (dtb__251, dtb__252, dtb__253) -> ((Base_dCheck.v_bind ((((v_opFamilyArityOf globals) ec) dtb__251) sp)) (fun (k : int) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effPerformCoreName, (Frontend_dAst.v_detachedNodeRef sp))), (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("_", (Frontend_dAst.v_detachedNodeRef sp))), (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (dtb__251, (Frontend_dAst.v_detachedNodeRef sp))), (Vuna_dCore.C_List__x58__x58_ ((((v_handleSigArg dtb__251) k) (Frontend_dAst.v_detachedNodeRef sp)), (Vuna_dCore.C_List__x58__x58_ (op, Vuna_dCore.C_List_Nil)))))))), (Frontend_dAst.v_detachedNodeRef sp)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_EffResFamilyMissing (((Core_dEval.v_showValueAt 6) opTy)))) ((Core_dEval.v_showValueAt 6) opTy))
  | _ -> failwith "DT: impossible branch"
)))

# 1034 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isSimpleComp = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__254, dtb__255) -> true
  | _ -> false
))

# 1047 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCandidatesHeadFirst = (Vuna_dCore.C_List__x58__x58_ (C_HandleCandidate_HandleAtDefault, (Vuna_dCore.C_List__x58__x58_ (C_HandleCandidate_HandleAtHole, (Vuna_dCore.C_List__x58__x58_ (C_HandleCandidate_HandleRowRem, Vuna_dCore.C_List_Nil))))))

# 1052 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCandidatesRowFirst = (Vuna_dCore.C_List__x58__x58_ (C_HandleCandidate_HandleRowRem, (Vuna_dCore.C_List__x58__x58_ (C_HandleCandidate_HandleAtHole, (Vuna_dCore.C_List__x58__x58_ (C_HandleCandidate_HandleAtDefault, Vuna_dCore.C_List_Nil))))))

# 1056 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCandidateOrder = (fun (mc0 : bool) -> (if mc0 then v_handleCandidatesRowFirst else v_handleCandidatesHeadFirst))

# 1064 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstSuccessElseFirstError = (fun mc0 mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__256, dtb__257) -> (match (mc0 dtb__256) with
  | Base_dDiagnostic.C_Check_OkC (dtb__258) -> (Base_dDiagnostic.C_Check_OkC (dtb__258))
  | Base_dDiagnostic.C_Check_ErrC (dtb__259) -> (match ((v_firstSuccessElseFirstError mc0) dtb__257) with
  | Base_dDiagnostic.C_Check_OkC (dtb__260) -> (Base_dDiagnostic.C_Check_OkC (dtb__260))
  | Base_dDiagnostic.C_Check_ErrC (dtb__261) -> (Base_dDiagnostic.C_Check_ErrC (dtb__259))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.v_icInternal "handle candidate table is empty")
  | _ -> failwith "DT: impossible branch"
))

# 1214 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordTypeOf = (fun (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) ty) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__262) -> (match dtb__262 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__263, dtb__264) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) dtb__263) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__265) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__265) then (let nd_uscrut8 = (Elab_dTypes.v_dtDataCtors dtb__265) in (match nd_uscrut8 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__266, dtb__267) -> (match dtb__267 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__265; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__266; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__264 }))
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

# 186 "Vuna/Compiler/Elab/Term/Impl.vuna"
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
# 211 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_recordCtorArgs = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ctor : Elab_dTypes.t_DtCtor) (expected : Core_dTerm.t_Value) (args : Frontend_dAst.t_Pat Vuna_dCore.t_List) -> (((((v_recordArgsWithDoms fuel) ctx) ec) ((((v_ctorFieldDomsFor ec) ctx) ctor) expected)) args))
# 216 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_recordArgsWithDoms = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Core_dTerm.t_Value Vuna_dCore.t_List) (mc4 : Frontend_dAst.t_Pat Vuna_dCore.t_List) -> (let dtnat__291 = mc0 in (if (dtnat__291 = 0) then (match mc4 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
) else (let dtb__292 = (dtnat__291 - 1) in (match mc3 with
  | Vuna_dCore.C_List_Nil -> (match mc4 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
)
  | Vuna_dCore.C_List__x58__x58_ (dtb__293, dtb__294) -> (match mc4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__295, dtb__296) -> ((Base_dCheck.v_bind (((((v_recordPatBindings dtb__292) mc1) mc2) dtb__293) dtb__295)) (fun (ec1 : Elab_dTypes.t_Ec) -> (((((v_recordArgsWithDoms dtb__292) mc1) ec1) dtb__294) dtb__296)))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 255 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_recordRecordFields = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Elab_dTypes.t_DtData) (mc4 : Core_dTerm.t_Value Vuna_dCore.t_List) (mc5 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (let dtnat__297 = mc0 in (if (dtnat__297 = 0) then (match mc5 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
) else (let dtb__298 = (dtnat__297 - 1) in (match mc5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__299, dtb__300) -> (match dtb__299 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__301; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__302 } -> (match ((v_findFieldMeta dtb__301) (Elab_dTypes.v_dtDataFields mc3)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_recordRecordFields dtb__298) mc1) mc2) mc3) mc4) dtb__300)
  | B_dData_dMaybe.C_Maybe_Just (dtb__303) -> (let dom = ((Core_dEval.v_eval (B_dData_dList.v_reverse mc4)) (dtb__303).Elab_dTypes.f_DtFieldMeta_dtFieldType) in ((Base_dCheck.v_bind (((((v_recordPatBindings dtb__298) mc1) mc2) dom) dtb__302)) (fun (ec1 : Elab_dTypes.t_Ec) -> ((((((v_recordRecordFields dtb__298) mc1) ec1) mc3) mc4) dtb__300))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)))))

# 277 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordAltBindings = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Core_dTerm.t_Value) (mc3 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc4 : Elab_dTypes.t_Ec) -> (let dtnat__304 = mc0 in (if (dtnat__304 = 0) then (match mc3 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc4))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc4))
) else (let dtb__305 = (dtnat__304 - 1) in (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__306, dtb__307) -> (match dtb__306 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__308; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__309 } -> (if (Vuna_dCore.v_not (mc4).Elab_dTypes.f_Ec_ecCollectLocals) then (Base_dDiagnostic.C_Check_OkC (mc4)) else ((Base_dCheck.v_bind (((((v_recordPatBindings dtb__305) mc1) mc4) mc2) dtb__308)) (fun (ec1 : Elab_dTypes.t_Ec) -> (((((v_recordAltBindings dtb__305) mc1) mc2) dtb__307) ec1))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc4))
  | _ -> failwith "DT: impossible branch"
)))))

# 290 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordClauseArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat Vuna_dCore.t_List) -> (let dtnat__310 = mc0 in (if (dtnat__310 = 0) then (match mc4 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
) else (let dtb__311 = (dtnat__310 - 1) in (match mc4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__312, dtb__313) -> (match ((Elab_dTypes.v_forceVal mc2) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__314, dtb__315, dtb__316, dtb__317, dtb__318) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__314, (Elab_dTypes.v_ctxDepth mc1), Vuna_dCore.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__314) dtb__317) mc1) in (let ty2 = ((Core_dEval.v_applyClosure dtb__318) v) in (if dtb__315 then (((((v_recordClauseArgs dtb__311) ctx2) mc2) ty2) (Vuna_dCore.C_List__x58__x58_ (dtb__312, dtb__313))) else ((Base_dCheck.v_bind (((((v_recordPatBindings dtb__311) mc1) mc2) dtb__317) dtb__312)) (fun (ec1 : Elab_dTypes.t_Ec) -> (((((v_recordClauseArgs dtb__311) ctx2) ec1) ty2) dtb__313)))))))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)))))

# 313 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordClausesGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Core_dTerm.t_Value) (mc3 : (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc4 : Elab_dTypes.t_Ec) -> (let dtnat__319 = mc0 in (if (dtnat__319 = 0) then (match mc3 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc4))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc4))
) else (let dtb__320 = (dtnat__319 - 1) in (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__321, dtb__322) -> (match dtb__321 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__323; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__324 } -> ((Base_dCheck.v_bind (((((v_recordClauseArgs dtb__320) mc1) mc4) mc2) dtb__323)) (fun (ec1 : Elab_dTypes.t_Ec) -> (((((v_recordClausesGo dtb__320) mc1) mc2) dtb__322) ec1)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc4))
  | _ -> failwith "DT: impossible branch"
)))))

# 308 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordClauses = (fun (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Value) (clauses : (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) -> (if (Vuna_dCore.v_not (ec).Elab_dTypes.f_Ec_ecCollectLocals) then (Base_dDiagnostic.C_Check_OkC (ec)) else (((((v_recordClausesGo (bi_natFromInt 1024)) ctx) ty) clauses) ec)))

# 1234 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_recordFieldPatsFrom = (fun (i : int) (remaining : int) (sp : Base_dLoc.t_Span) -> (if (remaining <= 0) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ((Frontend_dReserved.v_recordProjBinderName i), (Frontend_dAst.v_detachedNodeRef sp))), (((v_recordFieldPatsFrom (i + 1)) (remaining - 1)) sp)))))

# 1230 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldPats = (fun (n : int) (sp : Base_dLoc.t_Span) -> (((v_recordFieldPatsFrom 0) n) sp))

# 1247 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordFieldLookupGo = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtFieldMeta Vuna_dCore.t_List) (mc2 : int) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__325, dtb__326) -> (if ((dtb__325).Elab_dTypes.f_DtFieldMeta_dtFieldName = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (dtb__325).Elab_dTypes.f_DtFieldMeta_dtFieldIndex; B_dData_dTuple.f_Tuple3_t3_u1 = mc2; B_dData_dTuple.f_Tuple3_t3_u2 = (dtb__325).Elab_dTypes.f_DtFieldMeta_dtFieldType })) else (((v_recordFieldLookupGo mc0) dtb__326) mc2))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1244 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldLookup = (fun (fname : string) (dd : Elab_dTypes.t_DtData) -> (((v_recordFieldLookupGo fname) (Elab_dTypes.v_dtDataFields dd)) (B_dData_dList.v_length (Elab_dTypes.v_dtDataFields dd))))

# 1256 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdateUnknownGo = (fun (mc0 : Elab_dTypes.t_DtData) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__327, dtb__328) -> (match dtb__327 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__329; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__330 } -> (match ((v_recordFieldLookup dtb__329) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__329))
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> ((v_recordUpdateUnknownGo mc0) dtb__328)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1264 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdateUnknown = (fun (dd : Elab_dTypes.t_DtData) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((v_recordUpdateUnknownGo dd) fields))

# 1268 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdateValueFor = (fun (mc0 : string) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__332, dtb__333) -> (match dtb__332 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__334; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__335 } -> (if (dtb__334 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__335)) else ((v_recordUpdateValueFor mc0) dtb__333))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1274 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdateArg = (fun (i : int) (f : Elab_dTypes.t_DtFieldMeta) (provided : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (match ((v_recordUpdateValueFor (f).Elab_dTypes.f_DtFieldMeta_dtFieldName) provided) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__336) -> dtb__336
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_recordProjBinderName i), (Frontend_dAst.v_detachedNodeRef sp)))
  | _ -> failwith "DT: impossible branch"
))

# 1281 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_recordUpdateArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtFieldMeta Vuna_dCore.t_List) (mc2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc3 : Base_dLoc.t_Span) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__337, dtb__338) -> (Vuna_dCore.C_List__x58__x58_ (((((v_recordUpdateArg mc0) dtb__337) mc2) mc3), ((((v_recordUpdateArgs (mc0 + 1)) dtb__338) mc2) mc3)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1287 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdatedIndices = (fun (mc0 : Elab_dTypes.t_DtData) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__339, dtb__340) -> (match dtb__339 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__341; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__342 } -> (let nd_uscrut9 = ((v_recordFieldLookup dtb__341) mc0) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_recordUpdatedIndices mc0) dtb__340)
  | B_dData_dMaybe.C_Maybe_Just (dtb__343) -> (match dtb__343 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__344; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__345; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__346 } -> (Vuna_dCore.C_List__x58__x58_ (dtb__344, ((v_recordUpdatedIndices mc0) dtb__340)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1319 "Vuna/Compiler/Elab/Term/Impl.vuna"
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

# 1330 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdatePlan = (fun (ec : Elab_dTypes.t_Ec) (baseTy : Core_dTerm.t_Value) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (let nd_uscrut4 = ((v_recordTypeOf ec) baseTy) in (match nd_uscrut4 with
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

# 1345 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_hasFieldDictName = (Elab_dMeta.v_dictTypeName Base_dIntrinsics.v_hasFieldClassName)

# 1355 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctxHasFieldDictGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : int) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : string) (mc5 : Core_dTerm.t_Value) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__360, dtb__361) -> (match dtb__360 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__362; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__363 } -> (let nd_uscrut13 = ((Elab_dTypes.v_forceVal mc3) (((Elab_dTypes.v_varTypeValue mc2) mc1) dtb__363)) in (match nd_uscrut13 with
  | Core_dTerm.C_Value_VNeutral (dtb__364) -> (match dtb__364 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__365, dtb__366) -> (if (dtb__365 = v_hasFieldDictName) then (let nd_uscrut17 = dtb__366 in (match nd_uscrut17 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__367, dtb__368) -> (match dtb__368 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__369, dtb__370) -> (match dtb__370 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__371, dtb__372) -> (let nd_uscrut27 = ((Elab_dTypes.v_forceVal mc3) dtb__367) in (match nd_uscrut27 with
  | Core_dTerm.C_Value_VNeutral (dtb__373) -> (match dtb__373 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__374, dtb__375) -> (match dtb__375 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__376, dtb__377) -> (match dtb__376 with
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
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1351 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctxHasFieldDict = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fname : string) (baseTy : Core_dTerm.t_Value) -> ((((((v_ctxHasFieldDictGo (ctx).Elab_dTypes.f_Ctx_ctxItems) 0) ctx) ec) fname) baseTy))

# 1383 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_hasFieldAccessFuel = (fun (_ufuel : int) (_uglobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (baseTerm : Core_dTerm.t_Term) (baseTy : Core_dTerm.t_Value) (fname : string) (sp : Base_dLoc.t_Span) -> (let nd_uscrut8 = ((Elab_dTypes.v_forceVal ec) baseTy) in (match nd_uscrut8 with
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

# 1648 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_lastArgOf = (fun (mc0 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__392, dtb__393) -> (match dtb__393 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__392))
  | _ -> (v_lastArgOf dtb__393)
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1764 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_listLitElems = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__394, dtb__395, dtb__396) -> (match dtb__394 with
  | Frontend_dAst.C_Expr_EVar (dtb__397, dtb__398) -> (match dtb__395 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__399, dtb__400) -> (match dtb__400 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__401, dtb__402) -> (match dtb__402 with
  | Vuna_dCore.C_List_Nil -> (let nd_uscrut13 = (Frontend_dReserved.v_classify dtb__397) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__403) -> (match dtb__403 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((v_listLitConsTail dtb__399) dtb__401)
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
  | Frontend_dAst.C_Expr_EVar (dtb__404, dtb__405) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__404) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__406) -> (match dtb__406 with
  | Frontend_dReserved.C_Reserved_RsListNil -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dCore.C_List_Nil))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 1776 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_listLitConsTail = (fun (h : Frontend_dAst.t_Expr) (t : Frontend_dAst.t_Expr) -> (match (v_listLitElems t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__407) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dCore.C_List__x58__x58_ (h, dtb__407))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1783 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_findCtorByShort = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__408, dtb__409) -> (if ((Frontend_dAst.v_ctorShortName (Elab_dTypes.v_dtCtorName dtb__408)) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__408)) else ((v_findCtorByShort mc0) dtb__409))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1789 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_litFamilyCtor = (fun (ec : Elab_dTypes.t_Ec) (fam : string) (short : string) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__410) -> ((v_findCtorByShort short) (Elab_dTypes.v_dtDataCtors dtb__410))
  | _ -> failwith "DT: impossible branch"
))

# 1796 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandListLitGo = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) (mc3 : Base_dLoc.t_Span) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__411, dtb__412) -> ((Base_dCheck.v_bind ((((v_expandListLitGo mc0) mc1) dtb__412) mc3)) (fun (t : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, (Frontend_dAst.v_detachedNodeRef mc3))), (Vuna_dCore.C_List__x58__x58_ (dtb__411, (Vuna_dCore.C_List__x58__x58_ (t, Vuna_dCore.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef mc3)))))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef mc3)))))
  | _ -> failwith "DT: impossible branch"
))

# 1807 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowAtParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__413, dtb__414, dtb__415) -> (match dtb__413 with
  | Frontend_dAst.C_Expr_EVar (dtb__416, dtb__417) -> (match dtb__414 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__418, dtb__419) -> (match dtb__419 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__420, dtb__421) -> (match dtb__421 with
  | Vuna_dCore.C_List_Nil -> (let nd_uscrut13 = (Frontend_dReserved.v_classify dtb__416) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__422) -> (match dtb__422 with
  | Frontend_dReserved.C_Reserved_RsRowAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__418; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__420 }))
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

# 1814 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_appAtParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__423, dtb__424, dtb__425) -> (match dtb__423 with
  | Frontend_dAst.C_Expr_EVar (dtb__426, dtb__427) -> (match dtb__424 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__428, dtb__429) -> (match dtb__429 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__430, dtb__431) -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__426) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__432) -> (match dtb__432 with
  | Frontend_dReserved.C_Reserved_RsAppAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__428; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__430; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__431 }))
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

# 1832 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_applyExtra = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> (Frontend_dAst.C_Expr_EApp (mc0, mc1, (Frontend_dAst.v_exprRef mc0)))
))

# 1823 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryParts = (fun (e : Frontend_dAst.t_Expr) -> (match (v_rowAtParts e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__433) -> (B_dData_dMaybe.C_Maybe_Just (dtb__433))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut2 = (v_appAtParts e) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__434) -> (match dtb__434 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__435; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__436; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__437 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyExtra dtb__435) dtb__437); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__436 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 1837 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitLabel = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = (v_rowEntryParts e) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> e
  | B_dData_dMaybe.C_Maybe_Just (dtb__438) -> (match dtb__438 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__439; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__440 } -> dtb__439
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1843 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitNameArg = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = (v_rowEntryParts e) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__441) -> (match dtb__441 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__442; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__443 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__443))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1849 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitNameExpr = (fun (e : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (match (v_rowLitNameArg e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__444) -> dtb__444
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EStr (Base_dIntrinsics.v_effDefaultInstance, (Frontend_dAst.v_detachedNodeRef sp)))
  | _ -> failwith "DT: impossible branch"
))

# 1872 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_wrapRowEntry = (fun (e : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effNamedName, (Frontend_dAst.v_detachedNodeRef sp))), (Vuna_dCore.C_List__x58__x58_ (((v_rowLitNameExpr e) sp), (Vuna_dCore.C_List__x58__x58_ ((v_rowLitLabel e), Vuna_dCore.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef sp))))

# 1868 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowConsEntry = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Base_dLoc.t_Span) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__445, dtb__446, dtb__447) -> (match dtb__445 with
  | Frontend_dAst.C_Expr_EVar (dtb__448, dtb__449) -> (match dtb__446 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__450, dtb__451) -> (match dtb__451 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__452, dtb__453) -> (match dtb__453 with
  | Vuna_dCore.C_List_Nil -> (if (dtb__448 = Base_dIntrinsics.v_effNamedName) then mc0 else ((v_wrapRowEntry mc0) mc1))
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

# 1865 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowConsArgs = (fun (e : Frontend_dAst.t_Expr) (t : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (Vuna_dCore.C_List__x58__x58_ (((v_rowConsEntry e) sp), (Vuna_dCore.C_List__x58__x58_ (t, Vuna_dCore.C_List_Nil)))))

# 1855 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandRowListLitGo = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) (mc3 : Base_dLoc.t_Span) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__454, dtb__455) -> ((Base_dCheck.v_bind ((((v_expandRowListLitGo mc0) mc1) dtb__455) mc3)) (fun (t : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, (Frontend_dAst.v_detachedNodeRef mc3))), (((v_rowConsArgs dtb__454) t) mc3), (Frontend_dAst.v_detachedNodeRef mc3)))))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef mc3)))))
  | _ -> failwith "DT: impossible branch"
))

# 1883 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstCtorOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : string Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__456, dtb__457) -> (match (((v_litFamilyCtor mc0) mc1) dtb__456) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__458) -> (B_dData_dMaybe.C_Maybe_Just (dtb__458))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_firstCtorOf mc0) mc1) dtb__457)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1880 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_litFamilyCons = (fun (ec : Elab_dTypes.t_Ec) (fam : string) -> (((v_firstCtorOf ec) fam) (Vuna_dCore.C_List__x58__x58_ ("::", (Vuna_dCore.C_List__x58__x58_ ("Cons", Vuna_dCore.C_List_Nil))))))

# 1891 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_expandListLit = (fun (ec : Elab_dTypes.t_Ec) (fam : string) (elems : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fam = Base_dIntrinsics.v_effRowFamilyName) then (match (((v_litFamilyCtor ec) fam) "Nil") with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__459) -> (match ((v_litFamilyCons ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__460) -> ((((v_expandRowListLitGo (Elab_dTypes.v_dtCtorName dtb__459)) (Elab_dTypes.v_dtCtorName dtb__460)) elems) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (match (((v_litFamilyCtor ec) fam) "Nil") with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__461) -> (match ((v_litFamilyCons ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__462) -> ((((v_expandListLitGo (Elab_dTypes.v_dtCtorName dtb__461)) (Elab_dTypes.v_dtCtorName dtb__462)) elems) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1909 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_listLitFamily = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) -> (match ((Elab_dMeta.v_expectedFamilyOf ec) expected) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__463) -> dtb__463
  | B_dData_dMaybe.C_Maybe_Nothing -> Base_dIntrinsics.v_listFamilyName
  | _ -> failwith "DT: impossible branch"
))

# 1916 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_expandArgListLit = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (a : Frontend_dAst.t_Expr) -> (match (v_listLitElems a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__464) -> ((((v_expandListLit ec) ((v_listLitFamily ec) ((Elab_dTypes.v_forceVal ec) dom))) dtb__464) (Frontend_dAst.v_exprSpan a))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (a))
  | _ -> failwith "DT: impossible branch"
))

# 2164 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitTerm = (fun (n : int) -> (Core_dTerm.C_Term_TNat (n)))

# 2169 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitResult = (fun (sp : Base_dLoc.t_Span) (n : int) -> (if (n < 0) then ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_NatLiteralOutOfRange) else (Base_dDiagnostic.C_Check_OkC ((v_natLitTerm n)))))

# 2172 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natToIntTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("natToInt")), t, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)))

# 2175 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_intTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_intTypeName, Vuna_dCore.C_List_Nil))))

# 2178 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_natTypeName, Vuna_dCore.C_List_Nil))))

# 2182 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_floatTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_floatTypeName, Vuna_dCore.C_List_Nil))))

# 2185 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isIntTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__465) -> (match dtb__465 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__466, dtb__467) -> (match dtb__467 with
  | Vuna_dCore.C_List_Nil -> (dtb__466 = Base_dIntrinsics.v_intTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 2191 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNatTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__468) -> (match dtb__468 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__469, dtb__470) -> (match dtb__470 with
  | Vuna_dCore.C_List_Nil -> (dtb__469 = Base_dIntrinsics.v_natTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 614 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitCaseFast = (fun (ec : Elab_dTypes.t_Ec) (scrutTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (if ((v_isNatTy ec) scrutTy) then (v_natLitCaseAlts alts) else false) then (v_natLitCaseHasCatchAll alts) else false))

# 2198 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isFloatTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__471) -> (match dtb__471 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__472, dtb__473) -> (match dtb__473 with
  | Vuna_dCore.C_List_Nil -> (dtb__472 = Base_dIntrinsics.v_floatTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 1609 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_skipArithSpecForExpected = (fun (ec : Elab_dTypes.t_Ec) (name : string) (expected : Core_dTerm.t_Value) -> (match ((Elab_dDict.v_numMethodOpName ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__474) -> (if ((v_isIntTy ec) expected) then false else (if ((v_isNatTy ec) expected) then false else (if ((v_isFloatTy ec) expected) then false else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VMeta (dtb__475, dtb__476) -> false
  | _ -> true
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1626 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_skipArithSpecForHint = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__477) -> (((v_skipArithSpecForExpected mc0) mc1) dtb__477)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2205 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_coerceTerm = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (if (if ((v_isIntTy ec) expected) then ((v_isNatTy ec) actual) else false) then (B_dData_dMaybe.C_Maybe_Just ((v_natToIntTerm term))) else B_dData_dMaybe.C_Maybe_Nothing))

# 2210 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_coerceNatOperands = (fun (ec : Elab_dTypes.t_Ec) (aTy : Core_dTerm.t_Value) (bTy : Core_dTerm.t_Value) (aTerm : Core_dTerm.t_Term) (bTerm : Core_dTerm.t_Term) -> (if (if ((v_isNatTy ec) aTy) then ((v_isNatTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = v_intTyValue; B_dData_dTuple.f_Tuple2_t2_u1 = v_intTyValue }; B_dData_dTuple.f_Tuple3_t3_u1 = (v_natToIntTerm aTerm); B_dData_dTuple.f_Tuple3_t3_u2 = (v_natToIntTerm bTerm) })) else (if (if ((v_isNatTy ec) aTy) then ((v_isIntTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = v_intTyValue; B_dData_dTuple.f_Tuple2_t2_u1 = bTy }; B_dData_dTuple.f_Tuple3_t3_u1 = (v_natToIntTerm aTerm); B_dData_dTuple.f_Tuple3_t3_u2 = bTerm })) else (if (if ((v_isIntTy ec) aTy) then ((v_isNatTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = aTy; B_dData_dTuple.f_Tuple2_t2_u1 = v_intTyValue }; B_dData_dTuple.f_Tuple3_t3_u1 = aTerm; B_dData_dTuple.f_Tuple3_t3_u2 = (v_natToIntTerm bTerm) })) else B_dData_dMaybe.C_Maybe_Nothing))))

# 2228 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithOpNameOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) -> (if (mc1 = "+") then (B_dData_dMaybe.C_Maybe_Just ("+")) else (if (mc1 = "-") then (B_dData_dMaybe.C_Maybe_Just ("-")) else (if (mc1 = "*") then (B_dData_dMaybe.C_Maybe_Just ("*")) else (if (mc1 = "/") then (B_dData_dMaybe.C_Maybe_Just ("/")) else (if (Base_dLoc.v_containsDot mc1) then ((Elab_dDict.v_numMethodOpName mc0) mc1) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 2235 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithNatName = (fun (mc0 : string) -> (if (mc0 = "+") then "natAdd" else (if (mc0 = "-") then "natSub" else (if (mc0 = "*") then "natMul" else "natDiv"))))

# 2243 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stampAppSpan = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TApp (dtb__478, dtb__479, dtb__480, dtb__481) -> (Core_dTerm.C_Term_TApp (dtb__478, dtb__479, dtb__480, mc0))
  | _ -> mc1
))

# 2247 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_intApp2 = (fun (sp : Base_dLoc.t_Span) (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (name)), a, Core_dTerm.C_Rig_Rig1, sp)), b, Core_dTerm.C_Rig_Rig1, sp)))

# 2250 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natApp2 = (fun (sp : Base_dLoc.t_Span) (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((v_arithNatName name))), a, Core_dTerm.C_Rig_Rig1, sp)), b, Core_dTerm.C_Rig_Rig1, sp)))

# 2259 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithFloatName = (fun (mc0 : string) -> (if (mc0 = "+") then "bi_add_float" else (if (mc0 = "-") then "bi_sub_float" else (if (mc0 = "*") then "bi_mul_float" else "bi_div_float"))))

# 2255 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_floatApp2 = (fun (sp : Base_dLoc.t_Span) (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((v_arithFloatName name))), a, Core_dTerm.C_Rig_Rig1, sp)), b, Core_dTerm.C_Rig_Rig1, sp)))

# 2265 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isEIntExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__482, dtb__483) -> (B_dData_dMaybe.C_Maybe_Just (dtb__482))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2400 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_literalClassLower = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (className : string) (methodName : string) (lit : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let dictDom = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName className), (Vuna_dCore.C_List__x58__x58_ (((Elab_dTypes.v_forceVal ec) expected), Vuna_dCore.C_List_Nil)))))) in (let nd_uscrut9 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec) dictDom) sp) in (match nd_uscrut9 with
  | Base_dDiagnostic.C_Check_OkC (dtb__484) -> (match dtb__484 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__485; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__486 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (methodName, (Frontend_dAst.v_detachedNodeRef sp))), (Vuna_dCore.C_List__x58__x58_ (lit, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef sp))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__486 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__487) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 2410 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_exprFormName = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EFloat (dtb__488, dtb__489) -> "EFloat"
  | Frontend_dAst.C_Expr_EInterp (dtb__490, dtb__491) -> "EInterp"
  | Frontend_dAst.C_Expr_EDo (dtb__492, dtb__493) -> "EDo"
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__494, dtb__495, dtb__496) -> "ERecUpdate"
  | Frontend_dAst.C_Expr_ERecord (dtb__497, dtb__498, dtb__499) -> "ERecord"
  | Frontend_dAst.C_Expr_EField (dtb__500, dtb__501, dtb__502) -> "EField"
  | Frontend_dAst.C_Expr_ELet (dtb__503, dtb__504, dtb__505, dtb__506) -> "ELet"
  | Frontend_dAst.C_Expr_ECase (dtb__507, dtb__508, dtb__509) -> "ECase"
  | Frontend_dAst.C_Expr_EIf (dtb__510, dtb__511, dtb__512, dtb__513) -> "EIf"
  | Frontend_dAst.C_Expr_EPi (dtb__514, dtb__515, dtb__516, dtb__517, dtb__518, dtb__519) -> "EPi"
  | Frontend_dAst.C_Expr_EApp (dtb__520, dtb__521, dtb__522) -> "EApp"
  | Frontend_dAst.C_Expr_ELam (dtb__523, dtb__524, dtb__525) -> "ELam"
  | Frontend_dAst.C_Expr_EStr (dtb__526, dtb__527) -> "EStr"
  | Frontend_dAst.C_Expr_EInt (dtb__528, dtb__529) -> "EInt"
  | Frontend_dAst.C_Expr_EVar (dtb__530, dtb__531) -> "EVar"
  | _ -> failwith "DT: impossible branch"
))

# 2446 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueCandidateMatches = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (target : string) -> (let nd_uscrut5 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__532) -> (match dtb__532 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__533) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (dtb__533).Elab_dTypes.f_DtCtor_dtCtorType)) expected) with
  | Base_dDiagnostic.C_Check_OkC (dtb__534) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__535) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__536) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__536)) expected) with
  | Base_dDiagnostic.C_Check_OkC (dtb__537) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__538) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 2484 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripPiWithMetasFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec } else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__539, dtb__540, dtb__541, dtb__542, dtb__543) -> (let m = (Elab_dTypes.v_ecNext ec) in (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__544; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__545 } -> ((((v_stripPiWithMetasFuel (fuel - 1)) ctx) dtb__545) ((Core_dEval.v_applyClosure dtb__543) (Core_dTerm.C_Value_VMeta (m, Vuna_dCore.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec }
)))

# 2481 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stripPiWithMetas = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_stripPiWithMetasFuel 64) ctx) ec) v))

# 2472 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueAppResultMatches = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (v : Core_dTerm.t_Value) -> (match (((v_stripPiWithMetas ctx) ec) v) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__546; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__547 } -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl dtb__547)) (Elab_dTypes.v_ecSolsP dtb__547)) (Elab_dTypes.v_ctxDepth ctx)) dtb__546) expected) with
  | Base_dDiagnostic.C_Check_OkC (dtb__548) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__549) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2463 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueAppCandidateMatches = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (target : string) -> (let nd_uscrut5 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__550) -> (match dtb__550 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__551) -> ((((v_overValueAppResultMatches ctx) ec) expected) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (dtb__551).Elab_dTypes.f_DtCtor_dtCtorType))
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__552) -> ((((v_overValueAppResultMatches ctx) ec) expected) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__552))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 2501 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripImplicitPisFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__553, dtb__554, dtb__555, dtb__556, dtb__557) -> (if dtb__554 then (let m = (Elab_dTypes.v_ecNext ec) in (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__558; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__559 } -> ((((v_stripImplicitPisFuel (fuel - 1)) ctx) dtb__559) ((Core_dEval.v_applyClosure dtb__557) (Core_dTerm.C_Value_VMeta (m, Vuna_dCore.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__556; B_dData_dTuple.f_Tuple2_t2_u1 = ec })))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 2498 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stripImplicitPis = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_stripImplicitPisFuel 64) ctx) ec) v))

# 2540 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_selectByBools = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : bool Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__560, dtb__561) -> (match mc1 with
  | Vuna_dCore.C_List_Nil -> ((v_selectByBools dtb__561) Vuna_dCore.C_List_Nil)
  | Vuna_dCore.C_List__x58__x58_ (dtb__562, dtb__563) -> (if dtb__562 then (Vuna_dCore.C_List__x58__x58_ (dtb__560, ((v_selectByBools dtb__561) dtb__563))) else ((v_selectByBools dtb__561) dtb__563))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2565 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverValueTarget = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (short : string) (targets : string Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let nd_uscrut7 = ((B_dData_dList.v_filter ((((v_overValueCandidateMatches globals) ctx) ec) expected)) targets) in (match nd_uscrut7 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__564, dtb__565) -> (match dtb__565 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__564))
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)))

# 2883 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_patHasOverCtor = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__566, dtb__567, dtb__568) -> (v_anyFieldHasOverCtor dtb__567)
  | Frontend_dAst.C_Pat_PAs (dtb__569, dtb__570, dtb__571) -> (v_patHasOverCtor dtb__570)
  | Frontend_dAst.C_Pat_PCon (dtb__572, dtb__573, dtb__574) -> (if (Frontend_dReserved.v_isInternalSyntaxName dtb__572) then true else (v_anyPatHasOverCtor dtb__573))
  | _ -> false
))
# 2891 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_anyPatHasOverCtor = (fun (mc0 : Frontend_dAst.t_Pat Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__575, dtb__576) -> (if (v_patHasOverCtor dtb__575) then true else (v_anyPatHasOverCtor dtb__576))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 2896 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_anyFieldHasOverCtor = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__577, dtb__578) -> (match dtb__577 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__579; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__580 } -> (if (v_patHasOverCtor dtb__580) then true else (v_anyFieldHasOverCtor dtb__578))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2901 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_clausesHaveOverCtor = (fun (mc0 : (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__581, dtb__582) -> (match dtb__581 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__583; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__584 } -> (if (v_anyPatHasOverCtor dtb__583) then true else (v_clausesHaveOverCtor dtb__582))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2960 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstDomExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__585, dtb__586, dtb__587) -> (match dtb__585 with
  | Frontend_dAst.C_Expr_EVar (dtb__588, dtb__589) -> (if (dtb__588 = "->") then (match dtb__586 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__590, dtb__591) -> (B_dData_dMaybe.C_Maybe_Just (dtb__590))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EPi (dtb__592, dtb__593, dtb__594, dtb__595, dtb__596, dtb__597) -> (if dtb__593 then (v_firstDomExpr dtb__596) else (B_dData_dMaybe.C_Maybe_Just (dtb__595)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2965 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNatDomExpr = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__598) -> (match dtb__598 with
  | Frontend_dAst.C_Expr_EVar (dtb__599, dtb__600) -> (if (if (dtb__599 = "Nat") then true else (dtb__599 = "Nat.Nat")) then true else (dtb__599 = Base_dIntrinsics.v_natTypeName))
  | _ -> false
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2956 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_sigStartsNat = (fun (mc0 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__601) -> (v_isNatDomExpr (v_firstDomExpr (dtb__601).Frontend_dAst.f_BindingSig_sigType))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2990 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_pairsToBindings = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__602, dtb__603) -> (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (B_dData_dTuple_dOps.v_firstOf dtb__602); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal ((B_dData_dTuple_dOps.v_secondOf dtb__602))); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty) }, (v_pairsToBindings dtb__603)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2996 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_altsToPairs = (fun (mc0 : Frontend_dAst.t_Alt Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__604, dtb__605) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__604).Frontend_dAst.f_Alt_altPat; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__604).Frontend_dAst.f_Alt_altBody }, (v_altsToPairs dtb__605)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 990 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprWith = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) (headMode : bool) (nameArg : Frontend_dAst.t_Expr) -> (let nd_uscrut6 = (v_handleOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__606) -> (match dtb__606 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__607; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__608; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__609 } -> (let nd_uscrut15 = dtb__609 in (match nd_uscrut15 with
  | Frontend_dAst.C_Expr_ELam (dtb__610, dtb__611, dtb__612) -> (match dtb__610 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__613, dtb__614) -> (match dtb__614 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__615, dtb__616) -> (match dtb__611 with
  | Frontend_dAst.C_Expr_ECase (dtb__617, dtb__618, dtb__619) -> ((Base_dCheck.v_bind ((v_handleClauseFamilies ec) (v_altsToPairs dtb__618))) (fun (fam : string) -> (let nd_uscrut29 = (v_perfFamilyOfCanonical fam) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__620) -> (match dtb__620 with
  | C_PerfFamily_PerfFamily (dtb__621, dtb__622, dtb__623) -> ((Base_dCheck.v_bind ((((v_opFamilyArityOf globals) ec) dtb__621) (Frontend_dAst.v_nodeRefSpan sp))) (fun (k : int) -> (Base_dDiagnostic.C_Check_OkC (((((((((v_handleCall headMode) nameArg) dtb__621) k) dtb__607) dtb__608) dtb__609) sp)))))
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

# 1006 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExpr = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_handleCallExprWith globals) ec) expr) sp) false) (Frontend_dAst.C_Expr_EVar ("_", sp))))

# 1010 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprAt = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_handleCallExprWith globals) ec) expr) sp) true) (Frontend_dAst.C_Expr_EStr (Base_dIntrinsics.v_effDefaultInstance, sp))))

# 1015 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprAtHole = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_handleCallExprWith globals) ec) expr) sp) true) (Frontend_dAst.C_Expr_EVar ("_", sp))))

# 1039 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCandidateCall = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_Expr) (mc3 : Frontend_dAst.t_NodeRef) (mc4 : t_HandleCandidate) -> (match mc4 with
  | C_HandleCandidate_HandleRowRem -> ((((v_handleCallExpr mc0) mc1) mc2) mc3)
  | C_HandleCandidate_HandleAtHole -> ((((v_handleCallExprAtHole mc0) mc1) mc2) mc3)
  | C_HandleCandidate_HandleAtDefault -> ((((v_handleCallExprAt mc0) mc1) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
))

# 3000 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_localClausesToPairs = (fun (mc0 : Frontend_dAst.t_LocalClause Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__624, dtb__625) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__624).Frontend_dAst.f_LocalClause_lcPats; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__624).Frontend_dAst.f_LocalClause_lcBody }, (v_localClausesToPairs dtb__625)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2905 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandLocalFunsF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.C_Check_OkC (e)) else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__626, dtb__627) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__626, dtb__627))))
  | Frontend_dAst.C_Expr_EInt (dtb__628, dtb__629) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__628, dtb__629))))
  | Frontend_dAst.C_Expr_EStr (dtb__630, dtb__631) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__630, dtb__631))))
  | Frontend_dAst.C_Expr_EFloat (dtb__632, dtb__633) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__632, dtb__633))))
  | Frontend_dAst.C_Expr_ELam (dtb__634, dtb__635, dtb__636) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__635)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__634, b2, dtb__636))))))
  | Frontend_dAst.C_Expr_EApp (dtb__637, dtb__638, dtb__639) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__637)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_expandLocalFunsF (fuel - 1)) ec)) dtb__638)) (fun (args2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__639))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__640, dtb__641, dtb__642, dtb__643, dtb__644, dtb__645) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__643)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__644)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__640, dtb__641, dtb__642, dom2, cod2, dtb__645))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__646, dtb__647, dtb__648, dtb__649) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_expandBindingF (fuel - 1)) ec)) dtb__646)) (fun (binds2 : Frontend_dAst.t_Binding Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__647)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (binds2, body2, dtb__648, dtb__649))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__650, dtb__651, dtb__652) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__650)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_expandAltF (fuel - 1)) ec)) dtb__651)) (fun (alts2 : Frontend_dAst.t_Alt Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__652))))))))
  | Frontend_dAst.C_Expr_EIf (dtb__653, dtb__654, dtb__655, dtb__656) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__653)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__654)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__655)) (fun (el2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, el2, dtb__656))))))))))
  | Frontend_dAst.C_Expr_EField (dtb__657, dtb__658, dtb__659) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__657)) (fun (base2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EField (base2, dtb__658, dtb__659))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__660, dtb__661, dtb__662) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (fv : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (B_dData_dTuple_dOps.v_secondOf (Obj.magic fv)))) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic fv)); B_dData_dTuple.f_Tuple2_t2_u1 = v2 })))))) dtb__661)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (dtb__660, fields2, dtb__662))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__663, dtb__664, dtb__665) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__663)) (fun (base2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (fv : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (B_dData_dTuple_dOps.v_secondOf (Obj.magic fv)))) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic fv)); B_dData_dTuple.f_Tuple2_t2_u1 = v2 })))))) dtb__664)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (base2, fields2, dtb__665))))))))
  | Frontend_dAst.C_Expr_EDo (dtb__666, dtb__667) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_expandDoStmtF (fuel - 1)) ec)) dtb__666)) (fun (stmts2 : Frontend_dAst.t_DoStmt Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (stmts2, dtb__667))))))
  | Frontend_dAst.C_Expr_EInterp (dtb__668, dtb__669) -> (Base_dDiagnostic.C_Check_OkC (e))
  | _ -> failwith "DT: impossible branch"
)))
# 2927 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandBindingF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> ((Base_dCheck.v_bind (((v_expandBindingValueF (fuel - 1)) ec) b)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ b with Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (e2)) })))))
# 2938 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandBindingValueF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__670) -> (((v_expandLocalFunsF (fuel - 1)) ec) dtb__670)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__671) -> (let pairs = (v_localClausesToPairs dtb__671) in (if (v_clausesHaveOverCtor pairs) then ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan (b).Frontend_dAst.f_Binding_bindRef)) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousCtor ("constructor pattern", "local function needs an explicit signature"))) "constructor pattern") "local function needs an explicit signature") else (if (if (Elab_dMatch.v_allPIntFirstCol pairs) then (v_sigStartsNat (b).Frontend_dAst.f_Binding_bindSig) else false) then (let missing = (if (Elab_dMatch.v_firstPIntHasZero pairs) then (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natSuccCtor) else (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natZeroCtor)) in (((Base_dErrorCatalog_dElab.v_tcErr1 (Elab_dMatch.v_firstPatSpan pairs)) (Base_dErrorCatalog_dElab.C_TcError_NotExhaustive (missing))) missing)) else ((Elab_dMatch.v_multiToExpr (Elab_dMeta.v_ctorFamilyTable ec)) pairs))))
  | _ -> failwith "DT: impossible branch"
))
# 2972 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandAltF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (alt : Frontend_dAst.t_Alt) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (alt).Frontend_dAst.f_Alt_altBody)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ alt with Frontend_dAst.f_Alt_altBody = b2 })))))
# 2978 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandDoStmtF = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_DoStmt) -> (match mc2 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__672, dtb__673) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_expandBindingF (mc0 - 1)) mc1)) dtb__672)) (fun (b2 : Frontend_dAst.t_Binding Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (b2, dtb__673))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__674, dtb__675) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (mc0 - 1)) mc1) dtb__674)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (v2, dtb__675))))))
  | Frontend_dAst.C_DoStmt_DBind (dtb__676, dtb__677, dtb__678) -> ((Base_dCheck.v_bind (((v_expandLocalFunsF (mc0 - 1)) mc1) dtb__677)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (dtb__676, v2, dtb__678))))))
  | _ -> failwith "DT: impossible branch"
))

# 3015 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindingToExpr = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> ((Base_dCheck.v_bind (((v_expandBindingValueF (fuel - 1)) ec) b)) (fun (value : Frontend_dAst.t_Expr) -> (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__679) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsLocalSig), (dtb__679).Frontend_dAst.f_BindingSig_sigRef)), (Vuna_dCore.C_List__x58__x58_ (value, (Vuna_dCore.C_List__x58__x58_ ((dtb__679).Frontend_dAst.f_BindingSig_sigType, (dtb__679).Frontend_dAst.f_BindingSig_sigCtx)))), (dtb__679).Frontend_dAst.f_BindingSig_sigRef))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (value))
  | _ -> failwith "DT: impossible branch"
))))

# 3008 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_letBindsToPairs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_Binding Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__680, dtb__681) -> ((Base_dCheck.v_bind (((v_bindingToExpr mc0) mc1) dtb__680)) (fun (e : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_letBindsToPairs (mc0 - 1)) mc1) dtb__681)) (fun (r : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__680).Frontend_dAst.f_Binding_bindPat; B_dData_dTuple.f_Tuple2_t2_u1 = e }, r))))))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 3160 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripPisWithMetas = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__682, dtb__683, dtb__684, dtb__685, dtb__686) -> (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__687; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__688 } -> ((((v_stripPisWithMetas (fuel - 1)) ctx) dtb__688) ((Core_dEval.v_applyClosure dtb__686) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__687)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
)))

# 3175 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isMetaHeadedValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VMeta (dtb__689, dtb__690) -> true
  | _ -> false
))

# 3182 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isRigidHeadValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VFloat (dtb__691) -> false
  | Core_dTerm.C_Value_VIf (dtb__692, dtb__693, dtb__694) -> false
  | Core_dTerm.C_Value_VBool (dtb__695) -> false
  | Core_dTerm.C_Value_VStr (dtb__696) -> false
  | Core_dTerm.C_Value_VNat (dtb__697) -> false
  | Core_dTerm.C_Value_VInt (dtb__698) -> false
  | Core_dTerm.C_Value_VProj (dtb__699, dtb__700, dtb__701, dtb__702, dtb__703) -> false
  | Core_dTerm.C_Value_VCase (dtb__704, dtb__705) -> false
  | Core_dTerm.C_Value_VApp (dtb__706, dtb__707) -> false
  | Core_dTerm.C_Value_VMeta (dtb__708, dtb__709) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__710) -> (match dtb__710 with
  | Core_dTerm.C_Neutral_NVar (dtb__711, dtb__712, dtb__713) -> true
  | Core_dTerm.C_Neutral_NGlobal (dtb__714, dtb__715) -> true
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VLam (dtb__716, dtb__717, dtb__718) -> false
  | Core_dTerm.C_Value_VPi (dtb__719, dtb__720, dtb__721, dtb__722, dtb__723) -> false
  | Core_dTerm.C_Value_VType (dtb__724) -> false
  | Core_dTerm.C_Value_VCon (dtb__725, dtb__726) -> true
  | _ -> failwith "DT: impossible branch"
)))

# 3206 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_remainingExplicitPis = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then 0 else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__727, dtb__728, dtb__729, dtb__730, dtb__731) -> (let v2 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__727, (Elab_dTypes.v_ctxDepth ctx), Vuna_dCore.C_List_Nil)))) in (let rest = ((((v_remainingExplicitPis (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__731) v2)) in (if dtb__728 then rest else (rest + 1))))
  | _ -> (let nd_uscrut4 = ((Elab_dMeta.v_linFunArgs ec) v) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__732) -> (match dtb__732 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__733; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__734 } -> (1 + ((((v_remainingExplicitPis (fuel - 1)) ctx) ec) dtb__734))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)))

# 3227 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_tryUseHint = (fun (ctx : Elab_dTypes.t_Ctx) (expected : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) (piTy : Core_dTerm.t_Value) -> (let nd_uscrut4 = ((((v_stripPisWithMetas 64) ctx) ec) piTy) in (match nd_uscrut4 with
  | Base_dDiagnostic.C_Check_OkC (dtb__735) -> (match dtb__735 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__736; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__737 } -> (let forcedRes = ((Elab_dTypes.v_forceVal dtb__737) dtb__736) in (if ((v_isMetaHeadedValue dtb__737) forcedRes) then (if ((v_isRigidHeadValue dtb__737) expected) then (match ((((Elab_dMeta.v_convEc dtb__737) (Elab_dTypes.v_ctxDepth ctx)) expected) forcedRes) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__738) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiagnostic.C_Check_OkC (dtb__739) -> (B_dData_dMaybe.C_Maybe_Just (dtb__739))
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__740) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 3274 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_effRowAndResult = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__741) -> (match dtb__741 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__742, dtb__743) -> (match dtb__743 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__744, dtb__745) -> (match dtb__745 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__746, dtb__747) -> (if (dtb__742 = Base_dIntrinsics.v_effTypeName) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__744; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__746 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3280 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_effRowOfValue = (fun (v : Core_dTerm.t_Value) -> (match (v_effRowAndResult v) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__748) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__748)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3287 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNilRowValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VCon (dtb__749, dtb__750) -> (dtb__749 = Base_dIntrinsics.v_effRowNilCtor)
  | _ -> false
))

# 3294 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryLabelTail = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VCon (dtb__751, dtb__752) -> (if (dtb__751 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut3 = dtb__752 in (match nd_uscrut3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__753, dtb__754) -> (match dtb__754 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__755, dtb__756) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__753; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__755 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3305 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_shortGlobalName = (fun (g : string) -> (Base_dLoc.v_lastSeg g))

# 3315 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_labelHeadArgs = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__757, dtb__758) -> ((v_labelHeadArgs (String.concat "" [mc0; " "; ((Core_dEval.v_showValueAt 6) dtb__757)])) dtb__758)
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 3309 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLabelText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__759) -> (match dtb__759 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__760, dtb__761) -> ((v_labelHeadArgs (v_shortGlobalName dtb__760)) dtb__761)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)))

# 3320 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowNameText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VStr (dtb__762) -> dtb__762
  | _ -> ((Core_dEval.v_showValueAt 6) v)
))

# 3327 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryText = (fun (ec : Elab_dTypes.t_Ec) (n : Core_dTerm.t_Value) (h : Core_dTerm.t_Value) -> (if (((v_rowNameText ec) n) = "default") then ((v_rowLabelText ec) h) else (String.concat "" [((v_rowLabelText ec) h); "@"; ((v_rowNameText ec) n)])))

# 3335 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_namedLabelParts = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__763) -> (match dtb__763 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__764, dtb__765) -> (if (dtb__764 = Base_dIntrinsics.v_effNamedName) then (let nd_uscrut6 = dtb__765 in (match nd_uscrut6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__766, dtb__767) -> (match dtb__767 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__768, dtb__769) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__766; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__768 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 3347 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryTextOf = (fun (ec : Elab_dTypes.t_Ec) (label : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((v_namedLabelParts ec) label) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_rowLabelText ec) label)
  | B_dData_dMaybe.C_Maybe_Just (dtb__770) -> (match dtb__770 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__771; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__772 } -> (((v_rowEntryText ec) dtb__771) dtb__772)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 3354 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowEffectLabels = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (row : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) row) with
  | Core_dTerm.C_Value_VCon (dtb__773, dtb__774) -> (if (dtb__773 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just (Vuna_dCore.C_List_Nil)) else (if (dtb__773 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut5 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__773, dtb__774))) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__775) -> (match dtb__775 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__776; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__777 } -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) dtb__776) then B_dData_dMaybe.C_Maybe_Nothing else (match (((v_rowEffectLabels (fuel - 1)) ec) dtb__777) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__778) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dCore.C_List__x58__x58_ (((v_rowEntryTextOf ec) dtb__776), dtb__778))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 3380 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowNonDefaultHostEntries = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (row : Core_dTerm.t_Value) -> (if (fuel <= 0) then Vuna_dCore.C_List_Nil else (match ((Elab_dTypes.v_forceVal ec) row) with
  | Core_dTerm.C_Value_VCon (dtb__779, dtb__780) -> (if (dtb__779 = Base_dIntrinsics.v_effRowNilCtor) then Vuna_dCore.C_List_Nil else (if (dtb__779 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut5 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__779, dtb__780))) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__781) -> (match dtb__781 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__782; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__783 } -> (let rest = (((v_rowNonDefaultHostEntries (fuel - 1)) ec) dtb__783) in (let nd_uscrut13 = ((v_namedLabelParts ec) dtb__782) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> rest
  | B_dData_dMaybe.C_Maybe_Just (dtb__784) -> (match dtb__784 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__785; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__786 } -> (let nd_uscrut20 = ((Elab_dTypes.v_forceVal ec) dtb__786) in (match nd_uscrut20 with
  | Core_dTerm.C_Value_VNeutral (dtb__787) -> (match dtb__787 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__788, dtb__789) -> (if (Base_dIntrinsics.v_isBuiltinEffectTag dtb__788) then (if (((v_rowNameText ec) dtb__785) = "default") then rest else (Vuna_dCore.C_List__x58__x58_ ((((v_rowEntryText ec) dtb__785) dtb__786), rest))) else rest)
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
)) else Vuna_dCore.C_List_Nil))
  | _ -> Vuna_dCore.C_List_Nil
)))

# 3406 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_joinEffectLabels = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__790, dtb__791) -> (match dtb__791 with
  | Vuna_dCore.C_List_Nil -> dtb__790
  | _ -> (String.concat "" [dtb__790; ", "; (v_joinEffectLabels dtb__791)])
)
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 3414 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_unhandledEffectLabel = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) -> (match (v_effRowOfValue ((Elab_dTypes.v_forceVal ec) expected)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__792) -> (if ((v_isNilRowValue ec) dtb__792) then (match (v_effRowOfValue ((Elab_dTypes.v_forceVal ec) actual)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__793) -> (match (((v_rowEffectLabels 64) ec) dtb__793) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__794) -> (if (((Vuna_dCore.v__x61__x61_ (B_dData_dList.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_List_ua B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String)) dtb__794) Vuna_dCore.C_List_Nil) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb__794)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 3436 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_sameLabelValue = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (let defs = (Elab_dTypes.v_ecDefTbl ec) in (let sols = (Elab_dTypes.v_ecSolsP ec) in (let fa = ((((Core_dEval.v_forceLabelArgs defs) sols) Core_dTerm.v_defaultFuel) a) in (let fb = ((((Core_dEval.v_forceLabelArgs defs) sols) Core_dTerm.v_defaultFuel) b) in (let nd_uscrut7 = (((Core_dEval.v_valueEqFuel Core_dTerm.v_defaultFuel) fa) fb) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__795) -> (if dtb__795 then true else false)
  | _ -> false
)))))))

# 3447 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowContainsValue = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (expected : Core_dTerm.t_Value) (label : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VCon (dtb__796, dtb__797) -> (if (dtb__796 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut6 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__796, dtb__797))) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__798) -> (match dtb__798 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__799; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__800 } -> (if (((v_sameLabelValue ec) label) dtb__799) then true else ((((v_rowContainsValue ec) (fuel - 1)) ((Elab_dTypes.v_forceVal ec) dtb__800)) label))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false)
  | _ -> false
)))

# 3462 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowSubValue = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (actual : Core_dTerm.t_Value) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) actual) with
  | Core_dTerm.C_Value_VCon (dtb__801, dtb__802) -> (if (dtb__801 = Base_dIntrinsics.v_effRowNilCtor) then true else (if (dtb__801 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut6 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__801, dtb__802))) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__803) -> (match dtb__803 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__804; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__805 } -> (if ((((v_rowContainsValue ec) (fuel - 1)) expected) dtb__804) then ((((v_rowSubValue ec) (fuel - 1)) ((Elab_dTypes.v_forceVal ec) dtb__805)) expected) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false))
  | _ -> false
)))

# 3526 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_weakenLabelTerm = (fun (d : int) (label : Core_dTerm.t_Value) (tailF : Core_dTerm.t_Value) (result : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_effWeakenName)), ((Core_dEval.v_quote d) label), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), ((Core_dEval.v_quote d) tailF), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), ((Core_dEval.v_quote d) result), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), term, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)))

# 3482 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_tryEffLift = (fun (ctx : Elab_dTypes.t_Ctx) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (match (((Elab_dMeta.v_globalsLookup Base_dIntrinsics.v_effWeakenName) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__806) -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (match (v_effRowAndResult ((Elab_dTypes.v_forceVal ec) expected)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__807) -> (let nd_uscrut11 = (v_rowEntryLabelTail ((Elab_dTypes.v_forceVal ec) (B_dData_dTuple_dOps.v_firstOf dtb__807))) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__808) -> (match dtb__808 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__809; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__810 } -> (let tailF = ((Elab_dTypes.v_forceVal ec) dtb__810) in (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) tailF) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_effRowAndResult ((Elab_dTypes.v_forceVal ec) actual)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__811) -> (match ((((Elab_dMeta.v_convEc ec) d) (B_dData_dTuple_dOps.v_secondOf dtb__807)) (B_dData_dTuple_dOps.v_secondOf dtb__811)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__812) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiagnostic.C_Check_OkC (dtb__813) -> (let actualRow = (B_dData_dTuple_dOps.v_firstOf dtb__811) in (if ((((v_rowSubValue dtb__813) 64) actualRow) (B_dData_dTuple_dOps.v_firstOf dtb__807)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = term; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__813 })) else (if ((v_isNilRowValue dtb__813) actualRow) then (match (((Elab_dMeta.v_globalsLookup Base_dIntrinsics.v_effRaiseName) globals) dtb__813) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__814) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_effRaiseName)), ((Core_dEval.v_quote d) (B_dData_dTuple_dOps.v_firstOf dtb__807)), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), ((Core_dEval.v_quote d) (B_dData_dTuple_dOps.v_secondOf dtb__807)), Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), term, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__813 }))
  | _ -> failwith "DT: impossible branch"
) else (match ((((Elab_dMeta.v_convEc dtb__813) d) actualRow) tailF) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__815) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiagnostic.C_Check_OkC (dtb__816) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((((v_weakenLabelTerm d) dtb__809) tailF) (B_dData_dTuple_dOps.v_secondOf dtb__807)) term); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__816 }))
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

# 3664 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_typeHeadTerm = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__817) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__817) then (Core_dTerm.C_Term_TRecord (name, Vuna_dCore.C_List_Nil)) else (Core_dTerm.C_Term_TGlobal (name)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (name))
  | _ -> failwith "DT: impossible branch"
))

# 3671 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_typeAppTerm = (fun (ec : Elab_dTypes.t_Ec) (name : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__818) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__818) then (Core_dTerm.C_Term_TRecord (name, args)) else ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (name))) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (name))) args)
  | _ -> failwith "DT: impossible branch"
))

# 4033 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strFromIntTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("strFromInt")), t, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)))

# 4037 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strFromFloatTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("strFromFloat")), t, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)))

# 4040 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_strTypeName, Vuna_dCore.C_List_Nil))))

# 4043 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isStringTyValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__819) -> (match dtb__819 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__820, dtb__821) -> (match dtb__821 with
  | Vuna_dCore.C_List_Nil -> (dtb__820 = Base_dIntrinsics.v_strTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 4125 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorSpineOfType = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TGlobal (dtb__822) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__822; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }
  | Core_dTerm.C_Term_TRecord (dtb__823, dtb__824) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__823; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__824) }
  | Core_dTerm.C_Term_TApp (dtb__825, dtb__826, dtb__827, dtb__828) -> (match (v_ctorSpineOfType dtb__825) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__829; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__830 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__829; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__830) (Vuna_dCore.C_List__x58__x58_ (dtb__826, Vuna_dCore.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }
))

# 4121 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorResultArgs = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__831, dtb__832, dtb__833, dtb__834, dtb__835) -> (v_ctorResultArgs dtb__835)
  | _ -> (B_dData_dTuple_dOps.v_secondOf (v_ctorSpineOfType mc0))
))

# 4133 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_dropPis = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__836, dtb__837, dtb__838, dtb__839, dtb__840) -> (v_dropPis dtb__840)
  | _ -> mc0
))

# 4137 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_identityArgs = (fun (mc0 : int) (mc1 : int) (mc2 : Core_dTerm.t_Term Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__841, dtb__842) -> (match dtb__841 with
  | Core_dTerm.C_Term_TVar (dtb__843, dtb__844, dtb__845) -> (if (dtb__844 = ((mc1 - 1) - mc0)) then (((v_identityArgs (mc0 + 1)) mc1) dtb__842) else false)
  | _ -> false
)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 4147 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorIdentitySpine = (fun (fam : string) (ctor : Elab_dTypes.t_DtCtor) -> (let k = (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope ctor)) in (let args = (v_ctorResultArgs (Elab_dTypes.v_dtCtorType ctor)) in (match (v_ctorSpineOfType (v_dropPis (Elab_dTypes.v_dtCtorType ctor))) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__846; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__847 } -> (if (dtb__846 = fam) then (if ((B_dData_dList.v_length args) > 0) then (if ((B_dData_dList.v_length args) <= k) then (((v_identityArgs 0) k) args) else false) else false) else false)
  | _ -> failwith "DT: impossible branch"
))))

# 4163 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_takeRigsGo = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__848, dtb__849) -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__848), ((v_takeRigsGo (mc0 - 1)) dtb__849))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 4160 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_takeRigs = (fun (n : int) (bs : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((v_takeRigsGo n) bs))

# 4181 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorFamilyArgsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value Vuna_dCore.t_List) (mc3 : Core_dTerm.t_Rig Vuna_dCore.t_List) (mc4 : int) (mc5 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__850, dtb__851) -> (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__852, dtb__853) -> (match ((Elab_dTypes.v_forceVal mc0) mc1) with
  | Core_dTerm.C_Value_VPi (dtb__854, dtb__855, dtb__856, dtb__857, dtb__858) -> (if dtb__855 then ((((((v_ctorFamilyArgsGo mc0) ((Core_dEval.v_applyClosure dtb__858) dtb__850)) dtb__851) dtb__853) mc4) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote mc4) dtb__850); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__852 }, mc5))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple3_t3_u1 = mc1; B_dData_dTuple.f_Tuple3_t3_u2 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 4167 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorFamilyArgs = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ctor : Elab_dTypes.t_DtCtor) (expected : Core_dTerm.t_Value) -> (let fam = (Elab_dTypes.v_dtCtorFamily ctor) in (if ((v_ctorIdentitySpine fam) ctor) then (let nd_uscrut5 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut5 with
  | Core_dTerm.C_Value_VNeutral (dtb__859) -> (match dtb__859 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__860, dtb__861) -> (let arity = (B_dData_dList.v_length (v_ctorResultArgs (Elab_dTypes.v_dtCtorType ctor))) in (if (dtb__860 = fam) then (if ((B_dData_dList.v_length dtb__861) = arity) then ((((((v_ctorFamilyArgsGo ec) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtCtorType ctor))) dtb__861) ((v_takeRigs arity) (Elab_dTypes.v_dtCtorTelescope ctor))) (Elab_dTypes.v_ctxDepth ctx)) Vuna_dCore.C_List_Nil) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 4199 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverPatFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat) -> (let dtnat__862 = mc0 in (if (dtnat__862 = 0) then (Base_dDiagnostic.v_icFuel "pattern resolve") else (let dtb__863 = (dtnat__862 - 1) in (match mc4 with
  | Frontend_dAst.C_Pat_PCon (dtb__864, dtb__865, dtb__866) -> (let nd_uscrut9 = (Frontend_dReserved.v_classify dtb__864) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__867) -> (match dtb__867 with
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__868, dtb__869) -> ((Base_dCheck.v_bind (((((Elab_dMeta.v_resolveOverCtor mc1) (Frontend_dAst.v_nodeRefSpan dtb__866)) (B_dData_dMaybe.C_Maybe_Just (mc3))) dtb__868) dtb__869)) (fun (target : string) -> (((((((v_resolveCtorPatFuel dtb__863) mc1) mc2) mc3) target) dtb__865) (Frontend_dAst.v_nodeRefSpan dtb__866))))
  | Frontend_dReserved.C_Reserved_RsListCons -> (match ((v_litFamilyCons mc1) ((v_listLitFamily mc1) mc3)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__870) -> (((((((v_resolveCtorPatFuel dtb__863) mc1) mc2) mc3) (Elab_dTypes.v_dtCtorName dtb__870)) dtb__865) (Frontend_dAst.v_nodeRefSpan dtb__866))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("__list_literal__", dtb__865, dtb__866)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dReserved.C_Reserved_RsListNil -> (match (((v_litFamilyCtor mc1) ((v_listLitFamily mc1) mc3)) "Nil") with
  | B_dData_dMaybe.C_Maybe_Just (dtb__871) -> (((((((v_resolveCtorPatFuel dtb__863) mc1) mc2) mc3) (Elab_dTypes.v_dtCtorName dtb__871)) dtb__865) (Frontend_dAst.v_nodeRefSpan dtb__866))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("__list_literal__", dtb__865, dtb__866)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((((((v_resolveCtorPatFuel dtb__863) mc1) mc2) mc3) dtb__864) dtb__865) (Frontend_dAst.v_nodeRefSpan dtb__866))
)
  | _ -> (((((((v_resolveCtorPatFuel dtb__863) mc1) mc2) mc3) dtb__864) dtb__865) (Frontend_dAst.v_nodeRefSpan dtb__866))
))
  | Frontend_dAst.C_Pat_PInt (dtb__872, dtb__873) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PAs (dtb__874, dtb__875, dtb__876) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PRecord (dtb__877, dtb__878, dtb__879) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PVar (dtb__880, dtb__881) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PWild (dtb__882) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PStr (dtb__883, dtb__884) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)))))
# 4226 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolveCtorPatFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : string) (mc5 : Frontend_dAst.t_Pat Vuna_dCore.t_List) (mc6 : Base_dLoc.t_Span) -> (let dtnat__885 = mc0 in (if (dtnat__885 = 0) then (Base_dDiagnostic.v_icFuel "pattern resolve") else (let dtb__886 = (dtnat__885 - 1) in (match ((Elab_dMeta.v_dtCtorLookupEc mc1) mc4) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, mc5, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__887) -> (let nd_uscrut10 = ((((v_ctorFamilyArgs mc1) mc2) dtb__887) mc3) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__888) -> (match dtb__888 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__889; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__890; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__891 } -> ((Base_dCheck.v_bind (((((v_resolvePatArgsFuel dtb__886) dtb__891) mc2) dtb__890) mc5)) (fun (q : (Frontend_dAst.t_Pat Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__892; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__893 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, dtb__892, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__893 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, mc5, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
# 4242 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolvePatArgsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat Vuna_dCore.t_List) -> (let dtnat__894 = mc0 in (if (dtnat__894 = 0) then (Base_dDiagnostic.v_icFuel "pattern resolve") else (let dtb__895 = (dtnat__894 - 1) in (match mc4 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Vuna_dCore.C_List__x58__x58_ (dtb__896, dtb__897) -> (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__898, dtb__899, dtb__900, dtb__901, dtb__902) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__898, (Elab_dTypes.v_ctxDepth mc2), Vuna_dCore.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__898) dtb__901) mc2) in (let ty2 = ((Core_dEval.v_applyClosure dtb__902) v) in (if dtb__899 then (((((v_resolvePatArgsFuel dtb__895) mc1) ctx2) ty2) (Vuna_dCore.C_List__x58__x58_ (dtb__896, dtb__897))) else ((Base_dCheck.v_bind (((((v_resolveOverPatFuel dtb__895) mc1) mc2) dtb__901) dtb__896)) (fun (p : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__903; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__904 } -> ((Base_dCheck.v_bind (((((v_resolvePatArgsFuel dtb__895) dtb__904) ctx2) ty2) dtb__897)) (fun (q : (Frontend_dAst.t_Pat Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__905; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__906 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ (dtb__903, dtb__905)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__906 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
)
  | _ -> failwith "DT: impossible branch"
)))))

# 4274 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverAltsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (let dtnat__907 = mc0 in (if (dtnat__907 = 0) then (Base_dDiagnostic.v_icFuel "pattern resolve") else (let dtb__908 = (dtnat__907 - 1) in (let nd_uscrut6 = mc4 in (match nd_uscrut6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__909, dtb__910) -> (match dtb__909 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__911; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__912 } -> ((Base_dCheck.v_bind (((((v_resolveOverPatFuel (bi_natFromInt 512)) mc1) mc2) mc3) dtb__911)) (fun (p : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__913; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__914 } -> ((Base_dCheck.v_bind (((((v_resolveOverAltsGo dtb__908) dtb__914) mc2) mc3) dtb__910)) (fun (q : ((Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__915; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__916 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__913; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__912 }, dtb__915)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__916 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 4270 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverAlts = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (((((v_resolveOverAltsGo (bi_natFromInt 512)) ec) ctx) ty) alts))

# 4316 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveClausePatsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat Vuna_dCore.t_List) -> (let dtnat__917 = mc0 in (if (dtnat__917 = 0) then (Base_dDiagnostic.v_icFuel "pattern resolve") else (let dtb__918 = (dtnat__917 - 1) in (match mc4 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Vuna_dCore.C_List__x58__x58_ (dtb__919, dtb__920) -> (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__921, dtb__922, dtb__923, dtb__924, dtb__925) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__921, (Elab_dTypes.v_ctxDepth mc2), Vuna_dCore.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__921) dtb__924) mc2) in (let ty2 = ((Core_dEval.v_applyClosure dtb__925) v) in (if dtb__922 then (((((v_resolveClausePatsFuel dtb__918) mc1) ctx2) ty2) (Vuna_dCore.C_List__x58__x58_ (dtb__919, dtb__920))) else ((Base_dCheck.v_bind (((((v_resolveOverPatFuel dtb__918) mc1) mc2) dtb__924) dtb__919)) (fun (q : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__926; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__927 } -> ((Base_dCheck.v_bind (((((v_resolveClausePatsFuel dtb__918) dtb__927) ctx2) ty2) dtb__920)) (fun (r : (Frontend_dAst.t_Pat Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__928; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__929 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ (dtb__926, dtb__928)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__929 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
)
  | _ -> failwith "DT: impossible branch"
)))))

# 4298 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverFunPatsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (let dtnat__930 = mc0 in (if (dtnat__930 = 0) then (Base_dDiagnostic.v_icFuel "pattern resolve") else (let dtb__931 = (dtnat__930 - 1) in (let nd_uscrut6 = mc4 in (match nd_uscrut6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__932, dtb__933) -> (match dtb__932 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__934; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__935 } -> ((Base_dCheck.v_bind (((((v_resolveClausePatsFuel (bi_natFromInt 512)) mc1) mc2) mc3) dtb__934)) (fun (q : (Frontend_dAst.t_Pat Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__936; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__937 } -> ((Base_dCheck.v_bind (((((v_resolveOverFunPatsGo dtb__931) dtb__937) mc2) mc3) dtb__933)) (fun (r : ((Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__938; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__939 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__936; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__935 }, dtb__938)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__939 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 4293 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverFunPats = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (expected : Core_dTerm.t_Value) (clauses : (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (((((v_resolveOverFunPatsGo (bi_natFromInt 512)) ec) ctx) expected) clauses))

# 4397 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doMarkerHead = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__940, dtb__941, dtb__942) -> (match dtb__940 with
  | Frontend_dAst.C_Expr_EVar (dtb__943, dtb__944) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__943) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__945) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 4420 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_decodeDoChain = (fun (fuel : int) (canonical : string) (acc : t_DoChainStep Vuna_dCore.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut4 = expr in (match nd_uscrut4 with
  | Frontend_dAst.C_Expr_EApp (dtb__946, dtb__947, dtb__948) -> (match dtb__946 with
  | Frontend_dAst.C_Expr_EVar (dtb__949, dtb__950) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__949) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = expr }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__951) -> (if (canonical <> dtb__951) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut12 = dtb__947 in (match nd_uscrut12 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__952, dtb__953) -> (match dtb__953 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__954, dtb__955) -> (match dtb__954 with
  | Frontend_dAst.C_Expr_ELam (dtb__956, dtb__957, dtb__958) -> (match dtb__956 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__959, dtb__960) -> (match dtb__959 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__961; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__962 } -> (match dtb__960 with
  | Vuna_dCore.C_List_Nil -> (match dtb__955 with
  | Vuna_dCore.C_List_Nil -> ((((v_decodeDoChain (fuel - 1)) dtb__951) (Vuna_dCore.C_List__x58__x58_ ((C_DoChainStep_DoChainStep (dtb__961, dtb__952, (Frontend_dAst.v_nodeRefSpan dtb__950), dtb__962)), acc))) dtb__957)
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

# 4439 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_decodeDoBlock = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__963, dtb__964, dtb__965) -> (match dtb__963 with
  | Frontend_dAst.C_Expr_EVar (dtb__966, dtb__967) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__966) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__968) -> (let nd_uscrut8 = ((((v_decodeDoChain 4096) dtb__968) Vuna_dCore.C_List_Nil) mc0) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__969) -> (match dtb__969 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__970; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__971 } -> (B_dData_dMaybe.C_Maybe_Just ({ f_DoChain_doChainCanonical = dtb__968; f_DoChain_doChainSteps = dtb__970; f_DoChain_doChainLast = dtb__971; f_DoChain_doChainSpan = (Frontend_dAst.v_nodeRefSpan dtb__967) }))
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

# 4451 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_doChainBuild = (fun (mc0 : string) (mc1 : t_DoChainStep Vuna_dCore.t_List) (mc2 : Frontend_dAst.t_Expr) (mc3 : Base_dLoc.t_Span) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__972, dtb__973) -> (match dtb__972 with
  | C_DoChainStep_DoChainStep (dtb__974, dtb__975, dtb__976, dtb__977) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef dtb__976))), (Vuna_dCore.C_List__x58__x58_ (dtb__975, (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__974; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__977 }, Vuna_dCore.C_List_Nil)), ((((v_doChainBuild mc0) dtb__973) mc2) mc3), (Frontend_dAst.v_detachedNodeRef dtb__976))), Vuna_dCore.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef dtb__976)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 4460 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainFallback = (fun (chain : t_DoChain) -> ((((v_doChainBuild (chain).f_DoChain_doChainCanonical) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast) (chain).f_DoChain_doChainSpan))

# 4467 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_splitDoSpine = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__978, dtb__979) -> (match ((v_splitDoSpine ((Core_dEval.v_applyValue mc0) dtb__978)) dtb__979) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__978 }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__980) -> (B_dData_dMaybe.C_Maybe_Just (dtb__980))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 4475 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_splitDoExpected = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VNeutral (dtb__981) -> (match dtb__981 with
  | Core_dTerm.C_Neutral_NVar (dtb__982, dtb__983, dtb__984) -> ((v_splitDoSpine (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__982, dtb__983, Vuna_dCore.C_List_Nil))))) dtb__984)
  | Core_dTerm.C_Neutral_NGlobal (dtb__985, dtb__986) -> ((v_splitDoSpine (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__985, Vuna_dCore.C_List_Nil))))) dtb__986)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4505 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_bindPiTele = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__987, dtb__988, dtb__989, dtb__990, dtb__991) -> (match (v_bindPiTele dtb__991) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__992; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__993 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ ({ f_BindPi_bpImplicit = dtb__988; f_BindPi_bpRig = dtb__989; f_BindPi_bpDom = dtb__990 }, dtb__992)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__993 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
))

# 4512 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindPiRef = (fun (depth : int) (i : int) -> (if (if (i < 0) then true else (i >= depth)) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (((depth - 1) - i)))))

# 4516 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindPiRefers = (fun (pos : int) (depth : int) (i : int) -> (match ((v_bindPiRef depth) i) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__994) -> (dtb__994 = pos)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 4523 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isTypeDom0 = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__995) -> ((Core_dTerm.v_levelToInt dtb__995) = 0)
  | _ -> false
))

# 4528 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isUnaryTypeFun = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__996, dtb__997, dtb__998, dtb__999, dtb__1000) -> (if (v_isTypeDom0 dtb__999) then (v_isTypeDom0 dtb__1000) else false)
  | _ -> false
))

# 4533 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isDictPi = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__1001, dtb__1002, dtb__1003, dtb__1004) -> (match dtb__1001 with
  | Core_dTerm.C_Term_TGlobal (dtb__1005) -> (match dtb__1002 with
  | Core_dTerm.C_Term_TVar (dtb__1006, dtb__1007, dtb__1008) -> (((v_bindPiRefers 0) 1) dtb__1007)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 4538 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindArgElementPos = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__1009, dtb__1010, dtb__1011, dtb__1012) -> (match dtb__1009 with
  | Core_dTerm.C_Term_TVar (dtb__1013, dtb__1014, dtb__1015) -> (match dtb__1010 with
  | Core_dTerm.C_Term_TVar (dtb__1016, dtb__1017, dtb__1018) -> (if (((v_bindPiRefers 0) 4) dtb__1014) then (match ((v_bindPiRef 4) dtb__1017) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1019) -> (if (if (dtb__1019 = 2) then true else (dtb__1019 = 3)) then (B_dData_dMaybe.C_Maybe_Just (dtb__1019)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4549 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindLambdaRig = (fun (mc0 : Core_dTerm.t_Term) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__1020, dtb__1021, dtb__1022, dtb__1023, dtb__1024) -> (match dtb__1023 with
  | Core_dTerm.C_Term_TVar (dtb__1025, dtb__1026, dtb__1027) -> (match dtb__1024 with
  | Core_dTerm.C_Term_TApp (dtb__1028, dtb__1029, dtb__1030, dtb__1031) -> (match dtb__1028 with
  | Core_dTerm.C_Term_TVar (dtb__1032, dtb__1033, dtb__1034) -> (match dtb__1029 with
  | Core_dTerm.C_Term_TVar (dtb__1035, dtb__1036, dtb__1037) -> (if (if (if (((v_bindPiRefers mc1) 5) dtb__1026) then (((v_bindPiRefers 0) 6) dtb__1033) else false) then (((v_bindPiRefers mc2) 6) dtb__1036) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__1022)) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 4558 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindResultIsM = (fun (mc0 : Core_dTerm.t_Term) (mc1 : int) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__1038, dtb__1039, dtb__1040, dtb__1041) -> (match dtb__1038 with
  | Core_dTerm.C_Term_TVar (dtb__1042, dtb__1043, dtb__1044) -> (match dtb__1039 with
  | Core_dTerm.C_Term_TVar (dtb__1045, dtb__1046, dtb__1047) -> (if (((v_bindPiRefers 0) 6) dtb__1043) then (((v_bindPiRefers mc1) 6) dtb__1046) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 4566 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindShapeOf = (fun (ty : Core_dTerm.t_Term) -> (let nd_uscrut1 = (v_bindPiTele ty) in (match nd_uscrut1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1048; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1049 } -> (match dtb__1048 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1050, dtb__1051) -> (match dtb__1051 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1052, dtb__1053) -> (match dtb__1053 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1054, dtb__1055) -> (match dtb__1055 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1056, dtb__1057) -> (match dtb__1057 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1058, dtb__1059) -> (match dtb__1059 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1060, dtb__1061) -> (match dtb__1061 with
  | Vuna_dCore.C_List_Nil -> (if (if (if (if (if (if (if (if (if (if (dtb__1050).f_BindPi_bpImplicit then (v_isUnaryTypeFun (dtb__1050).f_BindPi_bpDom) else false) then (dtb__1052).f_BindPi_bpImplicit else false) then (v_isDictPi (dtb__1052).f_BindPi_bpDom) else false) then (dtb__1054).f_BindPi_bpImplicit else false) then (v_isTypeDom0 (dtb__1054).f_BindPi_bpDom) else false) then (dtb__1056).f_BindPi_bpImplicit else false) then (v_isTypeDom0 (dtb__1056).f_BindPi_bpDom) else false) then (Vuna_dCore.v_not (dtb__1058).f_BindPi_bpImplicit) else false) then (Vuna_dCore.v_not (dtb__1060).f_BindPi_bpImplicit) else false) then (match (v_bindArgElementPos (dtb__1058).f_BindPi_bpDom) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1062) -> (let yPos = (if (dtb__1062 = 2) then 3 else 2) in (match (((v_bindLambdaRig (dtb__1060).f_BindPi_bpDom) dtb__1062) yPos) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1063) -> (if ((v_bindResultIsM dtb__1049) yPos) then (B_dData_dMaybe.C_Maybe_Just ((C_DoBindShape_DoBindShape ((dtb__1058).f_BindPi_bpRig, (dtb__1060).f_BindPi_bpRig, dtb__1063, (dtb__1062 = 2))))) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 4589 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBindHeadOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindName : string) -> (match ((Elab_dTypes.v_ctxLookup bindName) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1064) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup bindName) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1065) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TGlobal (bindName)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1065 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 4600 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBlockShapeOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindName : string) -> (let nd_uscrut4 = ((((v_doBindHeadOf globals) ctx) ec) bindName) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1066) -> (match dtb__1066 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1067; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1068 } -> (match (v_bindShapeOf dtb__1068) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1069) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1067; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1068; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1069 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 4612 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doDictDefer = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1070; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1071 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1070; B_dData_dTuple.f_Tuple2_t2_u1 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1071) Elab_dTypes.C_ConstraintKind_CkDict) m) ((Elab_dTypes.v_forceVal dtb__1071) dom)) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) }))
  | _ -> failwith "DT: impossible branch"
)))

# 4621 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doDictStep = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (dom : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if ((Elab_dDict.v_dictArgUnsolvedMeta ec) dom) then ((((v_doDictDefer ctx) ec) dom) sp) else (let nd_uscrut6 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec) ((Elab_dTypes.v_forceVal ec) dom)) sp) in (match nd_uscrut6 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__1072) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) ((Elab_dTypes.v_forceVal ec) dom)) then ((((v_doDictDefer ctx) ec) dom) sp) else (if ((Elab_dDict.v_isRigidDictArg ec) ((Elab_dTypes.v_forceVal ec) dom)) then ((((v_doDictDefer ctx) ec) dom) sp) else (Base_dDiagnostic.C_Check_ErrC (dtb__1072))))
  | Base_dDiagnostic.C_Check_OkC (dtb__1073) -> (match dtb__1073 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1074; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1075 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1074; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1075 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 4651 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planDoBlock = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (bindName : string) (headTerm : Core_dTerm.t_Term) (bindTyTerm : Core_dTerm.t_Term) (shape : t_DoBindShape) (mVal : Core_dTerm.t_Value) (aVal : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match shape with
  | C_DoBindShape_DoBindShape (dtb__1076, dtb__1077, dtb__1078, dtb__1079) -> (let nd_uscrut15 = ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) bindTyTerm)) in (match nd_uscrut15 with
  | Core_dTerm.C_Value_VPi (dtb__1080, dtb__1081, dtb__1082, dtb__1083, dtb__1084) -> (if dtb__1081 then (let nd_uscrut21 = ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_applyClosure dtb__1084) mVal)) in (match nd_uscrut21 with
  | Core_dTerm.C_Value_VPi (dtb__1085, dtb__1086, dtb__1087, dtb__1088, dtb__1089) -> (if dtb__1086 then (if ((Elab_dDict.v_isDictDomain ec) dtb__1088) then ((Base_dCheck.v_bind ((((((v_doDictStep (fuel - 1)) globals) ctx) ec) sp) dtb__1088)) (fun (dp : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match dp with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1090; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1091 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ f_DoPlan_planBind = bindName; f_DoPlan_planHead = headTerm; f_DoPlan_planMTerm = ((Core_dEval.v_quote (Elab_dTypes.v_ctxDepth ctx)) mVal); f_DoPlan_planMVal = mVal; f_DoPlan_planAVal = aVal; f_DoPlan_planDictTerm = dtb__1090; f_DoPlan_planRigE = dtb__1076; f_DoPlan_planRigL = dtb__1077; f_DoPlan_planInnerRig = dtb__1078; f_DoPlan_planElemFirst = dtb__1079; f_DoPlan_planEc = dtb__1091 }))))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))
  | _ -> failwith "DT: impossible branch"
)))

# 4678 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBindAppTerm = (fun (ecLinear : Elab_dTypes.t_Ec) (ecPaper : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (_usp : Base_dLoc.t_Span) (binderSp : Base_dLoc.t_Span) (plan : t_DoPlan) (binder : string) (aVal : Core_dTerm.t_Value) (eTerm : Core_dTerm.t_Term) (argRig : Core_dTerm.t_Rig) (lamRig : Core_dTerm.t_Rig) (inner : Core_dTerm.t_Term) -> (let depth = (Elab_dTypes.v_ctxDepth ctx) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue binder) aVal) ctx) in (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder ecPaper) ctx) lamRig) aVal) then ((Elab_dMeta.v_wrapOpaqueUses (Vuna_dCore.C_List__x58__x58_ (0, Vuna_dCore.C_List_Nil))) inner) else inner) in (let slot0 = ((Core_dTerm.v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) (B_dData_dMaybe.C_Maybe_Just ((((Core_dTerm.v_shift 0) 1) ((Core_dEval.v_quote depth) ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) (plan).f_DoPlan_planAVal)))))) in (let slot = (if ((Elab_dMeta.v_ctxHasLinear ecLinear) ctx) then (if (((Elab_dMeta.v_termHasOuterLinear ecLinear) ctx2) inner) then (Core_dTerm.v_markLamLinear slot0) else slot0) else slot0) in (let lamTerm = (Core_dTerm.C_Term_TLam (binder, lamRig, slot, binderSp, inner2)) in (let firstTyArg = (if (plan).f_DoPlan_planElemFirst then aVal else (plan).f_DoPlan_planAVal) in (let secondTyArg = (if (plan).f_DoPlan_planElemFirst then (plan).f_DoPlan_planAVal else aVal) in (let args = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (plan).f_DoPlan_planMTerm; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (plan).f_DoPlan_planDictTerm; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote depth) firstTyArg); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote depth) secondTyArg); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = eTerm; B_dData_dTuple.f_Tuple2_t2_u1 = argRig }, (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = lamTerm; B_dData_dTuple.f_Tuple2_t2_u1 = (plan).f_DoPlan_planRigL }, Vuna_dCore.C_List_Nil)))))))))))) in ((Elab_dMeta.v_foldAppTerms (plan).f_DoPlan_planHead) args)))))))))))

# 69 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_elabConAltFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value Vuna_dCore.t_List) (scrutVal : Core_dTerm.t_Value) (expected : Core_dTerm.t_Value) (cname : string) (args : Frontend_dAst.t_Pat Vuna_dCore.t_List) (psp : Base_dLoc.t_Span) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((Elab_dMeta.v_findCtorIn cname) (Elab_dTypes.v_dtDataCtors dd)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dElab.v_tcErr2 psp) (Base_dErrorCatalog_dElab.C_TcError_UnknownConstructorInCase ((Frontend_dAst.v_ctorDisplayName cname), (Elab_dTypes.v_dtDataName dd)))) (Frontend_dAst.v_ctorDisplayName cname)) (Elab_dTypes.v_dtDataName dd))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1092) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan psp)) (((((Elab_dCase.v_bindCtorTele (Frontend_dAst.v_ctorDisplayName cname)) ((v_ctorFieldLabels dd) dtb__1092)) ctx) (Elab_dTypes.v_dtCtorType dtb__1092)) args))) (fun (p : (Elab_dTypes.t_Ctx, Core_dTerm.t_Binder Vuna_dCore.t_List, Frontend_dAst.t_Pat Vuna_dCore.t_List) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1093; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1094; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1095 } -> (if (Elab_dMeta.v_nonEmpty dtb__1095) then (((Base_dErrorCatalog_dElab.v_tcErr1 psp) (Base_dErrorCatalog_dElab.C_TcError_BranchTooManyArgs ((Frontend_dAst.v_ctorDisplayName cname)))) (Frontend_dAst.v_ctorDisplayName cname)) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan psp)) (((((Elab_dCase.v_unifyIdxListDefault ec) Vuna_dCore.C_List_Nil) (Elab_dTypes.v_ctxDepth dtb__1093)) ((Elab_dCase.v_ctorResultValsIn dtb__1093) dtb__1092)) ((B_dData_dList.v_map (fun (v : Core_dTerm.t_Value) -> (((Elab_dTypes.v_refineValue Vuna_dCore.C_List_Nil) Core_dTerm.v_defaultFuel) v))) idxs)))) (fun (refsIdx : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match (((Elab_dCase.v_branchAfterUnify ec) dtb__1093) refsIdx) with
  | Elab_dCase.C_BranchVerdict_BranchImpossibleIndex -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 psp) Base_dErrorCatalog_dElab.C_TcError_ImpossibleBranchIndex))
  | Elab_dCase.C_BranchVerdict_BranchImpossibleEmptyCtx -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 psp) Base_dErrorCatalog_dElab.C_TcError_ImpossibleBranchEmptyCtx))
  | Elab_dCase.C_BranchVerdict_BranchOk -> ((Base_dCheck.v_bind (((((Elab_dCase.v_reflectScrutinee ec) (Elab_dTypes.v_ctxDepth dtb__1093)) refsIdx) ((Elab_dCase.v_ctorValueIn dtb__1093) dtb__1092)) scrutVal)) (fun (refs2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (let refinedExpected = (((Elab_dTypes.v_refineValue refs2) Core_dTerm.v_defaultFuel) expected) in (let branchCtx2 = ((Elab_dTypes.v_ctxRefine dtb__1093) refs2) in ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) branchCtx2) ec) body) refinedExpected)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1096; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1097 } -> (let n = (B_dData_dList.v_length dtb__1094) in (let opaqueIdxs = ((((v_opaqueBranchIndices dtb__1097) branchCtx2) n) (Core_dTerm.v_binderPairs dtb__1094)) in (let bodyTerm1 = ((Elab_dMeta.v_wrapOpaqueUses opaqueIdxs) dtb__1096) in (let bodyTerm2 = (if (((Elab_dMeta.v_isOpaqueRuntimeTyIn dtb__1097) ctx) expected) then (Elab_dMeta.v_castErased bodyTerm1) else bodyTerm1) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Core_dTerm.f_CaseAlt_caseAltName = cname; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__1094; Core_dTerm.f_CaseAlt_caseAltBody = bodyTerm2 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1097 }))))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 110 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabCaseAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Value) (mc5 : Elab_dTypes.t_DtData) (mc6 : Core_dTerm.t_Value Vuna_dCore.t_List) (mc7 : Core_dTerm.t_Value) (mc8 : Core_dTerm.t_Value) (mc9 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc10 : Core_dTerm.t_CaseAlt Vuna_dCore.t_List) -> (match mc9 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1098, dtb__1099) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match dtb__1098 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1100; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1101 } -> (match dtb__1100 with
  | Frontend_dAst.C_Pat_PCon (dtb__1102, dtb__1103, dtb__1104) -> ((Base_dCheck.v_bind ((((((((((((v_elabConAltFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) mc7) mc8) dtb__1102) dtb__1103) (Frontend_dAst.v_nodeRefSpan dtb__1104)) dtb__1101)) (fun (p : (Core_dTerm.t_CaseAlt, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1105; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1106 } -> (((((((((((v_elabCaseAltsFuel (mc0 - 1)) mc1) mc2) dtb__1106) mc4) mc5) mc6) mc7) mc8) dtb__1099) (Vuna_dCore.C_List__x58__x58_ (dtb__1105, mc10)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PVar (dtb__1107, dtb__1108) -> (((((((((((((v_elabCatchAllFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) mc8) dtb__1099) mc10) dtb__1101) dtb__1107) (Frontend_dAst.v_nodeRefSpan dtb__1108))
  | Frontend_dAst.C_Pat_PWild (dtb__1109) -> (((((((((((((v_elabCatchAllFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) mc8) dtb__1099) mc10) dtb__1101) "_") (Frontend_dAst.v_nodeRefSpan dtb__1109))
  | Frontend_dAst.C_Pat_PAs (dtb__1110, dtb__1111, dtb__1112) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1100)) Base_dErrorCatalog_dElab.C_TcError_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PInt (dtb__1113, dtb__1114) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1100)) Base_dErrorCatalog_dElab.C_TcError_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PStr (dtb__1115, dtb__1116) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1100)) Base_dErrorCatalog_dElab.C_TcError_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PRecord (dtb__1117, dtb__1118, dtb__1119) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1100)) Base_dErrorCatalog_dElab.C_TcError_OnlyCtorPatterns)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc10); B_dData_dTuple.f_Tuple2_t2_u1 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 137 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabCatchAllFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTy : Core_dTerm.t_Value) (_udd : Elab_dTypes.t_DtData) (_uidxs : Core_dTerm.t_Value Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (acc : Core_dTerm.t_CaseAlt Vuna_dCore.t_List) (body : Frontend_dAst.t_Expr) (pname : string) (psp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let ctx2 = (if (pname = "_") then ctx else (((Elab_dTypes.v_ctxBindValue pname) scrutTy) ctx)) in (if (Elab_dMeta.v_nonEmpty rest) then ((Base_dErrorCatalog_dElab.v_tcErr0 psp) Base_dErrorCatalog_dElab.C_TcError_CatchAllNotLast) else ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1120; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1121 } -> (let binds = (if (pname = "_") then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ ({ Core_dTerm.f_Binder_binderName = pname; Core_dTerm.f_Binder_binderRig = ((Elab_dMeta.v_rigOfLinearValue ec) scrutTy); Core_dTerm.f_Binder_binderSpan = ((Base_dLoc.v_spanAtName pname) psp) }, Vuna_dCore.C_List_Nil))) in (let bindsRig = ((Elab_dMeta.v_rigOfLinearValue ec) scrutTy) in (let bodyTerm1 = (if (pname = "_") then dtb__1120 else (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1121) ctx) bindsRig) scrutTy) then ((Elab_dMeta.v_wrapOpaqueUses (Vuna_dCore.C_List__x58__x58_ (0, Vuna_dCore.C_List_Nil))) dtb__1120) else dtb__1120)) in (let bodyTerm2 = (if (((Elab_dMeta.v_isOpaqueRuntimeTyIn dtb__1121) ctx) expected) then (Elab_dMeta.v_castErased bodyTerm1) else bodyTerm1) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (Vuna_dCore.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = ""; Core_dTerm.f_CaseAlt_caseAltBinders = binds; Core_dTerm.f_CaseAlt_caseAltBody = bodyTerm2 }, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1121 }))))))
  | _ -> failwith "DT: impossible branch"
)))))))
# 327 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) scrut)) (fun (ps : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match ps with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1122; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1123; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1124 } -> (if (((v_natLitCaseFast dtb__1124) dtb__1123) alts) then ((Base_dCheck.v_step ((Elab_dCase.v_checkCaseAltsFlat dtb__1124) alts)) (fun (_u : int) (ec3 : Elab_dTypes.t_Ec) -> ((((((((((v_checkNatLitCaseFuel (fuel - 1)) globals) ctx) ec3) (v_natToIntTerm dtb__1122)) dtb__1122) v_natTyValue) alts) expected) sp))) else ((Base_dCheck.v_bind ((((v_resolveOverAlts dtb__1124) ctx) dtb__1123) alts)) (fun (q : ((Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1126 } -> (let caseFuel = (((B_dClass_dOrd.v_max Vuna_dCore.v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_Int) (fuel - 1)) (Elab_dCoverage.v_coverageFuelFor ((B_dData_dList.v_map (fun (alt : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (Vuna_dCore.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf (Obj.magic alt)), Vuna_dCore.C_List_Nil)))) dtb__1125))) in ((Base_dCheck.v_bind (((((v_recordAltBindings (bi_natFromInt 1024)) ctx) dtb__1123) dtb__1125) dtb__1126)) (fun (ec2b : Elab_dTypes.t_Ec) -> ((Base_dCheck.v_step ((Elab_dCase.v_checkCaseAltsFlat ec2b) dtb__1125)) (fun (_u : int) (ec3 : Elab_dTypes.t_Ec) -> (if (if ((v_isNatTy ec3) dtb__1123) then (v_allPIntAlts dtb__1125) else false) then (let missing = (if (v_hasPIntZero dtb__1125) then Base_dIntrinsics.v_natSuccCtor else Base_dIntrinsics.v_natZeroCtor) in (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_NotExhaustive ((Frontend_dAst.v_ctorDisplayName missing)))) (Frontend_dAst.v_ctorDisplayName missing))) else (if (if (v_needsMatrixCase dtb__1125) then true else (if ((v_isNatTy ec3) dtb__1123) then (v_hasPIntPat dtb__1125) else false)) then ((((((((v_checkCaseMatrixFuel caseFuel) globals) ctx) ec3) scrut) dtb__1125) expected) sp) else (((((((((v_checkCaseFamFuel caseFuel) globals) ctx) ec3) dtb__1122) dtb__1123) dtb__1125) expected) sp))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 436 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseMatrixFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let name = ("nd_scrut" ^ (string_of_int (Elab_dTypes.v_ctxDepth ctx))) in (let clauses = ((B_dData_dList.v_map (fun (alt : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf (Obj.magic alt)), Vuna_dCore.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic alt)) })) alts) in (let table = (Elab_dMeta.v_ctorFamilyTable ec) in ((Base_dCheck.v_bind (((Elab_dMatch.v_multiToCaseExpr table) clauses) name)) (fun (bodyExpr : Frontend_dAst.t_Expr) -> ((((Elab_dCoverage.v_improveExhaustive table) (fun (_u : int) -> (Elab_dMatch.v_matrixOf clauses))) sp) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ELet ((Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (name, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (scrut)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef sp) }, Vuna_dCore.C_List_Nil)), bodyExpr, false, (Frontend_dAst.v_detachedNodeRef sp)))) expected)))))))))
# 447 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseFamFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (scrutTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) scrutTy) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VNeutral (dtb__1127) -> (match dtb__1127 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1128, dtb__1129) -> (if (if (Base_dIntrinsics.v_isBoolCanonical dtb__1128) then ((B_dData_dList.v_length dtb__1129) = 0) else false) then ((((((((v_checkBoolCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) alts) expected) sp) else (if (dtb__1128 = Base_dIntrinsics.v_intTypeName) then (((((((((v_checkLitCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) Base_dIntrinsics.v_intTypeName) alts) expected) sp) else (if (dtb__1128 = Base_dIntrinsics.v_strTypeName) then (((((((((v_checkLitCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) Base_dIntrinsics.v_strTypeName) alts) expected) sp) else (((((((((((v_checkCaseOfFuel (fuel - 1)) globals) ctx) ec) scrutTerm) scrutTy) dtb__1128) dtb__1129) alts) expected) sp))))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_NotInductiveFamily)
)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_NotInductiveFamily)
))))
# 457 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkBoolCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind ((((((((v_boolAltFuel (fuel - 1)) globals) ctx) ec) alts) Base_dIntrinsics.v_boolTrueCtor) expected) sp)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1130; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1131; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1132 } -> (match dtb__1131 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1133) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (scrutTerm, dtb__1130, dtb__1133)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1132 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((((((((v_boolAltFuel (fuel - 1)) globals) ctx) dtb__1132) alts) Base_dIntrinsics.v_boolFalseCtor) expected) sp)) (fun (q : (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1134; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1135; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1136 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (scrutTerm, dtb__1130, dtb__1134)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1136 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 477 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_boolAltFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (target : string) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (((((((((v_boolAltGoFuel (fuel - 1)) globals) ctx) ec) alts) target) expected) sp) B_dData_dMaybe.C_Maybe_Nothing)))
# 484 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_boolAltGoFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc5 : string) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dLoc.t_Span) (mc8 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1137, dtb__1138) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match dtb__1137 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1139; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1140 } -> (match dtb__1139 with
  | Frontend_dAst.C_Pat_PCon (dtb__1141, dtb__1142, dtb__1143) -> (if (dtb__1141 = mc5) then ((Base_dCheck.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1140) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1144; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1145 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1144; B_dData_dTuple.f_Tuple3_t3_u1 = mc8; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1145 }))
  | _ -> failwith "DT: impossible branch"
))) else (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1138) mc5) mc6) mc7) mc8))
  | Frontend_dAst.C_Pat_PVar (dtb__1146, dtb__1147) -> ((Base_dCheck.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1140) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1148; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1149 } -> (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) dtb__1149) dtb__1138) mc5) mc6) mc7) (B_dData_dMaybe.C_Maybe_Just (dtb__1148)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1150) -> ((Base_dCheck.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1140) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1152 } -> (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) dtb__1152) dtb__1138) mc5) mc6) mc7) (B_dData_dMaybe.C_Maybe_Just (dtb__1151)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1153, dtb__1154, dtb__1155) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1139)) Base_dErrorCatalog_dElab.C_TcError_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PInt (dtb__1156, dtb__1157) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1139)) Base_dErrorCatalog_dElab.C_TcError_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PStr (dtb__1158, dtb__1159) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1139)) Base_dErrorCatalog_dElab.C_TcError_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1160, dtb__1161, dtb__1162) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1139)) Base_dErrorCatalog_dElab.C_TcError_BoolCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match mc8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1163) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1163; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc7) (Base_dErrorCatalog_dElab.C_TcError_NotExhaustive ((Frontend_dAst.v_ctorDisplayName mc5)))) (Frontend_dAst.v_ctorDisplayName mc5))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 531 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind (((((((((v_checkLitAltsFuel (fuel - 1)) globals) ctx) ec) scrutTerm) tyName) alts) expected) sp)) (fun (p : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1164; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1165; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1166 } -> (match (Elab_dCoverage.v_specializationCover dtb__1165) with
  | Elab_dCoverage.C_CoverVerdict_CoverMissing -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseNeedsFallback))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1164; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1166 }))
)
  | _ -> failwith "DT: impossible branch"
)))))
# 547 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Term) (mc5 : string) (mc6 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc7 : Core_dTerm.t_Value) (mc8 : Base_dLoc.t_Span) -> (match mc6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1167, dtb__1168) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match dtb__1167 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1169; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1170 } -> (match dtb__1169 with
  | Frontend_dAst.C_Pat_PInt (dtb__1171, dtb__1172) -> (((((((((((v_litAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (Core_dTerm.C_Term_TInt (dtb__1171))) dtb__1170) dtb__1168) mc7) mc8)
  | Frontend_dAst.C_Pat_PStr (dtb__1173, dtb__1174) -> (((((((((((v_litAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (Core_dTerm.C_Term_TStr (dtb__1173))) dtb__1170) dtb__1168) mc7) mc8)
  | Frontend_dAst.C_Pat_PVar (dtb__1175, dtb__1176) -> ((Base_dCheck.v_bind (((((((((((v_checkLitBoundVarFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) dtb__1175) dtb__1170) mc7) ((Base_dLoc.v_spanAtName dtb__1175) (Frontend_dAst.v_nodeRefSpan dtb__1176))) mc8)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1177; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1178 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1177; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1178 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1179) -> ((Base_dCheck.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1170) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1180; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1181 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1180; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1181 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1182, dtb__1183, dtb__1184) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1169)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PCon (dtb__1185, dtb__1186, dtb__1187) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1169)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1188, dtb__1189, dtb__1190) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1169)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TBool (false)), (Core_dTerm.C_Term_TInt (0)), (Core_dTerm.C_Term_TInt (0)))); B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 576 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_litAltStepFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (litTerm : Core_dTerm.t_Term) (body : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1191; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1192 } -> ((Base_dCheck.v_bind (((((((((v_checkLitAltsFuel (fuel - 1)) globals) ctx) dtb__1192) scrutTerm) tyName) rest) expected) sp)) (fun (q : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1193; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1194; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1195 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((Elab_dMeta.v_litEqName tyName))), scrutTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), litTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), dtb__1191, dtb__1193)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1194; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1195 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 593 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitBoundVarFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (name : string) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (binderSp : Base_dLoc.t_Span) (_usp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (tyName, Vuna_dCore.C_List_Nil))))) ctx) in (let rig = ((Elab_dMeta.v_piBinderRig false) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (tyName, Vuna_dCore.C_List_Nil))))) in ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1196; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1197 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, dtb__1196)), scrutTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1197 }))
  | _ -> failwith "DT: impossible branch"
)))))))
# 642 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (cmpTerm : Core_dTerm.t_Term) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind ((((((((((v_checkNatLitAltsFuel (fuel - 1)) globals) ctx) ec) cmpTerm) bindTerm) binderTy) alts) expected) sp)) (fun (p : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1198; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1199; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1200 } -> (match (Elab_dCoverage.v_specializationCover dtb__1199) with
  | Elab_dCoverage.C_CoverVerdict_CoverMissing -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseNeedsFallback))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1198; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1200 }))
)
  | _ -> failwith "DT: impossible branch"
)))))
# 656 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Term) (mc5 : Core_dTerm.t_Term) (mc6 : Core_dTerm.t_Value) (mc7 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc8 : Core_dTerm.t_Value) (mc9 : Base_dLoc.t_Span) -> (match mc7 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1201, dtb__1202) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match dtb__1201 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1204 } -> (match dtb__1203 with
  | Frontend_dAst.C_Pat_PInt (dtb__1205, dtb__1206) -> ((((((((((((v_natLitAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (Core_dTerm.C_Term_TInt (dtb__1205))) dtb__1204) dtb__1202) mc8) mc9)
  | Frontend_dAst.C_Pat_PVar (dtb__1207, dtb__1208) -> ((Base_dCheck.v_bind (((((((((((v_checkNatLitBoundVarFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) dtb__1207) dtb__1204) mc8) ((Base_dLoc.v_spanAtName dtb__1207) (Frontend_dAst.v_nodeRefSpan dtb__1208))) mc9)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1209; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1210 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1209; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1210 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1211) -> ((Base_dCheck.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1204) mc8)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1212; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1213 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1212; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1213 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1214, dtb__1215, dtb__1216) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1203)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PCon (dtb__1217, dtb__1218, dtb__1219) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1203)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PStr (dtb__1220, dtb__1221) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1203)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1222, dtb__1223, dtb__1224) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1203)) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TBool (false)), (Core_dTerm.C_Term_TInt (0)), (Core_dTerm.C_Term_TInt (0)))); B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 684 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_natLitAltStepFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (cmpTerm : Core_dTerm.t_Term) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (litTerm : Core_dTerm.t_Term) (body : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1225; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1226 } -> ((Base_dCheck.v_bind ((((((((((v_checkNatLitAltsFuel (fuel - 1)) globals) ctx) dtb__1226) cmpTerm) bindTerm) binderTy) rest) expected) sp)) (fun (q : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1227; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1228; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1229 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("bi_eq_int")), cmpTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), litTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), dtb__1225, dtb__1227)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1228; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1229 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 700 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitBoundVarFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (name : string) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (binderSp : Base_dLoc.t_Span) (_usp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) binderTy) ctx) in (let rig = ((Elab_dMeta.v_piBinderRig false) binderTy) in ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1230; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1231 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, dtb__1230)), bindTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1231 }))
  | _ -> failwith "DT: impossible branch"
)))))))
# 714 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseOfFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (scrutTy : Core_dTerm.t_Value) (fam : string) (idxs : Core_dTerm.t_Value Vuna_dCore.t_List) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((Elab_dMeta.v_dtDataLookupEc ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_NotInductiveFamily)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1232) -> ((Base_dCheck.v_bind (((((((((((v_elabCaseAltsFuel (fuel - 1)) globals) ctx) ec) scrutTy) dtb__1232) idxs) ((Elab_dTypes.v_evalCtx ctx) scrutTerm)) expected) alts) Vuna_dCore.C_List_Nil)) (fun (p : (Core_dTerm.t_CaseAlt Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1233; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1234 } -> (((((((((Elab_dCase.v_checkCaseDone dtb__1234) ctx) dtb__1232) idxs) alts) expected) sp) scrutTerm) dtb__1233)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 730 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferCaseEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let pmeta = (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) in (match pmeta with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1235; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1236 } -> (let metaTy = ((Elab_dTypes.v_evalCtx ctx) dtb__1235) in ((Base_dCheck.v_bind ((((((((v_checkCaseFuel (fuel - 1)) globals) ctx) dtb__1236) scrut) alts) metaTy) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1237; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1238 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1237; B_dData_dTuple.f_Tuple3_t3_u1 = metaTy; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1238 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
# 750 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCondBoolFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (c : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) c) Elab_dPrelude.v_boolTyValue) with
  | Base_dDiagnostic.C_Check_OkC (dtb__1239) -> (Base_dDiagnostic.C_Check_OkC (dtb__1239))
  | Base_dDiagnostic.C_Check_ErrC (dtb__1240) -> ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) c)) (fun (pc : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pc with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1241; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1242; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1243 } -> (if (Elab_dMeta.v_isBoolType dtb__1242) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1241; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1243 })) else ((Elab_dTypes.v_errAt sp) (String.concat "" ["if condition must be "; Base_dIntrinsics.v_boolTypeName; " (got "; ((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__1242); ")"])))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 1075 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_handleInferCandidate = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (candidate : t_HandleCandidate) -> ((Base_dCheck.v_bind (((((v_handleCandidateCall globals) ec) expr) (Frontend_dAst.v_exprRef expr)) candidate)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr))))
# 1082 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_handleCheckCandidate = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (candidate : t_HandleCandidate) -> ((Base_dCheck.v_bind (((((v_handleCandidateCall globals) ec) expr) (Frontend_dAst.v_exprRef expr)) candidate)) (fun (callExpr : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr) expected))))
# 1088 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1244) -> ((v_firstSuccessElseFirstError (((((v_handleInferCandidate fuel) globals) ctx) ec) expr)) v_handleCandidatesHeadFirst)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut6 = (v_performOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1245) -> ((Base_dCheck.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_listLitElems expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1246) -> ((Base_dCheck.v_bind ((((v_expandListLit ec) Base_dIntrinsics.v_listFamilyName) dtb__1246) (Frontend_dAst.v_exprSpan expr))) (fun (e2 : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) e2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCore fuel) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1247) -> (match dtb__1247 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1248; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1249 } -> ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1248)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1250; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1251; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1252 } -> ((Base_dCheck.v_bind (((((v_performCallExpr globals) dtb__1252) dtb__1251) dtb__1248) (Frontend_dAst.v_exprSpan expr))) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1252) callExpr)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1112 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCore = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if (v_doMarkerHead expr) then (match (v_decodeDoBlock expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1253) -> ((Base_dCheck.v_bind (((((v_inferDoBlockFuel (fuel - 1)) globals) ctx) ec) dtb__1253)) (fun (r : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1254) -> (Base_dDiagnostic.C_Check_OkC (dtb__1254))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) (v_doChainFallback dtb__1253))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
) else (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) expr))))
# 1130 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCorePlain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (((((v_inferEFuelCorePlainGo fuel) globals) ctx) ec) expr)))
# 1134 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCorePlainGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut5 = expr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EInterp (dtb__1255, dtb__1256) -> (Base_dDiagnostic.v_icInternal "unreordered infix/paren in elaboration")
  | Frontend_dAst.C_Expr_EDo (dtb__1257, dtb__1258) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1258)) Base_dErrorCatalog_dElab.C_TcError_DoUnsupported)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1259, dtb__1260, dtb__1261) -> (((((((v_elabERecUpdateFuel (fuel - 1)) globals) ctx) ec) dtb__1259) dtb__1260) (Frontend_dAst.v_nodeRefSpan dtb__1261))
  | Frontend_dAst.C_Expr_ERecord (dtb__1262, dtb__1263, dtb__1264) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1264)) Base_dErrorCatalog_dElab.C_TcError_RecordsUnsupported)
  | Frontend_dAst.C_Expr_EField (dtb__1265, dtb__1266, dtb__1267) -> (((((((v_elabEFieldFuel (fuel - 1)) globals) ctx) ec) dtb__1265) dtb__1266) (Frontend_dAst.v_nodeRefSpan dtb__1267))
  | Frontend_dAst.C_Expr_ECase (dtb__1268, dtb__1269, dtb__1270) -> (((((((v_inferCaseEFuel (fuel - 1)) globals) ctx) ec) dtb__1268) (v_altsToPairs dtb__1269)) (Frontend_dAst.v_nodeRefSpan dtb__1270))
  | Frontend_dAst.C_Expr_ELet (dtb__1271, dtb__1272, dtb__1273, dtb__1274) -> ((((((((v_inferLetFuel (fuel - 1)) globals) ctx) ec) dtb__1271) dtb__1272) dtb__1273) (Frontend_dAst.v_nodeRefSpan dtb__1274))
  | Frontend_dAst.C_Expr_EIf (dtb__1275, dtb__1276, dtb__1277, dtb__1278) -> ((Base_dCheck.v_bind ((((((v_checkCondBoolFuel (fuel - 1)) globals) ctx) ec) dtb__1275) (Frontend_dAst.v_nodeRefSpan dtb__1278))) (fun (pc : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1279; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1280 } -> ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1280) dtb__1276)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1281; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1282; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1283 } -> ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1283) dtb__1277)) (fun (pe : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pe with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1284; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1285; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1286 } -> (if (if ((v_isIntTy dtb__1286) dtb__1282) then ((v_isNatTy dtb__1286) dtb__1285) else false) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1279, dtb__1281, (v_natToIntTerm dtb__1284))); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1282; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1286 })) else (if (if ((v_isNatTy dtb__1286) dtb__1282) then ((v_isIntTy dtb__1286) dtb__1285) else false) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1279, (v_natToIntTerm dtb__1281), dtb__1284)); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1286 })) else ((Base_dCheck.v_bind ((((Elab_dMeta.v_convEc dtb__1286) (Elab_dTypes.v_ctxDepth ctx)) dtb__1282) dtb__1285)) (fun (ec4 : Elab_dTypes.t_Ec) -> (let branchOpaque = (((Elab_dMeta.v_isOpaqueRuntimeTyIn ec4) ctx) dtb__1282) in (let tTerm2 = (if branchOpaque then (Elab_dMeta.v_castErased dtb__1281) else dtb__1281) in (let eTerm2 = (if branchOpaque then (Elab_dMeta.v_castErased dtb__1284) else dtb__1284) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1279, tTerm2, eTerm2)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1282; B_dData_dTuple.f_Tuple3_t3_u2 = ec4 })))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_ELam (dtb__1287, dtb__1288, dtb__1289) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1289)) Base_dErrorCatalog_dElab.C_TcError_LambdaNoSignature)
  | Frontend_dAst.C_Expr_EApp (dtb__1290, dtb__1291, dtb__1292) -> (match dtb__1290 with
  | Frontend_dAst.C_Expr_EVar (dtb__1293, dtb__1294) -> (match dtb__1291 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1295, dtb__1296) -> (match dtb__1296 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1297, dtb__1298) -> (match dtb__1298 with
  | Vuna_dCore.C_List_Nil -> (let nd_uscrut18 = (Frontend_dReserved.v_classify dtb__1293) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1299) -> (match dtb__1299 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1300, dtb__1301) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1292)) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (dtb__1300, (Frontend_dReserved.v_joinWithAt dtb__1301)))) dtb__1300) (Frontend_dReserved.v_joinWithAt dtb__1301))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1292)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsLocalSig -> ((((((v_inferLocalSigFuel (fuel - 1)) globals) ctx) ec) (Vuna_dCore.C_List__x58__x58_ (dtb__1295, (Vuna_dCore.C_List__x58__x58_ (dtb__1297, Vuna_dCore.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1292))
  | Frontend_dReserved.C_Reserved_RsAscribe -> (((((((v_inferAnnFuel (fuel - 1)) globals) ctx) ec) dtb__1295) dtb__1297) (Frontend_dAst.v_nodeRefSpan dtb__1292))
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1293, dtb__1294))) (Vuna_dCore.C_List__x58__x58_ (dtb__1295, (Vuna_dCore.C_List__x58__x58_ (dtb__1297, Vuna_dCore.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1292)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1293, dtb__1294))) (Vuna_dCore.C_List__x58__x58_ (dtb__1295, (Vuna_dCore.C_List__x58__x58_ (dtb__1297, Vuna_dCore.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1292)) B_dData_dMaybe.C_Maybe_Nothing)
))
  | _ -> (let nd_uscrut17 = (Frontend_dReserved.v_classify dtb__1293) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1302) -> (match dtb__1302 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1303, dtb__1304) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1292)) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (dtb__1303, (Frontend_dReserved.v_joinWithAt dtb__1304)))) dtb__1303) (Frontend_dReserved.v_joinWithAt dtb__1304))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1292)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsLocalSig -> ((((((v_inferLocalSigFuel (fuel - 1)) globals) ctx) ec) dtb__1291) (Frontend_dAst.v_nodeRefSpan dtb__1292))
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1293, dtb__1294))) dtb__1291) (Frontend_dAst.v_nodeRefSpan dtb__1292)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1293, dtb__1294))) dtb__1291) (Frontend_dAst.v_nodeRefSpan dtb__1292)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> (let nd_uscrut14 = (Frontend_dReserved.v_classify dtb__1293) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1305) -> (match dtb__1305 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1306, dtb__1307) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1292)) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (dtb__1306, (Frontend_dReserved.v_joinWithAt dtb__1307)))) dtb__1306) (Frontend_dReserved.v_joinWithAt dtb__1307))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1292)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsLocalSig -> ((((((v_inferLocalSigFuel (fuel - 1)) globals) ctx) ec) dtb__1291) (Frontend_dAst.v_nodeRefSpan dtb__1292))
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1293, dtb__1294))) dtb__1291) (Frontend_dAst.v_nodeRefSpan dtb__1292)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1293, dtb__1294))) dtb__1291) (Frontend_dAst.v_nodeRefSpan dtb__1292)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> (let nd_uscrut11 = (Frontend_dReserved.v_classify dtb__1293) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1308) -> (match dtb__1308 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1309, dtb__1310) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1292)) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (dtb__1309, (Frontend_dReserved.v_joinWithAt dtb__1310)))) dtb__1309) (Frontend_dReserved.v_joinWithAt dtb__1310))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1292)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsLocalSig -> ((((((v_inferLocalSigFuel (fuel - 1)) globals) ctx) ec) dtb__1291) (Frontend_dAst.v_nodeRefSpan dtb__1292))
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1293, dtb__1294))) dtb__1291) (Frontend_dAst.v_nodeRefSpan dtb__1292)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1293, dtb__1294))) dtb__1291) (Frontend_dAst.v_nodeRefSpan dtb__1292)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) dtb__1290) dtb__1291) (Frontend_dAst.v_nodeRefSpan dtb__1292)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | Frontend_dAst.C_Expr_EPi (dtb__1311, dtb__1312, dtb__1313, dtb__1314, dtb__1315, dtb__1316) -> ((((((((((v_inferPiFuel (fuel - 1)) globals) ctx) ec) dtb__1311) dtb__1312) dtb__1313) dtb__1314) dtb__1315) (Frontend_dAst.v_nodeRefSpan dtb__1316))
  | Frontend_dAst.C_Expr_EFloat (dtb__1317, dtb__1318) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TFloat (dtb__1317)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_floatTypeName, Vuna_dCore.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EStr (dtb__1319, dtb__1320) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TStr (dtb__1319)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_strTypeName, Vuna_dCore.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EInt (dtb__1321, dtb__1322) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TInt (dtb__1321)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_intTypeName, Vuna_dCore.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EVar (dtb__1323, dtb__1324) -> (if (dtb__1323 = "Type") then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType ((Core_dTerm.v_levelSucc Core_dTerm.v_levelZero))); B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let nd_uscrut8 = (Frontend_dReserved.v_classify dtb__1323) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1325) -> (match dtb__1325 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1326, dtb__1327) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1324)) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (dtb__1326, (Frontend_dReserved.v_joinWithAt dtb__1327)))) dtb__1326) (Frontend_dReserved.v_joinWithAt dtb__1327))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__1328, dtb__1329) -> ((Base_dCheck.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1324)) B_dData_dMaybe.C_Maybe_Nothing) dtb__1328) dtb__1329)) (fun (t : string) -> (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) t) (Frontend_dAst.v_nodeRefSpan dtb__1324))))
  | _ -> (if (Frontend_dReserved.v_isHoleName dtb__1323) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1324)) Base_dErrorCatalog_dElab.C_TcError_HoleNoExpectedType) else (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) dtb__1323) (Frontend_dAst.v_nodeRefSpan dtb__1324)))
)
  | _ -> (if (Frontend_dReserved.v_isHoleName dtb__1323) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1324)) Base_dErrorCatalog_dElab.C_TcError_HoleNoExpectedType) else (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) dtb__1323) (Frontend_dAst.v_nodeRefSpan dtb__1324)))
)))
  | _ -> failwith "DT: impossible branch"
))))
# 1406 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabEFieldFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (base : Frontend_dAst.t_Expr) (fname : string) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) base)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1330; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1331; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1332 } -> (match ((v_recordTypeOf dtb__1332) dtb__1331) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1333) -> ((Base_dCheck.v_bind ((((v_recordFieldPlan dtb__1332) dtb__1331) fname) sp)) (fun (plan : t_FieldAccessPlan) -> (let arity = (B_dData_dList.v_length ((plan).f_FieldAccessPlan_planData).Elab_dTypes.f_DtData_dtDataParams) in (let tele = ((B_dData_dList.v_drop arity) (Elab_dTypes.v_dtCtorTelescope (plan).f_FieldAccessPlan_planCtor)) in (let proj = (Core_dTerm.C_Term_TProj (dtb__1330, (Elab_dTypes.v_dtCtorName (plan).f_FieldAccessPlan_planCtor), tele, (arity + (plan).f_FieldAccessPlan_planField), (plan).f_FieldAccessPlan_planField)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = (plan).f_FieldAccessPlan_planType; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1332 })))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_hasFieldAccessFuel (fuel - 1)) globals) ctx) dtb__1332) dtb__1330) dtb__1331) fname) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 1432 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabERecUpdateFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (base : Frontend_dAst.t_Expr) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match fields with
  | Vuna_dCore.C_List_Nil -> ((Elab_dTypes.v_errAt sp) "record update needs at least one field")
  | _ -> (if (Elab_dRecords.v_hasDuplicateFieldNames fields) then ((Elab_dTypes.v_errAt sp) "duplicate field in record update") else ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) base)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1334; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1335; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1336 } -> ((Base_dCheck.v_bind ((((v_recordUpdatePlan dtb__1336) dtb__1335) fields) sp)) (fun (plan : t_UpdateAccessPlan) -> (let body = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Elab_dTypes.v_dtCtorName (plan).f_UpdateAccessPlan_upCtor), (Frontend_dAst.v_detachedNodeRef sp))), (plan).f_UpdateAccessPlan_upBodyArgs, (Frontend_dAst.v_detachedNodeRef sp))) in ((Base_dCheck.v_bind ((((((((((((v_elabConAltFuel (fuel - 1)) globals) ctx) dtb__1336) (plan).f_UpdateAccessPlan_upData) (plan).f_UpdateAccessPlan_upIdxs) ((Elab_dTypes.v_evalCtx ctx) dtb__1334)) dtb__1335) (Elab_dTypes.v_dtCtorName (plan).f_UpdateAccessPlan_upCtor)) ((v_recordFieldPats (plan).f_UpdateAccessPlan_upFieldCount) sp)) sp) body)) (fun (q : (Core_dTerm.t_CaseAlt, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1337; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1338 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TRecUpd (dtb__1334, (dtb__1337).Core_dTerm.f_CaseAlt_caseAltName, (Core_dTerm.v_binderPairs (dtb__1337).Core_dTerm.f_CaseAlt_caseAltBinders), (plan).f_UpdateAccessPlan_upFieldIndices, (dtb__1337).Core_dTerm.f_CaseAlt_caseAltBody)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1335; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1338 }))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))))
)))
# 1461 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAnnFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (value : Frontend_dAst.t_Expr) (ty : Frontend_dAst.t_Expr) (_usp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) ty)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1339; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1340; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1341 } -> (let tyVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1339) in ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1341) value) tyVal)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1342; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1343 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1342; B_dData_dTuple.f_Tuple3_t3_u1 = tyVal; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1343 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1483 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLocalSigFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut6 = args in (match nd_uscrut6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1344, dtb__1345) -> (match dtb__1345 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1346, dtb__1347) -> ((Base_dCheck.v_bind (((((((v_elabLocalSigType (fuel - 1)) globals) ctx) ec) dtb__1347) dtb__1346) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1348; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1349 } -> (let tyVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1348) in ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1349) dtb__1344) tyVal)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1350; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1351 } -> (let ctxAll = ((Elab_dMeta.v_leadingImplicitCtxGo ctx) dtb__1348) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1350; B_dData_dTuple.f_Tuple3_t3_u1 = tyVal; B_dData_dTuple.f_Tuple3_t3_u2 = ((Elab_dDict.v_solveLocalDictGoals ctxAll) dtb__1351) })))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict)
)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict)
))))
# 1509 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabLocalSigType = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ctxExprs : Frontend_dAst.t_Expr Vuna_dCore.t_List) (ty : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) ((((Elab_dSig.v_quantifyLocalSig (fun (n : string) -> (if (B_dData_dMaybe.v_isJust ((Elab_dTypes.v_ctxLookup n) ctx)) then true else ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) n) (Elab_dTypes.v_ecGlobalsTbl ec))))) ctxExprs) ty) sp))) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1352; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1353; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1354 } -> (let leadCtx = ((Elab_dMeta.v_leadingImplicitCtxGo ctx) dtb__1352) in ((Base_dCheck.v_bind ((((((v_elabSigDictDomains (fuel - 1)) globals) leadCtx) dtb__1354) ctxExprs) sp)) (fun (q : (Core_dTerm.t_Term Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1355; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1356 } -> (let nImp = (Elab_dMeta.v_leadingImplicitCount dtb__1352) in (let base = ((Elab_dTypes.v_ctxDepth ctx) + nImp) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((Elab_dMeta.v_insertSigDictsNamed (Elab_dMeta.v_localSigDictName base)) dtb__1352) dtb__1355) nImp); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1356 }))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1534 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabSigDictDomains = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Frontend_dAst.t_Expr Vuna_dCore.t_List) (mc5 : Base_dLoc.t_Span) -> (match mc4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1357, dtb__1358) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if (Frontend_dName.v_isMemberConstraintExpr dtb__1357) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_exprSpan dtb__1357)) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict) else (let nd_uscrut9 = (Elab_dSig.v_instanceConstraintParts dtb__1357) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1359) -> (match dtb__1359 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1360; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1361 } -> (match ((Elab_dMeta.v_dtDataLookupEc mc3) (Elab_dMeta.v_dictTypeName dtb__1360)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_exprSpan dtb__1357)) (Base_dErrorCatalog_dElab.C_TcError_UnknownClass (dtb__1360))) dtb__1360)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1362) -> (match ((Elab_dDict.v_dictArgKinds mc3) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName dtb__1360), Vuna_dCore.C_List_Nil))))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_exprSpan dtb__1357)) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1363) -> (if ((B_dData_dList.v_length dtb__1363) <> (B_dData_dList.v_length dtb__1361)) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_exprSpan dtb__1357)) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict) else ((Base_dCheck.v_bind (((((((v_checkArgsAtKinds (mc0 - 1)) mc1) mc2) mc3) dtb__1361) dtb__1363) mc5)) (fun (p : (Core_dTerm.t_Term Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1364; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1365 } -> (let dom = ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal ((Elab_dMeta.v_dictTypeName dtb__1360)))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Term) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic a); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 })) dtb__1364)) in ((Base_dCheck.v_bind ((((((v_elabSigDictDomains (mc0 - 1)) mc1) mc2) dtb__1365) dtb__1358) mc5)) (fun (r : (Core_dTerm.t_Term Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1366; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1367 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ (dom, dtb__1366)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1367 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_exprSpan dtb__1357)) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict)
  | _ -> failwith "DT: impossible branch"
))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 }))
  | _ -> failwith "DT: impossible branch"
))
# 1567 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferPiFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (implicit : bool) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (dom : Frontend_dAst.t_Expr) (cod : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) dom)) (fun (pd : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pd with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1368; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1369; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1370 } -> (let domVal = ((Elab_dTypes.v_evalCtx ctx) dtb__1368) in (let isTypeDom = (Elab_dMeta.v_isTypeDomain domVal) in (let isLinDom = ((Elab_dMeta.v_isLinearType ec) domVal) in (let _ulvl = (Elab_dTypes.v_ctxDepth ctx) in (let ctx2 = (((Elab_dTypes.v_ctxBind name) dtb__1368) ctx) in (let badQty = (match qty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1375) -> (if implicit then true else isTypeDom)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) in (let badLinQty = (match qty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1374) -> (if (Frontend_dAst.v_qtyIsZero dtb__1374) then isLinDom else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) in (if badQty then (if implicit then (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_MultiplicityImplicit (name))) name) else (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_MultiplicityTypeDomain (name))) name)) else (if badLinQty then (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_LinearTypeNeedsOne (name))) name) else ((Base_dCheck.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx2) dtb__1370) cod)) (fun (pc : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pc with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1371; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1372; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1373 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TPi (name, implicit, (if isLinDom then Core_dTerm.C_Rig_Rig1 else (if implicit then ((Elab_dMeta.v_implicitBinderRig ec) domVal) else (((Elab_dMeta.v_rigOfQty false) isTypeDom) qty))), dtb__1368, dtb__1371)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType (((Core_dTerm.v_levelMax dtb__1369) dtb__1372))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1373 }))
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1633 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferOverCtorAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (_ufn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) (short : string) (targets : string Vuna_dCore.t_List) -> (if ((B_dData_dList.v_length targets) <= 1) then ((Base_dCheck.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) sp) B_dData_dMaybe.C_Maybe_Nothing) short) targets)) (fun (t : string) -> ((((((((v_inferAppFuel fuel) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, (Frontend_dAst.v_detachedNodeRef sp)))) args) sp) hint))) else (match (v_lastArgOf args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) sp) B_dData_dMaybe.C_Maybe_Nothing) short) targets)) (fun (t : string) -> ((((((((v_inferAppFuel fuel) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, (Frontend_dAst.v_detachedNodeRef sp)))) args) sp) hint)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1376) -> ((Base_dCheck.v_bind (((((v_inferEFuel fuel) globals) ctx) ec) dtb__1376)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1377; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1378; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1379 } -> ((Base_dCheck.v_bind (((((Elab_dMeta.v_resolveOverCtor dtb__1379) sp) (B_dData_dMaybe.C_Maybe_Just (dtb__1378))) short) targets)) (fun (t : string) -> ((((((((v_inferAppFuel fuel) globals) ctx) dtb__1379) (Frontend_dAst.C_Expr_EVar (t, (Frontend_dAst.v_detachedNodeRef sp)))) args) sp) hint)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 1653 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut8 = fn in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EVar (dtb__1380, dtb__1381) -> (if (dtb__1380 = "->") then (let nd_uscrut11 = args in (match nd_uscrut11 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1382, dtb__1383) -> (match dtb__1383 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1384, dtb__1385) -> (match dtb__1385 with
  | Vuna_dCore.C_List_Nil -> ((((((((((v_inferPiFuel (fuel - 1)) globals) ctx) ec) "_") false) B_dData_dMaybe.C_Maybe_Nothing) dtb__1382) dtb__1384) sp)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InvalidArrowType)
)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InvalidArrowType)
)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_InvalidArrowType)
)) else (if (dtb__1380 = "Type") then (let nd_uscrut11 = args in (match nd_uscrut11 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1386, dtb__1387) -> (match dtb__1386 with
  | Frontend_dAst.C_Expr_EInt (dtb__1388, dtb__1389) -> (match dtb__1387 with
  | Vuna_dCore.C_List_Nil -> (if (dtb__1388 < 0) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1389)) Base_dErrorCatalog_dElab.C_TcError_UniverseLevelNonNegative) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TType ((Core_dTerm.v_levelOfInt dtb__1388))); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType ((Core_dTerm.v_levelSucc (Core_dTerm.v_levelOfInt dtb__1388)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec })))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1381)) Base_dErrorCatalog_dElab.C_TcError_TypeLevelArg)
)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1381)) Base_dErrorCatalog_dElab.C_TcError_TypeLevelArg)
)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1381)) Base_dErrorCatalog_dElab.C_TcError_TypeLevelArg)
)) else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1390, dtb__1391) -> (if (Elab_dTerm_dSupport.v_isFieldSelectorName dtb__1390) then ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint) else (if (Frontend_dReserved.v_isOverCtorName dtb__1390) then ((((((((((v_inferOverCtorAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1390, dtb__1391))) args) sp) hint) (Frontend_dReserved.v_overCtorShort dtb__1390)) (Frontend_dReserved.v_overCtorTargets dtb__1390)) else (match ((Elab_dTypes.v_ctxLookup dtb__1390) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1392) -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) dtb__1390) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1393) -> ((Base_dCheck.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__1393))) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1394; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1395; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1396 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1396) (Core_dTerm.C_Term_TGlobal (dtb__1390))) dtb__1394)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1395; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1396 }))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup dtb__1390) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1397) -> (if (((v_skipArithSpecForHint ec) dtb__1390) hint) then ((Base_dCheck.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__1397)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1398; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1399; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1400 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1400) (Core_dTerm.C_Term_TGlobal (dtb__1390))) dtb__1398)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1399; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1400 }))
  | _ -> failwith "DT: impossible branch"
))) else ((Base_dCheck.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1390) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1401) -> (Base_dDiagnostic.C_Check_OkC (dtb__1401))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__1397)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1402; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1403; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1404 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1404) (Core_dTerm.C_Term_TGlobal (dtb__1390))) dtb__1402)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1403; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1404 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1390) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1405) -> (Base_dDiagnostic.C_Check_OkC (dtb__1405))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__1391)) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (dtb__1390))) dtb__1390)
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
  | Frontend_dAst.C_Expr_EVar (dtb__1406, dtb__1407) -> (if (Elab_dTerm_dSupport.v_isFieldSelectorName dtb__1406) then ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint) else (if (Frontend_dReserved.v_isOverCtorName dtb__1406) then ((((((((((v_inferOverCtorAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1406, dtb__1407))) args) sp) hint) (Frontend_dReserved.v_overCtorShort dtb__1406)) (Frontend_dReserved.v_overCtorTargets dtb__1406)) else (match ((Elab_dTypes.v_ctxLookup dtb__1406) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1408) -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) dtb__1406) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1409) -> ((Base_dCheck.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__1409))) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1410; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1411; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1412 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1412) (Core_dTerm.C_Term_TGlobal (dtb__1406))) dtb__1410)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1411; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1412 }))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup dtb__1406) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1413) -> (if (((v_skipArithSpecForHint ec) dtb__1406) hint) then ((Base_dCheck.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__1413)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1414; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1415; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1416 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1416) (Core_dTerm.C_Term_TGlobal (dtb__1406))) dtb__1414)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1415; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1416 }))
  | _ -> failwith "DT: impossible branch"
))) else ((Base_dCheck.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1406) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1417) -> (Base_dDiagnostic.C_Check_OkC (dtb__1417))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__1413)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1418; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1419; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1420 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1420) (Core_dTerm.C_Term_TGlobal (dtb__1406))) dtb__1418)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1419; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1420 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1406) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1421) -> (Base_dDiagnostic.C_Check_OkC (dtb__1421))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__1407)) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (dtb__1406))) dtb__1406)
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
# 1726 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppGeneralFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1422, dtb__1423) -> ((Base_dCheck.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1422) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1424) -> (Base_dDiagnostic.C_Check_OkC (dtb__1424))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
)))
# 1741 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppGeneralGoFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) fn)) (fun (pf : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pf with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1425; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1426; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1427 } -> ((Base_dCheck.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) dtb__1427) dtb__1426) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1428; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1429; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1430 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1430) dtb__1425) dtb__1428)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1429; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1430 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 1757 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferArgsFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((((((((v_inferArgsGo 64) globals) ctx) ec) ty) args) sp) hint)))
# 1922 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferArgsGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let forced = ((Elab_dTypes.v_forceVal ec) ty) in (match forced with
  | Core_dTerm.C_Value_VPi (dtb__1431, dtb__1432, dtb__1433, dtb__1434, dtb__1435) -> (if dtb__1432 then (if ((Elab_dDict.v_isDictDomain ec) dtb__1434) then (if ((Elab_dDict.v_dictArgUnsolvedMeta ec) dtb__1434) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec) dtb__1434) dtb__1435) args) sp) hint) else ((Base_dCheck.v_bind (((((((v_constrainDictDomFuel (fuel - 1)) globals) ec) ctx) dtb__1434) args) sp)) (fun (ec0 : Elab_dTypes.t_Ec) -> (let nd_uscrut15 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec0) ((Elab_dTypes.v_forceVal ec0) dtb__1434)) sp) in (match nd_uscrut15 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__1436) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec0)) ((Elab_dTypes.v_forceVal ec0) dtb__1434)) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec0) dtb__1434) dtb__1435) args) sp) hint) else (if ((Elab_dDict.v_isRigidDictArg ec0) ((Elab_dTypes.v_forceVal ec0) dtb__1434)) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec0) dtb__1434) dtb__1435) args) sp) hint) else (Base_dDiagnostic.C_Check_ErrC (dtb__1436))))
  | Base_dDiagnostic.C_Check_OkC (dtb__1437) -> (match dtb__1437 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1438; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1439 } -> (let ty2 = ((Core_dEval.v_applyClosure dtb__1435) ((Elab_dTypes.v_evalCtx ctx) dtb__1438)) in ((Base_dCheck.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1439) ty2) args) sp) hint)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1440; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1441; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1442 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1438; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, dtb__1440)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1441; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1442 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))) else (if ((Elab_dDict.v_isMemberDomain ec) dtb__1434) then (match ((((Elab_dDict.v_memberLookup 64) (Elab_dTypes.v_ctxDepth ctx)) ec) dtb__1434) with
  | Elab_dDict.C_MemberLookup_MemberFound (dtb__1443, dtb__1444) -> ((Base_dCheck.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1444) ((Core_dEval.v_applyClosure dtb__1435) dtb__1443)) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1445; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1446; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1447 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote (Elab_dTypes.v_ctxDepth ctx)) dtb__1443); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1445)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1446; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1447 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Elab_dDict.C_MemberLookup_MemberAbsent -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound ("row membership"))) "row membership")
  | Elab_dDict.C_MemberLookup_MemberAmbiguous (dtb__1448) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1449; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1450 } -> (let ec2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1450) Elab_dTypes.C_ConstraintKind_CkRow) m) dtb__1434) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) in ((Base_dCheck.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ec2) ((Core_dEval.v_applyClosure dtb__1435) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1449))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1451; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1452; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1453 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1449; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1451)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1452; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1453 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | Elab_dDict.C_MemberLookup_MemberStuck -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1454; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1455 } -> (let ec2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1455) Elab_dTypes.C_ConstraintKind_CkRow) m) dtb__1434) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) in ((Base_dCheck.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ec2) ((Core_dEval.v_applyClosure dtb__1435) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1454))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1456; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1457; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1458 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1454; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1456)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1457; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1458 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) else (if (((Elab_dMeta.v_isImplicitDomain ctx) ec) dtb__1434) then (if ((Elab_dMeta.v_isStringImplicitDomain ec) dtb__1434) then (match args with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1459, dtb__1460) -> (match (v_instArgOperand dtb__1459) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1461) -> ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1461) dtb__1434)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1462; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1463 } -> ((Base_dCheck.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1463) ((Core_dEval.v_applyClosure dtb__1435) ((Elab_dTypes.v_evalCtx ctx) dtb__1462))) dtb__1460) sp) hint)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1464; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1465; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1466 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1462; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1433 }, dtb__1464)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1465; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1466 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1467; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1468 } -> ((Base_dCheck.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1468) ((Core_dEval.v_applyClosure dtb__1435) ((Elab_dTypes.v_evalCtx ctx) dtb__1467))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1469; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1470; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1471 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1467; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1433 }, dtb__1469)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1470; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1471 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1472; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1473 } -> ((Base_dCheck.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1473) ((Core_dEval.v_applyClosure dtb__1435) ((Elab_dTypes.v_evalCtx ctx) dtb__1472))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1474; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1475; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1476 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1472; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1433 }, dtb__1474)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1475; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1476 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1477; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1478 } -> ((Base_dCheck.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1478) ((Core_dEval.v_applyClosure dtb__1435) ((Elab_dTypes.v_evalCtx ctx) dtb__1477))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1479; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1480; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1481 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1477; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1433 }, dtb__1479)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1480; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1481 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)) else ((Base_dErrorCatalog_dElab.v_tcErr0 sp) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind)))) else (match args with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Vuna_dCore.C_List__x58__x58_ (dtb__1482, dtb__1483) -> (let ec0 = (match hint with
  | B_dData_dMaybe.C_Maybe_Nothing -> ec
  | B_dData_dMaybe.C_Maybe_Just (dtb__1489) -> (if (((((v_remainingExplicitPis 64) ctx) ec) forced) = (B_dData_dList.v_length args)) then (match ((((v_tryUseHint ctx) dtb__1489) ec) forced) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ec
  | B_dData_dMaybe.C_Maybe_Just (dtb__1490) -> dtb__1490
  | _ -> failwith "DT: impossible branch"
) else ec)
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCheck.v_bind (((((Elab_dMeta.v_rigForLinearDomain ec0) sp) dtb__1431) dtb__1433) dtb__1434)) (fun (argRig : Core_dTerm.t_Rig) -> ((Base_dCheck.v_bind (((v_expandArgListLit ec0) dtb__1434) dtb__1482)) (fun (a2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec0) a2) dtb__1434)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1484; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1485 } -> ((Base_dCheck.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1485) ((Core_dEval.v_applyClosure dtb__1435) ((Elab_dTypes.v_evalCtx ctx) dtb__1484))) dtb__1483) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1486; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1487; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1488 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1484; B_dData_dTuple.f_Tuple2_t2_u1 = argRig }, dtb__1486)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1487; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1488 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1491) -> (let nd_uscrut10 = ((Elab_dMeta.v_linFunArgs ec) forced) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match args with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Vuna_dCore.C_List__x58__x58_ (dtb__1492, dtb__1493) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_exprSpan dtb__1492)) Base_dErrorCatalog_dElab.C_TcError_TooManyArgs)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1494) -> (match dtb__1494 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1495; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1496 } -> (match args with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Vuna_dCore.C_List__x58__x58_ (dtb__1497, dtb__1498) -> ((Base_dCheck.v_bind (((((Elab_dMeta.v_rigForLinearDomain ec) sp) "_") ((Elab_dMeta.v_piBinderRig false) dtb__1495)) dtb__1495)) (fun (argRig2 : Core_dTerm.t_Rig) -> ((Base_dCheck.v_bind (((v_expandArgListLit ec) dtb__1495) dtb__1497)) (fun (a2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) a2) dtb__1495)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1499; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1500 } -> ((Base_dCheck.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1500) dtb__1496) dtb__1498) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1501; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1502; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1503 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1499; B_dData_dTuple.f_Tuple2_t2_u1 = argRig2 }, dtb__1501)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1502; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1503 }))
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
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Vuna_dCore.C_List__x58__x58_ (dtb__1504, dtb__1505) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_exprSpan dtb__1504)) Base_dErrorCatalog_dElab.C_TcError_TooManyArgs)
  | _ -> failwith "DT: impossible branch"
)
))))
# 2091 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_deferDictBinderFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1506; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1507 } -> ((Base_dCheck.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ((((((Elab_dTypes.v_ecAddConstraint dtb__1507) Elab_dTypes.C_ConstraintKind_CkDict) m) ((Elab_dTypes.v_forceVal dtb__1507) dom)) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx))) ((Core_dEval.v_applyClosure clo) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1506))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1508; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1509; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1510 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1506; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, dtb__1508)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1509; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1510 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
# 2109 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_constrainDictDomFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (dom : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((Elab_dDict.v_dictClassArg ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (ec))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1511) -> (match ((Elab_dDict.v_dictArgKind ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (ec))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1512) -> (let nd_uscrut11 = dtb__1511 in (match nd_uscrut11 with
  | Core_dTerm.C_Value_VMeta (dtb__1513, dtb__1514) -> (match dtb__1514 with
  | Vuna_dCore.C_List_Nil -> ((Base_dCheck.v_bind ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1511) dtb__1512) args) sp)) (fun (ecProbe : Elab_dTypes.t_Ec) -> (match ((Core_dTerm.v_metaLookup dtb__1513) (Elab_dTypes.v_ecSolTbl ecProbe)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1515) -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) dtb__1513) Vuna_dCore.C_List_Nil) dtb__1515) with
  | Base_dDiagnostic.C_Check_OkC (dtb__1516) -> (Base_dDiagnostic.C_Check_OkC (((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__1516))))
  | Base_dDiagnostic.C_Check_ErrC (dtb__1517) -> (Base_dDiagnostic.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1511) dtb__1512) args) sp)
)
  | _ -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1511) dtb__1512) args) sp)
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 2137 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_constrainDictDomGoKFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (argTy : Core_dTerm.t_Value) (argKind : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match args with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (ec))
  | Vuna_dCore.C_List__x58__x58_ (dtb__1518, dtb__1519) -> (let nd_uscrut11 = (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1518) in (match nd_uscrut11 with
  | Base_dDiagnostic.C_Check_OkC (dtb__1520) -> (match dtb__1520 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1521; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1522; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1523 } -> (let forced = ((Elab_dTypes.v_forceVal dtb__1523) dtb__1522) in (if (Core_dTerm.v_isTypeValue forced) then ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1523) ctx) argTy) argKind) dtb__1519) sp) else (if (((((Elab_dDict.v_argHeadMatchesKind globals) dtb__1523) ctx) forced) argKind) then (match ((((Elab_dMeta.v_convEc dtb__1523) (Elab_dTypes.v_ctxDepth ctx)) argTy) (Elab_dDict.v_neutralHeadOrSelf forced)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__1524) -> (Base_dDiagnostic.C_Check_OkC (dtb__1524))
  | Base_dDiagnostic.C_Check_ErrC (dtb__1525) -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1523) ctx) argTy) argKind) dtb__1519) sp)
  | _ -> failwith "DT: impossible branch"
) else ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1523) ctx) argTy) argKind) dtb__1519) sp))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__1526) -> (Base_dDiagnostic.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 2272 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithCheckFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((v_arithOpNameOf ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1527) -> ((((((((v_specializeArithCheckOpFuel (fuel - 1)) globals) ctx) ec) dtb__1527) args) expected) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))
# 2282 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithCheckOpFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (op : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut8 = args in (match nd_uscrut8 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1528, dtb__1529) -> (match dtb__1529 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1530, dtb__1531) -> (match dtb__1531 with
  | Vuna_dCore.C_List_Nil -> (if ((v_isNatTy ec) expected) then ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1528) v_natTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1532; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1533 } -> ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1533) dtb__1530) v_natTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1534; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1535 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_natApp2 sp) op) dtb__1532) dtb__1534); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1535 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if ((v_isIntTy ec) expected) then ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1528) v_intTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1536; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1537 } -> ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1537) dtb__1530) v_intTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1538; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1539 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_intApp2 sp) op) dtb__1536) dtb__1538); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1539 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if ((v_isFloatTy ec) expected) then ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1528) v_floatTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1540; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1541 } -> ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1541) dtb__1530) v_floatTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1542; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1543 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_floatApp2 sp) op) dtb__1540) dtb__1542); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1543 }))))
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
# 2328 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((v_arithOpNameOf ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1544) -> (((((((v_specializeArithAppOpFuel (fuel - 1)) globals) ctx) ec) dtb__1544) args) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))
# 2338 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithAppOpFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (op : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1545, dtb__1546) -> (match dtb__1546 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1547, dtb__1548) -> (match dtb__1548 with
  | Vuna_dCore.C_List_Nil -> ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1545)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1549; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1550; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1551 } -> ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1551) dtb__1547)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1552; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1553; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1554 } -> (if (if ((v_isNatTy dtb__1554) dtb__1550) then ((v_isNatTy dtb__1554) dtb__1553) else false) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_natApp2 sp) op) dtb__1549) dtb__1552); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1554 })))) else (if (if ((v_isIntTy dtb__1554) dtb__1550) then ((v_isIntTy dtb__1554) dtb__1553) else false) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_intApp2 sp) op) dtb__1549) dtb__1552); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1554 })))) else (if (if ((v_isFloatTy dtb__1554) dtb__1550) then ((v_isFloatTy dtb__1554) dtb__1553) else false) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_floatApp2 sp) op) dtb__1549) dtb__1552); B_dData_dTuple.f_Tuple3_t3_u1 = v_floatTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1554 })))) else (if (if ((v_isNatTy dtb__1554) dtb__1550) then ((v_isIntTy dtb__1554) dtb__1553) else false) then (match (v_isEIntExpr dtb__1547) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1555) -> ((Base_dCheck.v_bind ((v_natLitResult (Frontend_dAst.v_exprSpan dtb__1547)) dtb__1555)) (fun (bNat : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_natApp2 sp) op) dtb__1549) bNat); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1554 }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_intApp2 sp) op) (v_natToIntTerm dtb__1549)) dtb__1552); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1554 }))))
  | _ -> failwith "DT: impossible branch"
) else (if (if ((v_isIntTy dtb__1554) dtb__1550) then ((v_isNatTy dtb__1554) dtb__1553) else false) then (match (v_isEIntExpr dtb__1545) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1556) -> ((Base_dCheck.v_bind ((v_natLitResult (Frontend_dAst.v_exprSpan dtb__1545)) dtb__1556)) (fun (aNat : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_natApp2 sp) op) aNat) dtb__1552); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1554 }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_intApp2 sp) op) dtb__1549) (v_natToIntTerm dtb__1552)); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1554 }))))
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
# 2374 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut6 = (v_handleOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_performOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1557) -> ((Base_dCompilerObs.v_obsCheck "vuna.elab.term.infer") (fun (_u : int) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1558) -> ((Base_dCheck.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_listLitElems expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1559) -> ((Base_dCheck.v_bind ((((v_expandListLit ec) ((v_listLitFamily ec) ((Elab_dTypes.v_forceVal ec) expected))) dtb__1559) (Frontend_dAst.v_exprSpan expr))) (fun (e2 : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) e2) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dCompilerObs.v_obsDefCheckAt 3) "vuna.elab.term.core") (v_exprFormName expr)) (fun (_u : int) -> ((((((v_checkEFuelNoRow fuel) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1560) -> (match dtb__1560 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1561; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1562; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1563 } -> ((v_firstSuccessElseFirstError ((((((v_handleCheckCandidate fuel) globals) ctx) ec) expr) expected)) (v_handleCandidateOrder (v_isSimpleComp dtb__1561)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 2427 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRow = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if (v_doMarkerHead expr) then (match (v_decodeDoBlock expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1564) -> ((Base_dCheck.v_bind ((((((v_checkDoBlockFuel (fuel - 1)) globals) ctx) ec) dtb__1564) expected)) (fun (r : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1565) -> (Base_dDiagnostic.C_Check_OkC (dtb__1565))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) (v_doChainFallback dtb__1564)) expected)
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
) else ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) expr) expected))))
# 2518 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_overValueAppArgMatches = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arg : Frontend_dAst.t_Expr) (target : string) -> (let nd_uscrut6 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1566) -> (match dtb__1566 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__1567) -> ((((((v_argMatchesAgainst fuel) globals) ctx) ec) arg) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (dtb__1567).Elab_dTypes.f_DtCtor_dtCtorType))
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__1568) -> ((((((v_argMatchesAgainst fuel) globals) ctx) ec) arg) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1568))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (false))
)))
# 2527 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_argMatchesAgainst = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arg : Frontend_dAst.t_Expr) (ty : Core_dTerm.t_Value) -> (let nd_uscrut6 = (((v_stripImplicitPis ctx) ec) ty) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1569) -> (match dtb__1569 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1570; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1571 } -> (match ((((((v_checkEFuel fuel) globals) ctx) dtb__1571) arg) dtb__1570) with
  | Base_dDiagnostic.C_Check_OkC (dtb__1572) -> (Base_dDiagnostic.C_Check_OkC (true))
  | Base_dDiagnostic.C_Check_ErrC (dtb__1573) -> (Base_dDiagnostic.C_Check_OkC (false))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (false))
  | _ -> failwith "DT: impossible branch"
)))
# 2536 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_overValueAppArgMatchesAll = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arg : Frontend_dAst.t_Expr) (targets : string Vuna_dCore.t_List) -> (((B_dClass_dTraversable.v_mapM (B_dData_dList.v_Traversable_u8d5b00b732ee433e_uVuna_x36_46_x36_Core_x36_46_x36_List_uf Base_dDiagnostic.v_Applicative_u2b2b444bd70c3f37_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check)) (((((v_overValueAppArgMatches fuel) globals) ctx) ec) arg)) targets))
# 2547 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolveOverValueAppTarget = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (short : string) (targets : string Vuna_dCore.t_List) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let nd_uscrut9 = ((B_dData_dList.v_filter ((((v_overValueAppCandidateMatches globals) ctx) ec) expected)) targets) in (match nd_uscrut9 with
  | Vuna_dCore.C_List_Nil -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
  | Vuna_dCore.C_List__x58__x58_ (dtb__1574, dtb__1575) -> (match dtb__1575 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__1574))
  | _ -> (match args with
  | Vuna_dCore.C_List_Nil -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
  | Vuna_dCore.C_List__x58__x58_ (dtb__1576, dtb__1577) -> ((Base_dCheck.v_bind ((((((v_overValueAppArgMatchesAll (fuel - 1)) globals) ctx) ec) dtb__1576) nd_uscrut9)) (fun (oks : bool Vuna_dCore.t_List) -> (let nd_uscrut17 = ((v_selectByBools nd_uscrut9) oks) in (match nd_uscrut17 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1578, dtb__1579) -> (match dtb__1579 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__1578))
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
))))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
)))
# 2571 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRowPlain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((((((v_checkEFuelNoRowPlainGo fuel) globals) ctx) ec) expr) expected)))
# 2575 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRowPlainGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut6 = expr in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EInterp (dtb__1580, dtb__1581) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EDo (dtb__1582, dtb__1583) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1584, dtb__1585, dtb__1586) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ERecord (dtb__1587, dtb__1588, dtb__1589) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EField (dtb__1590, dtb__1591, dtb__1592) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ELet (dtb__1593, dtb__1594, dtb__1595, dtb__1596) -> (((((((((v_checkLetFuel (fuel - 1)) globals) ctx) ec) dtb__1593) dtb__1594) dtb__1595) expected) (Frontend_dAst.v_nodeRefSpan dtb__1596))
  | Frontend_dAst.C_Expr_ECase (dtb__1597, dtb__1598, dtb__1599) -> ((((((((v_checkCaseFuel (fuel - 1)) globals) ctx) ec) dtb__1597) (v_altsToPairs dtb__1598)) expected) (Frontend_dAst.v_nodeRefSpan dtb__1599))
  | Frontend_dAst.C_Expr_EIf (dtb__1600, dtb__1601, dtb__1602, dtb__1603) -> ((Base_dCheck.v_bind ((((((v_checkCondBoolFuel (fuel - 1)) globals) ctx) ec) dtb__1600) (Frontend_dAst.v_nodeRefSpan dtb__1603))) (fun (pc : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1604; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1605 } -> (let attempt = ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1605) dtb__1601) expected)) (fun (pt : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pt with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1610; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1611 } -> ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1611) dtb__1602) expected)) (fun (pe : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pe with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1612; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1613 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (dtb__1604, dtb__1610, dtb__1612)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1613 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) in (match attempt with
  | Base_dDiagnostic.C_Check_OkC (dtb__1606) -> (Base_dDiagnostic.C_Check_OkC (dtb__1606))
  | Base_dDiagnostic.C_Check_ErrC (dtb__1607) -> (match ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) dtb__1605) expr) expected) with
  | Base_dDiagnostic.C_Check_OkC (dtb__1608) -> (Base_dDiagnostic.C_Check_OkC (dtb__1608))
  | Base_dDiagnostic.C_Check_ErrC (dtb__1609) -> (Base_dDiagnostic.C_Check_ErrC (dtb__1607))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_EPi (dtb__1614, dtb__1615, dtb__1616, dtb__1617, dtb__1618, dtb__1619) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EApp (dtb__1620, dtb__1621, dtb__1622) -> (match dtb__1620 with
  | Frontend_dAst.C_Expr_EVar (dtb__1623, dtb__1624) -> (if (dtb__1623 = "->") then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (if (dtb__1623 = "Type") then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (match dtb__1621 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1625, dtb__1626) -> (match dtb__1626 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1627, dtb__1628) -> (match dtb__1628 with
  | Vuna_dCore.C_List_Nil -> (let nd_uscrut19 = (Frontend_dReserved.v_classify dtb__1623) in (match nd_uscrut19 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1629) -> (match dtb__1629 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1622)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsLocalSig -> ((Base_dCheck.v_bind ((((((v_inferLocalSigFuel (fuel - 1)) globals) ctx) ec) (Vuna_dCore.C_List__x58__x58_ (dtb__1625, (Vuna_dCore.C_List__x58__x58_ (dtb__1627, Vuna_dCore.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1622))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1630; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1631; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1632 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1630; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1632 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dReserved.C_Reserved_RsAscribe -> ((Base_dCheck.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1627)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1633; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1634; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1635 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1635) dtb__1625) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1633))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1623, dtb__1624))) (Vuna_dCore.C_List__x58__x58_ (dtb__1625, (Vuna_dCore.C_List__x58__x58_ (dtb__1627, Vuna_dCore.C_List_Nil))))) expected) (Frontend_dAst.v_nodeRefSpan dtb__1622))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1623, dtb__1624))) (Vuna_dCore.C_List__x58__x58_ (dtb__1625, (Vuna_dCore.C_List__x58__x58_ (dtb__1627, Vuna_dCore.C_List_Nil))))) expected) (Frontend_dAst.v_nodeRefSpan dtb__1622))
))
  | _ -> (let nd_uscrut18 = (Frontend_dReserved.v_classify dtb__1623) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1636) -> (match dtb__1636 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1622)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsLocalSig -> ((Base_dCheck.v_bind ((((((v_inferLocalSigFuel (fuel - 1)) globals) ctx) ec) dtb__1621) (Frontend_dAst.v_nodeRefSpan dtb__1622))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1637; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1638; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1639 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1637; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1639 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1623, dtb__1624))) dtb__1621) expected) (Frontend_dAst.v_nodeRefSpan dtb__1622))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1623, dtb__1624))) dtb__1621) expected) (Frontend_dAst.v_nodeRefSpan dtb__1622))
))
)
  | _ -> (let nd_uscrut15 = (Frontend_dReserved.v_classify dtb__1623) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1640) -> (match dtb__1640 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1622)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsLocalSig -> ((Base_dCheck.v_bind ((((((v_inferLocalSigFuel (fuel - 1)) globals) ctx) ec) dtb__1621) (Frontend_dAst.v_nodeRefSpan dtb__1622))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1641; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1642; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1643 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1641; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1643 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1623, dtb__1624))) dtb__1621) expected) (Frontend_dAst.v_nodeRefSpan dtb__1622))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1623, dtb__1624))) dtb__1621) expected) (Frontend_dAst.v_nodeRefSpan dtb__1622))
))
)
  | _ -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__1623) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1644) -> (match dtb__1644 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1622)) Base_dErrorCatalog_dElab.C_TcError_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsLocalSig -> ((Base_dCheck.v_bind ((((((v_inferLocalSigFuel (fuel - 1)) globals) ctx) ec) dtb__1621) (Frontend_dAst.v_nodeRefSpan dtb__1622))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1645; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1646; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1647 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1645; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1647 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1623, dtb__1624))) dtb__1621) expected) (Frontend_dAst.v_nodeRefSpan dtb__1622))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1623, dtb__1624))) dtb__1621) expected) (Frontend_dAst.v_nodeRefSpan dtb__1622))
))
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) dtb__1620) dtb__1621) expected) (Frontend_dAst.v_nodeRefSpan dtb__1622))
)
  | Frontend_dAst.C_Expr_ELam (dtb__1648, dtb__1649, dtb__1650) -> ((((((((v_checkLamFuel (fuel - 1)) globals) ctx) ec) dtb__1648) dtb__1649) expected) (Frontend_dAst.v_nodeRefSpan dtb__1650))
  | Frontend_dAst.C_Expr_EFloat (dtb__1651, dtb__1652) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1653) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1654) -> (match dtb__1654 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1655; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1656 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1656) dtb__1655) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1657, dtb__1658, dtb__1659) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1660) -> (match dtb__1660 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1661; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1662 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1662) dtb__1661) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1663) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1664) -> (match dtb__1664 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1665; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1666 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1666) dtb__1665) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1667) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1668) -> (match dtb__1668 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1669; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1670 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1670) dtb__1669) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1671) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1672) -> (match dtb__1672 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1673; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1674 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1674) dtb__1673) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1675) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1676) -> (match dtb__1676 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1677; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1678 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1678) dtb__1677) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1679, dtb__1680, dtb__1681, dtb__1682, dtb__1683) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1684) -> (match dtb__1684 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1685; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1686 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1686) dtb__1685) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1687, dtb__1688) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1689) -> (match dtb__1689 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1690; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1691 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1691) dtb__1690) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1692, dtb__1693) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1694) -> (match dtb__1694 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1695; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1696 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1696) dtb__1695) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1697, dtb__1698) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1699) -> (match dtb__1699 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1700; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1701 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1701) dtb__1700) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1702) -> (match dtb__1702 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1703, dtb__1704) -> (match dtb__1704 with
  | Vuna_dCore.C_List_Nil -> (if (dtb__1703 = Base_dIntrinsics.v_floatTypeName) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TFloat (dtb__1651)); B_dData_dTuple.f_Tuple2_t2_u1 = ec })) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1705) -> (match dtb__1705 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1706; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1707 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1707) dtb__1706) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1708) -> (match dtb__1708 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1709; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1710 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1710) dtb__1709) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1711) -> (match dtb__1711 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1712; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1713 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1713) dtb__1712) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1714, dtb__1715, dtb__1716) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1717) -> (match dtb__1717 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1718; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1719 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1719) dtb__1718) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1720, dtb__1721, dtb__1722, dtb__1723, dtb__1724) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1725) -> (match dtb__1725 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1726; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1727 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1727) dtb__1726) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1728) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1652)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1729) -> (match dtb__1729 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1730; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1731 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1731) dtb__1730) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1732, dtb__1733) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EStr (dtb__1734, dtb__1735) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1736) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1737) -> (match dtb__1737 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1738; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1739 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1739) dtb__1738) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1740, dtb__1741, dtb__1742) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1743) -> (match dtb__1743 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1744; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1745 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1745) dtb__1744) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1746) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1747) -> (match dtb__1747 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1748; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1749 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1749) dtb__1748) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1750) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1751) -> (match dtb__1751 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1752; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1753 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1753) dtb__1752) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1754) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1755) -> (match dtb__1755 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1756; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1757 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1757) dtb__1756) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1758) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1759) -> (match dtb__1759 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1760; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1761 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1761) dtb__1760) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1762, dtb__1763, dtb__1764, dtb__1765, dtb__1766) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1767) -> (match dtb__1767 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1768; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1769 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1769) dtb__1768) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1770, dtb__1771) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1772) -> (match dtb__1772 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1773; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1774 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1774) dtb__1773) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1775, dtb__1776) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1777) -> (match dtb__1777 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1778; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1779 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1779) dtb__1778) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1780, dtb__1781) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1782) -> (match dtb__1782 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1783; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1784 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1784) dtb__1783) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1785) -> (match dtb__1785 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1786, dtb__1787) -> (match dtb__1787 with
  | Vuna_dCore.C_List_Nil -> (if (dtb__1786 = Base_dIntrinsics.v_strTypeName) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TStr (dtb__1734)); B_dData_dTuple.f_Tuple2_t2_u1 = ec })) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1788) -> (match dtb__1788 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1789; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1790 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1790) dtb__1789) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1791) -> (match dtb__1791 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1792; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1793 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1793) dtb__1792) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1794) -> (match dtb__1794 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1795; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1796 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1796) dtb__1795) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1797, dtb__1798, dtb__1799) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1800) -> (match dtb__1800 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1801; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1802 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1802) dtb__1801) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1803, dtb__1804, dtb__1805, dtb__1806, dtb__1807) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1808) -> (match dtb__1808 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1809; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1810 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1810) dtb__1809) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1811) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1735)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1812) -> (match dtb__1812 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1813; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1814 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1814) dtb__1813) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1815, dtb__1816) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EInt (dtb__1817, dtb__1818) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1819) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1820) -> (match dtb__1820 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1821; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1822 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1822) dtb__1821) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1823, dtb__1824, dtb__1825) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1826) -> (match dtb__1826 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1827; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1828 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1828) dtb__1827) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1829) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1830) -> (match dtb__1830 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1831; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1832 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1832) dtb__1831) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1833) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1834) -> (match dtb__1834 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1835; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1836 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1836) dtb__1835) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1837) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1838) -> (match dtb__1838 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1839; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1840 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1840) dtb__1839) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1841) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1842) -> (match dtb__1842 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1843; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1844 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1844) dtb__1843) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1845, dtb__1846, dtb__1847, dtb__1848, dtb__1849) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1850) -> (match dtb__1850 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1851; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1852 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1852) dtb__1851) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1853, dtb__1854) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1855) -> (match dtb__1855 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1856; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1857 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1857) dtb__1856) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1858, dtb__1859) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1860) -> (match dtb__1860 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1861; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1862 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1862) dtb__1861) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1863, dtb__1864) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1865) -> (match dtb__1865 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1866; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1867 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1867) dtb__1866) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1868) -> (match dtb__1868 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1869, dtb__1870) -> (match dtb__1870 with
  | Vuna_dCore.C_List_Nil -> (if (dtb__1869 = Base_dIntrinsics.v_natTypeName) then ((Base_dCheck.v_bind ((v_natLitResult (Frontend_dAst.v_nodeRefSpan dtb__1818)) dtb__1817)) (fun (t : Core_dTerm.t_Term) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = t; B_dData_dTuple.f_Tuple2_t2_u1 = ec })))) else (if (dtb__1869 = Base_dIntrinsics.v_intTypeName) then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1871) -> (match dtb__1871 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1872; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1873 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1873) dtb__1872) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1874) -> (match dtb__1874 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1875; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1876 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1876) dtb__1875) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1877) -> (match dtb__1877 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1878; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1879 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1879) dtb__1878) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1880, dtb__1881, dtb__1882) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1883) -> (match dtb__1883 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1884; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1885 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1885) dtb__1884) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1886, dtb__1887, dtb__1888, dtb__1889, dtb__1890) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1891) -> (match dtb__1891 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1892; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1893 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1893) dtb__1892) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1894) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1818)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1895) -> (match dtb__1895 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1896; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1897 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1897) dtb__1896) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1898, dtb__1899) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__1900, dtb__1901) -> (if (Frontend_dReserved.v_isHoleName dtb__1900) then (let pmeta = (((((Elab_dMetaSpans.v_newHoleMeta ctx) ec) (Frontend_dAst.v_nodeRefSpan dtb__1901)) expected) (Frontend_dReserved.v_holeNameOf dtb__1900)) in (match pmeta with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1902; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1903 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1902; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1903 }))
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = (Frontend_dReserved.v_classify dtb__1900) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1904) -> (match dtb__1904 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1905, dtb__1906) -> ((Base_dCheck.v_bind (((((((v_resolveOverValueTarget globals) ctx) ec) dtb__1905) dtb__1906) expected) (Frontend_dAst.v_nodeRefSpan dtb__1901))) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1901))) Vuna_dCore.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1901))))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__1907, dtb__1908) -> ((Base_dCheck.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1901)) (B_dData_dMaybe.C_Maybe_Just (expected))) dtb__1907) dtb__1908)) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1901))) Vuna_dCore.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1901))))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1900, dtb__1901))) Vuna_dCore.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1901))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1900, dtb__1901))) Vuna_dCore.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1901))
)))
  | _ -> failwith "DT: impossible branch"
))))
# 2869 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : Frontend_dAst.t_Binding Vuna_dCore.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind ((Elab_dTerm_dSupport.v_checkBindingSigs rec_u) binds)) (fun (_u : int) -> ((Base_dCheck.v_bind (((v_letBindsToPairs (fuel - 1)) ec) binds)) (fun (binds2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx) ec) binds2) body) rec_u) expected) sp)))))))
# 3025 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : Frontend_dAst.t_Binding Vuna_dCore.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind ((Elab_dTerm_dSupport.v_checkBindingSigs rec_u) binds)) (fun (_u : int) -> ((Base_dCheck.v_bind (((v_letBindsToPairs (fuel - 1)) ec) binds)) (fun (binds2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx) ec) binds2) body) rec_u) sp)))))))
# 3035 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetGoFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : bool) (mc7 : Core_dTerm.t_Value) (mc8 : Base_dLoc.t_Span) -> (match mc4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1909, dtb__1910) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((((((((((v_checkLetOneFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1909) dtb__1910) mc5) mc6) mc7) mc8))
  | Vuna_dCore.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc7))
  | _ -> failwith "DT: impossible branch"
))
# 3044 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetOneFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bnd : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match (B_dData_dTuple_dOps.v_firstOf bnd) with
  | Frontend_dAst.C_Pat_PVar (dtb__1911, dtb__1912) -> (let value = (B_dData_dTuple_dOps.v_secondOf bnd) in ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1913; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1914; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1915 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1914) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1911) dtb__1914) ctx) in (let ec1a = ((((v_recordBinderAt dtb__1911) ((v_binderSpanFor dtb__1911) (Frontend_dAst.v_nodeRefSpan dtb__1912))) ctx2) dtb__1915) in ((Base_dCheck.v_bind (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx2) ec1a) rest) body) rec_u) expected) sp)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1916; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1917 } -> (let bodyTerm2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1917) ctx) rig) dtb__1914) then ((Elab_dMeta.v_wrapOpaqueUses (Vuna_dCore.C_List__x58__x58_ (0, Vuna_dCore.C_List_Nil))) dtb__1916) else dtb__1916) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (dtb__1911, rig, B_dData_dMaybe.C_Maybe_Nothing, ((Base_dLoc.v_spanAtName dtb__1911) (Frontend_dAst.v_nodeRefSpan dtb__1912)), bodyTerm2)), dtb__1913, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1917 })))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Pat_PWild (dtb__1918) -> (let value = (B_dData_dTuple_dOps.v_secondOf bnd) in ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1919; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1920; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1921 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1920) in ((Base_dCheck.v_bind (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx) dtb__1921) rest) body) rec_u) expected) sp)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1922; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1923 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam ("_", rig, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.v_nodeRefSpan dtb__1918), (((Core_dTerm.v_shift 0) 1) dtb__1922))), dtb__1919, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1923 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Pat_PAs (dtb__1924, dtb__1925, dtb__1926) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PCon (dtb__1927, dtb__1928, dtb__1929) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PInt (dtb__1930, dtb__1931) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PStr (dtb__1932, dtb__1933) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PRecord (dtb__1934, dtb__1935, dtb__1936) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | _ -> failwith "DT: impossible branch"
)))
# 3097 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetGoFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut8 = binds in (match nd_uscrut8 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1937, dtb__1938) -> (match dtb__1937 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1939; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1940 } -> (match dtb__1939 with
  | Frontend_dAst.C_Pat_PVar (dtb__1941, dtb__1942) -> (((((((((((v_inferLetBoundFuel (fuel - 1)) globals) ctx) ec) dtb__1941) dtb__1940) dtb__1938) body) rec_u) ((v_binderSpanFor dtb__1941) (Frontend_dAst.v_nodeRefSpan dtb__1942))) sp)
  | Frontend_dAst.C_Pat_PWild (dtb__1943) -> ((((((((((v_inferLetIgnoredFuel (fuel - 1)) globals) ctx) ec) dtb__1940) dtb__1938) body) rec_u) (Frontend_dAst.v_nodeRefSpan dtb__1943)) sp)
  | Frontend_dAst.C_Pat_PAs (dtb__1944, dtb__1945, dtb__1946) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1940, (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1939; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1938), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1939)) }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1939)))))
  | Frontend_dAst.C_Pat_PCon (dtb__1947, dtb__1948, dtb__1949) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1940, (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1939; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1938), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1939)) }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1939)))))
  | Frontend_dAst.C_Pat_PInt (dtb__1950, dtb__1951) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1940, (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1939; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1938), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1939)) }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1939)))))
  | Frontend_dAst.C_Pat_PStr (dtb__1952, dtb__1953) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1940, (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1939; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1938), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1939)) }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1939)))))
  | Frontend_dAst.C_Pat_PRecord (dtb__1954, dtb__1955, dtb__1956) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1940, (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1939; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1938), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1939)) }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1939)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) body)
  | _ -> failwith "DT: impossible branch"
))))
# 3115 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetBoundFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (value : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (binderSp : Base_dLoc.t_Span) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1957; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1958; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1959 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1958) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) dtb__1958) ctx) in (let ec1a = ((((v_recordBinderAt name) binderSp) ctx2) dtb__1959) in ((Base_dCheck.v_bind ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx2) ec1a) rest) body) rec_u) sp)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1960; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1961; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1962 } -> (let bodyTerm2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1962) ctx) rig) dtb__1958) then ((Elab_dMeta.v_wrapOpaqueUses (Vuna_dCore.C_List__x58__x58_ (0, Vuna_dCore.C_List_Nil))) dtb__1960) else dtb__1960) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, bodyTerm2)), dtb__1957, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1961; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1962 })))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3138 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetIgnoredFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (value : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (binderSp : Base_dLoc.t_Span) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1963; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1964; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1965 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1964) in ((Base_dCheck.v_bind ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx) dtb__1965) rest) body) rec_u) sp)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1966; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1967; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1968 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam ("_", rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, (((Core_dTerm.v_shift 0) 1) dtb__1966))), dtb__1963, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1967; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1968 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3247 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelHint = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1969) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_performOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1970) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1971) -> ((Base_dCheck.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match expr with
  | Frontend_dAst.C_Expr_EApp (dtb__1972, dtb__1973, dtb__1974) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) dtb__1972) dtb__1973) (Frontend_dAst.v_nodeRefSpan dtb__1974)) (B_dData_dMaybe.C_Maybe_Just (expected)))
  | _ -> (((((v_inferEFuel fuel) globals) ctx) ec) expr)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 3534 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkByInferFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut6 = ((((((v_inferEFuelHint (fuel - 1)) globals) ctx) ec) expr) expected) in (match nd_uscrut6 with
  | Base_dDiagnostic.C_Check_OkC (dtb__1975) -> (match dtb__1975 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1976; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1977; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1978 } -> (match ((((v_coerceTerm dtb__1978) expected) dtb__1977) dtb__1976) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1979) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1979; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__1978) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__1978) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__1977) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__1980) -> (match ((((((v_tryEffLift ctx) globals) dtb__1978) expected) dtb__1977) dtb__1976) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1981) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1981); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) (B_dData_dTuple_dOps.v_secondOf dtb__1981)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_unhandledEffectLabel dtb__1978) expected) dtb__1977) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1982) -> ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> ((Elab_dTerm_dSupport.v_withEffectLabels dtb__1982) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldEffect (("actual: " ^ (Core_dEval.v_showValue dtb__1977))))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldEffect (("expected: " ^ (Core_dEval.v_showValue expected))))) d))))) (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dErrorCatalog_dElab.C_TcError_UnhandledEffects ((v_joinEffectLabels dtb__1982)))) (v_joinEffectLabels dtb__1982)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_exprSpan expr)) dtb__1980)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb__1983) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1976; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__1983) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__1984) -> (Base_dDiagnostic.C_Check_ErrC (dtb__1984))
  | _ -> failwith "DT: impossible branch"
))))
# 3555 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLamFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dLoc.t_Span) -> (match mc4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1985, dtb__1986) -> (match dtb__1985 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1987; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1988 } -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let forced = ((Elab_dTypes.v_forceVal mc3) mc6) in (let nd_uscrut16 = forced in (match nd_uscrut16 with
  | Core_dTerm.C_Value_VFloat (dtb__1989) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VIf (dtb__1990, dtb__1991, dtb__1992) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VBool (dtb__1993) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VStr (dtb__1994) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VNat (dtb__1995) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VInt (dtb__1996) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VProj (dtb__1997, dtb__1998, dtb__1999, dtb__2000, dtb__2001) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VCase (dtb__2002, dtb__2003) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VCon (dtb__2004, dtb__2005) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VApp (dtb__2006, dtb__2007) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VMeta (dtb__2008, dtb__2009) -> (match dtb__2009 with
  | Vuna_dCore.C_List_Nil -> (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (match (((Elab_dMetaSpans.v_newMetaAt mc7) mc2) mc3) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2010; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2011 } -> (let domVal = ((Elab_dTypes.v_evalCtx mc2) dtb__2010) in (match (((Elab_dMetaSpans.v_newMetaAt mc7) mc2) dtb__2011) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2012; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2013 } -> (let piVal = (Core_dTerm.C_Value_VPi ("_", false, Core_dTerm.C_Rig_RigOmega, domVal, { Core_dTerm.f_Closure_closureEnv = Vuna_dCore.C_List_Nil; Core_dTerm.f_Closure_closureBody = dtb__2012 })) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl dtb__2013)) (Elab_dTypes.v_ecSolsP dtb__2013)) lvl) dtb__2008) Vuna_dCore.C_List_Nil) piVal) with
  | Base_dDiagnostic.C_Check_OkC (dtb__2014) -> ((((((((v_checkLamFuel (mc0 - 1)) mc1) mc2) ((Elab_dTypes.v_ecPutSols dtb__2013) (Core_dTerm.v_solsList dtb__2014))) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1987; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1988 }, dtb__1986))) mc5) piVal) mc7)
  | Base_dDiagnostic.C_Check_ErrC (dtb__2015) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
)
  | Core_dTerm.C_Value_VNeutral (dtb__2016) -> (let nd_uscrut18 = ((Elab_dMeta.v_linFunArgs mc3) forced) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2017) -> (match dtb__2017 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2018; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2019 } -> (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1987) dtb__2018) mc2) in (let ecA = ((((v_recordBinderAt dtb__1987) dtb__1988) ctx2) mc3) in ((Base_dCheck.v_bind (((((Elab_dMeta.v_rigForLinearDomain mc3) mc7) dtb__1987) ((Elab_dMeta.v_piBinderRig false) dtb__2018)) dtb__2018)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCheck.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) ecA) dtb__1986) mc5) dtb__2019) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2020; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2021 } -> (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__2021) mc2) lamRig) dtb__2018) then ((Elab_dMeta.v_wrapOpaqueUses (Vuna_dCore.C_List__x58__x58_ (0, Vuna_dCore.C_List_Nil))) dtb__2020) else dtb__2020) in (let slot = ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__2018)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) dtb__2019)))) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__1987, lamRig, slot, dtb__1988, inner2)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2021 }))))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VLam (dtb__2022, dtb__2023, dtb__2024) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VType (dtb__2025) -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_LambdaTooManyParams)
  | Core_dTerm.C_Value_VPi (dtb__2026, dtb__2027, dtb__2028, dtb__2029, dtb__2030) -> (if dtb__2027 then (if (if ((Elab_dDict.v_isDictDomain mc3) dtb__2029) then true else (((Elab_dMeta.v_isImplicitDomain mc2) mc3) dtb__2029)) then (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let v = ((Elab_dMeta.v_freshVarValue dtb__2026) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__2026) dtb__2029) mc2) in (let expected2 = ((Core_dEval.v_applyClosure dtb__2030) v) in ((Base_dCheck.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) mc3) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1987; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1988 }, dtb__1986))) mc5) expected2) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2031; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2032 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__2026, dtb__2028, ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__2029)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) expected2)))), Base_dLoc.v_spanEmpty, dtb__2031)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2032 }))
  | _ -> failwith "DT: impossible branch"
))))))) else ((Base_dErrorCatalog_dElab.v_tcErr0 mc7) Base_dErrorCatalog_dElab.C_TcError_ImplicitParamKind)) else (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let v = ((Elab_dMeta.v_freshVarValue dtb__2026) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1987) dtb__2029) mc2) in (let ecA = ((((v_recordBinderAt dtb__1987) dtb__1988) ctx2) mc3) in (let expected2 = ((Core_dEval.v_applyClosure dtb__2030) v) in ((Base_dCheck.v_bind (((((Elab_dMeta.v_rigForLinearDomain mc3) mc7) dtb__1987) dtb__2028) dtb__2029)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCheck.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) ecA) dtb__1986) mc5) expected2) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2033; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2034 } -> (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__2034) mc2) lamRig) dtb__2029) then ((Elab_dMeta.v_wrapOpaqueUses (Vuna_dCore.C_List__x58__x58_ (0, Vuna_dCore.C_List_Nil))) dtb__2033) else dtb__2033) in (let slot0 = ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__2029)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) expected2)))) in (let slot = (if ((Elab_dMeta.v_ctxHasLinear mc3) mc2) then (if (((Elab_dMeta.v_termHasOuterLinear mc3) ctx2) dtb__2033) then (Core_dTerm.v_markLamLinear slot0) else slot0) else slot0) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__1987, lamRig, slot, dtb__1988, inner2)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2034 })))))
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6))
  | _ -> failwith "DT: impossible branch"
))
# 3677 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut5 = expr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EFloat (dtb__2035, dtb__2036) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EInterp (dtb__2037, dtb__2038) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EDo (dtb__2039, dtb__2040) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__2041, dtb__2042, dtb__2043) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ERecord (dtb__2044, dtb__2045, dtb__2046) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EField (dtb__2047, dtb__2048, dtb__2049) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EIf (dtb__2050, dtb__2051, dtb__2052, dtb__2053) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ECase (dtb__2054, dtb__2055, dtb__2056) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ELet (dtb__2057, dtb__2058, dtb__2059, dtb__2060) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EPi (dtb__2061, dtb__2062, dtb__2063, dtb__2064, dtb__2065, dtb__2066) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EApp (dtb__2067, dtb__2068, dtb__2069) -> (match dtb__2067 with
  | Frontend_dAst.C_Expr_EVar (dtb__2070, dtb__2071) -> (if (if (dtb__2070 = "->") then true else (dtb__2070 = "Type")) then (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr) else (match ((Elab_dTypes.v_ctxLookup dtb__2070) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2072) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2070) then (match (((((((v_inferAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__2070) dtb__2068) (Frontend_dAst.v_nodeRefSpan dtb__2071)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__2073) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Base_dDiagnostic.C_Check_OkC (dtb__2074) -> (Base_dDiagnostic.C_Check_OkC (dtb__2074))
  | _ -> failwith "DT: impossible branch"
) else (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
)
  | Frontend_dAst.C_Expr_ELam (dtb__2075, dtb__2076, dtb__2077) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EStr (dtb__2078, dtb__2079) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EInt (dtb__2080, dtb__2081) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EVar (dtb__2082, dtb__2083) -> (match ((Elab_dTypes.v_ctxLookup dtb__2082) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2084) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_typeLookup globals) ec) dtb__2082) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2085) -> (match (Core_dTerm.v_typeLevelOf ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__2085))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2086) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_typeHeadTerm ec) dtb__2082); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2086; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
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
# 3723 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkTypeInferFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2087; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2088; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2089 } -> (let forced = ((Elab_dTypes.v_forceVal dtb__2089) dtb__2088) in (match (Core_dTerm.v_typeLevelOf forced) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2090) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2087; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2090; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2089 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dErrorCatalog_dElab.C_TcError_ExpectedType (((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__2088)))) ((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__2088))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
# 3743 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkOverCtorAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (short : string) (targets : string Vuna_dCore.t_List) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) (vsp : Frontend_dAst.t_NodeRef) -> (match (((((Elab_dMeta.v_resolveOverCtor ec) sp) (B_dData_dMaybe.C_Maybe_Just (expected))) short) targets) with
  | Base_dDiagnostic.C_Check_OkC (dtb__2091) -> ((((((((v_checkAppFuel fuel) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__2091, vsp))) args) expected) sp)
  | Base_dDiagnostic.C_Check_ErrC (dtb__2092) -> (match (v_lastArgOf args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC (dtb__2092))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2093) -> ((Base_dCheck.v_bind (((((v_inferEFuel fuel) globals) ctx) ec) dtb__2093)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2094; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2095; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2096 } -> (match (((((Elab_dMeta.v_resolveOverCtor dtb__2096) sp) (B_dData_dMaybe.C_Maybe_Just (dtb__2095))) short) targets) with
  | Base_dDiagnostic.C_Check_OkC (dtb__2097) -> ((((((((v_checkAppFuel fuel) globals) ctx) dtb__2096) (Frontend_dAst.C_Expr_EVar (dtb__2097, vsp))) args) expected) sp)
  | Base_dDiagnostic.C_Check_ErrC (dtb__2098) -> (Base_dDiagnostic.C_Check_ErrC (dtb__2092))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 3760 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__2099, dtb__2100) -> (if (Frontend_dReserved.v_isOverCtorName dtb__2099) then ((((((((((v_checkOverCtorAppFuel (fuel - 1)) globals) ctx) ec) expected) (Frontend_dReserved.v_overCtorShort dtb__2099)) (Frontend_dReserved.v_overCtorTargets dtb__2099)) args) sp) dtb__2100) else (if (Frontend_dReserved.v_isOverValueName dtb__2099) then ((Base_dCheck.v_bind (((((((((v_resolveOverValueAppTarget (fuel - 1)) globals) ctx) ec) (Frontend_dReserved.v_overValueShort dtb__2099)) (Frontend_dReserved.v_overValueTargets dtb__2099)) args) expected) sp)) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__2100))) args) expected) sp))) else (match ((Elab_dTypes.v_ctxLookup dtb__2099) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2101) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((Elab_dMeta.v_isSortVal ec) expected) then (match ((Elab_dMeta.v_typeNameOfDualCtor ec) dtb__2099) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2102) -> ((((((((v_checkAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__2102) args) expected) (Frontend_dAst.v_nodeRefSpan dtb__2100))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2099) then ((((((((v_checkAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__2099) args) expected) (Frontend_dAst.v_nodeRefSpan dtb__2100)) else ((((((((((v_checkAppByValueFuel fuel) globals) ctx) ec) fn) dtb__2099) args) expected) sp) (Frontend_dAst.v_nodeRefSpan dtb__2100)))
  | _ -> failwith "DT: impossible branch"
) else ((((((((((v_checkAppByValueFuel fuel) globals) ctx) ec) fn) dtb__2099) args) expected) sp) (Frontend_dAst.v_nodeRefSpan dtb__2100)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
)))
# 3793 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppByValueFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (name : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) (vsp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut10 = (((Elab_dMeta.v_valueLookup globals) ec) name) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2103) -> (match dtb__2103 with
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__2104) -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__2105) -> ((((((((v_checkAppCtorFuel (fuel - 1)) globals) ctx) ec) name) args) expected) vsp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 3806 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppUnderTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind (((((((v_inferAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2106; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2107; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2108 } -> ((Base_dCheck.v_bind ((((Elab_dMeta.v_convEc dtb__2108) (Elab_dTypes.v_ctxDepth ctx)) expected) (Core_dTerm.C_Value_VType (dtb__2107)))) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2106; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3817 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppUnderTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match (((Elab_dMeta.v_typeHeadLookup globals) ec) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2109) -> ((Base_dCheck.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__2109)) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2110; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2111; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2112 } -> (match (Core_dTerm.v_typeLevelOf ((Elab_dTypes.v_forceVal dtb__2112) dtb__2111)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2113) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((v_typeAppTerm dtb__2112) name) dtb__2110); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2113; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2112 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_AppliedNotType (name))) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 3845 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkTypeAtKindFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VType (dtb__2114) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) expr))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2115; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2116; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2117 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2115; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2117 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut7 = expr in (match nd_uscrut7 with
  | Frontend_dAst.C_Expr_EFloat (dtb__2118, dtb__2119) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EInterp (dtb__2120, dtb__2121) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EDo (dtb__2122, dtb__2123) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__2124, dtb__2125, dtb__2126) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ERecord (dtb__2127, dtb__2128, dtb__2129) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EField (dtb__2130, dtb__2131, dtb__2132) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EIf (dtb__2133, dtb__2134, dtb__2135, dtb__2136) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ECase (dtb__2137, dtb__2138, dtb__2139) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ELet (dtb__2140, dtb__2141, dtb__2142, dtb__2143) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EPi (dtb__2144, dtb__2145, dtb__2146, dtb__2147, dtb__2148, dtb__2149) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EApp (dtb__2150, dtb__2151, dtb__2152) -> (match dtb__2150 with
  | Frontend_dAst.C_Expr_EVar (dtb__2153, dtb__2154) -> (match ((Elab_dTypes.v_ctxLookup dtb__2153) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2155) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2153) then (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__2153) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (dtb__2153))) dtb__2153)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2156) -> ((Base_dCheck.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__2156)) dtb__2151) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2157; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2158; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2159 } -> (match ((((Elab_dMeta.v_convEc dtb__2159) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2158) with
  | Base_dDiagnostic.C_Check_OkC (dtb__2160) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_typeAppTerm dtb__2160) dtb__2153) dtb__2157); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2160 }))
  | Base_dDiagnostic.C_Check_ErrC (dtb__2161) -> (((Base_dErrorCatalog_dElab.v_tcTypeMismatch sp) (Core_dEval.v_showValue expected)) (Core_dEval.v_showValue dtb__2158))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
)
  | Frontend_dAst.C_Expr_ELam (dtb__2162, dtb__2163, dtb__2164) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EStr (dtb__2165, dtb__2166) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EInt (dtb__2167, dtb__2168) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EVar (dtb__2169, dtb__2170) -> (match ((Elab_dTypes.v_ctxLookup dtb__2169) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2171) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2169) then (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__2169) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (dtb__2169))) dtb__2169)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2172) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((Elab_dMeta.v_convEc ec) (Elab_dTypes.v_ctxDepth ctx)) expected) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__2172)))) (fun (ec1 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_typeHeadTerm ec1) dtb__2169); B_dData_dTuple.f_Tuple2_t2_u1 = ec1 }))))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan sp)) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)))
# 3906 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkArgsAtKinds = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Frontend_dAst.t_Expr Vuna_dCore.t_List) (mc5 : Core_dTerm.t_Value Vuna_dCore.t_List) (mc6 : Base_dLoc.t_Span) -> (match mc4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2173, dtb__2174) -> (match mc5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2175, dtb__2176) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "inference") else ((Base_dCheck.v_bind (((((((v_checkTypeAtKindFuel (mc0 - 1)) mc1) mc2) mc3) dtb__2173) dtb__2175) mc6)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2177; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2178 } -> ((Base_dCheck.v_bind (((((((v_checkArgsAtKinds (mc0 - 1)) mc1) mc2) dtb__2178) dtb__2174) dtb__2176) mc6)) (fun (r : (Core_dTerm.t_Term Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2179; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2180 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ (dtb__2177, dtb__2179)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2180 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc6) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp)
)
  | Vuna_dCore.C_List_Nil -> (match mc5 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 }))
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc6) Base_dErrorCatalog_dElab.C_TcError_InstanceHeadNotApp)
)
  | _ -> failwith "DT: impossible branch"
))
# 3928 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeEqAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if ((Elab_dDict.v_isEqMethod ec) name) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2181, dtb__2182) -> (match dtb__2182 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2183, dtb__2184) -> (match dtb__2184 with
  | Vuna_dCore.C_List_Nil -> ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2181)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2185; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2186; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2187 } -> ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__2187) dtb__2183)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2188; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2189; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2190 } -> (let nd_uscrut29 = (((((v_coerceNatOperands dtb__2190) dtb__2186) dtb__2189) dtb__2185) dtb__2188) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((((Elab_dMeta.v_convEc dtb__2190) (Elab_dTypes.v_ctxDepth ctx)) dtb__2186) dtb__2189)) (fun (ec3 : Elab_dTypes.t_Ec) -> ((((((((Elab_dDict.v_specializeEqTy globals) ctx) name) dtb__2185) dtb__2188) sp) dtb__2186) ec3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2191) -> (match dtb__2191 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2192; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2193; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2194 } -> ((((((((Elab_dDict.v_specializeEqTy globals) ctx) name) dtb__2193) dtb__2194) sp) (B_dData_dTuple_dOps.v_firstOf dtb__2192)) dtb__2190)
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
# 3952 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeCmpAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if ((Elab_dDict.v_isCmpMethod ec) name) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2195, dtb__2196) -> (match dtb__2196 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2197, dtb__2198) -> (match dtb__2198 with
  | Vuna_dCore.C_List_Nil -> ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2195)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2199; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2200; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2201 } -> ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__2201) dtb__2197)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2202; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2203; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2204 } -> (let nd_uscrut29 = (((((v_coerceNatOperands dtb__2204) dtb__2200) dtb__2203) dtb__2199) dtb__2202) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((((Elab_dMeta.v_convEc dtb__2204) (Elab_dTypes.v_ctxDepth ctx)) dtb__2200) dtb__2203)) (fun (ec3 : Elab_dTypes.t_Ec) -> ((((((((Elab_dDict.v_specializeCmpTy globals) ctx) name) dtb__2199) dtb__2202) sp) dtb__2200) ec3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2205) -> (match dtb__2205 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2206; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2207; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2208 } -> ((((((((Elab_dDict.v_specializeCmpTy globals) ctx) name) dtb__2207) dtb__2208) sp) (B_dData_dTuple_dOps.v_firstOf dtb__2206)) dtb__2204)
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
# 3978 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeOpAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if (name = Base_dIntrinsics.v_interpMethodName) then (((((((v_specializeInterpPrimApp (fuel - 1)) globals) ctx) ec) name) args) sp) else ((Base_dCheck.v_bind (((((((v_specializeEqAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2209) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2209))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((((((v_specializeCmpAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r2 : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2210) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2210))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((((((v_specializeBoolAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r3 : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2211) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2211))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_specializeArithAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))
# 4015 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeInterpPrimApp = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (_uname : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (_usp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2212, dtb__2213) -> (match dtb__2213 with
  | Vuna_dCore.C_List_Nil -> ((Base_dCheck.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2212)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2214; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2215; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2216 } -> (let tyv = ((Elab_dTypes.v_forceVal dtb__2216) dtb__2215) in (if (v_isStringTyValue tyv) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2214; B_dData_dTuple.f_Tuple3_t3_u1 = tyv; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2216 })))) else (if (if ((v_isIntTy dtb__2216) tyv) then (Vuna_dCore.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2216) Base_dIntrinsics.v_intTypeName)) else false) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromIntTerm dtb__2214); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2216 })))) else (if (if ((v_isNatTy dtb__2216) tyv) then (Vuna_dCore.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2216) Base_dIntrinsics.v_natTypeName)) else false) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromIntTerm (v_natToIntTerm dtb__2214)); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2216 })))) else (if (if ((v_isFloatTy dtb__2216) tyv) then (Vuna_dCore.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2216) Base_dIntrinsics.v_floatTypeName)) else false) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromFloatTerm dtb__2214); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2216 })))) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))))
# 4055 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeBoolAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (if (if (name = "&&") then true else (name = "||")) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2217, dtb__2218) -> (match dtb__2218 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2219, dtb__2220) -> (match dtb__2220 with
  | Vuna_dCore.C_List_Nil -> ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__2217) Elab_dPrelude.v_boolTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2221; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2222 } -> ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__2222) dtb__2219) Elab_dPrelude.v_boolTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2223; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2224 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((Elab_dDict.v_boolShortCircuit name) dtb__2221) dtb__2223); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2224 }))))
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
# 4076 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppGeneralFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__2225, dtb__2226) -> ((Base_dCheck.v_bind ((((((((v_specializeArithCheckFuel (fuel - 1)) globals) ctx) ec) dtb__2225) args) expected) sp)) (fun (arith : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (let nd_uscrut11 = arith in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_skipArithSpecForExpected ec) dtb__2225) expected) then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected) else ((Base_dCheck.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__2225) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (let nd_uscrut14 = mspec in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2227) -> (match dtb__2227 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2228; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2229; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2230 } -> (match ((((v_coerceTerm dtb__2230) expected) dtb__2229) dtb__2228) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2231) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2231; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2230 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((((Elab_dMeta.v_convEc dtb__2230) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2229)) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2228; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2232) -> (match dtb__2232 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2233; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2234 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2233; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2234 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
)))
# 4343 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppCtorFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (match ((Elab_dMeta.v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_UnknownName (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2235) -> (let nd_uscrut10 = ((((v_ctorFamilyArgs ec) ctx) dtb__2235) expected) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__2235))) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2236; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2237; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2238 } -> (let ctorTerm = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2238) (Core_dTerm.C_Term_TGlobal (name))) dtb__2236)) in (match ((((v_coerceTerm dtb__2238) expected) dtb__2237) ctorTerm) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2239) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2239; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2238 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__2238) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2237) with
  | Base_dDiagnostic.C_Check_OkC (dtb__2240) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2240) (Core_dTerm.C_Term_TGlobal (name))) dtb__2236)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2240 }))
  | Base_dDiagnostic.C_Check_ErrC (dtb__2241) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_CtorError ((Frontend_dAst.v_ctorDisplayName name), (Base_dDiagnostic.v_diagText dtb__2241)))) (Frontend_dAst.v_ctorDisplayName name)) (Base_dDiagnostic.v_diagText dtb__2241))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2242) -> (match dtb__2242 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2243; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2244; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2245 } -> ((Base_dCheck.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) dtb__2245) dtb__2244) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2246; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2247; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2248 } -> (let allArgs = ((B_dData_dList.v_append dtb__2243) dtb__2246) in (match ((((v_coerceTerm dtb__2248) expected) dtb__2247) ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2248) (Core_dTerm.C_Term_TGlobal (name))) allArgs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2249) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2249; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2248 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__2248) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2247) with
  | Base_dDiagnostic.C_Check_OkC (dtb__2250) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2250) (Core_dTerm.C_Term_TGlobal (name))) allArgs)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2250 }))
  | Base_dDiagnostic.C_Check_ErrC (dtb__2251) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_CtorError ((Frontend_dAst.v_ctorDisplayName name), (Base_dDiagnostic.v_diagText dtb__2251)))) (Frontend_dAst.v_ctorDisplayName name)) (Base_dDiagnostic.v_diagText dtb__2251))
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
# 4708 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabDoChain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (plan : t_DoPlan) (steps : t_DoChainStep Vuna_dCore.t_List) (last : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut7 = steps in (match nd_uscrut7 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2252, dtb__2253) -> (match dtb__2252 with
  | C_DoChainStep_DoChainStep (dtb__2254, dtb__2255, dtb__2256, dtb__2257) -> (match (((Elab_dMetaSpans.v_newMetaAt dtb__2256) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2258; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2259 } -> (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2258) in (let mArgTy = ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) aVal) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__2254) aVal) ctx) in ((Base_dCheck.v_bind (((((Elab_dMeta.v_rigForLinearDomain dtb__2259) dtb__2256) "_") (plan).f_DoPlan_planRigE) mArgTy)) (fun (argRig : Core_dTerm.t_Rig) -> ((Base_dCheck.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__2259) dtb__2255) mArgTy)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2260; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2261 } -> ((Base_dCheck.v_bind (((((Elab_dMeta.v_rigForLinearDomain dtb__2261) dtb__2256) dtb__2254) (plan).f_DoPlan_planInnerRig) aVal)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCheck.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx2) dtb__2261) plan) dtb__2253) last)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2262; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2263 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((((((((((v_doBindAppTerm dtb__2261) dtb__2263) ctx) dtb__2256) dtb__2257) plan) dtb__2254) aVal) dtb__2260) argRig) lamRig) dtb__2262); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2263 }))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) last) ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) (plan).f_DoPlan_planAVal))
  | _ -> failwith "DT: impossible branch"
))))
# 4742 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkDoBlockFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (chain : t_DoChain) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut6 = ((((v_doBlockShapeOf globals) ctx) ec) (chain).f_DoChain_doChainCanonical) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2264) -> (match dtb__2264 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2265; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2266; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2267 } -> (let nd_uscrut15 = ((v_splitDoExpected ec) expected) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2268; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2269 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) dtb__2269) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2270; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2271 } -> (let mVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2268) in (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2270) in ((Base_dCheck.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) dtb__2271) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2265) dtb__2266) dtb__2267) mVal) aVal)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2272) -> ((Base_dCheck.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2272).f_DoPlan_planEc) dtb__2272) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2273; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2274 } -> ((Base_dCheck.v_bind ((((Elab_dMeta.v_convEc dtb__2274) (Elab_dTypes.v_ctxDepth ctx)) expected) ((Core_dEval.v_applyValue (dtb__2272).f_DoPlan_planMVal) (dtb__2272).f_DoPlan_planAVal))) (fun (ec4 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2273; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) ec4) }))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2275) -> (match dtb__2275 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2276; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2277 } -> ((Base_dCheck.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) ec) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2265) dtb__2266) dtb__2267) dtb__2276) dtb__2277)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2278) -> ((Base_dCheck.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2278).f_DoPlan_planEc) dtb__2278) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2279; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2280 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2279; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__2280) }))))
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
# 4785 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferDoBlockFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (chain : t_DoChain) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "inference") else (let nd_uscrut5 = ((((v_doBlockShapeOf globals) ctx) ec) (chain).f_DoChain_doChainCanonical) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2281) -> (match dtb__2281 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2282; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2283; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2284 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2285; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2286 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) dtb__2286) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2287; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2288 } -> (let mVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2285) in (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2287) in (let resultTy = ((Core_dEval.v_applyValue mVal) aVal) in ((Base_dCheck.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) dtb__2288) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2282) dtb__2283) dtb__2284) mVal) aVal)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2289) -> ((Base_dCheck.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2289).f_DoPlan_planEc) dtb__2289) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2290; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2291 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2290; B_dData_dTuple.f_Tuple3_t3_u1 = resultTy; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2291 }))))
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

# 3841 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_checkTypeAtKind = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : Core_dTerm.t_Value) (a6 : Base_dLoc.t_Span) -> (((((((v_checkTypeAtKindFuel 256) a1) a2) a3) a4) a5) a6))

# 1299 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planData = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2292; f_FieldAccessPlan_planCtor = dtb__2293; f_FieldAccessPlan_planIdxs = dtb__2294; f_FieldAccessPlan_planRecord = dtb__2295; f_FieldAccessPlan_planField = dtb__2296; f_FieldAccessPlan_planFieldCount = dtb__2297; f_FieldAccessPlan_planType = dtb__2298 } -> dtb__2292
  | _ -> failwith "DT: impossible branch"
))

# 1300 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planCtor = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2299; f_FieldAccessPlan_planCtor = dtb__2300; f_FieldAccessPlan_planIdxs = dtb__2301; f_FieldAccessPlan_planRecord = dtb__2302; f_FieldAccessPlan_planField = dtb__2303; f_FieldAccessPlan_planFieldCount = dtb__2304; f_FieldAccessPlan_planType = dtb__2305 } -> dtb__2300
  | _ -> failwith "DT: impossible branch"
))

# 1301 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planIdxs = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2306; f_FieldAccessPlan_planCtor = dtb__2307; f_FieldAccessPlan_planIdxs = dtb__2308; f_FieldAccessPlan_planRecord = dtb__2309; f_FieldAccessPlan_planField = dtb__2310; f_FieldAccessPlan_planFieldCount = dtb__2311; f_FieldAccessPlan_planType = dtb__2312 } -> dtb__2308
  | _ -> failwith "DT: impossible branch"
))

# 1302 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRecord = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2313; f_FieldAccessPlan_planCtor = dtb__2314; f_FieldAccessPlan_planIdxs = dtb__2315; f_FieldAccessPlan_planRecord = dtb__2316; f_FieldAccessPlan_planField = dtb__2317; f_FieldAccessPlan_planFieldCount = dtb__2318; f_FieldAccessPlan_planType = dtb__2319 } -> dtb__2316
  | _ -> failwith "DT: impossible branch"
))

# 1303 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planField = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2320; f_FieldAccessPlan_planCtor = dtb__2321; f_FieldAccessPlan_planIdxs = dtb__2322; f_FieldAccessPlan_planRecord = dtb__2323; f_FieldAccessPlan_planField = dtb__2324; f_FieldAccessPlan_planFieldCount = dtb__2325; f_FieldAccessPlan_planType = dtb__2326 } -> dtb__2324
  | _ -> failwith "DT: impossible branch"
))

# 1304 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planFieldCount = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2327; f_FieldAccessPlan_planCtor = dtb__2328; f_FieldAccessPlan_planIdxs = dtb__2329; f_FieldAccessPlan_planRecord = dtb__2330; f_FieldAccessPlan_planField = dtb__2331; f_FieldAccessPlan_planFieldCount = dtb__2332; f_FieldAccessPlan_planType = dtb__2333 } -> dtb__2332
  | _ -> failwith "DT: impossible branch"
))

# 1305 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planType = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2334; f_FieldAccessPlan_planCtor = dtb__2335; f_FieldAccessPlan_planIdxs = dtb__2336; f_FieldAccessPlan_planRecord = dtb__2337; f_FieldAccessPlan_planField = dtb__2338; f_FieldAccessPlan_planFieldCount = dtb__2339; f_FieldAccessPlan_planType = dtb__2340 } -> dtb__2340
  | _ -> failwith "DT: impossible branch"
))

# 1309 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upData = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2341; f_UpdateAccessPlan_upCtor = dtb__2342; f_UpdateAccessPlan_upIdxs = dtb__2343; f_UpdateAccessPlan_upRecord = dtb__2344; f_UpdateAccessPlan_upFieldCount = dtb__2345; f_UpdateAccessPlan_upFieldIndices = dtb__2346; f_UpdateAccessPlan_upBodyArgs = dtb__2347 } -> dtb__2341
  | _ -> failwith "DT: impossible branch"
))

# 1310 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upCtor = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2348; f_UpdateAccessPlan_upCtor = dtb__2349; f_UpdateAccessPlan_upIdxs = dtb__2350; f_UpdateAccessPlan_upRecord = dtb__2351; f_UpdateAccessPlan_upFieldCount = dtb__2352; f_UpdateAccessPlan_upFieldIndices = dtb__2353; f_UpdateAccessPlan_upBodyArgs = dtb__2354 } -> dtb__2349
  | _ -> failwith "DT: impossible branch"
))

# 1311 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upIdxs = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2355; f_UpdateAccessPlan_upCtor = dtb__2356; f_UpdateAccessPlan_upIdxs = dtb__2357; f_UpdateAccessPlan_upRecord = dtb__2358; f_UpdateAccessPlan_upFieldCount = dtb__2359; f_UpdateAccessPlan_upFieldIndices = dtb__2360; f_UpdateAccessPlan_upBodyArgs = dtb__2361 } -> dtb__2357
  | _ -> failwith "DT: impossible branch"
))

# 1312 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upRecord = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2362; f_UpdateAccessPlan_upCtor = dtb__2363; f_UpdateAccessPlan_upIdxs = dtb__2364; f_UpdateAccessPlan_upRecord = dtb__2365; f_UpdateAccessPlan_upFieldCount = dtb__2366; f_UpdateAccessPlan_upFieldIndices = dtb__2367; f_UpdateAccessPlan_upBodyArgs = dtb__2368 } -> dtb__2365
  | _ -> failwith "DT: impossible branch"
))

# 1313 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upFieldCount = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2369; f_UpdateAccessPlan_upCtor = dtb__2370; f_UpdateAccessPlan_upIdxs = dtb__2371; f_UpdateAccessPlan_upRecord = dtb__2372; f_UpdateAccessPlan_upFieldCount = dtb__2373; f_UpdateAccessPlan_upFieldIndices = dtb__2374; f_UpdateAccessPlan_upBodyArgs = dtb__2375 } -> dtb__2373
  | _ -> failwith "DT: impossible branch"
))

# 1314 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upFieldIndices = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2376; f_UpdateAccessPlan_upCtor = dtb__2377; f_UpdateAccessPlan_upIdxs = dtb__2378; f_UpdateAccessPlan_upRecord = dtb__2379; f_UpdateAccessPlan_upFieldCount = dtb__2380; f_UpdateAccessPlan_upFieldIndices = dtb__2381; f_UpdateAccessPlan_upBodyArgs = dtb__2382 } -> dtb__2381
  | _ -> failwith "DT: impossible branch"
))

# 1315 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upBodyArgs = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2383; f_UpdateAccessPlan_upCtor = dtb__2384; f_UpdateAccessPlan_upIdxs = dtb__2385; f_UpdateAccessPlan_upRecord = dtb__2386; f_UpdateAccessPlan_upFieldCount = dtb__2387; f_UpdateAccessPlan_upFieldIndices = dtb__2388; f_UpdateAccessPlan_upBodyArgs = dtb__2389 } -> dtb__2389
  | _ -> failwith "DT: impossible branch"
))

# 4411 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainCanonical = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2390; f_DoChain_doChainSteps = dtb__2391; f_DoChain_doChainLast = dtb__2392; f_DoChain_doChainSpan = dtb__2393 } -> dtb__2390
  | _ -> failwith "DT: impossible branch"
))

# 4412 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainSteps = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2394; f_DoChain_doChainSteps = dtb__2395; f_DoChain_doChainLast = dtb__2396; f_DoChain_doChainSpan = dtb__2397 } -> dtb__2395
  | _ -> failwith "DT: impossible branch"
))

# 4413 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainLast = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2398; f_DoChain_doChainSteps = dtb__2399; f_DoChain_doChainLast = dtb__2400; f_DoChain_doChainSpan = dtb__2401 } -> dtb__2400
  | _ -> failwith "DT: impossible branch"
))

# 4414 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainSpan = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2402; f_DoChain_doChainSteps = dtb__2403; f_DoChain_doChainLast = dtb__2404; f_DoChain_doChainSpan = dtb__2405 } -> dtb__2405
  | _ -> failwith "DT: impossible branch"
))

# 4499 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bpImplicit = (fun (p : t_BindPi) -> (match p with
  | { f_BindPi_bpImplicit = dtb__2406; f_BindPi_bpRig = dtb__2407; f_BindPi_bpDom = dtb__2408 } -> dtb__2406
  | _ -> failwith "DT: impossible branch"
))

# 4500 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bpRig = (fun (p : t_BindPi) -> (match p with
  | { f_BindPi_bpImplicit = dtb__2409; f_BindPi_bpRig = dtb__2410; f_BindPi_bpDom = dtb__2411 } -> dtb__2410
  | _ -> failwith "DT: impossible branch"
))

# 4501 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bpDom = (fun (p : t_BindPi) -> (match p with
  | { f_BindPi_bpImplicit = dtb__2412; f_BindPi_bpRig = dtb__2413; f_BindPi_bpDom = dtb__2414 } -> dtb__2414
  | _ -> failwith "DT: impossible branch"
))

# 4635 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planBind = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2415; f_DoPlan_planHead = dtb__2416; f_DoPlan_planMTerm = dtb__2417; f_DoPlan_planMVal = dtb__2418; f_DoPlan_planAVal = dtb__2419; f_DoPlan_planDictTerm = dtb__2420; f_DoPlan_planRigE = dtb__2421; f_DoPlan_planRigL = dtb__2422; f_DoPlan_planInnerRig = dtb__2423; f_DoPlan_planElemFirst = dtb__2424; f_DoPlan_planEc = dtb__2425 } -> dtb__2415
  | _ -> failwith "DT: impossible branch"
))

# 4636 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planHead = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2426; f_DoPlan_planHead = dtb__2427; f_DoPlan_planMTerm = dtb__2428; f_DoPlan_planMVal = dtb__2429; f_DoPlan_planAVal = dtb__2430; f_DoPlan_planDictTerm = dtb__2431; f_DoPlan_planRigE = dtb__2432; f_DoPlan_planRigL = dtb__2433; f_DoPlan_planInnerRig = dtb__2434; f_DoPlan_planElemFirst = dtb__2435; f_DoPlan_planEc = dtb__2436 } -> dtb__2427
  | _ -> failwith "DT: impossible branch"
))

# 4637 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planMTerm = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2437; f_DoPlan_planHead = dtb__2438; f_DoPlan_planMTerm = dtb__2439; f_DoPlan_planMVal = dtb__2440; f_DoPlan_planAVal = dtb__2441; f_DoPlan_planDictTerm = dtb__2442; f_DoPlan_planRigE = dtb__2443; f_DoPlan_planRigL = dtb__2444; f_DoPlan_planInnerRig = dtb__2445; f_DoPlan_planElemFirst = dtb__2446; f_DoPlan_planEc = dtb__2447 } -> dtb__2439
  | _ -> failwith "DT: impossible branch"
))

# 4638 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planMVal = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2448; f_DoPlan_planHead = dtb__2449; f_DoPlan_planMTerm = dtb__2450; f_DoPlan_planMVal = dtb__2451; f_DoPlan_planAVal = dtb__2452; f_DoPlan_planDictTerm = dtb__2453; f_DoPlan_planRigE = dtb__2454; f_DoPlan_planRigL = dtb__2455; f_DoPlan_planInnerRig = dtb__2456; f_DoPlan_planElemFirst = dtb__2457; f_DoPlan_planEc = dtb__2458 } -> dtb__2451
  | _ -> failwith "DT: impossible branch"
))

# 4639 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planAVal = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2459; f_DoPlan_planHead = dtb__2460; f_DoPlan_planMTerm = dtb__2461; f_DoPlan_planMVal = dtb__2462; f_DoPlan_planAVal = dtb__2463; f_DoPlan_planDictTerm = dtb__2464; f_DoPlan_planRigE = dtb__2465; f_DoPlan_planRigL = dtb__2466; f_DoPlan_planInnerRig = dtb__2467; f_DoPlan_planElemFirst = dtb__2468; f_DoPlan_planEc = dtb__2469 } -> dtb__2463
  | _ -> failwith "DT: impossible branch"
))

# 4640 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planDictTerm = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2470; f_DoPlan_planHead = dtb__2471; f_DoPlan_planMTerm = dtb__2472; f_DoPlan_planMVal = dtb__2473; f_DoPlan_planAVal = dtb__2474; f_DoPlan_planDictTerm = dtb__2475; f_DoPlan_planRigE = dtb__2476; f_DoPlan_planRigL = dtb__2477; f_DoPlan_planInnerRig = dtb__2478; f_DoPlan_planElemFirst = dtb__2479; f_DoPlan_planEc = dtb__2480 } -> dtb__2475
  | _ -> failwith "DT: impossible branch"
))

# 4641 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRigE = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2481; f_DoPlan_planHead = dtb__2482; f_DoPlan_planMTerm = dtb__2483; f_DoPlan_planMVal = dtb__2484; f_DoPlan_planAVal = dtb__2485; f_DoPlan_planDictTerm = dtb__2486; f_DoPlan_planRigE = dtb__2487; f_DoPlan_planRigL = dtb__2488; f_DoPlan_planInnerRig = dtb__2489; f_DoPlan_planElemFirst = dtb__2490; f_DoPlan_planEc = dtb__2491 } -> dtb__2487
  | _ -> failwith "DT: impossible branch"
))

# 4642 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRigL = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2492; f_DoPlan_planHead = dtb__2493; f_DoPlan_planMTerm = dtb__2494; f_DoPlan_planMVal = dtb__2495; f_DoPlan_planAVal = dtb__2496; f_DoPlan_planDictTerm = dtb__2497; f_DoPlan_planRigE = dtb__2498; f_DoPlan_planRigL = dtb__2499; f_DoPlan_planInnerRig = dtb__2500; f_DoPlan_planElemFirst = dtb__2501; f_DoPlan_planEc = dtb__2502 } -> dtb__2499
  | _ -> failwith "DT: impossible branch"
))

# 4643 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planInnerRig = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2503; f_DoPlan_planHead = dtb__2504; f_DoPlan_planMTerm = dtb__2505; f_DoPlan_planMVal = dtb__2506; f_DoPlan_planAVal = dtb__2507; f_DoPlan_planDictTerm = dtb__2508; f_DoPlan_planRigE = dtb__2509; f_DoPlan_planRigL = dtb__2510; f_DoPlan_planInnerRig = dtb__2511; f_DoPlan_planElemFirst = dtb__2512; f_DoPlan_planEc = dtb__2513 } -> dtb__2511
  | _ -> failwith "DT: impossible branch"
))

# 4645 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planElemFirst = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2514; f_DoPlan_planHead = dtb__2515; f_DoPlan_planMTerm = dtb__2516; f_DoPlan_planMVal = dtb__2517; f_DoPlan_planAVal = dtb__2518; f_DoPlan_planDictTerm = dtb__2519; f_DoPlan_planRigE = dtb__2520; f_DoPlan_planRigL = dtb__2521; f_DoPlan_planInnerRig = dtb__2522; f_DoPlan_planElemFirst = dtb__2523; f_DoPlan_planEc = dtb__2524 } -> dtb__2523
  | _ -> failwith "DT: impossible branch"
))

# 4646 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planEc = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2525; f_DoPlan_planHead = dtb__2526; f_DoPlan_planMTerm = dtb__2527; f_DoPlan_planMVal = dtb__2528; f_DoPlan_planAVal = dtb__2529; f_DoPlan_planDictTerm = dtb__2530; f_DoPlan_planRigE = dtb__2531; f_DoPlan_planRigL = dtb__2532; f_DoPlan_planInnerRig = dtb__2533; f_DoPlan_planElemFirst = dtb__2534; f_DoPlan_planEc = dtb__2535 } -> dtb__2535
  | _ -> failwith "DT: impossible branch"
))
