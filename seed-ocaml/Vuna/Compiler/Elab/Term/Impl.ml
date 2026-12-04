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

# 199 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_needsMatrixCase = (fun (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (Elab_dCase.v_anyNestedPat alts) then true else (B_dData_dList.v_hasDupNames (Elab_dCase.v_altNames alts))))

# 204 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_hasPIntPat = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> (match dtb__5 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__7; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__8 } -> (match dtb__7 with
  | Frontend_dAst.C_Pat_PInt (dtb__9, dtb__10) -> true
  | Frontend_dAst.C_Pat_PAs (dtb__11, dtb__12, dtb__13) -> (match dtb__12 with
  | Frontend_dAst.C_Pat_PInt (dtb__14, dtb__15) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__16, dtb__17) -> (v_hasPIntPat dtb__6)
  | Frontend_dAst.C_Pat_PWild (dtb__18) -> (v_hasPIntPat dtb__6)
  | Frontend_dAst.C_Pat_PCon (dtb__19, dtb__20, dtb__21) -> (v_hasPIntPat dtb__6)
  | Frontend_dAst.C_Pat_PStr (dtb__22, dtb__23) -> (v_hasPIntPat dtb__6)
  | Frontend_dAst.C_Pat_PRecord (dtb__24, dtb__25, dtb__26) -> (v_hasPIntPat dtb__6)
  | Frontend_dAst.C_Pat_PAs (dtb__27, dtb__28, dtb__29) -> (v_hasPIntPat dtb__6)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Pat_PVar (dtb__30, dtb__31) -> (v_hasPIntPat dtb__6)
  | Frontend_dAst.C_Pat_PWild (dtb__32) -> (v_hasPIntPat dtb__6)
  | Frontend_dAst.C_Pat_PCon (dtb__33, dtb__34, dtb__35) -> (v_hasPIntPat dtb__6)
  | Frontend_dAst.C_Pat_PStr (dtb__36, dtb__37) -> (v_hasPIntPat dtb__6)
  | Frontend_dAst.C_Pat_PRecord (dtb__38, dtb__39, dtb__40) -> (v_hasPIntPat dtb__6)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_allPIntAlts = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__41, dtb__42) -> (match dtb__41 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__43; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 } -> (match dtb__43 with
  | Frontend_dAst.C_Pat_PInt (dtb__45, dtb__46) -> (v_allPIntAlts dtb__42)
  | Frontend_dAst.C_Pat_PAs (dtb__47, dtb__48, dtb__49) -> (match dtb__48 with
  | Frontend_dAst.C_Pat_PInt (dtb__50, dtb__51) -> (v_allPIntAlts dtb__42)
  | Frontend_dAst.C_Pat_PVar (dtb__52, dtb__53) -> false
  | Frontend_dAst.C_Pat_PWild (dtb__54) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__55, dtb__56, dtb__57) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__58, dtb__59) -> false
  | Frontend_dAst.C_Pat_PRecord (dtb__60, dtb__61, dtb__62) -> false
  | Frontend_dAst.C_Pat_PAs (dtb__63, dtb__64, dtb__65) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Pat_PVar (dtb__66, dtb__67) -> false
  | Frontend_dAst.C_Pat_PWild (dtb__68) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__69, dtb__70, dtb__71) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__72, dtb__73) -> false
  | Frontend_dAst.C_Pat_PRecord (dtb__74, dtb__75, dtb__76) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_hasPIntZero = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (match dtb__77 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__79; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__80 } -> (match dtb__79 with
  | Frontend_dAst.C_Pat_PInt (dtb__81, dtb__82) -> (if (dtb__81 = 0) then true else (v_hasPIntZero dtb__78))
  | Frontend_dAst.C_Pat_PAs (dtb__83, dtb__84, dtb__85) -> (match dtb__84 with
  | Frontend_dAst.C_Pat_PInt (dtb__86, dtb__87) -> (if (dtb__86 = 0) then true else (v_hasPIntZero dtb__78))
  | Frontend_dAst.C_Pat_PVar (dtb__88, dtb__89) -> (v_hasPIntZero dtb__78)
  | Frontend_dAst.C_Pat_PWild (dtb__90) -> (v_hasPIntZero dtb__78)
  | Frontend_dAst.C_Pat_PCon (dtb__91, dtb__92, dtb__93) -> (v_hasPIntZero dtb__78)
  | Frontend_dAst.C_Pat_PStr (dtb__94, dtb__95) -> (v_hasPIntZero dtb__78)
  | Frontend_dAst.C_Pat_PRecord (dtb__96, dtb__97, dtb__98) -> (v_hasPIntZero dtb__78)
  | Frontend_dAst.C_Pat_PAs (dtb__99, dtb__100, dtb__101) -> (v_hasPIntZero dtb__78)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Pat_PVar (dtb__102, dtb__103) -> (v_hasPIntZero dtb__78)
  | Frontend_dAst.C_Pat_PWild (dtb__104) -> (v_hasPIntZero dtb__78)
  | Frontend_dAst.C_Pat_PCon (dtb__105, dtb__106, dtb__107) -> (v_hasPIntZero dtb__78)
  | Frontend_dAst.C_Pat_PStr (dtb__108, dtb__109) -> (v_hasPIntZero dtb__78)
  | Frontend_dAst.C_Pat_PRecord (dtb__110, dtb__111, dtb__112) -> (v_hasPIntZero dtb__78)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 454 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_natLitCaseAlts = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (match dtb__113 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__115; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__116 } -> (match dtb__115 with
  | Frontend_dAst.C_Pat_PInt (dtb__117, dtb__118) -> (v_natLitCaseAlts dtb__114)
  | Frontend_dAst.C_Pat_PVar (dtb__119, dtb__120) -> (v_natLitCaseAlts dtb__114)
  | Frontend_dAst.C_Pat_PWild (dtb__121) -> (v_natLitCaseAlts dtb__114)
  | Frontend_dAst.C_Pat_PAs (dtb__122, dtb__123, dtb__124) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__125, dtb__126, dtb__127) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__128, dtb__129) -> false
  | Frontend_dAst.C_Pat_PRecord (dtb__130, dtb__131, dtb__132) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 466 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_natLitCaseHasCatchAll = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__133, dtb__134) -> (match dtb__133 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__135; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__136 } -> (match dtb__135 with
  | Frontend_dAst.C_Pat_PVar (dtb__137, dtb__138) -> true
  | Frontend_dAst.C_Pat_PWild (dtb__139) -> true
  | Frontend_dAst.C_Pat_PAs (dtb__140, dtb__141, dtb__142) -> (v_natLitCaseHasCatchAll dtb__134)
  | Frontend_dAst.C_Pat_PCon (dtb__143, dtb__144, dtb__145) -> (v_natLitCaseHasCatchAll dtb__134)
  | Frontend_dAst.C_Pat_PInt (dtb__146, dtb__147) -> (v_natLitCaseHasCatchAll dtb__134)
  | Frontend_dAst.C_Pat_PStr (dtb__148, dtb__149) -> (v_natLitCaseHasCatchAll dtb__134)
  | Frontend_dAst.C_Pat_PRecord (dtb__150, dtb__151, dtb__152) -> (v_natLitCaseHasCatchAll dtb__134)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 613 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_perfShortOf = (fun (last : string) -> (if ((B_dData_dString.v_endsWith "Op") last) then (let n = (String.length last) in (if (n > 2) then (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring 0) (B_dData_dNat.v_fromIntClamp (n - 2))) last))) else B_dData_dMaybe.C_Maybe_Nothing)) else B_dData_dMaybe.C_Maybe_Nothing))

# 622 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_perfFamilyOfCanonical = (fun (canon : string) -> (match (v_perfShortOf (Base_dSource.v_lastSeg canon)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__153) -> (B_dData_dMaybe.C_Maybe_Just ((C_PerfFamily_PerfFamily (canon, (Base_dSource.v_prefixOfName canon), dtb__153))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 630 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_perfFamilyOfValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__154) -> (match dtb__154 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__155, dtb__156) -> (v_perfFamilyOfCanonical dtb__155)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 637 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_performOperand = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__157, dtb__158, dtb__159) -> (match dtb__157 with
  | Frontend_dAst.C_Expr_EVar (dtb__160, dtb__161) -> (match dtb__158 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (match dtb__163 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut10 = (Frontend_dReserved.v_classify dtb__160) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> (match dtb__164 with
  | Frontend_dReserved.C_Reserved_RsPerform -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__162; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__159) }))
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

# 645 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_instArgOperand = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__165, dtb__166, dtb__167) -> (match dtb__165 with
  | Frontend_dAst.C_Expr_EVar (dtb__168, dtb__169) -> (match dtb__166 with
  | B_dData_dList.C_List__x58__x58_ (dtb__170, dtb__171) -> (match dtb__171 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut10 = (Frontend_dReserved.v_classify dtb__168) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__172) -> (match dtb__172 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> (B_dData_dMaybe.C_Maybe_Just (dtb__170))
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

# 653 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_appAtOperand = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__173, dtb__174, dtb__175) -> (match dtb__173 with
  | Frontend_dAst.C_Expr_EVar (dtb__176, dtb__177) -> (match dtb__174 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> (match dtb__179 with
  | B_dData_dList.C_List__x58__x58_ (dtb__180, dtb__181) -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__176) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> (match dtb__182 with
  | Frontend_dReserved.C_Reserved_RsAppAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__178; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__180; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__181 }))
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

# 661 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_appAtCallExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__183, dtb__184, dtb__185) -> (match dtb__183 with
  | Frontend_dAst.C_Expr_EVar (dtb__186, dtb__187) -> (match dtb__184 with
  | B_dData_dList.C_List__x58__x58_ (dtb__188, dtb__189) -> (match dtb__189 with
  | B_dData_dList.C_List__x58__x58_ (dtb__190, dtb__191) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (dtb__188, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsInstArg), dtb__185)), (B_dData_dList.C_List__x58__x58_ (dtb__190, B_dData_dList.C_List_Nil)), dtb__185)), dtb__191)), dtb__185))))
  | _ -> (Base_dDiag.v_icInternal "malformed @ marker")
)
  | _ -> (Base_dDiag.v_icInternal "malformed @ marker")
)
  | _ -> (Base_dDiag.v_icInternal "malformed @ marker")
)
  | _ -> (Base_dDiag.v_icInternal "malformed @ marker")
))

# 689 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOperand = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__192, dtb__193, dtb__194) -> (match dtb__192 with
  | Frontend_dAst.C_Expr_EVar (dtb__195, dtb__196) -> (match dtb__193 with
  | B_dData_dList.C_List__x58__x58_ (dtb__197, dtb__198) -> (match dtb__198 with
  | B_dData_dList.C_List__x58__x58_ (dtb__199, dtb__200) -> (match dtb__200 with
  | B_dData_dList.C_List__x58__x58_ (dtb__201, dtb__202) -> (match dtb__202 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut16 = (Frontend_dReserved.v_classify dtb__195) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__203) -> (match dtb__203 with
  | Frontend_dReserved.C_Reserved_RsHandle -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__197; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__199; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__201 }))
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

# 707 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleFamilyOfCtor = (fun (ec : Elab_dTypes.t_Ec) (cname : string) (sp : Base_dSource.t_Span) -> (match ((Elab_dMeta.v_ctorFamilyNameOf ec) cname) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__204) -> (Base_dDiag.C_Check_OkC (dtb__204))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (cname))) cname)
  | _ -> failwith "DT: impossible branch"
))

# 697 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleClauseFamily = (fun (ec : Elab_dTypes.t_Ec) (cname : string) (sp : Base_dSource.t_Span) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify cname) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__205) -> (match dtb__205 with
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__206, dtb__207) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) sp) B_dData_dMaybe.C_Maybe_Nothing) dtb__206) dtb__207)) (fun (canon : string) -> (((v_handleFamilyOfCtor ec) canon) sp)))
  | _ -> (((v_handleFamilyOfCtor ec) cname) sp)
)
  | _ -> (((v_handleFamilyOfCtor ec) cname) sp)
)))

# 714 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleClauseFamilyOfPat = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PCon (dtb__208, dtb__209, dtb__210) -> (((v_handleClauseFamily mc0) dtb__208) (Frontend_dAst.v_nodeRefSpan dtb__210))
  | _ -> (Base_dDiag.v_icInternal "handle mirror case pattern is not a constructor")
))

# 719 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_handleCheckFamilies = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__211, dtb__212) -> (match dtb__211 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__213; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__214 } -> (match ((v_handleClauseFamilyOfPat mc0) dtb__213) with
  | Base_dDiag.C_Check_ErrC (dtb__215) -> (Base_dDiag.C_Check_ErrC (dtb__215))
  | Base_dDiag.C_Check_OkC (dtb__216) -> (if (dtb__216 = mc1) then (((v_handleCheckFamilies mc0) mc1) dtb__212) else ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_patSpan dtb__213)) (Base_dDiagnostics_dTc.C_TcErr_HandleClauseFamilyMismatch (mc1, dtb__216))) mc1) dtb__216))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 731 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleClauseFamilies = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__217, dtb__218) -> (match dtb__217 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__219; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__220 } -> (match ((v_handleClauseFamilyOfPat mc0) dtb__219) with
  | Base_dDiag.C_Check_ErrC (dtb__221) -> (Base_dDiag.C_Check_ErrC (dtb__221))
  | Base_dDiag.C_Check_OkC (dtb__222) -> (((v_handleCheckFamilies mc0) dtb__222) dtb__218)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "handle marker has no operation clause")
  | _ -> failwith "DT: impossible branch"
))

# 763 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isUniverseTerm = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__223) -> true
  | _ -> false
))

# 749 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_countOpArrows = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__224) -> (B_dData_dMaybe.C_Maybe_Just (0))
  | Core_dTerm.C_Term_TPi (dtb__225, dtb__226, dtb__227, dtb__228, dtb__229) -> (if dtb__226 then (v_countOpArrows dtb__229) else (if (v_isUniverseTerm dtb__228) then (match (v_countOpArrows dtb__229) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__230) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__230 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 743 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOpArity = (fun (kind : Core_dTerm.t_Term) -> (match (v_countOpArrows kind) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__231) -> (if (dtb__231 >= 1) then (B_dData_dMaybe.C_Maybe_Just ((dtb__231 - 1))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 768 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_handleHoleArgs = (fun (k : int) (sp : Frontend_dAst.t_NodeRef) -> (if (k <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("_", sp)), ((v_handleHoleArgs (k - 1)) sp)))))

# 772 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOpArg = (fun (canon : string) (k : int) (sp : Frontend_dAst.t_NodeRef) -> (if (k <= 0) then (Frontend_dAst.C_Expr_EVar (canon, sp)) else (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (canon, sp)), ((v_handleHoleArgs k) sp), sp))))

# 778 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleSigArg = (fun (canon : string) (k : int) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effSigFnName, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleSigBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((((v_handleOpArg canon) k) sp), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleSigBinderName, sp)), B_dData_dList.C_List_Nil)), sp)), sp)), B_dData_dList.C_List_Nil)), sp)))

# 797 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOpKind = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (canon : string) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) canon) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtDataKind dtb__232)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Elab_dMeta.v_globalsLookup canon) globals) ec)
  | _ -> failwith "DT: impossible branch"
))

# 804 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleRetArg = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__233, dtb__234) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__233) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__235) -> (match dtb__235 with
  | Frontend_dReserved.C_Reserved_RsHandleNoRet -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_handleRetBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleRetBinderName, dtb__234)), dtb__234))
  | _ -> (Frontend_dAst.C_Expr_EVar (dtb__233, dtb__234))
)
  | _ -> (Frontend_dAst.C_Expr_EVar (dtb__233, dtb__234))
))
  | _ -> mc0
))

# 787 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCall = (fun (headMode : bool) (nameArg : Frontend_dAst.t_Expr) (canon : string) (k : int) (comp : Frontend_dAst.t_Expr) (ret : Frontend_dAst.t_Expr) (opH : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> (let fnName = (if headMode then Base_dIntrinsics.v_effHandleWithAtName else Base_dIntrinsics.v_effHandleWithName) in (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (fnName, sp)), (B_dData_dList.C_List__x58__x58_ (nameArg, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (canon, sp)), (B_dData_dList.C_List__x58__x58_ ((((v_handleSigArg canon) k) sp), (B_dData_dList.C_List__x58__x58_ (comp, (B_dData_dList.C_List__x58__x58_ ((v_handleRetArg ret), (B_dData_dList.C_List__x58__x58_ (opH, B_dData_dList.C_List_Nil)))))))))))), sp))))

# 815 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_opFamilyArityOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (canon : string) (sp : Base_dSource.t_Span) -> (match (((v_handleOpKind globals) ec) canon) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_HandleFamilyUnsupported (canon))) canon)
  | B_dData_dMaybe.C_Maybe_Just (dtb__236) -> (match (v_handleOpArity dtb__236) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_HandleFamilyUnsupported (canon))) canon)
  | B_dData_dMaybe.C_Maybe_Just (dtb__237) -> (Base_dDiag.C_Check_OkC (dtb__237))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 670 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_performCallExpr = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (opTy : Core_dTerm.t_Value) (op : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (let nd_uscrut5 = ((v_perfFamilyOfValue ec) opTy) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> (match dtb__238 with
  | C_PerfFamily_PerfFamily (dtb__239, dtb__240, dtb__241) -> ((Base_dCommon.v_bind ((((v_opFamilyArityOf globals) ec) dtb__239) sp)) (fun (k : int) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effPerformCoreName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("_", (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (dtb__239, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ ((((v_handleSigArg dtb__239) k) (Frontend_dAst.v_detachedNodeRef sp)), (B_dData_dList.C_List__x58__x58_ (op, B_dData_dList.C_List_Nil)))))))), (Frontend_dAst.v_detachedNodeRef sp)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_EffResFamilyMissing (((Core_dEval.v_showValueAt 6) opTy)))) ((Core_dEval.v_showValueAt 6) opTy))
  | _ -> failwith "DT: impossible branch"
)))

# 870 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isSimpleComp = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__242, dtb__243) -> true
  | _ -> false
))

# 883 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCandidatesHeadFirst = (B_dData_dList.C_List__x58__x58_ (C_HandleCandidate_HandleAtDefault, (B_dData_dList.C_List__x58__x58_ (C_HandleCandidate_HandleAtHole, (B_dData_dList.C_List__x58__x58_ (C_HandleCandidate_HandleRowRem, B_dData_dList.C_List_Nil))))))

# 888 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCandidatesRowFirst = (B_dData_dList.C_List__x58__x58_ (C_HandleCandidate_HandleRowRem, (B_dData_dList.C_List__x58__x58_ (C_HandleCandidate_HandleAtHole, (B_dData_dList.C_List__x58__x58_ (C_HandleCandidate_HandleAtDefault, B_dData_dList.C_List_Nil))))))

# 892 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCandidateOrder = (fun (mc0 : bool) -> (if mc0 then v_handleCandidatesRowFirst else v_handleCandidatesHeadFirst))

# 900 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstSuccessElseFirstError = (fun mc0 mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__244, dtb__245) -> (match (mc0 dtb__244) with
  | Base_dDiag.C_Check_OkC (dtb__246) -> (Base_dDiag.C_Check_OkC (dtb__246))
  | Base_dDiag.C_Check_ErrC (dtb__247) -> (match ((v_firstSuccessElseFirstError mc0) dtb__245) with
  | Base_dDiag.C_Check_OkC (dtb__248) -> (Base_dDiag.C_Check_OkC (dtb__248))
  | Base_dDiag.C_Check_ErrC (dtb__249) -> (Base_dDiag.C_Check_ErrC (dtb__247))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "handle candidate table is empty")
  | _ -> failwith "DT: impossible branch"
))

# 1048 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordTypeOf = (fun (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) ty) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__250) -> (match dtb__250 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__251, dtb__252) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) dtb__251) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__253) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__253) then (let nd_uscrut8 = (Elab_dTypes.v_dtDataCtors dtb__253) in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__254, dtb__255) -> (match dtb__255 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__253; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__254; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__252 }))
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

# 1068 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_recordFieldPatsFrom = (fun (i : int) (remaining : int) (sp : Base_dSource.t_Span) -> (if (remaining <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ((Frontend_dReserved.v_recordProjBinderName i), (Frontend_dAst.v_detachedNodeRef sp))), (((v_recordFieldPatsFrom (i + 1)) (remaining - 1)) sp)))))

# 1064 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldPats = (fun (n : int) (sp : Base_dSource.t_Span) -> (((v_recordFieldPatsFrom 0) n) sp))

# 1081 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordFieldLookupGo = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__256, dtb__257) -> (if ((dtb__256).Elab_dTypes.f_DtFieldMeta_dtFieldName = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (dtb__256).Elab_dTypes.f_DtFieldMeta_dtFieldIndex; B_dData_dTuple.f_Tuple3_t3_u1 = mc2; B_dData_dTuple.f_Tuple3_t3_u2 = (dtb__256).Elab_dTypes.f_DtFieldMeta_dtFieldType })) else (((v_recordFieldLookupGo mc0) dtb__257) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1078 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldLookup = (fun (fname : string) (dd : Elab_dTypes.t_DtData) -> (((v_recordFieldLookupGo fname) (Elab_dTypes.v_dtDataFields dd)) (B_dData_dList.v_length (Elab_dTypes.v_dtDataFields dd))))

# 1090 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdateUnknownGo = (fun (mc0 : Elab_dTypes.t_DtData) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__258, dtb__259) -> (match dtb__258 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__260; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__261 } -> (match ((v_recordFieldLookup dtb__260) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__260))
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> ((v_recordUpdateUnknownGo mc0) dtb__259)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1098 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdateUnknown = (fun (dd : Elab_dTypes.t_DtData) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_recordUpdateUnknownGo dd) fields))

# 1102 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdateValueFor = (fun (mc0 : string) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__263, dtb__264) -> (match dtb__263 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__265; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__266 } -> (if (dtb__265 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__266)) else ((v_recordUpdateValueFor mc0) dtb__264))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1108 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdateArg = (fun (i : int) (f : Elab_dTypes.t_DtFieldMeta) (provided : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (match ((v_recordUpdateValueFor (f).Elab_dTypes.f_DtFieldMeta_dtFieldName) provided) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__267) -> dtb__267
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_recordProjBinderName i), (Frontend_dAst.v_detachedNodeRef sp)))
  | _ -> failwith "DT: impossible branch"
))

# 1115 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_recordUpdateArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) (mc2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__268, dtb__269) -> (B_dData_dList.C_List__x58__x58_ (((((v_recordUpdateArg mc0) dtb__268) mc2) mc3), ((((v_recordUpdateArgs (mc0 + 1)) dtb__269) mc2) mc3)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1121 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdatedIndices = (fun (mc0 : Elab_dTypes.t_DtData) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__270, dtb__271) -> (match dtb__270 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__272; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__273 } -> (let nd_uscrut9 = ((v_recordFieldLookup dtb__272) mc0) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_recordUpdatedIndices mc0) dtb__271)
  | B_dData_dMaybe.C_Maybe_Just (dtb__274) -> (match dtb__274 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__275; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__276; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__277 } -> (B_dData_dList.C_List__x58__x58_ (dtb__275, ((v_recordUpdatedIndices mc0) dtb__271)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1153 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldPlan = (fun (ec : Elab_dTypes.t_Ec) (baseTy : Core_dTerm.t_Value) (fname : string) (sp : Base_dSource.t_Span) -> (let nd_uscrut4 = ((v_recordTypeOf ec) baseTy) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (match dtb__278 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__279; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__280; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__281 } -> (let nd_uscrut13 = ((v_recordFieldLookup fname) dtb__279) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> (match dtb__282 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__283; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__284; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__285 } -> (Base_dDiag.C_Check_OkC ({ f_FieldAccessPlan_planData = dtb__279; f_FieldAccessPlan_planCtor = dtb__280; f_FieldAccessPlan_planIdxs = dtb__281; f_FieldAccessPlan_planRecord = (dtb__279).Elab_dTypes.f_DtData_dtDataName; f_FieldAccessPlan_planField = dtb__283; f_FieldAccessPlan_planFieldCount = dtb__284; f_FieldAccessPlan_planType = ((Core_dEval.v_eval (B_dData_dList.v_reverse dtb__281)) dtb__285) }))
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

# 1164 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdatePlan = (fun (ec : Elab_dTypes.t_Ec) (baseTy : Core_dTerm.t_Value) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (let nd_uscrut4 = ((v_recordTypeOf ec) baseTy) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__286) -> (match dtb__286 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__287; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__288; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__289 } -> (match ((v_recordUpdateUnknown dtb__287) fields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__290) -> ((Elab_dTypes.v_errAt sp) ("record type has no field " ^ dtb__290))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let fs = (Elab_dTypes.v_dtDataFields dtb__287) in (let bodyArgs = ((((v_recordUpdateArgs 0) fs) fields) sp) in (Base_dDiag.C_Check_OkC ({ f_UpdateAccessPlan_upData = dtb__287; f_UpdateAccessPlan_upCtor = dtb__288; f_UpdateAccessPlan_upIdxs = dtb__289; f_UpdateAccessPlan_upRecord = (dtb__287).Elab_dTypes.f_DtData_dtDataName; f_UpdateAccessPlan_upFieldCount = (B_dData_dList.v_length fs); f_UpdateAccessPlan_upFieldIndices = ((v_recordUpdatedIndices dtb__287) fields); f_UpdateAccessPlan_upBodyArgs = bodyArgs }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) "cannot resolve record type for update; add a type signature")
  | _ -> failwith "DT: impossible branch"
)))

# 1179 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_hasFieldDictName = (Elab_dMeta.v_dictTypeName Base_dIntrinsics.v_hasFieldClassName)

# 1189 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctxHasFieldDictGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : string) (mc5 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__291, dtb__292) -> (match dtb__291 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__293; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__294 } -> (let nd_uscrut13 = ((Elab_dTypes.v_forceVal mc3) (((Elab_dTypes.v_varTypeValue mc2) mc1) dtb__294)) in (match nd_uscrut13 with
  | Core_dTerm.C_Value_VNeutral (dtb__295) -> (match dtb__295 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__296, dtb__297) -> (if (dtb__296 = v_hasFieldDictName) then (let nd_uscrut17 = dtb__297 in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__298, dtb__299) -> (match dtb__299 with
  | B_dData_dList.C_List__x58__x58_ (dtb__300, dtb__301) -> (match dtb__301 with
  | B_dData_dList.C_List__x58__x58_ (dtb__302, dtb__303) -> (let nd_uscrut27 = ((Elab_dTypes.v_forceVal mc3) dtb__298) in (match nd_uscrut27 with
  | Core_dTerm.C_Value_VNeutral (dtb__304) -> (match dtb__304 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__305, dtb__306) -> (match dtb__306 with
  | B_dData_dList.C_List__x58__x58_ (dtb__307, dtb__308) -> (match dtb__307 with
  | Core_dTerm.C_Value_VStr (dtb__309) -> (if (dtb__309 = mc4) then (match ((((Elab_dMeta.v_convEc mc3) (Elab_dTypes.v_ctxDepth mc2)) dtb__300) mc5) with
  | Base_dDiag.C_Check_OkC (dtb__310) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TVar (dtb__293, mc1, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__302; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__310 }))
  | Base_dDiag.C_Check_ErrC (dtb__311) -> ((((((v_ctxHasFieldDictGo dtb__292) (mc1 + 1)) mc2) mc3) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
) else ((((((v_ctxHasFieldDictGo dtb__292) (mc1 + 1)) mc2) mc3) mc4) mc5))
  | _ -> ((((((v_ctxHasFieldDictGo dtb__292) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__292) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__292) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__292) (mc1 + 1)) mc2) mc3) mc4) mc5)
))
  | _ -> ((((((v_ctxHasFieldDictGo dtb__292) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__292) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__292) (mc1 + 1)) mc2) mc3) mc4) mc5)
)) else ((((((v_ctxHasFieldDictGo dtb__292) (mc1 + 1)) mc2) mc3) mc4) mc5))
  | _ -> ((((((v_ctxHasFieldDictGo dtb__292) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__292) (mc1 + 1)) mc2) mc3) mc4) mc5)
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1185 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctxHasFieldDict = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fname : string) (baseTy : Core_dTerm.t_Value) -> ((((((v_ctxHasFieldDictGo (ctx).Elab_dTypes.f_Ctx_ctxItems) 0) ctx) ec) fname) baseTy))

# 1217 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_hasFieldAccessFuel = (fun (_ufuel : int) (_uglobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (baseTerm : Core_dTerm.t_Term) (baseTy : Core_dTerm.t_Value) (fname : string) (sp : Base_dSource.t_Span) -> (let nd_uscrut8 = ((Elab_dTypes.v_forceVal ec) baseTy) in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__312) -> (match dtb__312 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__313, dtb__314) -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["type "; dtb__313; " is not a record"]))
  | _ -> (let nd_uscrut10 = ((((v_ctxHasFieldDict ctx) ec) fname) baseTy) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__315) -> (match dtb__315 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__316; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__317; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__318 } -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let labelTerm = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldLabelName)), (Core_dTerm.C_Term_TStr (fname)), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)) in (let proj = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldGetFieldName)), labelTerm, Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) baseTy), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) dtb__317), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), dtb__316, Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty)), baseTerm, Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__317; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__318 })))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["cannot resolve field "; fname; "; add a HasField (Field \""; fname; "\") constraint or a record type annotation"]))
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut9 = ((((v_ctxHasFieldDict ctx) ec) fname) baseTy) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__319) -> (match dtb__319 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__320; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__321; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__322 } -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let labelTerm = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldLabelName)), (Core_dTerm.C_Term_TStr (fname)), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)) in (let proj = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldGetFieldName)), labelTerm, Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) baseTy), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) dtb__321), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), dtb__320, Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty)), baseTerm, Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__321; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__322 })))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["cannot resolve field "; fname; "; add a HasField (Field \""; fname; "\") constraint or a record type annotation"]))
  | _ -> failwith "DT: impossible branch"
))
)))

# 1488 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_listLitElems = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__323, dtb__324, dtb__325) -> (match dtb__323 with
  | Frontend_dAst.C_Expr_EVar (dtb__326, dtb__327) -> (match dtb__324 with
  | B_dData_dList.C_List__x58__x58_ (dtb__328, dtb__329) -> (match dtb__329 with
  | B_dData_dList.C_List__x58__x58_ (dtb__330, dtb__331) -> (match dtb__331 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut13 = (Frontend_dReserved.v_classify dtb__326) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__332) -> (match dtb__332 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((v_listLitConsTail dtb__328) dtb__330)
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
  | Frontend_dAst.C_Expr_EVar (dtb__333, dtb__334) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__333) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__335) -> (match dtb__335 with
  | Frontend_dReserved.C_Reserved_RsListNil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 1500 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_listLitConsTail = (fun (h : Frontend_dAst.t_Expr) (t : Frontend_dAst.t_Expr) -> (match (v_listLitElems t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__336) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (h, dtb__336))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1507 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_findCtorByShort = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__337, dtb__338) -> (if ((Frontend_dAst.v_ctorShortName (Elab_dTypes.v_dtCtorName dtb__337)) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__337)) else ((v_findCtorByShort mc0) dtb__338))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1513 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_litFamilyCtor = (fun (ec : Elab_dTypes.t_Ec) (fam : string) (short : string) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> ((v_findCtorByShort short) (Elab_dTypes.v_dtDataCtors dtb__339))
  | _ -> failwith "DT: impossible branch"
))

# 1520 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandListLitGo = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__340, dtb__341) -> ((Base_dCommon.v_bind ((((v_expandListLitGo mc0) mc1) dtb__341) mc3)) (fun (t : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, (Frontend_dAst.v_detachedNodeRef mc3))), (B_dData_dList.C_List__x58__x58_ (dtb__340, (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef mc3)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef mc3)))))
  | _ -> failwith "DT: impossible branch"
))

# 1531 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowAtParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__342, dtb__343, dtb__344) -> (match dtb__342 with
  | Frontend_dAst.C_Expr_EVar (dtb__345, dtb__346) -> (match dtb__343 with
  | B_dData_dList.C_List__x58__x58_ (dtb__347, dtb__348) -> (match dtb__348 with
  | B_dData_dList.C_List__x58__x58_ (dtb__349, dtb__350) -> (match dtb__350 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut13 = (Frontend_dReserved.v_classify dtb__345) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__351) -> (match dtb__351 with
  | Frontend_dReserved.C_Reserved_RsRowAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__347; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__349 }))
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

# 1538 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_appAtParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__352, dtb__353, dtb__354) -> (match dtb__352 with
  | Frontend_dAst.C_Expr_EVar (dtb__355, dtb__356) -> (match dtb__353 with
  | B_dData_dList.C_List__x58__x58_ (dtb__357, dtb__358) -> (match dtb__358 with
  | B_dData_dList.C_List__x58__x58_ (dtb__359, dtb__360) -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__355) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__361) -> (match dtb__361 with
  | Frontend_dReserved.C_Reserved_RsAppAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__357; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__359; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__360 }))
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

# 1556 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_applyExtra = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> (Frontend_dAst.C_Expr_EApp (mc0, mc1, (Frontend_dAst.v_exprRef mc0)))
))

# 1547 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryParts = (fun (e : Frontend_dAst.t_Expr) -> (match (v_rowAtParts e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__362) -> (B_dData_dMaybe.C_Maybe_Just (dtb__362))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut2 = (v_appAtParts e) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__363) -> (match dtb__363 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__364; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__365; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__366 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyExtra dtb__364) dtb__366); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__365 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 1561 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitLabel = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = (v_rowEntryParts e) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> e
  | B_dData_dMaybe.C_Maybe_Just (dtb__367) -> (match dtb__367 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__368; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__369 } -> dtb__368
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1567 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitNameArg = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = (v_rowEntryParts e) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__370) -> (match dtb__370 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__371; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__372 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__372))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1573 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitNameExpr = (fun (e : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (match (v_rowLitNameArg e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__373) -> dtb__373
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EStr (Base_dIntrinsics.v_effDefaultInstance, (Frontend_dAst.v_detachedNodeRef sp)))
  | _ -> failwith "DT: impossible branch"
))

# 1596 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_wrapRowEntry = (fun (e : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effNamedName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ (((v_rowLitNameExpr e) sp), (B_dData_dList.C_List__x58__x58_ ((v_rowLitLabel e), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef sp))))

# 1592 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowConsEntry = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Base_dSource.t_Span) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__374, dtb__375, dtb__376) -> (match dtb__374 with
  | Frontend_dAst.C_Expr_EVar (dtb__377, dtb__378) -> (match dtb__375 with
  | B_dData_dList.C_List__x58__x58_ (dtb__379, dtb__380) -> (match dtb__380 with
  | B_dData_dList.C_List__x58__x58_ (dtb__381, dtb__382) -> (match dtb__382 with
  | B_dData_dList.C_List_Nil -> (if (dtb__377 = Base_dIntrinsics.v_effNamedName) then mc0 else ((v_wrapRowEntry mc0) mc1))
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

# 1589 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowConsArgs = (fun (e : Frontend_dAst.t_Expr) (t : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (B_dData_dList.C_List__x58__x58_ (((v_rowConsEntry e) sp), (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil)))))

# 1579 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandRowListLitGo = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__383, dtb__384) -> ((Base_dCommon.v_bind ((((v_expandRowListLitGo mc0) mc1) dtb__384) mc3)) (fun (t : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, (Frontend_dAst.v_detachedNodeRef mc3))), (((v_rowConsArgs dtb__383) t) mc3), (Frontend_dAst.v_detachedNodeRef mc3)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef mc3)))))
  | _ -> failwith "DT: impossible branch"
))

# 1607 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstCtorOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__385, dtb__386) -> (match (((v_litFamilyCtor mc0) mc1) dtb__385) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__387) -> (B_dData_dMaybe.C_Maybe_Just (dtb__387))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_firstCtorOf mc0) mc1) dtb__386)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1604 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_litFamilyCons = (fun (ec : Elab_dTypes.t_Ec) (fam : string) -> (((v_firstCtorOf ec) fam) (B_dData_dList.C_List__x58__x58_ ("::", (B_dData_dList.C_List__x58__x58_ ("Cons", B_dData_dList.C_List_Nil))))))

# 1615 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_expandListLit = (fun (ec : Elab_dTypes.t_Ec) (fam : string) (elems : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fam = Base_dIntrinsics.v_effRowFamilyName) then (match (((v_litFamilyCtor ec) fam) "Nil") with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> (match ((v_litFamilyCons ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__389) -> ((((v_expandRowListLitGo (Elab_dTypes.v_dtCtorName dtb__388)) (Elab_dTypes.v_dtCtorName dtb__389)) elems) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (match (((v_litFamilyCtor ec) fam) "Nil") with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__390) -> (match ((v_litFamilyCons ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> ((((v_expandListLitGo (Elab_dTypes.v_dtCtorName dtb__390)) (Elab_dTypes.v_dtCtorName dtb__391)) elems) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1633 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_listLitFamily = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) -> (match ((Elab_dMeta.v_expectedFamilyOf ec) expected) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__392) -> dtb__392
  | B_dData_dMaybe.C_Maybe_Nothing -> Base_dIntrinsics.v_listFamilyName
  | _ -> failwith "DT: impossible branch"
))

# 1640 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_expandArgListLit = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (a : Frontend_dAst.t_Expr) -> (match (v_listLitElems a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__393) -> ((((v_expandListLit ec) ((v_listLitFamily ec) ((Elab_dTypes.v_forceVal ec) dom))) dtb__393) (Frontend_dAst.v_exprSpan a))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (a))
  | _ -> failwith "DT: impossible branch"
))

# 1859 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitTerm = (fun (n : int) -> (Core_dTerm.C_Term_TNat (n)))

# 1864 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitResult = (fun (sp : Base_dSource.t_Span) (n : int) -> (if (n < 0) then ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NatLiteralOutOfRange) else (Base_dDiag.C_Check_OkC ((v_natLitTerm n)))))

# 1867 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natToIntTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("natToInt")), t, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)))

# 1870 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_intTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_intTypeName, B_dData_dList.C_List_Nil))))

# 1873 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_natTypeName, B_dData_dList.C_List_Nil))))

# 1877 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_floatTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_floatTypeName, B_dData_dList.C_List_Nil))))

# 1880 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isIntTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__394) -> (match dtb__394 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__395, dtb__396) -> (match dtb__396 with
  | B_dData_dList.C_List_Nil -> (dtb__395 = Base_dIntrinsics.v_intTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 1886 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNatTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__397) -> (match dtb__397 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__398, dtb__399) -> (match dtb__399 with
  | B_dData_dList.C_List_Nil -> (dtb__398 = Base_dIntrinsics.v_natTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 450 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitCaseFast = (fun (ec : Elab_dTypes.t_Ec) (scrutTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (if ((v_isNatTy ec) scrutTy) then (v_natLitCaseAlts alts) else false) then (v_natLitCaseHasCatchAll alts) else false))

# 1893 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isFloatTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__400) -> (match dtb__400 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__401, dtb__402) -> (match dtb__402 with
  | B_dData_dList.C_List_Nil -> (dtb__401 = Base_dIntrinsics.v_floatTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 1355 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_skipArithSpecForExpected = (fun (ec : Elab_dTypes.t_Ec) (name : string) (expected : Core_dTerm.t_Value) -> (match ((Elab_dDict.v_numMethodOpName ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__403) -> (if ((v_isIntTy ec) expected) then false else (if ((v_isNatTy ec) expected) then false else (if ((v_isFloatTy ec) expected) then false else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VMeta (dtb__404, dtb__405) -> false
  | _ -> true
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1372 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_skipArithSpecForHint = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__406) -> (((v_skipArithSpecForExpected mc0) mc1) dtb__406)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1900 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_coerceTerm = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (if (if ((v_isIntTy ec) expected) then ((v_isNatTy ec) actual) else false) then (B_dData_dMaybe.C_Maybe_Just ((v_natToIntTerm term))) else B_dData_dMaybe.C_Maybe_Nothing))

# 1905 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_coerceNatOperands = (fun (ec : Elab_dTypes.t_Ec) (aTy : Core_dTerm.t_Value) (bTy : Core_dTerm.t_Value) (aTerm : Core_dTerm.t_Term) (bTerm : Core_dTerm.t_Term) -> (if (if ((v_isNatTy ec) aTy) then ((v_isNatTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = v_intTyValue; B_dData_dTuple.f_Tuple2_t2_u1 = v_intTyValue }; B_dData_dTuple.f_Tuple3_t3_u1 = (v_natToIntTerm aTerm); B_dData_dTuple.f_Tuple3_t3_u2 = (v_natToIntTerm bTerm) })) else (if (if ((v_isNatTy ec) aTy) then ((v_isIntTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = v_intTyValue; B_dData_dTuple.f_Tuple2_t2_u1 = bTy }; B_dData_dTuple.f_Tuple3_t3_u1 = (v_natToIntTerm aTerm); B_dData_dTuple.f_Tuple3_t3_u2 = bTerm })) else (if (if ((v_isIntTy ec) aTy) then ((v_isNatTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = aTy; B_dData_dTuple.f_Tuple2_t2_u1 = v_intTyValue }; B_dData_dTuple.f_Tuple3_t3_u1 = aTerm; B_dData_dTuple.f_Tuple3_t3_u2 = (v_natToIntTerm bTerm) })) else B_dData_dMaybe.C_Maybe_Nothing))))

# 1923 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithOpNameOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) -> (if (mc1 = "+") then (B_dData_dMaybe.C_Maybe_Just ("+")) else (if (mc1 = "-") then (B_dData_dMaybe.C_Maybe_Just ("-")) else (if (mc1 = "*") then (B_dData_dMaybe.C_Maybe_Just ("*")) else (if (mc1 = "/") then (B_dData_dMaybe.C_Maybe_Just ("/")) else (if (Base_dSource.v_containsDot mc1) then ((Elab_dDict.v_numMethodOpName mc0) mc1) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 1930 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithNatName = (fun (mc0 : string) -> (if (mc0 = "+") then "natAdd" else (if (mc0 = "-") then "natSub" else (if (mc0 = "*") then "natMul" else "natDiv"))))

# 1938 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stampAppSpan = (fun (mc0 : Base_dSource.t_Span) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TApp (dtb__407, dtb__408, dtb__409, dtb__410) -> (Core_dTerm.C_Term_TApp (dtb__407, dtb__408, dtb__409, mc0))
  | _ -> mc1
))

# 1942 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_intApp2 = (fun (sp : Base_dSource.t_Span) (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (name)), a, Core_dTerm.C_Rig_Rig1, sp)), b, Core_dTerm.C_Rig_Rig1, sp)))

# 1945 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natApp2 = (fun (sp : Base_dSource.t_Span) (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((v_arithNatName name))), a, Core_dTerm.C_Rig_Rig1, sp)), b, Core_dTerm.C_Rig_Rig1, sp)))

# 1954 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithFloatName = (fun (mc0 : string) -> (if (mc0 = "+") then "bi_add_float" else (if (mc0 = "-") then "bi_sub_float" else (if (mc0 = "*") then "bi_mul_float" else "bi_div_float"))))

# 1950 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_floatApp2 = (fun (sp : Base_dSource.t_Span) (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((v_arithFloatName name))), a, Core_dTerm.C_Rig_Rig1, sp)), b, Core_dTerm.C_Rig_Rig1, sp)))

# 1960 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isEIntExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__411, dtb__412) -> (B_dData_dMaybe.C_Maybe_Just (dtb__411))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2095 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_literalClassLower = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (className : string) (methodName : string) (lit : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let dictDom = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName className), (B_dData_dList.C_List__x58__x58_ (((Elab_dTypes.v_forceVal ec) expected), B_dData_dList.C_List_Nil)))))) in (let nd_uscrut9 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec) dictDom) sp) in (match nd_uscrut9 with
  | Base_dDiag.C_Check_OkC (dtb__413) -> (match dtb__413 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__414; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__415 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (methodName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ (lit, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef sp))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__415 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__416) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 2105 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_exprFormName = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EFloat (dtb__417, dtb__418) -> "EFloat"
  | Frontend_dAst.C_Expr_EInterp (dtb__419, dtb__420) -> "EInterp"
  | Frontend_dAst.C_Expr_EDo (dtb__421, dtb__422) -> "EDo"
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__423, dtb__424, dtb__425) -> "ERecUpdate"
  | Frontend_dAst.C_Expr_ERecord (dtb__426, dtb__427, dtb__428) -> "ERecord"
  | Frontend_dAst.C_Expr_EField (dtb__429, dtb__430, dtb__431) -> "EField"
  | Frontend_dAst.C_Expr_ELet (dtb__432, dtb__433, dtb__434, dtb__435) -> "ELet"
  | Frontend_dAst.C_Expr_ECase (dtb__436, dtb__437, dtb__438) -> "ECase"
  | Frontend_dAst.C_Expr_EIf (dtb__439, dtb__440, dtb__441, dtb__442) -> "EIf"
  | Frontend_dAst.C_Expr_EPi (dtb__443, dtb__444, dtb__445, dtb__446, dtb__447, dtb__448) -> "EPi"
  | Frontend_dAst.C_Expr_EApp (dtb__449, dtb__450, dtb__451) -> "EApp"
  | Frontend_dAst.C_Expr_ELam (dtb__452, dtb__453, dtb__454) -> "ELam"
  | Frontend_dAst.C_Expr_EStr (dtb__455, dtb__456) -> "EStr"
  | Frontend_dAst.C_Expr_EInt (dtb__457, dtb__458) -> "EInt"
  | Frontend_dAst.C_Expr_EVar (dtb__459, dtb__460) -> "EVar"
  | _ -> failwith "DT: impossible branch"
))

# 2141 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueCandidateMatches = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (target : string) -> (let nd_uscrut5 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__461) -> (match dtb__461 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__462) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (dtb__462).Elab_dTypes.f_DtCtor_dtCtorType)) expected) with
  | Base_dDiag.C_Check_OkC (dtb__463) -> true
  | Base_dDiag.C_Check_ErrC (dtb__464) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__465) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__465)) expected) with
  | Base_dDiag.C_Check_OkC (dtb__466) -> true
  | Base_dDiag.C_Check_ErrC (dtb__467) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 2179 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripPiWithMetasFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec } else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__468, dtb__469, dtb__470, dtb__471, dtb__472) -> (let m = (Elab_dTypes.v_ecNext ec) in (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__473; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__474 } -> ((((v_stripPiWithMetasFuel (fuel - 1)) ctx) dtb__474) ((Core_dEval.v_applyClosure dtb__472) (Core_dTerm.C_Value_VMeta (m, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec }
)))

# 2176 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stripPiWithMetas = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_stripPiWithMetasFuel 64) ctx) ec) v))

# 2167 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueAppResultMatches = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (v : Core_dTerm.t_Value) -> (match (((v_stripPiWithMetas ctx) ec) v) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__475; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__476 } -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl dtb__476)) (Elab_dTypes.v_ecSolsP dtb__476)) (Elab_dTypes.v_ctxDepth ctx)) dtb__475) expected) with
  | Base_dDiag.C_Check_OkC (dtb__477) -> true
  | Base_dDiag.C_Check_ErrC (dtb__478) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2158 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueAppCandidateMatches = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (target : string) -> (let nd_uscrut5 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__479) -> (match dtb__479 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__480) -> ((((v_overValueAppResultMatches ctx) ec) expected) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (dtb__480).Elab_dTypes.f_DtCtor_dtCtorType))
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__481) -> ((((v_overValueAppResultMatches ctx) ec) expected) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__481))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 2196 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripImplicitPisFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__482, dtb__483, dtb__484, dtb__485, dtb__486) -> (if dtb__483 then (let m = (Elab_dTypes.v_ecNext ec) in (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__487; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__488 } -> ((((v_stripImplicitPisFuel (fuel - 1)) ctx) dtb__488) ((Core_dEval.v_applyClosure dtb__486) (Core_dTerm.C_Value_VMeta (m, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__485; B_dData_dTuple.f_Tuple2_t2_u1 = ec })))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 2193 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stripImplicitPis = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_stripImplicitPisFuel 64) ctx) ec) v))

# 2235 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_selectByBools = (fun (mc0 : string B_dData_dList.t_List) (mc1 : bool B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__489, dtb__490) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> ((v_selectByBools dtb__490) B_dData_dList.C_List_Nil)
  | B_dData_dList.C_List__x58__x58_ (dtb__491, dtb__492) -> (if dtb__491 then (B_dData_dList.C_List__x58__x58_ (dtb__489, ((v_selectByBools dtb__490) dtb__492))) else ((v_selectByBools dtb__490) dtb__492))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2260 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverValueTarget = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (short : string) (targets : string B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let nd_uscrut7 = ((B_dData_dList.v_filter ((((v_overValueCandidateMatches globals) ctx) ec) expected)) targets) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__493, dtb__494) -> (match dtb__494 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__493))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)))

# 2566 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_patHasOverCtor = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__495, dtb__496, dtb__497) -> (v_anyFieldHasOverCtor dtb__496)
  | Frontend_dAst.C_Pat_PAs (dtb__498, dtb__499, dtb__500) -> (v_patHasOverCtor dtb__499)
  | Frontend_dAst.C_Pat_PCon (dtb__501, dtb__502, dtb__503) -> (if (Frontend_dReserved.v_isInternalSyntaxName dtb__501) then true else (v_anyPatHasOverCtor dtb__502))
  | _ -> false
))
# 2574 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_anyPatHasOverCtor = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__504, dtb__505) -> (if (v_patHasOverCtor dtb__504) then true else (v_anyPatHasOverCtor dtb__505))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 2579 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_anyFieldHasOverCtor = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__506, dtb__507) -> (match dtb__506 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__508; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__509 } -> (if (v_patHasOverCtor dtb__509) then true else (v_anyFieldHasOverCtor dtb__507))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2584 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_clausesHaveOverCtor = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__510, dtb__511) -> (match dtb__510 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__512; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__513 } -> (if (v_anyPatHasOverCtor dtb__512) then true else (v_clausesHaveOverCtor dtb__511))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2643 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstDomExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__514, dtb__515, dtb__516) -> (match dtb__514 with
  | Frontend_dAst.C_Expr_EVar (dtb__517, dtb__518) -> (if (dtb__517 = "->") then (match dtb__515 with
  | B_dData_dList.C_List__x58__x58_ (dtb__519, dtb__520) -> (B_dData_dMaybe.C_Maybe_Just (dtb__519))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EPi (dtb__521, dtb__522, dtb__523, dtb__524, dtb__525, dtb__526) -> (if dtb__522 then (v_firstDomExpr dtb__525) else (B_dData_dMaybe.C_Maybe_Just (dtb__524)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2648 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNatDomExpr = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__527) -> (match dtb__527 with
  | Frontend_dAst.C_Expr_EVar (dtb__528, dtb__529) -> (if (if (dtb__528 = "Nat") then true else (dtb__528 = "Nat.Nat")) then true else (dtb__528 = "Base.Data.Nat.Nat"))
  | _ -> false
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2639 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_sigStartsNat = (fun (mc0 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__530) -> (v_isNatDomExpr (v_firstDomExpr (dtb__530).Frontend_dAst.f_BindingSig_sigType))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2673 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_pairsToBindings = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__531, dtb__532) -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (B_dData_dTuple_dOps.v_firstOf dtb__531); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal ((B_dData_dTuple_dOps.v_secondOf dtb__531))); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty) }, (v_pairsToBindings dtb__532)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2679 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_altsToPairs = (fun (mc0 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__533, dtb__534) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__533).Frontend_dAst.f_Alt_altPat; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__533).Frontend_dAst.f_Alt_altBody }, (v_altsToPairs dtb__534)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 826 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprWith = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) (headMode : bool) (nameArg : Frontend_dAst.t_Expr) -> (let nd_uscrut6 = (v_handleOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__535) -> (match dtb__535 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__536; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__537; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__538 } -> (let nd_uscrut15 = dtb__538 in (match nd_uscrut15 with
  | Frontend_dAst.C_Expr_ELam (dtb__539, dtb__540, dtb__541) -> (match dtb__539 with
  | B_dData_dList.C_List__x58__x58_ (dtb__542, dtb__543) -> (match dtb__543 with
  | B_dData_dList.C_List__x58__x58_ (dtb__544, dtb__545) -> (match dtb__540 with
  | Frontend_dAst.C_Expr_ECase (dtb__546, dtb__547, dtb__548) -> ((Base_dCommon.v_bind ((v_handleClauseFamilies ec) (v_altsToPairs dtb__547))) (fun (fam : string) -> (let nd_uscrut29 = (v_perfFamilyOfCanonical fam) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__549) -> (match dtb__549 with
  | C_PerfFamily_PerfFamily (dtb__550, dtb__551, dtb__552) -> ((Base_dCommon.v_bind ((((v_opFamilyArityOf globals) ec) dtb__550) (Frontend_dAst.v_nodeRefSpan sp))) (fun (k : int) -> (Base_dDiag.C_Check_OkC (((((((((v_handleCall headMode) nameArg) dtb__550) k) dtb__536) dtb__537) dtb__538) sp)))))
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

# 842 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExpr = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_handleCallExprWith globals) ec) expr) sp) false) (Frontend_dAst.C_Expr_EVar ("_", sp))))

# 846 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprAt = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_handleCallExprWith globals) ec) expr) sp) true) (Frontend_dAst.C_Expr_EStr (Base_dIntrinsics.v_effDefaultInstance, sp))))

# 851 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprAtHole = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_handleCallExprWith globals) ec) expr) sp) true) (Frontend_dAst.C_Expr_EVar ("_", sp))))

# 875 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCandidateCall = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_Expr) (mc3 : Frontend_dAst.t_NodeRef) (mc4 : t_HandleCandidate) -> (match mc4 with
  | C_HandleCandidate_HandleRowRem -> ((((v_handleCallExpr mc0) mc1) mc2) mc3)
  | C_HandleCandidate_HandleAtHole -> ((((v_handleCallExprAtHole mc0) mc1) mc2) mc3)
  | C_HandleCandidate_HandleAtDefault -> ((((v_handleCallExprAt mc0) mc1) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
))

# 2683 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_localClausesToPairs = (fun (mc0 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__553, dtb__554) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__553).Frontend_dAst.f_LocalClause_lcPats; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__553).Frontend_dAst.f_LocalClause_lcBody }, (v_localClausesToPairs dtb__554)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2588 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandLocalFunsF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.C_Check_OkC (e)) else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__555, dtb__556) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__555, dtb__556))))
  | Frontend_dAst.C_Expr_EInt (dtb__557, dtb__558) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__557, dtb__558))))
  | Frontend_dAst.C_Expr_EStr (dtb__559, dtb__560) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__559, dtb__560))))
  | Frontend_dAst.C_Expr_EFloat (dtb__561, dtb__562) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__561, dtb__562))))
  | Frontend_dAst.C_Expr_ELam (dtb__563, dtb__564, dtb__565) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__564)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__563, b2, dtb__565))))))
  | Frontend_dAst.C_Expr_EApp (dtb__566, dtb__567, dtb__568) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__566)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandLocalFunsF (fuel - 1)) ec)) dtb__567)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__568))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__569, dtb__570, dtb__571, dtb__572, dtb__573, dtb__574) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__572)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__573)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__569, dtb__570, dtb__571, dom2, cod2, dtb__574))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__575, dtb__576, dtb__577, dtb__578) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandBindingF (fuel - 1)) ec)) dtb__575)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__576)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (binds2, body2, dtb__577, dtb__578))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__579, dtb__580, dtb__581) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__579)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandAltF (fuel - 1)) ec)) dtb__580)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__581))))))))
  | Frontend_dAst.C_Expr_EIf (dtb__582, dtb__583, dtb__584, dtb__585) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__582)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__583)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__584)) (fun (el2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, el2, dtb__585))))))))))
  | Frontend_dAst.C_Expr_EField (dtb__586, dtb__587, dtb__588) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__586)) (fun (base2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EField (base2, dtb__587, dtb__588))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__589, dtb__590, dtb__591) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (fun (fv : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (B_dData_dTuple_dOps.v_secondOf (Obj.magic fv)))) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic fv)); B_dData_dTuple.f_Tuple2_t2_u1 = v2 })))))) dtb__590)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (dtb__589, fields2, dtb__591))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__592, dtb__593, dtb__594) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__592)) (fun (base2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (fun (fv : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (B_dData_dTuple_dOps.v_secondOf (Obj.magic fv)))) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic fv)); B_dData_dTuple.f_Tuple2_t2_u1 = v2 })))))) dtb__593)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (base2, fields2, dtb__594))))))))
  | Frontend_dAst.C_Expr_EDo (dtb__595, dtb__596) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandDoStmtF (fuel - 1)) ec)) dtb__595)) (fun (stmts2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (stmts2, dtb__596))))))
  | Frontend_dAst.C_Expr_EInterp (dtb__597, dtb__598) -> (Base_dDiag.C_Check_OkC (e))
  | _ -> failwith "DT: impossible branch"
)))
# 2610 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandBindingF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind (((v_expandBindingValueF (fuel - 1)) ec) b)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ b with Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (e2)) })))))
# 2621 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandBindingValueF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__599) -> (((v_expandLocalFunsF (fuel - 1)) ec) dtb__599)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__600) -> (let pairs = (v_localClausesToPairs dtb__600) in (if (v_clausesHaveOverCtor pairs) then ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan (b).Frontend_dAst.f_Binding_bindRef)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor ("constructor pattern", "local function needs an explicit signature"))) "constructor pattern") "local function needs an explicit signature") else (if (if (Elab_dMatch.v_allPIntFirstCol pairs) then (v_sigStartsNat (b).Frontend_dAst.f_Binding_bindSig) else false) then (let missing = (if (Elab_dMatch.v_firstPIntHasZero pairs) then (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natSuccCtor) else (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natZeroCtor)) in (((Base_dDiagnostics_dTc.v_tcErr1 (Elab_dMatch.v_firstPatSpan pairs)) (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive (missing))) missing)) else ((Elab_dMatch.v_multiToExpr (Elab_dMeta.v_ctorFamilyTable ec)) pairs))))
  | _ -> failwith "DT: impossible branch"
))
# 2655 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandAltF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (alt : Frontend_dAst.t_Alt) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (alt).Frontend_dAst.f_Alt_altBody)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ alt with Frontend_dAst.f_Alt_altBody = b2 })))))
# 2661 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandDoStmtF = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_DoStmt) -> (match mc2 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__601, dtb__602) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandBindingF (mc0 - 1)) mc1)) dtb__601)) (fun (b2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (b2, dtb__602))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__603, dtb__604) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (mc0 - 1)) mc1) dtb__603)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (v2, dtb__604))))))
  | Frontend_dAst.C_DoStmt_DBind (dtb__605, dtb__606, dtb__607) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (mc0 - 1)) mc1) dtb__606)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (dtb__605, v2, dtb__607))))))
  | _ -> failwith "DT: impossible branch"
))

# 2695 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindingToExpr = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind (((v_expandBindingValueF (fuel - 1)) ec) b)) (fun (value : Frontend_dAst.t_Expr) -> (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__608) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsAscribe), (dtb__608).Frontend_dAst.f_BindingSig_sigRef)), (B_dData_dList.C_List__x58__x58_ (value, (B_dData_dList.C_List__x58__x58_ ((dtb__608).Frontend_dAst.f_BindingSig_sigType, B_dData_dList.C_List_Nil)))), (dtb__608).Frontend_dAst.f_BindingSig_sigRef))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (value))
  | _ -> failwith "DT: impossible branch"
))))

# 2688 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_letBindsToPairs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__609, dtb__610) -> ((Base_dCommon.v_bind (((v_bindingToExpr mc0) mc1) dtb__609)) (fun (e : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (mc0 - 1)) mc1) dtb__610)) (fun (r : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__609).Frontend_dAst.f_Binding_bindPat; B_dData_dTuple.f_Tuple2_t2_u1 = e }, r))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 2838 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripPisWithMetas = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__611, dtb__612, dtb__613, dtb__614, dtb__615) -> (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__616; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__617 } -> ((((v_stripPisWithMetas (fuel - 1)) ctx) dtb__617) ((Core_dEval.v_applyClosure dtb__615) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__616)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
)))

# 2853 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isMetaHeadedValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VMeta (dtb__618, dtb__619) -> true
  | _ -> false
))

# 2860 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isRigidHeadValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VFloat (dtb__620) -> false
  | Core_dTerm.C_Value_VIf (dtb__621, dtb__622, dtb__623) -> false
  | Core_dTerm.C_Value_VBool (dtb__624) -> false
  | Core_dTerm.C_Value_VStr (dtb__625) -> false
  | Core_dTerm.C_Value_VNat (dtb__626) -> false
  | Core_dTerm.C_Value_VInt (dtb__627) -> false
  | Core_dTerm.C_Value_VProj (dtb__628, dtb__629, dtb__630, dtb__631, dtb__632) -> false
  | Core_dTerm.C_Value_VCase (dtb__633, dtb__634) -> false
  | Core_dTerm.C_Value_VApp (dtb__635, dtb__636) -> false
  | Core_dTerm.C_Value_VMeta (dtb__637, dtb__638) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__639) -> (match dtb__639 with
  | Core_dTerm.C_Neutral_NVar (dtb__640, dtb__641, dtb__642) -> true
  | Core_dTerm.C_Neutral_NGlobal (dtb__643, dtb__644) -> true
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VLam (dtb__645, dtb__646, dtb__647) -> false
  | Core_dTerm.C_Value_VPi (dtb__648, dtb__649, dtb__650, dtb__651, dtb__652) -> false
  | Core_dTerm.C_Value_VType (dtb__653) -> false
  | Core_dTerm.C_Value_VCon (dtb__654, dtb__655) -> true
  | _ -> failwith "DT: impossible branch"
)))

# 2884 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_remainingExplicitPis = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then 0 else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__656, dtb__657, dtb__658, dtb__659, dtb__660) -> (let v2 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__656, (Elab_dTypes.v_ctxDepth ctx), B_dData_dList.C_List_Nil)))) in (let rest = ((((v_remainingExplicitPis (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__660) v2)) in (if dtb__657 then rest else (rest + 1))))
  | _ -> 0
)))

# 2902 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_tryUseHint = (fun (ctx : Elab_dTypes.t_Ctx) (expected : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) (piTy : Core_dTerm.t_Value) -> (let nd_uscrut4 = ((((v_stripPisWithMetas 64) ctx) ec) piTy) in (match nd_uscrut4 with
  | Base_dDiag.C_Check_OkC (dtb__661) -> (match dtb__661 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__662; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__663 } -> (let forcedRes = ((Elab_dTypes.v_forceVal dtb__663) dtb__662) in (if ((v_isMetaHeadedValue dtb__663) forcedRes) then (if ((v_isRigidHeadValue dtb__663) expected) then (match ((((Elab_dMeta.v_convEc dtb__663) (Elab_dTypes.v_ctxDepth ctx)) expected) forcedRes) with
  | Base_dDiag.C_Check_ErrC (dtb__664) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiag.C_Check_OkC (dtb__665) -> (B_dData_dMaybe.C_Maybe_Just (dtb__665))
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__666) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 2949 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_effRowAndResult = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__667) -> (match dtb__667 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__668, dtb__669) -> (match dtb__669 with
  | B_dData_dList.C_List__x58__x58_ (dtb__670, dtb__671) -> (match dtb__671 with
  | B_dData_dList.C_List__x58__x58_ (dtb__672, dtb__673) -> (if (dtb__668 = Base_dIntrinsics.v_effTypeName) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__670; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__672 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2955 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_effRowOfValue = (fun (v : Core_dTerm.t_Value) -> (match (v_effRowAndResult v) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__674) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__674)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2962 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNilRowValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VCon (dtb__675, dtb__676) -> (dtb__675 = Base_dIntrinsics.v_effRowNilCtor)
  | _ -> false
))

# 2969 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryLabelTail = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VCon (dtb__677, dtb__678) -> (if (dtb__677 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut3 = dtb__678 in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__679, dtb__680) -> (match dtb__680 with
  | B_dData_dList.C_List__x58__x58_ (dtb__681, dtb__682) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__679; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__681 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2980 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_shortGlobalName = (fun (g : string) -> (Base_dSource.v_lastSeg g))

# 2990 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_labelHeadArgs = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__683, dtb__684) -> ((v_labelHeadArgs (String.concat "" [mc0; " "; ((Core_dEval.v_showValueAt 6) dtb__683)])) dtb__684)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 2984 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLabelText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__685) -> (match dtb__685 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__686, dtb__687) -> ((v_labelHeadArgs (v_shortGlobalName dtb__686)) dtb__687)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)))

# 2995 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowNameText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VStr (dtb__688) -> dtb__688
  | _ -> ((Core_dEval.v_showValueAt 6) v)
))

# 3002 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryText = (fun (ec : Elab_dTypes.t_Ec) (n : Core_dTerm.t_Value) (h : Core_dTerm.t_Value) -> (if (((v_rowNameText ec) n) = "default") then ((v_rowLabelText ec) h) else (String.concat "" [((v_rowLabelText ec) h); "@"; ((v_rowNameText ec) n)])))

# 3010 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_namedLabelParts = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__689) -> (match dtb__689 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__690, dtb__691) -> (if (dtb__690 = Base_dIntrinsics.v_effNamedName) then (let nd_uscrut6 = dtb__691 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__692, dtb__693) -> (match dtb__693 with
  | B_dData_dList.C_List__x58__x58_ (dtb__694, dtb__695) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__692; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__694 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 3022 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryTextOf = (fun (ec : Elab_dTypes.t_Ec) (label : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((v_namedLabelParts ec) label) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_rowLabelText ec) label)
  | B_dData_dMaybe.C_Maybe_Just (dtb__696) -> (match dtb__696 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__697; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__698 } -> (((v_rowEntryText ec) dtb__697) dtb__698)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 3029 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowEffectLabels = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (row : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) row) with
  | Core_dTerm.C_Value_VCon (dtb__699, dtb__700) -> (if (dtb__699 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) else (if (dtb__699 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut5 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__699, dtb__700))) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__701) -> (match dtb__701 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__702; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__703 } -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) dtb__702) then B_dData_dMaybe.C_Maybe_Nothing else (match (((v_rowEffectLabels (fuel - 1)) ec) dtb__703) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__704) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (((v_rowEntryTextOf ec) dtb__702), dtb__704))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 3055 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowNonDefaultHostEntries = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (row : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match ((Elab_dTypes.v_forceVal ec) row) with
  | Core_dTerm.C_Value_VCon (dtb__705, dtb__706) -> (if (dtb__705 = Base_dIntrinsics.v_effRowNilCtor) then B_dData_dList.C_List_Nil else (if (dtb__705 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut5 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__705, dtb__706))) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__707) -> (match dtb__707 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__708; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__709 } -> (let rest = (((v_rowNonDefaultHostEntries (fuel - 1)) ec) dtb__709) in (let nd_uscrut13 = ((v_namedLabelParts ec) dtb__708) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> rest
  | B_dData_dMaybe.C_Maybe_Just (dtb__710) -> (match dtb__710 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__711; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__712 } -> (let nd_uscrut20 = ((Elab_dTypes.v_forceVal ec) dtb__712) in (match nd_uscrut20 with
  | Core_dTerm.C_Value_VNeutral (dtb__713) -> (match dtb__713 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__714, dtb__715) -> (if (Base_dIntrinsics.v_isBuiltinEffectTag dtb__714) then (if (((v_rowNameText ec) dtb__711) = "default") then rest else (B_dData_dList.C_List__x58__x58_ ((((v_rowEntryText ec) dtb__711) dtb__712), rest))) else rest)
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

# 3081 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_joinEffectLabels = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__716, dtb__717) -> (match dtb__717 with
  | B_dData_dList.C_List_Nil -> dtb__716
  | _ -> (String.concat "" [dtb__716; ", "; (v_joinEffectLabels dtb__717)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 3089 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_unhandledEffectLabel = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) -> (match (v_effRowOfValue ((Elab_dTypes.v_forceVal ec) expected)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__718) -> (if ((v_isNilRowValue ec) dtb__718) then (match (v_effRowOfValue ((Elab_dTypes.v_forceVal ec) actual)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__719) -> (match (((v_rowEffectLabels 64) ec) dtb__719) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__720) -> (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) dtb__720) B_dData_dList.C_List_Nil) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb__720)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 3111 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_sameLabelValue = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (let defs = (Elab_dTypes.v_ecDefTbl ec) in (let sols = (Elab_dTypes.v_ecSolsP ec) in (let fa = ((((Core_dEval.v_forceLabelArgs defs) sols) Core_dTerm.v_defaultFuel) a) in (let fb = ((((Core_dEval.v_forceLabelArgs defs) sols) Core_dTerm.v_defaultFuel) b) in (let nd_uscrut7 = (((Core_dEval.v_valueEqFuel Core_dTerm.v_defaultFuel) fa) fb) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__721) -> (if dtb__721 then true else false)
  | _ -> false
)))))))

# 3122 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowContainsValue = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (expected : Core_dTerm.t_Value) (label : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VCon (dtb__722, dtb__723) -> (if (dtb__722 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut6 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__722, dtb__723))) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__724) -> (match dtb__724 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__725; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__726 } -> (if (((v_sameLabelValue ec) label) dtb__725) then true else ((((v_rowContainsValue ec) (fuel - 1)) ((Elab_dTypes.v_forceVal ec) dtb__726)) label))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false)
  | _ -> false
)))

# 3137 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowSubValue = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (actual : Core_dTerm.t_Value) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) actual) with
  | Core_dTerm.C_Value_VCon (dtb__727, dtb__728) -> (if (dtb__727 = Base_dIntrinsics.v_effRowNilCtor) then true else (if (dtb__727 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut6 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__727, dtb__728))) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__729) -> (match dtb__729 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__730; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__731 } -> (if ((((v_rowContainsValue ec) (fuel - 1)) expected) dtb__730) then ((((v_rowSubValue ec) (fuel - 1)) ((Elab_dTypes.v_forceVal ec) dtb__731)) expected) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false))
  | _ -> false
)))

# 3201 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_weakenLabelTerm = (fun (d : int) (label : Core_dTerm.t_Value) (tailF : Core_dTerm.t_Value) (result : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_effWeakenName)), ((Core_dEval.v_quote d) label), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) tailF), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) result), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), term, Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty)))

# 3157 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_tryEffLift = (fun (ctx : Elab_dTypes.t_Ctx) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (match (((Elab_dMeta.v_globalsLookup Base_dIntrinsics.v_effWeakenName) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__732) -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (match (v_effRowAndResult ((Elab_dTypes.v_forceVal ec) expected)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__733) -> (let nd_uscrut11 = (v_rowEntryLabelTail ((Elab_dTypes.v_forceVal ec) (B_dData_dTuple_dOps.v_firstOf dtb__733))) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__734) -> (match dtb__734 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__735; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__736 } -> (let tailF = ((Elab_dTypes.v_forceVal ec) dtb__736) in (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) tailF) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_effRowAndResult ((Elab_dTypes.v_forceVal ec) actual)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__737) -> (match ((((Elab_dMeta.v_convEc ec) d) (B_dData_dTuple_dOps.v_secondOf dtb__733)) (B_dData_dTuple_dOps.v_secondOf dtb__737)) with
  | Base_dDiag.C_Check_ErrC (dtb__738) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiag.C_Check_OkC (dtb__739) -> (let actualRow = (B_dData_dTuple_dOps.v_firstOf dtb__737) in (if ((((v_rowSubValue dtb__739) 64) actualRow) (B_dData_dTuple_dOps.v_firstOf dtb__733)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = term; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__739 })) else (if ((v_isNilRowValue dtb__739) actualRow) then (match (((Elab_dMeta.v_globalsLookup Base_dIntrinsics.v_effRaiseName) globals) dtb__739) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__740) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_effRaiseName)), ((Core_dEval.v_quote d) (B_dData_dTuple_dOps.v_firstOf dtb__733)), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), ((Core_dEval.v_quote d) (B_dData_dTuple_dOps.v_secondOf dtb__733)), Core_dTerm.C_Rig_Rig0, Base_dSource.v_spanEmpty)), term, Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__739 }))
  | _ -> failwith "DT: impossible branch"
) else (match ((((Elab_dMeta.v_convEc dtb__739) d) actualRow) tailF) with
  | Base_dDiag.C_Check_ErrC (dtb__741) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiag.C_Check_OkC (dtb__742) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((((v_weakenLabelTerm d) dtb__735) tailF) (B_dData_dTuple_dOps.v_secondOf dtb__733)) term); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__742 }))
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

# 3319 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_typeHeadTerm = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__743) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__743) then (Core_dTerm.C_Term_TRecord (name, B_dData_dList.C_List_Nil)) else (Core_dTerm.C_Term_TGlobal (name)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (name))
  | _ -> failwith "DT: impossible branch"
))

# 3326 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_typeAppTerm = (fun (ec : Elab_dTypes.t_Ec) (name : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__744) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__744) then (Core_dTerm.C_Term_TRecord (name, args)) else ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (name))) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (name))) args)
  | _ -> failwith "DT: impossible branch"
))

# 3649 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strFromIntTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("strFromInt")), t, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)))

# 3653 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strFromFloatTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("strFromFloat")), t, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)))

# 3656 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_strTypeName, B_dData_dList.C_List_Nil))))

# 3659 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isStringTyValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__745) -> (match dtb__745 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__746, dtb__747) -> (match dtb__747 with
  | B_dData_dList.C_List_Nil -> (dtb__746 = Base_dIntrinsics.v_strTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 3741 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorSpineOfType = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TGlobal (dtb__748) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__748; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | Core_dTerm.C_Term_TRecord (dtb__749, dtb__750) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__749; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__750) }
  | Core_dTerm.C_Term_TApp (dtb__751, dtb__752, dtb__753, dtb__754) -> (match (v_ctorSpineOfType dtb__751) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__755; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__756 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__755; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__756) (B_dData_dList.C_List__x58__x58_ (dtb__752, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 3737 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorResultArgs = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__757, dtb__758, dtb__759, dtb__760, dtb__761) -> (v_ctorResultArgs dtb__761)
  | _ -> (B_dData_dTuple_dOps.v_secondOf (v_ctorSpineOfType mc0))
))

# 3749 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_dropPis = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__762, dtb__763, dtb__764, dtb__765, dtb__766) -> (v_dropPis dtb__766)
  | _ -> mc0
))

# 3753 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_identityArgs = (fun (mc0 : int) (mc1 : int) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__767, dtb__768) -> (match dtb__767 with
  | Core_dTerm.C_Term_TVar (dtb__769, dtb__770, dtb__771) -> (if (dtb__770 = ((mc1 - 1) - mc0)) then (((v_identityArgs (mc0 + 1)) mc1) dtb__768) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 3763 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorIdentitySpine = (fun (fam : string) (ctor : Elab_dTypes.t_DtCtor) -> (let k = (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope ctor)) in (let args = (v_ctorResultArgs (Elab_dTypes.v_dtCtorType ctor)) in (match (v_ctorSpineOfType (v_dropPis (Elab_dTypes.v_dtCtorType ctor))) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__772; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__773 } -> (if (dtb__772 = fam) then (if ((B_dData_dList.v_length args) > 0) then (if ((B_dData_dList.v_length args) <= k) then (((v_identityArgs 0) k) args) else false) else false) else false)
  | _ -> failwith "DT: impossible branch"
))))

# 3779 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_takeRigsGo = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__774, dtb__775) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__774), ((v_takeRigsGo (mc0 - 1)) dtb__775))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3776 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_takeRigs = (fun (n : int) (bs : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_takeRigsGo n) bs))

# 3797 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorFamilyArgsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) (mc3 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc4 : int) (mc5 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__776, dtb__777) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__778, dtb__779) -> (match ((Elab_dTypes.v_forceVal mc0) mc1) with
  | Core_dTerm.C_Value_VPi (dtb__780, dtb__781, dtb__782, dtb__783, dtb__784) -> (if dtb__781 then ((((((v_ctorFamilyArgsGo mc0) ((Core_dEval.v_applyClosure dtb__784) dtb__776)) dtb__777) dtb__779) mc4) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote mc4) dtb__776); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__778 }, mc5))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple3_t3_u1 = mc1; B_dData_dTuple.f_Tuple3_t3_u2 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 3783 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorFamilyArgs = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ctor : Elab_dTypes.t_DtCtor) (expected : Core_dTerm.t_Value) -> (let fam = (Elab_dTypes.v_dtCtorFamily ctor) in (if ((v_ctorIdentitySpine fam) ctor) then (let nd_uscrut5 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut5 with
  | Core_dTerm.C_Value_VNeutral (dtb__785) -> (match dtb__785 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__786, dtb__787) -> (let arity = (B_dData_dList.v_length (v_ctorResultArgs (Elab_dTypes.v_dtCtorType ctor))) in (if (dtb__786 = fam) then (if ((B_dData_dList.v_length dtb__787) = arity) then ((((((v_ctorFamilyArgsGo ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType ctor))) dtb__787) ((v_takeRigs arity) (Elab_dTypes.v_dtCtorTelescope ctor))) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 3815 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverPatFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat) -> (let dtnat__788 = mc0 in (if (dtnat__788 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__789 = (dtnat__788 - 1) in (match mc4 with
  | Frontend_dAst.C_Pat_PCon (dtb__790, dtb__791, dtb__792) -> (let nd_uscrut9 = (Frontend_dReserved.v_classify dtb__790) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__793) -> (match dtb__793 with
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__794, dtb__795) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor mc1) (Frontend_dAst.v_nodeRefSpan dtb__792)) (B_dData_dMaybe.C_Maybe_Just (mc3))) dtb__794) dtb__795)) (fun (target : string) -> (((((((v_resolveCtorPatFuel dtb__789) mc1) mc2) mc3) target) dtb__791) (Frontend_dAst.v_nodeRefSpan dtb__792))))
  | Frontend_dReserved.C_Reserved_RsListCons -> (match ((v_litFamilyCons mc1) ((v_listLitFamily mc1) mc3)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__796) -> (((((((v_resolveCtorPatFuel dtb__789) mc1) mc2) mc3) (Elab_dTypes.v_dtCtorName dtb__796)) dtb__791) (Frontend_dAst.v_nodeRefSpan dtb__792))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("__list_literal__", dtb__791, dtb__792)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dReserved.C_Reserved_RsListNil -> (match (((v_litFamilyCtor mc1) ((v_listLitFamily mc1) mc3)) "Nil") with
  | B_dData_dMaybe.C_Maybe_Just (dtb__797) -> (((((((v_resolveCtorPatFuel dtb__789) mc1) mc2) mc3) (Elab_dTypes.v_dtCtorName dtb__797)) dtb__791) (Frontend_dAst.v_nodeRefSpan dtb__792))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("__list_literal__", dtb__791, dtb__792)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((((((v_resolveCtorPatFuel dtb__789) mc1) mc2) mc3) dtb__790) dtb__791) (Frontend_dAst.v_nodeRefSpan dtb__792))
)
  | _ -> (((((((v_resolveCtorPatFuel dtb__789) mc1) mc2) mc3) dtb__790) dtb__791) (Frontend_dAst.v_nodeRefSpan dtb__792))
))
  | Frontend_dAst.C_Pat_PInt (dtb__798, dtb__799) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PAs (dtb__800, dtb__801, dtb__802) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PRecord (dtb__803, dtb__804, dtb__805) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PVar (dtb__806, dtb__807) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PWild (dtb__808) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PStr (dtb__809, dtb__810) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)))))
# 3842 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolveCtorPatFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : string) (mc5 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc6 : Base_dSource.t_Span) -> (let dtnat__811 = mc0 in (if (dtnat__811 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__812 = (dtnat__811 - 1) in (match ((Elab_dMeta.v_dtCtorLookupEc mc1) mc4) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, mc5, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__813) -> (let nd_uscrut10 = ((((v_ctorFamilyArgs mc1) mc2) dtb__813) mc3) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__814) -> (match dtb__814 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__815; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__816; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__817 } -> ((Base_dCommon.v_bind (((((v_resolvePatArgsFuel dtb__812) dtb__817) mc2) dtb__816) mc5)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__818; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__819 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, dtb__818, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__819 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, mc5, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
# 3858 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolvePatArgsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__820 = mc0 in (if (dtnat__820 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__821 = (dtnat__820 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dList.C_List__x58__x58_ (dtb__822, dtb__823) -> (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__824, dtb__825, dtb__826, dtb__827, dtb__828) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__824, (Elab_dTypes.v_ctxDepth mc2), B_dData_dList.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__824) dtb__827) mc2) in (let ty2 = ((Core_dEval.v_applyClosure dtb__828) v) in (if dtb__825 then (((((v_resolvePatArgsFuel dtb__821) mc1) ctx2) ty2) (B_dData_dList.C_List__x58__x58_ (dtb__822, dtb__823))) else ((Base_dCommon.v_bind (((((v_resolveOverPatFuel dtb__821) mc1) mc2) dtb__827) dtb__822)) (fun (p : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__829; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__830 } -> ((Base_dCommon.v_bind (((((v_resolvePatArgsFuel dtb__821) dtb__830) ctx2) ty2) dtb__823)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__831; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__832 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__829, dtb__831)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__832 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
)
  | _ -> failwith "DT: impossible branch"
)))))

# 3890 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverAltsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let dtnat__833 = mc0 in (if (dtnat__833 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__834 = (dtnat__833 - 1) in (let nd_uscrut6 = mc4 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__835, dtb__836) -> (match dtb__835 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__837; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__838 } -> ((Base_dCommon.v_bind (((((v_resolveOverPatFuel (bi_natFromInt 512)) mc1) mc2) mc3) dtb__837)) (fun (p : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__839; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__840 } -> ((Base_dCommon.v_bind (((((v_resolveOverAltsGo dtb__834) dtb__840) mc2) mc3) dtb__836)) (fun (q : ((Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__841; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__842 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__839; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__838 }, dtb__841)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__842 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 3886 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverAlts = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_resolveOverAltsGo (bi_natFromInt 512)) ec) ctx) ty) alts))

# 3932 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveClausePatsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__843 = mc0 in (if (dtnat__843 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__844 = (dtnat__843 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dList.C_List__x58__x58_ (dtb__845, dtb__846) -> (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__847, dtb__848, dtb__849, dtb__850, dtb__851) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__847, (Elab_dTypes.v_ctxDepth mc2), B_dData_dList.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__847) dtb__850) mc2) in (let ty2 = ((Core_dEval.v_applyClosure dtb__851) v) in (if dtb__848 then (((((v_resolveClausePatsFuel dtb__844) mc1) ctx2) ty2) (B_dData_dList.C_List__x58__x58_ (dtb__845, dtb__846))) else ((Base_dCommon.v_bind (((((v_resolveOverPatFuel dtb__844) mc1) mc2) dtb__850) dtb__845)) (fun (q : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__852; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__853 } -> ((Base_dCommon.v_bind (((((v_resolveClausePatsFuel dtb__844) dtb__853) ctx2) ty2) dtb__846)) (fun (r : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__854; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__855 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__852, dtb__854)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__855 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
)
  | _ -> failwith "DT: impossible branch"
)))))

# 3914 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverFunPatsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let dtnat__856 = mc0 in (if (dtnat__856 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__857 = (dtnat__856 - 1) in (let nd_uscrut6 = mc4 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__858, dtb__859) -> (match dtb__858 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__860; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__861 } -> ((Base_dCommon.v_bind (((((v_resolveClausePatsFuel (bi_natFromInt 512)) mc1) mc2) mc3) dtb__860)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__862; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__863 } -> ((Base_dCommon.v_bind (((((v_resolveOverFunPatsGo dtb__857) dtb__863) mc2) mc3) dtb__859)) (fun (r : ((Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__864; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__865 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__862; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__861 }, dtb__864)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__865 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 3909 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverFunPats = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (expected : Core_dTerm.t_Value) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_resolveOverFunPatsGo (bi_natFromInt 512)) ec) ctx) expected) clauses))

# 4013 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doMarkerHead = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__866, dtb__867, dtb__868) -> (match dtb__866 with
  | Frontend_dAst.C_Expr_EVar (dtb__869, dtb__870) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__869) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__871) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 4036 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_decodeDoChain = (fun (fuel : int) (canonical : string) (acc : t_DoChainStep B_dData_dList.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut4 = expr in (match nd_uscrut4 with
  | Frontend_dAst.C_Expr_EApp (dtb__872, dtb__873, dtb__874) -> (match dtb__872 with
  | Frontend_dAst.C_Expr_EVar (dtb__875, dtb__876) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__875) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = expr }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__877) -> (if (canonical <> dtb__877) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut12 = dtb__873 in (match nd_uscrut12 with
  | B_dData_dList.C_List__x58__x58_ (dtb__878, dtb__879) -> (match dtb__879 with
  | B_dData_dList.C_List__x58__x58_ (dtb__880, dtb__881) -> (match dtb__880 with
  | Frontend_dAst.C_Expr_ELam (dtb__882, dtb__883, dtb__884) -> (match dtb__882 with
  | B_dData_dList.C_List__x58__x58_ (dtb__885, dtb__886) -> (match dtb__885 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__887; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__888 } -> (match dtb__886 with
  | B_dData_dList.C_List_Nil -> (match dtb__881 with
  | B_dData_dList.C_List_Nil -> ((((v_decodeDoChain (fuel - 1)) dtb__877) (B_dData_dList.C_List__x58__x58_ ((C_DoChainStep_DoChainStep (dtb__887, dtb__878, (Frontend_dAst.v_nodeRefSpan dtb__876), dtb__888)), acc))) dtb__883)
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

# 4055 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_decodeDoBlock = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__889, dtb__890, dtb__891) -> (match dtb__889 with
  | Frontend_dAst.C_Expr_EVar (dtb__892, dtb__893) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__892) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__894) -> (let nd_uscrut8 = ((((v_decodeDoChain 4096) dtb__894) B_dData_dList.C_List_Nil) mc0) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__895) -> (match dtb__895 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__896; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__897 } -> (B_dData_dMaybe.C_Maybe_Just ({ f_DoChain_doChainCanonical = dtb__894; f_DoChain_doChainSteps = dtb__896; f_DoChain_doChainLast = dtb__897; f_DoChain_doChainSpan = (Frontend_dAst.v_nodeRefSpan dtb__893) }))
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

# 4067 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_doChainBuild = (fun (mc0 : string) (mc1 : t_DoChainStep B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) (mc3 : Base_dSource.t_Span) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__898, dtb__899) -> (match dtb__898 with
  | C_DoChainStep_DoChainStep (dtb__900, dtb__901, dtb__902, dtb__903) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef dtb__902))), (B_dData_dList.C_List__x58__x58_ (dtb__901, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__900; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__903 }, B_dData_dList.C_List_Nil)), ((((v_doChainBuild mc0) dtb__899) mc2) mc3), (Frontend_dAst.v_detachedNodeRef dtb__902))), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef dtb__902)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 4076 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainFallback = (fun (chain : t_DoChain) -> ((((v_doChainBuild (chain).f_DoChain_doChainCanonical) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast) (chain).f_DoChain_doChainSpan))

# 4083 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_splitDoSpine = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__904, dtb__905) -> (match ((v_splitDoSpine ((Core_dEval.v_applyValue mc0) dtb__904)) dtb__905) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__904 }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__906) -> (B_dData_dMaybe.C_Maybe_Just (dtb__906))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 4091 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_splitDoExpected = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VNeutral (dtb__907) -> (match dtb__907 with
  | Core_dTerm.C_Neutral_NVar (dtb__908, dtb__909, dtb__910) -> ((v_splitDoSpine (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__908, dtb__909, B_dData_dList.C_List_Nil))))) dtb__910)
  | Core_dTerm.C_Neutral_NGlobal (dtb__911, dtb__912) -> ((v_splitDoSpine (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__911, B_dData_dList.C_List_Nil))))) dtb__912)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4121 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_bindPiTele = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__913, dtb__914, dtb__915, dtb__916, dtb__917) -> (match (v_bindPiTele dtb__917) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__918; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__919 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ f_BindPi_bpImplicit = dtb__914; f_BindPi_bpRig = dtb__915; f_BindPi_bpDom = dtb__916 }, dtb__918)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__919 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
))

# 4128 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindPiRef = (fun (depth : int) (i : int) -> (if (if (i < 0) then true else (i >= depth)) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (((depth - 1) - i)))))

# 4132 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindPiRefers = (fun (pos : int) (depth : int) (i : int) -> (match ((v_bindPiRef depth) i) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__920) -> (dtb__920 = pos)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 4139 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isTypeDom0 = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__921) -> ((Core_dTerm.v_levelToInt dtb__921) = 0)
  | _ -> false
))

# 4144 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isUnaryTypeFun = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__922, dtb__923, dtb__924, dtb__925, dtb__926) -> (if (v_isTypeDom0 dtb__925) then (v_isTypeDom0 dtb__926) else false)
  | _ -> false
))

# 4149 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isDictPi = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__927, dtb__928, dtb__929, dtb__930) -> (match dtb__927 with
  | Core_dTerm.C_Term_TGlobal (dtb__931) -> (match dtb__928 with
  | Core_dTerm.C_Term_TVar (dtb__932, dtb__933, dtb__934) -> (((v_bindPiRefers 0) 1) dtb__933)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 4154 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindArgElementPos = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__935, dtb__936, dtb__937, dtb__938) -> (match dtb__935 with
  | Core_dTerm.C_Term_TVar (dtb__939, dtb__940, dtb__941) -> (match dtb__936 with
  | Core_dTerm.C_Term_TVar (dtb__942, dtb__943, dtb__944) -> (if (((v_bindPiRefers 0) 4) dtb__940) then (match ((v_bindPiRef 4) dtb__943) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__945) -> (if (if (dtb__945 = 2) then true else (dtb__945 = 3)) then (B_dData_dMaybe.C_Maybe_Just (dtb__945)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4165 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindLambdaRig = (fun (mc0 : Core_dTerm.t_Term) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__946, dtb__947, dtb__948, dtb__949, dtb__950) -> (match dtb__949 with
  | Core_dTerm.C_Term_TVar (dtb__951, dtb__952, dtb__953) -> (match dtb__950 with
  | Core_dTerm.C_Term_TApp (dtb__954, dtb__955, dtb__956, dtb__957) -> (match dtb__954 with
  | Core_dTerm.C_Term_TVar (dtb__958, dtb__959, dtb__960) -> (match dtb__955 with
  | Core_dTerm.C_Term_TVar (dtb__961, dtb__962, dtb__963) -> (if (if (if (((v_bindPiRefers mc1) 5) dtb__952) then (((v_bindPiRefers 0) 6) dtb__959) else false) then (((v_bindPiRefers mc2) 6) dtb__962) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__948)) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 4174 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindResultIsM = (fun (mc0 : Core_dTerm.t_Term) (mc1 : int) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__964, dtb__965, dtb__966, dtb__967) -> (match dtb__964 with
  | Core_dTerm.C_Term_TVar (dtb__968, dtb__969, dtb__970) -> (match dtb__965 with
  | Core_dTerm.C_Term_TVar (dtb__971, dtb__972, dtb__973) -> (if (((v_bindPiRefers 0) 6) dtb__969) then (((v_bindPiRefers mc1) 6) dtb__972) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 4182 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindShapeOf = (fun (ty : Core_dTerm.t_Term) -> (let nd_uscrut1 = (v_bindPiTele ty) in (match nd_uscrut1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__974; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__975 } -> (match dtb__974 with
  | B_dData_dList.C_List__x58__x58_ (dtb__976, dtb__977) -> (match dtb__977 with
  | B_dData_dList.C_List__x58__x58_ (dtb__978, dtb__979) -> (match dtb__979 with
  | B_dData_dList.C_List__x58__x58_ (dtb__980, dtb__981) -> (match dtb__981 with
  | B_dData_dList.C_List__x58__x58_ (dtb__982, dtb__983) -> (match dtb__983 with
  | B_dData_dList.C_List__x58__x58_ (dtb__984, dtb__985) -> (match dtb__985 with
  | B_dData_dList.C_List__x58__x58_ (dtb__986, dtb__987) -> (match dtb__987 with
  | B_dData_dList.C_List_Nil -> (if (if (if (if (if (if (if (if (if (if (dtb__976).f_BindPi_bpImplicit then (v_isUnaryTypeFun (dtb__976).f_BindPi_bpDom) else false) then (dtb__978).f_BindPi_bpImplicit else false) then (v_isDictPi (dtb__978).f_BindPi_bpDom) else false) then (dtb__980).f_BindPi_bpImplicit else false) then (v_isTypeDom0 (dtb__980).f_BindPi_bpDom) else false) then (dtb__982).f_BindPi_bpImplicit else false) then (v_isTypeDom0 (dtb__982).f_BindPi_bpDom) else false) then (B_dData_dBool.v_not (dtb__984).f_BindPi_bpImplicit) else false) then (B_dData_dBool.v_not (dtb__986).f_BindPi_bpImplicit) else false) then (match (v_bindArgElementPos (dtb__984).f_BindPi_bpDom) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__988) -> (let yPos = (if (dtb__988 = 2) then 3 else 2) in (match (((v_bindLambdaRig (dtb__986).f_BindPi_bpDom) dtb__988) yPos) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__989) -> (if ((v_bindResultIsM dtb__975) yPos) then (B_dData_dMaybe.C_Maybe_Just ((C_DoBindShape_DoBindShape ((dtb__984).f_BindPi_bpRig, (dtb__986).f_BindPi_bpRig, dtb__989, (dtb__988 = 2))))) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 4205 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBindHeadOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindName : string) -> (match ((Elab_dTypes.v_ctxLookup bindName) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__990) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup bindName) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__991) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TGlobal (bindName)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__991 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 4216 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBlockShapeOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindName : string) -> (let nd_uscrut4 = ((((v_doBindHeadOf globals) ctx) ec) bindName) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__992) -> (match dtb__992 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__993; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__994 } -> (match (v_bindShapeOf dtb__994) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__995) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__993; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__994; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__995 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 4228 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doDictDefer = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__996; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__997 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__996; B_dData_dTuple.f_Tuple2_t2_u1 = ((((((Elab_dTypes.v_ecAddConstraint dtb__997) Elab_dTypes.C_ConstraintKind_CkDict) m) ((Elab_dTypes.v_forceVal dtb__997) dom)) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) }))
  | _ -> failwith "DT: impossible branch"
)))

# 4237 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doDictStep = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (dom : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if ((Elab_dDict.v_dictArgUnsolvedMeta ec) dom) then ((((v_doDictDefer ctx) ec) dom) sp) else (let nd_uscrut6 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec) ((Elab_dTypes.v_forceVal ec) dom)) sp) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_ErrC (dtb__998) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) ((Elab_dTypes.v_forceVal ec) dom)) then ((((v_doDictDefer ctx) ec) dom) sp) else (if ((Elab_dDict.v_isRigidDictArg ec) ((Elab_dTypes.v_forceVal ec) dom)) then ((((v_doDictDefer ctx) ec) dom) sp) else (Base_dDiag.C_Check_ErrC (dtb__998))))
  | Base_dDiag.C_Check_OkC (dtb__999) -> (match dtb__999 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1000; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1001 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1000; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1001 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 4267 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planDoBlock = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (bindName : string) (headTerm : Core_dTerm.t_Term) (bindTyTerm : Core_dTerm.t_Term) (shape : t_DoBindShape) (mVal : Core_dTerm.t_Value) (aVal : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match shape with
  | C_DoBindShape_DoBindShape (dtb__1002, dtb__1003, dtb__1004, dtb__1005) -> (let nd_uscrut15 = ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) bindTyTerm)) in (match nd_uscrut15 with
  | Core_dTerm.C_Value_VPi (dtb__1006, dtb__1007, dtb__1008, dtb__1009, dtb__1010) -> (if dtb__1007 then (let nd_uscrut21 = ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_applyClosure dtb__1010) mVal)) in (match nd_uscrut21 with
  | Core_dTerm.C_Value_VPi (dtb__1011, dtb__1012, dtb__1013, dtb__1014, dtb__1015) -> (if dtb__1012 then (if ((Elab_dDict.v_isDictDomain ec) dtb__1014) then ((Base_dCommon.v_bind ((((((v_doDictStep (fuel - 1)) globals) ctx) ec) sp) dtb__1014)) (fun (dp : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match dp with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1016; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1017 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ f_DoPlan_planBind = bindName; f_DoPlan_planHead = headTerm; f_DoPlan_planMTerm = ((Core_dEval.v_quote (Elab_dTypes.v_ctxDepth ctx)) mVal); f_DoPlan_planMVal = mVal; f_DoPlan_planAVal = aVal; f_DoPlan_planDictTerm = dtb__1016; f_DoPlan_planRigE = dtb__1002; f_DoPlan_planRigL = dtb__1003; f_DoPlan_planInnerRig = dtb__1004; f_DoPlan_planElemFirst = dtb__1005; f_DoPlan_planEc = dtb__1017 }))))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))
  | _ -> failwith "DT: impossible branch"
)))

# 4294 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBindAppTerm = (fun (ecLinear : Elab_dTypes.t_Ec) (ecPaper : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (_usp : Base_dSource.t_Span) (binderSp : Base_dSource.t_Span) (plan : t_DoPlan) (binder : string) (aVal : Core_dTerm.t_Value) (eTerm : Core_dTerm.t_Term) (argRig : Core_dTerm.t_Rig) (lamRig : Core_dTerm.t_Rig) (inner : Core_dTerm.t_Term) -> (let depth = (Elab_dTypes.v_ctxDepth ctx) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue binder) aVal) ctx) in (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder ecPaper) ctx) lamRig) aVal) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) inner) else inner) in (let slot0 = ((Core_dTerm.v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) (B_dData_dMaybe.C_Maybe_Just ((((Core_dTerm.v_shift 0) 1) ((Core_dEval.v_quote depth) ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) (plan).f_DoPlan_planAVal)))))) in (let slot = (if ((Elab_dMeta.v_ctxHasLinear ecLinear) ctx) then (if (((Elab_dMeta.v_termHasOuterLinear ecLinear) ctx2) inner) then (Core_dTerm.v_markLamLinear slot0) else slot0) else slot0) in (let lamTerm = (Core_dTerm.C_Term_TLam (binder, lamRig, slot, binderSp, inner2)) in (let firstTyArg = (if (plan).f_DoPlan_planElemFirst then aVal else (plan).f_DoPlan_planAVal) in (let secondTyArg = (if (plan).f_DoPlan_planElemFirst then (plan).f_DoPlan_planAVal else aVal) in (let args = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (plan).f_DoPlan_planMTerm; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (plan).f_DoPlan_planDictTerm; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote depth) firstTyArg); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote depth) secondTyArg); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = eTerm; B_dData_dTuple.f_Tuple2_t2_u1 = argRig }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = lamTerm; B_dData_dTuple.f_Tuple2_t2_u1 = (plan).f_DoPlan_planRigL }, B_dData_dList.C_List_Nil)))))))))))) in ((Elab_dMeta.v_foldAppTerms (plan).f_DoPlan_planHead) args)))))))))))

# 67 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_elabConAltFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (scrutVal : Core_dTerm.t_Value) (expected : Core_dTerm.t_Value) (cname : string) (args : Frontend_dAst.t_Pat B_dData_dList.t_List) (psp : Base_dSource.t_Span) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dMeta.v_findCtorIn cname) (Elab_dTypes.v_dtDataCtors dd)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dTc.v_tcErr2 psp) (Base_dDiagnostics_dTc.C_TcErr_UnknownConstructorInCase ((Frontend_dAst.v_ctorDisplayName cname), (Elab_dTypes.v_dtDataName dd)))) (Frontend_dAst.v_ctorDisplayName cname)) (Elab_dTypes.v_dtDataName dd))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1018) -> ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan psp)) (((((Elab_dCase.v_bindCtorTele (Frontend_dAst.v_ctorDisplayName cname)) ((v_ctorFieldLabels dd) dtb__1018)) ctx) (Elab_dTypes.v_dtCtorType dtb__1018)) args))) (fun (p : (Elab_dTypes.t_Ctx, Core_dTerm.t_Binder B_dData_dList.t_List, Frontend_dAst.t_Pat B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1019; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1020; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1021 } -> (if (Elab_dMeta.v_nonEmpty dtb__1021) then (((Base_dDiagnostics_dTc.v_tcErr1 psp) (Base_dDiagnostics_dTc.C_TcErr_BranchTooManyArgs ((Frontend_dAst.v_ctorDisplayName cname)))) (Frontend_dAst.v_ctorDisplayName cname)) else ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan psp)) (((((Elab_dCase.v_unifyIdxListDefault ec) B_dData_dList.C_List_Nil) (Elab_dTypes.v_ctxDepth dtb__1019)) ((Elab_dCase.v_ctorResultValsIn dtb__1019) dtb__1018)) ((B_dData_dList.v_map (fun (v : Core_dTerm.t_Value) -> (((Elab_dTypes.v_refineValue B_dData_dList.C_List_Nil) Core_dTerm.v_defaultFuel) v))) idxs)))) (fun (refsIdx : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match (((Elab_dCase.v_branchAfterUnify ec) dtb__1019) refsIdx) with
  | Elab_dCase.C_BranchVerdict_BranchImpossibleIndex -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 psp) Base_dDiagnostics_dTc.C_TcErr_ImpossibleBranchIndex))
  | Elab_dCase.C_BranchVerdict_BranchImpossibleEmptyCtx -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 psp) Base_dDiagnostics_dTc.C_TcErr_ImpossibleBranchEmptyCtx))
  | Elab_dCase.C_BranchVerdict_BranchOk -> ((Base_dCommon.v_bind (((((Elab_dCase.v_reflectScrutinee ec) (Elab_dTypes.v_ctxDepth dtb__1019)) refsIdx) ((Elab_dCase.v_ctorValueIn dtb__1019) dtb__1018)) scrutVal)) (fun (refs2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let refinedExpected = (((Elab_dTypes.v_refineValue refs2) Core_dTerm.v_defaultFuel) expected) in (let branchCtx2 = ((Elab_dTypes.v_ctxRefine dtb__1019) refs2) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) branchCtx2) ec) body) refinedExpected)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1022; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1023 } -> (let n = (B_dData_dList.v_length dtb__1020) in (let opaqueIdxs = ((((v_opaqueBranchIndices dtb__1023) branchCtx2) n) (Core_dTerm.v_binderPairs dtb__1020)) in (let bodyTerm1 = ((Elab_dMeta.v_wrapOpaqueUses opaqueIdxs) dtb__1022) in (let bodyTerm2 = (if (((Elab_dMeta.v_isOpaqueRuntimeTyIn dtb__1023) ctx) expected) then (Elab_dMeta.v_castErased bodyTerm1) else bodyTerm1) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Core_dTerm.f_CaseAlt_caseAltName = cname; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__1020; Core_dTerm.f_CaseAlt_caseAltBody = bodyTerm2 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1023 }))))))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__1024, dtb__1025) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1024 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1026; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1027 } -> (match dtb__1026 with
  | Frontend_dAst.C_Pat_PCon (dtb__1028, dtb__1029, dtb__1030) -> ((Base_dCommon.v_bind ((((((((((((v_elabConAltFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) mc7) mc8) dtb__1028) dtb__1029) (Frontend_dAst.v_nodeRefSpan dtb__1030)) dtb__1027)) (fun (p : (Core_dTerm.t_CaseAlt, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1031; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1032 } -> (((((((((((v_elabCaseAltsFuel (mc0 - 1)) mc1) mc2) dtb__1032) mc4) mc5) mc6) mc7) mc8) dtb__1025) (B_dData_dList.C_List__x58__x58_ (dtb__1031, mc10)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PVar (dtb__1033, dtb__1034) -> (((((((((((((v_elabCatchAllFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) mc8) dtb__1025) mc10) dtb__1027) dtb__1033) (Frontend_dAst.v_nodeRefSpan dtb__1034))
  | Frontend_dAst.C_Pat_PWild (dtb__1035) -> (((((((((((((v_elabCatchAllFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) mc8) dtb__1025) mc10) dtb__1027) "_") (Frontend_dAst.v_nodeRefSpan dtb__1035))
  | Frontend_dAst.C_Pat_PAs (dtb__1036, dtb__1037, dtb__1038) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1026)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PInt (dtb__1039, dtb__1040) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1026)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PStr (dtb__1041, dtb__1042) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1026)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PRecord (dtb__1043, dtb__1044, dtb__1045) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1026)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc10); B_dData_dTuple.f_Tuple2_t2_u1 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 135 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabCatchAllFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTy : Core_dTerm.t_Value) (_udd : Elab_dTypes.t_DtData) (_uidxs : Core_dTerm.t_Value B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (pname : string) (psp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let ctx2 = (if (pname = "_") then ctx else (((Elab_dTypes.v_ctxBindValue pname) scrutTy) ctx)) in (if (Elab_dMeta.v_nonEmpty rest) then ((Base_dDiagnostics_dTc.v_tcErr0 psp) Base_dDiagnostics_dTc.C_TcErr_CatchAllNotLast) else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1046; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1047 } -> (let binds = (if (pname = "_") then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_Binder_binderName = pname; Core_dTerm.f_Binder_binderRig = ((Elab_dMeta.v_rigOfLinearValue ec) scrutTy); Core_dTerm.f_Binder_binderSpan = ((Base_dSource.v_spanAtName pname) psp) }, B_dData_dList.C_List_Nil))) in (let bindsRig = ((Elab_dMeta.v_rigOfLinearValue ec) scrutTy) in (let bodyTerm1 = (if (pname = "_") then dtb__1046 else (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1047) ctx) bindsRig) scrutTy) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1046) else dtb__1046)) in (let bodyTerm2 = (if (((Elab_dMeta.v_isOpaqueRuntimeTyIn dtb__1047) ctx) expected) then (Elab_dMeta.v_castErased bodyTerm1) else bodyTerm1) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = ""; Core_dTerm.f_CaseAlt_caseAltBinders = binds; Core_dTerm.f_CaseAlt_caseAltBody = bodyTerm2 }, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1047 }))))))
  | _ -> failwith "DT: impossible branch"
)))))))
# 166 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) scrut)) (fun (ps : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match ps with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1048; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1049; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1050 } -> (if (((v_natLitCaseFast dtb__1050) dtb__1049) alts) then ((Base_dCommon.v_step ((Elab_dCase.v_checkCaseAltsFlat dtb__1050) alts)) (fun (_u : int) (ec3 : Elab_dTypes.t_Ec) -> ((((((((((v_checkNatLitCaseFuel (fuel - 1)) globals) ctx) ec3) (v_natToIntTerm dtb__1048)) dtb__1048) v_natTyValue) alts) expected) sp))) else ((Base_dCommon.v_bind ((((v_resolveOverAlts dtb__1050) ctx) dtb__1049) alts)) (fun (q : ((Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1051; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1052 } -> (let caseFuel = (((B_dClass_dOrd.v_max B_dData_dInt.v_Ord_u771918f7a616b309_uInt) (fuel - 1)) (Elab_dCoverage.v_coverageFuelFor ((B_dData_dList.v_map (fun (alt : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf (Obj.magic alt)), B_dData_dList.C_List_Nil)))) dtb__1051))) in ((Base_dCommon.v_step ((Elab_dCase.v_checkCaseAltsFlat dtb__1052) dtb__1051)) (fun (_u : int) (ec3 : Elab_dTypes.t_Ec) -> (if (if ((v_isNatTy ec3) dtb__1049) then (v_allPIntAlts dtb__1051) else false) then (let missing = (if (v_hasPIntZero dtb__1051) then Base_dIntrinsics.v_natSuccCtor else Base_dIntrinsics.v_natZeroCtor) in (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive ((Frontend_dAst.v_ctorDisplayName missing)))) (Frontend_dAst.v_ctorDisplayName missing))) else (if (if (v_needsMatrixCase dtb__1051) then true else (if ((v_isNatTy ec3) dtb__1049) then (v_hasPIntPat dtb__1051) else false)) then ((((((((v_checkCaseMatrixFuel caseFuel) globals) ctx) ec3) scrut) dtb__1051) expected) sp) else (((((((((v_checkCaseFamFuel caseFuel) globals) ctx) ec3) dtb__1048) dtb__1049) dtb__1051) expected) sp))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 272 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseMatrixFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let name = ("nd_scrut" ^ (string_of_int (Elab_dTypes.v_ctxDepth ctx))) in (let clauses = ((B_dData_dList.v_map (fun (alt : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf (Obj.magic alt)), B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic alt)) })) alts) in (let table = (Elab_dMeta.v_ctorFamilyTable ec) in ((Base_dCommon.v_bind (((Elab_dMatch.v_multiToCaseExpr table) clauses) name)) (fun (bodyExpr : Frontend_dAst.t_Expr) -> ((((Elab_dCoverage.v_improveExhaustive table) (fun (_u : int) -> (Elab_dMatch.v_matrixOf clauses))) sp) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ELet ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (name, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (scrut)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef sp) }, B_dData_dList.C_List_Nil)), bodyExpr, false, (Frontend_dAst.v_detachedNodeRef sp)))) expected)))))))))
# 283 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseFamFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (scrutTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) scrutTy) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VNeutral (dtb__1053) -> (match dtb__1053 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1054, dtb__1055) -> (if (if (Base_dIntrinsics.v_isBoolCanonical dtb__1054) then ((B_dData_dList.v_length dtb__1055) = 0) else false) then ((((((((v_checkBoolCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) alts) expected) sp) else (if (dtb__1054 = Base_dIntrinsics.v_intTypeName) then (((((((((v_checkLitCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) Base_dIntrinsics.v_intTypeName) alts) expected) sp) else (if (dtb__1054 = Base_dIntrinsics.v_strTypeName) then (((((((((v_checkLitCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) Base_dIntrinsics.v_strTypeName) alts) expected) sp) else (((((((((((v_checkCaseOfFuel (fuel - 1)) globals) ctx) ec) scrutTerm) scrutTy) dtb__1054) dtb__1055) alts) expected) sp))))
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NotInductiveFamily)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NotInductiveFamily)
))))
# 293 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkBoolCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((((v_boolAltFuel (fuel - 1)) globals) ctx) ec) alts) Base_dIntrinsics.v_boolTrueCtor) expected) sp)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1056; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1057; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1058 } -> (match dtb__1057 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1059) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (scrutTerm, dtb__1056, dtb__1059)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1058 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_boolAltFuel (fuel - 1)) globals) ctx) dtb__1058) alts) Base_dIntrinsics.v_boolFalseCtor) expected) sp)) (fun (q : (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1060; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1061; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1062 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (scrutTerm, dtb__1056, dtb__1060)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1062 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 313 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_boolAltFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (target : string) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (((((((((v_boolAltGoFuel (fuel - 1)) globals) ctx) ec) alts) target) expected) sp) B_dData_dMaybe.C_Maybe_Nothing)))
# 320 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_boolAltGoFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : string) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dSource.t_Span) (mc8 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1063, dtb__1064) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1063 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1065; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1066 } -> (match dtb__1065 with
  | Frontend_dAst.C_Pat_PCon (dtb__1067, dtb__1068, dtb__1069) -> (if (dtb__1067 = mc5) then ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1066) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1070; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1071 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1070; B_dData_dTuple.f_Tuple3_t3_u1 = mc8; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1071 }))
  | _ -> failwith "DT: impossible branch"
))) else (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1064) mc5) mc6) mc7) mc8))
  | Frontend_dAst.C_Pat_PVar (dtb__1072, dtb__1073) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1066) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1074; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1075 } -> (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) dtb__1075) dtb__1064) mc5) mc6) mc7) (B_dData_dMaybe.C_Maybe_Just (dtb__1074)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1076) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1066) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1077; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1078 } -> (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) dtb__1078) dtb__1064) mc5) mc6) mc7) (B_dData_dMaybe.C_Maybe_Just (dtb__1077)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1079, dtb__1080, dtb__1081) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1065)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PInt (dtb__1082, dtb__1083) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1065)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PStr (dtb__1084, dtb__1085) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1065)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1086, dtb__1087, dtb__1088) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1065)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match mc8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1089) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1089; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 mc7) (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive ((Frontend_dAst.v_ctorDisplayName mc5)))) (Frontend_dAst.v_ctorDisplayName mc5))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 367 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((((((v_checkLitAltsFuel (fuel - 1)) globals) ctx) ec) scrutTerm) tyName) alts) expected) sp)) (fun (p : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1090; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1091; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1092 } -> (match (Elab_dCoverage.v_specializationCover dtb__1091) with
  | Elab_dCoverage.C_CoverVerdict_CoverMissing -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseNeedsFallback))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1090; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1092 }))
)
  | _ -> failwith "DT: impossible branch"
)))))
# 383 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Term) (mc5 : string) (mc6 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Core_dTerm.t_Value) (mc8 : Base_dSource.t_Span) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1093, dtb__1094) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1093 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1095; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1096 } -> (match dtb__1095 with
  | Frontend_dAst.C_Pat_PInt (dtb__1097, dtb__1098) -> (((((((((((v_litAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (Core_dTerm.C_Term_TInt (dtb__1097))) dtb__1096) dtb__1094) mc7) mc8)
  | Frontend_dAst.C_Pat_PStr (dtb__1099, dtb__1100) -> (((((((((((v_litAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (Core_dTerm.C_Term_TStr (dtb__1099))) dtb__1096) dtb__1094) mc7) mc8)
  | Frontend_dAst.C_Pat_PVar (dtb__1101, dtb__1102) -> ((Base_dCommon.v_bind (((((((((((v_checkLitBoundVarFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) dtb__1101) dtb__1096) mc7) ((Base_dSource.v_spanAtName dtb__1101) (Frontend_dAst.v_nodeRefSpan dtb__1102))) mc8)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1103; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1104 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1103; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1104 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1105) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1096) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1106; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1107 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1106; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1107 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1108, dtb__1109, dtb__1110) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1095)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PCon (dtb__1111, dtb__1112, dtb__1113) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1095)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1114, dtb__1115, dtb__1116) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1095)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TBool (false)), (Core_dTerm.C_Term_TInt (0)), (Core_dTerm.C_Term_TInt (0)))); B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 412 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_litAltStepFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (litTerm : Core_dTerm.t_Term) (body : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1117; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1118 } -> ((Base_dCommon.v_bind (((((((((v_checkLitAltsFuel (fuel - 1)) globals) ctx) dtb__1118) scrutTerm) tyName) rest) expected) sp)) (fun (q : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1119; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1120; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1121 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((Elab_dMeta.v_litEqName tyName))), scrutTerm, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)), litTerm, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)), dtb__1117, dtb__1119)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1120; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1121 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 429 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitBoundVarFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (name : string) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (binderSp : Base_dSource.t_Span) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (tyName, B_dData_dList.C_List_Nil))))) ctx) in (let rig = ((Elab_dMeta.v_piBinderRig false) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (tyName, B_dData_dList.C_List_Nil))))) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1123 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, dtb__1122)), scrutTerm, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1123 }))
  | _ -> failwith "DT: impossible branch"
)))))))
# 478 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (cmpTerm : Core_dTerm.t_Term) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((((((v_checkNatLitAltsFuel (fuel - 1)) globals) ctx) ec) cmpTerm) bindTerm) binderTy) alts) expected) sp)) (fun (p : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1124; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1125; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1126 } -> (match (Elab_dCoverage.v_specializationCover dtb__1125) with
  | Elab_dCoverage.C_CoverVerdict_CoverMissing -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseNeedsFallback))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1124; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1126 }))
)
  | _ -> failwith "DT: impossible branch"
)))))
# 492 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Term) (mc5 : Core_dTerm.t_Term) (mc6 : Core_dTerm.t_Value) (mc7 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc8 : Core_dTerm.t_Value) (mc9 : Base_dSource.t_Span) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1127, dtb__1128) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1127 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1129; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1130 } -> (match dtb__1129 with
  | Frontend_dAst.C_Pat_PInt (dtb__1131, dtb__1132) -> ((((((((((((v_natLitAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (Core_dTerm.C_Term_TInt (dtb__1131))) dtb__1130) dtb__1128) mc8) mc9)
  | Frontend_dAst.C_Pat_PVar (dtb__1133, dtb__1134) -> ((Base_dCommon.v_bind (((((((((((v_checkNatLitBoundVarFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) dtb__1133) dtb__1130) mc8) ((Base_dSource.v_spanAtName dtb__1133) (Frontend_dAst.v_nodeRefSpan dtb__1134))) mc9)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1135; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1136 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1135; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1136 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1137) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1130) mc8)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1138; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1139 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1138; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1139 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1140, dtb__1141, dtb__1142) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1129)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PCon (dtb__1143, dtb__1144, dtb__1145) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1129)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PStr (dtb__1146, dtb__1147) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1129)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1148, dtb__1149, dtb__1150) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1129)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TBool (false)), (Core_dTerm.C_Term_TInt (0)), (Core_dTerm.C_Term_TInt (0)))); B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 520 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_natLitAltStepFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (cmpTerm : Core_dTerm.t_Term) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (litTerm : Core_dTerm.t_Term) (body : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1152 } -> ((Base_dCommon.v_bind ((((((((((v_checkNatLitAltsFuel (fuel - 1)) globals) ctx) dtb__1152) cmpTerm) bindTerm) binderTy) rest) expected) sp)) (fun (q : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1153; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1154; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1155 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("bi_eq_int")), cmpTerm, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)), litTerm, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)), dtb__1151, dtb__1153)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1154; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1155 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 536 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitBoundVarFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (name : string) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (binderSp : Base_dSource.t_Span) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) binderTy) ctx) in (let rig = ((Elab_dMeta.v_piBinderRig false) binderTy) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1156; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1157 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, dtb__1156)), bindTerm, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1157 }))
  | _ -> failwith "DT: impossible branch"
)))))))
# 550 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseOfFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (scrutTy : Core_dTerm.t_Value) (fam : string) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dMeta.v_dtDataLookupEc ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NotInductiveFamily)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1158) -> ((Base_dCommon.v_bind (((((((((((v_elabCaseAltsFuel (fuel - 1)) globals) ctx) ec) scrutTy) dtb__1158) idxs) ((Elab_dTypes.v_evalCtx ctx) scrutTerm)) expected) alts) B_dData_dList.C_List_Nil)) (fun (p : (Core_dTerm.t_CaseAlt B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1159; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1160 } -> (((((((((Elab_dCase.v_checkCaseDone dtb__1160) ctx) dtb__1158) idxs) alts) expected) sp) scrutTerm) dtb__1159)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 566 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferCaseEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let pmeta = (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) in (match pmeta with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1161; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1162 } -> (let metaTy = ((Elab_dTypes.v_evalCtx ctx) dtb__1161) in ((Base_dCommon.v_bind ((((((((v_checkCaseFuel (fuel - 1)) globals) ctx) dtb__1162) scrut) alts) metaTy) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1163; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1164 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1163; B_dData_dTuple.f_Tuple3_t3_u1 = metaTy; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1164 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
# 586 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCondBoolFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (c : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) c) Elab_dPrelude.v_boolTyValue) with
  | Base_dDiag.C_Check_OkC (dtb__1165) -> (Base_dDiag.C_Check_OkC (dtb__1165))
  | Base_dDiag.C_Check_ErrC (dtb__1166) -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) c)) (fun (pc : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pc with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1167; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1168; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1169 } -> (if (Elab_dMeta.v_isBoolType dtb__1168) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1167; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1169 })) else ((Elab_dTypes.v_errAt sp) (String.concat "" ["if condition must be "; Base_dIntrinsics.v_boolTypeName; " (got "; ((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__1168); ")"])))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 911 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_handleInferCandidate = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (candidate : t_HandleCandidate) -> ((Base_dCommon.v_bind (((((v_handleCandidateCall globals) ec) expr) (Frontend_dAst.v_exprRef expr)) candidate)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr))))
# 918 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_handleCheckCandidate = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (candidate : t_HandleCandidate) -> ((Base_dCommon.v_bind (((((v_handleCandidateCall globals) ec) expr) (Frontend_dAst.v_exprRef expr)) candidate)) (fun (callExpr : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr) expected))))
# 924 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1170) -> ((v_firstSuccessElseFirstError (((((v_handleInferCandidate fuel) globals) ctx) ec) expr)) v_handleCandidatesHeadFirst)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut6 = (v_performOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1171) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_listLitElems expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1172) -> ((Base_dCommon.v_bind ((((v_expandListLit ec) Base_dIntrinsics.v_listFamilyName) dtb__1172) (Frontend_dAst.v_exprSpan expr))) (fun (e2 : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) e2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCore fuel) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1173) -> (match dtb__1173 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1174; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1175 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1174)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1176; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1177; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1178 } -> ((Base_dCommon.v_bind (((((v_performCallExpr globals) dtb__1178) dtb__1177) dtb__1174) (Frontend_dAst.v_exprSpan expr))) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1178) callExpr)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 948 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCore = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (v_doMarkerHead expr) then (match (v_decodeDoBlock expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1179) -> ((Base_dCommon.v_bind (((((v_inferDoBlockFuel (fuel - 1)) globals) ctx) ec) dtb__1179)) (fun (r : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1180) -> (Base_dDiag.C_Check_OkC (dtb__1180))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) (v_doChainFallback dtb__1179))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
) else (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) expr))))
# 966 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCorePlain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (((((v_inferEFuelCorePlainGo fuel) globals) ctx) ec) expr)))
# 970 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCorePlainGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut5 = expr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EInterp (dtb__1181, dtb__1182) -> (Base_dDiag.v_icInternal "unreordered infix/paren in elaboration")
  | Frontend_dAst.C_Expr_EDo (dtb__1183, dtb__1184) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1184)) Base_dDiagnostics_dTc.C_TcErr_DoUnsupported)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1185, dtb__1186, dtb__1187) -> (((((((v_elabERecUpdateFuel (fuel - 1)) globals) ctx) ec) dtb__1185) dtb__1186) (Frontend_dAst.v_nodeRefSpan dtb__1187))
  | Frontend_dAst.C_Expr_ERecord (dtb__1188, dtb__1189, dtb__1190) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1190)) Base_dDiagnostics_dTc.C_TcErr_RecordsUnsupported)
  | Frontend_dAst.C_Expr_EField (dtb__1191, dtb__1192, dtb__1193) -> (((((((v_elabEFieldFuel (fuel - 1)) globals) ctx) ec) dtb__1191) dtb__1192) (Frontend_dAst.v_nodeRefSpan dtb__1193))
  | Frontend_dAst.C_Expr_ECase (dtb__1194, dtb__1195, dtb__1196) -> (((((((v_inferCaseEFuel (fuel - 1)) globals) ctx) ec) dtb__1194) (v_altsToPairs dtb__1195)) (Frontend_dAst.v_nodeRefSpan dtb__1196))
  | Frontend_dAst.C_Expr_ELet (dtb__1197, dtb__1198, dtb__1199, dtb__1200) -> ((((((((v_inferLetFuel (fuel - 1)) globals) ctx) ec) dtb__1197) dtb__1198) dtb__1199) (Frontend_dAst.v_nodeRefSpan dtb__1200))
  | Frontend_dAst.C_Expr_EIf (dtb__1201, dtb__1202, dtb__1203, dtb__1204) -> ((Base_dCommon.v_bind ((((((v_checkCondBoolFuel (fuel - 1)) globals) ctx) ec) dtb__1201) (Frontend_dAst.v_nodeRefSpan dtb__1204))) (fun (pc : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1205; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1206 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1206) dtb__1202)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1207; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1208; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1209 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1209) dtb__1203)) (fun (pe : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pe with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1210; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1211; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1212 } -> (if (if ((v_isIntTy dtb__1212) dtb__1208) then ((v_isNatTy dtb__1212) dtb__1211) else false) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1205, dtb__1207, (v_natToIntTerm dtb__1210))); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1208; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1212 })) else (if (if ((v_isNatTy dtb__1212) dtb__1208) then ((v_isIntTy dtb__1212) dtb__1211) else false) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1205, (v_natToIntTerm dtb__1207), dtb__1210)); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1212 })) else ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1212) (Elab_dTypes.v_ctxDepth ctx)) dtb__1208) dtb__1211)) (fun (ec4 : Elab_dTypes.t_Ec) -> (let branchOpaque = (((Elab_dMeta.v_isOpaqueRuntimeTyIn ec4) ctx) dtb__1208) in (let tTerm2 = (if branchOpaque then (Elab_dMeta.v_castErased dtb__1207) else dtb__1207) in (let eTerm2 = (if branchOpaque then (Elab_dMeta.v_castErased dtb__1210) else dtb__1210) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1205, tTerm2, eTerm2)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1208; B_dData_dTuple.f_Tuple3_t3_u2 = ec4 })))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_ELam (dtb__1213, dtb__1214, dtb__1215) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1215)) Base_dDiagnostics_dTc.C_TcErr_LambdaNoSignature)
  | Frontend_dAst.C_Expr_EApp (dtb__1216, dtb__1217, dtb__1218) -> (match dtb__1216 with
  | Frontend_dAst.C_Expr_EVar (dtb__1219, dtb__1220) -> (match dtb__1217 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1221, dtb__1222) -> (match dtb__1222 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1223, dtb__1224) -> (match dtb__1224 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut18 = (Frontend_dReserved.v_classify dtb__1219) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1225) -> (match dtb__1225 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1226, dtb__1227) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1218)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1226, (Frontend_dReserved.v_joinWithAt dtb__1227)))) dtb__1226) (Frontend_dReserved.v_joinWithAt dtb__1227))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1218)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsAscribe -> (((((((v_inferAnnFuel (fuel - 1)) globals) ctx) ec) dtb__1221) dtb__1223) (Frontend_dAst.v_nodeRefSpan dtb__1218))
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1219, dtb__1220))) (B_dData_dList.C_List__x58__x58_ (dtb__1221, (B_dData_dList.C_List__x58__x58_ (dtb__1223, B_dData_dList.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1218)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1219, dtb__1220))) (B_dData_dList.C_List__x58__x58_ (dtb__1221, (B_dData_dList.C_List__x58__x58_ (dtb__1223, B_dData_dList.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1218)) B_dData_dMaybe.C_Maybe_Nothing)
))
  | _ -> (let nd_uscrut17 = (Frontend_dReserved.v_classify dtb__1219) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1228) -> (match dtb__1228 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1229, dtb__1230) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1218)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1229, (Frontend_dReserved.v_joinWithAt dtb__1230)))) dtb__1229) (Frontend_dReserved.v_joinWithAt dtb__1230))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1218)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1219, dtb__1220))) dtb__1217) (Frontend_dAst.v_nodeRefSpan dtb__1218)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1219, dtb__1220))) dtb__1217) (Frontend_dAst.v_nodeRefSpan dtb__1218)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> (let nd_uscrut14 = (Frontend_dReserved.v_classify dtb__1219) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1231) -> (match dtb__1231 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1232, dtb__1233) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1218)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1232, (Frontend_dReserved.v_joinWithAt dtb__1233)))) dtb__1232) (Frontend_dReserved.v_joinWithAt dtb__1233))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1218)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1219, dtb__1220))) dtb__1217) (Frontend_dAst.v_nodeRefSpan dtb__1218)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1219, dtb__1220))) dtb__1217) (Frontend_dAst.v_nodeRefSpan dtb__1218)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> (let nd_uscrut11 = (Frontend_dReserved.v_classify dtb__1219) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1234) -> (match dtb__1234 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1235, dtb__1236) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1218)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1235, (Frontend_dReserved.v_joinWithAt dtb__1236)))) dtb__1235) (Frontend_dReserved.v_joinWithAt dtb__1236))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1218)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1219, dtb__1220))) dtb__1217) (Frontend_dAst.v_nodeRefSpan dtb__1218)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1219, dtb__1220))) dtb__1217) (Frontend_dAst.v_nodeRefSpan dtb__1218)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) dtb__1216) dtb__1217) (Frontend_dAst.v_nodeRefSpan dtb__1218)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | Frontend_dAst.C_Expr_EPi (dtb__1237, dtb__1238, dtb__1239, dtb__1240, dtb__1241, dtb__1242) -> ((((((((((v_inferPiFuel (fuel - 1)) globals) ctx) ec) dtb__1237) dtb__1238) dtb__1239) dtb__1240) dtb__1241) (Frontend_dAst.v_nodeRefSpan dtb__1242))
  | Frontend_dAst.C_Expr_EFloat (dtb__1243, dtb__1244) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TFloat (dtb__1243)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_floatTypeName, B_dData_dList.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EStr (dtb__1245, dtb__1246) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TStr (dtb__1245)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_strTypeName, B_dData_dList.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EInt (dtb__1247, dtb__1248) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TInt (dtb__1247)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_intTypeName, B_dData_dList.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EVar (dtb__1249, dtb__1250) -> (if (dtb__1249 = "Type") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType ((Core_dTerm.v_levelSucc Core_dTerm.v_levelZero))); B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let nd_uscrut8 = (Frontend_dReserved.v_classify dtb__1249) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1251) -> (match dtb__1251 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1252, dtb__1253) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1250)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1252, (Frontend_dReserved.v_joinWithAt dtb__1253)))) dtb__1252) (Frontend_dReserved.v_joinWithAt dtb__1253))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__1254, dtb__1255) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1250)) B_dData_dMaybe.C_Maybe_Nothing) dtb__1254) dtb__1255)) (fun (t : string) -> (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) t) (Frontend_dAst.v_nodeRefSpan dtb__1250))))
  | _ -> (if (Frontend_dReserved.v_isHoleName dtb__1249) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1250)) Base_dDiagnostics_dTc.C_TcErr_HoleNoExpectedType) else (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) dtb__1249) (Frontend_dAst.v_nodeRefSpan dtb__1250)))
)
  | _ -> (if (Frontend_dReserved.v_isHoleName dtb__1249) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1250)) Base_dDiagnostics_dTc.C_TcErr_HoleNoExpectedType) else (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) dtb__1249) (Frontend_dAst.v_nodeRefSpan dtb__1250)))
)))
  | _ -> failwith "DT: impossible branch"
))))
# 1240 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabEFieldFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (base : Frontend_dAst.t_Expr) (fname : string) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) base)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1256; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1257; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1258 } -> (match ((v_recordTypeOf dtb__1258) dtb__1257) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1259) -> ((Base_dCommon.v_bind ((((v_recordFieldPlan dtb__1258) dtb__1257) fname) sp)) (fun (plan : t_FieldAccessPlan) -> (let arity = (B_dData_dList.v_length ((plan).f_FieldAccessPlan_planData).Elab_dTypes.f_DtData_dtDataParams) in (let tele = ((B_dData_dList.v_drop arity) (Elab_dTypes.v_dtCtorTelescope (plan).f_FieldAccessPlan_planCtor)) in (let proj = (Core_dTerm.C_Term_TProj (dtb__1256, (Elab_dTypes.v_dtCtorName (plan).f_FieldAccessPlan_planCtor), tele, (arity + (plan).f_FieldAccessPlan_planField), (plan).f_FieldAccessPlan_planField)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = (plan).f_FieldAccessPlan_planType; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1258 })))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_hasFieldAccessFuel (fuel - 1)) globals) ctx) dtb__1258) dtb__1256) dtb__1257) fname) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 1266 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabERecUpdateFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (base : Frontend_dAst.t_Expr) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fields with
  | B_dData_dList.C_List_Nil -> ((Elab_dTypes.v_errAt sp) "record update needs at least one field")
  | _ -> (if (Elab_dRecords.v_hasDuplicateFieldNames fields) then ((Elab_dTypes.v_errAt sp) "duplicate field in record update") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) base)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1260; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1261; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1262 } -> ((Base_dCommon.v_bind ((((v_recordUpdatePlan dtb__1262) dtb__1261) fields) sp)) (fun (plan : t_UpdateAccessPlan) -> (let body = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Elab_dTypes.v_dtCtorName (plan).f_UpdateAccessPlan_upCtor), (Frontend_dAst.v_detachedNodeRef sp))), (plan).f_UpdateAccessPlan_upBodyArgs, (Frontend_dAst.v_detachedNodeRef sp))) in ((Base_dCommon.v_bind ((((((((((((v_elabConAltFuel (fuel - 1)) globals) ctx) dtb__1262) (plan).f_UpdateAccessPlan_upData) (plan).f_UpdateAccessPlan_upIdxs) ((Elab_dTypes.v_evalCtx ctx) dtb__1260)) dtb__1261) (Elab_dTypes.v_dtCtorName (plan).f_UpdateAccessPlan_upCtor)) ((v_recordFieldPats (plan).f_UpdateAccessPlan_upFieldCount) sp)) sp) body)) (fun (q : (Core_dTerm.t_CaseAlt, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1263; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1264 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TRecUpd (dtb__1260, (dtb__1263).Core_dTerm.f_CaseAlt_caseAltName, (Core_dTerm.v_binderPairs (dtb__1263).Core_dTerm.f_CaseAlt_caseAltBinders), (plan).f_UpdateAccessPlan_upFieldIndices, (dtb__1263).Core_dTerm.f_CaseAlt_caseAltBody)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1261; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1264 }))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))))
)))
# 1295 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAnnFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (value : Frontend_dAst.t_Expr) (ty : Frontend_dAst.t_Expr) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) ty)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1265; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1266; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1267 } -> (let tyVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1265) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1267) value) tyVal)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1268; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1269 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1268; B_dData_dTuple.f_Tuple3_t3_u1 = tyVal; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1269 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1313 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferPiFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (implicit : bool) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (dom : Frontend_dAst.t_Expr) (cod : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) dom)) (fun (pd : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pd with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1270; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1271; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1272 } -> (let domVal = ((Elab_dTypes.v_evalCtx ctx) dtb__1270) in (let isTypeDom = (Elab_dMeta.v_isTypeDomain domVal) in (let isLinDom = ((Elab_dMeta.v_isLinearType ec) domVal) in (let _ulvl = (Elab_dTypes.v_ctxDepth ctx) in (let ctx2 = (((Elab_dTypes.v_ctxBind name) dtb__1270) ctx) in (let badQty = (match qty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1277) -> (if implicit then true else isTypeDom)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) in (let badLinQty = (match qty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1276) -> (if (Frontend_dAst.v_qtyIsZero dtb__1276) then isLinDom else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) in (if badQty then (if implicit then (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_MultiplicityImplicit (name))) name) else (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_MultiplicityTypeDomain (name))) name)) else (if badLinQty then (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_LinearTypeNeedsOne (name))) name) else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx2) dtb__1272) cod)) (fun (pc : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pc with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1273; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1274; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1275 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TPi (name, implicit, (if isLinDom then Core_dTerm.C_Rig_Rig1 else (if implicit then ((Elab_dMeta.v_implicitBinderRig ec) domVal) else (((Elab_dMeta.v_rigOfQty false) isTypeDom) qty))), dtb__1270, dtb__1273)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType (((Core_dTerm.v_levelMax dtb__1271) dtb__1274))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1275 }))
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1377 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut8 = fn in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EVar (dtb__1278, dtb__1279) -> (if (dtb__1278 = "->") then (let nd_uscrut11 = args in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1280, dtb__1281) -> (match dtb__1281 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1282, dtb__1283) -> (match dtb__1283 with
  | B_dData_dList.C_List_Nil -> ((((((((((v_inferPiFuel (fuel - 1)) globals) ctx) ec) "_") false) B_dData_dMaybe.C_Maybe_Nothing) dtb__1280) dtb__1282) sp)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_InvalidArrowType)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_InvalidArrowType)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_InvalidArrowType)
)) else (if (dtb__1278 = "Type") then (let nd_uscrut11 = args in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1284, dtb__1285) -> (match dtb__1284 with
  | Frontend_dAst.C_Expr_EInt (dtb__1286, dtb__1287) -> (match dtb__1285 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1286 < 0) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1287)) Base_dDiagnostics_dTc.C_TcErr_UniverseLevelNonNegative) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TType ((Core_dTerm.v_levelOfInt dtb__1286))); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType ((Core_dTerm.v_levelSucc (Core_dTerm.v_levelOfInt dtb__1286)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec })))
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1279)) Base_dDiagnostics_dTc.C_TcErr_TypeLevelArg)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1279)) Base_dDiagnostics_dTc.C_TcErr_TypeLevelArg)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1279)) Base_dDiagnostics_dTc.C_TcErr_TypeLevelArg)
)) else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1288, dtb__1289) -> (if (Elab_dTerm_dSupport.v_isFieldSelectorName dtb__1288) then ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint) else (if (Frontend_dReserved.v_isOverCtorName dtb__1288) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1289)) B_dData_dMaybe.C_Maybe_Nothing) (Frontend_dReserved.v_overCtorShort dtb__1288)) (Frontend_dReserved.v_overCtorTargets dtb__1288))) (fun (t : string) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1289))) args) sp) hint))) else (match ((Elab_dTypes.v_ctxLookup dtb__1288) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1290) -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) dtb__1288) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1291) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__1291))) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1292; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1293; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1294 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1294) (Core_dTerm.C_Term_TGlobal (dtb__1288))) dtb__1292)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1293; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1294 }))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup dtb__1288) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1295) -> (if (((v_skipArithSpecForHint ec) dtb__1288) hint) then ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1295)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1296; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1297; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1298 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1298) (Core_dTerm.C_Term_TGlobal (dtb__1288))) dtb__1296)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1297; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1298 }))
  | _ -> failwith "DT: impossible branch"
))) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1288) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1299) -> (Base_dDiag.C_Check_OkC (dtb__1299))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1295)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1300; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1301; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1302 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1302) (Core_dTerm.C_Term_TGlobal (dtb__1288))) dtb__1300)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1301; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1302 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1288) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1303) -> (Base_dDiag.C_Check_OkC (dtb__1303))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__1289)) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__1288))) dtb__1288)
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
  | Frontend_dAst.C_Expr_EVar (dtb__1304, dtb__1305) -> (if (Elab_dTerm_dSupport.v_isFieldSelectorName dtb__1304) then ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint) else (if (Frontend_dReserved.v_isOverCtorName dtb__1304) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1305)) B_dData_dMaybe.C_Maybe_Nothing) (Frontend_dReserved.v_overCtorShort dtb__1304)) (Frontend_dReserved.v_overCtorTargets dtb__1304))) (fun (t : string) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1305))) args) sp) hint))) else (match ((Elab_dTypes.v_ctxLookup dtb__1304) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1306) -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) dtb__1304) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1307) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__1307))) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1308; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1309; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1310 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1310) (Core_dTerm.C_Term_TGlobal (dtb__1304))) dtb__1308)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1309; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1310 }))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup dtb__1304) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1311) -> (if (((v_skipArithSpecForHint ec) dtb__1304) hint) then ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1311)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1312; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1313; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1314 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1314) (Core_dTerm.C_Term_TGlobal (dtb__1304))) dtb__1312)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1313; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1314 }))
  | _ -> failwith "DT: impossible branch"
))) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1304) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1315) -> (Base_dDiag.C_Check_OkC (dtb__1315))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1311)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1316; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1317; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1318 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1318) (Core_dTerm.C_Term_TGlobal (dtb__1304))) dtb__1316)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1317; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1318 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1304) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1319) -> (Base_dDiag.C_Check_OkC (dtb__1319))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__1305)) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__1304))) dtb__1304)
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
# 1450 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppGeneralFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1320, dtb__1321) -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1320) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1322) -> (Base_dDiag.C_Check_OkC (dtb__1322))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
)))
# 1465 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppGeneralGoFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) fn)) (fun (pf : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pf with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1323; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1324; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1325 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) dtb__1325) dtb__1324) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1326; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1327; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1328 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__1328) dtb__1323) dtb__1326)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1327; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1328 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 1481 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferArgsFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((((v_inferArgsGo 64) globals) ctx) ec) ty) args) sp) hint)))
# 1646 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferArgsGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let forced = ((Elab_dTypes.v_forceVal ec) ty) in (match forced with
  | Core_dTerm.C_Value_VPi (dtb__1329, dtb__1330, dtb__1331, dtb__1332, dtb__1333) -> (if dtb__1330 then (if ((Elab_dDict.v_isDictDomain ec) dtb__1332) then (if ((Elab_dDict.v_dictArgUnsolvedMeta ec) dtb__1332) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec) dtb__1332) dtb__1333) args) sp) hint) else ((Base_dCommon.v_bind (((((((v_constrainDictDomFuel (fuel - 1)) globals) ec) ctx) dtb__1332) args) sp)) (fun (ec0 : Elab_dTypes.t_Ec) -> (let nd_uscrut15 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec0) ((Elab_dTypes.v_forceVal ec0) dtb__1332)) sp) in (match nd_uscrut15 with
  | Base_dDiag.C_Check_ErrC (dtb__1334) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec0)) ((Elab_dTypes.v_forceVal ec0) dtb__1332)) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec0) dtb__1332) dtb__1333) args) sp) hint) else (if ((Elab_dDict.v_isRigidDictArg ec0) ((Elab_dTypes.v_forceVal ec0) dtb__1332)) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec0) dtb__1332) dtb__1333) args) sp) hint) else (Base_dDiag.C_Check_ErrC (dtb__1334))))
  | Base_dDiag.C_Check_OkC (dtb__1335) -> (match dtb__1335 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1336; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1337 } -> (let ty2 = ((Core_dEval.v_applyClosure dtb__1333) ((Elab_dTypes.v_evalCtx ctx) dtb__1336)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1337) ty2) args) sp) hint)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1338; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1339; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1340 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1336; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, dtb__1338)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1339; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1340 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))) else (if ((Elab_dDict.v_isMemberDomain ec) dtb__1332) then (match ((((Elab_dDict.v_memberLookup 64) (Elab_dTypes.v_ctxDepth ctx)) ec) dtb__1332) with
  | Elab_dDict.C_MemberLookup_MemberFound (dtb__1341, dtb__1342) -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1342) ((Core_dEval.v_applyClosure dtb__1333) dtb__1341)) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1343; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1344; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1345 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote (Elab_dTypes.v_ctxDepth ctx)) dtb__1341); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1343)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1344; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1345 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Elab_dDict.C_MemberLookup_MemberAbsent -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_NoInstanceFound ("row membership"))) "row membership")
  | Elab_dDict.C_MemberLookup_MemberAmbiguous (dtb__1346) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1347; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1348 } -> (let ec2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1348) Elab_dTypes.C_ConstraintKind_CkRow) m) dtb__1332) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ec2) ((Core_dEval.v_applyClosure dtb__1333) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1347))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1349; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1350; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1351 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1347; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1349)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1350; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1351 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | Elab_dDict.C_MemberLookup_MemberStuck -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1352; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1353 } -> (let ec2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1353) Elab_dTypes.C_ConstraintKind_CkRow) m) dtb__1332) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ec2) ((Core_dEval.v_applyClosure dtb__1333) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1352))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1354; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1355; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1356 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1352; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1354)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1355; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1356 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) else (if (((Elab_dMeta.v_isImplicitDomain ctx) ec) dtb__1332) then (if ((Elab_dMeta.v_isStringImplicitDomain ec) dtb__1332) then (match args with
  | B_dData_dList.C_List__x58__x58_ (dtb__1357, dtb__1358) -> (match (v_instArgOperand dtb__1357) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1359) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1359) dtb__1332)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1360; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1361 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1361) ((Core_dEval.v_applyClosure dtb__1333) ((Elab_dTypes.v_evalCtx ctx) dtb__1360))) dtb__1358) sp) hint)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1362; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1363; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1364 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1360; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1331 }, dtb__1362)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1363; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1364 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1365; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1366 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1366) ((Core_dEval.v_applyClosure dtb__1333) ((Elab_dTypes.v_evalCtx ctx) dtb__1365))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1367; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1368; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1369 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1365; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1331 }, dtb__1367)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1368; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1369 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1370; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1371 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1371) ((Core_dEval.v_applyClosure dtb__1333) ((Elab_dTypes.v_evalCtx ctx) dtb__1370))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1372; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1373; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1374 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1370; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1331 }, dtb__1372)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1373; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1374 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1375; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1376 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1376) ((Core_dEval.v_applyClosure dtb__1333) ((Elab_dTypes.v_evalCtx ctx) dtb__1375))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1377; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1378; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1379 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1375; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1331 }, dtb__1377)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1378; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1379 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)) else ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_ImplicitParamKind)))) else (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | B_dData_dList.C_List__x58__x58_ (dtb__1380, dtb__1381) -> (let ec0 = (match hint with
  | B_dData_dMaybe.C_Maybe_Nothing -> ec
  | B_dData_dMaybe.C_Maybe_Just (dtb__1387) -> (if (((((v_remainingExplicitPis 64) ctx) ec) forced) = (B_dData_dList.v_length args)) then (match ((((v_tryUseHint ctx) dtb__1387) ec) forced) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ec
  | B_dData_dMaybe.C_Maybe_Just (dtb__1388) -> dtb__1388
  | _ -> failwith "DT: impossible branch"
) else ec)
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain ec0) sp) dtb__1329) dtb__1331) dtb__1332)) (fun (argRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind (((v_expandArgListLit ec0) dtb__1332) dtb__1380)) (fun (a2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec0) a2) dtb__1332)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1382; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1383 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1383) ((Core_dEval.v_applyClosure dtb__1333) ((Elab_dTypes.v_evalCtx ctx) dtb__1382))) dtb__1381) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1384; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1385; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1386 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1382; B_dData_dTuple.f_Tuple2_t2_u1 = argRig }, dtb__1384)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1385; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1386 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | B_dData_dList.C_List__x58__x58_ (dtb__1389, dtb__1390) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_exprSpan dtb__1389)) Base_dDiagnostics_dTc.C_TcErr_TooManyArgs)
  | _ -> failwith "DT: impossible branch"
)
))))
# 1786 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_deferDictBinderFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1391; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1392 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ((((((Elab_dTypes.v_ecAddConstraint dtb__1392) Elab_dTypes.C_ConstraintKind_CkDict) m) ((Elab_dTypes.v_forceVal dtb__1392) dom)) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx))) ((Core_dEval.v_applyClosure clo) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1391))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1393; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1394; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1395 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1391; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, dtb__1393)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1394; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1395 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
# 1804 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_constrainDictDomFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (dom : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dDict.v_dictClassArg ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ec))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1396) -> (match ((Elab_dDict.v_dictArgKind ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ec))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1397) -> (let nd_uscrut11 = dtb__1396 in (match nd_uscrut11 with
  | Core_dTerm.C_Value_VMeta (dtb__1398, dtb__1399) -> (match dtb__1399 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1396) dtb__1397) args) sp)) (fun (ecProbe : Elab_dTypes.t_Ec) -> (match ((Core_dTerm.v_metaLookup dtb__1398) (Elab_dTypes.v_ecSolTbl ecProbe)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1400) -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) dtb__1398) B_dData_dList.C_List_Nil) dtb__1400) with
  | Base_dDiag.C_Check_OkC (dtb__1401) -> (Base_dDiag.C_Check_OkC (((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__1401))))
  | Base_dDiag.C_Check_ErrC (dtb__1402) -> (Base_dDiag.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1396) dtb__1397) args) sp)
)
  | _ -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1396) dtb__1397) args) sp)
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1832 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_constrainDictDomGoKFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (argTy : Core_dTerm.t_Value) (argKind : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (ec))
  | B_dData_dList.C_List__x58__x58_ (dtb__1403, dtb__1404) -> (let nd_uscrut11 = (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1403) in (match nd_uscrut11 with
  | Base_dDiag.C_Check_OkC (dtb__1405) -> (match dtb__1405 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1406; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1407; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1408 } -> (let forced = ((Elab_dTypes.v_forceVal dtb__1408) dtb__1407) in (if (Core_dTerm.v_isTypeValue forced) then ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1408) ctx) argTy) argKind) dtb__1404) sp) else (if (((((Elab_dDict.v_argHeadMatchesKind globals) dtb__1408) ctx) forced) argKind) then (match ((((Elab_dMeta.v_convEc dtb__1408) (Elab_dTypes.v_ctxDepth ctx)) argTy) (Elab_dDict.v_neutralHeadOrSelf forced)) with
  | Base_dDiag.C_Check_OkC (dtb__1409) -> (Base_dDiag.C_Check_OkC (dtb__1409))
  | Base_dDiag.C_Check_ErrC (dtb__1410) -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1408) ctx) argTy) argKind) dtb__1404) sp)
  | _ -> failwith "DT: impossible branch"
) else ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1408) ctx) argTy) argKind) dtb__1404) sp))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__1411) -> (Base_dDiag.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1967 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithCheckFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((v_arithOpNameOf ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1412) -> ((((((((v_specializeArithCheckOpFuel (fuel - 1)) globals) ctx) ec) dtb__1412) args) expected) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))
# 1977 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithCheckOpFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut8 = args in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1413, dtb__1414) -> (match dtb__1414 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1415, dtb__1416) -> (match dtb__1416 with
  | B_dData_dList.C_List_Nil -> (if ((v_isNatTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1413) v_natTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1417; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1418 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1418) dtb__1415) v_natTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1419; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1420 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_natApp2 sp) op) dtb__1417) dtb__1419); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1420 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if ((v_isIntTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1413) v_intTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1421; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1422 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1422) dtb__1415) v_intTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1423; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1424 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_intApp2 sp) op) dtb__1421) dtb__1423); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1424 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if ((v_isFloatTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1413) v_floatTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1425; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1426 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1426) dtb__1415) v_floatTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1427; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1428 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_floatApp2 sp) op) dtb__1425) dtb__1427); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1428 }))))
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
# 2023 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((v_arithOpNameOf ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1429) -> (((((((v_specializeArithAppOpFuel (fuel - 1)) globals) ctx) ec) dtb__1429) args) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))
# 2033 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithAppOpFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1430, dtb__1431) -> (match dtb__1431 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1432, dtb__1433) -> (match dtb__1433 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1430)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1434; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1435; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1436 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1436) dtb__1432)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1437; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1438; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1439 } -> (if (if ((v_isNatTy dtb__1439) dtb__1435) then ((v_isNatTy dtb__1439) dtb__1438) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_natApp2 sp) op) dtb__1434) dtb__1437); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1439 })))) else (if (if ((v_isIntTy dtb__1439) dtb__1435) then ((v_isIntTy dtb__1439) dtb__1438) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_intApp2 sp) op) dtb__1434) dtb__1437); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1439 })))) else (if (if ((v_isFloatTy dtb__1439) dtb__1435) then ((v_isFloatTy dtb__1439) dtb__1438) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_floatApp2 sp) op) dtb__1434) dtb__1437); B_dData_dTuple.f_Tuple3_t3_u1 = v_floatTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1439 })))) else (if (if ((v_isNatTy dtb__1439) dtb__1435) then ((v_isIntTy dtb__1439) dtb__1438) else false) then (match (v_isEIntExpr dtb__1432) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1440) -> ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_exprSpan dtb__1432)) dtb__1440)) (fun (bNat : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_natApp2 sp) op) dtb__1434) bNat); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1439 }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_intApp2 sp) op) (v_natToIntTerm dtb__1434)) dtb__1437); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1439 }))))
  | _ -> failwith "DT: impossible branch"
) else (if (if ((v_isIntTy dtb__1439) dtb__1435) then ((v_isNatTy dtb__1439) dtb__1438) else false) then (match (v_isEIntExpr dtb__1430) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1441) -> ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_exprSpan dtb__1430)) dtb__1441)) (fun (aNat : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_natApp2 sp) op) aNat) dtb__1437); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1439 }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((((v_intApp2 sp) op) dtb__1434) (v_natToIntTerm dtb__1437)); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1439 }))))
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
# 2069 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = (v_handleOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_performOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1442) -> ((Base_dObs.v_obsCheck "vuna.elab.term.infer") (fun (_u : int) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1443) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_listLitElems expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1444) -> ((Base_dCommon.v_bind ((((v_expandListLit ec) ((v_listLitFamily ec) ((Elab_dTypes.v_forceVal ec) expected))) dtb__1444) (Frontend_dAst.v_exprSpan expr))) (fun (e2 : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) e2) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dObs.v_obsDefCheckAt 3) "vuna.elab.term.core") (v_exprFormName expr)) (fun (_u : int) -> ((((((v_checkEFuelNoRow fuel) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1445) -> (match dtb__1445 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1446; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1447; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1448 } -> ((v_firstSuccessElseFirstError ((((((v_handleCheckCandidate fuel) globals) ctx) ec) expr) expected)) (v_handleCandidateOrder (v_isSimpleComp dtb__1446)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 2122 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRow = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (v_doMarkerHead expr) then (match (v_decodeDoBlock expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1449) -> ((Base_dCommon.v_bind ((((((v_checkDoBlockFuel (fuel - 1)) globals) ctx) ec) dtb__1449) expected)) (fun (r : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1450) -> (Base_dDiag.C_Check_OkC (dtb__1450))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) (v_doChainFallback dtb__1449)) expected)
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
) else ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) expr) expected))))
# 2213 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_overValueAppArgMatches = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arg : Frontend_dAst.t_Expr) (target : string) -> (let nd_uscrut6 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1451) -> (match dtb__1451 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__1452) -> ((((((v_argMatchesAgainst fuel) globals) ctx) ec) arg) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) (dtb__1452).Elab_dTypes.f_DtCtor_dtCtorType))
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__1453) -> ((((((v_argMatchesAgainst fuel) globals) ctx) ec) arg) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1453))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiag.C_Check_OkC (false))
)))
# 2222 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_argMatchesAgainst = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arg : Frontend_dAst.t_Expr) (ty : Core_dTerm.t_Value) -> (let nd_uscrut6 = (((v_stripImplicitPis ctx) ec) ty) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1454) -> (match dtb__1454 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1455; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1456 } -> (match ((((((v_checkEFuel fuel) globals) ctx) dtb__1456) arg) dtb__1455) with
  | Base_dDiag.C_Check_OkC (dtb__1457) -> (Base_dDiag.C_Check_OkC (true))
  | Base_dDiag.C_Check_ErrC (dtb__1458) -> (Base_dDiag.C_Check_OkC (false))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (false))
  | _ -> failwith "DT: impossible branch"
)))
# 2231 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_overValueAppArgMatchesAll = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arg : Frontend_dAst.t_Expr) (targets : string B_dData_dList.t_List) -> (((B_dClass_dTraversable.v_mapM (B_dData_dList.v_Traversable_u8d5b00b732ee433e_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_uf Base_dDiag.v_Applicative_u83f629f6859439d4_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check)) (((((v_overValueAppArgMatches fuel) globals) ctx) ec) arg)) targets))
# 2242 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolveOverValueAppTarget = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (short : string) (targets : string B_dData_dList.t_List) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let nd_uscrut9 = ((B_dData_dList.v_filter ((((v_overValueAppCandidateMatches globals) ctx) ec) expected)) targets) in (match nd_uscrut9 with
  | B_dData_dList.C_List_Nil -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
  | B_dData_dList.C_List__x58__x58_ (dtb__1459, dtb__1460) -> (match dtb__1460 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__1459))
  | _ -> (match args with
  | B_dData_dList.C_List_Nil -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
  | B_dData_dList.C_List__x58__x58_ (dtb__1461, dtb__1462) -> ((Base_dCommon.v_bind ((((((v_overValueAppArgMatchesAll (fuel - 1)) globals) ctx) ec) dtb__1461) nd_uscrut9)) (fun (oks : bool B_dData_dList.t_List) -> (let nd_uscrut17 = ((v_selectByBools nd_uscrut9) oks) in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1463, dtb__1464) -> (match dtb__1464 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__1463))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
))))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
)))
# 2266 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRowPlain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((v_checkEFuelNoRowPlainGo fuel) globals) ctx) ec) expr) expected)))
# 2270 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRowPlainGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = expr in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EInterp (dtb__1465, dtb__1466) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EDo (dtb__1467, dtb__1468) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1469, dtb__1470, dtb__1471) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ERecord (dtb__1472, dtb__1473, dtb__1474) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EField (dtb__1475, dtb__1476, dtb__1477) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ELet (dtb__1478, dtb__1479, dtb__1480, dtb__1481) -> (((((((((v_checkLetFuel (fuel - 1)) globals) ctx) ec) dtb__1478) dtb__1479) dtb__1480) expected) (Frontend_dAst.v_nodeRefSpan dtb__1481))
  | Frontend_dAst.C_Expr_ECase (dtb__1482, dtb__1483, dtb__1484) -> ((((((((v_checkCaseFuel (fuel - 1)) globals) ctx) ec) dtb__1482) (v_altsToPairs dtb__1483)) expected) (Frontend_dAst.v_nodeRefSpan dtb__1484))
  | Frontend_dAst.C_Expr_EIf (dtb__1485, dtb__1486, dtb__1487, dtb__1488) -> ((Base_dCommon.v_bind ((((((v_checkCondBoolFuel (fuel - 1)) globals) ctx) ec) dtb__1485) (Frontend_dAst.v_nodeRefSpan dtb__1488))) (fun (pc : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1489; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1490 } -> (let attempt = ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1490) dtb__1486) expected)) (fun (pt : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pt with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1495; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1496 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1496) dtb__1487) expected)) (fun (pe : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pe with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1497; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1498 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (dtb__1489, dtb__1495, dtb__1497)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1498 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) in (match attempt with
  | Base_dDiag.C_Check_OkC (dtb__1491) -> (Base_dDiag.C_Check_OkC (dtb__1491))
  | Base_dDiag.C_Check_ErrC (dtb__1492) -> (match ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) dtb__1490) expr) expected) with
  | Base_dDiag.C_Check_OkC (dtb__1493) -> (Base_dDiag.C_Check_OkC (dtb__1493))
  | Base_dDiag.C_Check_ErrC (dtb__1494) -> (Base_dDiag.C_Check_ErrC (dtb__1492))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_EPi (dtb__1499, dtb__1500, dtb__1501, dtb__1502, dtb__1503, dtb__1504) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EApp (dtb__1505, dtb__1506, dtb__1507) -> (match dtb__1505 with
  | Frontend_dAst.C_Expr_EVar (dtb__1508, dtb__1509) -> (if (dtb__1508 = "->") then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (if (dtb__1508 = "Type") then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (match dtb__1506 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1510, dtb__1511) -> (match dtb__1511 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1512, dtb__1513) -> (match dtb__1513 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut19 = (Frontend_dReserved.v_classify dtb__1508) in (match nd_uscrut19 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1514) -> (match dtb__1514 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1507)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsAscribe -> ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1512)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1515; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1516; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1517 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1517) dtb__1510) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__1515))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1508, dtb__1509))) (B_dData_dList.C_List__x58__x58_ (dtb__1510, (B_dData_dList.C_List__x58__x58_ (dtb__1512, B_dData_dList.C_List_Nil))))) expected) (Frontend_dAst.v_nodeRefSpan dtb__1507))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1508, dtb__1509))) (B_dData_dList.C_List__x58__x58_ (dtb__1510, (B_dData_dList.C_List__x58__x58_ (dtb__1512, B_dData_dList.C_List_Nil))))) expected) (Frontend_dAst.v_nodeRefSpan dtb__1507))
))
  | _ -> (let nd_uscrut18 = (Frontend_dReserved.v_classify dtb__1508) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1518) -> (match dtb__1518 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1507)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1508, dtb__1509))) dtb__1506) expected) (Frontend_dAst.v_nodeRefSpan dtb__1507))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1508, dtb__1509))) dtb__1506) expected) (Frontend_dAst.v_nodeRefSpan dtb__1507))
))
)
  | _ -> (let nd_uscrut15 = (Frontend_dReserved.v_classify dtb__1508) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1519) -> (match dtb__1519 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1507)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1508, dtb__1509))) dtb__1506) expected) (Frontend_dAst.v_nodeRefSpan dtb__1507))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1508, dtb__1509))) dtb__1506) expected) (Frontend_dAst.v_nodeRefSpan dtb__1507))
))
)
  | _ -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__1508) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1520) -> (match dtb__1520 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1507)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1508, dtb__1509))) dtb__1506) expected) (Frontend_dAst.v_nodeRefSpan dtb__1507))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1508, dtb__1509))) dtb__1506) expected) (Frontend_dAst.v_nodeRefSpan dtb__1507))
))
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) dtb__1505) dtb__1506) expected) (Frontend_dAst.v_nodeRefSpan dtb__1507))
)
  | Frontend_dAst.C_Expr_ELam (dtb__1521, dtb__1522, dtb__1523) -> ((((((((v_checkLamFuel (fuel - 1)) globals) ctx) ec) dtb__1521) dtb__1522) expected) (Frontend_dAst.v_nodeRefSpan dtb__1523))
  | Frontend_dAst.C_Expr_EFloat (dtb__1524, dtb__1525) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1526) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1527) -> (match dtb__1527 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1528; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1529 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1529) dtb__1528) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1530, dtb__1531, dtb__1532) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1533) -> (match dtb__1533 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1534; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1535 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1535) dtb__1534) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1536) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1537) -> (match dtb__1537 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1538; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1539 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1539) dtb__1538) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1540) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1541) -> (match dtb__1541 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1542; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1543 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1543) dtb__1542) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1544) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1545) -> (match dtb__1545 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1546; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1547 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1547) dtb__1546) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1548) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1549) -> (match dtb__1549 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1550; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1551 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1551) dtb__1550) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1552, dtb__1553, dtb__1554, dtb__1555, dtb__1556) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1557) -> (match dtb__1557 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1558; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1559 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1559) dtb__1558) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1560, dtb__1561) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1562) -> (match dtb__1562 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1563; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1564 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1564) dtb__1563) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1565, dtb__1566) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1567) -> (match dtb__1567 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1568; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1569 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1569) dtb__1568) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1570, dtb__1571) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1572) -> (match dtb__1572 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1573; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1574 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1574) dtb__1573) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1575) -> (match dtb__1575 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1576, dtb__1577) -> (match dtb__1577 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1576 = Base_dIntrinsics.v_floatTypeName) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TFloat (dtb__1524)); B_dData_dTuple.f_Tuple2_t2_u1 = ec })) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1578) -> (match dtb__1578 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1579; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1580 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1580) dtb__1579) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1581) -> (match dtb__1581 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1582; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1583 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1583) dtb__1582) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1584) -> (match dtb__1584 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1585; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1586 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1586) dtb__1585) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1587, dtb__1588, dtb__1589) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1590) -> (match dtb__1590 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1591; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1592 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1592) dtb__1591) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1593, dtb__1594, dtb__1595, dtb__1596, dtb__1597) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1598) -> (match dtb__1598 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1599; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1600 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1600) dtb__1599) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1601) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1525)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1602) -> (match dtb__1602 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1603; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1604 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1604) dtb__1603) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1605, dtb__1606) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EStr (dtb__1607, dtb__1608) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1609) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1610) -> (match dtb__1610 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1611; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1612 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1612) dtb__1611) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1613, dtb__1614, dtb__1615) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1616) -> (match dtb__1616 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1617; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1618 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1618) dtb__1617) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1619) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1620) -> (match dtb__1620 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1621; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1622 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1622) dtb__1621) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1623) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1624) -> (match dtb__1624 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1625; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1626 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1626) dtb__1625) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1627) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1628) -> (match dtb__1628 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1629; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1630 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1630) dtb__1629) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1631) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1632) -> (match dtb__1632 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1633; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1634 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1634) dtb__1633) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1635, dtb__1636, dtb__1637, dtb__1638, dtb__1639) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1640) -> (match dtb__1640 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1641; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1642 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1642) dtb__1641) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1643, dtb__1644) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1645) -> (match dtb__1645 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1646; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1647 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1647) dtb__1646) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1648, dtb__1649) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1650) -> (match dtb__1650 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1651; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1652 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1652) dtb__1651) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1653, dtb__1654) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1655) -> (match dtb__1655 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1656; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1657 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1657) dtb__1656) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1658) -> (match dtb__1658 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1659, dtb__1660) -> (match dtb__1660 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1659 = Base_dIntrinsics.v_strTypeName) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TStr (dtb__1607)); B_dData_dTuple.f_Tuple2_t2_u1 = ec })) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1661) -> (match dtb__1661 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1662; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1663 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1663) dtb__1662) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1664) -> (match dtb__1664 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1665; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1666 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1666) dtb__1665) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1667) -> (match dtb__1667 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1668; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1669 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1669) dtb__1668) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1670, dtb__1671, dtb__1672) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1673) -> (match dtb__1673 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1674; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1675 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1675) dtb__1674) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1676, dtb__1677, dtb__1678, dtb__1679, dtb__1680) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1681) -> (match dtb__1681 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1682; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1683 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1683) dtb__1682) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1684) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1608)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1685) -> (match dtb__1685 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1686; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1687 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1687) dtb__1686) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1688, dtb__1689) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EInt (dtb__1690, dtb__1691) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1692) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1693) -> (match dtb__1693 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1694; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1695 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1695) dtb__1694) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1696, dtb__1697, dtb__1698) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1699) -> (match dtb__1699 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1700; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1701 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1701) dtb__1700) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1702) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1703) -> (match dtb__1703 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1704; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1705 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1705) dtb__1704) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1706) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1707) -> (match dtb__1707 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1708; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1709 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1709) dtb__1708) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1710) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1711) -> (match dtb__1711 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1712; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1713 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1713) dtb__1712) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1714) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1715) -> (match dtb__1715 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1716; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1717 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1717) dtb__1716) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1718, dtb__1719, dtb__1720, dtb__1721, dtb__1722) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1723) -> (match dtb__1723 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1724; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1725 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1725) dtb__1724) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1726, dtb__1727) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1728) -> (match dtb__1728 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1729; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1730 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1730) dtb__1729) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1731, dtb__1732) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1733) -> (match dtb__1733 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1734; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1735 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1735) dtb__1734) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1736, dtb__1737) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1738) -> (match dtb__1738 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1739; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1740 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1740) dtb__1739) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1741) -> (match dtb__1741 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1742, dtb__1743) -> (match dtb__1743 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1742 = Base_dIntrinsics.v_natTypeName) then ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_nodeRefSpan dtb__1691)) dtb__1690)) (fun (t : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = t; B_dData_dTuple.f_Tuple2_t2_u1 = ec })))) else (if (dtb__1742 = Base_dIntrinsics.v_intTypeName) then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1744) -> (match dtb__1744 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1745; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1746 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1746) dtb__1745) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1747) -> (match dtb__1747 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1748; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1749 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1749) dtb__1748) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1750) -> (match dtb__1750 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1751; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1752 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1752) dtb__1751) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1753, dtb__1754, dtb__1755) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1756) -> (match dtb__1756 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1757; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1758 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1758) dtb__1757) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1759, dtb__1760, dtb__1761, dtb__1762, dtb__1763) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1764) -> (match dtb__1764 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1765; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1766 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1766) dtb__1765) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1767) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1691)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1768) -> (match dtb__1768 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1769; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1770 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1770) dtb__1769) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1771, dtb__1772) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__1773, dtb__1774) -> (if (Frontend_dReserved.v_isHoleName dtb__1773) then (let pmeta = (((((Elab_dMetaSpans.v_newHoleMeta ctx) ec) (Frontend_dAst.v_nodeRefSpan dtb__1774)) expected) (Frontend_dReserved.v_holeNameOf dtb__1773)) in (match pmeta with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1775; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1776 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1775; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1776 }))
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = (Frontend_dReserved.v_classify dtb__1773) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1777) -> (match dtb__1777 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1778, dtb__1779) -> ((Base_dCommon.v_bind (((((((v_resolveOverValueTarget globals) ctx) ec) dtb__1778) dtb__1779) expected) (Frontend_dAst.v_nodeRefSpan dtb__1774))) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1774))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1774))))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__1780, dtb__1781) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1774)) (B_dData_dMaybe.C_Maybe_Just (expected))) dtb__1780) dtb__1781)) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1774))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1774))))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1773, dtb__1774))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1774))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1773, dtb__1774))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1774))
)))
  | _ -> failwith "DT: impossible branch"
))))
# 2552 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((Elab_dTerm_dSupport.v_checkBindingSigs rec_u) binds)) (fun (_u : int) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (fuel - 1)) ec) binds)) (fun (binds2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx) ec) binds2) body) rec_u) expected) sp)))))))
# 2705 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((Elab_dTerm_dSupport.v_checkBindingSigs rec_u) binds)) (fun (_u : int) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (fuel - 1)) ec) binds)) (fun (binds2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx) ec) binds2) body) rec_u) sp)))))))
# 2715 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetGoFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : bool) (mc7 : Core_dTerm.t_Value) (mc8 : Base_dSource.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1782, dtb__1783) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((((((v_checkLetOneFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1782) dtb__1783) mc5) mc6) mc7) mc8))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc7))
  | _ -> failwith "DT: impossible branch"
))
# 2724 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetOneFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bnd : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (B_dData_dTuple_dOps.v_firstOf bnd) with
  | Frontend_dAst.C_Pat_PVar (dtb__1784, dtb__1785) -> (let value = (B_dData_dTuple_dOps.v_secondOf bnd) in ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1786; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1787; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1788 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1787) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1784) dtb__1787) ctx) in ((Base_dCommon.v_bind (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx2) dtb__1788) rest) body) rec_u) expected) sp)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1789; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1790 } -> (let bodyTerm2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1790) ctx) rig) dtb__1787) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1789) else dtb__1789) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (dtb__1784, rig, B_dData_dMaybe.C_Maybe_Nothing, ((Base_dSource.v_spanAtName dtb__1784) (Frontend_dAst.v_nodeRefSpan dtb__1785)), bodyTerm2)), dtb__1786, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1790 })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Pat_PWild (dtb__1791) -> (let value = (B_dData_dTuple_dOps.v_secondOf bnd) in ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1792; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1793; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1794 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1793) in ((Base_dCommon.v_bind (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx) dtb__1794) rest) body) rec_u) expected) sp)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1795; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1796 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam ("_", rig, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.v_nodeRefSpan dtb__1791), (((Core_dTerm.v_shift 0) 1) dtb__1795))), dtb__1792, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1796 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Pat_PAs (dtb__1797, dtb__1798, dtb__1799) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PCon (dtb__1800, dtb__1801, dtb__1802) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PInt (dtb__1803, dtb__1804) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PStr (dtb__1805, dtb__1806) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PRecord (dtb__1807, dtb__1808, dtb__1809) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | _ -> failwith "DT: impossible branch"
)))
# 2776 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetGoFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut8 = binds in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1810, dtb__1811) -> (match dtb__1810 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1812; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1813 } -> (match dtb__1812 with
  | Frontend_dAst.C_Pat_PVar (dtb__1814, dtb__1815) -> (((((((((((v_inferLetBoundFuel (fuel - 1)) globals) ctx) ec) dtb__1814) dtb__1813) dtb__1811) body) rec_u) ((Base_dSource.v_spanAtName dtb__1814) (Frontend_dAst.v_nodeRefSpan dtb__1815))) sp)
  | Frontend_dAst.C_Pat_PWild (dtb__1816) -> ((((((((((v_inferLetIgnoredFuel (fuel - 1)) globals) ctx) ec) dtb__1813) dtb__1811) body) rec_u) (Frontend_dAst.v_nodeRefSpan dtb__1816)) sp)
  | Frontend_dAst.C_Pat_PAs (dtb__1817, dtb__1818, dtb__1819) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1813, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1812; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1811), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1812)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1812)))))
  | Frontend_dAst.C_Pat_PCon (dtb__1820, dtb__1821, dtb__1822) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1813, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1812; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1811), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1812)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1812)))))
  | Frontend_dAst.C_Pat_PInt (dtb__1823, dtb__1824) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1813, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1812; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1811), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1812)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1812)))))
  | Frontend_dAst.C_Pat_PStr (dtb__1825, dtb__1826) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1813, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1812; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1811), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1812)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1812)))))
  | Frontend_dAst.C_Pat_PRecord (dtb__1827, dtb__1828, dtb__1829) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1813, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1812; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1811), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1812)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1812)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) body)
  | _ -> failwith "DT: impossible branch"
))))
# 2794 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetBoundFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (value : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (binderSp : Base_dSource.t_Span) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1830; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1831; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1832 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1831) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) dtb__1831) ctx) in ((Base_dCommon.v_bind ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx2) dtb__1832) rest) body) rec_u) sp)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1833; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1834; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1835 } -> (let bodyTerm2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1835) ctx) rig) dtb__1831) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1833) else dtb__1833) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, bodyTerm2)), dtb__1830, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1834; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1835 })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
# 2816 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetIgnoredFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (value : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (binderSp : Base_dSource.t_Span) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1836; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1837; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1838 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1837) in ((Base_dCommon.v_bind ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx) dtb__1838) rest) body) rec_u) sp)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1839; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1840; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1841 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam ("_", rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, (((Core_dTerm.v_shift 0) 1) dtb__1839))), dtb__1836, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1840; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1841 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 2922 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelHint = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1842) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_performOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1843) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1844) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match expr with
  | Frontend_dAst.C_Expr_EApp (dtb__1845, dtb__1846, dtb__1847) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) dtb__1845) dtb__1846) (Frontend_dAst.v_nodeRefSpan dtb__1847)) (B_dData_dMaybe.C_Maybe_Just (expected)))
  | _ -> (((((v_inferEFuel fuel) globals) ctx) ec) expr)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 3209 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkByInferFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = ((((((v_inferEFuelHint (fuel - 1)) globals) ctx) ec) expr) expected) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_OkC (dtb__1848) -> (match dtb__1848 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1849; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1850; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1851 } -> (match ((((v_coerceTerm dtb__1851) expected) dtb__1850) dtb__1849) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1852) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1852; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__1851) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__1851) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__1850) with
  | Base_dDiag.C_Check_ErrC (dtb__1853) -> (match ((((((v_tryEffLift ctx) globals) dtb__1851) expected) dtb__1850) dtb__1849) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1854) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1854); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) (B_dData_dTuple_dOps.v_secondOf dtb__1854)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_unhandledEffectLabel dtb__1851) expected) dtb__1850) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1855) -> ((Base_dDiag.v_onErrDiag (fun (d : Base_dDiag.t_Diagnostic) -> ((Elab_dTerm_dSupport.v_withEffectLabels dtb__1855) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldEffect (("actual: " ^ (Core_dEval.v_showValue dtb__1850))))) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldEffect (("expected: " ^ (Core_dEval.v_showValue expected))))) d))))) (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dDiagnostics_dTc.C_TcErr_UnhandledEffects ((v_joinEffectLabels dtb__1855)))) (v_joinEffectLabels dtb__1855)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_exprSpan expr)) dtb__1853)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb__1856) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1849; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__1856) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__1857) -> (Base_dDiag.C_Check_ErrC (dtb__1857))
  | _ -> failwith "DT: impossible branch"
))))
# 3230 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLamFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dSource.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1858, dtb__1859) -> (match dtb__1858 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1860; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1861 } -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (let forced = ((Elab_dTypes.v_forceVal mc3) mc6) in (let nd_uscrut16 = forced in (match nd_uscrut16 with
  | Core_dTerm.C_Value_VFloat (dtb__1862) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VIf (dtb__1863, dtb__1864, dtb__1865) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VBool (dtb__1866) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VStr (dtb__1867) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VNat (dtb__1868) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VInt (dtb__1869) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VProj (dtb__1870, dtb__1871, dtb__1872, dtb__1873, dtb__1874) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VCase (dtb__1875, dtb__1876) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VCon (dtb__1877, dtb__1878) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VApp (dtb__1879, dtb__1880) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VMeta (dtb__1881, dtb__1882) -> (match dtb__1882 with
  | B_dData_dList.C_List_Nil -> (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (match (((Elab_dMetaSpans.v_newMetaAt mc7) mc2) mc3) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1883; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1884 } -> (let domVal = ((Elab_dTypes.v_evalCtx mc2) dtb__1883) in (match (((Elab_dMetaSpans.v_newMetaAt mc7) mc2) dtb__1884) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1885; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1886 } -> (let piVal = (Core_dTerm.C_Value_VPi ("_", false, Core_dTerm.C_Rig_RigOmega, domVal, { Core_dTerm.f_Closure_closureEnv = B_dData_dList.C_List_Nil; Core_dTerm.f_Closure_closureBody = dtb__1885 })) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl dtb__1886)) (Elab_dTypes.v_ecSolsP dtb__1886)) lvl) dtb__1881) B_dData_dList.C_List_Nil) piVal) with
  | Base_dDiag.C_Check_OkC (dtb__1887) -> ((((((((v_checkLamFuel (mc0 - 1)) mc1) mc2) ((Elab_dTypes.v_ecPutSols dtb__1886) (Core_dTerm.v_solsList dtb__1887))) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1860; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1861 }, dtb__1859))) mc5) piVal) mc7)
  | Base_dDiag.C_Check_ErrC (dtb__1888) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
)
  | Core_dTerm.C_Value_VNeutral (dtb__1889) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VLam (dtb__1890, dtb__1891, dtb__1892) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VType (dtb__1893) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VPi (dtb__1894, dtb__1895, dtb__1896, dtb__1897, dtb__1898) -> (if dtb__1895 then (if (if ((Elab_dDict.v_isDictDomain mc3) dtb__1897) then true else (((Elab_dMeta.v_isImplicitDomain mc2) mc3) dtb__1897)) then (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let v = ((Elab_dMeta.v_freshVarValue dtb__1894) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1894) dtb__1897) mc2) in (let expected2 = ((Core_dEval.v_applyClosure dtb__1898) v) in ((Base_dCommon.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) mc3) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1860; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1861 }, dtb__1859))) mc5) expected2) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1899; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1900 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__1894, dtb__1896, ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__1897)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) expected2)))), Base_dSource.v_spanEmpty, dtb__1899)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1900 }))
  | _ -> failwith "DT: impossible branch"
))))))) else ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_ImplicitParamKind)) else (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let v = ((Elab_dMeta.v_freshVarValue dtb__1894) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1860) dtb__1897) mc2) in (let expected2 = ((Core_dEval.v_applyClosure dtb__1898) v) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain mc3) mc7) dtb__1860) dtb__1896) dtb__1897)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) mc3) dtb__1859) mc5) expected2) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1901; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1902 } -> (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1902) mc2) lamRig) dtb__1897) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1901) else dtb__1901) in (let slot0 = ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__1897)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) expected2)))) in (let slot = (if ((Elab_dMeta.v_ctxHasLinear mc3) mc2) then (if (((Elab_dMeta.v_termHasOuterLinear mc3) ctx2) dtb__1901) then (Core_dTerm.v_markLamLinear slot0) else slot0) else slot0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__1860, lamRig, slot, dtb__1861, inner2)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1902 })))))
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6))
  | _ -> failwith "DT: impossible branch"
))
# 3332 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut5 = expr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EFloat (dtb__1903, dtb__1904) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EInterp (dtb__1905, dtb__1906) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EDo (dtb__1907, dtb__1908) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1909, dtb__1910, dtb__1911) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ERecord (dtb__1912, dtb__1913, dtb__1914) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EField (dtb__1915, dtb__1916, dtb__1917) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EIf (dtb__1918, dtb__1919, dtb__1920, dtb__1921) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ECase (dtb__1922, dtb__1923, dtb__1924) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ELet (dtb__1925, dtb__1926, dtb__1927, dtb__1928) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EPi (dtb__1929, dtb__1930, dtb__1931, dtb__1932, dtb__1933, dtb__1934) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EApp (dtb__1935, dtb__1936, dtb__1937) -> (match dtb__1935 with
  | Frontend_dAst.C_Expr_EVar (dtb__1938, dtb__1939) -> (if (if (dtb__1938 = "->") then true else (dtb__1938 = "Type")) then (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr) else (match ((Elab_dTypes.v_ctxLookup dtb__1938) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1940) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__1938) then (match (((((((v_inferAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1938) dtb__1936) (Frontend_dAst.v_nodeRefSpan dtb__1939)) with
  | Base_dDiag.C_Check_ErrC (dtb__1941) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Base_dDiag.C_Check_OkC (dtb__1942) -> (Base_dDiag.C_Check_OkC (dtb__1942))
  | _ -> failwith "DT: impossible branch"
) else (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
)
  | Frontend_dAst.C_Expr_ELam (dtb__1943, dtb__1944, dtb__1945) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EStr (dtb__1946, dtb__1947) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EInt (dtb__1948, dtb__1949) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EVar (dtb__1950, dtb__1951) -> (match ((Elab_dTypes.v_ctxLookup dtb__1950) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1952) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_typeLookup globals) ec) dtb__1950) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1953) -> (match (Core_dTerm.v_typeLevelOf ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1953))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1954) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_typeHeadTerm ec) dtb__1950); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1954; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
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
# 3378 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkTypeInferFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1955; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1956; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1957 } -> (let forced = ((Elab_dTypes.v_forceVal dtb__1957) dtb__1956) in (match (Core_dTerm.v_typeLevelOf forced) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1958) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1955; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1958; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1957 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dDiagnostics_dTc.C_TcErr_ExpectedType (((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__1956)))) ((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__1956))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
# 3396 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1959, dtb__1960) -> (if (Frontend_dReserved.v_isOverCtorName dtb__1959) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1960)) (B_dData_dMaybe.C_Maybe_Just (expected))) (Frontend_dReserved.v_overCtorShort dtb__1959)) (Frontend_dReserved.v_overCtorTargets dtb__1959))) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1960))) args) expected) sp))) else (if (Frontend_dReserved.v_isOverValueName dtb__1959) then ((Base_dCommon.v_bind (((((((((v_resolveOverValueAppTarget (fuel - 1)) globals) ctx) ec) (Frontend_dReserved.v_overValueShort dtb__1959)) (Frontend_dReserved.v_overValueTargets dtb__1959)) args) expected) sp)) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1960))) args) expected) sp))) else (match ((Elab_dTypes.v_ctxLookup dtb__1959) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1961) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((Elab_dMeta.v_isSortVal ec) expected) then (match ((Elab_dMeta.v_typeNameOfDualCtor ec) dtb__1959) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1962) -> ((((((((v_checkAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1962) args) expected) (Frontend_dAst.v_nodeRefSpan dtb__1960))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__1959) then ((((((((v_checkAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1959) args) expected) (Frontend_dAst.v_nodeRefSpan dtb__1960)) else ((((((((((v_checkAppByValueFuel fuel) globals) ctx) ec) fn) dtb__1959) args) expected) sp) (Frontend_dAst.v_nodeRefSpan dtb__1960)))
  | _ -> failwith "DT: impossible branch"
) else ((((((((((v_checkAppByValueFuel fuel) globals) ctx) ec) fn) dtb__1959) args) expected) sp) (Frontend_dAst.v_nodeRefSpan dtb__1960)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
)))
# 3429 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppByValueFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) (vsp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut10 = (((Elab_dMeta.v_valueLookup globals) ec) name) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1963) -> (match dtb__1963 with
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__1964) -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__1965) -> ((((((((v_checkAppCtorFuel (fuel - 1)) globals) ctx) ec) name) args) expected) vsp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 3442 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppUnderTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((((v_inferAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1966; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1967; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1968 } -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1968) (Elab_dTypes.v_ctxDepth ctx)) expected) (Core_dTerm.C_Value_VType (dtb__1967)))) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1966; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3453 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppUnderTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (((Elab_dMeta.v_typeHeadLookup globals) ec) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1969) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1969)) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1970; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1971; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1972 } -> (match (Core_dTerm.v_typeLevelOf ((Elab_dTypes.v_forceVal dtb__1972) dtb__1971)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1973) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((v_typeAppTerm dtb__1972) name) dtb__1970); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1973; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1972 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_AppliedNotType (name))) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 3544 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeEqAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if ((Elab_dDict.v_isEqMethod ec) name) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1974, dtb__1975) -> (match dtb__1975 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1976, dtb__1977) -> (match dtb__1977 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1974)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1978; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1979; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1980 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1980) dtb__1976)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1981; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1982; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1983 } -> (let nd_uscrut29 = (((((v_coerceNatOperands dtb__1983) dtb__1979) dtb__1982) dtb__1978) dtb__1981) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1983) (Elab_dTypes.v_ctxDepth ctx)) dtb__1979) dtb__1982)) (fun (ec3 : Elab_dTypes.t_Ec) -> ((((((((Elab_dDict.v_specializeEqTy globals) ctx) name) dtb__1978) dtb__1981) sp) dtb__1979) ec3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1984) -> (match dtb__1984 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1985; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1986; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1987 } -> ((((((((Elab_dDict.v_specializeEqTy globals) ctx) name) dtb__1986) dtb__1987) sp) (B_dData_dTuple_dOps.v_firstOf dtb__1985)) dtb__1983)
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
# 3568 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeCmpAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if ((Elab_dDict.v_isCmpMethod ec) name) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1988, dtb__1989) -> (match dtb__1989 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1990, dtb__1991) -> (match dtb__1991 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1988)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1992; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1993; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1994 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1994) dtb__1990)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1995; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1996; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1997 } -> (let nd_uscrut29 = (((((v_coerceNatOperands dtb__1997) dtb__1993) dtb__1996) dtb__1992) dtb__1995) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1997) (Elab_dTypes.v_ctxDepth ctx)) dtb__1993) dtb__1996)) (fun (ec3 : Elab_dTypes.t_Ec) -> ((((((((Elab_dDict.v_specializeCmpTy globals) ctx) name) dtb__1992) dtb__1995) sp) dtb__1993) ec3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1998) -> (match dtb__1998 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1999; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2000; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2001 } -> ((((((((Elab_dDict.v_specializeCmpTy globals) ctx) name) dtb__2000) dtb__2001) sp) (B_dData_dTuple_dOps.v_firstOf dtb__1999)) dtb__1997)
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
# 3594 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeOpAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (name = Base_dIntrinsics.v_interpMethodName) then (((((((v_specializeInterpPrimApp (fuel - 1)) globals) ctx) ec) name) args) sp) else ((Base_dCommon.v_bind (((((((v_specializeEqAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2002) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2002))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeCmpAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r2 : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2003) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2003))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeBoolAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r3 : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2004) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2004))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_specializeArithAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))
# 3631 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeInterpPrimApp = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (_uname : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2005, dtb__2006) -> (match dtb__2006 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2005)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2007; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2008; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2009 } -> (let tyv = ((Elab_dTypes.v_forceVal dtb__2009) dtb__2008) in (if (v_isStringTyValue tyv) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2007; B_dData_dTuple.f_Tuple3_t3_u1 = tyv; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2009 })))) else (if (if ((v_isIntTy dtb__2009) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2009) Base_dIntrinsics.v_intTypeName)) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromIntTerm dtb__2007); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2009 })))) else (if (if ((v_isNatTy dtb__2009) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2009) Base_dIntrinsics.v_natTypeName)) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromIntTerm (v_natToIntTerm dtb__2007)); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2009 })))) else (if (if ((v_isFloatTy dtb__2009) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2009) Base_dIntrinsics.v_floatTypeName)) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromFloatTerm dtb__2007); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2009 })))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))))
# 3671 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeBoolAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (if (name = "&&") then true else (name = "||")) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2010, dtb__2011) -> (match dtb__2011 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2012, dtb__2013) -> (match dtb__2013 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__2010) Elab_dPrelude.v_boolTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2014; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2015 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__2015) dtb__2012) Elab_dPrelude.v_boolTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2016; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2017 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((Elab_dDict.v_boolShortCircuit name) dtb__2014) dtb__2016); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2017 }))))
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
# 3692 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppGeneralFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__2018, dtb__2019) -> ((Base_dCommon.v_bind ((((((((v_specializeArithCheckFuel (fuel - 1)) globals) ctx) ec) dtb__2018) args) expected) sp)) (fun (arith : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (let nd_uscrut11 = arith in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_skipArithSpecForExpected ec) dtb__2018) expected) then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__2018) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (let nd_uscrut14 = mspec in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2020) -> (match dtb__2020 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2021; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2022; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2023 } -> (match ((((v_coerceTerm dtb__2023) expected) dtb__2022) dtb__2021) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2024) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2024; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2023 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2023) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2022)) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2021; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2025) -> (match dtb__2025 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2026; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2027 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2026; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2027 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
)))
# 3959 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppCtorFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dMeta.v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2028) -> (let nd_uscrut10 = ((((v_ctorFamilyArgs ec) ctx) dtb__2028) expected) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__2028))) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2029; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2030; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2031 } -> (let ctorTerm = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2031) (Core_dTerm.C_Term_TGlobal (name))) dtb__2029)) in (match ((((v_coerceTerm dtb__2031) expected) dtb__2030) ctorTerm) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2032) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2032; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2031 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__2031) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2030) with
  | Base_dDiag.C_Check_OkC (dtb__2033) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2033) (Core_dTerm.C_Term_TGlobal (name))) dtb__2029)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2033 }))
  | Base_dDiag.C_Check_ErrC (dtb__2034) -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_CtorError ((Frontend_dAst.v_ctorDisplayName name), (Base_dDiag.v_diagText dtb__2034)))) (Frontend_dAst.v_ctorDisplayName name)) (Base_dDiag.v_diagText dtb__2034))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2035) -> (match dtb__2035 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2036; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2037; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2038 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) dtb__2038) dtb__2037) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2039; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2040; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2041 } -> (let allArgs = ((B_dData_dList.v_append dtb__2036) dtb__2039) in (match ((((v_coerceTerm dtb__2041) expected) dtb__2040) ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2041) (Core_dTerm.C_Term_TGlobal (name))) allArgs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2042) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2042; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2041 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__2041) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2040) with
  | Base_dDiag.C_Check_OkC (dtb__2043) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_stampAppSpan sp) (((Elab_dMeta.v_ctorAppTermEc dtb__2043) (Core_dTerm.C_Term_TGlobal (name))) allArgs)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2043 }))
  | Base_dDiag.C_Check_ErrC (dtb__2044) -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_CtorError ((Frontend_dAst.v_ctorDisplayName name), (Base_dDiag.v_diagText dtb__2044)))) (Frontend_dAst.v_ctorDisplayName name)) (Base_dDiag.v_diagText dtb__2044))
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
# 4324 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabDoChain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (plan : t_DoPlan) (steps : t_DoChainStep B_dData_dList.t_List) (last : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut7 = steps in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2045, dtb__2046) -> (match dtb__2045 with
  | C_DoChainStep_DoChainStep (dtb__2047, dtb__2048, dtb__2049, dtb__2050) -> (match (((Elab_dMetaSpans.v_newMetaAt dtb__2049) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2051; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2052 } -> (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2051) in (let mArgTy = ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) aVal) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__2047) aVal) ctx) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain dtb__2052) dtb__2049) "_") (plan).f_DoPlan_planRigE) mArgTy)) (fun (argRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__2052) dtb__2048) mArgTy)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2053; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2054 } -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain dtb__2054) dtb__2049) dtb__2047) (plan).f_DoPlan_planInnerRig) aVal)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx2) dtb__2054) plan) dtb__2046) last)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2055; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2056 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((((((((((v_doBindAppTerm dtb__2054) dtb__2056) ctx) dtb__2049) dtb__2050) plan) dtb__2047) aVal) dtb__2053) argRig) lamRig) dtb__2055); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2056 }))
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
# 4358 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkDoBlockFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (chain : t_DoChain) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = ((((v_doBlockShapeOf globals) ctx) ec) (chain).f_DoChain_doChainCanonical) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2057) -> (match dtb__2057 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2058; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2059; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2060 } -> (let nd_uscrut15 = ((v_splitDoExpected ec) expected) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2061; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2062 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) dtb__2062) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2063; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2064 } -> (let mVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2061) in (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2063) in ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) dtb__2064) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2058) dtb__2059) dtb__2060) mVal) aVal)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2065) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2065).f_DoPlan_planEc) dtb__2065) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2066; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2067 } -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2067) (Elab_dTypes.v_ctxDepth ctx)) expected) ((Core_dEval.v_applyValue (dtb__2065).f_DoPlan_planMVal) (dtb__2065).f_DoPlan_planAVal))) (fun (ec4 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2066; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) ec4) }))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2068) -> (match dtb__2068 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2069; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2070 } -> ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) ec) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2058) dtb__2059) dtb__2060) dtb__2069) dtb__2070)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2071) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2071).f_DoPlan_planEc) dtb__2071) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2072; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2073 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2072; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__2073) }))))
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
# 4401 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferDoBlockFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (chain : t_DoChain) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut5 = ((((v_doBlockShapeOf globals) ctx) ec) (chain).f_DoChain_doChainCanonical) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2074) -> (match dtb__2074 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2075; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2076; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2077 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2078; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2079 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) dtb__2079) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2080; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2081 } -> (let mVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2078) in (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2080) in (let resultTy = ((Core_dEval.v_applyValue mVal) aVal) in ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) dtb__2081) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2075) dtb__2076) dtb__2077) mVal) aVal)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2082) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2082).f_DoPlan_planEc) dtb__2082) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2083; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2084 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2083; B_dData_dTuple.f_Tuple3_t3_u1 = resultTy; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2084 }))))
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

# 3477 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_checkTypeAtKind = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VType (dtb__2085) -> ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) (((((v_checkTypeFuel 256) globals) ctx) ec) expr))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2086; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2087; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2088 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2086; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2088 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut6 = expr in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EFloat (dtb__2089, dtb__2090) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EInterp (dtb__2091, dtb__2092) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EDo (dtb__2093, dtb__2094) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__2095, dtb__2096, dtb__2097) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ERecord (dtb__2098, dtb__2099, dtb__2100) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EField (dtb__2101, dtb__2102, dtb__2103) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EIf (dtb__2104, dtb__2105, dtb__2106, dtb__2107) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ECase (dtb__2108, dtb__2109, dtb__2110) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ELet (dtb__2111, dtb__2112, dtb__2113, dtb__2114) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EPi (dtb__2115, dtb__2116, dtb__2117, dtb__2118, dtb__2119, dtb__2120) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EApp (dtb__2121, dtb__2122, dtb__2123) -> (match dtb__2121 with
  | Frontend_dAst.C_Expr_EVar (dtb__2124, dtb__2125) -> (match ((Elab_dTypes.v_ctxLookup dtb__2124) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2126) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2124) then (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__2124) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__2124))) dtb__2124)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2127) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel 256) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2127)) dtb__2122) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2128; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2129; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2130 } -> (match ((((Elab_dMeta.v_convEc dtb__2130) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2129) with
  | Base_dDiag.C_Check_OkC (dtb__2131) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_typeAppTerm dtb__2131) dtb__2124) dtb__2128); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2131 }))
  | Base_dDiag.C_Check_ErrC (dtb__2132) -> (((Base_dDiagnostics_dTc.v_tcTypeMismatch sp) (Core_dEval.v_showValue expected)) (Core_dEval.v_showValue dtb__2129))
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
  | Frontend_dAst.C_Expr_ELam (dtb__2133, dtb__2134, dtb__2135) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EStr (dtb__2136, dtb__2137) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EInt (dtb__2138, dtb__2139) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EVar (dtb__2140, dtb__2141) -> (match ((Elab_dTypes.v_ctxLookup dtb__2140) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2142) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2140) then (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__2140) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__2140))) dtb__2140)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2143) -> ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((Elab_dMeta.v_convEc ec) (Elab_dTypes.v_ctxDepth ctx)) expected) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2143)))) (fun (ec1 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_typeHeadTerm ec1) dtb__2140); B_dData_dTuple.f_Tuple2_t2_u1 = ec1 }))))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
))

# 1133 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planData = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2144; f_FieldAccessPlan_planCtor = dtb__2145; f_FieldAccessPlan_planIdxs = dtb__2146; f_FieldAccessPlan_planRecord = dtb__2147; f_FieldAccessPlan_planField = dtb__2148; f_FieldAccessPlan_planFieldCount = dtb__2149; f_FieldAccessPlan_planType = dtb__2150 } -> dtb__2144
  | _ -> failwith "DT: impossible branch"
))

# 1134 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planCtor = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2151; f_FieldAccessPlan_planCtor = dtb__2152; f_FieldAccessPlan_planIdxs = dtb__2153; f_FieldAccessPlan_planRecord = dtb__2154; f_FieldAccessPlan_planField = dtb__2155; f_FieldAccessPlan_planFieldCount = dtb__2156; f_FieldAccessPlan_planType = dtb__2157 } -> dtb__2152
  | _ -> failwith "DT: impossible branch"
))

# 1135 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planIdxs = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2158; f_FieldAccessPlan_planCtor = dtb__2159; f_FieldAccessPlan_planIdxs = dtb__2160; f_FieldAccessPlan_planRecord = dtb__2161; f_FieldAccessPlan_planField = dtb__2162; f_FieldAccessPlan_planFieldCount = dtb__2163; f_FieldAccessPlan_planType = dtb__2164 } -> dtb__2160
  | _ -> failwith "DT: impossible branch"
))

# 1136 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRecord = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2165; f_FieldAccessPlan_planCtor = dtb__2166; f_FieldAccessPlan_planIdxs = dtb__2167; f_FieldAccessPlan_planRecord = dtb__2168; f_FieldAccessPlan_planField = dtb__2169; f_FieldAccessPlan_planFieldCount = dtb__2170; f_FieldAccessPlan_planType = dtb__2171 } -> dtb__2168
  | _ -> failwith "DT: impossible branch"
))

# 1137 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planField = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2172; f_FieldAccessPlan_planCtor = dtb__2173; f_FieldAccessPlan_planIdxs = dtb__2174; f_FieldAccessPlan_planRecord = dtb__2175; f_FieldAccessPlan_planField = dtb__2176; f_FieldAccessPlan_planFieldCount = dtb__2177; f_FieldAccessPlan_planType = dtb__2178 } -> dtb__2176
  | _ -> failwith "DT: impossible branch"
))

# 1138 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planFieldCount = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2179; f_FieldAccessPlan_planCtor = dtb__2180; f_FieldAccessPlan_planIdxs = dtb__2181; f_FieldAccessPlan_planRecord = dtb__2182; f_FieldAccessPlan_planField = dtb__2183; f_FieldAccessPlan_planFieldCount = dtb__2184; f_FieldAccessPlan_planType = dtb__2185 } -> dtb__2184
  | _ -> failwith "DT: impossible branch"
))

# 1139 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planType = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2186; f_FieldAccessPlan_planCtor = dtb__2187; f_FieldAccessPlan_planIdxs = dtb__2188; f_FieldAccessPlan_planRecord = dtb__2189; f_FieldAccessPlan_planField = dtb__2190; f_FieldAccessPlan_planFieldCount = dtb__2191; f_FieldAccessPlan_planType = dtb__2192 } -> dtb__2192
  | _ -> failwith "DT: impossible branch"
))

# 1143 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upData = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2193; f_UpdateAccessPlan_upCtor = dtb__2194; f_UpdateAccessPlan_upIdxs = dtb__2195; f_UpdateAccessPlan_upRecord = dtb__2196; f_UpdateAccessPlan_upFieldCount = dtb__2197; f_UpdateAccessPlan_upFieldIndices = dtb__2198; f_UpdateAccessPlan_upBodyArgs = dtb__2199 } -> dtb__2193
  | _ -> failwith "DT: impossible branch"
))

# 1144 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upCtor = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2200; f_UpdateAccessPlan_upCtor = dtb__2201; f_UpdateAccessPlan_upIdxs = dtb__2202; f_UpdateAccessPlan_upRecord = dtb__2203; f_UpdateAccessPlan_upFieldCount = dtb__2204; f_UpdateAccessPlan_upFieldIndices = dtb__2205; f_UpdateAccessPlan_upBodyArgs = dtb__2206 } -> dtb__2201
  | _ -> failwith "DT: impossible branch"
))

# 1145 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upIdxs = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2207; f_UpdateAccessPlan_upCtor = dtb__2208; f_UpdateAccessPlan_upIdxs = dtb__2209; f_UpdateAccessPlan_upRecord = dtb__2210; f_UpdateAccessPlan_upFieldCount = dtb__2211; f_UpdateAccessPlan_upFieldIndices = dtb__2212; f_UpdateAccessPlan_upBodyArgs = dtb__2213 } -> dtb__2209
  | _ -> failwith "DT: impossible branch"
))

# 1146 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upRecord = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2214; f_UpdateAccessPlan_upCtor = dtb__2215; f_UpdateAccessPlan_upIdxs = dtb__2216; f_UpdateAccessPlan_upRecord = dtb__2217; f_UpdateAccessPlan_upFieldCount = dtb__2218; f_UpdateAccessPlan_upFieldIndices = dtb__2219; f_UpdateAccessPlan_upBodyArgs = dtb__2220 } -> dtb__2217
  | _ -> failwith "DT: impossible branch"
))

# 1147 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upFieldCount = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2221; f_UpdateAccessPlan_upCtor = dtb__2222; f_UpdateAccessPlan_upIdxs = dtb__2223; f_UpdateAccessPlan_upRecord = dtb__2224; f_UpdateAccessPlan_upFieldCount = dtb__2225; f_UpdateAccessPlan_upFieldIndices = dtb__2226; f_UpdateAccessPlan_upBodyArgs = dtb__2227 } -> dtb__2225
  | _ -> failwith "DT: impossible branch"
))

# 1148 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upFieldIndices = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2228; f_UpdateAccessPlan_upCtor = dtb__2229; f_UpdateAccessPlan_upIdxs = dtb__2230; f_UpdateAccessPlan_upRecord = dtb__2231; f_UpdateAccessPlan_upFieldCount = dtb__2232; f_UpdateAccessPlan_upFieldIndices = dtb__2233; f_UpdateAccessPlan_upBodyArgs = dtb__2234 } -> dtb__2233
  | _ -> failwith "DT: impossible branch"
))

# 1149 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upBodyArgs = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2235; f_UpdateAccessPlan_upCtor = dtb__2236; f_UpdateAccessPlan_upIdxs = dtb__2237; f_UpdateAccessPlan_upRecord = dtb__2238; f_UpdateAccessPlan_upFieldCount = dtb__2239; f_UpdateAccessPlan_upFieldIndices = dtb__2240; f_UpdateAccessPlan_upBodyArgs = dtb__2241 } -> dtb__2241
  | _ -> failwith "DT: impossible branch"
))

# 4027 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainCanonical = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2242; f_DoChain_doChainSteps = dtb__2243; f_DoChain_doChainLast = dtb__2244; f_DoChain_doChainSpan = dtb__2245 } -> dtb__2242
  | _ -> failwith "DT: impossible branch"
))

# 4028 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainSteps = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2246; f_DoChain_doChainSteps = dtb__2247; f_DoChain_doChainLast = dtb__2248; f_DoChain_doChainSpan = dtb__2249 } -> dtb__2247
  | _ -> failwith "DT: impossible branch"
))

# 4029 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainLast = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2250; f_DoChain_doChainSteps = dtb__2251; f_DoChain_doChainLast = dtb__2252; f_DoChain_doChainSpan = dtb__2253 } -> dtb__2252
  | _ -> failwith "DT: impossible branch"
))

# 4030 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainSpan = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2254; f_DoChain_doChainSteps = dtb__2255; f_DoChain_doChainLast = dtb__2256; f_DoChain_doChainSpan = dtb__2257 } -> dtb__2257
  | _ -> failwith "DT: impossible branch"
))

# 4115 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bpImplicit = (fun (p : t_BindPi) -> (match p with
  | { f_BindPi_bpImplicit = dtb__2258; f_BindPi_bpRig = dtb__2259; f_BindPi_bpDom = dtb__2260 } -> dtb__2258
  | _ -> failwith "DT: impossible branch"
))

# 4116 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bpRig = (fun (p : t_BindPi) -> (match p with
  | { f_BindPi_bpImplicit = dtb__2261; f_BindPi_bpRig = dtb__2262; f_BindPi_bpDom = dtb__2263 } -> dtb__2262
  | _ -> failwith "DT: impossible branch"
))

# 4117 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bpDom = (fun (p : t_BindPi) -> (match p with
  | { f_BindPi_bpImplicit = dtb__2264; f_BindPi_bpRig = dtb__2265; f_BindPi_bpDom = dtb__2266 } -> dtb__2266
  | _ -> failwith "DT: impossible branch"
))

# 4251 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planBind = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2267; f_DoPlan_planHead = dtb__2268; f_DoPlan_planMTerm = dtb__2269; f_DoPlan_planMVal = dtb__2270; f_DoPlan_planAVal = dtb__2271; f_DoPlan_planDictTerm = dtb__2272; f_DoPlan_planRigE = dtb__2273; f_DoPlan_planRigL = dtb__2274; f_DoPlan_planInnerRig = dtb__2275; f_DoPlan_planElemFirst = dtb__2276; f_DoPlan_planEc = dtb__2277 } -> dtb__2267
  | _ -> failwith "DT: impossible branch"
))

# 4252 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planHead = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2278; f_DoPlan_planHead = dtb__2279; f_DoPlan_planMTerm = dtb__2280; f_DoPlan_planMVal = dtb__2281; f_DoPlan_planAVal = dtb__2282; f_DoPlan_planDictTerm = dtb__2283; f_DoPlan_planRigE = dtb__2284; f_DoPlan_planRigL = dtb__2285; f_DoPlan_planInnerRig = dtb__2286; f_DoPlan_planElemFirst = dtb__2287; f_DoPlan_planEc = dtb__2288 } -> dtb__2279
  | _ -> failwith "DT: impossible branch"
))

# 4253 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planMTerm = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2289; f_DoPlan_planHead = dtb__2290; f_DoPlan_planMTerm = dtb__2291; f_DoPlan_planMVal = dtb__2292; f_DoPlan_planAVal = dtb__2293; f_DoPlan_planDictTerm = dtb__2294; f_DoPlan_planRigE = dtb__2295; f_DoPlan_planRigL = dtb__2296; f_DoPlan_planInnerRig = dtb__2297; f_DoPlan_planElemFirst = dtb__2298; f_DoPlan_planEc = dtb__2299 } -> dtb__2291
  | _ -> failwith "DT: impossible branch"
))

# 4254 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planMVal = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2300; f_DoPlan_planHead = dtb__2301; f_DoPlan_planMTerm = dtb__2302; f_DoPlan_planMVal = dtb__2303; f_DoPlan_planAVal = dtb__2304; f_DoPlan_planDictTerm = dtb__2305; f_DoPlan_planRigE = dtb__2306; f_DoPlan_planRigL = dtb__2307; f_DoPlan_planInnerRig = dtb__2308; f_DoPlan_planElemFirst = dtb__2309; f_DoPlan_planEc = dtb__2310 } -> dtb__2303
  | _ -> failwith "DT: impossible branch"
))

# 4255 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planAVal = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2311; f_DoPlan_planHead = dtb__2312; f_DoPlan_planMTerm = dtb__2313; f_DoPlan_planMVal = dtb__2314; f_DoPlan_planAVal = dtb__2315; f_DoPlan_planDictTerm = dtb__2316; f_DoPlan_planRigE = dtb__2317; f_DoPlan_planRigL = dtb__2318; f_DoPlan_planInnerRig = dtb__2319; f_DoPlan_planElemFirst = dtb__2320; f_DoPlan_planEc = dtb__2321 } -> dtb__2315
  | _ -> failwith "DT: impossible branch"
))

# 4256 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planDictTerm = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2322; f_DoPlan_planHead = dtb__2323; f_DoPlan_planMTerm = dtb__2324; f_DoPlan_planMVal = dtb__2325; f_DoPlan_planAVal = dtb__2326; f_DoPlan_planDictTerm = dtb__2327; f_DoPlan_planRigE = dtb__2328; f_DoPlan_planRigL = dtb__2329; f_DoPlan_planInnerRig = dtb__2330; f_DoPlan_planElemFirst = dtb__2331; f_DoPlan_planEc = dtb__2332 } -> dtb__2327
  | _ -> failwith "DT: impossible branch"
))

# 4257 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRigE = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2333; f_DoPlan_planHead = dtb__2334; f_DoPlan_planMTerm = dtb__2335; f_DoPlan_planMVal = dtb__2336; f_DoPlan_planAVal = dtb__2337; f_DoPlan_planDictTerm = dtb__2338; f_DoPlan_planRigE = dtb__2339; f_DoPlan_planRigL = dtb__2340; f_DoPlan_planInnerRig = dtb__2341; f_DoPlan_planElemFirst = dtb__2342; f_DoPlan_planEc = dtb__2343 } -> dtb__2339
  | _ -> failwith "DT: impossible branch"
))

# 4258 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRigL = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2344; f_DoPlan_planHead = dtb__2345; f_DoPlan_planMTerm = dtb__2346; f_DoPlan_planMVal = dtb__2347; f_DoPlan_planAVal = dtb__2348; f_DoPlan_planDictTerm = dtb__2349; f_DoPlan_planRigE = dtb__2350; f_DoPlan_planRigL = dtb__2351; f_DoPlan_planInnerRig = dtb__2352; f_DoPlan_planElemFirst = dtb__2353; f_DoPlan_planEc = dtb__2354 } -> dtb__2351
  | _ -> failwith "DT: impossible branch"
))

# 4259 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planInnerRig = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2355; f_DoPlan_planHead = dtb__2356; f_DoPlan_planMTerm = dtb__2357; f_DoPlan_planMVal = dtb__2358; f_DoPlan_planAVal = dtb__2359; f_DoPlan_planDictTerm = dtb__2360; f_DoPlan_planRigE = dtb__2361; f_DoPlan_planRigL = dtb__2362; f_DoPlan_planInnerRig = dtb__2363; f_DoPlan_planElemFirst = dtb__2364; f_DoPlan_planEc = dtb__2365 } -> dtb__2363
  | _ -> failwith "DT: impossible branch"
))

# 4261 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planElemFirst = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2366; f_DoPlan_planHead = dtb__2367; f_DoPlan_planMTerm = dtb__2368; f_DoPlan_planMVal = dtb__2369; f_DoPlan_planAVal = dtb__2370; f_DoPlan_planDictTerm = dtb__2371; f_DoPlan_planRigE = dtb__2372; f_DoPlan_planRigL = dtb__2373; f_DoPlan_planInnerRig = dtb__2374; f_DoPlan_planElemFirst = dtb__2375; f_DoPlan_planEc = dtb__2376 } -> dtb__2375
  | _ -> failwith "DT: impossible branch"
))

# 4262 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planEc = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2377; f_DoPlan_planHead = dtb__2378; f_DoPlan_planMTerm = dtb__2379; f_DoPlan_planMVal = dtb__2380; f_DoPlan_planAVal = dtb__2381; f_DoPlan_planDictTerm = dtb__2382; f_DoPlan_planRigE = dtb__2383; f_DoPlan_planRigL = dtb__2384; f_DoPlan_planInnerRig = dtb__2385; f_DoPlan_planElemFirst = dtb__2386; f_DoPlan_planEc = dtb__2387 } -> dtb__2387
  | _ -> failwith "DT: impossible branch"
))
