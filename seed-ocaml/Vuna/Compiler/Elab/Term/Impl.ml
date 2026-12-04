open Vuna_runtime
type t_PerfFamily = C_PerfFamily_PerfFamily of (string) * (string) * (string)
and t_FieldAccessPlan = { f_FieldAccessPlan_planData : Elab_dTypes.t_DtData; f_FieldAccessPlan_planCtor : Elab_dTypes.t_DtCtor; f_FieldAccessPlan_planIdxs : Core_dTerm.t_Value B_dData_dList.t_List; f_FieldAccessPlan_planRecord : string; f_FieldAccessPlan_planField : int; f_FieldAccessPlan_planFieldCount : int; f_FieldAccessPlan_planType : Core_dTerm.t_Value }
and t_UpdateAccessPlan = { f_UpdateAccessPlan_upData : Elab_dTypes.t_DtData; f_UpdateAccessPlan_upCtor : Elab_dTypes.t_DtCtor; f_UpdateAccessPlan_upIdxs : Core_dTerm.t_Value B_dData_dList.t_List; f_UpdateAccessPlan_upRecord : string; f_UpdateAccessPlan_upFieldCount : int; f_UpdateAccessPlan_upFieldIndices : int B_dData_dList.t_List; f_UpdateAccessPlan_upBodyArgs : Frontend_dAst.t_Expr B_dData_dList.t_List }
and t_DoChainStep = C_DoChainStep_DoChainStep of (string) * (Frontend_dAst.t_Expr) * (Base_dSource.t_Span) * (Base_dSource.t_Span)
and t_DoChain = { f_DoChain_doChainCanonical : string; f_DoChain_doChainSteps : t_DoChainStep B_dData_dList.t_List; f_DoChain_doChainLast : Frontend_dAst.t_Expr; f_DoChain_doChainSpan : Base_dSource.t_Span }
and t_DoBindShape = C_DoBindShape_DoBindShape of (Core_dTerm.t_Rig) * (Core_dTerm.t_Rig) * (Core_dTerm.t_Rig)
and t_DoPlan = { f_DoPlan_planBind : string; f_DoPlan_planHead : Core_dTerm.t_Term; f_DoPlan_planMTerm : Core_dTerm.t_Term; f_DoPlan_planMVal : Core_dTerm.t_Value; f_DoPlan_planAVal : Core_dTerm.t_Value; f_DoPlan_planDictTerm : Core_dTerm.t_Term; f_DoPlan_planRigE : Core_dTerm.t_Rig; f_DoPlan_planRigL : Core_dTerm.t_Rig; f_DoPlan_planInnerRig : Core_dTerm.t_Rig; f_DoPlan_planEc : Elab_dTypes.t_Ec }

# 45 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_branchBinderOpaque = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (i : int) -> (let nd_uscrut3 = ((Elab_dMeta.v_ctxItemAt i) (ctx).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (match dtb__0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2 } -> (let v = ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) (((Core_dTerm.v_shift 0) (i + 1)) dtb__2)) in (let r = (((Elab_dMeta.v_isOpaqueRuntimeTyIn ec) ctx) v) in r))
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

# 996 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordTypeOf = (fun (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) ty) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__242) -> (match dtb__242 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__243, dtb__244) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) dtb__243) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__245) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__245) then (let nd_uscrut8 = (Elab_dTypes.v_dtDataCtors dtb__245) in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__246, dtb__247) -> (match dtb__247 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__245; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__246; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__244 }))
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

# 1016 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_recordFieldPatsFrom = (fun (i : int) (remaining : int) (sp : Base_dSource.t_Span) -> (if (remaining <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ((Frontend_dReserved.v_recordProjBinderName i), (Frontend_dAst.v_detachedNodeRef sp))), (((v_recordFieldPatsFrom (i + 1)) (remaining - 1)) sp)))))

# 1012 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldPats = (fun (n : int) (sp : Base_dSource.t_Span) -> (((v_recordFieldPatsFrom 0) n) sp))

# 1029 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordFieldLookupGo = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__248, dtb__249) -> (if ((dtb__248).Elab_dTypes.f_DtFieldMeta_dtFieldName = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (dtb__248).Elab_dTypes.f_DtFieldMeta_dtFieldIndex; B_dData_dTuple.f_Tuple3_t3_u1 = mc2; B_dData_dTuple.f_Tuple3_t3_u2 = (dtb__248).Elab_dTypes.f_DtFieldMeta_dtFieldType })) else (((v_recordFieldLookupGo mc0) dtb__249) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1026 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldLookup = (fun (fname : string) (dd : Elab_dTypes.t_DtData) -> (((v_recordFieldLookupGo fname) (Elab_dTypes.v_dtDataFields dd)) (B_dData_dList.v_length (Elab_dTypes.v_dtDataFields dd))))

# 1038 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdateUnknownGo = (fun (mc0 : Elab_dTypes.t_DtData) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__250, dtb__251) -> (match dtb__250 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__252; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__253 } -> (match ((v_recordFieldLookup dtb__252) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__252))
  | B_dData_dMaybe.C_Maybe_Just (dtb__254) -> ((v_recordUpdateUnknownGo mc0) dtb__251)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1046 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdateUnknown = (fun (dd : Elab_dTypes.t_DtData) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_recordUpdateUnknownGo dd) fields))

# 1050 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdateValueFor = (fun (mc0 : string) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__255, dtb__256) -> (match dtb__255 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__257; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__258 } -> (if (dtb__257 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__258)) else ((v_recordUpdateValueFor mc0) dtb__256))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1056 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdateArg = (fun (i : int) (f : Elab_dTypes.t_DtFieldMeta) (provided : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (match ((v_recordUpdateValueFor (f).Elab_dTypes.f_DtFieldMeta_dtFieldName) provided) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__259) -> dtb__259
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_recordProjBinderName i), (Frontend_dAst.v_detachedNodeRef sp)))
  | _ -> failwith "DT: impossible branch"
))

# 1063 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_recordUpdateArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) (mc2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__260, dtb__261) -> (B_dData_dList.C_List__x58__x58_ (((((v_recordUpdateArg mc0) dtb__260) mc2) mc3), ((((v_recordUpdateArgs (mc0 + 1)) dtb__261) mc2) mc3)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1069 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdatedIndices = (fun (mc0 : Elab_dTypes.t_DtData) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__262, dtb__263) -> (match dtb__262 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__264; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__265 } -> (let nd_uscrut9 = ((v_recordFieldLookup dtb__264) mc0) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_recordUpdatedIndices mc0) dtb__263)
  | B_dData_dMaybe.C_Maybe_Just (dtb__266) -> (match dtb__266 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__267; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__268; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__269 } -> (B_dData_dList.C_List__x58__x58_ (dtb__267, ((v_recordUpdatedIndices mc0) dtb__263)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1101 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldPlan = (fun (ec : Elab_dTypes.t_Ec) (baseTy : Core_dTerm.t_Value) (fname : string) (sp : Base_dSource.t_Span) -> (let nd_uscrut4 = ((v_recordTypeOf ec) baseTy) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__270) -> (match dtb__270 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__271; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__272; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__273 } -> (let nd_uscrut13 = ((v_recordFieldLookup fname) dtb__271) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__274) -> (match dtb__274 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__275; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__276; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__277 } -> (Base_dDiag.C_Check_OkC ({ f_FieldAccessPlan_planData = dtb__271; f_FieldAccessPlan_planCtor = dtb__272; f_FieldAccessPlan_planIdxs = dtb__273; f_FieldAccessPlan_planRecord = (dtb__271).Elab_dTypes.f_DtData_dtDataName; f_FieldAccessPlan_planField = dtb__275; f_FieldAccessPlan_planFieldCount = dtb__276; f_FieldAccessPlan_planType = ((Core_dEval.v_eval (B_dData_dList.v_reverse dtb__273)) dtb__277) }))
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

# 1112 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdatePlan = (fun (ec : Elab_dTypes.t_Ec) (baseTy : Core_dTerm.t_Value) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (let nd_uscrut4 = ((v_recordTypeOf ec) baseTy) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (match dtb__278 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__279; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__280; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__281 } -> (match ((v_recordUpdateUnknown dtb__279) fields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> ((Elab_dTypes.v_errAt sp) ("record type has no field " ^ dtb__282))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let fs = (Elab_dTypes.v_dtDataFields dtb__279) in (let bodyArgs = ((((v_recordUpdateArgs 0) fs) fields) sp) in (Base_dDiag.C_Check_OkC ({ f_UpdateAccessPlan_upData = dtb__279; f_UpdateAccessPlan_upCtor = dtb__280; f_UpdateAccessPlan_upIdxs = dtb__281; f_UpdateAccessPlan_upRecord = (dtb__279).Elab_dTypes.f_DtData_dtDataName; f_UpdateAccessPlan_upFieldCount = (B_dData_dList.v_length fs); f_UpdateAccessPlan_upFieldIndices = ((v_recordUpdatedIndices dtb__279) fields); f_UpdateAccessPlan_upBodyArgs = bodyArgs }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) "cannot resolve record type for update; add a type signature")
  | _ -> failwith "DT: impossible branch"
)))

# 1127 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_hasFieldDictName = (Elab_dMeta.v_dictTypeName Base_dIntrinsics.v_hasFieldClassName)

# 1137 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctxHasFieldDictGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : string) (mc5 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__283, dtb__284) -> (match dtb__283 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__285; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__286 } -> (let nd_uscrut13 = ((Elab_dTypes.v_forceVal mc3) (((Elab_dTypes.v_varTypeValue mc2) mc1) dtb__286)) in (match nd_uscrut13 with
  | Core_dTerm.C_Value_VNeutral (dtb__287) -> (match dtb__287 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__288, dtb__289) -> (if (dtb__288 = v_hasFieldDictName) then (let nd_uscrut17 = dtb__289 in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__290, dtb__291) -> (match dtb__291 with
  | B_dData_dList.C_List__x58__x58_ (dtb__292, dtb__293) -> (match dtb__293 with
  | B_dData_dList.C_List__x58__x58_ (dtb__294, dtb__295) -> (let nd_uscrut27 = ((Elab_dTypes.v_forceVal mc3) dtb__290) in (match nd_uscrut27 with
  | Core_dTerm.C_Value_VNeutral (dtb__296) -> (match dtb__296 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__297, dtb__298) -> (match dtb__298 with
  | B_dData_dList.C_List__x58__x58_ (dtb__299, dtb__300) -> (match dtb__299 with
  | Core_dTerm.C_Value_VStr (dtb__301) -> (if (dtb__301 = mc4) then (match ((((Elab_dMeta.v_convEc mc3) (Elab_dTypes.v_ctxDepth mc2)) dtb__292) mc5) with
  | Base_dDiag.C_Check_OkC (dtb__302) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TVar (dtb__285, mc1, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__294; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__302 }))
  | Base_dDiag.C_Check_ErrC (dtb__303) -> ((((((v_ctxHasFieldDictGo dtb__284) (mc1 + 1)) mc2) mc3) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
) else ((((((v_ctxHasFieldDictGo dtb__284) (mc1 + 1)) mc2) mc3) mc4) mc5))
  | _ -> ((((((v_ctxHasFieldDictGo dtb__284) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__284) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__284) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__284) (mc1 + 1)) mc2) mc3) mc4) mc5)
))
  | _ -> ((((((v_ctxHasFieldDictGo dtb__284) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__284) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__284) (mc1 + 1)) mc2) mc3) mc4) mc5)
)) else ((((((v_ctxHasFieldDictGo dtb__284) (mc1 + 1)) mc2) mc3) mc4) mc5))
  | _ -> ((((((v_ctxHasFieldDictGo dtb__284) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__284) (mc1 + 1)) mc2) mc3) mc4) mc5)
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1133 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctxHasFieldDict = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fname : string) (baseTy : Core_dTerm.t_Value) -> ((((((v_ctxHasFieldDictGo (ctx).Elab_dTypes.f_Ctx_ctxItems) 0) ctx) ec) fname) baseTy))

# 1165 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_hasFieldAccessFuel = (fun (_ufuel : int) (_uglobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (baseTerm : Core_dTerm.t_Term) (baseTy : Core_dTerm.t_Value) (fname : string) (sp : Base_dSource.t_Span) -> (let nd_uscrut8 = ((Elab_dTypes.v_forceVal ec) baseTy) in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__304) -> (match dtb__304 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__305, dtb__306) -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["type "; dtb__305; " is not a record"]))
  | _ -> (let nd_uscrut10 = ((((v_ctxHasFieldDict ctx) ec) fname) baseTy) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__307) -> (match dtb__307 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__308; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__309; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__310 } -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let labelTerm = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldLabelName)), (Core_dTerm.C_Term_TStr (fname)), Core_dTerm.C_Rig_Rig0)) in (let proj = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldGetFieldName)), labelTerm, Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) baseTy), Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) dtb__309), Core_dTerm.C_Rig_Rig0)), dtb__308, Core_dTerm.C_Rig_RigOmega)), baseTerm, Core_dTerm.C_Rig_RigOmega)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__309; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__310 })))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["cannot resolve field "; fname; "; add a HasField (Field \""; fname; "\") constraint or a record type annotation"]))
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut9 = ((((v_ctxHasFieldDict ctx) ec) fname) baseTy) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__311) -> (match dtb__311 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__312; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__313; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__314 } -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let labelTerm = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldLabelName)), (Core_dTerm.C_Term_TStr (fname)), Core_dTerm.C_Rig_Rig0)) in (let proj = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldGetFieldName)), labelTerm, Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) baseTy), Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) dtb__313), Core_dTerm.C_Rig_Rig0)), dtb__312, Core_dTerm.C_Rig_RigOmega)), baseTerm, Core_dTerm.C_Rig_RigOmega)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__313; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__314 })))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["cannot resolve field "; fname; "; add a HasField (Field \""; fname; "\") constraint or a record type annotation"]))
  | _ -> failwith "DT: impossible branch"
))
)))

# 1435 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_listLitElems = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__315, dtb__316, dtb__317) -> (match dtb__315 with
  | Frontend_dAst.C_Expr_EVar (dtb__318, dtb__319) -> (match dtb__316 with
  | B_dData_dList.C_List__x58__x58_ (dtb__320, dtb__321) -> (match dtb__321 with
  | B_dData_dList.C_List__x58__x58_ (dtb__322, dtb__323) -> (match dtb__323 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut13 = (Frontend_dReserved.v_classify dtb__318) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__324) -> (match dtb__324 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((v_listLitConsTail dtb__320) dtb__322)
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
  | Frontend_dAst.C_Expr_EVar (dtb__325, dtb__326) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__325) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__327) -> (match dtb__327 with
  | Frontend_dReserved.C_Reserved_RsListNil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 1447 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_listLitConsTail = (fun (h : Frontend_dAst.t_Expr) (t : Frontend_dAst.t_Expr) -> (match (v_listLitElems t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__328) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (h, dtb__328))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1454 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_findCtorByShort = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__329, dtb__330) -> (if ((Frontend_dAst.v_ctorShortName (Elab_dTypes.v_dtCtorName dtb__329)) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__329)) else ((v_findCtorByShort mc0) dtb__330))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1460 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_litFamilyCtor = (fun (ec : Elab_dTypes.t_Ec) (fam : string) (short : string) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> ((v_findCtorByShort short) (Elab_dTypes.v_dtDataCtors dtb__331))
  | _ -> failwith "DT: impossible branch"
))

# 1467 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandListLitGo = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__332, dtb__333) -> ((Base_dCommon.v_bind ((((v_expandListLitGo mc0) mc1) dtb__333) mc3)) (fun (t : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, (Frontend_dAst.v_detachedNodeRef mc3))), (B_dData_dList.C_List__x58__x58_ (dtb__332, (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef mc3)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef mc3)))))
  | _ -> failwith "DT: impossible branch"
))

# 1478 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowAtParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__334, dtb__335, dtb__336) -> (match dtb__334 with
  | Frontend_dAst.C_Expr_EVar (dtb__337, dtb__338) -> (match dtb__335 with
  | B_dData_dList.C_List__x58__x58_ (dtb__339, dtb__340) -> (match dtb__340 with
  | B_dData_dList.C_List__x58__x58_ (dtb__341, dtb__342) -> (match dtb__342 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut13 = (Frontend_dReserved.v_classify dtb__337) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__343) -> (match dtb__343 with
  | Frontend_dReserved.C_Reserved_RsRowAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__339; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__341 }))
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

# 1485 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_appAtParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__344, dtb__345, dtb__346) -> (match dtb__344 with
  | Frontend_dAst.C_Expr_EVar (dtb__347, dtb__348) -> (match dtb__345 with
  | B_dData_dList.C_List__x58__x58_ (dtb__349, dtb__350) -> (match dtb__350 with
  | B_dData_dList.C_List__x58__x58_ (dtb__351, dtb__352) -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__347) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__353) -> (match dtb__353 with
  | Frontend_dReserved.C_Reserved_RsAppAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__349; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__351; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__352 }))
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

# 1503 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_applyExtra = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> (Frontend_dAst.C_Expr_EApp (mc0, mc1, (Frontend_dAst.v_exprRef mc0)))
))

# 1494 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryParts = (fun (e : Frontend_dAst.t_Expr) -> (match (v_rowAtParts e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__354) -> (B_dData_dMaybe.C_Maybe_Just (dtb__354))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut2 = (v_appAtParts e) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__355) -> (match dtb__355 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__356; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__357; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__358 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyExtra dtb__356) dtb__358); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__357 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 1508 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitLabel = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = (v_rowEntryParts e) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> e
  | B_dData_dMaybe.C_Maybe_Just (dtb__359) -> (match dtb__359 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__360; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__361 } -> dtb__360
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1514 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitNameArg = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = (v_rowEntryParts e) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__362) -> (match dtb__362 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__363; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__364 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__364))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1520 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitNameExpr = (fun (e : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (match (v_rowLitNameArg e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__365) -> dtb__365
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EStr (Base_dIntrinsics.v_effDefaultInstance, (Frontend_dAst.v_detachedNodeRef sp)))
  | _ -> failwith "DT: impossible branch"
))

# 1543 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_wrapRowEntry = (fun (e : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effNamedName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ (((v_rowLitNameExpr e) sp), (B_dData_dList.C_List__x58__x58_ ((v_rowLitLabel e), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef sp))))

# 1539 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowConsEntry = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Base_dSource.t_Span) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__366, dtb__367, dtb__368) -> (match dtb__366 with
  | Frontend_dAst.C_Expr_EVar (dtb__369, dtb__370) -> (match dtb__367 with
  | B_dData_dList.C_List__x58__x58_ (dtb__371, dtb__372) -> (match dtb__372 with
  | B_dData_dList.C_List__x58__x58_ (dtb__373, dtb__374) -> (match dtb__374 with
  | B_dData_dList.C_List_Nil -> (if (dtb__369 = Base_dIntrinsics.v_effNamedName) then mc0 else ((v_wrapRowEntry mc0) mc1))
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

# 1536 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowConsArgs = (fun (e : Frontend_dAst.t_Expr) (t : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (B_dData_dList.C_List__x58__x58_ (((v_rowConsEntry e) sp), (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil)))))

# 1526 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandRowListLitGo = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__375, dtb__376) -> ((Base_dCommon.v_bind ((((v_expandRowListLitGo mc0) mc1) dtb__376) mc3)) (fun (t : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, (Frontend_dAst.v_detachedNodeRef mc3))), (((v_rowConsArgs dtb__375) t) mc3), (Frontend_dAst.v_detachedNodeRef mc3)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef mc3)))))
  | _ -> failwith "DT: impossible branch"
))

# 1554 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstCtorOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__377, dtb__378) -> (match (((v_litFamilyCtor mc0) mc1) dtb__377) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> (B_dData_dMaybe.C_Maybe_Just (dtb__379))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_firstCtorOf mc0) mc1) dtb__378)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1551 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_litFamilyCons = (fun (ec : Elab_dTypes.t_Ec) (fam : string) -> (((v_firstCtorOf ec) fam) (B_dData_dList.C_List__x58__x58_ ("::", (B_dData_dList.C_List__x58__x58_ ("Cons", B_dData_dList.C_List_Nil))))))

# 1562 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_expandListLit = (fun (ec : Elab_dTypes.t_Ec) (fam : string) (elems : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fam = Base_dIntrinsics.v_effRowFamilyName) then (match (((v_litFamilyCtor ec) fam) "Nil") with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__380) -> (match ((v_litFamilyCons ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__381) -> ((((v_expandRowListLitGo (Elab_dTypes.v_dtCtorName dtb__380)) (Elab_dTypes.v_dtCtorName dtb__381)) elems) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (match (((v_litFamilyCtor ec) fam) "Nil") with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__382) -> (match ((v_litFamilyCons ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__383) -> ((((v_expandListLitGo (Elab_dTypes.v_dtCtorName dtb__382)) (Elab_dTypes.v_dtCtorName dtb__383)) elems) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1580 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_listLitFamily = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) -> (match ((Elab_dMeta.v_expectedFamilyOf ec) expected) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__384) -> dtb__384
  | B_dData_dMaybe.C_Maybe_Nothing -> Base_dIntrinsics.v_listFamilyName
  | _ -> failwith "DT: impossible branch"
))

# 1587 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_expandArgListLit = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (a : Frontend_dAst.t_Expr) -> (match (v_listLitElems a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__385) -> ((((v_expandListLit ec) ((v_listLitFamily ec) ((Elab_dTypes.v_forceVal ec) dom))) dtb__385) (Frontend_dAst.v_exprSpan a))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (a))
  | _ -> failwith "DT: impossible branch"
))

# 1806 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitTerm = (fun (n : int) -> (Core_dTerm.C_Term_TNat (n)))

# 1811 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitResult = (fun (sp : Base_dSource.t_Span) (n : int) -> (if (n < 0) then ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NatLiteralOutOfRange) else (Base_dDiag.C_Check_OkC ((v_natLitTerm n)))))

# 1814 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natToIntTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("natToInt")), t, Core_dTerm.C_Rig_Rig1)))

# 1817 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_intTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_intTypeName, B_dData_dList.C_List_Nil))))

# 1820 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_natTypeName, B_dData_dList.C_List_Nil))))

# 1824 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_floatTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_floatTypeName, B_dData_dList.C_List_Nil))))

# 1827 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isIntTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__386) -> (match dtb__386 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__387, dtb__388) -> (match dtb__388 with
  | B_dData_dList.C_List_Nil -> (dtb__387 = Base_dIntrinsics.v_intTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 1833 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNatTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__389) -> (match dtb__389 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__390, dtb__391) -> (match dtb__391 with
  | B_dData_dList.C_List_Nil -> (dtb__390 = Base_dIntrinsics.v_natTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 450 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitCaseFast = (fun (ec : Elab_dTypes.t_Ec) (scrutTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (if ((v_isNatTy ec) scrutTy) then (v_natLitCaseAlts alts) else false) then (v_natLitCaseHasCatchAll alts) else false))

# 1840 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isFloatTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__392) -> (match dtb__392 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__393, dtb__394) -> (match dtb__394 with
  | B_dData_dList.C_List_Nil -> (dtb__393 = Base_dIntrinsics.v_floatTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 1302 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_skipArithSpecForExpected = (fun (ec : Elab_dTypes.t_Ec) (name : string) (expected : Core_dTerm.t_Value) -> (match ((Elab_dDict.v_numMethodOpName ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__395) -> (if ((v_isIntTy ec) expected) then false else (if ((v_isNatTy ec) expected) then false else (if ((v_isFloatTy ec) expected) then false else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VMeta (dtb__396, dtb__397) -> false
  | _ -> true
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1319 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_skipArithSpecForHint = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__398) -> (((v_skipArithSpecForExpected mc0) mc1) dtb__398)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1847 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_coerceTerm = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (if (if ((v_isIntTy ec) expected) then ((v_isNatTy ec) actual) else false) then (B_dData_dMaybe.C_Maybe_Just ((v_natToIntTerm term))) else B_dData_dMaybe.C_Maybe_Nothing))

# 1852 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_coerceNatOperands = (fun (ec : Elab_dTypes.t_Ec) (aTy : Core_dTerm.t_Value) (bTy : Core_dTerm.t_Value) (aTerm : Core_dTerm.t_Term) (bTerm : Core_dTerm.t_Term) -> (if (if ((v_isNatTy ec) aTy) then ((v_isNatTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = v_intTyValue; B_dData_dTuple.f_Tuple2_t2_u1 = v_intTyValue }; B_dData_dTuple.f_Tuple3_t3_u1 = (v_natToIntTerm aTerm); B_dData_dTuple.f_Tuple3_t3_u2 = (v_natToIntTerm bTerm) })) else (if (if ((v_isNatTy ec) aTy) then ((v_isIntTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = v_intTyValue; B_dData_dTuple.f_Tuple2_t2_u1 = bTy }; B_dData_dTuple.f_Tuple3_t3_u1 = (v_natToIntTerm aTerm); B_dData_dTuple.f_Tuple3_t3_u2 = bTerm })) else (if (if ((v_isIntTy ec) aTy) then ((v_isNatTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = aTy; B_dData_dTuple.f_Tuple2_t2_u1 = v_intTyValue }; B_dData_dTuple.f_Tuple3_t3_u1 = aTerm; B_dData_dTuple.f_Tuple3_t3_u2 = (v_natToIntTerm bTerm) })) else B_dData_dMaybe.C_Maybe_Nothing))))

# 1870 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithOpNameOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) -> (if (mc1 = "+") then (B_dData_dMaybe.C_Maybe_Just ("+")) else (if (mc1 = "-") then (B_dData_dMaybe.C_Maybe_Just ("-")) else (if (mc1 = "*") then (B_dData_dMaybe.C_Maybe_Just ("*")) else (if (mc1 = "/") then (B_dData_dMaybe.C_Maybe_Just ("/")) else (if (Base_dSource.v_containsDot mc1) then ((Elab_dDict.v_numMethodOpName mc0) mc1) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 1877 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithNatName = (fun (mc0 : string) -> (if (mc0 = "+") then "natAdd" else (if (mc0 = "-") then "natSub" else (if (mc0 = "*") then "natMul" else "natDiv"))))

# 1883 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_intApp2 = (fun (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (name)), a, Core_dTerm.C_Rig_Rig1)), b, Core_dTerm.C_Rig_Rig1)))

# 1886 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natApp2 = (fun (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((v_arithNatName name))), a, Core_dTerm.C_Rig_Rig1)), b, Core_dTerm.C_Rig_Rig1)))

# 1895 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_arithFloatName = (fun (mc0 : string) -> (if (mc0 = "+") then "bi_add_float" else (if (mc0 = "-") then "bi_sub_float" else (if (mc0 = "*") then "bi_mul_float" else "bi_div_float"))))

# 1891 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_floatApp2 = (fun (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((v_arithFloatName name))), a, Core_dTerm.C_Rig_Rig1)), b, Core_dTerm.C_Rig_Rig1)))

# 1901 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isEIntExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__399, dtb__400) -> (B_dData_dMaybe.C_Maybe_Just (dtb__399))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2010 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isSimpleComp = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__401, dtb__402) -> true
  | _ -> false
))

# 2067 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_literalClassLower = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (className : string) (methodName : string) (lit : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let dictDom = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName className), (B_dData_dList.C_List__x58__x58_ (((Elab_dTypes.v_forceVal ec) expected), B_dData_dList.C_List_Nil)))))) in (let nd_uscrut9 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec) dictDom) sp) in (match nd_uscrut9 with
  | Base_dDiag.C_Check_OkC (dtb__403) -> (match dtb__403 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__404; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__405 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (methodName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ (lit, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef sp))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__405 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__406) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 2077 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_exprFormName = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EFloat (dtb__407, dtb__408) -> "EFloat"
  | Frontend_dAst.C_Expr_EInterp (dtb__409, dtb__410) -> "EInterp"
  | Frontend_dAst.C_Expr_EDo (dtb__411, dtb__412) -> "EDo"
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__413, dtb__414, dtb__415) -> "ERecUpdate"
  | Frontend_dAst.C_Expr_ERecord (dtb__416, dtb__417, dtb__418) -> "ERecord"
  | Frontend_dAst.C_Expr_EField (dtb__419, dtb__420, dtb__421) -> "EField"
  | Frontend_dAst.C_Expr_ELet (dtb__422, dtb__423, dtb__424, dtb__425) -> "ELet"
  | Frontend_dAst.C_Expr_ECase (dtb__426, dtb__427, dtb__428) -> "ECase"
  | Frontend_dAst.C_Expr_EIf (dtb__429, dtb__430, dtb__431, dtb__432) -> "EIf"
  | Frontend_dAst.C_Expr_EPi (dtb__433, dtb__434, dtb__435, dtb__436, dtb__437, dtb__438) -> "EPi"
  | Frontend_dAst.C_Expr_EApp (dtb__439, dtb__440, dtb__441) -> "EApp"
  | Frontend_dAst.C_Expr_ELam (dtb__442, dtb__443, dtb__444) -> "ELam"
  | Frontend_dAst.C_Expr_EStr (dtb__445, dtb__446) -> "EStr"
  | Frontend_dAst.C_Expr_EInt (dtb__447, dtb__448) -> "EInt"
  | Frontend_dAst.C_Expr_EVar (dtb__449, dtb__450) -> "EVar"
  | _ -> failwith "DT: impossible branch"
))

# 2113 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueCandidateMatches = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (target : string) -> (let nd_uscrut5 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__451) -> (match dtb__451 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__452) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) (dtb__452).Elab_dTypes.f_DtCtor_dtCtorType)) expected) with
  | Base_dDiag.C_Check_OkC (dtb__453) -> true
  | Base_dDiag.C_Check_ErrC (dtb__454) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__455) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__455)) expected) with
  | Base_dDiag.C_Check_OkC (dtb__456) -> true
  | Base_dDiag.C_Check_ErrC (dtb__457) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 2149 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripPiWithMetasFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec } else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__458, dtb__459, dtb__460, dtb__461, dtb__462) -> (let m = (Elab_dTypes.v_ecNext ec) in (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__463; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__464 } -> ((((v_stripPiWithMetasFuel (fuel - 1)) ctx) dtb__464) ((Core_dEval.v_applyClosure dtb__462) (Core_dTerm.C_Value_VMeta (m, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec }
)))

# 2146 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stripPiWithMetas = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_stripPiWithMetasFuel 64) ctx) ec) v))

# 2138 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueAppResultMatches = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (v : Core_dTerm.t_Value) -> (match (((v_stripPiWithMetas ctx) ec) v) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__465; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__466 } -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl dtb__466)) (Elab_dTypes.v_ecSolsP dtb__466)) (Elab_dTypes.v_ctxDepth ctx)) dtb__465) expected) with
  | Base_dDiag.C_Check_OkC (dtb__467) -> true
  | Base_dDiag.C_Check_ErrC (dtb__468) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2130 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueAppCandidateMatches = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (target : string) -> (let nd_uscrut5 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__469) -> (match dtb__469 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__470) -> ((((v_overValueAppResultMatches ctx) ec) expected) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) (dtb__470).Elab_dTypes.f_DtCtor_dtCtorType))
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__471) -> ((((v_overValueAppResultMatches ctx) ec) expected) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__471))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 2163 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverValueAppTarget = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (short : string) (targets : string B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let nd_uscrut7 = ((B_dData_dList.v_filter ((((v_overValueAppCandidateMatches globals) ctx) ec) expected)) targets) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__472, dtb__473) -> (match dtb__473 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__472))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)))

# 2169 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverValueTarget = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (short : string) (targets : string B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let nd_uscrut7 = ((B_dData_dList.v_filter ((((v_overValueCandidateMatches globals) ctx) ec) expected)) targets) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__474, dtb__475) -> (match dtb__475 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__474))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)))

# 2475 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_patHasOverCtor = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__476, dtb__477, dtb__478) -> (v_anyFieldHasOverCtor dtb__477)
  | Frontend_dAst.C_Pat_PAs (dtb__479, dtb__480, dtb__481) -> (v_patHasOverCtor dtb__480)
  | Frontend_dAst.C_Pat_PCon (dtb__482, dtb__483, dtb__484) -> (if (Frontend_dReserved.v_isInternalSyntaxName dtb__482) then true else (v_anyPatHasOverCtor dtb__483))
  | _ -> false
))
# 2483 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_anyPatHasOverCtor = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__485, dtb__486) -> (if (v_patHasOverCtor dtb__485) then true else (v_anyPatHasOverCtor dtb__486))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 2488 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_anyFieldHasOverCtor = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__487, dtb__488) -> (match dtb__487 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__489; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__490 } -> (if (v_patHasOverCtor dtb__490) then true else (v_anyFieldHasOverCtor dtb__488))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2493 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_clausesHaveOverCtor = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__491, dtb__492) -> (match dtb__491 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__493; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__494 } -> (if (v_anyPatHasOverCtor dtb__493) then true else (v_clausesHaveOverCtor dtb__492))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2552 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstDomExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__495, dtb__496, dtb__497) -> (match dtb__495 with
  | Frontend_dAst.C_Expr_EVar (dtb__498, dtb__499) -> (if (dtb__498 = "->") then (match dtb__496 with
  | B_dData_dList.C_List__x58__x58_ (dtb__500, dtb__501) -> (B_dData_dMaybe.C_Maybe_Just (dtb__500))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EPi (dtb__502, dtb__503, dtb__504, dtb__505, dtb__506, dtb__507) -> (if dtb__503 then (v_firstDomExpr dtb__506) else (B_dData_dMaybe.C_Maybe_Just (dtb__505)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2557 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNatDomExpr = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__508) -> (match dtb__508 with
  | Frontend_dAst.C_Expr_EVar (dtb__509, dtb__510) -> (if (if (dtb__509 = "Nat") then true else (dtb__509 = "Nat.Nat")) then true else (dtb__509 = "Base.Data.Nat.Nat"))
  | _ -> false
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2548 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_sigStartsNat = (fun (mc0 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__511) -> (v_isNatDomExpr (v_firstDomExpr (dtb__511).Frontend_dAst.f_BindingSig_sigType))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2582 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_pairsToBindings = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__512, dtb__513) -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (B_dData_dTuple_dOps.v_firstOf dtb__512); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal ((B_dData_dTuple_dOps.v_secondOf dtb__512))); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty) }, (v_pairsToBindings dtb__513)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2588 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_altsToPairs = (fun (mc0 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__514, dtb__515) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__514).Frontend_dAst.f_Alt_altPat; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__514).Frontend_dAst.f_Alt_altBody }, (v_altsToPairs dtb__515)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 826 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprWith = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) (headMode : bool) (nameArg : Frontend_dAst.t_Expr) -> (let nd_uscrut6 = (v_handleOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__516) -> (match dtb__516 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__517; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__518; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__519 } -> (let nd_uscrut15 = dtb__519 in (match nd_uscrut15 with
  | Frontend_dAst.C_Expr_ELam (dtb__520, dtb__521, dtb__522) -> (match dtb__520 with
  | B_dData_dList.C_List__x58__x58_ (dtb__523, dtb__524) -> (match dtb__524 with
  | B_dData_dList.C_List__x58__x58_ (dtb__525, dtb__526) -> (match dtb__521 with
  | Frontend_dAst.C_Expr_ECase (dtb__527, dtb__528, dtb__529) -> ((Base_dCommon.v_bind ((v_handleClauseFamilies ec) (v_altsToPairs dtb__528))) (fun (fam : string) -> (let nd_uscrut29 = (v_perfFamilyOfCanonical fam) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__530) -> (match dtb__530 with
  | C_PerfFamily_PerfFamily (dtb__531, dtb__532, dtb__533) -> ((Base_dCommon.v_bind ((((v_opFamilyArityOf globals) ec) dtb__531) (Frontend_dAst.v_nodeRefSpan sp))) (fun (k : int) -> (Base_dDiag.C_Check_OkC (((((((((v_handleCall headMode) nameArg) dtb__531) k) dtb__517) dtb__518) dtb__519) sp)))))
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

# 2592 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_localClausesToPairs = (fun (mc0 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__534, dtb__535) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__534).Frontend_dAst.f_LocalClause_lcPats; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__534).Frontend_dAst.f_LocalClause_lcBody }, (v_localClausesToPairs dtb__535)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2497 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandLocalFunsF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.C_Check_OkC (e)) else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__536, dtb__537) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__536, dtb__537))))
  | Frontend_dAst.C_Expr_EInt (dtb__538, dtb__539) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__538, dtb__539))))
  | Frontend_dAst.C_Expr_EStr (dtb__540, dtb__541) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__540, dtb__541))))
  | Frontend_dAst.C_Expr_EFloat (dtb__542, dtb__543) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__542, dtb__543))))
  | Frontend_dAst.C_Expr_ELam (dtb__544, dtb__545, dtb__546) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__545)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__544, b2, dtb__546))))))
  | Frontend_dAst.C_Expr_EApp (dtb__547, dtb__548, dtb__549) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__547)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandLocalFunsF (fuel - 1)) ec)) dtb__548)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__549))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__550, dtb__551, dtb__552, dtb__553, dtb__554, dtb__555) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__553)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__554)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__550, dtb__551, dtb__552, dom2, cod2, dtb__555))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__556, dtb__557, dtb__558, dtb__559) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandBindingF (fuel - 1)) ec)) dtb__556)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__557)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (binds2, body2, dtb__558, dtb__559))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__560, dtb__561, dtb__562) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__560)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandAltF (fuel - 1)) ec)) dtb__561)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__562))))))))
  | Frontend_dAst.C_Expr_EIf (dtb__563, dtb__564, dtb__565, dtb__566) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__563)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__564)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__565)) (fun (el2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, el2, dtb__566))))))))))
  | Frontend_dAst.C_Expr_EField (dtb__567, dtb__568, dtb__569) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__567)) (fun (base2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EField (base2, dtb__568, dtb__569))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__570, dtb__571, dtb__572) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (fun (fv : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (B_dData_dTuple_dOps.v_secondOf (Obj.magic fv)))) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic fv)); B_dData_dTuple.f_Tuple2_t2_u1 = v2 })))))) dtb__571)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (dtb__570, fields2, dtb__572))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__573, dtb__574, dtb__575) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__573)) (fun (base2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (fun (fv : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (B_dData_dTuple_dOps.v_secondOf (Obj.magic fv)))) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic fv)); B_dData_dTuple.f_Tuple2_t2_u1 = v2 })))))) dtb__574)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (base2, fields2, dtb__575))))))))
  | Frontend_dAst.C_Expr_EDo (dtb__576, dtb__577) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandDoStmtF (fuel - 1)) ec)) dtb__576)) (fun (stmts2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (stmts2, dtb__577))))))
  | Frontend_dAst.C_Expr_EInterp (dtb__578, dtb__579) -> (Base_dDiag.C_Check_OkC (e))
  | _ -> failwith "DT: impossible branch"
)))
# 2519 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandBindingF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind (((v_expandBindingValueF (fuel - 1)) ec) b)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ b with Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (e2)) })))))
# 2530 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandBindingValueF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__580) -> (((v_expandLocalFunsF (fuel - 1)) ec) dtb__580)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__581) -> (let pairs = (v_localClausesToPairs dtb__581) in (if (v_clausesHaveOverCtor pairs) then ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan (b).Frontend_dAst.f_Binding_bindRef)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor ("constructor pattern", "local function needs an explicit signature"))) "constructor pattern") "local function needs an explicit signature") else (if (if (Elab_dMatch.v_allPIntFirstCol pairs) then (v_sigStartsNat (b).Frontend_dAst.f_Binding_bindSig) else false) then (let missing = (if (Elab_dMatch.v_firstPIntHasZero pairs) then (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natSuccCtor) else (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natZeroCtor)) in (((Base_dDiagnostics_dTc.v_tcErr1 (Elab_dMatch.v_firstPatSpan pairs)) (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive (missing))) missing)) else ((Elab_dMatch.v_multiToExpr (Elab_dMeta.v_ctorFamilyTable ec)) pairs))))
  | _ -> failwith "DT: impossible branch"
))
# 2564 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandAltF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (alt : Frontend_dAst.t_Alt) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (alt).Frontend_dAst.f_Alt_altBody)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ alt with Frontend_dAst.f_Alt_altBody = b2 })))))
# 2570 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandDoStmtF = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_DoStmt) -> (match mc2 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__582, dtb__583) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandBindingF (mc0 - 1)) mc1)) dtb__582)) (fun (b2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (b2, dtb__583))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__584, dtb__585) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (mc0 - 1)) mc1) dtb__584)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (v2, dtb__585))))))
  | Frontend_dAst.C_DoStmt_DBind (dtb__586, dtb__587, dtb__588) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (mc0 - 1)) mc1) dtb__587)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (dtb__586, v2, dtb__588))))))
  | _ -> failwith "DT: impossible branch"
))

# 2604 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindingToExpr = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind (((v_expandBindingValueF (fuel - 1)) ec) b)) (fun (value : Frontend_dAst.t_Expr) -> (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__589) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsAscribe), (dtb__589).Frontend_dAst.f_BindingSig_sigRef)), (B_dData_dList.C_List__x58__x58_ (value, (B_dData_dList.C_List__x58__x58_ ((dtb__589).Frontend_dAst.f_BindingSig_sigType, B_dData_dList.C_List_Nil)))), (dtb__589).Frontend_dAst.f_BindingSig_sigRef))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (value))
  | _ -> failwith "DT: impossible branch"
))))

# 2597 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_letBindsToPairs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__590, dtb__591) -> ((Base_dCommon.v_bind (((v_bindingToExpr mc0) mc1) dtb__590)) (fun (e : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (mc0 - 1)) mc1) dtb__591)) (fun (r : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__590).Frontend_dAst.f_Binding_bindPat; B_dData_dTuple.f_Tuple2_t2_u1 = e }, r))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 2747 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripPisWithMetas = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__592, dtb__593, dtb__594, dtb__595, dtb__596) -> (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__597; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__598 } -> ((((v_stripPisWithMetas (fuel - 1)) ctx) dtb__598) ((Core_dEval.v_applyClosure dtb__596) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__597)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
)))

# 2762 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isMetaHeadedValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VMeta (dtb__599, dtb__600) -> true
  | _ -> false
))

# 2769 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isRigidHeadValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VFloat (dtb__601) -> false
  | Core_dTerm.C_Value_VIf (dtb__602, dtb__603, dtb__604) -> false
  | Core_dTerm.C_Value_VBool (dtb__605) -> false
  | Core_dTerm.C_Value_VStr (dtb__606) -> false
  | Core_dTerm.C_Value_VNat (dtb__607) -> false
  | Core_dTerm.C_Value_VInt (dtb__608) -> false
  | Core_dTerm.C_Value_VProj (dtb__609, dtb__610, dtb__611, dtb__612, dtb__613) -> false
  | Core_dTerm.C_Value_VCase (dtb__614, dtb__615) -> false
  | Core_dTerm.C_Value_VApp (dtb__616, dtb__617) -> false
  | Core_dTerm.C_Value_VMeta (dtb__618, dtb__619) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__620) -> (match dtb__620 with
  | Core_dTerm.C_Neutral_NVar (dtb__621, dtb__622, dtb__623) -> true
  | Core_dTerm.C_Neutral_NGlobal (dtb__624, dtb__625) -> true
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VLam (dtb__626, dtb__627, dtb__628) -> false
  | Core_dTerm.C_Value_VPi (dtb__629, dtb__630, dtb__631, dtb__632, dtb__633) -> false
  | Core_dTerm.C_Value_VType (dtb__634) -> false
  | Core_dTerm.C_Value_VCon (dtb__635, dtb__636) -> true
  | _ -> failwith "DT: impossible branch"
)))

# 2793 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_remainingExplicitPis = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then 0 else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__637, dtb__638, dtb__639, dtb__640, dtb__641) -> (let v2 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__637, (Elab_dTypes.v_ctxDepth ctx), B_dData_dList.C_List_Nil)))) in (let rest = ((((v_remainingExplicitPis (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__641) v2)) in (if dtb__638 then rest else (rest + 1))))
  | _ -> 0
)))

# 2811 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_tryUseHint = (fun (ctx : Elab_dTypes.t_Ctx) (expected : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) (piTy : Core_dTerm.t_Value) -> (let nd_uscrut4 = ((((v_stripPisWithMetas 64) ctx) ec) piTy) in (match nd_uscrut4 with
  | Base_dDiag.C_Check_OkC (dtb__642) -> (match dtb__642 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__643; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__644 } -> (let forcedRes = ((Elab_dTypes.v_forceVal dtb__644) dtb__643) in (if ((v_isMetaHeadedValue dtb__644) forcedRes) then (if ((v_isRigidHeadValue dtb__644) expected) then (match ((((Elab_dMeta.v_convEc dtb__644) (Elab_dTypes.v_ctxDepth ctx)) expected) forcedRes) with
  | Base_dDiag.C_Check_ErrC (dtb__645) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiag.C_Check_OkC (dtb__646) -> (B_dData_dMaybe.C_Maybe_Just (dtb__646))
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__647) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 2858 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_effRowAndResult = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__648) -> (match dtb__648 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__649, dtb__650) -> (match dtb__650 with
  | B_dData_dList.C_List__x58__x58_ (dtb__651, dtb__652) -> (match dtb__652 with
  | B_dData_dList.C_List__x58__x58_ (dtb__653, dtb__654) -> (if (dtb__649 = Base_dIntrinsics.v_effTypeName) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__651; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__653 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2864 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_effRowOfValue = (fun (v : Core_dTerm.t_Value) -> (match (v_effRowAndResult v) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__655) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__655)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2871 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNilRowValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VCon (dtb__656, dtb__657) -> (dtb__656 = Base_dIntrinsics.v_effRowNilCtor)
  | _ -> false
))

# 2878 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryLabelTail = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VCon (dtb__658, dtb__659) -> (if (dtb__658 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut3 = dtb__659 in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__660, dtb__661) -> (match dtb__661 with
  | B_dData_dList.C_List__x58__x58_ (dtb__662, dtb__663) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__660; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__662 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2889 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_shortGlobalName = (fun (g : string) -> (Base_dSource.v_lastSeg g))

# 2899 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_labelHeadArgs = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__664, dtb__665) -> ((v_labelHeadArgs (String.concat "" [mc0; " "; ((Core_dEval.v_showValueAt 6) dtb__664)])) dtb__665)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 2893 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLabelText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__666) -> (match dtb__666 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__667, dtb__668) -> ((v_labelHeadArgs (v_shortGlobalName dtb__667)) dtb__668)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)))

# 2904 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowNameText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VStr (dtb__669) -> dtb__669
  | _ -> ((Core_dEval.v_showValueAt 6) v)
))

# 2911 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryText = (fun (ec : Elab_dTypes.t_Ec) (n : Core_dTerm.t_Value) (h : Core_dTerm.t_Value) -> (if (((v_rowNameText ec) n) = "default") then ((v_rowLabelText ec) h) else (String.concat "" [((v_rowLabelText ec) h); "@"; ((v_rowNameText ec) n)])))

# 2919 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_namedLabelParts = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__670) -> (match dtb__670 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__671, dtb__672) -> (if (dtb__671 = Base_dIntrinsics.v_effNamedName) then (let nd_uscrut6 = dtb__672 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__673, dtb__674) -> (match dtb__674 with
  | B_dData_dList.C_List__x58__x58_ (dtb__675, dtb__676) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__673; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__675 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 2931 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryTextOf = (fun (ec : Elab_dTypes.t_Ec) (label : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((v_namedLabelParts ec) label) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_rowLabelText ec) label)
  | B_dData_dMaybe.C_Maybe_Just (dtb__677) -> (match dtb__677 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__678; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__679 } -> (((v_rowEntryText ec) dtb__678) dtb__679)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 2938 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowEffectLabels = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (row : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) row) with
  | Core_dTerm.C_Value_VCon (dtb__680, dtb__681) -> (if (dtb__680 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) else (if (dtb__680 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut5 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__680, dtb__681))) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__682) -> (match dtb__682 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__683; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__684 } -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) dtb__683) then B_dData_dMaybe.C_Maybe_Nothing else (match (((v_rowEffectLabels (fuel - 1)) ec) dtb__684) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__685) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (((v_rowEntryTextOf ec) dtb__683), dtb__685))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 2964 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowNonDefaultHostEntries = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (row : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match ((Elab_dTypes.v_forceVal ec) row) with
  | Core_dTerm.C_Value_VCon (dtb__686, dtb__687) -> (if (dtb__686 = Base_dIntrinsics.v_effRowNilCtor) then B_dData_dList.C_List_Nil else (if (dtb__686 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut5 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__686, dtb__687))) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__688) -> (match dtb__688 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__689; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__690 } -> (let rest = (((v_rowNonDefaultHostEntries (fuel - 1)) ec) dtb__690) in (let nd_uscrut13 = ((v_namedLabelParts ec) dtb__689) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> rest
  | B_dData_dMaybe.C_Maybe_Just (dtb__691) -> (match dtb__691 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__692; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__693 } -> (let nd_uscrut20 = ((Elab_dTypes.v_forceVal ec) dtb__693) in (match nd_uscrut20 with
  | Core_dTerm.C_Value_VNeutral (dtb__694) -> (match dtb__694 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__695, dtb__696) -> (if (Base_dIntrinsics.v_isBuiltinEffectTag dtb__695) then (if (((v_rowNameText ec) dtb__692) = "default") then rest else (B_dData_dList.C_List__x58__x58_ ((((v_rowEntryText ec) dtb__692) dtb__693), rest))) else rest)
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

# 2990 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_joinEffectLabels = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__697, dtb__698) -> (match dtb__698 with
  | B_dData_dList.C_List_Nil -> dtb__697
  | _ -> (String.concat "" [dtb__697; ", "; (v_joinEffectLabels dtb__698)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 2998 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_unhandledEffectLabel = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) -> (match (v_effRowOfValue ((Elab_dTypes.v_forceVal ec) expected)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__699) -> (if ((v_isNilRowValue ec) dtb__699) then (match (v_effRowOfValue ((Elab_dTypes.v_forceVal ec) actual)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__700) -> (match (((v_rowEffectLabels 64) ec) dtb__700) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__701) -> (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) dtb__701) B_dData_dList.C_List_Nil) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb__701)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 3020 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_sameLabelValue = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (let defs = (Elab_dTypes.v_ecDefTbl ec) in (let sols = (Elab_dTypes.v_ecSolsP ec) in (let fa = ((((Core_dEval.v_forceLabelArgs defs) sols) Core_dTerm.v_defaultFuel) a) in (let fb = ((((Core_dEval.v_forceLabelArgs defs) sols) Core_dTerm.v_defaultFuel) b) in (let nd_uscrut7 = (((Core_dEval.v_valueEqFuel Core_dTerm.v_defaultFuel) fa) fb) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__702) -> (if dtb__702 then true else false)
  | _ -> false
)))))))

# 3031 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowContainsValue = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (expected : Core_dTerm.t_Value) (label : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VCon (dtb__703, dtb__704) -> (if (dtb__703 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut6 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__703, dtb__704))) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__705) -> (match dtb__705 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__706; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__707 } -> (if (((v_sameLabelValue ec) label) dtb__706) then true else ((((v_rowContainsValue ec) (fuel - 1)) ((Elab_dTypes.v_forceVal ec) dtb__707)) label))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false)
  | _ -> false
)))

# 3046 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowSubValue = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (actual : Core_dTerm.t_Value) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) actual) with
  | Core_dTerm.C_Value_VCon (dtb__708, dtb__709) -> (if (dtb__708 = Base_dIntrinsics.v_effRowNilCtor) then true else (if (dtb__708 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut6 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__708, dtb__709))) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__710) -> (match dtb__710 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__711; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__712 } -> (if ((((v_rowContainsValue ec) (fuel - 1)) expected) dtb__711) then ((((v_rowSubValue ec) (fuel - 1)) ((Elab_dTypes.v_forceVal ec) dtb__712)) expected) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false))
  | _ -> false
)))

# 3110 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_weakenLabelTerm = (fun (d : int) (label : Core_dTerm.t_Value) (tailF : Core_dTerm.t_Value) (result : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_effWeakenName)), ((Core_dEval.v_quote d) label), Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) tailF), Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) result), Core_dTerm.C_Rig_Rig0)), term, Core_dTerm.C_Rig_RigOmega)))

# 3066 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_tryEffLift = (fun (ctx : Elab_dTypes.t_Ctx) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (match (((Elab_dMeta.v_globalsLookup Base_dIntrinsics.v_effWeakenName) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__713) -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (match (v_effRowAndResult ((Elab_dTypes.v_forceVal ec) expected)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__714) -> (let nd_uscrut11 = (v_rowEntryLabelTail ((Elab_dTypes.v_forceVal ec) (B_dData_dTuple_dOps.v_firstOf dtb__714))) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__715) -> (match dtb__715 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__716; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__717 } -> (let tailF = ((Elab_dTypes.v_forceVal ec) dtb__717) in (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) tailF) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_effRowAndResult ((Elab_dTypes.v_forceVal ec) actual)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__718) -> (match ((((Elab_dMeta.v_convEc ec) d) (B_dData_dTuple_dOps.v_secondOf dtb__714)) (B_dData_dTuple_dOps.v_secondOf dtb__718)) with
  | Base_dDiag.C_Check_ErrC (dtb__719) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiag.C_Check_OkC (dtb__720) -> (let actualRow = (B_dData_dTuple_dOps.v_firstOf dtb__718) in (if ((((v_rowSubValue dtb__720) 64) actualRow) (B_dData_dTuple_dOps.v_firstOf dtb__714)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = term; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__720 })) else (if ((v_isNilRowValue dtb__720) actualRow) then (match (((Elab_dMeta.v_globalsLookup Base_dIntrinsics.v_effRaiseName) globals) dtb__720) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__721) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_effRaiseName)), ((Core_dEval.v_quote d) (B_dData_dTuple_dOps.v_firstOf dtb__714)), Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) (B_dData_dTuple_dOps.v_secondOf dtb__714)), Core_dTerm.C_Rig_Rig0)), term, Core_dTerm.C_Rig_RigOmega)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__720 }))
  | _ -> failwith "DT: impossible branch"
) else (match ((((Elab_dMeta.v_convEc dtb__720) d) actualRow) tailF) with
  | Base_dDiag.C_Check_ErrC (dtb__722) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiag.C_Check_OkC (dtb__723) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((((v_weakenLabelTerm d) dtb__716) tailF) (B_dData_dTuple_dOps.v_secondOf dtb__714)) term); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__723 }))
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

# 3227 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_typeHeadTerm = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__724) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__724) then (Core_dTerm.C_Term_TRecord (name, B_dData_dList.C_List_Nil)) else (Core_dTerm.C_Term_TGlobal (name)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (name))
  | _ -> failwith "DT: impossible branch"
))

# 3234 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_typeAppTerm = (fun (ec : Elab_dTypes.t_Ec) (name : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__725) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__725) then (Core_dTerm.C_Term_TRecord (name, args)) else ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (name))) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (name))) args)
  | _ -> failwith "DT: impossible branch"
))

# 3557 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strFromIntTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("strFromInt")), t, Core_dTerm.C_Rig_Rig1)))

# 3561 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strFromFloatTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("strFromFloat")), t, Core_dTerm.C_Rig_Rig1)))

# 3564 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_strTypeName, B_dData_dList.C_List_Nil))))

# 3567 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isStringTyValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__726) -> (match dtb__726 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__727, dtb__728) -> (match dtb__728 with
  | B_dData_dList.C_List_Nil -> (dtb__727 = Base_dIntrinsics.v_strTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 3649 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorSpineOfType = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TGlobal (dtb__729) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__729; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | Core_dTerm.C_Term_TRecord (dtb__730, dtb__731) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__730; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__731) }
  | Core_dTerm.C_Term_TApp (dtb__732, dtb__733, dtb__734) -> (match (v_ctorSpineOfType dtb__732) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__735; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__736 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__735; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__736) (B_dData_dList.C_List__x58__x58_ (dtb__733, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 3645 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorResultArgs = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__737, dtb__738, dtb__739, dtb__740, dtb__741) -> (v_ctorResultArgs dtb__741)
  | _ -> (B_dData_dTuple_dOps.v_secondOf (v_ctorSpineOfType mc0))
))

# 3657 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_dropPis = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__742, dtb__743, dtb__744, dtb__745, dtb__746) -> (v_dropPis dtb__746)
  | _ -> mc0
))

# 3661 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_identityArgs = (fun (mc0 : int) (mc1 : int) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__747, dtb__748) -> (match dtb__747 with
  | Core_dTerm.C_Term_TVar (dtb__749, dtb__750, dtb__751) -> (if (dtb__750 = ((mc1 - 1) - mc0)) then (((v_identityArgs (mc0 + 1)) mc1) dtb__748) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 3671 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorIdentitySpine = (fun (fam : string) (ctor : Elab_dTypes.t_DtCtor) -> (let k = (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope ctor)) in (let args = (v_ctorResultArgs (Elab_dTypes.v_dtCtorType ctor)) in (match (v_ctorSpineOfType (v_dropPis (Elab_dTypes.v_dtCtorType ctor))) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__752; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__753 } -> (if (dtb__752 = fam) then (if ((B_dData_dList.v_length args) > 0) then (if ((B_dData_dList.v_length args) <= k) then (((v_identityArgs 0) k) args) else false) else false) else false)
  | _ -> failwith "DT: impossible branch"
))))

# 3687 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_takeRigsGo = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__754, dtb__755) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__754), ((v_takeRigsGo (mc0 - 1)) dtb__755))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3684 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_takeRigs = (fun (n : int) (bs : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_takeRigsGo n) bs))

# 3705 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorFamilyArgsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) (mc3 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc4 : int) (mc5 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__756, dtb__757) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__758, dtb__759) -> (match ((Elab_dTypes.v_forceVal mc0) mc1) with
  | Core_dTerm.C_Value_VPi (dtb__760, dtb__761, dtb__762, dtb__763, dtb__764) -> (if dtb__761 then ((((((v_ctorFamilyArgsGo mc0) ((Core_dEval.v_applyClosure dtb__764) dtb__756)) dtb__757) dtb__759) mc4) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote mc4) dtb__756); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__758 }, mc5))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse mc5); B_dData_dTuple.f_Tuple3_t3_u1 = mc1; B_dData_dTuple.f_Tuple3_t3_u2 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 3691 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorFamilyArgs = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ctor : Elab_dTypes.t_DtCtor) (expected : Core_dTerm.t_Value) -> (let fam = (Elab_dTypes.v_dtCtorFamily ctor) in (if ((v_ctorIdentitySpine fam) ctor) then (let nd_uscrut5 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut5 with
  | Core_dTerm.C_Value_VNeutral (dtb__765) -> (match dtb__765 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__766, dtb__767) -> (let arity = (B_dData_dList.v_length (v_ctorResultArgs (Elab_dTypes.v_dtCtorType ctor))) in (if (dtb__766 = fam) then (if ((B_dData_dList.v_length dtb__767) = arity) then ((((((v_ctorFamilyArgsGo ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType ctor))) dtb__767) ((v_takeRigs arity) (Elab_dTypes.v_dtCtorTelescope ctor))) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 3723 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverPatFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat) -> (let dtnat__768 = mc0 in (if (dtnat__768 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__769 = (dtnat__768 - 1) in (match mc4 with
  | Frontend_dAst.C_Pat_PCon (dtb__770, dtb__771, dtb__772) -> (let nd_uscrut9 = (Frontend_dReserved.v_classify dtb__770) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__773) -> (match dtb__773 with
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__774, dtb__775) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor mc1) (Frontend_dAst.v_nodeRefSpan dtb__772)) (B_dData_dMaybe.C_Maybe_Just (mc3))) dtb__774) dtb__775)) (fun (target : string) -> (((((((v_resolveCtorPatFuel dtb__769) mc1) mc2) mc3) target) dtb__771) (Frontend_dAst.v_nodeRefSpan dtb__772))))
  | Frontend_dReserved.C_Reserved_RsListCons -> (match ((v_litFamilyCons mc1) ((v_listLitFamily mc1) mc3)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__776) -> (((((((v_resolveCtorPatFuel dtb__769) mc1) mc2) mc3) (Elab_dTypes.v_dtCtorName dtb__776)) dtb__771) (Frontend_dAst.v_nodeRefSpan dtb__772))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("__list_literal__", dtb__771, dtb__772)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dReserved.C_Reserved_RsListNil -> (match (((v_litFamilyCtor mc1) ((v_listLitFamily mc1) mc3)) "Nil") with
  | B_dData_dMaybe.C_Maybe_Just (dtb__777) -> (((((((v_resolveCtorPatFuel dtb__769) mc1) mc2) mc3) (Elab_dTypes.v_dtCtorName dtb__777)) dtb__771) (Frontend_dAst.v_nodeRefSpan dtb__772))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ("__list_literal__", dtb__771, dtb__772)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((((((v_resolveCtorPatFuel dtb__769) mc1) mc2) mc3) dtb__770) dtb__771) (Frontend_dAst.v_nodeRefSpan dtb__772))
)
  | _ -> (((((((v_resolveCtorPatFuel dtb__769) mc1) mc2) mc3) dtb__770) dtb__771) (Frontend_dAst.v_nodeRefSpan dtb__772))
))
  | Frontend_dAst.C_Pat_PInt (dtb__778, dtb__779) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PAs (dtb__780, dtb__781, dtb__782) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PRecord (dtb__783, dtb__784, dtb__785) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PVar (dtb__786, dtb__787) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PWild (dtb__788) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | Frontend_dAst.C_Pat_PStr (dtb__789, dtb__790) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
)))))
# 3750 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolveCtorPatFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : string) (mc5 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc6 : Base_dSource.t_Span) -> (let dtnat__791 = mc0 in (if (dtnat__791 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__792 = (dtnat__791 - 1) in (match ((Elab_dMeta.v_dtCtorLookupEc mc1) mc4) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, mc5, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__793) -> (let nd_uscrut10 = ((((v_ctorFamilyArgs mc1) mc2) dtb__793) mc3) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__794) -> (match dtb__794 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__795; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__796; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__797 } -> ((Base_dCommon.v_bind (((((v_resolvePatArgsFuel dtb__792) dtb__797) mc2) dtb__796) mc5)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__798; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__799 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, dtb__798, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__799 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (mc4, mc5, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
# 3766 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolvePatArgsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__800 = mc0 in (if (dtnat__800 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__801 = (dtnat__800 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dList.C_List__x58__x58_ (dtb__802, dtb__803) -> (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__804, dtb__805, dtb__806, dtb__807, dtb__808) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__804, (Elab_dTypes.v_ctxDepth mc2), B_dData_dList.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__804) dtb__807) mc2) in (let ty2 = ((Core_dEval.v_applyClosure dtb__808) v) in (if dtb__805 then (((((v_resolvePatArgsFuel dtb__801) mc1) ctx2) ty2) (B_dData_dList.C_List__x58__x58_ (dtb__802, dtb__803))) else ((Base_dCommon.v_bind (((((v_resolveOverPatFuel dtb__801) mc1) mc2) dtb__807) dtb__802)) (fun (p : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__809; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__810 } -> ((Base_dCommon.v_bind (((((v_resolvePatArgsFuel dtb__801) dtb__810) ctx2) ty2) dtb__803)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__811; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__812 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__809, dtb__811)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__812 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
)
  | _ -> failwith "DT: impossible branch"
)))))

# 3798 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverAltsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let dtnat__813 = mc0 in (if (dtnat__813 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__814 = (dtnat__813 - 1) in (let nd_uscrut6 = mc4 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__815, dtb__816) -> (match dtb__815 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__817; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__818 } -> ((Base_dCommon.v_bind (((((v_resolveOverPatFuel (bi_natFromInt 512)) mc1) mc2) mc3) dtb__817)) (fun (p : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__819; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__820 } -> ((Base_dCommon.v_bind (((((v_resolveOverAltsGo dtb__814) dtb__820) mc2) mc3) dtb__816)) (fun (q : ((Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__821; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__822 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__819; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__818 }, dtb__821)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__822 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 3794 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverAlts = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_resolveOverAltsGo (bi_natFromInt 512)) ec) ctx) ty) alts))

# 3840 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveClausePatsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__823 = mc0 in (if (dtnat__823 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__824 = (dtnat__823 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | B_dData_dList.C_List__x58__x58_ (dtb__825, dtb__826) -> (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__827, dtb__828, dtb__829, dtb__830, dtb__831) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__827, (Elab_dTypes.v_ctxDepth mc2), B_dData_dList.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__827) dtb__830) mc2) in (let ty2 = ((Core_dEval.v_applyClosure dtb__831) v) in (if dtb__828 then (((((v_resolveClausePatsFuel dtb__824) mc1) ctx2) ty2) (B_dData_dList.C_List__x58__x58_ (dtb__825, dtb__826))) else ((Base_dCommon.v_bind (((((v_resolveOverPatFuel dtb__824) mc1) mc2) dtb__830) dtb__825)) (fun (q : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__832; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__833 } -> ((Base_dCommon.v_bind (((((v_resolveClausePatsFuel dtb__824) dtb__833) ctx2) ty2) dtb__826)) (fun (r : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__834; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__835 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__832, dtb__834)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__835 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
)
  | _ -> failwith "DT: impossible branch"
)))))

# 3822 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverFunPatsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let dtnat__836 = mc0 in (if (dtnat__836 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__837 = (dtnat__836 - 1) in (let nd_uscrut6 = mc4 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__838, dtb__839) -> (match dtb__838 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__840; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__841 } -> ((Base_dCommon.v_bind (((((v_resolveClausePatsFuel (bi_natFromInt 512)) mc1) mc2) mc3) dtb__840)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__842; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__843 } -> ((Base_dCommon.v_bind (((((v_resolveOverFunPatsGo dtb__837) dtb__843) mc2) mc3) dtb__839)) (fun (r : ((Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__844; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__845 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__842; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__841 }, dtb__844)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__845 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 3817 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverFunPats = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (expected : Core_dTerm.t_Value) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_resolveOverFunPatsGo (bi_natFromInt 512)) ec) ctx) expected) clauses))

# 3921 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doMarkerHead = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__846, dtb__847, dtb__848) -> (match dtb__846 with
  | Frontend_dAst.C_Expr_EVar (dtb__849, dtb__850) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__849) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__851) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 3944 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_decodeDoChain = (fun (fuel : int) (canonical : string) (acc : t_DoChainStep B_dData_dList.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut4 = expr in (match nd_uscrut4 with
  | Frontend_dAst.C_Expr_EApp (dtb__852, dtb__853, dtb__854) -> (match dtb__852 with
  | Frontend_dAst.C_Expr_EVar (dtb__855, dtb__856) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__855) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = expr }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__857) -> (if (canonical <> dtb__857) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut12 = dtb__853 in (match nd_uscrut12 with
  | B_dData_dList.C_List__x58__x58_ (dtb__858, dtb__859) -> (match dtb__859 with
  | B_dData_dList.C_List__x58__x58_ (dtb__860, dtb__861) -> (match dtb__860 with
  | Frontend_dAst.C_Expr_ELam (dtb__862, dtb__863, dtb__864) -> (match dtb__862 with
  | B_dData_dList.C_List__x58__x58_ (dtb__865, dtb__866) -> (match dtb__865 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__867; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__868 } -> (match dtb__866 with
  | B_dData_dList.C_List_Nil -> (match dtb__861 with
  | B_dData_dList.C_List_Nil -> ((((v_decodeDoChain (fuel - 1)) dtb__857) (B_dData_dList.C_List__x58__x58_ ((C_DoChainStep_DoChainStep (dtb__867, dtb__858, (Frontend_dAst.v_nodeRefSpan dtb__856), dtb__868)), acc))) dtb__863)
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

# 3963 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_decodeDoBlock = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__869, dtb__870, dtb__871) -> (match dtb__869 with
  | Frontend_dAst.C_Expr_EVar (dtb__872, dtb__873) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__872) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__874) -> (let nd_uscrut8 = ((((v_decodeDoChain 4096) dtb__874) B_dData_dList.C_List_Nil) mc0) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__875) -> (match dtb__875 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__876; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__877 } -> (B_dData_dMaybe.C_Maybe_Just ({ f_DoChain_doChainCanonical = dtb__874; f_DoChain_doChainSteps = dtb__876; f_DoChain_doChainLast = dtb__877; f_DoChain_doChainSpan = (Frontend_dAst.v_nodeRefSpan dtb__873) }))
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

# 3975 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_doChainBuild = (fun (mc0 : string) (mc1 : t_DoChainStep B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) (mc3 : Base_dSource.t_Span) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__878, dtb__879) -> (match dtb__878 with
  | C_DoChainStep_DoChainStep (dtb__880, dtb__881, dtb__882, dtb__883) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef dtb__882))), (B_dData_dList.C_List__x58__x58_ (dtb__881, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__880; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__883 }, B_dData_dList.C_List_Nil)), ((((v_doChainBuild mc0) dtb__879) mc2) mc3), (Frontend_dAst.v_detachedNodeRef dtb__882))), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef dtb__882)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 3984 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainFallback = (fun (chain : t_DoChain) -> ((((v_doChainBuild (chain).f_DoChain_doChainCanonical) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast) (chain).f_DoChain_doChainSpan))

# 3991 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_splitDoSpine = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__884, dtb__885) -> (match ((v_splitDoSpine ((Core_dEval.v_applyValue mc0) dtb__884)) dtb__885) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__884 }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__886) -> (B_dData_dMaybe.C_Maybe_Just (dtb__886))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3999 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_splitDoExpected = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VNeutral (dtb__887) -> (match dtb__887 with
  | Core_dTerm.C_Neutral_NVar (dtb__888, dtb__889, dtb__890) -> ((v_splitDoSpine (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__888, dtb__889, B_dData_dList.C_List_Nil))))) dtb__890)
  | Core_dTerm.C_Neutral_NGlobal (dtb__891, dtb__892) -> ((v_splitDoSpine (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__891, B_dData_dList.C_List_Nil))))) dtb__892)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4017 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindShapeOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__893, dtb__894, dtb__895, dtb__896, dtb__897) -> (if dtb__894 then (match dtb__897 with
  | Core_dTerm.C_Term_TPi (dtb__898, dtb__899, dtb__900, dtb__901, dtb__902) -> (if dtb__899 then (match dtb__901 with
  | Core_dTerm.C_Term_TApp (dtb__903, dtb__904, dtb__905) -> (match dtb__903 with
  | Core_dTerm.C_Term_TGlobal (dtb__906) -> (match dtb__904 with
  | Core_dTerm.C_Term_TVar (dtb__907, dtb__908, dtb__909) -> (match dtb__902 with
  | Core_dTerm.C_Term_TPi (dtb__910, dtb__911, dtb__912, dtb__913, dtb__914) -> (if dtb__911 then (match dtb__914 with
  | Core_dTerm.C_Term_TPi (dtb__915, dtb__916, dtb__917, dtb__918, dtb__919) -> (if dtb__916 then (match dtb__919 with
  | Core_dTerm.C_Term_TPi (dtb__920, dtb__921, dtb__922, dtb__923, dtb__924) -> (if dtb__921 then B_dData_dMaybe.C_Maybe_Nothing else (match dtb__923 with
  | Core_dTerm.C_Term_TApp (dtb__925, dtb__926, dtb__927) -> (match dtb__925 with
  | Core_dTerm.C_Term_TVar (dtb__928, dtb__929, dtb__930) -> (match dtb__926 with
  | Core_dTerm.C_Term_TVar (dtb__931, dtb__932, dtb__933) -> (match dtb__924 with
  | Core_dTerm.C_Term_TPi (dtb__934, dtb__935, dtb__936, dtb__937, dtb__938) -> (if dtb__935 then B_dData_dMaybe.C_Maybe_Nothing else (match dtb__937 with
  | Core_dTerm.C_Term_TPi (dtb__939, dtb__940, dtb__941, dtb__942, dtb__943) -> (if dtb__940 then B_dData_dMaybe.C_Maybe_Nothing else (match dtb__942 with
  | Core_dTerm.C_Term_TVar (dtb__944, dtb__945, dtb__946) -> (match dtb__943 with
  | Core_dTerm.C_Term_TApp (dtb__947, dtb__948, dtb__949) -> (match dtb__947 with
  | Core_dTerm.C_Term_TVar (dtb__950, dtb__951, dtb__952) -> (match dtb__948 with
  | Core_dTerm.C_Term_TVar (dtb__953, dtb__954, dtb__955) -> (match dtb__938 with
  | Core_dTerm.C_Term_TApp (dtb__956, dtb__957, dtb__958) -> (match dtb__956 with
  | Core_dTerm.C_Term_TVar (dtb__959, dtb__960, dtb__961) -> (match dtb__957 with
  | Core_dTerm.C_Term_TVar (dtb__962, dtb__963, dtb__964) -> (if (if (if (if (dtb__908 = 0) then (dtb__929 = 3) else false) then (dtb__951 = 5) else false) then (dtb__960 = 5) else false) then (if (if (if (if (dtb__932 = 1) then (dtb__945 = 2) else false) then (dtb__954 = 2) else false) then (dtb__963 = 2) else false) then (B_dData_dMaybe.C_Maybe_Just ((C_DoBindShape_DoBindShape (dtb__922, dtb__936, dtb__941)))) else (if (if (if (if (dtb__932 = 0) then (dtb__945 = 1) else false) then (dtb__954 = 3) else false) then (dtb__963 = 3) else false) then (B_dData_dMaybe.C_Maybe_Just ((C_DoBindShape_DoBindShape (dtb__922, dtb__936, dtb__941)))) else B_dData_dMaybe.C_Maybe_Nothing)) else B_dData_dMaybe.C_Maybe_Nothing)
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
))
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
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4032 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBindHeadOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindName : string) -> (match ((Elab_dTypes.v_ctxLookup bindName) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__965) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup bindName) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__966) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TGlobal (bindName)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__966 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 4043 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBlockShapeOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindName : string) -> (let nd_uscrut4 = ((((v_doBindHeadOf globals) ctx) ec) bindName) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__967) -> (match dtb__967 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__968; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__969 } -> (match (v_bindShapeOf dtb__969) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__970) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__968; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__969; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__970 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 4055 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doDictDefer = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__971; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__972 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__971; B_dData_dTuple.f_Tuple2_t2_u1 = ((((((Elab_dTypes.v_ecAddConstraint dtb__972) Elab_dTypes.C_ConstraintKind_CkDict) m) ((Elab_dTypes.v_forceVal dtb__972) dom)) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) }))
  | _ -> failwith "DT: impossible branch"
)))

# 4064 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doDictStep = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (dom : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if ((Elab_dDict.v_dictArgUnsolvedMeta ec) dom) then ((((v_doDictDefer ctx) ec) dom) sp) else (let nd_uscrut6 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec) ((Elab_dTypes.v_forceVal ec) dom)) sp) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_ErrC (dtb__973) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) ((Elab_dTypes.v_forceVal ec) dom)) then ((((v_doDictDefer ctx) ec) dom) sp) else (if ((Elab_dDict.v_isRigidDictArg ec) ((Elab_dTypes.v_forceVal ec) dom)) then ((((v_doDictDefer ctx) ec) dom) sp) else (Base_dDiag.C_Check_ErrC (dtb__973))))
  | Base_dDiag.C_Check_OkC (dtb__974) -> (match dtb__974 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__975; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__976 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__975; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__976 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 4092 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planDoBlock = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (bindName : string) (headTerm : Core_dTerm.t_Term) (bindTyTerm : Core_dTerm.t_Term) (shape : t_DoBindShape) (mVal : Core_dTerm.t_Value) (aVal : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match shape with
  | C_DoBindShape_DoBindShape (dtb__977, dtb__978, dtb__979) -> (let nd_uscrut14 = ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) bindTyTerm)) in (match nd_uscrut14 with
  | Core_dTerm.C_Value_VPi (dtb__980, dtb__981, dtb__982, dtb__983, dtb__984) -> (if dtb__981 then (let nd_uscrut20 = ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_applyClosure dtb__984) mVal)) in (match nd_uscrut20 with
  | Core_dTerm.C_Value_VPi (dtb__985, dtb__986, dtb__987, dtb__988, dtb__989) -> (if dtb__986 then (if ((Elab_dDict.v_isDictDomain ec) dtb__988) then ((Base_dCommon.v_bind ((((((v_doDictStep (fuel - 1)) globals) ctx) ec) sp) dtb__988)) (fun (dp : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match dp with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__990; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__991 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ f_DoPlan_planBind = bindName; f_DoPlan_planHead = headTerm; f_DoPlan_planMTerm = ((Core_dEval.v_quote (Elab_dTypes.v_ctxDepth ctx)) mVal); f_DoPlan_planMVal = mVal; f_DoPlan_planAVal = aVal; f_DoPlan_planDictTerm = dtb__990; f_DoPlan_planRigE = dtb__977; f_DoPlan_planRigL = dtb__978; f_DoPlan_planInnerRig = dtb__979; f_DoPlan_planEc = dtb__991 }))))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))
  | _ -> failwith "DT: impossible branch"
)))

# 4119 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBindAppTerm = (fun (ecLinear : Elab_dTypes.t_Ec) (ecPaper : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (_usp : Base_dSource.t_Span) (binderSp : Base_dSource.t_Span) (plan : t_DoPlan) (binder : string) (aVal : Core_dTerm.t_Value) (eTerm : Core_dTerm.t_Term) (argRig : Core_dTerm.t_Rig) (lamRig : Core_dTerm.t_Rig) (inner : Core_dTerm.t_Term) -> (let depth = (Elab_dTypes.v_ctxDepth ctx) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue binder) aVal) ctx) in (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder ecPaper) ctx) lamRig) aVal) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) inner) else inner) in (let slot0 = ((Core_dTerm.v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) (B_dData_dMaybe.C_Maybe_Just ((((Core_dTerm.v_shift 0) 1) ((Core_dEval.v_quote depth) ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) (plan).f_DoPlan_planAVal)))))) in (let slot = (if ((Elab_dMeta.v_ctxHasLinear ecLinear) ctx) then (if (((Elab_dMeta.v_termHasOuterLinear ecLinear) ctx2) inner) then (Core_dTerm.v_markLamLinear slot0) else slot0) else slot0) in (let lamTerm = (Core_dTerm.C_Term_TLam (binder, lamRig, slot, binderSp, inner2)) in (let args = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (plan).f_DoPlan_planMTerm; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (plan).f_DoPlan_planDictTerm; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote depth) aVal); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote depth) (plan).f_DoPlan_planAVal); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = eTerm; B_dData_dTuple.f_Tuple2_t2_u1 = argRig }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = lamTerm; B_dData_dTuple.f_Tuple2_t2_u1 = (plan).f_DoPlan_planRigL }, B_dData_dList.C_List_Nil)))))))))))) in ((Elab_dMeta.v_foldAppTerms (plan).f_DoPlan_planHead) args)))))))))

# 67 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_elabConAltFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (scrutVal : Core_dTerm.t_Value) (expected : Core_dTerm.t_Value) (cname : string) (args : Frontend_dAst.t_Pat B_dData_dList.t_List) (psp : Base_dSource.t_Span) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dMeta.v_findCtorIn cname) (Elab_dTypes.v_dtDataCtors dd)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dTc.v_tcErr2 psp) (Base_dDiagnostics_dTc.C_TcErr_UnknownConstructorInCase ((Frontend_dAst.v_ctorDisplayName cname), (Elab_dTypes.v_dtDataName dd)))) (Frontend_dAst.v_ctorDisplayName cname)) (Elab_dTypes.v_dtDataName dd))
  | B_dData_dMaybe.C_Maybe_Just (dtb__992) -> ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan psp)) (((((Elab_dCase.v_bindCtorTele (Frontend_dAst.v_ctorDisplayName cname)) ((v_ctorFieldLabels dd) dtb__992)) ctx) (Elab_dTypes.v_dtCtorType dtb__992)) args))) (fun (p : (Elab_dTypes.t_Ctx, Core_dTerm.t_Binder B_dData_dList.t_List, Frontend_dAst.t_Pat B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__993; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__994; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__995 } -> (if (Elab_dMeta.v_nonEmpty dtb__995) then (((Base_dDiagnostics_dTc.v_tcErr1 psp) (Base_dDiagnostics_dTc.C_TcErr_BranchTooManyArgs ((Frontend_dAst.v_ctorDisplayName cname)))) (Frontend_dAst.v_ctorDisplayName cname)) else ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan psp)) (((((Elab_dCase.v_unifyIdxListDefault ec) B_dData_dList.C_List_Nil) (Elab_dTypes.v_ctxDepth dtb__993)) ((Elab_dCase.v_ctorResultValsIn dtb__993) dtb__992)) ((B_dData_dList.v_map (fun (v : Core_dTerm.t_Value) -> (((Elab_dTypes.v_refineValue B_dData_dList.C_List_Nil) Core_dTerm.v_defaultFuel) v))) idxs)))) (fun (refsIdx : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match (((Elab_dCase.v_branchAfterUnify ec) dtb__993) refsIdx) with
  | Elab_dCase.C_BranchVerdict_BranchImpossibleIndex -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 psp) Base_dDiagnostics_dTc.C_TcErr_ImpossibleBranchIndex))
  | Elab_dCase.C_BranchVerdict_BranchImpossibleEmptyCtx -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 psp) Base_dDiagnostics_dTc.C_TcErr_ImpossibleBranchEmptyCtx))
  | Elab_dCase.C_BranchVerdict_BranchOk -> ((Base_dCommon.v_bind (((((Elab_dCase.v_reflectScrutinee ec) (Elab_dTypes.v_ctxDepth dtb__993)) refsIdx) ((Elab_dCase.v_ctorValueIn dtb__993) dtb__992)) scrutVal)) (fun (refs2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let refinedExpected = (((Elab_dTypes.v_refineValue refs2) Core_dTerm.v_defaultFuel) expected) in (let branchCtx2 = ((Elab_dTypes.v_ctxRefine dtb__993) refs2) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) branchCtx2) ec) body) refinedExpected)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__996; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__997 } -> (let n = (B_dData_dList.v_length dtb__994) in (let opaqueIdxs = ((((v_opaqueBranchIndices dtb__997) branchCtx2) n) (Core_dTerm.v_binderPairs dtb__994)) in (let bodyTerm1 = ((Elab_dMeta.v_wrapOpaqueUses opaqueIdxs) dtb__996) in (let bodyTerm2 = (if (((Elab_dMeta.v_isOpaqueRuntimeTyIn dtb__997) ctx) expected) then (Elab_dMeta.v_castErased bodyTerm1) else bodyTerm1) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Core_dTerm.f_CaseAlt_caseAltName = cname; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__994; Core_dTerm.f_CaseAlt_caseAltBody = bodyTerm2 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__997 }))))))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__998, dtb__999) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__998 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1000; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1001 } -> (match dtb__1000 with
  | Frontend_dAst.C_Pat_PCon (dtb__1002, dtb__1003, dtb__1004) -> ((Base_dCommon.v_bind ((((((((((((v_elabConAltFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) mc7) mc8) dtb__1002) dtb__1003) (Frontend_dAst.v_nodeRefSpan dtb__1004)) dtb__1001)) (fun (p : (Core_dTerm.t_CaseAlt, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1005; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1006 } -> (((((((((((v_elabCaseAltsFuel (mc0 - 1)) mc1) mc2) dtb__1006) mc4) mc5) mc6) mc7) mc8) dtb__999) (B_dData_dList.C_List__x58__x58_ (dtb__1005, mc10)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PVar (dtb__1007, dtb__1008) -> (((((((((((((v_elabCatchAllFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) mc8) dtb__999) mc10) dtb__1001) dtb__1007) (Frontend_dAst.v_nodeRefSpan dtb__1008))
  | Frontend_dAst.C_Pat_PWild (dtb__1009) -> (((((((((((((v_elabCatchAllFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) mc8) dtb__999) mc10) dtb__1001) "_") (Frontend_dAst.v_nodeRefSpan dtb__1009))
  | Frontend_dAst.C_Pat_PAs (dtb__1010, dtb__1011, dtb__1012) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1000)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PInt (dtb__1013, dtb__1014) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1000)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PStr (dtb__1015, dtb__1016) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1000)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PRecord (dtb__1017, dtb__1018, dtb__1019) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1000)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc10); B_dData_dTuple.f_Tuple2_t2_u1 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 135 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabCatchAllFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTy : Core_dTerm.t_Value) (_udd : Elab_dTypes.t_DtData) (_uidxs : Core_dTerm.t_Value B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (pname : string) (psp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let ctx2 = (if (pname = "_") then ctx else (((Elab_dTypes.v_ctxBindValue pname) scrutTy) ctx)) in (if (Elab_dMeta.v_nonEmpty rest) then ((Base_dDiagnostics_dTc.v_tcErr0 psp) Base_dDiagnostics_dTc.C_TcErr_CatchAllNotLast) else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1020; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1021 } -> (let binds = (if (pname = "_") then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_Binder_binderName = pname; Core_dTerm.f_Binder_binderRig = ((Elab_dMeta.v_rigOfLinearValue ec) scrutTy); Core_dTerm.f_Binder_binderSpan = ((Base_dSource.v_spanAtName pname) psp) }, B_dData_dList.C_List_Nil))) in (let bindsRig = ((Elab_dMeta.v_rigOfLinearValue ec) scrutTy) in (let bodyTerm1 = (if (pname = "_") then dtb__1020 else (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1021) ctx) bindsRig) scrutTy) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1020) else dtb__1020)) in (let bodyTerm2 = (if (((Elab_dMeta.v_isOpaqueRuntimeTyIn dtb__1021) ctx) expected) then (Elab_dMeta.v_castErased bodyTerm1) else bodyTerm1) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = ""; Core_dTerm.f_CaseAlt_caseAltBinders = binds; Core_dTerm.f_CaseAlt_caseAltBody = bodyTerm2 }, acc))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1021 }))))))
  | _ -> failwith "DT: impossible branch"
)))))))
# 166 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) scrut)) (fun (ps : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match ps with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1022; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1023; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1024 } -> (if (((v_natLitCaseFast dtb__1024) dtb__1023) alts) then ((Base_dCommon.v_step ((Elab_dCase.v_checkCaseAltsFlat dtb__1024) alts)) (fun (_u : int) (ec3 : Elab_dTypes.t_Ec) -> ((((((((((v_checkNatLitCaseFuel (fuel - 1)) globals) ctx) ec3) (v_natToIntTerm dtb__1022)) dtb__1022) v_natTyValue) alts) expected) sp))) else ((Base_dCommon.v_bind ((((v_resolveOverAlts dtb__1024) ctx) dtb__1023) alts)) (fun (q : ((Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1025; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1026 } -> (let caseFuel = (((B_dClass_dOrd.v_max B_dData_dInt.v_Ord_u771918f7a616b309_uInt) (fuel - 1)) (Elab_dCoverage.v_coverageFuelFor ((B_dData_dList.v_map (fun (alt : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf (Obj.magic alt)), B_dData_dList.C_List_Nil)))) dtb__1025))) in ((Base_dCommon.v_step ((Elab_dCase.v_checkCaseAltsFlat dtb__1026) dtb__1025)) (fun (_u : int) (ec3 : Elab_dTypes.t_Ec) -> (if (if ((v_isNatTy ec3) dtb__1023) then (v_allPIntAlts dtb__1025) else false) then (let missing = (if (v_hasPIntZero dtb__1025) then Base_dIntrinsics.v_natSuccCtor else Base_dIntrinsics.v_natZeroCtor) in (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive ((Frontend_dAst.v_ctorDisplayName missing)))) (Frontend_dAst.v_ctorDisplayName missing))) else (if (if (v_needsMatrixCase dtb__1025) then true else (if ((v_isNatTy ec3) dtb__1023) then (v_hasPIntPat dtb__1025) else false)) then ((((((((v_checkCaseMatrixFuel caseFuel) globals) ctx) ec3) scrut) dtb__1025) expected) sp) else (((((((((v_checkCaseFamFuel caseFuel) globals) ctx) ec3) dtb__1022) dtb__1023) dtb__1025) expected) sp))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 272 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseMatrixFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let name = ("nd_scrut" ^ (string_of_int (Elab_dTypes.v_ctxDepth ctx))) in (let clauses = ((B_dData_dList.v_map (fun (alt : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf (Obj.magic alt)), B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic alt)) })) alts) in (let table = (Elab_dMeta.v_ctorFamilyTable ec) in ((Base_dCommon.v_bind (((Elab_dMatch.v_multiToCaseExpr table) clauses) name)) (fun (bodyExpr : Frontend_dAst.t_Expr) -> ((((Elab_dCoverage.v_improveExhaustive table) (fun (_u : int) -> (Elab_dMatch.v_matrixOf clauses))) sp) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ELet ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (name, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (scrut)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef sp) }, B_dData_dList.C_List_Nil)), bodyExpr, false, (Frontend_dAst.v_detachedNodeRef sp)))) expected)))))))))
# 283 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseFamFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (scrutTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) scrutTy) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VNeutral (dtb__1027) -> (match dtb__1027 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1028, dtb__1029) -> (if (if (Base_dIntrinsics.v_isBoolCanonical dtb__1028) then ((B_dData_dList.v_length dtb__1029) = 0) else false) then ((((((((v_checkBoolCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) alts) expected) sp) else (if (dtb__1028 = Base_dIntrinsics.v_intTypeName) then (((((((((v_checkLitCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) Base_dIntrinsics.v_intTypeName) alts) expected) sp) else (if (dtb__1028 = Base_dIntrinsics.v_strTypeName) then (((((((((v_checkLitCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) Base_dIntrinsics.v_strTypeName) alts) expected) sp) else (((((((((((v_checkCaseOfFuel (fuel - 1)) globals) ctx) ec) scrutTerm) scrutTy) dtb__1028) dtb__1029) alts) expected) sp))))
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NotInductiveFamily)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NotInductiveFamily)
))))
# 293 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkBoolCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((((v_boolAltFuel (fuel - 1)) globals) ctx) ec) alts) Base_dIntrinsics.v_boolTrueCtor) expected) sp)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1030; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1031; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1032 } -> (match dtb__1031 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1033) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (scrutTerm, dtb__1030, dtb__1033)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1032 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_boolAltFuel (fuel - 1)) globals) ctx) dtb__1032) alts) Base_dIntrinsics.v_boolFalseCtor) expected) sp)) (fun (q : (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1034; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1035; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1036 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (scrutTerm, dtb__1030, dtb__1034)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1036 }))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__1037, dtb__1038) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1037 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1039; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1040 } -> (match dtb__1039 with
  | Frontend_dAst.C_Pat_PCon (dtb__1041, dtb__1042, dtb__1043) -> (if (dtb__1041 = mc5) then ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1040) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1044; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1045 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1044; B_dData_dTuple.f_Tuple3_t3_u1 = mc8; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1045 }))
  | _ -> failwith "DT: impossible branch"
))) else (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1038) mc5) mc6) mc7) mc8))
  | Frontend_dAst.C_Pat_PVar (dtb__1046, dtb__1047) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1040) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1048; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1049 } -> (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) dtb__1049) dtb__1038) mc5) mc6) mc7) (B_dData_dMaybe.C_Maybe_Just (dtb__1048)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1050) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1040) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1051; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1052 } -> (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) dtb__1052) dtb__1038) mc5) mc6) mc7) (B_dData_dMaybe.C_Maybe_Just (dtb__1051)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1053, dtb__1054, dtb__1055) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1039)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PInt (dtb__1056, dtb__1057) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1039)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PStr (dtb__1058, dtb__1059) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1039)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1060, dtb__1061, dtb__1062) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1039)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match mc8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1063) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1063; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 mc7) (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive ((Frontend_dAst.v_ctorDisplayName mc5)))) (Frontend_dAst.v_ctorDisplayName mc5))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 367 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((((((v_checkLitAltsFuel (fuel - 1)) globals) ctx) ec) scrutTerm) tyName) alts) expected) sp)) (fun (p : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1064; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1065; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1066 } -> (match (Elab_dCoverage.v_specializationCover dtb__1065) with
  | Elab_dCoverage.C_CoverVerdict_CoverMissing -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseNeedsFallback))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1064; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1066 }))
)
  | _ -> failwith "DT: impossible branch"
)))))
# 383 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Term) (mc5 : string) (mc6 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : Core_dTerm.t_Value) (mc8 : Base_dSource.t_Span) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1067, dtb__1068) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1067 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1069; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1070 } -> (match dtb__1069 with
  | Frontend_dAst.C_Pat_PInt (dtb__1071, dtb__1072) -> (((((((((((v_litAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (Core_dTerm.C_Term_TInt (dtb__1071))) dtb__1070) dtb__1068) mc7) mc8)
  | Frontend_dAst.C_Pat_PStr (dtb__1073, dtb__1074) -> (((((((((((v_litAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (Core_dTerm.C_Term_TStr (dtb__1073))) dtb__1070) dtb__1068) mc7) mc8)
  | Frontend_dAst.C_Pat_PVar (dtb__1075, dtb__1076) -> ((Base_dCommon.v_bind (((((((((((v_checkLitBoundVarFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) dtb__1075) dtb__1070) mc7) ((Base_dSource.v_spanAtName dtb__1075) (Frontend_dAst.v_nodeRefSpan dtb__1076))) mc8)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1077; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1078 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1077; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1078 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1079) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1070) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1080; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1081 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1080; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1081 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1082, dtb__1083, dtb__1084) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1069)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PCon (dtb__1085, dtb__1086, dtb__1087) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1069)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1088, dtb__1089, dtb__1090) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1069)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TBool (false)), (Core_dTerm.C_Term_TInt (0)), (Core_dTerm.C_Term_TInt (0)))); B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 412 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_litAltStepFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (litTerm : Core_dTerm.t_Term) (body : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1091; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1092 } -> ((Base_dCommon.v_bind (((((((((v_checkLitAltsFuel (fuel - 1)) globals) ctx) dtb__1092) scrutTerm) tyName) rest) expected) sp)) (fun (q : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1093; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1094; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1095 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((Elab_dMeta.v_litEqName tyName))), scrutTerm, Core_dTerm.C_Rig_Rig1)), litTerm, Core_dTerm.C_Rig_Rig1)), dtb__1091, dtb__1093)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1094; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1095 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 429 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitBoundVarFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (name : string) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (binderSp : Base_dSource.t_Span) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (tyName, B_dData_dList.C_List_Nil))))) ctx) in (let rig = ((Elab_dMeta.v_piBinderRig false) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (tyName, B_dData_dList.C_List_Nil))))) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1096; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1097 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, dtb__1096)), scrutTerm, Core_dTerm.C_Rig_Rig1)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1097 }))
  | _ -> failwith "DT: impossible branch"
)))))))
# 478 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (cmpTerm : Core_dTerm.t_Term) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((((((v_checkNatLitAltsFuel (fuel - 1)) globals) ctx) ec) cmpTerm) bindTerm) binderTy) alts) expected) sp)) (fun (p : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1098; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1099; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1100 } -> (match (Elab_dCoverage.v_specializationCover dtb__1099) with
  | Elab_dCoverage.C_CoverVerdict_CoverMissing -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseNeedsFallback))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1098; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1100 }))
)
  | _ -> failwith "DT: impossible branch"
)))))
# 492 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Term) (mc5 : Core_dTerm.t_Term) (mc6 : Core_dTerm.t_Value) (mc7 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc8 : Core_dTerm.t_Value) (mc9 : Base_dSource.t_Span) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1101, dtb__1102) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1101 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1103; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1104 } -> (match dtb__1103 with
  | Frontend_dAst.C_Pat_PInt (dtb__1105, dtb__1106) -> ((((((((((((v_natLitAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (Core_dTerm.C_Term_TInt (dtb__1105))) dtb__1104) dtb__1102) mc8) mc9)
  | Frontend_dAst.C_Pat_PVar (dtb__1107, dtb__1108) -> ((Base_dCommon.v_bind (((((((((((v_checkNatLitBoundVarFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) dtb__1107) dtb__1104) mc8) ((Base_dSource.v_spanAtName dtb__1107) (Frontend_dAst.v_nodeRefSpan dtb__1108))) mc9)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1109; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1110 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1109; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1110 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1111) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1104) mc8)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1112; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1113 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1112; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1113 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1114, dtb__1115, dtb__1116) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1103)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PCon (dtb__1117, dtb__1118, dtb__1119) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1103)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PStr (dtb__1120, dtb__1121) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1103)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1122, dtb__1123, dtb__1124) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1103)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TBool (false)), (Core_dTerm.C_Term_TInt (0)), (Core_dTerm.C_Term_TInt (0)))); B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 520 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_natLitAltStepFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (cmpTerm : Core_dTerm.t_Term) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (litTerm : Core_dTerm.t_Term) (body : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1126 } -> ((Base_dCommon.v_bind ((((((((((v_checkNatLitAltsFuel (fuel - 1)) globals) ctx) dtb__1126) cmpTerm) bindTerm) binderTy) rest) expected) sp)) (fun (q : (Core_dTerm.t_Term, bool, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1127; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1128; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1129 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("bi_eq_int")), cmpTerm, Core_dTerm.C_Rig_Rig1)), litTerm, Core_dTerm.C_Rig_Rig1)), dtb__1125, dtb__1127)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1128; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1129 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 536 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitBoundVarFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (name : string) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (binderSp : Base_dSource.t_Span) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) binderTy) ctx) in (let rig = ((Elab_dMeta.v_piBinderRig false) binderTy) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1130; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1131 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, dtb__1130)), bindTerm, Core_dTerm.C_Rig_Rig1)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1131 }))
  | _ -> failwith "DT: impossible branch"
)))))))
# 550 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseOfFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (scrutTy : Core_dTerm.t_Value) (fam : string) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dMeta.v_dtDataLookupEc ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NotInductiveFamily)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1132) -> ((Base_dCommon.v_bind (((((((((((v_elabCaseAltsFuel (fuel - 1)) globals) ctx) ec) scrutTy) dtb__1132) idxs) ((Elab_dTypes.v_evalCtx ctx) scrutTerm)) expected) alts) B_dData_dList.C_List_Nil)) (fun (p : (Core_dTerm.t_CaseAlt B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1133; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1134 } -> (((((((((Elab_dCase.v_checkCaseDone dtb__1134) ctx) dtb__1132) idxs) alts) expected) sp) scrutTerm) dtb__1133)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 566 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferCaseEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let pmeta = (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) in (match pmeta with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1135; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1136 } -> (let metaTy = ((Elab_dTypes.v_evalCtx ctx) dtb__1135) in ((Base_dCommon.v_bind ((((((((v_checkCaseFuel (fuel - 1)) globals) ctx) dtb__1136) scrut) alts) metaTy) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1137; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1138 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1137; B_dData_dTuple.f_Tuple3_t3_u1 = metaTy; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1138 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
# 586 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCondBoolFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (c : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) c) Elab_dPrelude.v_boolTyValue) with
  | Base_dDiag.C_Check_OkC (dtb__1139) -> (Base_dDiag.C_Check_OkC (dtb__1139))
  | Base_dDiag.C_Check_ErrC (dtb__1140) -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) c)) (fun (pc : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pc with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1141; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1142; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1143 } -> (if (Elab_dMeta.v_isBoolType dtb__1142) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1141; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1143 })) else ((Elab_dTypes.v_errAt sp) (String.concat "" ["if condition must be "; Base_dIntrinsics.v_boolTypeName; " (got "; ((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__1142); ")"])))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 854 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1144) -> ((Base_dCommon.v_bind ((((v_handleCallExprAt globals) ec) expr) (Frontend_dAst.v_exprRef expr))) (fun (callExpr : Frontend_dAst.t_Expr) -> (match (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr) with
  | Base_dDiag.C_Check_OkC (dtb__1145) -> (Base_dDiag.C_Check_OkC (dtb__1145))
  | Base_dDiag.C_Check_ErrC (dtb__1146) -> ((Base_dCommon.v_bind ((((v_handleCallExprAtHole globals) ec) expr) (Frontend_dAst.v_exprRef expr))) (fun (callExpr2 : Frontend_dAst.t_Expr) -> (match (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr2) with
  | Base_dDiag.C_Check_OkC (dtb__1147) -> (Base_dDiag.C_Check_OkC (dtb__1147))
  | Base_dDiag.C_Check_ErrC (dtb__1148) -> ((Base_dCommon.v_bind ((((v_handleCallExpr globals) ec) expr) (Frontend_dAst.v_exprRef expr))) (fun (callExpr3 : Frontend_dAst.t_Expr) -> (match (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr3) with
  | Base_dDiag.C_Check_OkC (dtb__1149) -> (Base_dDiag.C_Check_OkC (dtb__1149))
  | Base_dDiag.C_Check_ErrC (dtb__1150) -> (Base_dDiag.C_Check_ErrC (dtb__1146))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut6 = (v_performOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1151) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_listLitElems expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1152) -> ((Base_dCommon.v_bind ((((v_expandListLit ec) Base_dIntrinsics.v_listFamilyName) dtb__1152) (Frontend_dAst.v_exprSpan expr))) (fun (e2 : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) e2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCore fuel) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1153) -> (match dtb__1153 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1154; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1155 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1154)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1156; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1157; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1158 } -> ((Base_dCommon.v_bind (((((v_performCallExpr globals) dtb__1158) dtb__1157) dtb__1154) (Frontend_dAst.v_exprSpan expr))) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1158) callExpr)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 896 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCore = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (v_doMarkerHead expr) then (match (v_decodeDoBlock expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1159) -> ((Base_dCommon.v_bind (((((v_inferDoBlockFuel (fuel - 1)) globals) ctx) ec) dtb__1159)) (fun (r : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1160) -> (Base_dDiag.C_Check_OkC (dtb__1160))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) (v_doChainFallback dtb__1159))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
) else (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) expr))))
# 914 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCorePlain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (((((v_inferEFuelCorePlainGo fuel) globals) ctx) ec) expr)))
# 918 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCorePlainGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut5 = expr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EInterp (dtb__1161, dtb__1162) -> (Base_dDiag.v_icInternal "unreordered infix/paren in elaboration")
  | Frontend_dAst.C_Expr_EDo (dtb__1163, dtb__1164) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1164)) Base_dDiagnostics_dTc.C_TcErr_DoUnsupported)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1165, dtb__1166, dtb__1167) -> (((((((v_elabERecUpdateFuel (fuel - 1)) globals) ctx) ec) dtb__1165) dtb__1166) (Frontend_dAst.v_nodeRefSpan dtb__1167))
  | Frontend_dAst.C_Expr_ERecord (dtb__1168, dtb__1169, dtb__1170) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1170)) Base_dDiagnostics_dTc.C_TcErr_RecordsUnsupported)
  | Frontend_dAst.C_Expr_EField (dtb__1171, dtb__1172, dtb__1173) -> (((((((v_elabEFieldFuel (fuel - 1)) globals) ctx) ec) dtb__1171) dtb__1172) (Frontend_dAst.v_nodeRefSpan dtb__1173))
  | Frontend_dAst.C_Expr_ECase (dtb__1174, dtb__1175, dtb__1176) -> (((((((v_inferCaseEFuel (fuel - 1)) globals) ctx) ec) dtb__1174) (v_altsToPairs dtb__1175)) (Frontend_dAst.v_nodeRefSpan dtb__1176))
  | Frontend_dAst.C_Expr_ELet (dtb__1177, dtb__1178, dtb__1179, dtb__1180) -> ((((((((v_inferLetFuel (fuel - 1)) globals) ctx) ec) dtb__1177) dtb__1178) dtb__1179) (Frontend_dAst.v_nodeRefSpan dtb__1180))
  | Frontend_dAst.C_Expr_EIf (dtb__1181, dtb__1182, dtb__1183, dtb__1184) -> ((Base_dCommon.v_bind ((((((v_checkCondBoolFuel (fuel - 1)) globals) ctx) ec) dtb__1181) (Frontend_dAst.v_nodeRefSpan dtb__1184))) (fun (pc : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1185; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1186 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1186) dtb__1182)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1187; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1188; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1189 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1189) dtb__1183)) (fun (pe : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pe with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1190; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1191; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1192 } -> (if (if ((v_isIntTy dtb__1192) dtb__1188) then ((v_isNatTy dtb__1192) dtb__1191) else false) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1185, dtb__1187, (v_natToIntTerm dtb__1190))); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1188; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1192 })) else (if (if ((v_isNatTy dtb__1192) dtb__1188) then ((v_isIntTy dtb__1192) dtb__1191) else false) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1185, (v_natToIntTerm dtb__1187), dtb__1190)); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1192 })) else ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1192) (Elab_dTypes.v_ctxDepth ctx)) dtb__1188) dtb__1191)) (fun (ec4 : Elab_dTypes.t_Ec) -> (let branchOpaque = (((Elab_dMeta.v_isOpaqueRuntimeTyIn ec4) ctx) dtb__1188) in (let tTerm2 = (if branchOpaque then (Elab_dMeta.v_castErased dtb__1187) else dtb__1187) in (let eTerm2 = (if branchOpaque then (Elab_dMeta.v_castErased dtb__1190) else dtb__1190) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TIf (dtb__1185, tTerm2, eTerm2)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1188; B_dData_dTuple.f_Tuple3_t3_u2 = ec4 })))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_ELam (dtb__1193, dtb__1194, dtb__1195) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1195)) Base_dDiagnostics_dTc.C_TcErr_LambdaNoSignature)
  | Frontend_dAst.C_Expr_EApp (dtb__1196, dtb__1197, dtb__1198) -> (match dtb__1196 with
  | Frontend_dAst.C_Expr_EVar (dtb__1199, dtb__1200) -> (match dtb__1197 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1201, dtb__1202) -> (match dtb__1202 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1203, dtb__1204) -> (match dtb__1204 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut18 = (Frontend_dReserved.v_classify dtb__1199) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1205) -> (match dtb__1205 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1206, dtb__1207) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1198)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1206, (Frontend_dReserved.v_joinWithAt dtb__1207)))) dtb__1206) (Frontend_dReserved.v_joinWithAt dtb__1207))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1198)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsAscribe -> (((((((v_inferAnnFuel (fuel - 1)) globals) ctx) ec) dtb__1201) dtb__1203) (Frontend_dAst.v_nodeRefSpan dtb__1198))
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1199, dtb__1200))) (B_dData_dList.C_List__x58__x58_ (dtb__1201, (B_dData_dList.C_List__x58__x58_ (dtb__1203, B_dData_dList.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1198)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1199, dtb__1200))) (B_dData_dList.C_List__x58__x58_ (dtb__1201, (B_dData_dList.C_List__x58__x58_ (dtb__1203, B_dData_dList.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1198)) B_dData_dMaybe.C_Maybe_Nothing)
))
  | _ -> (let nd_uscrut17 = (Frontend_dReserved.v_classify dtb__1199) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1208) -> (match dtb__1208 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1209, dtb__1210) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1198)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1209, (Frontend_dReserved.v_joinWithAt dtb__1210)))) dtb__1209) (Frontend_dReserved.v_joinWithAt dtb__1210))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1198)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1199, dtb__1200))) dtb__1197) (Frontend_dAst.v_nodeRefSpan dtb__1198)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1199, dtb__1200))) dtb__1197) (Frontend_dAst.v_nodeRefSpan dtb__1198)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> (let nd_uscrut14 = (Frontend_dReserved.v_classify dtb__1199) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1211) -> (match dtb__1211 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1212, dtb__1213) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1198)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1212, (Frontend_dReserved.v_joinWithAt dtb__1213)))) dtb__1212) (Frontend_dReserved.v_joinWithAt dtb__1213))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1198)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1199, dtb__1200))) dtb__1197) (Frontend_dAst.v_nodeRefSpan dtb__1198)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1199, dtb__1200))) dtb__1197) (Frontend_dAst.v_nodeRefSpan dtb__1198)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> (let nd_uscrut11 = (Frontend_dReserved.v_classify dtb__1199) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1214) -> (match dtb__1214 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1215, dtb__1216) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1198)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1215, (Frontend_dReserved.v_joinWithAt dtb__1216)))) dtb__1215) (Frontend_dReserved.v_joinWithAt dtb__1216))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1198)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1199, dtb__1200))) dtb__1197) (Frontend_dAst.v_nodeRefSpan dtb__1198)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1199, dtb__1200))) dtb__1197) (Frontend_dAst.v_nodeRefSpan dtb__1198)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) dtb__1196) dtb__1197) (Frontend_dAst.v_nodeRefSpan dtb__1198)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | Frontend_dAst.C_Expr_EPi (dtb__1217, dtb__1218, dtb__1219, dtb__1220, dtb__1221, dtb__1222) -> ((((((((((v_inferPiFuel (fuel - 1)) globals) ctx) ec) dtb__1217) dtb__1218) dtb__1219) dtb__1220) dtb__1221) (Frontend_dAst.v_nodeRefSpan dtb__1222))
  | Frontend_dAst.C_Expr_EFloat (dtb__1223, dtb__1224) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TFloat (dtb__1223)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_floatTypeName, B_dData_dList.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EStr (dtb__1225, dtb__1226) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TStr (dtb__1225)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_strTypeName, B_dData_dList.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EInt (dtb__1227, dtb__1228) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TInt (dtb__1227)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_intTypeName, B_dData_dList.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Frontend_dAst.C_Expr_EVar (dtb__1229, dtb__1230) -> (if (dtb__1229 = "Type") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType ((Core_dTerm.v_levelSucc Core_dTerm.v_levelZero))); B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let nd_uscrut8 = (Frontend_dReserved.v_classify dtb__1229) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1231) -> (match dtb__1231 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1232, dtb__1233) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1230)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1232, (Frontend_dReserved.v_joinWithAt dtb__1233)))) dtb__1232) (Frontend_dReserved.v_joinWithAt dtb__1233))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__1234, dtb__1235) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1230)) B_dData_dMaybe.C_Maybe_Nothing) dtb__1234) dtb__1235)) (fun (t : string) -> (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) t) (Frontend_dAst.v_nodeRefSpan dtb__1230))))
  | _ -> (if (Frontend_dReserved.v_isHoleName dtb__1229) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1230)) Base_dDiagnostics_dTc.C_TcErr_HoleNoExpectedType) else (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) dtb__1229) (Frontend_dAst.v_nodeRefSpan dtb__1230)))
)
  | _ -> (if (Frontend_dReserved.v_isHoleName dtb__1229) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1230)) Base_dDiagnostics_dTc.C_TcErr_HoleNoExpectedType) else (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) dtb__1229) (Frontend_dAst.v_nodeRefSpan dtb__1230)))
)))
  | _ -> failwith "DT: impossible branch"
))))
# 1187 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabEFieldFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (base : Frontend_dAst.t_Expr) (fname : string) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) base)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1236; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1237; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1238 } -> (match ((v_recordTypeOf dtb__1238) dtb__1237) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1239) -> ((Base_dCommon.v_bind ((((v_recordFieldPlan dtb__1238) dtb__1237) fname) sp)) (fun (plan : t_FieldAccessPlan) -> (let arity = (B_dData_dList.v_length ((plan).f_FieldAccessPlan_planData).Elab_dTypes.f_DtData_dtDataParams) in (let tele = ((B_dData_dList.v_drop arity) (Elab_dTypes.v_dtCtorTelescope (plan).f_FieldAccessPlan_planCtor)) in (let proj = (Core_dTerm.C_Term_TProj (dtb__1236, (Elab_dTypes.v_dtCtorName (plan).f_FieldAccessPlan_planCtor), tele, (arity + (plan).f_FieldAccessPlan_planField), (plan).f_FieldAccessPlan_planField)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = proj; B_dData_dTuple.f_Tuple3_t3_u1 = (plan).f_FieldAccessPlan_planType; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1238 })))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_hasFieldAccessFuel (fuel - 1)) globals) ctx) dtb__1238) dtb__1236) dtb__1237) fname) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 1213 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabERecUpdateFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (base : Frontend_dAst.t_Expr) (fields : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fields with
  | B_dData_dList.C_List_Nil -> ((Elab_dTypes.v_errAt sp) "record update needs at least one field")
  | _ -> (if (Elab_dRecords.v_hasDuplicateFieldNames fields) then ((Elab_dTypes.v_errAt sp) "duplicate field in record update") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) base)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1240; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1241; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1242 } -> ((Base_dCommon.v_bind ((((v_recordUpdatePlan dtb__1242) dtb__1241) fields) sp)) (fun (plan : t_UpdateAccessPlan) -> (let body = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Elab_dTypes.v_dtCtorName (plan).f_UpdateAccessPlan_upCtor), (Frontend_dAst.v_detachedNodeRef sp))), (plan).f_UpdateAccessPlan_upBodyArgs, (Frontend_dAst.v_detachedNodeRef sp))) in ((Base_dCommon.v_bind ((((((((((((v_elabConAltFuel (fuel - 1)) globals) ctx) dtb__1242) (plan).f_UpdateAccessPlan_upData) (plan).f_UpdateAccessPlan_upIdxs) ((Elab_dTypes.v_evalCtx ctx) dtb__1240)) dtb__1241) (Elab_dTypes.v_dtCtorName (plan).f_UpdateAccessPlan_upCtor)) ((v_recordFieldPats (plan).f_UpdateAccessPlan_upFieldCount) sp)) sp) body)) (fun (q : (Core_dTerm.t_CaseAlt, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1243; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1244 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TRecUpd (dtb__1240, (dtb__1243).Core_dTerm.f_CaseAlt_caseAltName, (Core_dTerm.v_binderPairs (dtb__1243).Core_dTerm.f_CaseAlt_caseAltBinders), (plan).f_UpdateAccessPlan_upFieldIndices, (dtb__1243).Core_dTerm.f_CaseAlt_caseAltBody)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1241; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1244 }))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))))
)))
# 1242 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAnnFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (value : Frontend_dAst.t_Expr) (ty : Frontend_dAst.t_Expr) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) ty)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1245; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1246; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1247 } -> (let tyVal = ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__1245) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1247) value) tyVal)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1248; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1249 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1248; B_dData_dTuple.f_Tuple3_t3_u1 = tyVal; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1249 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1260 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferPiFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (implicit : bool) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (dom : Frontend_dAst.t_Expr) (cod : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) dom)) (fun (pd : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pd with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1250; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1251; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1252 } -> (let domVal = ((Elab_dTypes.v_evalCtx ctx) dtb__1250) in (let isTypeDom = (Elab_dMeta.v_isTypeDomain domVal) in (let isLinDom = ((Elab_dMeta.v_isLinearType ec) domVal) in (let _ulvl = (Elab_dTypes.v_ctxDepth ctx) in (let ctx2 = (((Elab_dTypes.v_ctxBind name) dtb__1250) ctx) in (let badQty = (match qty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1257) -> (if implicit then true else isTypeDom)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) in (let badLinQty = (match qty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1256) -> (if (Frontend_dAst.v_qtyIsZero dtb__1256) then isLinDom else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) in (if badQty then (if implicit then (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_MultiplicityImplicit (name))) name) else (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_MultiplicityTypeDomain (name))) name)) else (if badLinQty then (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_LinearTypeNeedsOne (name))) name) else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx2) dtb__1252) cod)) (fun (pc : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pc with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1253; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1254; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1255 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TPi (name, implicit, (if isLinDom then Core_dTerm.C_Rig_Rig1 else (if implicit then ((Elab_dMeta.v_implicitBinderRig ec) domVal) else (((Elab_dMeta.v_rigOfQty false) isTypeDom) qty))), dtb__1250, dtb__1253)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType (((Core_dTerm.v_levelMax dtb__1251) dtb__1254))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1255 }))
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1324 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut8 = fn in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EVar (dtb__1258, dtb__1259) -> (if (dtb__1258 = "->") then (let nd_uscrut11 = args in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1260, dtb__1261) -> (match dtb__1261 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1262, dtb__1263) -> (match dtb__1263 with
  | B_dData_dList.C_List_Nil -> ((((((((((v_inferPiFuel (fuel - 1)) globals) ctx) ec) "_") false) B_dData_dMaybe.C_Maybe_Nothing) dtb__1260) dtb__1262) sp)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_InvalidArrowType)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_InvalidArrowType)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_InvalidArrowType)
)) else (if (dtb__1258 = "Type") then (let nd_uscrut11 = args in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1264, dtb__1265) -> (match dtb__1264 with
  | Frontend_dAst.C_Expr_EInt (dtb__1266, dtb__1267) -> (match dtb__1265 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1266 < 0) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1267)) Base_dDiagnostics_dTc.C_TcErr_UniverseLevelNonNegative) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TType ((Core_dTerm.v_levelOfInt dtb__1266))); B_dData_dTuple.f_Tuple3_t3_u1 = (Core_dTerm.C_Value_VType ((Core_dTerm.v_levelSucc (Core_dTerm.v_levelOfInt dtb__1266)))); B_dData_dTuple.f_Tuple3_t3_u2 = ec })))
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1259)) Base_dDiagnostics_dTc.C_TcErr_TypeLevelArg)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1259)) Base_dDiagnostics_dTc.C_TcErr_TypeLevelArg)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1259)) Base_dDiagnostics_dTc.C_TcErr_TypeLevelArg)
)) else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1268, dtb__1269) -> (if (Elab_dTerm_dSupport.v_isFieldSelectorName dtb__1268) then ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint) else (if (Frontend_dReserved.v_isOverCtorName dtb__1268) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1269)) B_dData_dMaybe.C_Maybe_Nothing) (Frontend_dReserved.v_overCtorShort dtb__1268)) (Frontend_dReserved.v_overCtorTargets dtb__1268))) (fun (t : string) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1269))) args) sp) hint))) else (match ((Elab_dTypes.v_ctxLookup dtb__1268) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1270) -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) dtb__1268) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1271) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__1271))) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1272; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1273; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1274 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((Elab_dMeta.v_ctorAppTermEc dtb__1274) (Core_dTerm.C_Term_TGlobal (dtb__1268))) dtb__1272); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1273; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1274 }))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup dtb__1268) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1275) -> (if (((v_skipArithSpecForHint ec) dtb__1268) hint) then ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1275)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1276; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1277; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1278 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((Elab_dMeta.v_ctorAppTermEc dtb__1278) (Core_dTerm.C_Term_TGlobal (dtb__1268))) dtb__1276); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1277; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1278 }))
  | _ -> failwith "DT: impossible branch"
))) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1268) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1279) -> (Base_dDiag.C_Check_OkC (dtb__1279))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1275)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1280; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1281; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1282 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((Elab_dMeta.v_ctorAppTermEc dtb__1282) (Core_dTerm.C_Term_TGlobal (dtb__1268))) dtb__1280); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1281; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1282 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1268) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1283) -> (Base_dDiag.C_Check_OkC (dtb__1283))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__1269)) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__1268))) dtb__1268)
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
  | Frontend_dAst.C_Expr_EVar (dtb__1284, dtb__1285) -> (if (Elab_dTerm_dSupport.v_isFieldSelectorName dtb__1284) then ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint) else (if (Frontend_dReserved.v_isOverCtorName dtb__1284) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1285)) B_dData_dMaybe.C_Maybe_Nothing) (Frontend_dReserved.v_overCtorShort dtb__1284)) (Frontend_dReserved.v_overCtorTargets dtb__1284))) (fun (t : string) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1285))) args) sp) hint))) else (match ((Elab_dTypes.v_ctxLookup dtb__1284) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1286) -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) dtb__1284) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1287) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__1287))) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1288; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1289; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1290 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((Elab_dMeta.v_ctorAppTermEc dtb__1290) (Core_dTerm.C_Term_TGlobal (dtb__1284))) dtb__1288); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1289; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1290 }))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup dtb__1284) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1291) -> (if (((v_skipArithSpecForHint ec) dtb__1284) hint) then ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1291)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1292; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1293; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1294 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((Elab_dMeta.v_ctorAppTermEc dtb__1294) (Core_dTerm.C_Term_TGlobal (dtb__1284))) dtb__1292); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1293; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1294 }))
  | _ -> failwith "DT: impossible branch"
))) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1284) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1295) -> (Base_dDiag.C_Check_OkC (dtb__1295))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1291)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1296; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1297; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1298 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((Elab_dMeta.v_ctorAppTermEc dtb__1298) (Core_dTerm.C_Term_TGlobal (dtb__1284))) dtb__1296); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1297; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1298 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1284) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1299) -> (Base_dDiag.C_Check_OkC (dtb__1299))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__1285)) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__1284))) dtb__1284)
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
# 1397 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppGeneralFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1300, dtb__1301) -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1300) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1302) -> (Base_dDiag.C_Check_OkC (dtb__1302))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
)))
# 1412 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppGeneralGoFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) fn)) (fun (pf : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pf with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1303; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1304; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1305 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) dtb__1305) dtb__1304) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1306; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1307; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1308 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((Elab_dMeta.v_ctorAppTermEc dtb__1308) dtb__1303) dtb__1306); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1307; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1308 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 1428 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferArgsFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((((v_inferArgsGo 64) globals) ctx) ec) ty) args) sp) hint)))
# 1593 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferArgsGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let forced = ((Elab_dTypes.v_forceVal ec) ty) in (match forced with
  | Core_dTerm.C_Value_VPi (dtb__1309, dtb__1310, dtb__1311, dtb__1312, dtb__1313) -> (if dtb__1310 then (if ((Elab_dDict.v_isDictDomain ec) dtb__1312) then (if ((Elab_dDict.v_dictArgUnsolvedMeta ec) dtb__1312) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec) dtb__1312) dtb__1313) args) sp) hint) else ((Base_dCommon.v_bind (((((((v_constrainDictDomFuel (fuel - 1)) globals) ec) ctx) dtb__1312) args) sp)) (fun (ec0 : Elab_dTypes.t_Ec) -> (let nd_uscrut15 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec0) ((Elab_dTypes.v_forceVal ec0) dtb__1312)) sp) in (match nd_uscrut15 with
  | Base_dDiag.C_Check_ErrC (dtb__1314) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec0)) ((Elab_dTypes.v_forceVal ec0) dtb__1312)) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec0) dtb__1312) dtb__1313) args) sp) hint) else (if ((Elab_dDict.v_isRigidDictArg ec0) ((Elab_dTypes.v_forceVal ec0) dtb__1312)) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec0) dtb__1312) dtb__1313) args) sp) hint) else (Base_dDiag.C_Check_ErrC (dtb__1314))))
  | Base_dDiag.C_Check_OkC (dtb__1315) -> (match dtb__1315 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1316; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1317 } -> (let ty2 = ((Core_dEval.v_applyClosure dtb__1313) ((Elab_dTypes.v_evalCtx ctx) dtb__1316)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1317) ty2) args) sp) hint)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1318; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1319; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1320 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1316; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, dtb__1318)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1319; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1320 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))) else (if ((Elab_dDict.v_isMemberDomain ec) dtb__1312) then (match ((((Elab_dDict.v_memberLookup 64) (Elab_dTypes.v_ctxDepth ctx)) ec) dtb__1312) with
  | Elab_dDict.C_MemberLookup_MemberFound (dtb__1321, dtb__1322) -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1322) ((Core_dEval.v_applyClosure dtb__1313) dtb__1321)) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1323; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1324; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1325 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Core_dEval.v_quote (Elab_dTypes.v_ctxDepth ctx)) dtb__1321); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1323)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1324; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1325 }))
  | _ -> failwith "DT: impossible branch"
)))
  | Elab_dDict.C_MemberLookup_MemberAbsent -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_NoInstanceFound ("row membership"))) "row membership")
  | Elab_dDict.C_MemberLookup_MemberAmbiguous (dtb__1326) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1327; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1328 } -> (let ec2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1328) Elab_dTypes.C_ConstraintKind_CkRow) m) dtb__1312) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ec2) ((Core_dEval.v_applyClosure dtb__1313) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__1327))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1329; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1330; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1331 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1327; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1329)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1330; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1331 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | Elab_dDict.C_MemberLookup_MemberStuck -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1332; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1333 } -> (let ec2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1333) Elab_dTypes.C_ConstraintKind_CkRow) m) dtb__1312) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ec2) ((Core_dEval.v_applyClosure dtb__1313) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__1332))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1334; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1335; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1336 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1332; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }, dtb__1334)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1335; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1336 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) else (if (((Elab_dMeta.v_isImplicitDomain ctx) ec) dtb__1312) then (if ((Elab_dMeta.v_isStringImplicitDomain ec) dtb__1312) then (match args with
  | B_dData_dList.C_List__x58__x58_ (dtb__1337, dtb__1338) -> (match (v_instArgOperand dtb__1337) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1339) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1339) dtb__1312)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1340; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1341 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1341) ((Core_dEval.v_applyClosure dtb__1313) ((Elab_dTypes.v_evalCtx ctx) dtb__1340))) dtb__1338) sp) hint)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1342; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1343; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1344 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1340; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1311 }, dtb__1342)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1343; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1344 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1345; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1346 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1346) ((Core_dEval.v_applyClosure dtb__1313) ((Elab_dTypes.v_evalCtx ctx) dtb__1345))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1347; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1348; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1349 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1345; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1311 }, dtb__1347)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1348; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1349 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1350; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1351 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1351) ((Core_dEval.v_applyClosure dtb__1313) ((Elab_dTypes.v_evalCtx ctx) dtb__1350))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1352; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1353; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1354 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1350; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1311 }, dtb__1352)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1353; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1354 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1355; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1356 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1356) ((Core_dEval.v_applyClosure dtb__1313) ((Elab_dTypes.v_evalCtx ctx) dtb__1355))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1357; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1358; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1359 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1355; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1311 }, dtb__1357)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1358; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1359 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)) else ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_ImplicitParamKind)))) else (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | B_dData_dList.C_List__x58__x58_ (dtb__1360, dtb__1361) -> (let ec0 = (match hint with
  | B_dData_dMaybe.C_Maybe_Nothing -> ec
  | B_dData_dMaybe.C_Maybe_Just (dtb__1367) -> (if (((((v_remainingExplicitPis 64) ctx) ec) forced) = (B_dData_dList.v_length args)) then (match ((((v_tryUseHint ctx) dtb__1367) ec) forced) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ec
  | B_dData_dMaybe.C_Maybe_Just (dtb__1368) -> dtb__1368
  | _ -> failwith "DT: impossible branch"
) else ec)
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain ec0) sp) dtb__1309) dtb__1311) dtb__1312)) (fun (argRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind (((v_expandArgListLit ec0) dtb__1312) dtb__1360)) (fun (a2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec0) a2) dtb__1312)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1362; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1363 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1363) ((Core_dEval.v_applyClosure dtb__1313) ((Elab_dTypes.v_evalCtx ctx) dtb__1362))) dtb__1361) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1364; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1365; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1366 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1362; B_dData_dTuple.f_Tuple2_t2_u1 = argRig }, dtb__1364)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1365; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1366 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = forced; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | B_dData_dList.C_List__x58__x58_ (dtb__1369, dtb__1370) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_exprSpan dtb__1369)) Base_dDiagnostics_dTc.C_TcErr_TooManyArgs)
  | _ -> failwith "DT: impossible branch"
)
))))
# 1733 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_deferDictBinderFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1371; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1372 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ((((((Elab_dTypes.v_ecAddConstraint dtb__1372) Elab_dTypes.C_ConstraintKind_CkDict) m) ((Elab_dTypes.v_forceVal dtb__1372) dom)) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx))) ((Core_dEval.v_applyClosure clo) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__1371))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1373; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1374; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1375 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1371; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, dtb__1373)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1374; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1375 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
# 1751 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_constrainDictDomFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (dom : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dDict.v_dictClassArg ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ec))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1376) -> (match ((Elab_dDict.v_dictArgKind ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ec))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1377) -> (let nd_uscrut11 = dtb__1376 in (match nd_uscrut11 with
  | Core_dTerm.C_Value_VMeta (dtb__1378, dtb__1379) -> (match dtb__1379 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1376) dtb__1377) args) sp)) (fun (ecProbe : Elab_dTypes.t_Ec) -> (match ((Core_dTerm.v_metaLookup dtb__1378) (Elab_dTypes.v_ecSolTbl ecProbe)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1380) -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) dtb__1378) B_dData_dList.C_List_Nil) dtb__1380) with
  | Base_dDiag.C_Check_OkC (dtb__1381) -> (Base_dDiag.C_Check_OkC (((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__1381))))
  | Base_dDiag.C_Check_ErrC (dtb__1382) -> (Base_dDiag.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1376) dtb__1377) args) sp)
)
  | _ -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1376) dtb__1377) args) sp)
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1779 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_constrainDictDomGoKFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (argTy : Core_dTerm.t_Value) (argKind : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (ec))
  | B_dData_dList.C_List__x58__x58_ (dtb__1383, dtb__1384) -> (let nd_uscrut11 = (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1383) in (match nd_uscrut11 with
  | Base_dDiag.C_Check_OkC (dtb__1385) -> (match dtb__1385 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1386; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1387; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1388 } -> (let forced = ((Elab_dTypes.v_forceVal dtb__1388) dtb__1387) in (if (Core_dTerm.v_isTypeValue forced) then ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1388) ctx) argTy) argKind) dtb__1384) sp) else (if (((((Elab_dDict.v_argHeadMatchesKind globals) dtb__1388) ctx) forced) argKind) then (match ((((Elab_dMeta.v_convEc dtb__1388) (Elab_dTypes.v_ctxDepth ctx)) argTy) (Elab_dDict.v_neutralHeadOrSelf forced)) with
  | Base_dDiag.C_Check_OkC (dtb__1389) -> (Base_dDiag.C_Check_OkC (dtb__1389))
  | Base_dDiag.C_Check_ErrC (dtb__1390) -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1388) ctx) argTy) argKind) dtb__1384) sp)
  | _ -> failwith "DT: impossible branch"
) else ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1388) ctx) argTy) argKind) dtb__1384) sp))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__1391) -> (Base_dDiag.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1908 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithCheckFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((v_arithOpNameOf ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1392) -> ((((((((v_specializeArithCheckOpFuel (fuel - 1)) globals) ctx) ec) dtb__1392) args) expected) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))
# 1918 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithCheckOpFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut8 = args in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1393, dtb__1394) -> (match dtb__1394 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1395, dtb__1396) -> (match dtb__1396 with
  | B_dData_dList.C_List_Nil -> (if ((v_isNatTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1393) v_natTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1397; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1398 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1398) dtb__1395) v_natTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1399; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1400 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_natApp2 op) dtb__1397) dtb__1399); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1400 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if ((v_isIntTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1393) v_intTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1401; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1402 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1402) dtb__1395) v_intTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1403; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1404 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_intApp2 op) dtb__1401) dtb__1403); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1404 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if ((v_isFloatTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1393) v_floatTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1405; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1406 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1406) dtb__1395) v_floatTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1407; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1408 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatApp2 op) dtb__1405) dtb__1407); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1408 }))))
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
# 1964 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((v_arithOpNameOf ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1409) -> (((((((v_specializeArithAppOpFuel (fuel - 1)) globals) ctx) ec) dtb__1409) args) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))
# 1974 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithAppOpFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1410, dtb__1411) -> (match dtb__1411 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1412, dtb__1413) -> (match dtb__1413 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1410)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1414; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1415; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1416 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1416) dtb__1412)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1417; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1418; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1419 } -> (if (if ((v_isNatTy dtb__1419) dtb__1415) then ((v_isNatTy dtb__1419) dtb__1418) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((v_natApp2 op) dtb__1414) dtb__1417); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1419 })))) else (if (if ((v_isIntTy dtb__1419) dtb__1415) then ((v_isIntTy dtb__1419) dtb__1418) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((v_intApp2 op) dtb__1414) dtb__1417); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1419 })))) else (if (if ((v_isFloatTy dtb__1419) dtb__1415) then ((v_isFloatTy dtb__1419) dtb__1418) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((v_floatApp2 op) dtb__1414) dtb__1417); B_dData_dTuple.f_Tuple3_t3_u1 = v_floatTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1419 })))) else (if (if ((v_isNatTy dtb__1419) dtb__1415) then ((v_isIntTy dtb__1419) dtb__1418) else false) then (match (v_isEIntExpr dtb__1412) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1420) -> ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_exprSpan dtb__1412)) dtb__1420)) (fun (bNat : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((v_natApp2 op) dtb__1414) bNat); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1419 }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((v_intApp2 op) (v_natToIntTerm dtb__1414)) dtb__1417); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1419 }))))
  | _ -> failwith "DT: impossible branch"
) else (if (if ((v_isIntTy dtb__1419) dtb__1415) then ((v_isNatTy dtb__1419) dtb__1418) else false) then (match (v_isEIntExpr dtb__1410) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1421) -> ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_exprSpan dtb__1410)) dtb__1421)) (fun (aNat : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((v_natApp2 op) aNat) dtb__1417); B_dData_dTuple.f_Tuple3_t3_u1 = v_natTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1419 }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((v_intApp2 op) dtb__1414) (v_natToIntTerm dtb__1417)); B_dData_dTuple.f_Tuple3_t3_u1 = v_intTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1419 }))))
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
# 2014 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1422) -> (let simpleComp = (let nd_uscrut8 = (v_handleOperand expr) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1429) -> (match dtb__1429 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1430; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1431; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1432 } -> (v_isSimpleComp dtb__1430)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let firstCall = (if simpleComp then ((((v_handleCallExpr globals) ec) expr) (Frontend_dAst.v_exprRef expr)) else ((((v_handleCallExprAt globals) ec) expr) (Frontend_dAst.v_exprRef expr))) in (let thirdCall = (if simpleComp then ((((v_handleCallExprAt globals) ec) expr) (Frontend_dAst.v_exprRef expr)) else ((((v_handleCallExpr globals) ec) expr) (Frontend_dAst.v_exprRef expr))) in ((Base_dCommon.v_bind firstCall) (fun (callExpr : Frontend_dAst.t_Expr) -> (match ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr) expected) with
  | Base_dDiag.C_Check_OkC (dtb__1423) -> (Base_dDiag.C_Check_OkC (dtb__1423))
  | Base_dDiag.C_Check_ErrC (dtb__1424) -> ((Base_dCommon.v_bind ((((v_handleCallExprAtHole globals) ec) expr) (Frontend_dAst.v_exprRef expr))) (fun (callExpr2 : Frontend_dAst.t_Expr) -> (match ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr2) expected) with
  | Base_dDiag.C_Check_OkC (dtb__1425) -> (Base_dDiag.C_Check_OkC (dtb__1425))
  | Base_dDiag.C_Check_ErrC (dtb__1426) -> ((Base_dCommon.v_bind thirdCall) (fun (callExpr3 : Frontend_dAst.t_Expr) -> (match ((Base_dObs.v_obsCheck "vuna.elab.term.retry-third") (fun (_u : int) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr3) expected))) with
  | Base_dDiag.C_Check_OkC (dtb__1427) -> (Base_dDiag.C_Check_OkC (dtb__1427))
  | Base_dDiag.C_Check_ErrC (dtb__1428) -> (Base_dDiag.C_Check_ErrC (dtb__1424))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_performOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1433) -> ((Base_dObs.v_obsCheck "vuna.elab.term.infer") (fun (_u : int) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1434) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_listLitElems expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1435) -> ((Base_dCommon.v_bind ((((v_expandListLit ec) ((v_listLitFamily ec) ((Elab_dTypes.v_forceVal ec) expected))) dtb__1435) (Frontend_dAst.v_exprSpan expr))) (fun (e2 : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) e2) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dObs.v_obsDefCheckAt 3) "vuna.elab.term.core") (v_exprFormName expr)) (fun (_u : int) -> ((((((v_checkEFuelNoRow fuel) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 2094 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRow = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (v_doMarkerHead expr) then (match (v_decodeDoBlock expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1436) -> ((Base_dCommon.v_bind ((((((v_checkDoBlockFuel (fuel - 1)) globals) ctx) ec) dtb__1436) expected)) (fun (r : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1437) -> (Base_dDiag.C_Check_OkC (dtb__1437))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) (v_doChainFallback dtb__1436)) expected)
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
) else ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) expr) expected))))
# 2175 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRowPlain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((v_checkEFuelNoRowPlainGo fuel) globals) ctx) ec) expr) expected)))
# 2179 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRowPlainGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = expr in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EInterp (dtb__1438, dtb__1439) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EDo (dtb__1440, dtb__1441) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1442, dtb__1443, dtb__1444) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ERecord (dtb__1445, dtb__1446, dtb__1447) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EField (dtb__1448, dtb__1449, dtb__1450) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ELet (dtb__1451, dtb__1452, dtb__1453, dtb__1454) -> (((((((((v_checkLetFuel (fuel - 1)) globals) ctx) ec) dtb__1451) dtb__1452) dtb__1453) expected) (Frontend_dAst.v_nodeRefSpan dtb__1454))
  | Frontend_dAst.C_Expr_ECase (dtb__1455, dtb__1456, dtb__1457) -> ((((((((v_checkCaseFuel (fuel - 1)) globals) ctx) ec) dtb__1455) (v_altsToPairs dtb__1456)) expected) (Frontend_dAst.v_nodeRefSpan dtb__1457))
  | Frontend_dAst.C_Expr_EIf (dtb__1458, dtb__1459, dtb__1460, dtb__1461) -> ((Base_dCommon.v_bind ((((((v_checkCondBoolFuel (fuel - 1)) globals) ctx) ec) dtb__1458) (Frontend_dAst.v_nodeRefSpan dtb__1461))) (fun (pc : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1462; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1463 } -> (let attempt = ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1463) dtb__1459) expected)) (fun (pt : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pt with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1468; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1469 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1469) dtb__1460) expected)) (fun (pe : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pe with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1470; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1471 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (dtb__1462, dtb__1468, dtb__1470)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1471 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) in (match attempt with
  | Base_dDiag.C_Check_OkC (dtb__1464) -> (Base_dDiag.C_Check_OkC (dtb__1464))
  | Base_dDiag.C_Check_ErrC (dtb__1465) -> (match ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) dtb__1463) expr) expected) with
  | Base_dDiag.C_Check_OkC (dtb__1466) -> (Base_dDiag.C_Check_OkC (dtb__1466))
  | Base_dDiag.C_Check_ErrC (dtb__1467) -> (Base_dDiag.C_Check_ErrC (dtb__1465))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_EPi (dtb__1472, dtb__1473, dtb__1474, dtb__1475, dtb__1476, dtb__1477) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EApp (dtb__1478, dtb__1479, dtb__1480) -> (match dtb__1478 with
  | Frontend_dAst.C_Expr_EVar (dtb__1481, dtb__1482) -> (if (dtb__1481 = "->") then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (if (dtb__1481 = "Type") then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (match dtb__1479 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1483, dtb__1484) -> (match dtb__1484 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1485, dtb__1486) -> (match dtb__1486 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut19 = (Frontend_dReserved.v_classify dtb__1481) in (match nd_uscrut19 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1487) -> (match dtb__1487 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1480)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsAscribe -> ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1485)) (fun (pt : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pt with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1488; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1489; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1490 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1490) dtb__1483) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__1488))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1481, dtb__1482))) (B_dData_dList.C_List__x58__x58_ (dtb__1483, (B_dData_dList.C_List__x58__x58_ (dtb__1485, B_dData_dList.C_List_Nil))))) expected) (Frontend_dAst.v_nodeRefSpan dtb__1480))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1481, dtb__1482))) (B_dData_dList.C_List__x58__x58_ (dtb__1483, (B_dData_dList.C_List__x58__x58_ (dtb__1485, B_dData_dList.C_List_Nil))))) expected) (Frontend_dAst.v_nodeRefSpan dtb__1480))
))
  | _ -> (let nd_uscrut18 = (Frontend_dReserved.v_classify dtb__1481) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1491) -> (match dtb__1491 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1480)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1481, dtb__1482))) dtb__1479) expected) (Frontend_dAst.v_nodeRefSpan dtb__1480))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1481, dtb__1482))) dtb__1479) expected) (Frontend_dAst.v_nodeRefSpan dtb__1480))
))
)
  | _ -> (let nd_uscrut15 = (Frontend_dReserved.v_classify dtb__1481) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1492) -> (match dtb__1492 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1480)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1481, dtb__1482))) dtb__1479) expected) (Frontend_dAst.v_nodeRefSpan dtb__1480))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1481, dtb__1482))) dtb__1479) expected) (Frontend_dAst.v_nodeRefSpan dtb__1480))
))
)
  | _ -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__1481) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1493) -> (match dtb__1493 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1480)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1481, dtb__1482))) dtb__1479) expected) (Frontend_dAst.v_nodeRefSpan dtb__1480))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1481, dtb__1482))) dtb__1479) expected) (Frontend_dAst.v_nodeRefSpan dtb__1480))
))
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) dtb__1478) dtb__1479) expected) (Frontend_dAst.v_nodeRefSpan dtb__1480))
)
  | Frontend_dAst.C_Expr_ELam (dtb__1494, dtb__1495, dtb__1496) -> ((((((((v_checkLamFuel (fuel - 1)) globals) ctx) ec) dtb__1494) dtb__1495) expected) (Frontend_dAst.v_nodeRefSpan dtb__1496))
  | Frontend_dAst.C_Expr_EFloat (dtb__1497, dtb__1498) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1499) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1500) -> (match dtb__1500 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1501; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1502 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1502) dtb__1501) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1503, dtb__1504, dtb__1505) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1506) -> (match dtb__1506 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1507; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1508 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1508) dtb__1507) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1509) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1510) -> (match dtb__1510 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1511; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1512 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1512) dtb__1511) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1513) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1514) -> (match dtb__1514 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1515; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1516 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1516) dtb__1515) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1517) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1518) -> (match dtb__1518 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1519; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1520 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1520) dtb__1519) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1521) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1522) -> (match dtb__1522 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1523; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1524 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1524) dtb__1523) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1525, dtb__1526, dtb__1527, dtb__1528, dtb__1529) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1530) -> (match dtb__1530 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1531; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1532 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1532) dtb__1531) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1533, dtb__1534) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1535) -> (match dtb__1535 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1536; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1537 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1537) dtb__1536) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1538, dtb__1539) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1540) -> (match dtb__1540 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1541; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1542 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1542) dtb__1541) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1543, dtb__1544) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1545) -> (match dtb__1545 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1546; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1547 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1547) dtb__1546) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1548) -> (match dtb__1548 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1549, dtb__1550) -> (match dtb__1550 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1549 = Base_dIntrinsics.v_floatTypeName) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TFloat (dtb__1497)); B_dData_dTuple.f_Tuple2_t2_u1 = ec })) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1551) -> (match dtb__1551 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1552; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1553 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1553) dtb__1552) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1554) -> (match dtb__1554 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1555; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1556 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1556) dtb__1555) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1557) -> (match dtb__1557 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1558; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1559 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1559) dtb__1558) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1560, dtb__1561, dtb__1562) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1563) -> (match dtb__1563 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1564; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1565 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1565) dtb__1564) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1566, dtb__1567, dtb__1568, dtb__1569, dtb__1570) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1571) -> (match dtb__1571 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1572; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1573 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1573) dtb__1572) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1574) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1575) -> (match dtb__1575 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1576; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1577 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1577) dtb__1576) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1578, dtb__1579) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EStr (dtb__1580, dtb__1581) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1582) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1583) -> (match dtb__1583 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1584; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1585 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1585) dtb__1584) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1586, dtb__1587, dtb__1588) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1589) -> (match dtb__1589 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1590; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1591 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1591) dtb__1590) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1592) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1593) -> (match dtb__1593 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1594; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1595 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1595) dtb__1594) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1596) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1597) -> (match dtb__1597 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1598; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1599 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1599) dtb__1598) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1600) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1601) -> (match dtb__1601 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1602; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1603 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1603) dtb__1602) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1604) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1605) -> (match dtb__1605 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1606; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1607 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1607) dtb__1606) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1608, dtb__1609, dtb__1610, dtb__1611, dtb__1612) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1613) -> (match dtb__1613 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1614; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1615 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1615) dtb__1614) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1616, dtb__1617) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1618) -> (match dtb__1618 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1619; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1620 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1620) dtb__1619) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1621, dtb__1622) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1623) -> (match dtb__1623 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1624; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1625 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1625) dtb__1624) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1626, dtb__1627) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1628) -> (match dtb__1628 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1629; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1630 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1630) dtb__1629) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1631) -> (match dtb__1631 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1632, dtb__1633) -> (match dtb__1633 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1632 = Base_dIntrinsics.v_strTypeName) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TStr (dtb__1580)); B_dData_dTuple.f_Tuple2_t2_u1 = ec })) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1634) -> (match dtb__1634 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1635; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1636 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1636) dtb__1635) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1637) -> (match dtb__1637 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1638; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1639 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1639) dtb__1638) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1640) -> (match dtb__1640 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1641; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1642 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1642) dtb__1641) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1643, dtb__1644, dtb__1645) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1646) -> (match dtb__1646 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1647; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1648 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1648) dtb__1647) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1649, dtb__1650, dtb__1651, dtb__1652, dtb__1653) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1654) -> (match dtb__1654 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1655; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1656 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1656) dtb__1655) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1657) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1581)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1658) -> (match dtb__1658 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1659; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1660 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1660) dtb__1659) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1661, dtb__1662) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EInt (dtb__1663, dtb__1664) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1665) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1666) -> (match dtb__1666 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1667; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1668 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1668) dtb__1667) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1669, dtb__1670, dtb__1671) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1672) -> (match dtb__1672 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1673; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1674 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1674) dtb__1673) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1675) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1676) -> (match dtb__1676 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1677; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1678 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1678) dtb__1677) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1679) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1680) -> (match dtb__1680 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1681; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1682 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1682) dtb__1681) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1683) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1684) -> (match dtb__1684 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1685; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1686 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1686) dtb__1685) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1687) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1688) -> (match dtb__1688 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1689; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1690 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1690) dtb__1689) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1691, dtb__1692, dtb__1693, dtb__1694, dtb__1695) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1696) -> (match dtb__1696 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1697; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1698 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1698) dtb__1697) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1699, dtb__1700) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1701) -> (match dtb__1701 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1702; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1703 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1703) dtb__1702) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1704, dtb__1705) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1706) -> (match dtb__1706 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1707; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1708 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1708) dtb__1707) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1709, dtb__1710) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1711) -> (match dtb__1711 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1712; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1713 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1713) dtb__1712) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1714) -> (match dtb__1714 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1715, dtb__1716) -> (match dtb__1716 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1715 = Base_dIntrinsics.v_natTypeName) then ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_nodeRefSpan dtb__1664)) dtb__1663)) (fun (t : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = t; B_dData_dTuple.f_Tuple2_t2_u1 = ec })))) else (if (dtb__1715 = Base_dIntrinsics.v_intTypeName) then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1717) -> (match dtb__1717 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1718; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1719 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1719) dtb__1718) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1720) -> (match dtb__1720 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1721; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1722 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1722) dtb__1721) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1723) -> (match dtb__1723 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1724; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1725 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1725) dtb__1724) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1726, dtb__1727, dtb__1728) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1729) -> (match dtb__1729 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1730; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1731 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1731) dtb__1730) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1732, dtb__1733, dtb__1734, dtb__1735, dtb__1736) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1737) -> (match dtb__1737 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1738; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1739 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1739) dtb__1738) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1740) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1664)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1741) -> (match dtb__1741 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1742; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1743 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1743) dtb__1742) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1744, dtb__1745) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__1746, dtb__1747) -> (if (Frontend_dReserved.v_isHoleName dtb__1746) then (let pmeta = (((((Elab_dMetaSpans.v_newHoleMeta ctx) ec) (Frontend_dAst.v_nodeRefSpan dtb__1747)) expected) (Frontend_dReserved.v_holeNameOf dtb__1746)) in (match pmeta with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1748; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1749 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1748; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1749 }))
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = (Frontend_dReserved.v_classify dtb__1746) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1750) -> (match dtb__1750 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1751, dtb__1752) -> ((Base_dCommon.v_bind (((((((v_resolveOverValueTarget globals) ctx) ec) dtb__1751) dtb__1752) expected) (Frontend_dAst.v_nodeRefSpan dtb__1747))) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1747))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1747))))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__1753, dtb__1754) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1747)) (B_dData_dMaybe.C_Maybe_Just (expected))) dtb__1753) dtb__1754)) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1747))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1747))))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1746, dtb__1747))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1747))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1746, dtb__1747))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1747))
)))
  | _ -> failwith "DT: impossible branch"
))))
# 2461 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((Elab_dTerm_dSupport.v_checkBindingSigs rec_u) binds)) (fun (_u : int) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (fuel - 1)) ec) binds)) (fun (binds2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx) ec) binds2) body) rec_u) expected) sp)))))))
# 2614 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((Elab_dTerm_dSupport.v_checkBindingSigs rec_u) binds)) (fun (_u : int) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (fuel - 1)) ec) binds)) (fun (binds2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx) ec) binds2) body) rec_u) sp)))))))
# 2624 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetGoFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : bool) (mc7 : Core_dTerm.t_Value) (mc8 : Base_dSource.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1755, dtb__1756) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((((((v_checkLetOneFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1755) dtb__1756) mc5) mc6) mc7) mc8))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc7))
  | _ -> failwith "DT: impossible branch"
))
# 2633 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetOneFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bnd : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (B_dData_dTuple_dOps.v_firstOf bnd) with
  | Frontend_dAst.C_Pat_PVar (dtb__1757, dtb__1758) -> (let value = (B_dData_dTuple_dOps.v_secondOf bnd) in ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1759; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1760; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1761 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1760) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1757) dtb__1760) ctx) in ((Base_dCommon.v_bind (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx2) dtb__1761) rest) body) rec_u) expected) sp)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1762; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1763 } -> (let bodyTerm2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1763) ctx) rig) dtb__1760) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1762) else dtb__1762) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (dtb__1757, rig, B_dData_dMaybe.C_Maybe_Nothing, ((Base_dSource.v_spanAtName dtb__1757) (Frontend_dAst.v_nodeRefSpan dtb__1758)), bodyTerm2)), dtb__1759, Core_dTerm.C_Rig_Rig1)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1763 })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Pat_PWild (dtb__1764) -> (let value = (B_dData_dTuple_dOps.v_secondOf bnd) in ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1765; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1766; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1767 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1766) in ((Base_dCommon.v_bind (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx) dtb__1767) rest) body) rec_u) expected) sp)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1768; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1769 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam ("_", rig, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.v_nodeRefSpan dtb__1764), (((Core_dTerm.v_shift 0) 1) dtb__1768))), dtb__1765, Core_dTerm.C_Rig_Rig1)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1769 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Pat_PAs (dtb__1770, dtb__1771, dtb__1772) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PCon (dtb__1773, dtb__1774, dtb__1775) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PInt (dtb__1776, dtb__1777) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PStr (dtb__1778, dtb__1779) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PRecord (dtb__1780, dtb__1781, dtb__1782) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dTuple_dOps.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dTuple_dOps.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dTuple_dOps.v_firstOf bnd)))))) expected)
  | _ -> failwith "DT: impossible branch"
)))
# 2685 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetGoFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut8 = binds in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1783, dtb__1784) -> (match dtb__1783 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1785; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1786 } -> (match dtb__1785 with
  | Frontend_dAst.C_Pat_PVar (dtb__1787, dtb__1788) -> (((((((((((v_inferLetBoundFuel (fuel - 1)) globals) ctx) ec) dtb__1787) dtb__1786) dtb__1784) body) rec_u) ((Base_dSource.v_spanAtName dtb__1787) (Frontend_dAst.v_nodeRefSpan dtb__1788))) sp)
  | Frontend_dAst.C_Pat_PWild (dtb__1789) -> ((((((((((v_inferLetIgnoredFuel (fuel - 1)) globals) ctx) ec) dtb__1786) dtb__1784) body) rec_u) (Frontend_dAst.v_nodeRefSpan dtb__1789)) sp)
  | Frontend_dAst.C_Pat_PAs (dtb__1790, dtb__1791, dtb__1792) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1786, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1785; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1784), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1785)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1785)))))
  | Frontend_dAst.C_Pat_PCon (dtb__1793, dtb__1794, dtb__1795) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1786, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1785; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1784), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1785)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1785)))))
  | Frontend_dAst.C_Pat_PInt (dtb__1796, dtb__1797) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1786, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1785; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1784), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1785)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1785)))))
  | Frontend_dAst.C_Pat_PStr (dtb__1798, dtb__1799) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1786, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1785; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1784), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1785)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1785)))))
  | Frontend_dAst.C_Pat_PRecord (dtb__1800, dtb__1801, dtb__1802) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1786, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1785; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1784), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1785)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1785)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) body)
  | _ -> failwith "DT: impossible branch"
))))
# 2703 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetBoundFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (value : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (binderSp : Base_dSource.t_Span) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1803; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1804; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1805 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1804) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) dtb__1804) ctx) in ((Base_dCommon.v_bind ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx2) dtb__1805) rest) body) rec_u) sp)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1806; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1807; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1808 } -> (let bodyTerm2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1808) ctx) rig) dtb__1804) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1806) else dtb__1806) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, bodyTerm2)), dtb__1803, Core_dTerm.C_Rig_Rig1)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1807; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1808 })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
# 2725 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetIgnoredFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (value : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (binderSp : Base_dSource.t_Span) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pv with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1809; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1810; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1811 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1810) in ((Base_dCommon.v_bind ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx) dtb__1811) rest) body) rec_u) sp)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1812; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1813; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1814 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam ("_", rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, (((Core_dTerm.v_shift 0) 1) dtb__1812))), dtb__1809, Core_dTerm.C_Rig_Rig1)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1813; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1814 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 2831 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelHint = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1815) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_performOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1816) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1817) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match expr with
  | Frontend_dAst.C_Expr_EApp (dtb__1818, dtb__1819, dtb__1820) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) dtb__1818) dtb__1819) (Frontend_dAst.v_nodeRefSpan dtb__1820)) (B_dData_dMaybe.C_Maybe_Just (expected)))
  | _ -> (((((v_inferEFuel fuel) globals) ctx) ec) expr)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 3117 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkByInferFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = ((((((v_inferEFuelHint (fuel - 1)) globals) ctx) ec) expr) expected) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_OkC (dtb__1821) -> (match dtb__1821 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1822; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1823; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1824 } -> (match ((((v_coerceTerm dtb__1824) expected) dtb__1823) dtb__1822) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1825) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1825; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__1824) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__1824) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__1823) with
  | Base_dDiag.C_Check_ErrC (dtb__1826) -> (match ((((((v_tryEffLift ctx) globals) dtb__1824) expected) dtb__1823) dtb__1822) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1827) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1827); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) (B_dData_dTuple_dOps.v_secondOf dtb__1827)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_unhandledEffectLabel dtb__1824) expected) dtb__1823) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1828) -> ((Base_dDiag.v_onErrDiag (fun (d : Base_dDiag.t_Diagnostic) -> ((Elab_dTerm_dSupport.v_withEffectLabels dtb__1828) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldEffect (("actual: " ^ (Core_dEval.v_showValue dtb__1823))))) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldEffect (("expected: " ^ (Core_dEval.v_showValue expected))))) d))))) (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dDiagnostics_dTc.C_TcErr_UnhandledEffects ((v_joinEffectLabels dtb__1828)))) (v_joinEffectLabels dtb__1828)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_exprSpan expr)) dtb__1826)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb__1829) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1822; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__1829) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__1830) -> (Base_dDiag.C_Check_ErrC (dtb__1830))
  | _ -> failwith "DT: impossible branch"
))))
# 3138 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLamFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (string, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dSource.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1831, dtb__1832) -> (match dtb__1831 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1833; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1834 } -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (let forced = ((Elab_dTypes.v_forceVal mc3) mc6) in (let nd_uscrut16 = forced in (match nd_uscrut16 with
  | Core_dTerm.C_Value_VFloat (dtb__1835) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VIf (dtb__1836, dtb__1837, dtb__1838) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VBool (dtb__1839) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VStr (dtb__1840) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VNat (dtb__1841) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VInt (dtb__1842) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VProj (dtb__1843, dtb__1844, dtb__1845, dtb__1846, dtb__1847) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VCase (dtb__1848, dtb__1849) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VCon (dtb__1850, dtb__1851) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VApp (dtb__1852, dtb__1853) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VMeta (dtb__1854, dtb__1855) -> (match dtb__1855 with
  | B_dData_dList.C_List_Nil -> (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (match (((Elab_dMetaSpans.v_newMetaAt mc7) mc2) mc3) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1856; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1857 } -> (let domVal = ((Elab_dTypes.v_evalCtx mc2) dtb__1856) in (match (((Elab_dMetaSpans.v_newMetaAt mc7) mc2) dtb__1857) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1858; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1859 } -> (let piVal = (Core_dTerm.C_Value_VPi ("_", false, Core_dTerm.C_Rig_RigOmega, domVal, { Core_dTerm.f_Closure_closureEnv = B_dData_dList.C_List_Nil; Core_dTerm.f_Closure_closureBody = dtb__1858 })) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl dtb__1859)) (Elab_dTypes.v_ecSolsP dtb__1859)) lvl) dtb__1854) B_dData_dList.C_List_Nil) piVal) with
  | Base_dDiag.C_Check_OkC (dtb__1860) -> ((((((((v_checkLamFuel (mc0 - 1)) mc1) mc2) ((Elab_dTypes.v_ecPutSols dtb__1859) (Core_dTerm.v_solsList dtb__1860))) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1833; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1834 }, dtb__1832))) mc5) piVal) mc7)
  | Base_dDiag.C_Check_ErrC (dtb__1861) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
)
  | Core_dTerm.C_Value_VNeutral (dtb__1862) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VLam (dtb__1863, dtb__1864, dtb__1865) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VType (dtb__1866) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VPi (dtb__1867, dtb__1868, dtb__1869, dtb__1870, dtb__1871) -> (if dtb__1868 then (if (if ((Elab_dDict.v_isDictDomain mc3) dtb__1870) then true else (((Elab_dMeta.v_isImplicitDomain mc2) mc3) dtb__1870)) then (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let v = ((Elab_dMeta.v_freshVarValue dtb__1867) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1867) dtb__1870) mc2) in (let expected2 = ((Core_dEval.v_applyClosure dtb__1871) v) in ((Base_dCommon.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) mc3) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1833; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1834 }, dtb__1832))) mc5) expected2) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1872; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1873 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__1867, dtb__1869, ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__1870)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) expected2)))), Base_dSource.v_spanEmpty, dtb__1872)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1873 }))
  | _ -> failwith "DT: impossible branch"
))))))) else ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_ImplicitParamKind)) else (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let v = ((Elab_dMeta.v_freshVarValue dtb__1867) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1833) dtb__1870) mc2) in (let expected2 = ((Core_dEval.v_applyClosure dtb__1871) v) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain mc3) mc7) dtb__1833) dtb__1869) dtb__1870)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) mc3) dtb__1832) mc5) expected2) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1874; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1875 } -> (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1875) mc2) lamRig) dtb__1870) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1874) else dtb__1874) in (let slot0 = ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__1870)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) expected2)))) in (let slot = (if ((Elab_dMeta.v_ctxHasLinear mc3) mc2) then (if (((Elab_dMeta.v_termHasOuterLinear mc3) ctx2) dtb__1874) then (Core_dTerm.v_markLamLinear slot0) else slot0) else slot0) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__1833, lamRig, slot, dtb__1834, inner2)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1875 })))))
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6))
  | _ -> failwith "DT: impossible branch"
))
# 3240 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut5 = expr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EFloat (dtb__1876, dtb__1877) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EInterp (dtb__1878, dtb__1879) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EDo (dtb__1880, dtb__1881) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1882, dtb__1883, dtb__1884) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ERecord (dtb__1885, dtb__1886, dtb__1887) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EField (dtb__1888, dtb__1889, dtb__1890) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EIf (dtb__1891, dtb__1892, dtb__1893, dtb__1894) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ECase (dtb__1895, dtb__1896, dtb__1897) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ELet (dtb__1898, dtb__1899, dtb__1900, dtb__1901) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EPi (dtb__1902, dtb__1903, dtb__1904, dtb__1905, dtb__1906, dtb__1907) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EApp (dtb__1908, dtb__1909, dtb__1910) -> (match dtb__1908 with
  | Frontend_dAst.C_Expr_EVar (dtb__1911, dtb__1912) -> (if (if (dtb__1911 = "->") then true else (dtb__1911 = "Type")) then (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr) else (match ((Elab_dTypes.v_ctxLookup dtb__1911) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1913) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__1911) then (match (((((((v_inferAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1911) dtb__1909) (Frontend_dAst.v_nodeRefSpan dtb__1912)) with
  | Base_dDiag.C_Check_ErrC (dtb__1914) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Base_dDiag.C_Check_OkC (dtb__1915) -> (Base_dDiag.C_Check_OkC (dtb__1915))
  | _ -> failwith "DT: impossible branch"
) else (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
)
  | Frontend_dAst.C_Expr_ELam (dtb__1916, dtb__1917, dtb__1918) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EStr (dtb__1919, dtb__1920) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EInt (dtb__1921, dtb__1922) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EVar (dtb__1923, dtb__1924) -> (match ((Elab_dTypes.v_ctxLookup dtb__1923) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1925) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_typeLookup globals) ec) dtb__1923) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1926) -> (match (Core_dTerm.v_typeLevelOf ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1926))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1927) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_typeHeadTerm ec) dtb__1923); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1927; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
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
# 3286 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkTypeInferFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1928; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1929; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1930 } -> (let forced = ((Elab_dTypes.v_forceVal dtb__1930) dtb__1929) in (match (Core_dTerm.v_typeLevelOf forced) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1931) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1928; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1931; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1930 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dDiagnostics_dTc.C_TcErr_ExpectedType (((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__1929)))) ((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__1929))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
# 3304 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1932, dtb__1933) -> (if (Frontend_dReserved.v_isOverCtorName dtb__1932) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1933)) (B_dData_dMaybe.C_Maybe_Just (expected))) (Frontend_dReserved.v_overCtorShort dtb__1932)) (Frontend_dReserved.v_overCtorTargets dtb__1932))) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1933))) args) expected) sp))) else (if (Frontend_dReserved.v_isOverValueName dtb__1932) then ((Base_dCommon.v_bind (((((((v_resolveOverValueAppTarget globals) ctx) ec) (Frontend_dReserved.v_overValueShort dtb__1932)) (Frontend_dReserved.v_overValueTargets dtb__1932)) expected) sp)) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1933))) args) expected) sp))) else (match ((Elab_dTypes.v_ctxLookup dtb__1932) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1934) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((Elab_dMeta.v_isSortVal ec) expected) then (match ((Elab_dMeta.v_typeNameOfDualCtor ec) dtb__1932) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1935) -> ((((((((v_checkAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1935) args) expected) (Frontend_dAst.v_nodeRefSpan dtb__1933))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__1932) then ((((((((v_checkAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1932) args) expected) (Frontend_dAst.v_nodeRefSpan dtb__1933)) else ((((((((((v_checkAppByValueFuel fuel) globals) ctx) ec) fn) dtb__1932) args) expected) sp) (Frontend_dAst.v_nodeRefSpan dtb__1933)))
  | _ -> failwith "DT: impossible branch"
) else ((((((((((v_checkAppByValueFuel fuel) globals) ctx) ec) fn) dtb__1932) args) expected) sp) (Frontend_dAst.v_nodeRefSpan dtb__1933)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
)))
# 3337 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppByValueFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) (vsp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut10 = (((Elab_dMeta.v_valueLookup globals) ec) name) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1936) -> (match dtb__1936 with
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__1937) -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__1938) -> ((((((((v_checkAppCtorFuel (fuel - 1)) globals) ctx) ec) name) args) expected) vsp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 3350 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppUnderTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((((v_inferAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1939; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1940; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1941 } -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1941) (Elab_dTypes.v_ctxDepth ctx)) expected) (Core_dTerm.C_Value_VType (dtb__1940)))) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1939; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3361 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppUnderTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (((Elab_dMeta.v_typeHeadLookup globals) ec) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1942) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1942)) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1943; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1944; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1945 } -> (match (Core_dTerm.v_typeLevelOf ((Elab_dTypes.v_forceVal dtb__1945) dtb__1944)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1946) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((v_typeAppTerm dtb__1945) name) dtb__1943); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1946; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1945 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_AppliedNotType (name))) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 3452 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeEqAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if ((Elab_dDict.v_isEqMethod ec) name) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1947, dtb__1948) -> (match dtb__1948 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1949, dtb__1950) -> (match dtb__1950 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1947)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1951; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1952; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1953 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1953) dtb__1949)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1954; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1955; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1956 } -> (let nd_uscrut29 = (((((v_coerceNatOperands dtb__1956) dtb__1952) dtb__1955) dtb__1951) dtb__1954) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1956) (Elab_dTypes.v_ctxDepth ctx)) dtb__1952) dtb__1955)) (fun (ec3 : Elab_dTypes.t_Ec) -> ((((((((Elab_dDict.v_specializeEqTy globals) ctx) name) dtb__1951) dtb__1954) sp) dtb__1952) ec3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1957) -> (match dtb__1957 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1958; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1959; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1960 } -> ((((((((Elab_dDict.v_specializeEqTy globals) ctx) name) dtb__1959) dtb__1960) sp) (B_dData_dTuple_dOps.v_firstOf dtb__1958)) dtb__1956)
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
# 3476 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeCmpAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if ((Elab_dDict.v_isCmpMethod ec) name) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1961, dtb__1962) -> (match dtb__1962 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1963, dtb__1964) -> (match dtb__1964 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1961)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1965; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1966; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1967 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1967) dtb__1963)) (fun (pb : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pb with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1968; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1969; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1970 } -> (let nd_uscrut29 = (((((v_coerceNatOperands dtb__1970) dtb__1966) dtb__1969) dtb__1965) dtb__1968) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1970) (Elab_dTypes.v_ctxDepth ctx)) dtb__1966) dtb__1969)) (fun (ec3 : Elab_dTypes.t_Ec) -> ((((((((Elab_dDict.v_specializeCmpTy globals) ctx) name) dtb__1965) dtb__1968) sp) dtb__1966) ec3)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1971) -> (match dtb__1971 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1972; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1973; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1974 } -> ((((((((Elab_dDict.v_specializeCmpTy globals) ctx) name) dtb__1973) dtb__1974) sp) (B_dData_dTuple_dOps.v_firstOf dtb__1972)) dtb__1970)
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
# 3502 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeOpAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (name = Base_dIntrinsics.v_interpMethodName) then (((((((v_specializeInterpPrimApp (fuel - 1)) globals) ctx) ec) name) args) sp) else ((Base_dCommon.v_bind (((((((v_specializeEqAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1975) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__1975))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeCmpAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r2 : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1976) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__1976))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeBoolAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r3 : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match r3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1977) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__1977))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_specializeArithAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))
# 3539 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeInterpPrimApp = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (_uname : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1978, dtb__1979) -> (match dtb__1979 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1978)) (fun (pa : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1980; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1981; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1982 } -> (let tyv = ((Elab_dTypes.v_forceVal dtb__1982) dtb__1981) in (if (v_isStringTyValue tyv) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1980; B_dData_dTuple.f_Tuple3_t3_u1 = tyv; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1982 })))) else (if (if ((v_isIntTy dtb__1982) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__1982) Base_dIntrinsics.v_intTypeName)) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromIntTerm dtb__1980); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1982 })))) else (if (if ((v_isNatTy dtb__1982) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__1982) Base_dIntrinsics.v_natTypeName)) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromIntTerm (v_natToIntTerm dtb__1980)); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1982 })))) else (if (if ((v_isFloatTy dtb__1982) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__1982) Base_dIntrinsics.v_floatTypeName)) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_strFromFloatTerm dtb__1980); B_dData_dTuple.f_Tuple3_t3_u1 = v_strTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1982 })))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))))
# 3579 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeBoolAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (if (name = "&&") then true else (name = "||")) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1983, dtb__1984) -> (match dtb__1984 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1985, dtb__1986) -> (match dtb__1986 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1983) Elab_dPrelude.v_boolTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1987; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1988 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1988) dtb__1985) Elab_dPrelude.v_boolTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pb with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1989; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1990 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (((Elab_dDict.v_boolShortCircuit name) dtb__1987) dtb__1989); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1990 }))))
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
# 3600 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppGeneralFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1991, dtb__1992) -> ((Base_dCommon.v_bind ((((((((v_specializeArithCheckFuel (fuel - 1)) globals) ctx) ec) dtb__1991) args) expected) sp)) (fun (arith : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (let nd_uscrut11 = arith in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_skipArithSpecForExpected ec) dtb__1991) expected) then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1991) args) sp)) (fun (mspec : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (let nd_uscrut14 = mspec in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1993) -> (match dtb__1993 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1994; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1995; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1996 } -> (match ((((v_coerceTerm dtb__1996) expected) dtb__1995) dtb__1994) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1997) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1997; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1996 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1996) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__1995)) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1994; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1998) -> (match dtb__1998 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1999; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2000 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1999; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2000 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
)))
# 3867 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppCtorFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dMeta.v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2001) -> (let nd_uscrut10 = ((((v_ctorFamilyArgs ec) ctx) dtb__2001) expected) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__2001))) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2002; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2003; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2004 } -> (let ctorTerm = (((Elab_dMeta.v_ctorAppTermEc dtb__2004) (Core_dTerm.C_Term_TGlobal (name))) dtb__2002) in (match ((((v_coerceTerm dtb__2004) expected) dtb__2003) ctorTerm) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2005) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2005; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2004 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__2004) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2003) with
  | Base_dDiag.C_Check_OkC (dtb__2006) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((Elab_dMeta.v_ctorAppTermEc dtb__2006) (Core_dTerm.C_Term_TGlobal (name))) dtb__2002); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2006 }))
  | Base_dDiag.C_Check_ErrC (dtb__2007) -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_CtorError ((Frontend_dAst.v_ctorDisplayName name), (Base_dDiag.v_diagText dtb__2007)))) (Frontend_dAst.v_ctorDisplayName name)) (Base_dDiag.v_diagText dtb__2007))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2008) -> (match dtb__2008 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2009; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2010; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2011 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) dtb__2011) dtb__2010) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2012; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2013; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2014 } -> (let allArgs = ((B_dData_dList.v_append dtb__2009) dtb__2012) in (match ((((v_coerceTerm dtb__2014) expected) dtb__2013) (((Elab_dMeta.v_ctorAppTermEc dtb__2014) (Core_dTerm.C_Term_TGlobal (name))) allArgs)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2015) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2015; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2014 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__2014) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2013) with
  | Base_dDiag.C_Check_OkC (dtb__2016) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((Elab_dMeta.v_ctorAppTermEc dtb__2016) (Core_dTerm.C_Term_TGlobal (name))) allArgs); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2016 }))
  | Base_dDiag.C_Check_ErrC (dtb__2017) -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_CtorError ((Frontend_dAst.v_ctorDisplayName name), (Base_dDiag.v_diagText dtb__2017)))) (Frontend_dAst.v_ctorDisplayName name)) (Base_dDiag.v_diagText dtb__2017))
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
# 4146 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabDoChain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (plan : t_DoPlan) (steps : t_DoChainStep B_dData_dList.t_List) (last : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut7 = steps in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2018, dtb__2019) -> (match dtb__2018 with
  | C_DoChainStep_DoChainStep (dtb__2020, dtb__2021, dtb__2022, dtb__2023) -> (match (((Elab_dMetaSpans.v_newMetaAt dtb__2022) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2024; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2025 } -> (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2024) in (let mArgTy = ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) aVal) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__2020) aVal) ctx) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain dtb__2025) dtb__2022) "_") (plan).f_DoPlan_planRigE) mArgTy)) (fun (argRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__2025) dtb__2021) mArgTy)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2026; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2027 } -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain dtb__2027) dtb__2022) dtb__2020) (plan).f_DoPlan_planInnerRig) aVal)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx2) dtb__2027) plan) dtb__2019) last)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2028; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2029 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((((((((((v_doBindAppTerm dtb__2027) dtb__2029) ctx) dtb__2022) dtb__2023) plan) dtb__2020) aVal) dtb__2026) argRig) lamRig) dtb__2028); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2029 }))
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
# 4180 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkDoBlockFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (chain : t_DoChain) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = ((((v_doBlockShapeOf globals) ctx) ec) (chain).f_DoChain_doChainCanonical) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2030) -> (match dtb__2030 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2031; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2032; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2033 } -> (let nd_uscrut15 = ((v_splitDoExpected ec) expected) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2034; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2035 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) dtb__2035) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2036; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2037 } -> (let mVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2034) in (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2036) in ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) dtb__2037) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2031) dtb__2032) dtb__2033) mVal) aVal)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2038) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2038).f_DoPlan_planEc) dtb__2038) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2039; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2040 } -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2040) (Elab_dTypes.v_ctxDepth ctx)) expected) ((Core_dEval.v_applyValue (dtb__2038).f_DoPlan_planMVal) (dtb__2038).f_DoPlan_planAVal))) (fun (ec4 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2039; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) ec4) }))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2041) -> (match dtb__2041 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2042; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2043 } -> ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) ec) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2031) dtb__2032) dtb__2033) dtb__2042) dtb__2043)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2044) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2044).f_DoPlan_planEc) dtb__2044) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2045; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2046 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2045; B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dDict.v_resolveDictGoals globals) dtb__2046) }))))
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
# 4223 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferDoBlockFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (chain : t_DoChain) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut5 = ((((v_doBlockShapeOf globals) ctx) ec) (chain).f_DoChain_doChainCanonical) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2047) -> (match dtb__2047 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2048; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2049; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2050 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2051; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2052 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) dtb__2052) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2053; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2054 } -> (let mVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2051) in (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2053) in (let resultTy = ((Core_dEval.v_applyValue mVal) aVal) in ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) dtb__2054) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2048) dtb__2049) dtb__2050) mVal) aVal)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2055) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2055).f_DoPlan_planEc) dtb__2055) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2056; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2057 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2056; B_dData_dTuple.f_Tuple3_t3_u1 = resultTy; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2057 }))))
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

# 3385 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_checkTypeAtKind = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VType (dtb__2058) -> ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) (((((v_checkTypeFuel 256) globals) ctx) ec) expr))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2059; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2060; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2061 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2059; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2061 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut6 = expr in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EFloat (dtb__2062, dtb__2063) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EInterp (dtb__2064, dtb__2065) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EDo (dtb__2066, dtb__2067) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__2068, dtb__2069, dtb__2070) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ERecord (dtb__2071, dtb__2072, dtb__2073) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EField (dtb__2074, dtb__2075, dtb__2076) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EIf (dtb__2077, dtb__2078, dtb__2079, dtb__2080) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ECase (dtb__2081, dtb__2082, dtb__2083) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ELet (dtb__2084, dtb__2085, dtb__2086, dtb__2087) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EPi (dtb__2088, dtb__2089, dtb__2090, dtb__2091, dtb__2092, dtb__2093) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EApp (dtb__2094, dtb__2095, dtb__2096) -> (match dtb__2094 with
  | Frontend_dAst.C_Expr_EVar (dtb__2097, dtb__2098) -> (match ((Elab_dTypes.v_ctxLookup dtb__2097) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2099) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2097) then (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__2097) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__2097))) dtb__2097)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2100) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel 256) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2100)) dtb__2095) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pa with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2101; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__2102; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2103 } -> (match ((((Elab_dMeta.v_convEc dtb__2103) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2102) with
  | Base_dDiag.C_Check_OkC (dtb__2104) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_typeAppTerm dtb__2104) dtb__2097) dtb__2101); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2104 }))
  | Base_dDiag.C_Check_ErrC (dtb__2105) -> (((Base_dDiagnostics_dTc.v_tcTypeMismatch sp) (Core_dEval.v_showValue expected)) (Core_dEval.v_showValue dtb__2102))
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
  | Frontend_dAst.C_Expr_ELam (dtb__2106, dtb__2107, dtb__2108) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EStr (dtb__2109, dtb__2110) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EInt (dtb__2111, dtb__2112) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EVar (dtb__2113, dtb__2114) -> (match ((Elab_dTypes.v_ctxLookup dtb__2113) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2115) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2113) then (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__2113) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__2113))) dtb__2113)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2116) -> ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((Elab_dMeta.v_convEc ec) (Elab_dTypes.v_ctxDepth ctx)) expected) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2116)))) (fun (ec1 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_typeHeadTerm ec1) dtb__2113); B_dData_dTuple.f_Tuple2_t2_u1 = ec1 }))))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
))

# 1081 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planData = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2117; f_FieldAccessPlan_planCtor = dtb__2118; f_FieldAccessPlan_planIdxs = dtb__2119; f_FieldAccessPlan_planRecord = dtb__2120; f_FieldAccessPlan_planField = dtb__2121; f_FieldAccessPlan_planFieldCount = dtb__2122; f_FieldAccessPlan_planType = dtb__2123 } -> dtb__2117
  | _ -> failwith "DT: impossible branch"
))

# 1082 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planCtor = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2124; f_FieldAccessPlan_planCtor = dtb__2125; f_FieldAccessPlan_planIdxs = dtb__2126; f_FieldAccessPlan_planRecord = dtb__2127; f_FieldAccessPlan_planField = dtb__2128; f_FieldAccessPlan_planFieldCount = dtb__2129; f_FieldAccessPlan_planType = dtb__2130 } -> dtb__2125
  | _ -> failwith "DT: impossible branch"
))

# 1083 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planIdxs = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2131; f_FieldAccessPlan_planCtor = dtb__2132; f_FieldAccessPlan_planIdxs = dtb__2133; f_FieldAccessPlan_planRecord = dtb__2134; f_FieldAccessPlan_planField = dtb__2135; f_FieldAccessPlan_planFieldCount = dtb__2136; f_FieldAccessPlan_planType = dtb__2137 } -> dtb__2133
  | _ -> failwith "DT: impossible branch"
))

# 1084 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRecord = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2138; f_FieldAccessPlan_planCtor = dtb__2139; f_FieldAccessPlan_planIdxs = dtb__2140; f_FieldAccessPlan_planRecord = dtb__2141; f_FieldAccessPlan_planField = dtb__2142; f_FieldAccessPlan_planFieldCount = dtb__2143; f_FieldAccessPlan_planType = dtb__2144 } -> dtb__2141
  | _ -> failwith "DT: impossible branch"
))

# 1085 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planField = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2145; f_FieldAccessPlan_planCtor = dtb__2146; f_FieldAccessPlan_planIdxs = dtb__2147; f_FieldAccessPlan_planRecord = dtb__2148; f_FieldAccessPlan_planField = dtb__2149; f_FieldAccessPlan_planFieldCount = dtb__2150; f_FieldAccessPlan_planType = dtb__2151 } -> dtb__2149
  | _ -> failwith "DT: impossible branch"
))

# 1086 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planFieldCount = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2152; f_FieldAccessPlan_planCtor = dtb__2153; f_FieldAccessPlan_planIdxs = dtb__2154; f_FieldAccessPlan_planRecord = dtb__2155; f_FieldAccessPlan_planField = dtb__2156; f_FieldAccessPlan_planFieldCount = dtb__2157; f_FieldAccessPlan_planType = dtb__2158 } -> dtb__2157
  | _ -> failwith "DT: impossible branch"
))

# 1087 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planType = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2159; f_FieldAccessPlan_planCtor = dtb__2160; f_FieldAccessPlan_planIdxs = dtb__2161; f_FieldAccessPlan_planRecord = dtb__2162; f_FieldAccessPlan_planField = dtb__2163; f_FieldAccessPlan_planFieldCount = dtb__2164; f_FieldAccessPlan_planType = dtb__2165 } -> dtb__2165
  | _ -> failwith "DT: impossible branch"
))

# 1091 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upData = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2166; f_UpdateAccessPlan_upCtor = dtb__2167; f_UpdateAccessPlan_upIdxs = dtb__2168; f_UpdateAccessPlan_upRecord = dtb__2169; f_UpdateAccessPlan_upFieldCount = dtb__2170; f_UpdateAccessPlan_upFieldIndices = dtb__2171; f_UpdateAccessPlan_upBodyArgs = dtb__2172 } -> dtb__2166
  | _ -> failwith "DT: impossible branch"
))

# 1092 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upCtor = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2173; f_UpdateAccessPlan_upCtor = dtb__2174; f_UpdateAccessPlan_upIdxs = dtb__2175; f_UpdateAccessPlan_upRecord = dtb__2176; f_UpdateAccessPlan_upFieldCount = dtb__2177; f_UpdateAccessPlan_upFieldIndices = dtb__2178; f_UpdateAccessPlan_upBodyArgs = dtb__2179 } -> dtb__2174
  | _ -> failwith "DT: impossible branch"
))

# 1093 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upIdxs = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2180; f_UpdateAccessPlan_upCtor = dtb__2181; f_UpdateAccessPlan_upIdxs = dtb__2182; f_UpdateAccessPlan_upRecord = dtb__2183; f_UpdateAccessPlan_upFieldCount = dtb__2184; f_UpdateAccessPlan_upFieldIndices = dtb__2185; f_UpdateAccessPlan_upBodyArgs = dtb__2186 } -> dtb__2182
  | _ -> failwith "DT: impossible branch"
))

# 1094 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upRecord = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2187; f_UpdateAccessPlan_upCtor = dtb__2188; f_UpdateAccessPlan_upIdxs = dtb__2189; f_UpdateAccessPlan_upRecord = dtb__2190; f_UpdateAccessPlan_upFieldCount = dtb__2191; f_UpdateAccessPlan_upFieldIndices = dtb__2192; f_UpdateAccessPlan_upBodyArgs = dtb__2193 } -> dtb__2190
  | _ -> failwith "DT: impossible branch"
))

# 1095 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upFieldCount = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2194; f_UpdateAccessPlan_upCtor = dtb__2195; f_UpdateAccessPlan_upIdxs = dtb__2196; f_UpdateAccessPlan_upRecord = dtb__2197; f_UpdateAccessPlan_upFieldCount = dtb__2198; f_UpdateAccessPlan_upFieldIndices = dtb__2199; f_UpdateAccessPlan_upBodyArgs = dtb__2200 } -> dtb__2198
  | _ -> failwith "DT: impossible branch"
))

# 1096 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upFieldIndices = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2201; f_UpdateAccessPlan_upCtor = dtb__2202; f_UpdateAccessPlan_upIdxs = dtb__2203; f_UpdateAccessPlan_upRecord = dtb__2204; f_UpdateAccessPlan_upFieldCount = dtb__2205; f_UpdateAccessPlan_upFieldIndices = dtb__2206; f_UpdateAccessPlan_upBodyArgs = dtb__2207 } -> dtb__2206
  | _ -> failwith "DT: impossible branch"
))

# 1097 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upBodyArgs = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2208; f_UpdateAccessPlan_upCtor = dtb__2209; f_UpdateAccessPlan_upIdxs = dtb__2210; f_UpdateAccessPlan_upRecord = dtb__2211; f_UpdateAccessPlan_upFieldCount = dtb__2212; f_UpdateAccessPlan_upFieldIndices = dtb__2213; f_UpdateAccessPlan_upBodyArgs = dtb__2214 } -> dtb__2214
  | _ -> failwith "DT: impossible branch"
))

# 3935 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainCanonical = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2215; f_DoChain_doChainSteps = dtb__2216; f_DoChain_doChainLast = dtb__2217; f_DoChain_doChainSpan = dtb__2218 } -> dtb__2215
  | _ -> failwith "DT: impossible branch"
))

# 3936 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainSteps = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2219; f_DoChain_doChainSteps = dtb__2220; f_DoChain_doChainLast = dtb__2221; f_DoChain_doChainSpan = dtb__2222 } -> dtb__2220
  | _ -> failwith "DT: impossible branch"
))

# 3937 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainLast = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2223; f_DoChain_doChainSteps = dtb__2224; f_DoChain_doChainLast = dtb__2225; f_DoChain_doChainSpan = dtb__2226 } -> dtb__2225
  | _ -> failwith "DT: impossible branch"
))

# 3938 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainSpan = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2227; f_DoChain_doChainSteps = dtb__2228; f_DoChain_doChainLast = dtb__2229; f_DoChain_doChainSpan = dtb__2230 } -> dtb__2230
  | _ -> failwith "DT: impossible branch"
))

# 4078 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planBind = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2231; f_DoPlan_planHead = dtb__2232; f_DoPlan_planMTerm = dtb__2233; f_DoPlan_planMVal = dtb__2234; f_DoPlan_planAVal = dtb__2235; f_DoPlan_planDictTerm = dtb__2236; f_DoPlan_planRigE = dtb__2237; f_DoPlan_planRigL = dtb__2238; f_DoPlan_planInnerRig = dtb__2239; f_DoPlan_planEc = dtb__2240 } -> dtb__2231
  | _ -> failwith "DT: impossible branch"
))

# 4079 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planHead = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2241; f_DoPlan_planHead = dtb__2242; f_DoPlan_planMTerm = dtb__2243; f_DoPlan_planMVal = dtb__2244; f_DoPlan_planAVal = dtb__2245; f_DoPlan_planDictTerm = dtb__2246; f_DoPlan_planRigE = dtb__2247; f_DoPlan_planRigL = dtb__2248; f_DoPlan_planInnerRig = dtb__2249; f_DoPlan_planEc = dtb__2250 } -> dtb__2242
  | _ -> failwith "DT: impossible branch"
))

# 4080 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planMTerm = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2251; f_DoPlan_planHead = dtb__2252; f_DoPlan_planMTerm = dtb__2253; f_DoPlan_planMVal = dtb__2254; f_DoPlan_planAVal = dtb__2255; f_DoPlan_planDictTerm = dtb__2256; f_DoPlan_planRigE = dtb__2257; f_DoPlan_planRigL = dtb__2258; f_DoPlan_planInnerRig = dtb__2259; f_DoPlan_planEc = dtb__2260 } -> dtb__2253
  | _ -> failwith "DT: impossible branch"
))

# 4081 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planMVal = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2261; f_DoPlan_planHead = dtb__2262; f_DoPlan_planMTerm = dtb__2263; f_DoPlan_planMVal = dtb__2264; f_DoPlan_planAVal = dtb__2265; f_DoPlan_planDictTerm = dtb__2266; f_DoPlan_planRigE = dtb__2267; f_DoPlan_planRigL = dtb__2268; f_DoPlan_planInnerRig = dtb__2269; f_DoPlan_planEc = dtb__2270 } -> dtb__2264
  | _ -> failwith "DT: impossible branch"
))

# 4082 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planAVal = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2271; f_DoPlan_planHead = dtb__2272; f_DoPlan_planMTerm = dtb__2273; f_DoPlan_planMVal = dtb__2274; f_DoPlan_planAVal = dtb__2275; f_DoPlan_planDictTerm = dtb__2276; f_DoPlan_planRigE = dtb__2277; f_DoPlan_planRigL = dtb__2278; f_DoPlan_planInnerRig = dtb__2279; f_DoPlan_planEc = dtb__2280 } -> dtb__2275
  | _ -> failwith "DT: impossible branch"
))

# 4083 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planDictTerm = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2281; f_DoPlan_planHead = dtb__2282; f_DoPlan_planMTerm = dtb__2283; f_DoPlan_planMVal = dtb__2284; f_DoPlan_planAVal = dtb__2285; f_DoPlan_planDictTerm = dtb__2286; f_DoPlan_planRigE = dtb__2287; f_DoPlan_planRigL = dtb__2288; f_DoPlan_planInnerRig = dtb__2289; f_DoPlan_planEc = dtb__2290 } -> dtb__2286
  | _ -> failwith "DT: impossible branch"
))

# 4084 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRigE = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2291; f_DoPlan_planHead = dtb__2292; f_DoPlan_planMTerm = dtb__2293; f_DoPlan_planMVal = dtb__2294; f_DoPlan_planAVal = dtb__2295; f_DoPlan_planDictTerm = dtb__2296; f_DoPlan_planRigE = dtb__2297; f_DoPlan_planRigL = dtb__2298; f_DoPlan_planInnerRig = dtb__2299; f_DoPlan_planEc = dtb__2300 } -> dtb__2297
  | _ -> failwith "DT: impossible branch"
))

# 4085 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRigL = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2301; f_DoPlan_planHead = dtb__2302; f_DoPlan_planMTerm = dtb__2303; f_DoPlan_planMVal = dtb__2304; f_DoPlan_planAVal = dtb__2305; f_DoPlan_planDictTerm = dtb__2306; f_DoPlan_planRigE = dtb__2307; f_DoPlan_planRigL = dtb__2308; f_DoPlan_planInnerRig = dtb__2309; f_DoPlan_planEc = dtb__2310 } -> dtb__2308
  | _ -> failwith "DT: impossible branch"
))

# 4086 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planInnerRig = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2311; f_DoPlan_planHead = dtb__2312; f_DoPlan_planMTerm = dtb__2313; f_DoPlan_planMVal = dtb__2314; f_DoPlan_planAVal = dtb__2315; f_DoPlan_planDictTerm = dtb__2316; f_DoPlan_planRigE = dtb__2317; f_DoPlan_planRigL = dtb__2318; f_DoPlan_planInnerRig = dtb__2319; f_DoPlan_planEc = dtb__2320 } -> dtb__2319
  | _ -> failwith "DT: impossible branch"
))

# 4087 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planEc = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2321; f_DoPlan_planHead = dtb__2322; f_DoPlan_planMTerm = dtb__2323; f_DoPlan_planMVal = dtb__2324; f_DoPlan_planAVal = dtb__2325; f_DoPlan_planDictTerm = dtb__2326; f_DoPlan_planRigE = dtb__2327; f_DoPlan_planRigL = dtb__2328; f_DoPlan_planInnerRig = dtb__2329; f_DoPlan_planEc = dtb__2330 } -> dtb__2330
  | _ -> failwith "DT: impossible branch"
))
