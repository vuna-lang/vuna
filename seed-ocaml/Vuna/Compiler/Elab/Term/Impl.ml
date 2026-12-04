open Vuna_runtime
type t_PerfFamily = C_PerfFamily_PerfFamily of (string) * (string) * (string)
and t_HandleCandidate = C_HandleCandidate_HandleAtDefault | C_HandleCandidate_HandleAtHole | C_HandleCandidate_HandleRowRem
and t_FieldAccessPlan = { f_FieldAccessPlan_planData : Elab_dTypes.t_DtData; f_FieldAccessPlan_planCtor : Elab_dTypes.t_DtCtor; f_FieldAccessPlan_planIdxs : Core_dTerm.t_Value B_dData_dList.t_List; f_FieldAccessPlan_planRecord : string; f_FieldAccessPlan_planField : int; f_FieldAccessPlan_planFieldCount : int; f_FieldAccessPlan_planType : Core_dTerm.t_Value }
and t_UpdateAccessPlan = { f_UpdateAccessPlan_upData : Elab_dTypes.t_DtData; f_UpdateAccessPlan_upCtor : Elab_dTypes.t_DtCtor; f_UpdateAccessPlan_upIdxs : Core_dTerm.t_Value B_dData_dList.t_List; f_UpdateAccessPlan_upRecord : string; f_UpdateAccessPlan_upFieldCount : int; f_UpdateAccessPlan_upFieldIndices : int B_dData_dList.t_List; f_UpdateAccessPlan_upBodyArgs : Frontend_dAst.t_Expr B_dData_dList.t_List }
and t_DoChainStep = C_DoChainStep_DoChainStep of (string) * (Frontend_dAst.t_Expr) * (Base_dSource.t_Span) * (Base_dSource.t_Span)
and t_DoChain = { f_DoChain_doChainCanonical : string; f_DoChain_doChainSteps : t_DoChainStep B_dData_dList.t_List; f_DoChain_doChainLast : Frontend_dAst.t_Expr; f_DoChain_doChainSpan : Base_dSource.t_Span }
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
let v_recordBinderAt = (fun (name : string) (sp : Base_dSource.t_Span) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) -> ((((Elab_dTypes.v_ctxRecordBinder name) sp) ctx) ec))

# 171 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_binderSpanFor = (fun (name : string) (sp : Base_dSource.t_Span) -> (let nsp = ((Base_dSource.v_spanAtName name) sp) in (if (Base_dSource.v_isSpanEmpty nsp) then sp else nsp)))

# 179 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordValueBinder = (fun (name : string) (sp : Base_dSource.t_Span) (dom : Core_dTerm.t_Value) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) -> ((((v_recordBinderAt name) sp) (((Elab_dTypes.v_ctxBindValue name) dom) ctx)) ec))

# 242 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorTeleDomains = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Core_dTerm.t_Term) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TPi (dtb__5, dtb__6, dtb__7, dtb__8, dtb__9) -> (let domVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc0)) dtb__8) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__5) domVal) mc0) in (let acc2 = (if dtb__6 then mc2 else ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (domVal, B_dData_dList.C_List_Nil)))) in (((v_ctorTeleDomains ctx2) dtb__9) acc2))))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
))

# 225 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorFieldDomsFor = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ctor : Elab_dTypes.t_DtCtor) (expected : Core_dTerm.t_Value) -> (let depth = (Elab_dTypes.v_ctxDepth ctx) in (let tele = (((v_ctorTeleDomains ctx) (Elab_dTypes.v_dtCtorType ctor)) B_dData_dList.C_List_Nil) in (let ctxTele = (B_dData_dTuple_dOps.v_secondOf tele) in (let doms = (B_dData_dTuple_dOps.v_firstOf tele) in (let refs = (let nd_uscrut8 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__10) -> (match dtb__10 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__11, dtb__12) -> (match (((((Elab_dCase.v_unifyIdxListDefault ec) B_dData_dList.C_List_Nil) depth) ((Elab_dCase.v_ctorResultValsIn ctxTele) ctor)) dtb__12) with
  | Base_dDiag.C_Check_OkC (dtb__13) -> dtb__13
  | Base_dDiag.C_Check_ErrC (dtb__14) -> B_dData_dList.C_List_Nil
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
let v_perfFamilyOfCanonical = (fun (canon : string) -> (match (v_perfShortOf (Base_dSource.v_lastSeg canon)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> (B_dData_dMaybe.C_Maybe_Just ((C_PerfFamily_PerfFamily (canon, (Base_dSource.v_prefixOfName canon), dtb__165))))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__202, dtb__203) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (dtb__200, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsInstArg), dtb__197)), (B_dData_dList.C_List__x58__x58_ (dtb__202, B_dData_dList.C_List_Nil)), dtb__197)), dtb__203)), dtb__197))))
  | _ -> (Base_dDiag.v_icInternal "malformed @ marker")
)
  | _ -> (Base_dDiag.v_icInternal "malformed @ marker")
)
  | _ -> (Base_dDiag.v_icInternal "malformed @ marker")
)
  | _ -> (Base_dDiag.v_icInternal "malformed @ marker")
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
let v_handleFamilyOfCtor = (fun (ec : Elab_dTypes.t_Ec) (cname : string) (sp : Base_dSource.t_Span) -> (match ((Elab_dMeta.v_ctorFamilyNameOf ec) cname) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> (Base_dDiag.C_Check_OkC (dtb__216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (cname))) cname)
  | _ -> failwith "DT: impossible branch"
))

# 859 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleClauseFamily = (fun (ec : Elab_dTypes.t_Ec) (cname : string) (sp : Base_dSource.t_Span) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify cname) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> (match dtb__217 with
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__218, dtb__219) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) sp) B_dData_dMaybe.C_Maybe_Nothing) dtb__218) dtb__219)) (fun (canon : string) -> (((v_handleFamilyOfCtor ec) canon) sp)))
  | _ -> (((v_handleFamilyOfCtor ec) cname) sp)
)
  | _ -> (((v_handleFamilyOfCtor ec) cname) sp)
)))

# 876 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleClauseFamilyOfPat = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PCon (dtb__220, dtb__221, dtb__222) -> (((v_handleClauseFamily mc0) dtb__220) (Frontend_dAst.v_nodeRefSpan dtb__222))
  | _ -> (Base_dDiag.v_icInternal "handle mirror case pattern is not a constructor")
))

# 881 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_handleCheckFamilies = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__223, dtb__224) -> (match dtb__223 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__225; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__226 } -> (match ((v_handleClauseFamilyOfPat mc0) dtb__225) with
  | Base_dDiag.C_Check_ErrC (dtb__227) -> (Base_dDiag.C_Check_ErrC (dtb__227))
  | Base_dDiag.C_Check_OkC (dtb__228) -> (if (dtb__228 = mc1) then (((v_handleCheckFamilies mc0) mc1) dtb__224) else ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_patSpan dtb__225)) (Base_dDiagnostics_dTc.C_TcErr_HandleClauseFamilyMismatch (mc1, dtb__228))) mc1) dtb__228))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 893 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleClauseFamilies = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (match dtb__229 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__231; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__232 } -> (match ((v_handleClauseFamilyOfPat mc0) dtb__231) with
  | Base_dDiag.C_Check_ErrC (dtb__233) -> (Base_dDiag.C_Check_ErrC (dtb__233))
  | Base_dDiag.C_Check_OkC (dtb__234) -> (((v_handleCheckFamilies mc0) dtb__234) dtb__230)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "handle marker has no operation clause")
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
let v_handleSigArg = (fun (canon : string) (k : int) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effSigFnName, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleSigBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((((v_handleOpArg canon) k) sp), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleSigBinderName, sp)), B_dData_dList.C_List_Nil)), sp)), sp)), B_dData_dList.C_List_Nil)), sp)))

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
  | Frontend_dReserved.C_Reserved_RsHandleNoRet -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleRetBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleRetBinderName, dtb__246)), dtb__246))
  | _ -> (Frontend_dAst.C_Expr_EVar (dtb__245, dtb__246))
)
  | _ -> (Frontend_dAst.C_Expr_EVar (dtb__245, dtb__246))
))
  | _ -> mc0
))

# 949 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCall = (fun (headMode : bool) (nameArg : Frontend_dAst.t_Expr) (canon : string) (k : int) (comp : Frontend_dAst.t_Expr) (ret : Frontend_dAst.t_Expr) (opH : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> (let fnName = (if headMode then Base_dIntrinsics.v_effHandleWithAtName else Base_dIntrinsics.v_effHandleWithName) in (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (fnName, sp)), (B_dData_dList.C_List__x58__x58_ (nameArg, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (canon, sp)), (B_dData_dList.C_List__x58__x58_ ((((v_handleSigArg canon) k) sp), (B_dData_dList.C_List__x58__x58_ (comp, (B_dData_dList.C_List__x58__x58_ ((v_handleRetArg ret), (B_dData_dList.C_List__x58__x58_ (opH, B_dData_dList.C_List_Nil)))))))))))), sp))))

# 977 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_opFamilyArityOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (canon : string) (sp : Base_dSource.t_Span) -> (match (((v_handleOpKind globals) ec) canon) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_HandleFamilyUnsupported (canon))) canon)
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> (match (v_handleOpArity dtb__248) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_HandleFamilyUnsupported (canon))) canon)
  | B_dData_dMaybe.C_Maybe_Just (dtb__249) -> (Base_dDiag.C_Check_OkC (dtb__249))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 832 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_performCallExpr = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (opTy : Core_dTerm.t_Value) (op : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (let nd_uscrut5 = ((v_perfFamilyOfValue ec) opTy) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__250) -> (match dtb__250 with
  | C_PerfFamily_PerfFamily (dtb__251, dtb__252, dtb__253) -> ((Base_dCommon.v_bind ((((v_opFamilyArityOf globals) ec) dtb__251) sp)) (fun (k : int) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effPerformCoreName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("_", (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (dtb__251, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ ((((v_handleSigArg dtb__251) k) (Frontend_dAst.v_detachedNodeRef sp)), (B_dData_dList.C_List__x58__x58_ (op, B_dData_dList.C_List_Nil)))))))), (Frontend_dAst.v_detachedNodeRef sp)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_EffResFamilyMissing (((Core_dEval.v_showValueAt 6) opTy)))) ((Core_dEval.v_showValueAt 6) opTy))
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
  | Base_dDiag.C_Check_OkC (dtb__258) -> (Base_dDiag.C_Check_OkC (dtb__258))
  | Base_dDiag.C_Check_ErrC (dtb__259) -> (match ((v_firstSuccessElseFirstError mc0) dtb__257) with
  | Base_dDiag.C_Check_OkC (dtb__260) -> (Base_dDiag.C_Check_OkC (dtb__260))
  | Base_dDiag.C_Check_ErrC (dtb__261) -> (Base_dDiag.C_Check_ErrC (dtb__259))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "handle candidate table is empty")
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
let rec v_recordPatBindings = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat) -> (let dtnat__268 = mc0 in (if (dtnat__268 = 0) then (Base_dDiag.C_Check_OkC (mc2)) else (let dtb__269 = (dtnat__268 - 1) in (match mc4 with
  | Frontend_dAst.C_Pat_PVar (dtb__270, dtb__271) -> (Base_dDiag.C_Check_OkC ((((((v_recordValueBinder dtb__270) ((Base_dSource.v_spanAtName dtb__270) (Frontend_dAst.v_nodeRefSpan dtb__271))) mc3) mc1) mc2)))
  | Frontend_dAst.C_Pat_PWild (dtb__272) -> (Base_dDiag.C_Check_OkC (mc2))
  | Frontend_dAst.C_Pat_PAs (dtb__273, dtb__274, dtb__275) -> (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__273) mc3) mc1) in (let ec1 = ((((v_recordBinderAt dtb__273) (Frontend_dAst.v_nodeRefSpan dtb__275)) ctx2) mc2) in (((((v_recordPatBindings dtb__269) ctx2) ec1) mc3) dtb__274)))
  | Frontend_dAst.C_Pat_PCon (dtb__276, dtb__277, dtb__278) -> (match ((Elab_dMeta.v_dtCtorLookupEc mc2) dtb__276) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> ((((((v_recordCtorArgs dtb__269) mc1) mc2) dtb__279) mc3) dtb__277)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Pat_PRecord (dtb__280, dtb__281, dtb__282) -> (let nd_uscrut9 = ((v_recordTypeOf mc2) mc3) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (mc2))
  | B_dData_dMaybe.C_Maybe_Just (dtb__283) -> (match dtb__283 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__284; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__285; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__286 } -> ((((((v_recordRecordFields dtb__269) mc1) mc2) dtb__284) dtb__286) dtb__281)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Pat_PInt (dtb__287, dtb__288) -> (Base_dDiag.C_Check_OkC (mc2))
  | Frontend_dAst.C_Pat_PStr (dtb__289, dtb__290) -> (Base_dDiag.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)))))
# 209 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_recordCtorArgs = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ctor : Elab_dTypes.t_DtCtor) (expected : Core_dTerm.t_Value) (args : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (((((v_recordArgsWithDoms fuel) ctx) ec) ((((v_ctorFieldDomsFor ec) ctx) ctor) expected)) args))
# 214 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_recordArgsWithDoms = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Core_dTerm.t_Value B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__291 = mc0 in (if (dtnat__291 = 0) then (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc2))
  | _ -> (Base_dDiag.C_Check_OkC (mc2))
) else (let dtb__292 = (dtnat__291 - 1) in (match mc3 with
  | B_dData_dList.C_List_Nil -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc2))
  | _ -> (Base_dDiag.C_Check_OkC (mc2))
)
  | B_dData_dList.C_List__x58__x58_ (dtb__293, dtb__294) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__295, dtb__296) -> ((Base_dCommon.v_bind (((((v_recordPatBindings dtb__292) mc1) mc2) dtb__293) dtb__295)) (fun (ec1 : Elab_dTypes.t_Ec) -> (((((v_recordArgsWithDoms dtb__292) mc1) ec1) dtb__294) dtb__296)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 253 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_recordRecordFields = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Elab_dTypes.t_DtData) (mc4 : Core_dTerm.t_Value B_dData_dList.t_List) (mc5 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let dtnat__297 = mc0 in (if (dtnat__297 = 0) then (match mc5 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc2))
  | _ -> (Base_dDiag.C_Check_OkC (mc2))
) else (let dtb__298 = (dtnat__297 - 1) in (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__299, dtb__300) -> (match dtb__299 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__301; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__302 } -> (match ((v_findFieldMeta dtb__301) (Elab_dTypes.v_dtDataFields mc3)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_recordRecordFields dtb__298) mc1) mc2) mc3) mc4) dtb__300)
  | B_dData_dMaybe.C_Maybe_Just (dtb__303) -> (let dom = ((Core_dEval.v_eval (B_dData_dList.v_reverse mc4)) (dtb__303).Elab_dTypes.f_DtFieldMeta_dtFieldType) in ((Base_dCommon.v_bind (((((v_recordPatBindings dtb__298) mc1) mc2) dom) dtb__302)) (fun (ec1 : Elab_dTypes.t_Ec) -> ((((((v_recordRecordFields dtb__298) mc1) ec1) mc3) mc4) dtb__300))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)))))

# 275 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordAltBindings = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Core_dTerm.t_Value) (mc3 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) -> (let dtnat__304 = mc0 in (if (dtnat__304 = 0) then (match mc3 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc4))
  | _ -> (Base_dDiag.C_Check_OkC (mc4))
) else (let dtb__305 = (dtnat__304 - 1) in (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> (match dtb__306 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__308; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__309 } -> (if (B_dData_dBool.v_not (mc4).Elab_dTypes.f_Ec_ecCollectLocals) then (Base_dDiag.C_Check_OkC (mc4)) else ((Base_dCommon.v_bind (((((v_recordPatBindings dtb__305) mc1) mc4) mc2) dtb__308)) (fun (ec1 : Elab_dTypes.t_Ec) -> (((((v_recordAltBindings dtb__305) mc1) mc2) dtb__307) ec1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc4))
  | _ -> failwith "DT: impossible branch"
)))))

# 288 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordClauseArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__310 = mc0 in (if (dtnat__310 = 0) then (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc2))
  | _ -> (Base_dDiag.C_Check_OkC (mc2))
) else (let dtb__311 = (dtnat__310 - 1) in (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__312, dtb__313) -> (match ((Elab_dTypes.v_forceVal mc2) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__314, dtb__315, dtb__316, dtb__317, dtb__318) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__314, (Elab_dTypes.v_ctxDepth mc1), B_dData_dList.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__314) dtb__317) mc1) in (let ty2 = ((Core_dEval.v_applyClosure dtb__318) v) in (if dtb__315 then (((((v_recordClauseArgs dtb__311) ctx2) mc2) ty2) (B_dData_dList.C_List__x58__x58_ (dtb__312, dtb__313))) else ((Base_dCommon.v_bind (((((v_recordPatBindings dtb__311) mc1) mc2) dtb__317) dtb__312)) (fun (ec1 : Elab_dTypes.t_Ec) -> (((((v_recordClauseArgs dtb__311) ctx2) ec1) ty2) dtb__313)))))))
  | _ -> (Base_dDiag.C_Check_OkC (mc2))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
)))))

# 311 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordClausesGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Core_dTerm.t_Value) (mc3 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) -> (let dtnat__319 = mc0 in (if (dtnat__319 = 0) then (match mc3 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc4))
  | _ -> (Base_dDiag.C_Check_OkC (mc4))
) else (let dtb__320 = (dtnat__319 - 1) in (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__321, dtb__322) -> (match dtb__321 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__323; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__324 } -> ((Base_dCommon.v_bind (((((v_recordClauseArgs dtb__320) mc1) mc4) mc2) dtb__323)) (fun (ec1 : Elab_dTypes.t_Ec) -> (((((v_recordClausesGo dtb__320) mc1) mc2) dtb__322) ec1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc4))
  | _ -> failwith "DT: impossible branch"
)))))

# 306 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordClauses = (fun (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Value) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (if (B_dData_dBool.v_not (ec).Elab_dTypes.f_Ec_ecCollectLocals) then (Base_dDiag.C_Check_OkC (ec)) else (((((v_recordClausesGo (bi_natFromInt 1024)) ctx) ty) clauses) ec)))

# 1230 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_recordFieldPatsFrom = (fun (i : int) (remaining : int) (sp : Base_dSource.t_Span) -> (if (remaining <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ((Frontend_dReserved.v_recordProjBinderName i), (Frontend_dAst.v_detachedNodeRef sp))), (((v_recordFieldPatsFrom (i + 1)) (remaining - 1)) sp)))))

# 1226 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldPats = (fun (n : int) (sp : Base_dSource.t_Span) -> (((v_recordFieldPatsFrom 0) n) sp))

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
let v_recordUpdateArg = (fun (i : int) (f : Elab_dTypes.t_DtFieldMeta) (provided : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (match ((v_recordUpdateValueFor (f).Elab_dTypes.f_DtFieldMeta_dtFieldName) provided) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__336) -> dtb__336
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_recordProjBinderName i), (Frontend_dAst.v_detachedNodeRef sp)))
  | _ -> failwith "DT: impossible branch"
))

# 1277 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_recordUpdateArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) (mc2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc1 with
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
let v_recordFieldPlan = (fun (ec : Elab_dTypes.t_Ec) (baseTy : Core_dTerm.t_Value) (fname : string) (sp : Base_dSource.t_Span) -> (let nd_uscrut4 = ((v_recordTypeOf ec) baseTy) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__347) -> (match dtb__347 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__348; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__349; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__350 } -> (let nd_uscrut13 = ((v_recordFieldLookup fname) dtb__348) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__351) -> (match dtb__351 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__352; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__353; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__354 } -> (Base_dDiag.C_Check_OkC ({ f_FieldAccessPlan_planData = dtb__348; f_FieldAccessPlan_planCtor = dtb__349; f_FieldAccessPlan_planIdxs = dtb__350; f_FieldAccessPlan_planRecord = (dtb__348).Elab_dTypes.f_DtData_dtDataName; f_FieldAccessPlan_planField = dtb__352; f_FieldAccessPlan_planFieldCount = dtb__353; f_FieldAccessPlan_planType = ((Core_dEval.v_eval (B_dData_dList.v_reverse dtb__350)) dtb__354) }))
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
let v_recordUpdatePlan = (fun (ec : Elab_dTypes.t_Ec) (baseTy : Core_dTerm.t_Value) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (let nd_uscrut4 = ((v_recordTypeOf ec) baseTy) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__355) -> (match dtb__355 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__356; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__357; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__358 } -> (match ((v_recordUpdateUnknown dtb__356) fields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__359) -> ((Elab_dTypes.v_errAt sp) ("record type has no field " ^ dtb__359))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let fs = (Elab_dTypes.v_dtDataFields dtb__356) in (let bodyArgs = ((((v_recordUpdateArgs 0) fs) fields) sp) in (Base_dDiag.C_Check_OkC ({ f_UpdateAccessPlan_upData = dtb__356; f_UpdateAccessPlan_upCtor = dtb__357; f_UpdateAccessPlan_upIdxs = dtb__358; f_UpdateAccessPlan_upRecord = (dtb__356).Elab_dTypes.f_DtData_dtDataName; f_UpdateAccessPlan_upFieldCount = (B_dData_dList.v_length fs); f_UpdateAccessPlan_upFieldIndices = ((v_recordUpdatedIndices dtb__356) fields); f_UpdateAccessPlan_upBodyArgs = bodyArgs }))))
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
  | Base_dDiag.C_Check_OkC (dtb__379) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TVar (dtb__362, mc1, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__371; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__379 }))
  | Base_dDiag.C_Check_ErrC (dtb__380) -> ((((((v_ctxHasFieldDictGo dtb__361) (mc1 + 1)) mc2) mc3) mc4) mc5)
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
let v_hasFieldAccessFuel = (fun (_ufuel : int) (_uglobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (baseTerm : Core_dTerm.t_Term) (baseTy : Core_dTerm.t_Value) (fname : string) (sp : Base_dSource.t_Span) -> (let nd_uscrut8 = ((Elab_dTypes.v_forceVal ec) baseTy) in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__381) -> (match dtb__381 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__382, dtb__383) -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["type "; dtb__382; " is not a record"]))
  | _ -> (let nd_uscrut10 = ((((v_ctxHasFieldDict ctx) ec) fname) baseTy) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__384) -> (match dtb__384 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__385; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__386; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__387 } -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let labelTerm = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldLabelName)), (Core_dTerm.C_Term_TStr (fname)), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)) in (let proj = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldGetFieldName)), labelTerm, Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) baseTy), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) dtb__386), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), dtb__385, Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty)), baseTerm, Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__386; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__387 })))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["cannot resolve field "; fname; "; add a HasField (Field \""; fname; "\") constraint or a record type annotation"]))
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut9 = ((((v_ctxHasFieldDict ctx) ec) fname) baseTy) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> (match dtb__388 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__389; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__390; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__391 } -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let labelTerm = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldLabelName)), (Core_dTerm.C_Term_TStr (fname)), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)) in (let proj = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldGetFieldName)), labelTerm, Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) baseTy), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) dtb__390), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), dtb__389, Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty)), baseTerm, Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__390; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__391 })))))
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
let rec v_expandListLitGo = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__409, dtb__410) -> ((Base_dCommon.v_bind ((((v_expandListLitGo mc0) mc1) dtb__410) mc3)) (fun (t : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, (Frontend_dAst.v_detachedNodeRef mc3))), (B_dData_dList.C_List__x58__x58_ (dtb__409, (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef mc3)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef mc3)))))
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
let v_rowLitNameExpr = (fun (e : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (match (v_rowLitNameArg e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__442) -> dtb__442
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EStr (Base_dIntrinsics.v_effDefaultInstance, (Frontend_dAst.v_detachedNodeRef sp)))
  | _ -> failwith "DT: impossible branch"
))

# 1758 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_wrapRowEntry = (fun (e : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effNamedName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ (((v_rowLitNameExpr e) sp), (B_dData_dList.C_List__x58__x58_ ((v_rowLitLabel e), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef sp))))

# 1754 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowConsEntry = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Base_dSource.t_Span) -> (match mc0 with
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
let v_rowConsArgs = (fun (e : Frontend_dAst.t_Expr) (t : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (B_dData_dList.C_List__x58__x58_ (((v_rowConsEntry e) sp), (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil)))))

# 1741 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandRowListLitGo = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__452, dtb__453) -> ((Base_dCommon.v_bind ((((v_expandRowListLitGo mc0) mc1) dtb__453) mc3)) (fun (t : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, (Frontend_dAst.v_detachedNodeRef mc3))), (((v_rowConsArgs dtb__452) t) mc3), (Frontend_dAst.v_detachedNodeRef mc3)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef mc3)))))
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
let v_expandListLit = (fun (ec : Elab_dTypes.t_Ec) (fam : string) (elems : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fam = Base_dIntrinsics.v_effRowFamilyName) then (match (((v_litFamilyCtor ec) fam) "Nil") with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__457) -> (match ((v_litFamilyCons ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__458) -> ((((v_expandRowListLitGo (Elab_dTypes.v_dtCtorName dtb__457)) (Elab_dTypes.v_dtCtorName dtb__458)) elems) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (match (((v_litFamilyCtor ec) fam) "Nil") with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__459) -> (match ((v_litFamilyCons ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (a))
  | _ -> failwith "DT: impossible branch"
))

# 2021 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitTerm = (fun (n : int) -> (Core_dTerm.C_Term_TNat (n)))

# 2026 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitResult = (fun (sp : Base_dSource.t_Span) (n : int) -> (if (n < 0) then ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NatLiteralOutOfRange) else (Base_dDiag.C_Check_OkC ((v_natLitTerm n)))))

# 2029 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natToIntTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("natToInt")), t, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)))

# 2032 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_intTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_intTypeName, B_dData_dList.C_List_Nil))))

# 2035 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_natTypeName, B_dData_dList.C_List_Nil))))

# 2039 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_floatTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_floatTypeName, B_dData_dList.C_List_Nil))))

# 2042 "Vuna/Compiler/Elab/Term/Impl.vuna"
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

# 2048 "Vuna/Compiler/Elab/Term/Impl.vuna"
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

# 2055 "Vuna/Compiler/Elab/Term/Impl.vuna"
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

# 2062 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_coerceTerm = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (if (if ((v_isIntTy ec) expected) then ((v_isNatTy ec) actual) else false) then (B_dData_dMaybe.C_Maybe_Just ((v_natToIntTerm term))) else B_dData_dMaybe.C_Maybe_Nothing))

# 2067 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_coerceNatOperands = (fun (ec : Elab_dTypes.t_Ec) (aTy : Core_dTerm.t_Value) (bTy : Core_dTerm.t_Value) (aTerm : Core_dTerm.t_Term) (bTerm : Core_dTerm.t_Term) -> (if (if ((v_isNatTy ec) aTy) then ((v_isNatTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = v_intTyValue; B_dData_dTuple.f_Tuple2_t2_u1 = v_intTyValue }; B_dData_dTuple.f_Tuple3_t3_u1 = (v_natToIntTerm aTerm); B_dData_dTuple.f_Tuple3_t3_u2 = (v_natToIntTerm bTerm) })) else (if (if ((v_isNatTy ec) aTy) then ((v_isIntTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = v_intTyValue; B_dData_dTuple.f_Tuple2_t2_u1 = bTy }; B_dData_dTuple.f_Tuple3_t3_u1 = (v_natToIntTerm aTerm); B_dData_dTuple.f_Tuple3_t3_u2 = bTerm })) else (if (if ((v_isIntTy ec) aTy) then ((v_isNatTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = aTy; B_dData_dTuple.f_Tuple2_t2_u1 = v_intTyValue }; B_dData_dTuple.f_Tuple3_t3_u1 = aTerm; B_dData_dTuple.f_Tuple3_t3_u2 = (v_natToIntTerm bTerm) })) else B_dData_dMaybe.C_Maybe_Nothing))))

# 2085 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithOpNameOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) -> (if (mc1 = "+") then (B_dData_dMaybe.C_Maybe_Just ("+")) else (if (mc1 = "-") then (B_dData_dMaybe.C_Maybe_Just ("-")) else (if (mc1 = "*") then (B_dData_dMaybe.C_Maybe_Just ("*")) else (if (mc1 = "/") then (B_dData_dMaybe.C_Maybe_Just ("/")) else (if (Base_dSource.v_containsDot mc1) then ((Elab_dDict.v_numMethodOpName mc0) mc1) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 2092 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithNatName = (fun (mc0 : string) -> (if (mc0 = "+") then "natAdd" else (if (mc0 = "-") then "natSub" else (if (mc0 = "*") then "natMul" else "natDiv"))))

# 2100 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stampAppSpan = (fun (mc0 : Base_dSource.t_Span) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TApp (dtb__476, dtb__477, dtb__478, dtb__479) -> (Core_dTerm.C_Term_TApp (dtb__476, dtb__477, dtb__478, mc0))
  | _ -> mc1
))

# 2104 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_intApp2 = (fun (sp : Base_dSource.t_Span) (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (name)), a, Core_dTerm.C_Rig_Rig1, sp)), b, Core_dTerm.C_Rig_Rig1, sp)))

# 2107 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natApp2 = (fun (sp : Base_dSource.t_Span) (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((v_arithNatName name))), a, Core_dTerm.C_Rig_Rig1, sp)), b, Core_dTerm.C_Rig_Rig1, sp)))

# 2116 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithFloatName = (fun (mc0 : string) -> (if (mc0 = "+") then "bi_add_float" else (if (mc0 = "-") then "bi_sub_float" else (if (mc0 = "*") then "bi_mul_float" else "bi_div_float"))))

# 2112 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_floatApp2 = (fun (sp : Base_dSource.t_Span) (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((v_arithFloatName name))), a, Core_dTerm.C_Rig_Rig1, sp)), b, Core_dTerm.C_Rig_Rig1, sp)))

# 2122 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isEIntExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__480, dtb__481) -> (B_dData_dMaybe.C_Maybe_Just (dtb__480))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2257 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_literalClassLower = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (className : string) (methodName : string) (lit : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let dictDom = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName className), (B_dData_dList.C_List__x58__x58_ (((Elab_dTypes.v_forceVal ec) expected), B_dData_dList.C_List_Nil)))))) in (let nd_uscrut9 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec) dictDom) sp) in (match nd_uscrut9 with
  | Base_dDiag.C_Check_OkC (dtb__482) -> (match dtb__482 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__483; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__484 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (methodName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ (lit, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef sp))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__484 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__485) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 2267 "Vuna/Compiler/Elab/Term/Impl.vuna"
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

# 2303 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueCandidateMatches = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (target : string) -> (let nd_uscrut5 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__530) -> (match dtb__530 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__531) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (dtb__531).Elab_dTypes.f_DtCtor_dtCtorType)) expected) with
  | Base_dDiag.C_Check_OkC (dtb__532) -> true
  | Base_dDiag.C_Check_ErrC (dtb__533) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__534) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__534)) expected) with
  | Base_dDiag.C_Check_OkC (dtb__535) -> true
  | Base_dDiag.C_Check_ErrC (dtb__536) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 2341 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripPiWithMetasFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec } else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__537, dtb__538, dtb__539, dtb__540, dtb__541) -> (let m = (Elab_dTypes.v_ecNext ec) in (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__542; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__543 } -> ((((v_stripPiWithMetasFuel (fuel - 1)) ctx) dtb__543) ((Core_dEval.v_applyClosure dtb__541) (Core_dTerm.C_Value_VMeta (m, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec }
)))

# 2338 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stripPiWithMetas = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_stripPiWithMetasFuel 64) ctx) ec) v))

# 2329 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueAppResultMatches = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (v : Core_dTerm.t_Value) -> (match (((v_stripPiWithMetas ctx) ec) v) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__544; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__545 } -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl dtb__545)) (Elab_dTypes.v_ecSolsP dtb__545)) (Elab_dTypes.v_ctxDepth ctx)) dtb__544) expected) with
  | Base_dDiag.C_Check_OkC (dtb__546) -> true
  | Base_dDiag.C_Check_ErrC (dtb__547) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2320 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueAppCandidateMatches = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (target : string) -> (let nd_uscrut5 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__548) -> (match dtb__548 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__549) -> ((((v_overValueAppResultMatches ctx) ec) expected) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (dtb__549).Elab_dTypes.f_DtCtor_dtCtorType))
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__550) -> ((((v_overValueAppResultMatches ctx) ec) expected) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__550))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 2358 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripImplicitPisFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__551, dtb__552, dtb__553, dtb__554, dtb__555) -> (if dtb__552 then (let m = (Elab_dTypes.v_ecNext ec) in (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__556; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__557 } -> ((((v_stripImplicitPisFuel (fuel - 1)) ctx) dtb__557) ((Core_dEval.v_applyClosure dtb__555) (Core_dTerm.C_Value_VMeta (m, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__554; B_dData_dTuple.f_Tuple2_t2_u1 = ec })))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 2355 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stripImplicitPis = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_stripImplicitPisFuel 64) ctx) ec) v))

# 2397 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_selectByBools = (fun (mc0 : string B_dData_dList.t_List) (mc1 : bool B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__558, dtb__559) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> ((v_selectByBools dtb__559) B_dData_dList.C_List_Nil)
  | B_dData_dList.C_List__x58__x58_ (dtb__560, dtb__561) -> (if dtb__560 then (B_dData_dList.C_List__x58__x58_ (dtb__558, ((v_selectByBools dtb__559) dtb__561))) else ((v_selectByBools dtb__559) dtb__561))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2422 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverValueTarget = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (short : string) (targets : string B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let nd_uscrut7 = ((B_dData_dList.v_filter ((((v_overValueCandidateMatches globals) ctx) ec) expected)) targets) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__562, dtb__563) -> (match dtb__563 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__562))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)))

# 2728 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_patHasOverCtor = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__564, dtb__565, dtb__566) -> (v_anyFieldHasOverCtor dtb__565)
  | Frontend_dAst.C_Pat_PAs (dtb__567, dtb__568, dtb__569) -> (v_patHasOverCtor dtb__568)
  | Frontend_dAst.C_Pat_PCon (dtb__570, dtb__571, dtb__572) -> (if (Frontend_dReserved.v_isInternalSyntaxName dtb__570) then true else (v_anyPatHasOverCtor dtb__571))
  | _ -> false
))
# 2736 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_anyPatHasOverCtor = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__573, dtb__574) -> (if (v_patHasOverCtor dtb__573) then true else (v_anyPatHasOverCtor dtb__574))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 2741 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_anyFieldHasOverCtor = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__575, dtb__576) -> (match dtb__575 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__577; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__578 } -> (if (v_patHasOverCtor dtb__578) then true else (v_anyFieldHasOverCtor dtb__576))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2746 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_clausesHaveOverCtor = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__579, dtb__580) -> (match dtb__579 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__581; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__582 } -> (if (v_anyPatHasOverCtor dtb__581) then true else (v_clausesHaveOverCtor dtb__580))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2805 "Vuna/Compiler/Elab/Term/Impl.vuna"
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

# 2810 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNatDomExpr = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__596) -> (match dtb__596 with
  | Frontend_dAst.C_Expr_EVar (dtb__597, dtb__598) -> (if (if (dtb__597 = "Nat") then true else (dtb__597 = "Nat.Nat")) then true else (dtb__597 = "Base.Data.Nat.Nat"))
  | _ -> false
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2801 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_sigStartsNat = (fun (mc0 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__599) -> (v_isNatDomExpr (v_firstDomExpr (dtb__599).Frontend_dAst.f_BindingSig_sigType))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2835 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_pairsToBindings = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__600, dtb__601) -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (B_dData_dTuple_dOps.v_firstOf dtb__600); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal ((B_dData_dTuple_dOps.v_secondOf dtb__600))); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty) }, (v_pairsToBindings dtb__601)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2841 "Vuna/Compiler/Elab/Term/Impl.vuna"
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
  | C_PerfFamily_PerfFamily (dtb__619, dtb__620, dtb__621) -> ((Base_dCommon.v_bind ((((v_opFamilyArityOf globals) ec) dtb__619) (Frontend_dAst.v_nodeRefSpan sp))) (fun (k : int) -> (Base_dDiag.C_Check_OkC (((((((((v_handleCall headMode) nameArg) dtb__619) k) dtb__605) dtb__606) dtb__607) sp)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan sp)) (Base_dDiagnostics_dTc.C_TcErr_HandleFamilyUnsupported (fam))) fam)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (Base_dDiag.v_icInternal "malformed handle marker")
)
  | _ -> (Base_dDiag.v_icInternal "malformed handle marker")
)
  | _ -> (Base_dDiag.v_icInternal "malformed handle marker")
)
  | _ -> (Base_dDiag.v_icInternal "malformed handle marker")
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "handle marker expected")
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

# 2845 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_localClausesToPairs = (fun (mc0 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__622, dtb__623) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__622).Frontend_dAst.f_LocalClause_lcPats; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__622).Frontend_dAst.f_LocalClause_lcBody }, (v_localClausesToPairs dtb__623)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2750 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandLocalFunsF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.C_Check_OkC (e)) else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__624, dtb__625) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__624, dtb__625))))
  | Frontend_dAst.C_Expr_EInt (dtb__626, dtb__627) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__626, dtb__627))))
  | Frontend_dAst.C_Expr_EStr (dtb__628, dtb__629) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__628, dtb__629))))
  | Frontend_dAst.C_Expr_EFloat (dtb__630, dtb__631) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__630, dtb__631))))
  | Frontend_dAst.C_Expr_ELam (dtb__632, dtb__633, dtb__634) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__633)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__632, b2, dtb__634))))))
  | Frontend_dAst.C_Expr_EApp (dtb__635, dtb__636, dtb__637) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__635)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandLocalFunsF (fuel - 1)) ec)) dtb__636)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__637))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__638, dtb__639, dtb__640, dtb__641, dtb__642, dtb__643) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__641)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__642)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__638, dtb__639, dtb__640, dom2, cod2, dtb__643))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__644, dtb__645, dtb__646, dtb__647) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandBindingF (fuel - 1)) ec)) dtb__644)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__645)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (binds2, body2, dtb__646, dtb__647))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__648, dtb__649, dtb__650) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__648)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandAltF (fuel - 1)) ec)) dtb__649)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__650))))))))
  | Frontend_dAst.C_Expr_EIf (dtb__651, dtb__652, dtb__653, dtb__654) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__651)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__652)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__653)) (fun (el2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, el2, dtb__654))))))))))
  | Frontend_dAst.C_Expr_EField (dtb__655, dtb__656, dtb__657) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__655)) (fun (base2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EField (base2, dtb__656, dtb__657))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__658, dtb__659, dtb__660) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (fun (fv : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (B_dData_dTuple_dOps.v_secondOf (Obj.magic fv)))) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic fv)); B_dData_dTuple.f_Tuple2_t2_u1 = v2 })))))) dtb__659)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (dtb__658, fields2, dtb__660))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__661, dtb__662, dtb__663) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__661)) (fun (base2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (fun (fv : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (B_dData_dTuple_dOps.v_secondOf (Obj.magic fv)))) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic fv)); B_dData_dTuple.f_Tuple2_t2_u1 = v2 })))))) dtb__662)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (base2, fields2, dtb__663))))))))
  | Frontend_dAst.C_Expr_EDo (dtb__664, dtb__665) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandDoStmtF (fuel - 1)) ec)) dtb__664)) (fun (stmts2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (stmts2, dtb__665))))))
  | Frontend_dAst.C_Expr_EInterp (dtb__666, dtb__667) -> (Base_dDiag.C_Check_OkC (e))
  | _ -> failwith "DT: impossible branch"
)))
# 2772 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandBindingF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind (((v_expandBindingValueF (fuel - 1)) ec) b)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ b with Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (e2)) })))))
# 2783 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandBindingValueF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__668) -> (((v_expandLocalFunsF (fuel - 1)) ec) dtb__668)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__669) -> (let pairs = (v_localClausesToPairs dtb__669) in (if (v_clausesHaveOverCtor pairs) then ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan (b).Frontend_dAst.f_Binding_bindRef)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor ("constructor pattern", "local function needs an explicit signature"))) "constructor pattern") "local function needs an explicit signature") else (if (if (Elab_dMatch.v_allPIntFirstCol pairs) then (v_sigStartsNat (b).Frontend_dAst.f_Binding_bindSig) else false) then (let missing = (if (Elab_dMatch.v_firstPIntHasZero pairs) then (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natSuccCtor) else (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natZeroCtor)) in (((Base_dDiagnostics_dTc.v_tcErr1 (Elab_dMatch.v_firstPatSpan pairs)) (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive (missing))) missing)) else ((Elab_dMatch.v_multiToExpr (Elab_dMeta.v_ctorFamilyTable ec)) pairs))))
  | _ -> failwith "DT: impossible branch"
))
# 2817 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandAltF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (alt : Frontend_dAst.t_Alt) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (alt).Frontend_dAst.f_Alt_altBody)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ alt with Frontend_dAst.f_Alt_altBody = b2 })))))
# 2823 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandDoStmtF = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_DoStmt) -> (match mc2 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__670, dtb__671) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandBindingF (mc0 - 1)) mc1)) dtb__670)) (fun (b2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (b2, dtb__671))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__672, dtb__673) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (mc0 - 1)) mc1) dtb__672)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (v2, dtb__673))))))
  | Frontend_dAst.C_DoStmt_DBind (dtb__674, dtb__675, dtb__676) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (mc0 - 1)) mc1) dtb__675)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (dtb__674, v2, dtb__676))))))
  | _ -> failwith "DT: impossible branch"
))

# 2857 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindingToExpr = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind (((v_expandBindingValueF (fuel - 1)) ec) b)) (fun (value : Frontend_dAst.t_Expr) -> (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__677) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsAscribe), (dtb__677).Frontend_dAst.f_BindingSig_sigRef)), (B_dData_dList.C_List__x58__x58_ (value, (B_dData_dList.C_List__x58__x58_ ((dtb__677).Frontend_dAst.f_BindingSig_sigType, B_dData_dList.C_List_Nil)))), (dtb__677).Frontend_dAst.f_BindingSig_sigRef))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (value))
  | _ -> failwith "DT: impossible branch"
))))

# 2850 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_letBindsToPairs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__678, dtb__679) -> ((Base_dCommon.v_bind (((v_bindingToExpr mc0) mc1) dtb__678)) (fun (e : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (mc0 - 1)) mc1) dtb__679)) (fun (r : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__678).Frontend_dAst.f_Binding_bindPat; B_dData_dTuple.f_Tuple2_t2_u1 = e }, r))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 3002 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripPisWithMetas = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__680, dtb__681, dtb__682, dtb__683, dtb__684) -> (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__685; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__686 } -> ((((v_stripPisWithMetas (fuel - 1)) ctx) dtb__686) ((Core_dEval.v_applyClosure dtb__684) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__685)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
)))

# 3017 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isMetaHeadedValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VMeta (dtb__687, dtb__688) -> true
  | _ -> false
))

# 3024 "Vuna/Compiler/Elab/Term/Impl.vuna"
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

# 3048 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_remainingExplicitPis = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then 0 else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__725, dtb__726, dtb__727, dtb__728, dtb__729) -> (let v2 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__725, (Elab_dTypes.v_ctxDepth ctx), B_dData_dList.C_List_Nil)))) in (let rest = ((((v_remainingExplicitPis (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__729) v2)) in (if dtb__726 then rest else (rest + 1))))
  | _ -> 0
)))

# 3066 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_tryUseHint = (fun (ctx : Elab_dTypes.t_Ctx) (expected : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) (piTy : Core_dTerm.t_Value) -> (let nd_uscrut4 = ((((v_stripPisWithMetas 64) ctx) ec) piTy) in (match nd_uscrut4 with
  | Base_dDiag.C_Check_OkC (dtb__730) -> (match dtb__730 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__731; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__732 } -> (let forcedRes = ((Elab_dTypes.v_forceVal dtb__732) dtb__731) in (if ((v_isMetaHeadedValue dtb__732) forcedRes) then (if ((v_isRigidHeadValue dtb__732) expected) then (match ((((Elab_dMeta.v_convEc dtb__732) (Elab_dTypes.v_ctxDepth ctx)) expected) forcedRes) with
  | Base_dDiag.C_Check_ErrC (dtb__733) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiag.C_Check_OkC (dtb__734) -> (B_dData_dMaybe.C_Maybe_Just (dtb__734))
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__735) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 3113 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_effRowAndResult = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__736) -> (match dtb__736 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__737, dtb__738) -> (match dtb__738 with
  | B_dData_dList.C_List__x58__x58_ (dtb__739, dtb__740) -> (match dtb__740 with
  | B_dData_dList.C_List__x58__x58_ (dtb__741, dtb__742) -> (if (dtb__737 = Base_dIntrinsics.v_effTypeName) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__739; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__741 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3119 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_effRowOfValue = (fun (v : Core_dTerm.t_Value) -> (match (v_effRowAndResult v) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__743) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__743)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3126 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNilRowValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VCon (dtb__744, dtb__745) -> (dtb__744 = Base_dIntrinsics.v_effRowNilCtor)
  | _ -> false
))

# 3133 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryLabelTail = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VCon (dtb__746, dtb__747) -> (if (dtb__746 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut3 = dtb__747 in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__748, dtb__749) -> (match dtb__749 with
  | B_dData_dList.C_List__x58__x58_ (dtb__750, dtb__751) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__748; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__750 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3144 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_shortGlobalName = (fun (g : string) -> (Base_dSource.v_lastSeg g))

# 3154 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_labelHeadArgs = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__752, dtb__753) -> ((v_labelHeadArgs (String.concat "" [mc0; " "; ((Core_dEval.v_showValueAt 6) dtb__752)])) dtb__753)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 3148 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLabelText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__754) -> (match dtb__754 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__755, dtb__756) -> ((v_labelHeadArgs (v_shortGlobalName dtb__755)) dtb__756)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)))

# 3159 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowNameText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VStr (dtb__757) -> dtb__757
  | _ -> ((Core_dEval.v_showValueAt 6) v)
))

# 3166 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryText = (fun (ec : Elab_dTypes.t_Ec) (n : Core_dTerm.t_Value) (h : Core_dTerm.t_Value) -> (if (((v_rowNameText ec) n) = "default") then ((v_rowLabelText ec) h) else (String.concat "" [((v_rowLabelText ec) h); "@"; ((v_rowNameText ec) n)])))

# 3174 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_namedLabelParts = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__758) -> (match dtb__758 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__759, dtb__760) -> (if (dtb__759 = Base_dIntrinsics.v_effNamedName) then (let nd_uscrut6 = dtb__760 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__761, dtb__762) -> (match dtb__762 with
  | B_dData_dList.C_List__x58__x58_ (dtb__763, dtb__764) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__761; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__763 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 3186 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryTextOf = (fun (ec : Elab_dTypes.t_Ec) (label : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((v_namedLabelParts ec) label) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_rowLabelText ec) label)
  | B_dData_dMaybe.C_Maybe_Just (dtb__765) -> (match dtb__765 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__766; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__767 } -> (((v_rowEntryText ec) dtb__766) dtb__767)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 3193 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowEffectLabels = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (row : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) row) with
  | Core_dTerm.C_Value_VCon (dtb__768, dtb__769) -> (if (dtb__768 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) else (if (dtb__768 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut5 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__768, dtb__769))) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__770) -> (match dtb__770 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__771; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__772 } -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) dtb__771) then B_dData_dMaybe.C_Maybe_Nothing else (match (((v_rowEffectLabels (fuel - 1)) ec) dtb__772) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__773) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (((v_rowEntryTextOf ec) dtb__771), dtb__773))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 3219 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowNonDefaultHostEntries = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (row : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match ((Elab_dTypes.v_forceVal ec) row) with
  | Core_dTerm.C_Value_VCon (dtb__774, dtb__775) -> (if (dtb__774 = Base_dIntrinsics.v_effRowNilCtor) then B_dData_dList.C_List_Nil else (if (dtb__774 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut5 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__774, dtb__775))) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__776) -> (match dtb__776 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__777; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__778 } -> (let rest = (((v_rowNonDefaultHostEntries (fuel - 1)) ec) dtb__778) in (let nd_uscrut13 = ((v_namedLabelParts ec) dtb__777) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> rest
  | B_dData_dMaybe.C_Maybe_Just (dtb__779) -> (match dtb__779 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__780; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__781 } -> (let nd_uscrut20 = ((Elab_dTypes.v_forceVal ec) dtb__781) in (match nd_uscrut20 with
  | Core_dTerm.C_Value_VNeutral (dtb__782) -> (match dtb__782 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__783, dtb__784) -> (if (Base_dIntrinsics.v_isBuiltinEffectTag dtb__783) then (if (((v_rowNameText ec) dtb__780) = "default") then rest else (B_dData_dList.C_List__x58__x58_ ((((v_rowEntryText ec) dtb__780) dtb__781), rest))) else rest)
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

# 3245 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_joinEffectLabels = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__785, dtb__786) -> (match dtb__786 with
  | B_dData_dList.C_List_Nil -> dtb__785
  | _ -> (String.concat "" [dtb__785; ", "; (v_joinEffectLabels dtb__786)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 3253 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_unhandledEffectLabel = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) -> (match (v_effRowOfValue ((Elab_dTypes.v_forceVal ec) expected)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__787) -> (if ((v_isNilRowValue ec) dtb__787) then (match (v_effRowOfValue ((Elab_dTypes.v_forceVal ec) actual)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__788) -> (match (((v_rowEffectLabels 64) ec) dtb__788) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__789) -> (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) dtb__789) B_dData_dList.C_List_Nil) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb__789)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 3275 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_sameLabelValue = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (let defs = (Elab_dTypes.v_ecDefTbl ec) in (let sols = (Elab_dTypes.v_ecSolsP ec) in (let fa = ((((Core_dEval.v_forceLabelArgs defs) sols) Core_dTerm.v_defaultFuel) a) in (let fb = ((((Core_dEval.v_forceLabelArgs defs) sols) Core_dTerm.v_defaultFuel) b) in (let nd_uscrut7 = (((Core_dEval.v_valueEqFuel Core_dTerm.v_defaultFuel) fa) fb) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__790) -> (if dtb__790 then true else false)
  | _ -> false
)))))))

# 3286 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowContainsValue = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (expected : Core_dTerm.t_Value) (label : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VCon (dtb__791, dtb__792) -> (if (dtb__791 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut6 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__791, dtb__792))) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__793) -> (match dtb__793 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__794; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__795 } -> (if (((v_sameLabelValue ec) label) dtb__794) then true else ((((v_rowContainsValue ec) (fuel - 1)) ((Elab_dTypes.v_forceVal ec) dtb__795)) label))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false)
  | _ -> false
)))

# 3301 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowSubValue = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (actual : Core_dTerm.t_Value) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) actual) with
  | Core_dTerm.C_Value_VCon (dtb__796, dtb__797) -> (if (dtb__796 = Base_dIntrinsics.v_effRowNilCtor) then true else (if (dtb__796 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut6 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__796, dtb__797))) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__798) -> (match dtb__798 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__799; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__800 } -> (if ((((v_rowContainsValue ec) (fuel - 1)) expected) dtb__799) then ((((v_rowSubValue ec) (fuel - 1)) ((Elab_dTypes.v_forceVal ec) dtb__800)) expected) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false))
  | _ -> false
)))

# 3365 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_weakenLabelTerm = (fun (d : int) (label : Core_dTerm.t_Value) (tailF : Core_dTerm.t_Value) (result : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_effWeakenName)), ((Core_dEval.v_quote d) label), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) tailF), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) result), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), term, Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty)))

# 3321 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_tryEffLift = (fun (ctx : Elab_dTypes.t_Ctx) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (match (((Elab_dMeta.v_globalsLookup Base_dIntrinsics.v_effWeakenName) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__801) -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (match (v_effRowAndResult ((Elab_dTypes.v_forceVal ec) expected)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__802) -> (let nd_uscrut11 = (v_rowEntryLabelTail ((Elab_dTypes.v_forceVal ec) (B_dData_dTuple_dOps.v_firstOf dtb__802))) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__803) -> (match dtb__803 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__804; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__805 } -> (let tailF = ((Elab_dTypes.v_forceVal ec) dtb__805) in (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) tailF) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_effRowAndResult ((Elab_dTypes.v_forceVal ec) actual)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__806) -> (match ((((Elab_dMeta.v_convEc ec) d) (B_dData_dTuple_dOps.v_secondOf dtb__802)) (B_dData_dTuple_dOps.v_secondOf dtb__806)) with
  | Base_dDiag.C_Check_ErrC (dtb__807) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiag.C_Check_OkC (dtb__808) -> (let actualRow = (B_dData_dTuple_dOps.v_firstOf dtb__806) in (if ((((v_rowSubValue dtb__808) 64) actualRow) (B_dData_dTuple_dOps.v_firstOf dtb__802)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = term; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__808 })) else (if ((v_isNilRowValue dtb__808) actualRow) then (match (((Elab_dMeta.v_globalsLookup Base_dIntrinsics.v_effRaiseName) globals) dtb__808) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__809) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_effRaiseName)), ((Core_dEval.v_quote d) (B_dData_dTuple_dOps.v_firstOf dtb__802)), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) (B_dData_dTuple_dOps.v_secondOf dtb__802)), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), term, Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__808 }))
  | _ -> failwith "DT: impossible branch"
) else (match ((((Elab_dMeta.v_convEc dtb__808) d) actualRow) tailF) with
  | Base_dDiag.C_Check_ErrC (dtb__810) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiag.C_Check_OkC (dtb__811) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((((v_weakenLabelTerm d) dtb__804) tailF) (B_dData_dTuple_dOps.v_secondOf dtb__802)) term); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__811 }))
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

# 3484 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_typeHeadTerm = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__812) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__812) then (Core_dTerm.C_Term_TRecord (name, B_dData_dList.C_List_Nil)) else (Core_dTerm.C_Term_TGlobal (name)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (name))
  | _ -> failwith "DT: impossible branch"
))

# 3491 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_typeAppTerm = (fun (ec : Elab_dTypes.t_Ec) (name : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__813) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__813) then (Core_dTerm.C_Term_TRecord (name, args)) else ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (name))) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (name))) args)
  | _ -> failwith "DT: impossible branch"
))

# 3814 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strFromIntTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("strFromInt")), t, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)))

# 3818 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strFromFloatTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("strFromFloat")), t, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)))

# 3821 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_strTypeName, B_dData_dList.C_List_Nil))))

# 3824 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isStringTyValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__814) -> (match dtb__814 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__815, dtb__816) -> (match dtb__816 with
  | B_dData_dList.C_List_Nil -> (dtb__815 = Base_dIntrinsics.v_strTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 3906 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorSpineOfType = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TGlobal (dtb__817) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__817; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | Core_dTerm.C_Term_TRecord (dtb__818, dtb__819) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__818; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__819) }
  | Core_dTerm.C_Term_TApp (dtb__820, dtb__821, dtb__822, dtb__823) -> (match (v_ctorSpineOfType dtb__820) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__824; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__825 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__824; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__825) (B_dData_dList.C_List__x58__x58_ (dtb__821, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 3902 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorResultArgs = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__826, dtb__827, dtb__828, dtb__829, dtb__830) -> (v_ctorResultArgs dtb__830)
  | _ -> (B_dData_dTuple_dOps.v_secondOf (v_ctorSpineOfType mc0))
))

# 3914 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_dropPis = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__831, dtb__832, dtb__833, dtb__834, dtb__835) -> (v_dropPis dtb__835)
  | _ -> mc0
))

# 3918 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_identityArgs = (fun (mc0 : int) (mc1 : int) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__836, dtb__837) -> (match dtb__836 with
  | Core_dTerm.C_Term_TVar (dtb__838, dtb__839, dtb__840) -> (if (dtb__839 = ((mc1 - 1) - mc0)) then (((v_identityArgs (mc0 + 1)) mc1) dtb__837) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 3928 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorIdentitySpine = (fun (fam : string) (ctor : Elab_dTypes.t_DtCtor) -> (let k = (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope ctor)) in (let args = (v_ctorResultArgs (Elab_dTypes.v_dtCtorType ctor)) in (match (v_ctorSpineOfType (v_dropPis (Elab_dTypes.v_dtCtorType ctor))) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__841; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__842 } -> (if (dtb__841 = fam) then (if ((B_dData_dList.v_length args) > 0) then (if ((B_dData_dList.v_length args) <= k) then (((v_identityArgs 0) k) args) else false) else false) else false)
  | _ -> failwith "DT: impossible branch"
))))

# 3944 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_takeRigsGo = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__843, dtb__844) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__843), ((v_takeRigsGo (mc0 - 1)) dtb__844))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3941 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_takeRigs = (fun (n : int) (bs : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_takeRigsGo n) bs))

# 3962 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorFamilyArgsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) (mc3 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc4 : int) (mc5 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__845, dtb__846) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__847, dtb__848) -> (match ((Elab_dTypes.v_forceVal mc0) mc1) with
  | Core_dTerm.C_Value_VPi (dtb__849, dtb__850, dtb__851, dtb__852, dtb__853) -> (if dtb__850 then ((((((v_ctorFamilyArgsGo mc0) ((Core_dEval.v_applyClosure dtb__853) dtb__845)) dtb__846) dtb__848) mc4) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote mc4) dtb__845); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__847 }, mc5))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple3_t3_u1 = mc1; B_dData_dTuple.f_Tuple3_t3_u2 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 3948 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorFamilyArgs = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ctor : Elab_dTypes.t_DtCtor) (expected : Core_dTerm.t_Value) -> (let fam = (Elab_dTypes.v_dtCtorFamily ctor) in (if ((v_ctorIdentitySpine fam) ctor) then (let nd_uscrut5 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut5 with
  | Core_dTerm.C_Value_VNeutral (dtb__854) -> (match dtb__854 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__855, dtb__856) -> (let arity = (B_dData_dList.v_length (v_ctorResultArgs (Elab_dTypes.v_dtCtorType ctor))) in (if (dtb__855 = fam) then (if ((B_dData_dList.v_length dtb__856) = arity) then ((((((v_ctorFamilyArgsGo ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType ctor))) dtb__856) ((v_takeRigs arity) (Elab_dTypes.v_dtCtorTelescope ctor))) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 3980 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverPatFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat) -> (let dtnat__857 = mc0 in (if (dtnat__857 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__858 = (dtnat__857 - 1) in (match mc4 with
  | Frontend_dAst.C_Pat_PCon (dtb__859, dtb__860, dtb__861) -> (let nd_uscrut9 = (Frontend_dReserved.v_classify dtb__859) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__862) -> (match dtb__862 with
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__863, dtb__864) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor mc1) (Frontend_dAst.v_nodeRefSpan dtb__861)) (B_dData_dMaybe.C_Maybe_Just (mc3))) dtb__863) dtb__864)) (fun (target : string) -> (((((((v_resolveCtorPatFuel dtb__858) mc1) mc2) mc3) target) dtb__860) (Frontend_dAst.v_nodeRefSpan dtb__861))))
  | Frontend_dReserved.C_Reserved_RsListCons -> (match ((v_litFamilyCons mc1) ((v_listLitFamily mc1) mc3)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__865) -> (((((((v_resolveCtorPatFuel dtb__858) mc1) mc2) mc3) (Elab_dTypes.v_dtCtorName dtb__865)) dtb__860) (Frontend_dAst.v_nodeRefSpan dtb__861))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("__list_literal__", dtb__860, dtb__861)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dReserved.C_Reserved_RsListNil -> (match (((v_litFamilyCtor mc1) ((v_listLitFamily mc1) mc3)) "Nil") with
  | B_dData_dMaybe.C_Maybe_Just (dtb__866) -> (((((((v_resolveCtorPatFuel dtb__858) mc1) mc2) mc3) (Elab_dTypes.v_dtCtorName dtb__866)) dtb__860) (Frontend_dAst.v_nodeRefSpan dtb__861))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("__list_literal__", dtb__860, dtb__861)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((((((v_resolveCtorPatFuel dtb__858) mc1) mc2) mc3) dtb__859) dtb__860) (Frontend_dAst.v_nodeRefSpan dtb__861))
)
  | _ -> (((((((v_resolveCtorPatFuel dtb__858) mc1) mc2) mc3) dtb__859) dtb__860) (Frontend_dAst.v_nodeRefSpan dtb__861))
))
  | Frontend_dAst.C_Pat_PInt (dtb__867, dtb__868) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PAs (dtb__869, dtb__870, dtb__871) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PRecord (dtb__872, dtb__873, dtb__874) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PVar (dtb__875, dtb__876) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PWild (dtb__877) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PStr (dtb__878, dtb__879) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)))))
# 4007 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolveCtorPatFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : string) (mc5 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc6 : Base_dSource.t_Span) -> (let dtnat__880 = mc0 in (if (dtnat__880 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__881 = (dtnat__880 - 1) in (match ((Elab_dMeta.v_dtCtorLookupEc mc1) mc4) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, mc5, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__882) -> (let nd_uscrut10 = ((((v_ctorFamilyArgs mc1) mc2) dtb__882) mc3) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__883) -> (match dtb__883 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__884; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__885; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__886 } -> ((Base_dCommon.v_bind (((((v_resolvePatArgsFuel dtb__881) dtb__886) mc2) dtb__885) mc5)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__887; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__888 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, dtb__887, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__888 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, mc5, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
# 4023 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolvePatArgsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__889 = mc0 in (if (dtnat__889 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__890 = (dtnat__889 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dList.C_List__x58__x58_ (dtb__891, dtb__892) -> (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__893, dtb__894, dtb__895, dtb__896, dtb__897) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__893, (Elab_dTypes.v_ctxDepth mc2), B_dData_dList.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__893) dtb__896) mc2) in (let ty2 = ((Core_dEval.v_applyClosure dtb__897) v) in (if dtb__894 then (((((v_resolvePatArgsFuel dtb__890) mc1) ctx2) ty2) (B_dData_dList.C_List__x58__x58_ (dtb__891, dtb__892))) else ((Base_dCommon.v_bind (((((v_resolveOverPatFuel dtb__890) mc1) mc2) dtb__896) dtb__891)) (fun (p : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__898; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__899 } -> ((Base_dCommon.v_bind (((((v_resolvePatArgsFuel dtb__890) dtb__899) ctx2) ty2) dtb__892)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__900; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__901 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__898, dtb__900)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__901 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
)
  | _ -> failwith "DT: impossible branch"
)))))

# 4055 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverAltsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let dtnat__902 = mc0 in (if (dtnat__902 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__903 = (dtnat__902 - 1) in (let nd_uscrut6 = mc4 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__904, dtb__905) -> (match dtb__904 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__906; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__907 } -> ((Base_dCommon.v_bind (((((v_resolveOverPatFuel (bi_natFromInt 512)) mc1) mc2) mc3) dtb__906)) (fun (p : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__908; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__909 } -> ((Base_dCommon.v_bind (((((v_resolveOverAltsGo dtb__903) dtb__909) mc2) mc3) dtb__905)) (fun (q : ((Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__910; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__911 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__908; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__907 }, dtb__910)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__911 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 4051 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverAlts = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_resolveOverAltsGo (bi_natFromInt 512)) ec) ctx) ty) alts))

# 4097 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveClausePatsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__912 = mc0 in (if (dtnat__912 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__913 = (dtnat__912 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dList.C_List__x58__x58_ (dtb__914, dtb__915) -> (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__916, dtb__917, dtb__918, dtb__919, dtb__920) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__916, (Elab_dTypes.v_ctxDepth mc2), B_dData_dList.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__916) dtb__919) mc2) in (let ty2 = ((Core_dEval.v_applyClosure dtb__920) v) in (if dtb__917 then (((((v_resolveClausePatsFuel dtb__913) mc1) ctx2) ty2) (B_dData_dList.C_List__x58__x58_ (dtb__914, dtb__915))) else ((Base_dCommon.v_bind (((((v_resolveOverPatFuel dtb__913) mc1) mc2) dtb__919) dtb__914)) (fun (q : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__921; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__922 } -> ((Base_dCommon.v_bind (((((v_resolveClausePatsFuel dtb__913) dtb__922) ctx2) ty2) dtb__915)) (fun (r : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__923; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__924 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__921, dtb__923)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__924 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
)
  | _ -> failwith "DT: impossible branch"
)))))

# 4079 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverFunPatsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let dtnat__925 = mc0 in (if (dtnat__925 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__926 = (dtnat__925 - 1) in (let nd_uscrut6 = mc4 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__927, dtb__928) -> (match dtb__927 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__929; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__930 } -> ((Base_dCommon.v_bind (((((v_resolveClausePatsFuel (bi_natFromInt 512)) mc1) mc2) mc3) dtb__929)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__931; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__932 } -> ((Base_dCommon.v_bind (((((v_resolveOverFunPatsGo dtb__926) dtb__932) mc2) mc3) dtb__928)) (fun (r : ((Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__933; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__934 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__931; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__930 }, dtb__933)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__934 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 4074 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverFunPats = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (expected : Core_dTerm.t_Value) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_resolveOverFunPatsGo (bi_natFromInt 512)) ec) ctx) expected) clauses))

# 4178 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doMarkerHead = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__935, dtb__936, dtb__937) -> (match dtb__935 with
  | Frontend_dAst.C_Expr_EVar (dtb__938, dtb__939) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__938) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__940) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 4201 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_decodeDoChain = (fun (fuel : int) (canonical : string) (acc : t_DoChainStep B_dData_dList.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut4 = expr in (match nd_uscrut4 with
  | Frontend_dAst.C_Expr_EApp (dtb__941, dtb__942, dtb__943) -> (match dtb__941 with
  | Frontend_dAst.C_Expr_EVar (dtb__944, dtb__945) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__944) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = expr }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__946) -> (if (canonical <> dtb__946) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut12 = dtb__942 in (match nd_uscrut12 with
  | B_dData_dList.C_List__x58__x58_ (dtb__947, dtb__948) -> (match dtb__948 with
  | B_dData_dList.C_List__x58__x58_ (dtb__949, dtb__950) -> (match dtb__949 with
  | Frontend_dAst.C_Expr_ELam (dtb__951, dtb__952, dtb__953) -> (match dtb__951 with
  | B_dData_dList.C_List__x58__x58_ (dtb__954, dtb__955) -> (match dtb__954 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__956; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__957 } -> (match dtb__955 with
  | B_dData_dList.C_List_Nil -> (match dtb__950 with
  | B_dData_dList.C_List_Nil -> ((((v_decodeDoChain (fuel - 1)) dtb__946) (B_dData_dList.C_List__x58__x58_ ((C_DoChainStep_DoChainStep (dtb__956, dtb__947, (Frontend_dAst.v_nodeRefSpan dtb__945), dtb__957)), acc))) dtb__952)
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

# 4220 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_decodeDoBlock = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__958, dtb__959, dtb__960) -> (match dtb__958 with
  | Frontend_dAst.C_Expr_EVar (dtb__961, dtb__962) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__961) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__963) -> (let nd_uscrut8 = ((((v_decodeDoChain 4096) dtb__963) B_dData_dList.C_List_Nil) mc0) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__964) -> (match dtb__964 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__965; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__966 } -> (B_dData_dMaybe.C_Maybe_Just ({ f_DoChain_doChainCanonical = dtb__963; f_DoChain_doChainSteps = dtb__965; f_DoChain_doChainLast = dtb__966; f_DoChain_doChainSpan = (Frontend_dAst.v_nodeRefSpan dtb__962) }))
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

# 4232 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_doChainBuild = (fun (mc0 : string) (mc1 : t_DoChainStep B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) (mc3 : Base_dSource.t_Span) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__967, dtb__968) -> (match dtb__967 with
  | C_DoChainStep_DoChainStep (dtb__969, dtb__970, dtb__971, dtb__972) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef dtb__971))), (B_dData_dList.C_List__x58__x58_ (dtb__970, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__969; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__972 }, B_dData_dList.C_List_Nil)), ((((v_doChainBuild mc0) dtb__968) mc2) mc3), (Frontend_dAst.v_detachedNodeRef dtb__971))), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef dtb__971)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 4241 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainFallback = (fun (chain : t_DoChain) -> ((((v_doChainBuild (chain).f_DoChain_doChainCanonical) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast) (chain).f_DoChain_doChainSpan))

# 4248 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_splitDoSpine = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__973, dtb__974) -> (match ((v_splitDoSpine ((Core_dEval.v_applyValue mc0) dtb__973)) dtb__974) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__973 }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__975) -> (B_dData_dMaybe.C_Maybe_Just (dtb__975))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 4256 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_splitDoExpected = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VNeutral (dtb__976) -> (match dtb__976 with
  | Core_dTerm.C_Neutral_NVar (dtb__977, dtb__978, dtb__979) -> ((v_splitDoSpine (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__977, dtb__978, B_dData_dList.C_List_Nil))))) dtb__979)
  | Core_dTerm.C_Neutral_NGlobal (dtb__980, dtb__981) -> ((v_splitDoSpine (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__980, B_dData_dList.C_List_Nil))))) dtb__981)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4286 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_bindPiTele = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__982, dtb__983, dtb__984, dtb__985, dtb__986) -> (match (v_bindPiTele dtb__986) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__987; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__988 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ f_BindPi_bpImplicit = dtb__983; f_BindPi_bpRig = dtb__984; f_BindPi_bpDom = dtb__985 }, dtb__987)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__988 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
))

# 4293 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindPiRef = (fun (depth : int) (i : int) -> (if (if (i < 0) then true else (i >= depth)) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (((depth - 1) - i)))))

# 4297 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindPiRefers = (fun (pos : int) (depth : int) (i : int) -> (match ((v_bindPiRef depth) i) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__989) -> (dtb__989 = pos)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 4304 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isTypeDom0 = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__990) -> ((Core_dTerm.v_levelToInt dtb__990) = 0)
  | _ -> false
))

# 4309 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isUnaryTypeFun = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__991, dtb__992, dtb__993, dtb__994, dtb__995) -> (if (v_isTypeDom0 dtb__994) then (v_isTypeDom0 dtb__995) else false)
  | _ -> false
))

# 4314 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isDictPi = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__996, dtb__997, dtb__998, dtb__999) -> (match dtb__996 with
  | Core_dTerm.C_Term_TGlobal (dtb__1000) -> (match dtb__997 with
  | Core_dTerm.C_Term_TVar (dtb__1001, dtb__1002, dtb__1003) -> (((v_bindPiRefers 0) 1) dtb__1002)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 4319 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindArgElementPos = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__1004, dtb__1005, dtb__1006, dtb__1007) -> (match dtb__1004 with
  | Core_dTerm.C_Term_TVar (dtb__1008, dtb__1009, dtb__1010) -> (match dtb__1005 with
  | Core_dTerm.C_Term_TVar (dtb__1011, dtb__1012, dtb__1013) -> (if (((v_bindPiRefers 0) 4) dtb__1009) then (match ((v_bindPiRef 4) dtb__1012) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1014) -> (if (if (dtb__1014 = 2) then true else (dtb__1014 = 3)) then (B_dData_dMaybe.C_Maybe_Just (dtb__1014)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4330 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindLambdaRig = (fun (mc0 : Core_dTerm.t_Term) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__1015, dtb__1016, dtb__1017, dtb__1018, dtb__1019) -> (match dtb__1018 with
  | Core_dTerm.C_Term_TVar (dtb__1020, dtb__1021, dtb__1022) -> (match dtb__1019 with
  | Core_dTerm.C_Term_TApp (dtb__1023, dtb__1024, dtb__1025, dtb__1026) -> (match dtb__1023 with
  | Core_dTerm.C_Term_TVar (dtb__1027, dtb__1028, dtb__1029) -> (match dtb__1024 with
  | Core_dTerm.C_Term_TVar (dtb__1030, dtb__1031, dtb__1032) -> (if (if (if (((v_bindPiRefers mc1) 5) dtb__1021) then (((v_bindPiRefers 0) 6) dtb__1028) else false) then (((v_bindPiRefers mc2) 6) dtb__1031) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__1017)) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 4339 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindResultIsM = (fun (mc0 : Core_dTerm.t_Term) (mc1 : int) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__1033, dtb__1034, dtb__1035, dtb__1036) -> (match dtb__1033 with
  | Core_dTerm.C_Term_TVar (dtb__1037, dtb__1038, dtb__1039) -> (match dtb__1034 with
  | Core_dTerm.C_Term_TVar (dtb__1040, dtb__1041, dtb__1042) -> (if (((v_bindPiRefers 0) 6) dtb__1038) then (((v_bindPiRefers mc1) 6) dtb__1041) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 4347 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindShapeOf = (fun (ty : Core_dTerm.t_Term) -> (let nd_uscrut1 = (v_bindPiTele ty) in (match nd_uscrut1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1043; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1044 } -> (match dtb__1043 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1045, dtb__1046) -> (match dtb__1046 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1047, dtb__1048) -> (match dtb__1048 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1049, dtb__1050) -> (match dtb__1050 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1051, dtb__1052) -> (match dtb__1052 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1053, dtb__1054) -> (match dtb__1054 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1055, dtb__1056) -> (match dtb__1056 with
  | B_dData_dList.C_List_Nil -> (if (if (if (if (if (if (if (if (if (if (dtb__1045).f_BindPi_bpImplicit then (v_isUnaryTypeFun (dtb__1045).f_BindPi_bpDom) else false) then (dtb__1047).f_BindPi_bpImplicit else false) then (v_isDictPi (dtb__1047).f_BindPi_bpDom) else false) then (dtb__1049).f_BindPi_bpImplicit else false) then (v_isTypeDom0 (dtb__1049).f_BindPi_bpDom) else false) then (dtb__1051).f_BindPi_bpImplicit else false) then (v_isTypeDom0 (dtb__1051).f_BindPi_bpDom) else false) then (B_dData_dBool.v_not (dtb__1053).f_BindPi_bpImplicit) else false) then (B_dData_dBool.v_not (dtb__1055).f_BindPi_bpImplicit) else false) then (match (v_bindArgElementPos (dtb__1053).f_BindPi_bpDom) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1057) -> (let yPos = (if (dtb__1057 = 2) then 3 else 2) in (match (((v_bindLambdaRig (dtb__1055).f_BindPi_bpDom) dtb__1057) yPos) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1058) -> (if ((v_bindResultIsM dtb__1044) yPos) then (B_dData_dMaybe.C_Maybe_Just ((C_DoBindShape_DoBindShape ((dtb__1053).f_BindPi_bpRig, (dtb__1055).f_BindPi_bpRig, dtb__1058, (dtb__1057 = 2))))) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 4370 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBindHeadOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindName : string) -> (match ((Elab_dTypes.v_ctxLookup bindName) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1059) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup bindName) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1060) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TGlobal (bindName)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1060 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 4381 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBlockShapeOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindName : string) -> (let nd_uscrut4 = ((((v_doBindHeadOf globals) ctx) ec) bindName) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1061) -> (match dtb__1061 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1062; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1063 } -> (match (v_bindShapeOf dtb__1063) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1064) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1062; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1063; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1064 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 4393 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doDictDefer = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1065; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1066 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1065; B_dData_dTuple.f_Tuple2_t2_u1 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1066) Elab_dTypes.C_ConstraintKind_CkDict) m) ((Elab_dTypes.v_forceVal dtb__1066) dom)) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) }))
  | _ -> failwith "DT: impossible branch"
)))

# 4402 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doDictStep = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (dom : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if ((Elab_dDict.v_dictArgUnsolvedMeta ec) dom) then ((((v_doDictDefer ctx) ec) dom) sp) else (let nd_uscrut6 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec) ((Elab_dTypes.v_forceVal ec) dom)) sp) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_ErrC (dtb__1067) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) ((Elab_dTypes.v_forceVal ec) dom)) then ((((v_doDictDefer ctx) ec) dom) sp) else (if ((Elab_dDict.v_isRigidDictArg ec) ((Elab_dTypes.v_forceVal ec) dom)) then ((((v_doDictDefer ctx) ec) dom) sp) else (Base_dDiag.C_Check_ErrC (dtb__1067))))
  | Base_dDiag.C_Check_OkC (dtb__1068) -> (match dtb__1068 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1069; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1070 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1069; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1070 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 4432 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planDoBlock = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (bindName : string) (headTerm : Core_dTerm.t_Term) (bindTyTerm : Core_dTerm.t_Term) (shape : t_DoBindShape) (mVal : Core_dTerm.t_Value) (aVal : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match shape with
  | C_DoBindShape_DoBindShape (dtb__1071, dtb__1072, dtb__1073, dtb__1074) -> (let nd_uscrut15 = ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) bindTyTerm)) in (match nd_uscrut15 with
  | Core_dTerm.C_Value_VPi (dtb__1075, dtb__1076, dtb__1077, dtb__1078, dtb__1079) -> (if dtb__1076 then (let nd_uscrut21 = ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_applyClosure dtb__1079) mVal)) in (match nd_uscrut21 with
  | Core_dTerm.C_Value_VPi (dtb__1080, dtb__1081, dtb__1082, dtb__1083, dtb__1084) -> (if dtb__1081 then (if ((Elab_dDict.v_isDictDomain ec) dtb__1083) then ((Base_dCommon.v_bind ((((((v_doDictStep (fuel - 1)) globals) ctx) ec) sp) dtb__1083)) (fun (dp : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match dp with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1085; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1086 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ f_DoPlan_planBind = bindName; f_DoPlan_planHead = headTerm; f_DoPlan_planMTerm = ((Core_dEval.v_quote (Elab_dTypes.v_ctxDepth ctx)) mVal); f_DoPlan_planMVal = mVal; f_DoPlan_planAVal = aVal; f_DoPlan_planDictTerm = dtb__1085; f_DoPlan_planRigE = dtb__1071; f_DoPlan_planRigL = dtb__1072; f_DoPlan_planInnerRig = dtb__1073; f_DoPlan_planElemFirst = dtb__1074; f_DoPlan_planEc = dtb__1086 }))))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))
  | _ -> failwith "DT: impossible branch"
)))

# 4459 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBindAppTerm = (fun (ecLinear : Elab_dTypes.t_Ec) (ecPaper : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (_usp : Base_dSource.t_Span) (binderSp : Base_dSource.t_Span) (plan : t_DoPlan) (binder : string) (aVal : Core_dTerm.t_Value) (eTerm : Core_dTerm.t_Term) (argRig : Core_dTerm.t_Rig) (lamRig : Core_dTerm.t_Rig) (inner : Core_dTerm.t_Term) -> (let depth = (Elab_dTypes.v_ctxDepth ctx) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue binder) aVal) ctx) in (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder ecPaper) ctx) lamRig) aVal) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) inner) else inner) in (let slot0 = ((Core_dTerm.v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) (B_dData_dMaybe.C_Maybe_Just ((((Core_dTerm.v_shift 0) 1) ((Core_dEval.v_quote depth) ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) (plan).f_DoPlan_planAVal)))))) in (let slot = (if ((Elab_dMeta.v_ctxHasLinear ecLinear) ctx) then (if (((Elab_dMeta.v_termHasOuterLinear ecLinear) ctx2) inner) then (Core_dTerm.v_markLamLinear slot0) else slot0) else slot0) in (let lamTerm = (Core_dTerm.C_Term_TLam (binder, lamRig, slot, binderSp, inner2)) in (let firstTyArg = (if (plan).f_DoPlan_planElemFirst then aVal else (plan).f_DoPlan_planAVal) in (let secondTyArg = (if (plan).f_DoPlan_planElemFirst then (plan).f_DoPlan_planAVal else aVal) in (let args = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (plan).f_DoPlan_planMTerm; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (plan).f_DoPlan_planDictTerm; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote depth) firstTyArg); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote depth) secondTyArg); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = eTerm; B_dData_dTuple.f_Tuple2_t2_u1 = argRig }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = lamTerm; B_dData_dTuple.f_Tuple2_t2_u1 = (plan).f_DoPlan_planRigL }, B_dData_dList.C_List_Nil)))))))))))) in ((Elab_dMeta.v_foldAppTerms (plan).f_DoPlan_planHead) args)))))))))))

# 67 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_elabConAltFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (scrutVal : Core_dTerm.t_Value) (expected : Core_dTerm.t_Value) (cname : string) (args : Frontend_dAst.t_Pat B_dData_dList.t_List) (psp : Base_dSource.t_Span) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dMeta.v_findCtorIn cname) (Elab_dTypes.v_dtDataCtors dd)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dTc.v_tcErr2 psp) (Base_dDiagnostics_dTc.C_TcErr_UnknownConstructorInCase ((Frontend_dAst.v_ctorDisplayName cname), (Elab_dTypes.v_dtDataName dd)))) (Frontend_dAst.v_ctorDisplayName cname)) (Elab_dTypes.v_dtDataName dd))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1087) -> ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan psp)) (((((Elab_dCase.v_bindCtorTele (Frontend_dAst.v_ctorDisplayName cname)) ((v_ctorFieldLabels dd) dtb__1087)) ctx) (Elab_dTypes.v_dtCtorType dtb__1087)) args))) (fun (p : (Elab_dTypes.t_Ctx, Core_dTerm.t_Binder B_dData_dList.t_List, Frontend_dAst.t_Pat B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1088; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1089; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1090 } -> (if (Elab_dMeta.v_nonEmpty dtb__1090) then (((Base_dDiagnostics_dTc.v_tcErr1 psp) (Base_dDiagnostics_dTc.C_TcErr_BranchTooManyArgs ((Frontend_dAst.v_ctorDisplayName cname)))) (Frontend_dAst.v_ctorDisplayName cname)) else ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan psp)) (((((Elab_dCase.v_unifyIdxListDefault ec) B_dData_dList.C_List_Nil) (Elab_dTypes.v_ctxDepth dtb__1088)) ((Elab_dCase.v_ctorResultValsIn dtb__1088) dtb__1087)) ((B_dData_dList.v_map (fun (v : Core_dTerm.t_Value) -> (((Elab_dTypes.v_refineValue B_dData_dList.C_List_Nil) Core_dTerm.v_defaultFuel) v))) idxs)))) (fun (refsIdx : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match (((Elab_dCase.v_branchAfterUnify ec) dtb__1088) refsIdx) with
  | Elab_dCase.C_BranchVerdict_BranchImpossibleIndex -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 psp) Base_dDiagnostics_dTc.C_TcErr_ImpossibleBranchIndex))
  | Elab_dCase.C_BranchVerdict_BranchImpossibleEmptyCtx -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 psp) Base_dDiagnostics_dTc.C_TcErr_ImpossibleBranchEmptyCtx))
  | Elab_dCase.C_BranchVerdict_BranchOk -> ((Base_dCommon.v_bind (((((Elab_dCase.v_reflectScrutinee ec) (Elab_dTypes.v_ctxDepth dtb__1088)) refsIdx) ((Elab_dCase.v_ctorValueIn dtb__1088) dtb__1087)) scrutVal)) (fun (refs2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let refinedExpected = (((Elab_dTypes.v_refineValue refs2) Core_dTerm.v_defaultFuel) expected) in (let branchCtx2 = ((Elab_dTypes.v_ctxRefine dtb__1088) refs2) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) branchCtx2) ec) body) refinedExpected)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1091; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1092 } -> (let n = (B_dData_dList.v_length dtb__1089) in (let opaqueIdxs = ((((v_opaqueBranchIndices dtb__1092) branchCtx2) n) (Core_dTerm.v_binderPairs dtb__1089)) in (let bodyTerm1 = ((Elab_dMeta.v_wrapOpaqueUses opaqueIdxs) dtb__1091) in (let bodyTerm2 = (if (((Elab_dMeta.v_isOpaqueRuntimeTyIn dtb__1092) ctx) expected) then (Elab_dMeta.v_castErased bodyTerm1) else bodyTerm1) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Core_dTerm.f_CaseAlt_caseAltName = cname; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__1089; Core_dTerm.f_CaseAlt_caseAltBody = bodyTerm2 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1092 }))))))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__1093, dtb__1094) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1093 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1095; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1096 } -> (match dtb__1095 with
  | Frontend_dAst.C_Pat_PCon (dtb__1097, dtb__1098, dtb__1099) -> ((Base_dCommon.v_bind ((((((((((((v_elabConAltFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) mc7) mc8) dtb__1097) dtb__1098) (Frontend_dAst.v_nodeRefSpan dtb__1099)) dtb__1096)) (fun (p : (Core_dTerm.t_CaseAlt, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1100; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1101 } -> (((((((((((v_elabCaseAltsFuel (mc0 - 1)) mc1) mc2) dtb__1101) mc4) mc5) mc6) mc7) mc8) dtb__1094) (B_dData_dList.C_List__x58__x58_ (dtb__1100, mc10)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PVar (dtb__1102, dtb__1103) -> (((((((((((((v_elabCatchAllFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) mc8) dtb__1094) mc10) dtb__1096) dtb__1102) (Frontend_dAst.v_nodeRefSpan dtb__1103))
  | Frontend_dAst.C_Pat_PWild (dtb__1104) -> (((((((((((((v_elabCatchAllFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) mc8) dtb__1094) mc10) dtb__1096) "_") (Frontend_dAst.v_nodeRefSpan dtb__1104))
  | Frontend_dAst.C_Pat_PAs (dtb__1105, dtb__1106, dtb__1107) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1095)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PInt (dtb__1108, dtb__1109) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1095)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PStr (dtb__1110, dtb__1111) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1095)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PRecord (dtb__1112, dtb__1113, dtb__1114) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1095)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc10); B_dData_dTuple.f_Tuple2_t2_u1 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 135 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabCatchAllFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTy : Core_dTerm.t_Value) (_udd : Elab_dTypes.t_DtData) (_uidxs : Core_dTerm.t_Value B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (pname : string) (psp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let ctx2 = (if (pname = "_") then ctx else (((Elab_dTypes.v_ctxBindValue pname) scrutTy) ctx)) in (if (Elab_dMeta.v_nonEmpty rest) then ((Base_dDiagnostics_dTc.v_tcErr0 psp) Base_dDiagnostics_dTc.C_TcErr_CatchAllNotLast) else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1115; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1116 } -> (let binds = (if (pname = "_") then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_Binder_binderName = pname; Core_dTerm.f_Binder_binderRig = ((Elab_dMeta.v_rigOfLinearValue ec) scrutTy); Core_dTerm.f_Binder_binderSpan = ((Base_dSource.v_spanAtName pname) psp) }, B_dData_dList.C_List_Nil))) in (let bindsRig = ((Elab_dMeta.v_rigOfLinearValue ec) scrutTy) in (let bodyTerm1 = (if (pname = "_") then dtb__1115 else (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1116) ctx) bindsRig) scrutTy) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1115) else dtb__1115)) in (let bodyTerm2 = (if (((Elab_dMeta.v_isOpaqueRuntimeTyIn dtb__1116) ctx) expected) then (Elab_dMeta.v_castErased bodyTerm1) else bodyTerm1) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = ""; Core_dTerm.f_CaseAlt_caseAltBinders = binds; Core_dTerm.f_CaseAlt_caseAltBody = bodyTerm2 }, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1116 }))))))
  | _ -> failwith "DT: impossible branch"
)))))))
# 325 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) scrut)) (fun (ps : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match ps with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1117; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1118; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1119 } -> (if (((v_natLitCaseFast dtb__1119) dtb__1118) alts) then ((Base_dCommon.v_step ((Elab_dCase.v_checkCaseAltsFlat dtb__1119) alts)) (fun (_u : int) (ec3 : Elab_dTypes.t_Ec) -> ((((((((((v_checkNatLitCaseFuel (fuel - 1)) globals) ctx) ec3) (v_natToIntTerm dtb__1117)) dtb__1117) v_natTyValue) alts) expected) sp))) else ((Base_dCommon.v_bind ((((v_resolveOverAlts dtb__1119) ctx) dtb__1118) alts)) (fun (q : ((Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1120; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1121 } -> (let caseFuel = (((B_dClass_dOrd.v_max B_dData_dInt.v_Ord_u771918f7a616b309_uInt) (fuel - 1)) (Elab_dCoverage.v_coverageFuelFor ((B_dData_dList.v_map (fun (alt : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf (Obj.magic alt)), B_dData_dList.C_List_Nil)))) dtb__1120))) in ((Base_dCommon.v_bind (((((v_recordAltBindings (bi_natFromInt 1024)) ctx) dtb__1118) dtb__1120) dtb__1121)) (fun (ec2b : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_step ((Elab_dCase.v_checkCaseAltsFlat ec2b) dtb__1120)) (fun (_u : int) (ec3 : Elab_dTypes.t_Ec) -> (if (if ((v_isNatTy ec3) dtb__1118) then (v_allPIntAlts dtb__1120) else false) then (let missing = (if (v_hasPIntZero dtb__1120) then Base_dIntrinsics.v_natSuccCtor else Base_dIntrinsics.v_natZeroCtor) in (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive ((Frontend_dAst.v_ctorDisplayName missing)))) (Frontend_dAst.v_ctorDisplayName missing))) else (if (if (v_needsMatrixCase dtb__1120) then true else (if ((v_isNatTy ec3) dtb__1118) then (v_hasPIntPat dtb__1120) else false)) then ((((((((v_checkCaseMatrixFuel caseFuel) globals) ctx) ec3) scrut) dtb__1120) expected) sp) else (((((((((v_checkCaseFamFuel caseFuel) globals) ctx) ec3) dtb__1117) dtb__1118) dtb__1120) expected) sp))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 434 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseMatrixFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let name = ("nd_scrut" ^ (string_of_int (Elab_dTypes.v_ctxDepth ctx))) in (let clauses = ((B_dData_dList.v_map (fun (alt : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf (Obj.magic alt)), B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic alt)) })) alts) in (let table = (Elab_dMeta.v_ctorFamilyTable ec) in ((Base_dCommon.v_bind (((Elab_dMatch.v_multiToCaseExpr table) clauses) name)) (fun (bodyExpr : Frontend_dAst.t_Expr) -> ((((Elab_dCoverage.v_improveExhaustive table) (fun (_u : int) -> (Elab_dMatch.v_matrixOf clauses))) sp) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ELet ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (name, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (scrut)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef sp) }, B_dData_dList.C_List_Nil)), bodyExpr, false, (Frontend_dAst.v_detachedNodeRef sp)))) expected)))))))))
# 445 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseFamFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (scrutTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) scrutTy) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VNeutral (dtb__1122) -> (match dtb__1122 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1123, dtb__1124) -> (if (if (Base_dIntrinsics.v_isBoolCanonical dtb__1123) then ((B_dData_dList.v_length dtb__1124) = 0) else false) then ((((((((v_checkBoolCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) alts) expected) sp) else (if (dtb__1123 = Base_dIntrinsics.v_intTypeName) then (((((((((v_checkLitCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) Base_dIntrinsics.v_intTypeName) alts) expected) sp) else (if (dtb__1123 = Base_dIntrinsics.v_strTypeName) then (((((((((v_checkLitCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) Base_dIntrinsics.v_strTypeName) alts) expected) sp) else (((((((((((v_checkCaseOfFuel (fuel - 1)) globals) ctx) ec) scrutTerm) scrutTy) dtb__1123) dtb__1124) alts) expected) sp))))
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NotInductiveFamily)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NotInductiveFamily)
))))
# 455 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkBoolCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((((v_boolAltFuel (fuel - 1)) globals) ctx) ec) alts) Base_dIntrinsics.v_boolTrueCtor) expected) sp)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1125; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1126; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1127 } -> (match dtb__1126 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1128) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (scrutTerm, dtb__1125, dtb__1128)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1127 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_boolAltFuel (fuel - 1)) globals) ctx) dtb__1127) alts) Base_dIntrinsics.v_boolFalseCtor) expected) sp)) (fun (q : (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1129; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1130; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1131 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (scrutTerm, dtb__1125, dtb__1129)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1131 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 475 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_boolAltFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (target : string) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (((((((((v_boolAltGoFuel (fuel - 1)) globals) ctx) ec) alts) target) expected) sp) B_dData_dMaybe.C_Maybe_Nothing)))
# 482 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_boolAltGoFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : string) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dSource.t_Span) (mc8 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1132, dtb__1133) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1132 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1134; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1135 } -> (match dtb__1134 with
  | Frontend_dAst.C_Pat_PCon (dtb__1136, dtb__1137, dtb__1138) -> (if (dtb__1136 = mc5) then ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1135) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1139; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1140 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1139; B_dData_dTuple.f_Tuple3_t3_u1 = mc8; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1140 }))
  | _ -> failwith "DT: impossible branch"
))) else (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1133) mc5) mc6) mc7) mc8))
  | Frontend_dAst.C_Pat_PVar (dtb__1141, dtb__1142) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1135) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1143; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1144 } -> (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) dtb__1144) dtb__1133) mc5) mc6) mc7) (B_dData_dMaybe.C_Maybe_Just (dtb__1143)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1145) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1135) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1146; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1147 } -> (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) dtb__1147) dtb__1133) mc5) mc6) mc7) (B_dData_dMaybe.C_Maybe_Just (dtb__1146)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1148, dtb__1149, dtb__1150) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1134)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PInt (dtb__1151, dtb__1152) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1134)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PStr (dtb__1153, dtb__1154) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1134)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1155, dtb__1156, dtb__1157) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1134)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match mc8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1158) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1158; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 mc7) (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive ((Frontend_dAst.v_ctorDisplayName mc5)))) (Frontend_dAst.v_ctorDisplayName mc5))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 529 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((((((v_checkLitAltsFuel (fuel - 1)) globals) ctx) ec) scrutTerm) tyName) alts) expected) sp)) (fun (p : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1159; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1160; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1161 } -> (match (Elab_dCoverage.v_specializationCover dtb__1160) with
  | Elab_dCoverage.C_CoverVerdict_CoverMissing -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseNeedsFallback))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1159; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1161 }))
)
  | _ -> failwith "DT: impossible branch"
)))))
# 545 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Term) (mc5 : string) (mc6 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Core_dTerm.t_Value) (mc8 : Base_dSource.t_Span) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1162, dtb__1163) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1162 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1164; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1165 } -> (match dtb__1164 with
  | Frontend_dAst.C_Pat_PInt (dtb__1166, dtb__1167) -> (((((((((((v_litAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (Core_dTerm.C_Term_TInt (dtb__1166))) dtb__1165) dtb__1163) mc7) mc8)
  | Frontend_dAst.C_Pat_PStr (dtb__1168, dtb__1169) -> (((((((((((v_litAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (Core_dTerm.C_Term_TStr (dtb__1168))) dtb__1165) dtb__1163) mc7) mc8)
  | Frontend_dAst.C_Pat_PVar (dtb__1170, dtb__1171) -> ((Base_dCommon.v_bind (((((((((((v_checkLitBoundVarFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) dtb__1170) dtb__1165) mc7) ((Base_dSource.v_spanAtName dtb__1170) (Frontend_dAst.v_nodeRefSpan dtb__1171))) mc8)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1172; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1173 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1172; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1173 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1174) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1165) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1175; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1176 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1175; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1176 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1177, dtb__1178, dtb__1179) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1164)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PCon (dtb__1180, dtb__1181, dtb__1182) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1164)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1183, dtb__1184, dtb__1185) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1164)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TBool (false)), (Core_dTerm.C_Term_TInt (0)), (Core_dTerm.C_Term_TInt (0)))); B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 574 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_litAltStepFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (litTerm : Core_dTerm.t_Term) (body : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1186; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1187 } -> ((Base_dCommon.v_bind (((((((((v_checkLitAltsFuel (fuel - 1)) globals) ctx) dtb__1187) scrutTerm) tyName) rest) expected) sp)) (fun (q : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1188; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1189; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1190 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((Elab_dMeta.v_litEqName tyName))), scrutTerm, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)), litTerm, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)), dtb__1186, dtb__1188)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1189; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1190 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 591 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitBoundVarFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (name : string) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (binderSp : Base_dSource.t_Span) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (tyName, B_dData_dList.C_List_Nil))))) ctx) in (let rig = ((Elab_dMeta.v_piBinderRig false) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (tyName, B_dData_dList.C_List_Nil))))) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1191; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1192 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, dtb__1191)), scrutTerm, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1192 }))
  | _ -> failwith "DT: impossible branch"
)))))))
# 640 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (cmpTerm : Core_dTerm.t_Term) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((((((v_checkNatLitAltsFuel (fuel - 1)) globals) ctx) ec) cmpTerm) bindTerm) binderTy) alts) expected) sp)) (fun (p : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1193; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1194; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1195 } -> (match (Elab_dCoverage.v_specializationCover dtb__1194) with
  | Elab_dCoverage.C_CoverVerdict_CoverMissing -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseNeedsFallback))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1193; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1195 }))
)
  | _ -> failwith "DT: impossible branch"
)))))
# 654 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Term) (mc5 : Core_dTerm.t_Term) (mc6 : Core_dTerm.t_Value) (mc7 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc8 : Core_dTerm.t_Value) (mc9 : Base_dSource.t_Span) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1196, dtb__1197) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1196 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1198; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1199 } -> (match dtb__1198 with
  | Frontend_dAst.C_Pat_PInt (dtb__1200, dtb__1201) -> ((((((((((((v_natLitAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (Core_dTerm.C_Term_TInt (dtb__1200))) dtb__1199) dtb__1197) mc8) mc9)
  | Frontend_dAst.C_Pat_PVar (dtb__1202, dtb__1203) -> ((Base_dCommon.v_bind (((((((((((v_checkNatLitBoundVarFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) dtb__1202) dtb__1199) mc8) ((Base_dSource.v_spanAtName dtb__1202) (Frontend_dAst.v_nodeRefSpan dtb__1203))) mc9)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1204; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1205 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1204; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1205 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1206) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1199) mc8)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1207; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1208 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1207; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1208 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1209, dtb__1210, dtb__1211) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1198)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PCon (dtb__1212, dtb__1213, dtb__1214) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1198)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PStr (dtb__1215, dtb__1216) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1198)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1217, dtb__1218, dtb__1219) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1198)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TBool (false)), (Core_dTerm.C_Term_TInt (0)), (Core_dTerm.C_Term_TInt (0)))); B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 682 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_natLitAltStepFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (cmpTerm : Core_dTerm.t_Term) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (litTerm : Core_dTerm.t_Term) (body : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1220; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1221 } -> ((Base_dCommon.v_bind ((((((((((v_checkNatLitAltsFuel (fuel - 1)) globals) ctx) dtb__1221) cmpTerm) bindTerm) binderTy) rest) expected) sp)) (fun (q : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1222; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1223; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1224 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("bi_eq_int")), cmpTerm, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)), litTerm, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)), dtb__1220, dtb__1222)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1223; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1224 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 698 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitBoundVarFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (name : string) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (binderSp : Base_dSource.t_Span) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) binderTy) ctx) in (let rig = ((Elab_dMeta.v_piBinderRig false) binderTy) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1225; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1226 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, dtb__1225)), bindTerm, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1226 }))
  | _ -> failwith "DT: impossible branch"
)))))))
# 712 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseOfFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (scrutTy : Core_dTerm.t_Value) (fam : string) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dMeta.v_dtDataLookupEc ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NotInductiveFamily)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1227) -> ((Base_dCommon.v_bind (((((((((((v_elabCaseAltsFuel (fuel - 1)) globals) ctx) ec) scrutTy) dtb__1227) idxs) ((Elab_dTypes.v_evalCtx ctx) scrutTerm)) expected) alts) B_dData_dList.C_List_Nil)) (fun (p : (Core_dTerm.t_CaseAlt B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1228; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1229 } -> (((((((((Elab_dCase.v_checkCaseDone dtb__1229) ctx) dtb__1227) idxs) alts) expected) sp) scrutTerm) dtb__1228)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 728 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferCaseEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let pmeta = (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) in (match pmeta with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1230; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1231 } -> (let metaTy = ((Elab_dTypes.v_evalCtx ctx) dtb__1230) in ((Base_dCommon.v_bind ((((((((v_checkCaseFuel (fuel - 1)) globals) ctx) dtb__1231) scrut) alts) metaTy) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1232; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1233 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1232; B_dData_dTuple.f_Tuple3_t3_u1 = metaTy; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1233 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
# 748 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCondBoolFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (c : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) c) Elab_dPrelude.v_boolTyValue) with
  | Base_dDiag.C_Check_OkC (dtb__1234) -> (Base_dDiag.C_Check_OkC (dtb__1234))
  | Base_dDiag.C_Check_ErrC (dtb__1235) -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) c)) (fun (pc : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pc with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1236; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1237; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1238 } -> (if (Elab_dMeta.v_isBoolType dtb__1237) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1236; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1238 })) else ((Elab_dTypes.v_errAt sp) (String.concat "" ["if condition must be "; Base_dIntrinsics.v_boolTypeName; " (got "; ((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__1237); ")"])))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 1073 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_handleInferCandidate = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (candidate : t_HandleCandidate) -> ((Base_dCommon.v_bind (((((v_handleCandidateCall globals) ec) expr) (Frontend_dAst.v_exprRef expr)) candidate)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr))))
# 1080 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_handleCheckCandidate = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (candidate : t_HandleCandidate) -> ((Base_dCommon.v_bind (((((v_handleCandidateCall globals) ec) expr) (Frontend_dAst.v_exprRef expr)) candidate)) (fun (callExpr : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr) expected))))
# 1086 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1239) -> ((v_firstSuccessElseFirstError (((((v_handleInferCandidate fuel) globals) ctx) ec) expr)) v_handleCandidatesHeadFirst)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut6 = (v_performOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1240) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_listLitElems expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1241) -> ((Base_dCommon.v_bind ((((v_expandListLit ec) Base_dIntrinsics.v_listFamilyName) dtb__1241) (Frontend_dAst.v_exprSpan expr))) (fun (e2 : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) e2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCore fuel) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1242) -> (match dtb__1242 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1243; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1244 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1243)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1245; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1246; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1247 } -> ((Base_dCommon.v_bind (((((v_performCallExpr globals) dtb__1247) dtb__1246) dtb__1243) (Frontend_dAst.v_exprSpan expr))) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1247) callExpr)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1110 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCore = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (v_doMarkerHead expr) then (match (v_decodeDoBlock expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1248) -> ((Base_dCommon.v_bind (((((v_inferDoBlockFuel (fuel - 1)) globals) ctx) ec) dtb__1248)) (fun (r : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1249) -> (Base_dDiag.C_Check_OkC (dtb__1249))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) (v_doChainFallback dtb__1248))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
) else (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) expr))))
# 1128 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCorePlain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (((((v_inferEFuelCorePlainGo fuel) globals) ctx) ec) expr)))
# 1132 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCorePlainGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut5 = expr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EInterp (dtb__1250, dtb__1251) -> (Base_dDiag.v_icInternal "unreordered infix/paren in elaboration")
  | Frontend_dAst.C_Expr_EDo (dtb__1252, dtb__1253) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1253)) Base_dDiagnostics_dTc.C_TcErr_DoUnsupported)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1254, dtb__1255, dtb__1256) -> (((((((v_elabERecUpdateFuel (fuel - 1)) globals) ctx) ec) dtb__1254) dtb__1255) (Frontend_dAst.v_nodeRefSpan dtb__1256))
  | Frontend_dAst.C_Expr_ERecord (dtb__1257, dtb__1258, dtb__1259) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1259)) Base_dDiagnostics_dTc.C_TcErr_RecordsUnsupported)
  | Frontend_dAst.C_Expr_EField (dtb__1260, dtb__1261, dtb__1262) -> (((((((v_elabEFieldFuel (fuel - 1)) globals) ctx) ec) dtb__1260) dtb__1261) (Frontend_dAst.v_nodeRefSpan dtb__1262))
  | Frontend_dAst.C_Expr_ECase (dtb__1263, dtb__1264, dtb__1265) -> (((((((v_inferCaseEFuel (fuel - 1)) globals) ctx) ec) dtb__1263) (v_altsToPairs dtb__1264)) (Frontend_dAst.v_nodeRefSpan dtb__1265))
  | Frontend_dAst.C_Expr_ELet (dtb__1266, dtb__1267, dtb__1268, dtb__1269) -> ((((((((v_inferLetFuel (fuel - 1)) globals) ctx) ec) dtb__1266) dtb__1267) dtb__1268) (Frontend_dAst.v_nodeRefSpan dtb__1269))
  | Frontend_dAst.C_Expr_EIf (dtb__1270, dtb__1271, dtb__1272, dtb__1273) -> ((Base_dCommon.v_bind ((((((v_checkCondBoolFuel (fuel - 1)) globals) ctx) ec) dtb__1270) (Frontend_dAst.v_nodeRefSpan dtb__1273))) (fun (pc : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1274; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1275 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1275) dtb__1271)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1276; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1277; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1278 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1278) dtb__1272)) (fun (pe : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pe with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1279; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1280; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1281 } -> (if (if ((v_isIntTy dtb__1281) dtb__1277) then ((v_isNatTy dtb__1281) dtb__1280) else false) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1274, dtb__1276, (v_natToIntTerm dtb__1279))); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1277; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1281 })) else (if (if ((v_isNatTy dtb__1281) dtb__1277) then ((v_isIntTy dtb__1281) dtb__1280) else false) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1274, (v_natToIntTerm dtb__1276), dtb__1279)); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1281 })) else ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1281) (Elab_dTypes.v_ctxDepth ctx)) dtb__1277) dtb__1280)) (fun (ec4 : Elab_dTypes.t_Ec) -> (let branchOpaque = (((Elab_dMeta.v_isOpaqueRuntimeTyIn ec4) ctx) dtb__1277) in (let tTerm2 = (if branchOpaque then (Elab_dMeta.v_castErased dtb__1276) else dtb__1276) in (let eTerm2 = (if branchOpaque then (Elab_dMeta.v_castErased dtb__1279) else dtb__1279) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1274, tTerm2, eTerm2)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1277; B_dData_dTuple.f_Tuple3_t3_u2 = ec4 })))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_ELam (dtb__1282, dtb__1283, dtb__1284) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1284)) Base_dDiagnostics_dTc.C_TcErr_LambdaNoSignature)
  | Frontend_dAst.C_Expr_EApp (dtb__1285, dtb__1286, dtb__1287) -> (match dtb__1285 with
  | Frontend_dAst.C_Expr_EVar (dtb__1288, dtb__1289) -> (match dtb__1286 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1290, dtb__1291) -> (match dtb__1291 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1292, dtb__1293) -> (match dtb__1293 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut18 = (Frontend_dReserved.v_classify dtb__1288) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1294) -> (match dtb__1294 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1295, dtb__1296) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1287)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1295, (Frontend_dReserved.v_joinWithAt dtb__1296)))) dtb__1295) (Frontend_dReserved.v_joinWithAt dtb__1296))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1287)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsAscribe -> (((((((v_inferAnnFuel (fuel - 1)) globals) ctx) ec) dtb__1290) dtb__1292) (Frontend_dAst.v_nodeRefSpan dtb__1287))
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1288, dtb__1289))) (B_dData_dList.C_List__x58__x58_ (dtb__1290, (B_dData_dList.C_List__x58__x58_ (dtb__1292, B_dData_dList.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1287)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1288, dtb__1289))) (B_dData_dList.C_List__x58__x58_ (dtb__1290, (B_dData_dList.C_List__x58__x58_ (dtb__1292, B_dData_dList.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1287)) B_dData_dMaybe.C_Maybe_Nothing)
))
  | _ -> (let nd_uscrut17 = (Frontend_dReserved.v_classify dtb__1288) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1297) -> (match dtb__1297 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1298, dtb__1299) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1287)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1298, (Frontend_dReserved.v_joinWithAt dtb__1299)))) dtb__1298) (Frontend_dReserved.v_joinWithAt dtb__1299))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1287)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1288, dtb__1289))) dtb__1286) (Frontend_dAst.v_nodeRefSpan dtb__1287)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1288, dtb__1289))) dtb__1286) (Frontend_dAst.v_nodeRefSpan dtb__1287)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> (let nd_uscrut14 = (Frontend_dReserved.v_classify dtb__1288) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1300) -> (match dtb__1300 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1301, dtb__1302) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1287)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1301, (Frontend_dReserved.v_joinWithAt dtb__1302)))) dtb__1301) (Frontend_dReserved.v_joinWithAt dtb__1302))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1287)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1288, dtb__1289))) dtb__1286) (Frontend_dAst.v_nodeRefSpan dtb__1287)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1288, dtb__1289))) dtb__1286) (Frontend_dAst.v_nodeRefSpan dtb__1287)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> (let nd_uscrut11 = (Frontend_dReserved.v_classify dtb__1288) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1303) -> (match dtb__1303 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1304, dtb__1305) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1287)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1304, (Frontend_dReserved.v_joinWithAt dtb__1305)))) dtb__1304) (Frontend_dReserved.v_joinWithAt dtb__1305))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1287)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1288, dtb__1289))) dtb__1286) (Frontend_dAst.v_nodeRefSpan dtb__1287)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1288, dtb__1289))) dtb__1286) (Frontend_dAst.v_nodeRefSpan dtb__1287)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) dtb__1285) dtb__1286) (Frontend_dAst.v_nodeRefSpan dtb__1287)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | Frontend_dAst.C_Expr_EPi (dtb__1306, dtb__1307, dtb__1308, dtb__1309, dtb__1310, dtb__1311) -> ((((((((((v_inferPiFuel (fuel - 1)) globals) ctx) ec) dtb__1306) dtb__1307) dtb__1308) dtb__1309) dtb__1310) (Frontend_dAst.v_nodeRefSpan dtb__1311))
  | Frontend_dAst.C_Expr_EFloat (dtb__1312, dtb__1313) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TFloat (dtb__1312)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_floatTypeName, B_dData_dList.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EStr (dtb__1314, dtb__1315) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TStr (dtb__1314)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_strTypeName, B_dData_dList.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EInt (dtb__1316, dtb__1317) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TInt (dtb__1316)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_intTypeName, B_dData_dList.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EVar (dtb__1318, dtb__1319) -> (if (dtb__1318 = "Type") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType ((Core_dTerm.v_levelSucc Core_dTerm.v_levelZero))); B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let nd_uscrut8 = (Frontend_dReserved.v_classify dtb__1318) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1320) -> (match dtb__1320 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1321, dtb__1322) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1319)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1321, (Frontend_dReserved.v_joinWithAt dtb__1322)))) dtb__1321) (Frontend_dReserved.v_joinWithAt dtb__1322))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__1323, dtb__1324) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1319)) B_dData_dMaybe.C_Maybe_Nothing) dtb__1323) dtb__1324)) (fun (t : string) -> (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) t) (Frontend_dAst.v_nodeRefSpan dtb__1319))))
  | _ -> (if (Frontend_dReserved.v_isHoleName dtb__1318) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1319)) Base_dDiagnostics_dTc.C_TcErr_HoleNoExpectedType) else (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) dtb__1318) (Frontend_dAst.v_nodeRefSpan dtb__1319)))
)
  | _ -> (if (Frontend_dReserved.v_isHoleName dtb__1318) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1319)) Base_dDiagnostics_dTc.C_TcErr_HoleNoExpectedType) else (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) dtb__1318) (Frontend_dAst.v_nodeRefSpan dtb__1319)))
)))
  | _ -> failwith "DT: impossible branch"
))))
# 1402 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabEFieldFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (base : Frontend_dAst.t_Expr) (fname : string) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) base)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1325; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1326; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1327 } -> (match ((v_recordTypeOf dtb__1327) dtb__1326) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1328) -> ((Base_dCommon.v_bind ((((v_recordFieldPlan dtb__1327) dtb__1326) fname) sp)) (fun (plan : t_FieldAccessPlan) -> (let arity = (B_dData_dList.v_length ((plan).f_FieldAccessPlan_planData).Elab_dTypes.f_DtData_dtDataParams) in (let tele = ((B_dData_dList.v_drop arity) (Elab_dTypes.v_dtCtorTelescope (plan).f_FieldAccessPlan_planCtor)) in (let proj = (Core_dTerm.C_Term_TProj (dtb__1325, (Elab_dTypes.v_dtCtorName (plan).f_FieldAccessPlan_planCtor), tele, (arity + (plan).f_FieldAccessPlan_planField), (plan).f_FieldAccessPlan_planField)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = (plan).f_FieldAccessPlan_planType; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1327 })))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_hasFieldAccessFuel (fuel - 1)) globals) ctx) dtb__1327) dtb__1325) dtb__1326) fname) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 1428 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabERecUpdateFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (base : Frontend_dAst.t_Expr) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fields with
  | B_dData_dList.C_List_Nil -> ((Elab_dTypes.v_errAt sp) "record update needs at least one field")
  | _ -> (if (Elab_dRecords.v_hasDuplicateFieldNames fields) then ((Elab_dTypes.v_errAt sp) "duplicate field in record update") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) base)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1329; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1330; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1331 } -> ((Base_dCommon.v_bind ((((v_recordUpdatePlan dtb__1331) dtb__1330) fields) sp)) (fun (plan : t_UpdateAccessPlan) -> (let body = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Elab_dTypes.v_dtCtorName (plan).f_UpdateAccessPlan_upCtor), (Frontend_dAst.v_detachedNodeRef sp))), (plan).f_UpdateAccessPlan_upBodyArgs, (Frontend_dAst.v_detachedNodeRef sp))) in ((Base_dCommon.v_bind ((((((((((((v_elabConAltFuel (fuel - 1)) globals) ctx) dtb__1331) (plan).f_UpdateAccessPlan_upData) (plan).f_UpdateAccessPlan_upIdxs) ((Elab_dTypes.v_evalCtx ctx) dtb__1329)) dtb__1330) (Elab_dTypes.v_dtCtorName (plan).f_UpdateAccessPlan_upCtor)) ((v_recordFieldPats (plan).f_UpdateAccessPlan_upFieldCount) sp)) sp) body)) (fun (q : (Core_dTerm.t_CaseAlt, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1332; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1333 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TRecUpd (dtb__1329, (dtb__1332).Core_dTerm.f_CaseAlt_caseAltName, (Core_dTerm.v_binderPairs (dtb__1332).Core_dTerm.f_CaseAlt_caseAltBinders), (plan).f_UpdateAccessPlan_upFieldIndices, (dtb__1332).Core_dTerm.f_CaseAlt_caseAltBody)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1330; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1333 }))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))))
)))
# 1457 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAnnFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (value : Frontend_dAst.t_Expr) (ty : Frontend_dAst.t_Expr) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) ty)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1334; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1335; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1336 } -> (let tyVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1334) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1336) value) tyVal)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1337; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1338 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1337; B_dData_dTuple.f_Tuple3_t3_u1 = tyVal; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1338 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1475 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferPiFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (implicit : bool) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (dom : Frontend_dAst.t_Expr) (cod : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) dom)) (fun (pd : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pd with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1339; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1340; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1341 } -> (let domVal = ((Elab_dTypes.v_evalCtx ctx) dtb__1339) in (let isTypeDom = (Elab_dMeta.v_isTypeDomain domVal) in (let isLinDom = ((Elab_dMeta.v_isLinearType ec) domVal) in (let _ulvl = (Elab_dTypes.v_ctxDepth ctx) in (let ctx2 = (((Elab_dTypes.v_ctxBind name) dtb__1339) ctx) in (let badQty = (match qty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1346) -> (if implicit then true else isTypeDom)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) in (let badLinQty = (match qty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1345) -> (if (Frontend_dAst.v_qtyIsZero dtb__1345) then isLinDom else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) in (if badQty then (if implicit then (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_MultiplicityImplicit (name))) name) else (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_MultiplicityTypeDomain (name))) name)) else (if badLinQty then (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_LinearTypeNeedsOne (name))) name) else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx2) dtb__1341) cod)) (fun (pc : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pc with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1342; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1343; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1344 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TPi (name, implicit, (if isLinDom then Core_dTerm.C_Rig_Rig1 else (if implicit then ((Elab_dMeta.v_implicitBinderRig ec) domVal) else (((Elab_dMeta.v_rigOfQty false) isTypeDom) qty))), dtb__1339, dtb__1342)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType (((Core_dTerm.v_levelMax dtb__1340) dtb__1343))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1344 }))
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1539 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut8 = fn in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EVar (dtb__1347, dtb__1348) -> (if (dtb__1347 = "->") then (let nd_uscrut11 = args in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1349, dtb__1350) -> (match dtb__1350 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1351, dtb__1352) -> (match dtb__1352 with
  | B_dData_dList.C_List_Nil -> ((((((((((v_inferPiFuel (fuel - 1)) globals) ctx) ec) "_") false) B_dData_dMaybe.C_Maybe_Nothing) dtb__1349) dtb__1351) sp)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_InvalidArrowType)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_InvalidArrowType)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_InvalidArrowType)
)) else (if (dtb__1347 = "Type") then (let nd_uscrut11 = args in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1353, dtb__1354) -> (match dtb__1353 with
  | Frontend_dAst.C_Expr_EInt (dtb__1355, dtb__1356) -> (match dtb__1354 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1355 < 0) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1356)) Base_dDiagnostics_dTc.C_TcErr_UniverseLevelNonNegative) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TType ((Core_dTerm.v_levelOfInt dtb__1355))); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType ((Core_dTerm.v_levelSucc (Core_dTerm.v_levelOfInt dtb__1355)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec })))
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1348)) Base_dDiagnostics_dTc.C_TcErr_TypeLevelArg)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1348)) Base_dDiagnostics_dTc.C_TcErr_TypeLevelArg)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1348)) Base_dDiagnostics_dTc.C_TcErr_TypeLevelArg)
)) else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1357, dtb__1358) -> (if (Elab_dTerm_dSupport.v_isFieldSelectorName dtb__1357) then ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint) else (if (Frontend_dReserved.v_isOverCtorName dtb__1357) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1358)) B_dData_dMaybe.C_Maybe_Nothing) (Frontend_dReserved.v_overCtorShort dtb__1357)) (Frontend_dReserved.v_overCtorTargets dtb__1357))) (fun (t : string) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1358))) args) sp) hint))) else (match ((Elab_dTypes.v_ctxLookup dtb__1357) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1359) -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) dtb__1357) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1360) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__1360))) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1361; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1362; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1363 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1363) (Core_dTerm.C_Term_TGlobal (dtb__1357))) dtb__1361)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1362; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1363 }))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup dtb__1357) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1364) -> (if (((v_skipArithSpecForHint ec) dtb__1357) hint) then ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1364)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1365; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1366; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1367 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1367) (Core_dTerm.C_Term_TGlobal (dtb__1357))) dtb__1365)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1366; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1367 }))
  | _ -> failwith "DT: impossible branch"
))) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1357) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1368) -> (Base_dDiag.C_Check_OkC (dtb__1368))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1364)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1369; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1370; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1371 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1371) (Core_dTerm.C_Term_TGlobal (dtb__1357))) dtb__1369)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1370; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1371 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1357) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1372) -> (Base_dDiag.C_Check_OkC (dtb__1372))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__1358)) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__1357))) dtb__1357)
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
  | Frontend_dAst.C_Expr_EVar (dtb__1373, dtb__1374) -> (if (Elab_dTerm_dSupport.v_isFieldSelectorName dtb__1373) then ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint) else (if (Frontend_dReserved.v_isOverCtorName dtb__1373) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1374)) B_dData_dMaybe.C_Maybe_Nothing) (Frontend_dReserved.v_overCtorShort dtb__1373)) (Frontend_dReserved.v_overCtorTargets dtb__1373))) (fun (t : string) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1374))) args) sp) hint))) else (match ((Elab_dTypes.v_ctxLookup dtb__1373) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1375) -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) dtb__1373) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1376) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__1376))) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1377; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1378; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1379 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1379) (Core_dTerm.C_Term_TGlobal (dtb__1373))) dtb__1377)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1378; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1379 }))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup dtb__1373) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1380) -> (if (((v_skipArithSpecForHint ec) dtb__1373) hint) then ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1380)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1381; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1382; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1383 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1383) (Core_dTerm.C_Term_TGlobal (dtb__1373))) dtb__1381)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1382; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1383 }))
  | _ -> failwith "DT: impossible branch"
))) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1373) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1384) -> (Base_dDiag.C_Check_OkC (dtb__1384))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1380)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1385; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1386; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1387 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1387) (Core_dTerm.C_Term_TGlobal (dtb__1373))) dtb__1385)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1386; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1387 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1373) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1388) -> (Base_dDiag.C_Check_OkC (dtb__1388))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__1374)) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__1373))) dtb__1373)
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
and v_inferAppGeneralFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1389, dtb__1390) -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1389) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1391) -> (Base_dDiag.C_Check_OkC (dtb__1391))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
)))
# 1627 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppGeneralGoFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) fn)) (fun (pf : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pf with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1392; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1393; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1394 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) dtb__1394) dtb__1393) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1395; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1396; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1397 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1397) dtb__1392) dtb__1395)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1396; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1397 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 1643 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferArgsFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((((v_inferArgsGo 64) globals) ctx) ec) ty) args) sp) hint)))
# 1808 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferArgsGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let forced = ((Elab_dTypes.v_forceVal ec) ty) in (match forced with
  | Core_dTerm.C_Value_VPi (dtb__1398, dtb__1399, dtb__1400, dtb__1401, dtb__1402) -> (if dtb__1399 then (if ((Elab_dDict.v_isDictDomain ec) dtb__1401) then (if ((Elab_dDict.v_dictArgUnsolvedMeta ec) dtb__1401) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec) dtb__1401) dtb__1402) args) sp) hint) else ((Base_dCommon.v_bind (((((((v_constrainDictDomFuel (fuel - 1)) globals) ec) ctx) dtb__1401) args) sp)) (fun (ec0 : Elab_dTypes.t_Ec) -> (let nd_uscrut15 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec0) ((Elab_dTypes.v_forceVal ec0) dtb__1401)) sp) in (match nd_uscrut15 with
  | Base_dDiag.C_Check_ErrC (dtb__1403) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec0)) ((Elab_dTypes.v_forceVal ec0) dtb__1401)) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec0) dtb__1401) dtb__1402) args) sp) hint) else (if ((Elab_dDict.v_isRigidDictArg ec0) ((Elab_dTypes.v_forceVal ec0) dtb__1401)) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec0) dtb__1401) dtb__1402) args) sp) hint) else (Base_dDiag.C_Check_ErrC (dtb__1403))))
  | Base_dDiag.C_Check_OkC (dtb__1404) -> (match dtb__1404 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1405; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1406 } -> (let ty2 = ((Core_dEval.v_applyClosure dtb__1402) ((Elab_dTypes.v_evalCtx ctx) dtb__1405)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1406) ty2) args) sp) hint)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1407; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1408; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1409 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1405; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, dtb__1407)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1408; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1409 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))) else (if ((Elab_dDict.v_isMemberDomain ec) dtb__1401) then (match ((((Elab_dDict.v_memberLookup 64) (Elab_dTypes.v_ctxDepth ctx)) ec) dtb__1401) with
  | Elab_dDict.C_MemberLookup_MemberFound (dtb__1410, dtb__1411) -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1411) ((Core_dEval.v_applyClosure dtb__1402) dtb__1410)) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1412; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1413; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1414 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote (Elab_dTypes.v_ctxDepth ctx)) dtb__1410); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1412)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1413; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1414 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Elab_dDict.C_MemberLookup_MemberAbsent -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_NoInstanceFound ("row membership"))) "row membership")
  | Elab_dDict.C_MemberLookup_MemberAmbiguous (dtb__1415) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1416; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1417 } -> (let ec2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1417) Elab_dTypes.C_ConstraintKind_CkRow) m) dtb__1401) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ec2) ((Core_dEval.v_applyClosure dtb__1402) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1416))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1418; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1419; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1420 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1416; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1418)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1419; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1420 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | Elab_dDict.C_MemberLookup_MemberStuck -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1421; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1422 } -> (let ec2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1422) Elab_dTypes.C_ConstraintKind_CkRow) m) dtb__1401) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ec2) ((Core_dEval.v_applyClosure dtb__1402) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1421))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1423; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1424; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1425 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1421; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1423)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1424; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1425 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) else (if (((Elab_dMeta.v_isImplicitDomain ctx) ec) dtb__1401) then (if ((Elab_dMeta.v_isStringImplicitDomain ec) dtb__1401) then (match args with
  | B_dData_dList.C_List__x58__x58_ (dtb__1426, dtb__1427) -> (match (v_instArgOperand dtb__1426) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1428) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1428) dtb__1401)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1429; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1430 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1430) ((Core_dEval.v_applyClosure dtb__1402) ((Elab_dTypes.v_evalCtx ctx) dtb__1429))) dtb__1427) sp) hint)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1431; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1432; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1433 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1429; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1400 }, dtb__1431)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1432; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1433 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1434; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1435 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1435) ((Core_dEval.v_applyClosure dtb__1402) ((Elab_dTypes.v_evalCtx ctx) dtb__1434))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1436; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1437; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1438 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1434; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1400 }, dtb__1436)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1437; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1438 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1439; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1440 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1440) ((Core_dEval.v_applyClosure dtb__1402) ((Elab_dTypes.v_evalCtx ctx) dtb__1439))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1441; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1442; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1443 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1439; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1400 }, dtb__1441)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1442; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1443 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1444; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1445 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1445) ((Core_dEval.v_applyClosure dtb__1402) ((Elab_dTypes.v_evalCtx ctx) dtb__1444))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1446; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1447; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1448 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1444; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1400 }, dtb__1446)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1447; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1448 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)) else ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_ImplicitParamKind)))) else (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | B_dData_dList.C_List__x58__x58_ (dtb__1449, dtb__1450) -> (let ec0 = (match hint with
  | B_dData_dMaybe.C_Maybe_Nothing -> ec
  | B_dData_dMaybe.C_Maybe_Just (dtb__1456) -> (if (((((v_remainingExplicitPis 64) ctx) ec) forced) = (B_dData_dList.v_length args)) then (match ((((v_tryUseHint ctx) dtb__1456) ec) forced) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ec
  | B_dData_dMaybe.C_Maybe_Just (dtb__1457) -> dtb__1457
  | _ -> failwith "DT: impossible branch"
) else ec)
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain ec0) sp) dtb__1398) dtb__1400) dtb__1401)) (fun (argRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind (((v_expandArgListLit ec0) dtb__1401) dtb__1449)) (fun (a2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec0) a2) dtb__1401)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1451; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1452 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1452) ((Core_dEval.v_applyClosure dtb__1402) ((Elab_dTypes.v_evalCtx ctx) dtb__1451))) dtb__1450) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1453; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1454; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1455 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1451; B_dData_dTuple.f_Tuple2_t2_u1 = argRig }, dtb__1453)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1454; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1455 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | B_dData_dList.C_List__x58__x58_ (dtb__1458, dtb__1459) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_exprSpan dtb__1458)) Base_dDiagnostics_dTc.C_TcErr_TooManyArgs)
  | _ -> failwith "DT: impossible branch"
)
))))
# 1948 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_deferDictBinderFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1460; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1461 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ((((((Elab_dTypes.v_ecAddConstraint dtb__1461) Elab_dTypes.C_ConstraintKind_CkDict) m) ((Elab_dTypes.v_forceVal dtb__1461) dom)) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx))) ((Core_dEval.v_applyClosure clo) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1460))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1462; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1463; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1464 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1460; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, dtb__1462)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1463; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1464 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
# 1966 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_constrainDictDomFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (dom : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dDict.v_dictClassArg ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ec))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1465) -> (match ((Elab_dDict.v_dictArgKind ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ec))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1466) -> (let nd_uscrut11 = dtb__1465 in (match nd_uscrut11 with
  | Core_dTerm.C_Value_VMeta (dtb__1467, dtb__1468) -> (match dtb__1468 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1465) dtb__1466) args) sp)) (fun (ecProbe : Elab_dTypes.t_Ec) -> (match ((Core_dTerm.v_metaLookup dtb__1467) (Elab_dTypes.v_ecSolTbl ecProbe)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1469) -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) dtb__1467) B_dData_dList.C_List_Nil) dtb__1469) with
  | Base_dDiag.C_Check_OkC (dtb__1470) -> (Base_dDiag.C_Check_OkC (((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__1470))))
  | Base_dDiag.C_Check_ErrC (dtb__1471) -> (Base_dDiag.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1465) dtb__1466) args) sp)
)
  | _ -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1465) dtb__1466) args) sp)
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1994 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_constrainDictDomGoKFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (argTy : Core_dTerm.t_Value) (argKind : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (ec))
  | B_dData_dList.C_List__x58__x58_ (dtb__1472, dtb__1473) -> (let nd_uscrut11 = (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1472) in (match nd_uscrut11 with
  | Base_dDiag.C_Check_OkC (dtb__1474) -> (match dtb__1474 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1475; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1476; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1477 } -> (let forced = ((Elab_dTypes.v_forceVal dtb__1477) dtb__1476) in (if (Core_dTerm.v_isTypeValue forced) then ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1477) ctx) argTy) argKind) dtb__1473) sp) else (if (((((Elab_dDict.v_argHeadMatchesKind globals) dtb__1477) ctx) forced) argKind) then (match ((((Elab_dMeta.v_convEc dtb__1477) (Elab_dTypes.v_ctxDepth ctx)) argTy) (Elab_dDict.v_neutralHeadOrSelf forced)) with
  | Base_dDiag.C_Check_OkC (dtb__1478) -> (Base_dDiag.C_Check_OkC (dtb__1478))
  | Base_dDiag.C_Check_ErrC (dtb__1479) -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1477) ctx) argTy) argKind) dtb__1473) sp)
  | _ -> failwith "DT: impossible branch"
) else ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1477) ctx) argTy) argKind) dtb__1473) sp))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__1480) -> (Base_dDiag.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 2129 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithCheckFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((v_arithOpNameOf ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1481) -> ((((((((v_specializeArithCheckOpFuel (fuel - 1)) globals) ctx) ec) dtb__1481) args) expected) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))
# 2139 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithCheckOpFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut8 = args in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1482, dtb__1483) -> (match dtb__1483 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1484, dtb__1485) -> (match dtb__1485 with
  | B_dData_dList.C_List_Nil -> (if ((v_isNatTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1482) v_natTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1486; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1487 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1487) dtb__1484) v_natTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1488; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1489 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_natApp2 sp) op) dtb__1486) dtb__1488); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1489 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if ((v_isIntTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1482) v_intTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1490; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1491 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1491) dtb__1484) v_intTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1492; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1493 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_intApp2 sp) op) dtb__1490) dtb__1492); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1493 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if ((v_isFloatTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1482) v_floatTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1494; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1495 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1495) dtb__1484) v_floatTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1496; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1497 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_floatApp2 sp) op) dtb__1494) dtb__1496); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1497 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))))
# 2185 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((v_arithOpNameOf ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1498) -> (((((((v_specializeArithAppOpFuel (fuel - 1)) globals) ctx) ec) dtb__1498) args) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))
# 2195 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithAppOpFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1499, dtb__1500) -> (match dtb__1500 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1501, dtb__1502) -> (match dtb__1502 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1499)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1503; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1504; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1505 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1505) dtb__1501)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1506; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1507; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1508 } -> (if (if ((v_isNatTy dtb__1508) dtb__1504) then ((v_isNatTy dtb__1508) dtb__1507) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_natApp2 sp) op) dtb__1503) dtb__1506); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1508 })))) else (if (if ((v_isIntTy dtb__1508) dtb__1504) then ((v_isIntTy dtb__1508) dtb__1507) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_intApp2 sp) op) dtb__1503) dtb__1506); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1508 })))) else (if (if ((v_isFloatTy dtb__1508) dtb__1504) then ((v_isFloatTy dtb__1508) dtb__1507) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_floatApp2 sp) op) dtb__1503) dtb__1506); B_dData_dTuple.f_Tuple3_t3_u1 = v_floatTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1508 })))) else (if (if ((v_isNatTy dtb__1508) dtb__1504) then ((v_isIntTy dtb__1508) dtb__1507) else false) then (match (v_isEIntExpr dtb__1501) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1509) -> ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_exprSpan dtb__1501)) dtb__1509)) (fun (bNat : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_natApp2 sp) op) dtb__1503) bNat); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1508 }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_intApp2 sp) op) (v_natToIntTerm dtb__1503)) dtb__1506); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1508 }))))
  | _ -> failwith "DT: impossible branch"
) else (if (if ((v_isIntTy dtb__1508) dtb__1504) then ((v_isNatTy dtb__1508) dtb__1507) else false) then (match (v_isEIntExpr dtb__1499) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1510) -> ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_exprSpan dtb__1499)) dtb__1510)) (fun (aNat : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_natApp2 sp) op) aNat) dtb__1506); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1508 }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_intApp2 sp) op) dtb__1503) (v_natToIntTerm dtb__1506)); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1508 }))))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))))
# 2231 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = (v_handleOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_performOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1511) -> ((Base_dObs.v_obsCheck "vuna.elab.term.infer") (fun (_u : int) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1512) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_listLitElems expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1513) -> ((Base_dCommon.v_bind ((((v_expandListLit ec) ((v_listLitFamily ec) ((Elab_dTypes.v_forceVal ec) expected))) dtb__1513) (Frontend_dAst.v_exprSpan expr))) (fun (e2 : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) e2) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dObs.v_obsDefCheckAt 3) "vuna.elab.term.core") (v_exprFormName expr)) (fun (_u : int) -> ((((((v_checkEFuelNoRow fuel) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1514) -> (match dtb__1514 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1515; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1516; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1517 } -> ((v_firstSuccessElseFirstError ((((((v_handleCheckCandidate fuel) globals) ctx) ec) expr) expected)) (v_handleCandidateOrder (v_isSimpleComp dtb__1515)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 2284 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRow = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (v_doMarkerHead expr) then (match (v_decodeDoBlock expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1518) -> ((Base_dCommon.v_bind ((((((v_checkDoBlockFuel (fuel - 1)) globals) ctx) ec) dtb__1518) expected)) (fun (r : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1519) -> (Base_dDiag.C_Check_OkC (dtb__1519))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) (v_doChainFallback dtb__1518)) expected)
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
) else ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) expr) expected))))
# 2375 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_overValueAppArgMatches = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arg : Frontend_dAst.t_Expr) (target : string) -> (let nd_uscrut6 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1520) -> (match dtb__1520 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__1521) -> ((((((v_argMatchesAgainst fuel) globals) ctx) ec) arg) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (dtb__1521).Elab_dTypes.f_DtCtor_dtCtorType))
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__1522) -> ((((((v_argMatchesAgainst fuel) globals) ctx) ec) arg) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1522))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiag.C_Check_OkC (false))
)))
# 2384 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_argMatchesAgainst = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arg : Frontend_dAst.t_Expr) (ty : Core_dTerm.t_Value) -> (let nd_uscrut6 = (((v_stripImplicitPis ctx) ec) ty) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1523) -> (match dtb__1523 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1524; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1525 } -> (match ((((((v_checkEFuel fuel) globals) ctx) dtb__1525) arg) dtb__1524) with
  | Base_dDiag.C_Check_OkC (dtb__1526) -> (Base_dDiag.C_Check_OkC (true))
  | Base_dDiag.C_Check_ErrC (dtb__1527) -> (Base_dDiag.C_Check_OkC (false))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (false))
  | _ -> failwith "DT: impossible branch"
)))
# 2393 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_overValueAppArgMatchesAll = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arg : Frontend_dAst.t_Expr) (targets : string B_dData_dList.t_List) -> (((B_dClass_dTraversable.v_mapM (B_dData_dList.v_Traversable_u8d5b00b732ee433e_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_uf Base_dDiag.v_Applicative_u83f629f6859439d4_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check)) (((((v_overValueAppArgMatches fuel) globals) ctx) ec) arg)) targets))
# 2404 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolveOverValueAppTarget = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (short : string) (targets : string B_dData_dList.t_List) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let nd_uscrut9 = ((B_dData_dList.v_filter ((((v_overValueAppCandidateMatches globals) ctx) ec) expected)) targets) in (match nd_uscrut9 with
  | B_dData_dList.C_List_Nil -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
  | B_dData_dList.C_List__x58__x58_ (dtb__1528, dtb__1529) -> (match dtb__1529 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__1528))
  | _ -> (match args with
  | B_dData_dList.C_List_Nil -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
  | B_dData_dList.C_List__x58__x58_ (dtb__1530, dtb__1531) -> ((Base_dCommon.v_bind ((((((v_overValueAppArgMatchesAll (fuel - 1)) globals) ctx) ec) dtb__1530) nd_uscrut9)) (fun (oks : bool B_dData_dList.t_List) -> (let nd_uscrut17 = ((v_selectByBools nd_uscrut9) oks) in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1532, dtb__1533) -> (match dtb__1533 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__1532))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
))))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
)))
# 2428 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRowPlain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((v_checkEFuelNoRowPlainGo fuel) globals) ctx) ec) expr) expected)))
# 2432 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRowPlainGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = expr in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EInterp (dtb__1534, dtb__1535) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EDo (dtb__1536, dtb__1537) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1538, dtb__1539, dtb__1540) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ERecord (dtb__1541, dtb__1542, dtb__1543) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EField (dtb__1544, dtb__1545, dtb__1546) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ELet (dtb__1547, dtb__1548, dtb__1549, dtb__1550) -> (((((((((v_checkLetFuel (fuel - 1)) globals) ctx) ec) dtb__1547) dtb__1548) dtb__1549) expected) (Frontend_dAst.v_nodeRefSpan dtb__1550))
  | Frontend_dAst.C_Expr_ECase (dtb__1551, dtb__1552, dtb__1553) -> ((((((((v_checkCaseFuel (fuel - 1)) globals) ctx) ec) dtb__1551) (v_altsToPairs dtb__1552)) expected) (Frontend_dAst.v_nodeRefSpan dtb__1553))
  | Frontend_dAst.C_Expr_EIf (dtb__1554, dtb__1555, dtb__1556, dtb__1557) -> ((Base_dCommon.v_bind ((((((v_checkCondBoolFuel (fuel - 1)) globals) ctx) ec) dtb__1554) (Frontend_dAst.v_nodeRefSpan dtb__1557))) (fun (pc : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1558; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1559 } -> (let attempt = ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1559) dtb__1555) expected)) (fun (pt : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pt with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1564; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1565 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1565) dtb__1556) expected)) (fun (pe : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pe with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1566; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1567 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (dtb__1558, dtb__1564, dtb__1566)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1567 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) in (match attempt with
  | Base_dDiag.C_Check_OkC (dtb__1560) -> (Base_dDiag.C_Check_OkC (dtb__1560))
  | Base_dDiag.C_Check_ErrC (dtb__1561) -> (match ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) dtb__1559) expr) expected) with
  | Base_dDiag.C_Check_OkC (dtb__1562) -> (Base_dDiag.C_Check_OkC (dtb__1562))
  | Base_dDiag.C_Check_ErrC (dtb__1563) -> (Base_dDiag.C_Check_ErrC (dtb__1561))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_EPi (dtb__1568, dtb__1569, dtb__1570, dtb__1571, dtb__1572, dtb__1573) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EApp (dtb__1574, dtb__1575, dtb__1576) -> (match dtb__1574 with
  | Frontend_dAst.C_Expr_EVar (dtb__1577, dtb__1578) -> (if (dtb__1577 = "->") then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (if (dtb__1577 = "Type") then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (match dtb__1575 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1579, dtb__1580) -> (match dtb__1580 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1581, dtb__1582) -> (match dtb__1582 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut19 = (Frontend_dReserved.v_classify dtb__1577) in (match nd_uscrut19 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1583) -> (match dtb__1583 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1576)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsAscribe -> ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1581)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1584; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1585; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1586 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1586) dtb__1579) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1584))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1577, dtb__1578))) (B_dData_dList.C_List__x58__x58_ (dtb__1579, (B_dData_dList.C_List__x58__x58_ (dtb__1581, B_dData_dList.C_List_Nil))))) expected) (Frontend_dAst.v_nodeRefSpan dtb__1576))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1577, dtb__1578))) (B_dData_dList.C_List__x58__x58_ (dtb__1579, (B_dData_dList.C_List__x58__x58_ (dtb__1581, B_dData_dList.C_List_Nil))))) expected) (Frontend_dAst.v_nodeRefSpan dtb__1576))
))
  | _ -> (let nd_uscrut18 = (Frontend_dReserved.v_classify dtb__1577) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1587) -> (match dtb__1587 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1576)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1577, dtb__1578))) dtb__1575) expected) (Frontend_dAst.v_nodeRefSpan dtb__1576))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1577, dtb__1578))) dtb__1575) expected) (Frontend_dAst.v_nodeRefSpan dtb__1576))
))
)
  | _ -> (let nd_uscrut15 = (Frontend_dReserved.v_classify dtb__1577) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1588) -> (match dtb__1588 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1576)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1577, dtb__1578))) dtb__1575) expected) (Frontend_dAst.v_nodeRefSpan dtb__1576))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1577, dtb__1578))) dtb__1575) expected) (Frontend_dAst.v_nodeRefSpan dtb__1576))
))
)
  | _ -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__1577) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1589) -> (match dtb__1589 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1576)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1577, dtb__1578))) dtb__1575) expected) (Frontend_dAst.v_nodeRefSpan dtb__1576))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1577, dtb__1578))) dtb__1575) expected) (Frontend_dAst.v_nodeRefSpan dtb__1576))
))
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) dtb__1574) dtb__1575) expected) (Frontend_dAst.v_nodeRefSpan dtb__1576))
)
  | Frontend_dAst.C_Expr_ELam (dtb__1590, dtb__1591, dtb__1592) -> ((((((((v_checkLamFuel (fuel - 1)) globals) ctx) ec) dtb__1590) dtb__1591) expected) (Frontend_dAst.v_nodeRefSpan dtb__1592))
  | Frontend_dAst.C_Expr_EFloat (dtb__1593, dtb__1594) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1595) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1596) -> (match dtb__1596 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1597; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1598 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1598) dtb__1597) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1599, dtb__1600, dtb__1601) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1602) -> (match dtb__1602 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1603; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1604 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1604) dtb__1603) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1605) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1606) -> (match dtb__1606 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1607; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1608 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1608) dtb__1607) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1609) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1610) -> (match dtb__1610 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1611; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1612 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1612) dtb__1611) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1613) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1614) -> (match dtb__1614 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1615; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1616 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1616) dtb__1615) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1617) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1618) -> (match dtb__1618 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1619; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1620 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1620) dtb__1619) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1621, dtb__1622, dtb__1623, dtb__1624, dtb__1625) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1626) -> (match dtb__1626 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1627; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1628 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1628) dtb__1627) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1629, dtb__1630) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1631) -> (match dtb__1631 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1632; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1633 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1633) dtb__1632) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1634, dtb__1635) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1636) -> (match dtb__1636 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1637; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1638 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1638) dtb__1637) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1639, dtb__1640) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1641) -> (match dtb__1641 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1642; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1643 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1643) dtb__1642) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1644) -> (match dtb__1644 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1645, dtb__1646) -> (match dtb__1646 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1645 = Base_dIntrinsics.v_floatTypeName) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TFloat (dtb__1593)); B_dData_dTuple.f_Tuple2_t2_u1 = ec })) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1647) -> (match dtb__1647 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1648; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1649 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1649) dtb__1648) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1650) -> (match dtb__1650 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1651; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1652 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1652) dtb__1651) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1653) -> (match dtb__1653 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1654; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1655 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1655) dtb__1654) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1656, dtb__1657, dtb__1658) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1659) -> (match dtb__1659 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1660; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1661 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1661) dtb__1660) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1662, dtb__1663, dtb__1664, dtb__1665, dtb__1666) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1667) -> (match dtb__1667 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1668; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1669 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1669) dtb__1668) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1670) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1594)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1671) -> (match dtb__1671 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1672; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1673 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1673) dtb__1672) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1674, dtb__1675) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EStr (dtb__1676, dtb__1677) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1678) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1679) -> (match dtb__1679 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1680; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1681 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1681) dtb__1680) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1682, dtb__1683, dtb__1684) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1685) -> (match dtb__1685 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1686; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1687 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1687) dtb__1686) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1688) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1689) -> (match dtb__1689 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1690; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1691 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1691) dtb__1690) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1692) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1693) -> (match dtb__1693 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1694; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1695 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1695) dtb__1694) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1696) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1697) -> (match dtb__1697 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1698; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1699 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1699) dtb__1698) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1700) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1701) -> (match dtb__1701 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1702; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1703 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1703) dtb__1702) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1704, dtb__1705, dtb__1706, dtb__1707, dtb__1708) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1709) -> (match dtb__1709 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1710; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1711 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1711) dtb__1710) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1712, dtb__1713) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1714) -> (match dtb__1714 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1715; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1716 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1716) dtb__1715) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1717, dtb__1718) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1719) -> (match dtb__1719 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1720; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1721 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1721) dtb__1720) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1722, dtb__1723) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1724) -> (match dtb__1724 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1725; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1726 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1726) dtb__1725) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1727) -> (match dtb__1727 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1728, dtb__1729) -> (match dtb__1729 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1728 = Base_dIntrinsics.v_strTypeName) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TStr (dtb__1676)); B_dData_dTuple.f_Tuple2_t2_u1 = ec })) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1730) -> (match dtb__1730 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1731; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1732 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1732) dtb__1731) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1733) -> (match dtb__1733 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1734; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1735 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1735) dtb__1734) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1736) -> (match dtb__1736 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1737; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1738 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1738) dtb__1737) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1739, dtb__1740, dtb__1741) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1742) -> (match dtb__1742 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1743; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1744 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1744) dtb__1743) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1745, dtb__1746, dtb__1747, dtb__1748, dtb__1749) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1750) -> (match dtb__1750 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1751; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1752 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1752) dtb__1751) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1753) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1677)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1754) -> (match dtb__1754 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1755; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1756 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1756) dtb__1755) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1757, dtb__1758) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EInt (dtb__1759, dtb__1760) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1761) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1762) -> (match dtb__1762 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1763; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1764 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1764) dtb__1763) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1765, dtb__1766, dtb__1767) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1768) -> (match dtb__1768 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1769; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1770 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1770) dtb__1769) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1771) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1772) -> (match dtb__1772 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1773; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1774 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1774) dtb__1773) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1775) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1776) -> (match dtb__1776 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1777; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1778 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1778) dtb__1777) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1779) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1780) -> (match dtb__1780 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1781; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1782 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1782) dtb__1781) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1783) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1784) -> (match dtb__1784 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1785; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1786 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1786) dtb__1785) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1787, dtb__1788, dtb__1789, dtb__1790, dtb__1791) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1792) -> (match dtb__1792 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1793; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1794 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1794) dtb__1793) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1795, dtb__1796) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1797) -> (match dtb__1797 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1798; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1799 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1799) dtb__1798) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1800, dtb__1801) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1802) -> (match dtb__1802 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1803; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1804 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1804) dtb__1803) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1805, dtb__1806) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1807) -> (match dtb__1807 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1808; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1809 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1809) dtb__1808) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1810) -> (match dtb__1810 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1811, dtb__1812) -> (match dtb__1812 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1811 = Base_dIntrinsics.v_natTypeName) then ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_nodeRefSpan dtb__1760)) dtb__1759)) (fun (t : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = t; B_dData_dTuple.f_Tuple2_t2_u1 = ec })))) else (if (dtb__1811 = Base_dIntrinsics.v_intTypeName) then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1813) -> (match dtb__1813 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1814; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1815 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1815) dtb__1814) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1816) -> (match dtb__1816 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1817; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1818 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1818) dtb__1817) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1819) -> (match dtb__1819 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1820; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1821 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1821) dtb__1820) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1822, dtb__1823, dtb__1824) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1825) -> (match dtb__1825 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1826; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1827 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1827) dtb__1826) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1828, dtb__1829, dtb__1830, dtb__1831, dtb__1832) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1833) -> (match dtb__1833 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1834; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1835 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1835) dtb__1834) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1836) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1760)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1837) -> (match dtb__1837 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1838; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1839 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1839) dtb__1838) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1840, dtb__1841) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__1842, dtb__1843) -> (if (Frontend_dReserved.v_isHoleName dtb__1842) then (let pmeta = (((((Elab_dMetaSpans.v_newHoleMeta ctx) ec) (Frontend_dAst.v_nodeRefSpan dtb__1843)) expected) (Frontend_dReserved.v_holeNameOf dtb__1842)) in (match pmeta with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1844; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1845 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1844; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1845 }))
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = (Frontend_dReserved.v_classify dtb__1842) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1846) -> (match dtb__1846 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1847, dtb__1848) -> ((Base_dCommon.v_bind (((((((v_resolveOverValueTarget globals) ctx) ec) dtb__1847) dtb__1848) expected) (Frontend_dAst.v_nodeRefSpan dtb__1843))) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1843))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1843))))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__1849, dtb__1850) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1843)) (B_dData_dMaybe.C_Maybe_Just (expected))) dtb__1849) dtb__1850)) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1843))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1843))))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1842, dtb__1843))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1843))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1842, dtb__1843))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1843))
)))
  | _ -> failwith "DT: impossible branch"
))))
# 2714 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((Elab_dTerm_dSupport.v_checkBindingSigs rec_u) binds)) (fun (_u : int) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (fuel - 1)) ec) binds)) (fun (binds2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx) ec) binds2) body) rec_u) expected) sp)))))))
# 2867 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((Elab_dTerm_dSupport.v_checkBindingSigs rec_u) binds)) (fun (_u : int) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (fuel - 1)) ec) binds)) (fun (binds2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx) ec) binds2) body) rec_u) sp)))))))
# 2877 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetGoFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : bool) (mc7 : Core_dTerm.t_Value) (mc8 : Base_dSource.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1851, dtb__1852) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((((((v_checkLetOneFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1851) dtb__1852) mc5) mc6) mc7) mc8))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc7))
  | _ -> failwith "DT: impossible branch"
))
# 2886 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetOneFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bnd : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (B_dData_dTuple_dOps.v_firstOf bnd) with
  | Frontend_dAst.C_Pat_PVar (dtb__1853, dtb__1854) -> (let value = (B_dData_dTuple_dOps.v_secondOf bnd) in ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1855; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1856; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1857 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1856) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1853) dtb__1856) ctx) in (let ec1a = ((((v_recordBinderAt dtb__1853) ((v_binderSpanFor dtb__1853) (Frontend_dAst.v_nodeRefSpan dtb__1854))) ctx2) dtb__1857) in ((Base_dCommon.v_bind (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx2) ec1a) rest) body) rec_u) expected) sp)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1858; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1859 } -> (let bodyTerm2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1859) ctx) rig) dtb__1856) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1858) else dtb__1858) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (dtb__1853, rig, B_dData_dMaybe.C_Maybe_Nothing, ((Base_dSource.v_spanAtName dtb__1853) (Frontend_dAst.v_nodeRefSpan dtb__1854)), bodyTerm2)), dtb__1855, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1859 })))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Pat_PWild (dtb__1860) -> (let value = (B_dData_dTuple_dOps.v_secondOf bnd) in ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1861; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1862; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1863 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1862) in ((Base_dCommon.v_bind (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx) dtb__1863) rest) body) rec_u) expected) sp)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1864; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1865 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam ("_", rig, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.v_nodeRefSpan dtb__1860), (((Core_dTerm.v_shift 0) 1) dtb__1864))), dtb__1861, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1865 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Pat_PAs (dtb__1866, dtb__1867, dtb__1868) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PCon (dtb__1869, dtb__1870, dtb__1871) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PInt (dtb__1872, dtb__1873) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PStr (dtb__1874, dtb__1875) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PRecord (dtb__1876, dtb__1877, dtb__1878) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | _ -> failwith "DT: impossible branch"
)))
# 2939 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetGoFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut8 = binds in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1879, dtb__1880) -> (match dtb__1879 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1881; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1882 } -> (match dtb__1881 with
  | Frontend_dAst.C_Pat_PVar (dtb__1883, dtb__1884) -> (((((((((((v_inferLetBoundFuel (fuel - 1)) globals) ctx) ec) dtb__1883) dtb__1882) dtb__1880) body) rec_u) ((v_binderSpanFor dtb__1883) (Frontend_dAst.v_nodeRefSpan dtb__1884))) sp)
  | Frontend_dAst.C_Pat_PWild (dtb__1885) -> ((((((((((v_inferLetIgnoredFuel (fuel - 1)) globals) ctx) ec) dtb__1882) dtb__1880) body) rec_u) (Frontend_dAst.v_nodeRefSpan dtb__1885)) sp)
  | Frontend_dAst.C_Pat_PAs (dtb__1886, dtb__1887, dtb__1888) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1882, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1881; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1880), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1881)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1881)))))
  | Frontend_dAst.C_Pat_PCon (dtb__1889, dtb__1890, dtb__1891) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1882, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1881; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1880), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1881)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1881)))))
  | Frontend_dAst.C_Pat_PInt (dtb__1892, dtb__1893) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1882, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1881; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1880), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1881)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1881)))))
  | Frontend_dAst.C_Pat_PStr (dtb__1894, dtb__1895) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1882, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1881; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1880), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1881)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1881)))))
  | Frontend_dAst.C_Pat_PRecord (dtb__1896, dtb__1897, dtb__1898) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1882, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1881; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1880), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1881)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1881)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) body)
  | _ -> failwith "DT: impossible branch"
))))
# 2957 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetBoundFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (value : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (binderSp : Base_dSource.t_Span) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1899; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1900; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1901 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1900) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) dtb__1900) ctx) in (let ec1a = ((((v_recordBinderAt name) binderSp) ctx2) dtb__1901) in ((Base_dCommon.v_bind ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx2) ec1a) rest) body) rec_u) sp)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1902; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1903; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1904 } -> (let bodyTerm2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1904) ctx) rig) dtb__1900) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1902) else dtb__1902) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, bodyTerm2)), dtb__1899, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1903; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1904 })))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 2980 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetIgnoredFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (value : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (binderSp : Base_dSource.t_Span) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1905; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1906; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1907 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1906) in ((Base_dCommon.v_bind ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx) dtb__1907) rest) body) rec_u) sp)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1908; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1909; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1910 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam ("_", rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, (((Core_dTerm.v_shift 0) 1) dtb__1908))), dtb__1905, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1909; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1910 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3086 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelHint = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1911) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_performOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1912) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1913) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match expr with
  | Frontend_dAst.C_Expr_EApp (dtb__1914, dtb__1915, dtb__1916) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) dtb__1914) dtb__1915) (Frontend_dAst.v_nodeRefSpan dtb__1916)) (B_dData_dMaybe.C_Maybe_Just (expected)))
  | _ -> (((((v_inferEFuel fuel) globals) ctx) ec) expr)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 3373 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkByInferFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = ((((((v_inferEFuelHint (fuel - 1)) globals) ctx) ec) expr) expected) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_OkC (dtb__1917) -> (match dtb__1917 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1918; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1919; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1920 } -> (match ((((v_coerceTerm dtb__1920) expected) dtb__1919) dtb__1918) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1921) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1921; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__1920) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__1920) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__1919) with
  | Base_dDiag.C_Check_ErrC (dtb__1922) -> (match ((((((v_tryEffLift ctx) globals) dtb__1920) expected) dtb__1919) dtb__1918) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1923) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1923); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) (B_dData_dTuple_dOps.v_secondOf dtb__1923)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_unhandledEffectLabel dtb__1920) expected) dtb__1919) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1924) -> ((Base_dDiag.v_onErrDiag (fun (d : Base_dDiag.t_Diagnostic) -> ((Elab_dTerm_dSupport.v_withEffectLabels dtb__1924) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldEffect (("actual: " ^ (Core_dEval.v_showValue dtb__1919))))) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldEffect (("expected: " ^ (Core_dEval.v_showValue expected))))) d))))) (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dDiagnostics_dTc.C_TcErr_UnhandledEffects ((v_joinEffectLabels dtb__1924)))) (v_joinEffectLabels dtb__1924)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_exprSpan expr)) dtb__1922)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb__1925) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1918; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__1925) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__1926) -> (Base_dDiag.C_Check_ErrC (dtb__1926))
  | _ -> failwith "DT: impossible branch"
))))
# 3394 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLamFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dSource.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1927, dtb__1928) -> (match dtb__1927 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1929; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1930 } -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (let forced = ((Elab_dTypes.v_forceVal mc3) mc6) in (let nd_uscrut16 = forced in (match nd_uscrut16 with
  | Core_dTerm.C_Value_VFloat (dtb__1931) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VIf (dtb__1932, dtb__1933, dtb__1934) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VBool (dtb__1935) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VStr (dtb__1936) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VNat (dtb__1937) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VInt (dtb__1938) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VProj (dtb__1939, dtb__1940, dtb__1941, dtb__1942, dtb__1943) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VCase (dtb__1944, dtb__1945) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VCon (dtb__1946, dtb__1947) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VApp (dtb__1948, dtb__1949) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VMeta (dtb__1950, dtb__1951) -> (match dtb__1951 with
  | B_dData_dList.C_List_Nil -> (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (match (((Elab_dMetaSpans.v_newMetaAt mc7) mc2) mc3) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1952; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1953 } -> (let domVal = ((Elab_dTypes.v_evalCtx mc2) dtb__1952) in (match (((Elab_dMetaSpans.v_newMetaAt mc7) mc2) dtb__1953) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1954; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1955 } -> (let piVal = (Core_dTerm.C_Value_VPi ("_", false, Core_dTerm.C_Rig_RigOmega, domVal, { Core_dTerm.f_Closure_closureEnv = B_dData_dList.C_List_Nil; Core_dTerm.f_Closure_closureBody = dtb__1954 })) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl dtb__1955)) (Elab_dTypes.v_ecSolsP dtb__1955)) lvl) dtb__1950) B_dData_dList.C_List_Nil) piVal) with
  | Base_dDiag.C_Check_OkC (dtb__1956) -> ((((((((v_checkLamFuel (mc0 - 1)) mc1) mc2) ((Elab_dTypes.v_ecPutSols dtb__1955) (Core_dTerm.v_solsList dtb__1956))) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1929; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1930 }, dtb__1928))) mc5) piVal) mc7)
  | Base_dDiag.C_Check_ErrC (dtb__1957) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
)
  | Core_dTerm.C_Value_VNeutral (dtb__1958) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VLam (dtb__1959, dtb__1960, dtb__1961) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VType (dtb__1962) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VPi (dtb__1963, dtb__1964, dtb__1965, dtb__1966, dtb__1967) -> (if dtb__1964 then (if (if ((Elab_dDict.v_isDictDomain mc3) dtb__1966) then true else (((Elab_dMeta.v_isImplicitDomain mc2) mc3) dtb__1966)) then (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let v = ((Elab_dMeta.v_freshVarValue dtb__1963) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1963) dtb__1966) mc2) in (let expected2 = ((Core_dEval.v_applyClosure dtb__1967) v) in ((Base_dCommon.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) mc3) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1929; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1930 }, dtb__1928))) mc5) expected2) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1968; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1969 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__1963, dtb__1965, ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__1966)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) expected2)))), Base_dSource.v_spanEmpty, dtb__1968)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1969 }))
  | _ -> failwith "DT: impossible branch"
))))))) else ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_ImplicitParamKind)) else (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let v = ((Elab_dMeta.v_freshVarValue dtb__1963) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1929) dtb__1966) mc2) in (let ecA = ((((v_recordBinderAt dtb__1929) dtb__1930) ctx2) mc3) in (let expected2 = ((Core_dEval.v_applyClosure dtb__1967) v) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain mc3) mc7) dtb__1929) dtb__1965) dtb__1966)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) ecA) dtb__1928) mc5) expected2) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1970; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1971 } -> (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1971) mc2) lamRig) dtb__1966) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1970) else dtb__1970) in (let slot0 = ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__1966)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) expected2)))) in (let slot = (if ((Elab_dMeta.v_ctxHasLinear mc3) mc2) then (if (((Elab_dMeta.v_termHasOuterLinear mc3) ctx2) dtb__1970) then (Core_dTerm.v_markLamLinear slot0) else slot0) else slot0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__1929, lamRig, slot, dtb__1930, inner2)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1971 })))))
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6))
  | _ -> failwith "DT: impossible branch"
))
# 3497 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut5 = expr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EFloat (dtb__1972, dtb__1973) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EInterp (dtb__1974, dtb__1975) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EDo (dtb__1976, dtb__1977) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1978, dtb__1979, dtb__1980) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ERecord (dtb__1981, dtb__1982, dtb__1983) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EField (dtb__1984, dtb__1985, dtb__1986) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EIf (dtb__1987, dtb__1988, dtb__1989, dtb__1990) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ECase (dtb__1991, dtb__1992, dtb__1993) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ELet (dtb__1994, dtb__1995, dtb__1996, dtb__1997) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EPi (dtb__1998, dtb__1999, dtb__2000, dtb__2001, dtb__2002, dtb__2003) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EApp (dtb__2004, dtb__2005, dtb__2006) -> (match dtb__2004 with
  | Frontend_dAst.C_Expr_EVar (dtb__2007, dtb__2008) -> (if (if (dtb__2007 = "->") then true else (dtb__2007 = "Type")) then (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr) else (match ((Elab_dTypes.v_ctxLookup dtb__2007) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2009) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2007) then (match (((((((v_inferAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__2007) dtb__2005) (Frontend_dAst.v_nodeRefSpan dtb__2008)) with
  | Base_dDiag.C_Check_ErrC (dtb__2010) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Base_dDiag.C_Check_OkC (dtb__2011) -> (Base_dDiag.C_Check_OkC (dtb__2011))
  | _ -> failwith "DT: impossible branch"
) else (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
)
  | Frontend_dAst.C_Expr_ELam (dtb__2012, dtb__2013, dtb__2014) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EStr (dtb__2015, dtb__2016) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EInt (dtb__2017, dtb__2018) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EVar (dtb__2019, dtb__2020) -> (match ((Elab_dTypes.v_ctxLookup dtb__2019) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2021) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_typeLookup globals) ec) dtb__2019) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2022) -> (match (Core_dTerm.v_typeLevelOf ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2022))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2023) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_typeHeadTerm ec) dtb__2019); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2023; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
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
# 3543 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkTypeInferFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2024; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2025; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2026 } -> (let forced = ((Elab_dTypes.v_forceVal dtb__2026) dtb__2025) in (match (Core_dTerm.v_typeLevelOf forced) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2027) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2024; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2027; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2026 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dDiagnostics_dTc.C_TcErr_ExpectedType (((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__2025)))) ((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__2025))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
# 3561 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__2028, dtb__2029) -> (if (Frontend_dReserved.v_isOverCtorName dtb__2028) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__2029)) (B_dData_dMaybe.C_Maybe_Just (expected))) (Frontend_dReserved.v_overCtorShort dtb__2028)) (Frontend_dReserved.v_overCtorTargets dtb__2028))) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__2029))) args) expected) sp))) else (if (Frontend_dReserved.v_isOverValueName dtb__2028) then ((Base_dCommon.v_bind (((((((((v_resolveOverValueAppTarget (fuel - 1)) globals) ctx) ec) (Frontend_dReserved.v_overValueShort dtb__2028)) (Frontend_dReserved.v_overValueTargets dtb__2028)) args) expected) sp)) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__2029))) args) expected) sp))) else (match ((Elab_dTypes.v_ctxLookup dtb__2028) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2030) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((Elab_dMeta.v_isSortVal ec) expected) then (match ((Elab_dMeta.v_typeNameOfDualCtor ec) dtb__2028) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2031) -> ((((((((v_checkAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__2031) args) expected) (Frontend_dAst.v_nodeRefSpan dtb__2029))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2028) then ((((((((v_checkAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__2028) args) expected) (Frontend_dAst.v_nodeRefSpan dtb__2029)) else ((((((((((v_checkAppByValueFuel fuel) globals) ctx) ec) fn) dtb__2028) args) expected) sp) (Frontend_dAst.v_nodeRefSpan dtb__2029)))
  | _ -> failwith "DT: impossible branch"
) else ((((((((((v_checkAppByValueFuel fuel) globals) ctx) ec) fn) dtb__2028) args) expected) sp) (Frontend_dAst.v_nodeRefSpan dtb__2029)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
)))
# 3594 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppByValueFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) (vsp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut10 = (((Elab_dMeta.v_valueLookup globals) ec) name) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2032) -> (match dtb__2032 with
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__2033) -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__2034) -> ((((((((v_checkAppCtorFuel (fuel - 1)) globals) ctx) ec) name) args) expected) vsp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 3607 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppUnderTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((((v_inferAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2035; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2036; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2037 } -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2037) (Elab_dTypes.v_ctxDepth ctx)) expected) (Core_dTerm.C_Value_VType (dtb__2036)))) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2035; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3618 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppUnderTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (((Elab_dMeta.v_typeHeadLookup globals) ec) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2038) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2038)) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2039; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2040; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2041 } -> (match (Core_dTerm.v_typeLevelOf ((Elab_dTypes.v_forceVal dtb__2041) dtb__2040)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2042) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((v_typeAppTerm dtb__2041) name) dtb__2039); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2042; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2041 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_AppliedNotType (name))) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 3709 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeEqAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if ((Elab_dDict.v_isEqMethod ec) name) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2043, dtb__2044) -> (match dtb__2044 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2045, dtb__2046) -> (match dtb__2046 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2043)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2047; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2048; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2049 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__2049) dtb__2045)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2050; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2051; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2052 } -> (let nd_uscrut29 = (((((v_coerceNatOperands dtb__2052) dtb__2048) dtb__2051) dtb__2047) dtb__2050) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2052) (Elab_dTypes.v_ctxDepth ctx)) dtb__2048) dtb__2051)) (fun (ec3 : Elab_dTypes.t_Ec) -> ((((((((Elab_dDict.v_specializeEqTy globals) ctx) name) dtb__2047) dtb__2050) sp) dtb__2048) ec3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2053) -> (match dtb__2053 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2054; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2055; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2056 } -> ((((((((Elab_dDict.v_specializeEqTy globals) ctx) name) dtb__2055) dtb__2056) sp) (B_dData_dTuple_dOps.v_firstOf dtb__2054)) dtb__2052)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))
# 3733 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeCmpAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if ((Elab_dDict.v_isCmpMethod ec) name) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2057, dtb__2058) -> (match dtb__2058 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2059, dtb__2060) -> (match dtb__2060 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2057)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2061; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2062; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2063 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__2063) dtb__2059)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2064; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2065; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2066 } -> (let nd_uscrut29 = (((((v_coerceNatOperands dtb__2066) dtb__2062) dtb__2065) dtb__2061) dtb__2064) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2066) (Elab_dTypes.v_ctxDepth ctx)) dtb__2062) dtb__2065)) (fun (ec3 : Elab_dTypes.t_Ec) -> ((((((((Elab_dDict.v_specializeCmpTy globals) ctx) name) dtb__2061) dtb__2064) sp) dtb__2062) ec3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2067) -> (match dtb__2067 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2068; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2069; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2070 } -> ((((((((Elab_dDict.v_specializeCmpTy globals) ctx) name) dtb__2069) dtb__2070) sp) (B_dData_dTuple_dOps.v_firstOf dtb__2068)) dtb__2066)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))
# 3759 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeOpAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (name = Base_dIntrinsics.v_interpMethodName) then (((((((v_specializeInterpPrimApp (fuel - 1)) globals) ctx) ec) name) args) sp) else ((Base_dCommon.v_bind (((((((v_specializeEqAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2071) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2071))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeCmpAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r2 : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2072) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2072))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeBoolAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r3 : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2073) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2073))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_specializeArithAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))
# 3796 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeInterpPrimApp = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (_uname : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2074, dtb__2075) -> (match dtb__2075 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2074)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2076; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2077; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2078 } -> (let tyv = ((Elab_dTypes.v_forceVal dtb__2078) dtb__2077) in (if (v_isStringTyValue tyv) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2076; B_dData_dTuple.f_Tuple3_t3_u1 = tyv; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2078 })))) else (if (if ((v_isIntTy dtb__2078) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2078) Base_dIntrinsics.v_intTypeName)) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromIntTerm dtb__2076); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2078 })))) else (if (if ((v_isNatTy dtb__2078) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2078) Base_dIntrinsics.v_natTypeName)) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromIntTerm (v_natToIntTerm dtb__2076)); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2078 })))) else (if (if ((v_isFloatTy dtb__2078) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2078) Base_dIntrinsics.v_floatTypeName)) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromFloatTerm dtb__2076); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2078 })))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))))
# 3836 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeBoolAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (if (name = "&&") then true else (name = "||")) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2079, dtb__2080) -> (match dtb__2080 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2081, dtb__2082) -> (match dtb__2082 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__2079) Elab_dPrelude.v_boolTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2083; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2084 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__2084) dtb__2081) Elab_dPrelude.v_boolTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2085; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2086 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((Elab_dDict.v_boolShortCircuit name) dtb__2083) dtb__2085); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2086 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_NeedsTwoArgs (name))) name)
)
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_NeedsTwoArgs (name))) name)
)
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_NeedsTwoArgs (name))) name)
)) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))
# 3857 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppGeneralFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__2087, dtb__2088) -> ((Base_dCommon.v_bind ((((((((v_specializeArithCheckFuel (fuel - 1)) globals) ctx) ec) dtb__2087) args) expected) sp)) (fun (arith : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (let nd_uscrut11 = arith in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_skipArithSpecForExpected ec) dtb__2087) expected) then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__2087) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (let nd_uscrut14 = mspec in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2089) -> (match dtb__2089 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2090; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2091; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2092 } -> (match ((((v_coerceTerm dtb__2092) expected) dtb__2091) dtb__2090) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2093) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2093; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2092 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2092) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2091)) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2090; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2094) -> (match dtb__2094 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2095; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2096 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2095; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2096 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
)))
# 4124 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppCtorFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dMeta.v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2097) -> (let nd_uscrut10 = ((((v_ctorFamilyArgs ec) ctx) dtb__2097) expected) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__2097))) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2098; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2099; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2100 } -> (let ctorTerm = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2100) (Core_dTerm.C_Term_TGlobal (name))) dtb__2098)) in (match ((((v_coerceTerm dtb__2100) expected) dtb__2099) ctorTerm) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2101) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2101; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2100 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__2100) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2099) with
  | Base_dDiag.C_Check_OkC (dtb__2102) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2102) (Core_dTerm.C_Term_TGlobal (name))) dtb__2098)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2102 }))
  | Base_dDiag.C_Check_ErrC (dtb__2103) -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_CtorError ((Frontend_dAst.v_ctorDisplayName name), (Base_dDiag.v_diagText dtb__2103)))) (Frontend_dAst.v_ctorDisplayName name)) (Base_dDiag.v_diagText dtb__2103))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2104) -> (match dtb__2104 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2105; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2106; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2107 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) dtb__2107) dtb__2106) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2108; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2109; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2110 } -> (let allArgs = ((B_dData_dList.v_append dtb__2105) dtb__2108) in (match ((((v_coerceTerm dtb__2110) expected) dtb__2109) ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2110) (Core_dTerm.C_Term_TGlobal (name))) allArgs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2111) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2111; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2110 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__2110) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2109) with
  | Base_dDiag.C_Check_OkC (dtb__2112) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2112) (Core_dTerm.C_Term_TGlobal (name))) allArgs)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2112 }))
  | Base_dDiag.C_Check_ErrC (dtb__2113) -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_CtorError ((Frontend_dAst.v_ctorDisplayName name), (Base_dDiag.v_diagText dtb__2113)))) (Frontend_dAst.v_ctorDisplayName name)) (Base_dDiag.v_diagText dtb__2113))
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
# 4489 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabDoChain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (plan : t_DoPlan) (steps : t_DoChainStep B_dData_dList.t_List) (last : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut7 = steps in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2114, dtb__2115) -> (match dtb__2114 with
  | C_DoChainStep_DoChainStep (dtb__2116, dtb__2117, dtb__2118, dtb__2119) -> (match (((Elab_dMetaSpans.v_newMetaAt dtb__2118) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2120; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2121 } -> (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2120) in (let mArgTy = ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) aVal) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__2116) aVal) ctx) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain dtb__2121) dtb__2118) "_") (plan).f_DoPlan_planRigE) mArgTy)) (fun (argRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__2121) dtb__2117) mArgTy)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2123 } -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain dtb__2123) dtb__2118) dtb__2116) (plan).f_DoPlan_planInnerRig) aVal)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx2) dtb__2123) plan) dtb__2115) last)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2124; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2125 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((((((((((v_doBindAppTerm dtb__2123) dtb__2125) ctx) dtb__2118) dtb__2119) plan) dtb__2116) aVal) dtb__2122) argRig) lamRig) dtb__2124); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2125 }))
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
# 4523 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkDoBlockFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (chain : t_DoChain) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = ((((v_doBlockShapeOf globals) ctx) ec) (chain).f_DoChain_doChainCanonical) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2126) -> (match dtb__2126 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2127; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2128; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2129 } -> (let nd_uscrut15 = ((v_splitDoExpected ec) expected) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2130; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2131 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) dtb__2131) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2132; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2133 } -> (let mVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2130) in (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2132) in ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) dtb__2133) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2127) dtb__2128) dtb__2129) mVal) aVal)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2134) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2134).f_DoPlan_planEc) dtb__2134) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2135; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2136 } -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2136) (Elab_dTypes.v_ctxDepth ctx)) expected) ((Core_dEval.v_applyValue (dtb__2134).f_DoPlan_planMVal) (dtb__2134).f_DoPlan_planAVal))) (fun (ec4 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2135; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) ec4) }))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2137) -> (match dtb__2137 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2138; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2139 } -> ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) ec) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2127) dtb__2128) dtb__2129) dtb__2138) dtb__2139)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2140) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2140).f_DoPlan_planEc) dtb__2140) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2141; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2142 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2141; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__2142) }))))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))))
# 4566 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferDoBlockFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (chain : t_DoChain) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut5 = ((((v_doBlockShapeOf globals) ctx) ec) (chain).f_DoChain_doChainCanonical) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2143) -> (match dtb__2143 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2144; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2145; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2146 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2147; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2148 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) dtb__2148) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2149; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2150 } -> (let mVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2147) in (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2149) in (let resultTy = ((Core_dEval.v_applyValue mVal) aVal) in ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) dtb__2150) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2144) dtb__2145) dtb__2146) mVal) aVal)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2151) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2151).f_DoPlan_planEc) dtb__2151) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2152; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2153 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2152; B_dData_dTuple.f_Tuple3_t3_u1 = resultTy; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2153 }))))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))))

# 3642 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_checkTypeAtKind = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VType (dtb__2154) -> ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) (((((v_checkTypeFuel 256) globals) ctx) ec) expr))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2155; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2156; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2157 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2155; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2157 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut6 = expr in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EFloat (dtb__2158, dtb__2159) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EInterp (dtb__2160, dtb__2161) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EDo (dtb__2162, dtb__2163) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__2164, dtb__2165, dtb__2166) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ERecord (dtb__2167, dtb__2168, dtb__2169) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EField (dtb__2170, dtb__2171, dtb__2172) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EIf (dtb__2173, dtb__2174, dtb__2175, dtb__2176) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ECase (dtb__2177, dtb__2178, dtb__2179) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ELet (dtb__2180, dtb__2181, dtb__2182, dtb__2183) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EPi (dtb__2184, dtb__2185, dtb__2186, dtb__2187, dtb__2188, dtb__2189) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EApp (dtb__2190, dtb__2191, dtb__2192) -> (match dtb__2190 with
  | Frontend_dAst.C_Expr_EVar (dtb__2193, dtb__2194) -> (match ((Elab_dTypes.v_ctxLookup dtb__2193) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2195) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2193) then (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__2193) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__2193))) dtb__2193)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2196) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel 256) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2196)) dtb__2191) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2197; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2198; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2199 } -> (match ((((Elab_dMeta.v_convEc dtb__2199) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2198) with
  | Base_dDiag.C_Check_OkC (dtb__2200) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_typeAppTerm dtb__2200) dtb__2193) dtb__2197); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2200 }))
  | Base_dDiag.C_Check_ErrC (dtb__2201) -> (((Base_dDiagnostics_dTc.v_tcTypeMismatch sp) (Core_dEval.v_showValue expected)) (Core_dEval.v_showValue dtb__2198))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
)
  | Frontend_dAst.C_Expr_ELam (dtb__2202, dtb__2203, dtb__2204) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EStr (dtb__2205, dtb__2206) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EInt (dtb__2207, dtb__2208) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EVar (dtb__2209, dtb__2210) -> (match ((Elab_dTypes.v_ctxLookup dtb__2209) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2211) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2209) then (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__2209) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__2209))) dtb__2209)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2212) -> ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((Elab_dMeta.v_convEc ec) (Elab_dTypes.v_ctxDepth ctx)) expected) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2212)))) (fun (ec1 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_typeHeadTerm ec1) dtb__2209); B_dData_dTuple.f_Tuple2_t2_u1 = ec1 }))))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
))

# 1295 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planData = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2213; f_FieldAccessPlan_planCtor = dtb__2214; f_FieldAccessPlan_planIdxs = dtb__2215; f_FieldAccessPlan_planRecord = dtb__2216; f_FieldAccessPlan_planField = dtb__2217; f_FieldAccessPlan_planFieldCount = dtb__2218; f_FieldAccessPlan_planType = dtb__2219 } -> dtb__2213
  | _ -> failwith "DT: impossible branch"
))

# 1296 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planCtor = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2220; f_FieldAccessPlan_planCtor = dtb__2221; f_FieldAccessPlan_planIdxs = dtb__2222; f_FieldAccessPlan_planRecord = dtb__2223; f_FieldAccessPlan_planField = dtb__2224; f_FieldAccessPlan_planFieldCount = dtb__2225; f_FieldAccessPlan_planType = dtb__2226 } -> dtb__2221
  | _ -> failwith "DT: impossible branch"
))

# 1297 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planIdxs = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2227; f_FieldAccessPlan_planCtor = dtb__2228; f_FieldAccessPlan_planIdxs = dtb__2229; f_FieldAccessPlan_planRecord = dtb__2230; f_FieldAccessPlan_planField = dtb__2231; f_FieldAccessPlan_planFieldCount = dtb__2232; f_FieldAccessPlan_planType = dtb__2233 } -> dtb__2229
  | _ -> failwith "DT: impossible branch"
))

# 1298 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRecord = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2234; f_FieldAccessPlan_planCtor = dtb__2235; f_FieldAccessPlan_planIdxs = dtb__2236; f_FieldAccessPlan_planRecord = dtb__2237; f_FieldAccessPlan_planField = dtb__2238; f_FieldAccessPlan_planFieldCount = dtb__2239; f_FieldAccessPlan_planType = dtb__2240 } -> dtb__2237
  | _ -> failwith "DT: impossible branch"
))

# 1299 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planField = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2241; f_FieldAccessPlan_planCtor = dtb__2242; f_FieldAccessPlan_planIdxs = dtb__2243; f_FieldAccessPlan_planRecord = dtb__2244; f_FieldAccessPlan_planField = dtb__2245; f_FieldAccessPlan_planFieldCount = dtb__2246; f_FieldAccessPlan_planType = dtb__2247 } -> dtb__2245
  | _ -> failwith "DT: impossible branch"
))

# 1300 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planFieldCount = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2248; f_FieldAccessPlan_planCtor = dtb__2249; f_FieldAccessPlan_planIdxs = dtb__2250; f_FieldAccessPlan_planRecord = dtb__2251; f_FieldAccessPlan_planField = dtb__2252; f_FieldAccessPlan_planFieldCount = dtb__2253; f_FieldAccessPlan_planType = dtb__2254 } -> dtb__2253
  | _ -> failwith "DT: impossible branch"
))

# 1301 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planType = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2255; f_FieldAccessPlan_planCtor = dtb__2256; f_FieldAccessPlan_planIdxs = dtb__2257; f_FieldAccessPlan_planRecord = dtb__2258; f_FieldAccessPlan_planField = dtb__2259; f_FieldAccessPlan_planFieldCount = dtb__2260; f_FieldAccessPlan_planType = dtb__2261 } -> dtb__2261
  | _ -> failwith "DT: impossible branch"
))

# 1305 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upData = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2262; f_UpdateAccessPlan_upCtor = dtb__2263; f_UpdateAccessPlan_upIdxs = dtb__2264; f_UpdateAccessPlan_upRecord = dtb__2265; f_UpdateAccessPlan_upFieldCount = dtb__2266; f_UpdateAccessPlan_upFieldIndices = dtb__2267; f_UpdateAccessPlan_upBodyArgs = dtb__2268 } -> dtb__2262
  | _ -> failwith "DT: impossible branch"
))

# 1306 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upCtor = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2269; f_UpdateAccessPlan_upCtor = dtb__2270; f_UpdateAccessPlan_upIdxs = dtb__2271; f_UpdateAccessPlan_upRecord = dtb__2272; f_UpdateAccessPlan_upFieldCount = dtb__2273; f_UpdateAccessPlan_upFieldIndices = dtb__2274; f_UpdateAccessPlan_upBodyArgs = dtb__2275 } -> dtb__2270
  | _ -> failwith "DT: impossible branch"
))

# 1307 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upIdxs = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2276; f_UpdateAccessPlan_upCtor = dtb__2277; f_UpdateAccessPlan_upIdxs = dtb__2278; f_UpdateAccessPlan_upRecord = dtb__2279; f_UpdateAccessPlan_upFieldCount = dtb__2280; f_UpdateAccessPlan_upFieldIndices = dtb__2281; f_UpdateAccessPlan_upBodyArgs = dtb__2282 } -> dtb__2278
  | _ -> failwith "DT: impossible branch"
))

# 1308 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upRecord = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2283; f_UpdateAccessPlan_upCtor = dtb__2284; f_UpdateAccessPlan_upIdxs = dtb__2285; f_UpdateAccessPlan_upRecord = dtb__2286; f_UpdateAccessPlan_upFieldCount = dtb__2287; f_UpdateAccessPlan_upFieldIndices = dtb__2288; f_UpdateAccessPlan_upBodyArgs = dtb__2289 } -> dtb__2286
  | _ -> failwith "DT: impossible branch"
))

# 1309 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upFieldCount = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2290; f_UpdateAccessPlan_upCtor = dtb__2291; f_UpdateAccessPlan_upIdxs = dtb__2292; f_UpdateAccessPlan_upRecord = dtb__2293; f_UpdateAccessPlan_upFieldCount = dtb__2294; f_UpdateAccessPlan_upFieldIndices = dtb__2295; f_UpdateAccessPlan_upBodyArgs = dtb__2296 } -> dtb__2294
  | _ -> failwith "DT: impossible branch"
))

# 1310 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upFieldIndices = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2297; f_UpdateAccessPlan_upCtor = dtb__2298; f_UpdateAccessPlan_upIdxs = dtb__2299; f_UpdateAccessPlan_upRecord = dtb__2300; f_UpdateAccessPlan_upFieldCount = dtb__2301; f_UpdateAccessPlan_upFieldIndices = dtb__2302; f_UpdateAccessPlan_upBodyArgs = dtb__2303 } -> dtb__2302
  | _ -> failwith "DT: impossible branch"
))

# 1311 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upBodyArgs = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2304; f_UpdateAccessPlan_upCtor = dtb__2305; f_UpdateAccessPlan_upIdxs = dtb__2306; f_UpdateAccessPlan_upRecord = dtb__2307; f_UpdateAccessPlan_upFieldCount = dtb__2308; f_UpdateAccessPlan_upFieldIndices = dtb__2309; f_UpdateAccessPlan_upBodyArgs = dtb__2310 } -> dtb__2310
  | _ -> failwith "DT: impossible branch"
))

# 4192 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainCanonical = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2311; f_DoChain_doChainSteps = dtb__2312; f_DoChain_doChainLast = dtb__2313; f_DoChain_doChainSpan = dtb__2314 } -> dtb__2311
  | _ -> failwith "DT: impossible branch"
))

# 4193 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainSteps = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2315; f_DoChain_doChainSteps = dtb__2316; f_DoChain_doChainLast = dtb__2317; f_DoChain_doChainSpan = dtb__2318 } -> dtb__2316
  | _ -> failwith "DT: impossible branch"
))

# 4194 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainLast = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2319; f_DoChain_doChainSteps = dtb__2320; f_DoChain_doChainLast = dtb__2321; f_DoChain_doChainSpan = dtb__2322 } -> dtb__2321
  | _ -> failwith "DT: impossible branch"
))

# 4195 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainSpan = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2323; f_DoChain_doChainSteps = dtb__2324; f_DoChain_doChainLast = dtb__2325; f_DoChain_doChainSpan = dtb__2326 } -> dtb__2326
  | _ -> failwith "DT: impossible branch"
))

# 4280 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bpImplicit = (fun (p : t_BindPi) -> (match p with
  | { f_BindPi_bpImplicit = dtb__2327; f_BindPi_bpRig = dtb__2328; f_BindPi_bpDom = dtb__2329 } -> dtb__2327
  | _ -> failwith "DT: impossible branch"
))

# 4281 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bpRig = (fun (p : t_BindPi) -> (match p with
  | { f_BindPi_bpImplicit = dtb__2330; f_BindPi_bpRig = dtb__2331; f_BindPi_bpDom = dtb__2332 } -> dtb__2331
  | _ -> failwith "DT: impossible branch"
))

# 4282 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bpDom = (fun (p : t_BindPi) -> (match p with
  | { f_BindPi_bpImplicit = dtb__2333; f_BindPi_bpRig = dtb__2334; f_BindPi_bpDom = dtb__2335 } -> dtb__2335
  | _ -> failwith "DT: impossible branch"
))

# 4416 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planBind = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2336; f_DoPlan_planHead = dtb__2337; f_DoPlan_planMTerm = dtb__2338; f_DoPlan_planMVal = dtb__2339; f_DoPlan_planAVal = dtb__2340; f_DoPlan_planDictTerm = dtb__2341; f_DoPlan_planRigE = dtb__2342; f_DoPlan_planRigL = dtb__2343; f_DoPlan_planInnerRig = dtb__2344; f_DoPlan_planElemFirst = dtb__2345; f_DoPlan_planEc = dtb__2346 } -> dtb__2336
  | _ -> failwith "DT: impossible branch"
))

# 4417 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planHead = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2347; f_DoPlan_planHead = dtb__2348; f_DoPlan_planMTerm = dtb__2349; f_DoPlan_planMVal = dtb__2350; f_DoPlan_planAVal = dtb__2351; f_DoPlan_planDictTerm = dtb__2352; f_DoPlan_planRigE = dtb__2353; f_DoPlan_planRigL = dtb__2354; f_DoPlan_planInnerRig = dtb__2355; f_DoPlan_planElemFirst = dtb__2356; f_DoPlan_planEc = dtb__2357 } -> dtb__2348
  | _ -> failwith "DT: impossible branch"
))

# 4418 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planMTerm = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2358; f_DoPlan_planHead = dtb__2359; f_DoPlan_planMTerm = dtb__2360; f_DoPlan_planMVal = dtb__2361; f_DoPlan_planAVal = dtb__2362; f_DoPlan_planDictTerm = dtb__2363; f_DoPlan_planRigE = dtb__2364; f_DoPlan_planRigL = dtb__2365; f_DoPlan_planInnerRig = dtb__2366; f_DoPlan_planElemFirst = dtb__2367; f_DoPlan_planEc = dtb__2368 } -> dtb__2360
  | _ -> failwith "DT: impossible branch"
))

# 4419 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planMVal = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2369; f_DoPlan_planHead = dtb__2370; f_DoPlan_planMTerm = dtb__2371; f_DoPlan_planMVal = dtb__2372; f_DoPlan_planAVal = dtb__2373; f_DoPlan_planDictTerm = dtb__2374; f_DoPlan_planRigE = dtb__2375; f_DoPlan_planRigL = dtb__2376; f_DoPlan_planInnerRig = dtb__2377; f_DoPlan_planElemFirst = dtb__2378; f_DoPlan_planEc = dtb__2379 } -> dtb__2372
  | _ -> failwith "DT: impossible branch"
))

# 4420 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planAVal = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2380; f_DoPlan_planHead = dtb__2381; f_DoPlan_planMTerm = dtb__2382; f_DoPlan_planMVal = dtb__2383; f_DoPlan_planAVal = dtb__2384; f_DoPlan_planDictTerm = dtb__2385; f_DoPlan_planRigE = dtb__2386; f_DoPlan_planRigL = dtb__2387; f_DoPlan_planInnerRig = dtb__2388; f_DoPlan_planElemFirst = dtb__2389; f_DoPlan_planEc = dtb__2390 } -> dtb__2384
  | _ -> failwith "DT: impossible branch"
))

# 4421 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planDictTerm = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2391; f_DoPlan_planHead = dtb__2392; f_DoPlan_planMTerm = dtb__2393; f_DoPlan_planMVal = dtb__2394; f_DoPlan_planAVal = dtb__2395; f_DoPlan_planDictTerm = dtb__2396; f_DoPlan_planRigE = dtb__2397; f_DoPlan_planRigL = dtb__2398; f_DoPlan_planInnerRig = dtb__2399; f_DoPlan_planElemFirst = dtb__2400; f_DoPlan_planEc = dtb__2401 } -> dtb__2396
  | _ -> failwith "DT: impossible branch"
))

# 4422 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRigE = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2402; f_DoPlan_planHead = dtb__2403; f_DoPlan_planMTerm = dtb__2404; f_DoPlan_planMVal = dtb__2405; f_DoPlan_planAVal = dtb__2406; f_DoPlan_planDictTerm = dtb__2407; f_DoPlan_planRigE = dtb__2408; f_DoPlan_planRigL = dtb__2409; f_DoPlan_planInnerRig = dtb__2410; f_DoPlan_planElemFirst = dtb__2411; f_DoPlan_planEc = dtb__2412 } -> dtb__2408
  | _ -> failwith "DT: impossible branch"
))

# 4423 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRigL = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2413; f_DoPlan_planHead = dtb__2414; f_DoPlan_planMTerm = dtb__2415; f_DoPlan_planMVal = dtb__2416; f_DoPlan_planAVal = dtb__2417; f_DoPlan_planDictTerm = dtb__2418; f_DoPlan_planRigE = dtb__2419; f_DoPlan_planRigL = dtb__2420; f_DoPlan_planInnerRig = dtb__2421; f_DoPlan_planElemFirst = dtb__2422; f_DoPlan_planEc = dtb__2423 } -> dtb__2420
  | _ -> failwith "DT: impossible branch"
))

# 4424 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planInnerRig = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2424; f_DoPlan_planHead = dtb__2425; f_DoPlan_planMTerm = dtb__2426; f_DoPlan_planMVal = dtb__2427; f_DoPlan_planAVal = dtb__2428; f_DoPlan_planDictTerm = dtb__2429; f_DoPlan_planRigE = dtb__2430; f_DoPlan_planRigL = dtb__2431; f_DoPlan_planInnerRig = dtb__2432; f_DoPlan_planElemFirst = dtb__2433; f_DoPlan_planEc = dtb__2434 } -> dtb__2432
  | _ -> failwith "DT: impossible branch"
))

# 4426 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planElemFirst = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2435; f_DoPlan_planHead = dtb__2436; f_DoPlan_planMTerm = dtb__2437; f_DoPlan_planMVal = dtb__2438; f_DoPlan_planAVal = dtb__2439; f_DoPlan_planDictTerm = dtb__2440; f_DoPlan_planRigE = dtb__2441; f_DoPlan_planRigL = dtb__2442; f_DoPlan_planInnerRig = dtb__2443; f_DoPlan_planElemFirst = dtb__2444; f_DoPlan_planEc = dtb__2445 } -> dtb__2444
  | _ -> failwith "DT: impossible branch"
))

# 4427 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planEc = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2446; f_DoPlan_planHead = dtb__2447; f_DoPlan_planMTerm = dtb__2448; f_DoPlan_planMVal = dtb__2449; f_DoPlan_planAVal = dtb__2450; f_DoPlan_planDictTerm = dtb__2451; f_DoPlan_planRigE = dtb__2452; f_DoPlan_planRigL = dtb__2453; f_DoPlan_planInnerRig = dtb__2454; f_DoPlan_planElemFirst = dtb__2455; f_DoPlan_planEc = dtb__2456 } -> dtb__2456
  | _ -> failwith "DT: impossible branch"
))
