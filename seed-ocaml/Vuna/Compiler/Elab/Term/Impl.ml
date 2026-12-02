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
  | { B_dData_dPair.f_Pair_first = dtb__1; B_dData_dPair.f_Pair_second = dtb__2 } -> (let v = ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) (((Core_dTerm.v_shift 0) (i + 1)) dtb__2)) in (let r = (((Elab_dMeta.v_isOpaqueRuntimeTyIn ec) ctx) v) in r))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 37 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_opaqueBranchIndicesGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : int) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> (if (if (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased (B_dData_dPair.v_secondOf dtb__3))) then (((v_branchBinderOpaque mc0) mc1) ((mc2 - 1) - mc4)) else false) then (B_dData_dList.C_List__x58__x58_ (((mc2 - 1) - mc4), (((((v_opaqueBranchIndicesGo mc0) mc1) mc2) dtb__4) (mc4 + 1)))) else (((((v_opaqueBranchIndicesGo mc0) mc1) mc2) dtb__4) (mc4 + 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_opaqueBranchIndices = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (n : int) (tele : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((((v_opaqueBranchIndicesGo ec) ctx) n) tele) 0))

# 60 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorFieldLabels = (fun (dd : Elab_dTypes.t_DtData) (ctor : Elab_dTypes.t_DtCtor) -> (if (Elab_dTypes.v_dtDataIsRecord dd) then ((B_dData_dList.v_map Elab_dTypes.v_dtFieldName) (Elab_dTypes.v_dtDataFields dd)) else (Elab_dCase.v_ctorExplicitNames (Elab_dTypes.v_dtCtorType ctor))))

# 199 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_needsMatrixCase = (fun (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (Elab_dCase.v_anyNestedPat alts) then true else (B_dData_dList.v_hasDupNames (Elab_dCase.v_altNames alts))))

# 204 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_hasPIntPat = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> (match dtb__5 with
  | { B_dData_dPair.f_Pair_first = dtb__7; B_dData_dPair.f_Pair_second = dtb__8 } -> (match dtb__7 with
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
let rec v_allPIntAlts = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__41, dtb__42) -> (match dtb__41 with
  | { B_dData_dPair.f_Pair_first = dtb__43; B_dData_dPair.f_Pair_second = dtb__44 } -> (match dtb__43 with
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
let rec v_hasPIntZero = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (match dtb__77 with
  | { B_dData_dPair.f_Pair_first = dtb__79; B_dData_dPair.f_Pair_second = dtb__80 } -> (match dtb__79 with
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
let rec v_natLitCaseAlts = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (match dtb__113 with
  | { B_dData_dPair.f_Pair_first = dtb__115; B_dData_dPair.f_Pair_second = dtb__116 } -> (match dtb__115 with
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
let rec v_natLitCaseHasCatchAll = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__133, dtb__134) -> (match dtb__133 with
  | { B_dData_dPair.f_Pair_first = dtb__135; B_dData_dPair.f_Pair_second = dtb__136 } -> (match dtb__135 with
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
  | Frontend_dReserved.C_Reserved_RsPerform -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__162; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_nodeRefSpan dtb__159) }))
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
  | Frontend_dReserved.C_Reserved_RsAppAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__178; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__180; B_dData_dPair.f_Pair_second = dtb__181 } }))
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
  | Frontend_dReserved.C_Reserved_RsHandle -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__197; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__199; B_dData_dPair.f_Pair_second = dtb__201 } }))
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
let rec v_handleCheckFamilies = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__211, dtb__212) -> (match dtb__211 with
  | { B_dData_dPair.f_Pair_first = dtb__213; B_dData_dPair.f_Pair_second = dtb__214 } -> (match ((v_handleClauseFamilyOfPat mc0) dtb__213) with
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
let v_handleClauseFamilies = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__217, dtb__218) -> (match dtb__217 with
  | { B_dData_dPair.f_Pair_first = dtb__219; B_dData_dPair.f_Pair_second = dtb__220 } -> (match ((v_handleClauseFamilyOfPat mc0) dtb__219) with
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
let v_handleSigArg = (fun (canon : string) (k : int) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effSigFnName, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = Frontend_dReserved.v_handleSigBinderName; B_dData_dPair.f_Pair_second = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((((v_handleOpArg canon) k) sp), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleSigBinderName, sp)), B_dData_dList.C_List_Nil)), sp)), sp)), B_dData_dList.C_List_Nil)), sp)))

# 797 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleOpKind = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (canon : string) -> (match ((Elab_dMeta.v_dtDataLookup canon) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtDataKind dtb__232)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Elab_dMeta.v_globalsLookup canon) globals) ec)
  | _ -> failwith "DT: impossible branch"
))

# 804 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleRetArg = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__233, dtb__234) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__233) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__235) -> (match dtb__235 with
  | Frontend_dReserved.C_Reserved_RsHandleNoRet -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = Frontend_dReserved.v_handleRetBinderName; B_dData_dPair.f_Pair_second = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_handleRetBinderName, dtb__234)), dtb__234))
  | _ -> (Frontend_dAst.C_Expr_EVar (dtb__233, dtb__234))
)
  | _ -> (Frontend_dAst.C_Expr_EVar (dtb__233, dtb__234))
))
  | _ -> mc0
))

# 787 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCall = (fun (headMode : bool) (nameArg : Frontend_dAst.t_Expr) (canon : string) (k : int) (comp : Frontend_dAst.t_Expr) (ret : Frontend_dAst.t_Expr) (opH : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> (let fnName = (if headMode then Base_dIntrinsics.v_effHandleWithAtName else Base_dIntrinsics.v_effHandleWithName) in (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (fnName, sp)), (B_dData_dList.C_List__x58__x58_ (nameArg, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (canon, sp)), (B_dData_dList.C_List__x58__x58_ ((((v_handleSigArg canon) k) sp), (B_dData_dList.C_List__x58__x58_ (comp, (B_dData_dList.C_List__x58__x58_ ((v_handleRetArg ret), (B_dData_dList.C_List__x58__x58_ (opH, B_dData_dList.C_List_Nil)))))))))))), sp))))

# 815 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_opFamilyArityOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (canon : string) (sp : Base_dSource.t_Span) -> (match (((v_handleOpKind globals) ec) canon) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_HandleFamilyUnsupported (canon))) canon)
  | B_dData_dMaybe.C_Maybe_Just (dtb__236) -> (match (v_handleOpArity dtb__236) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_HandleFamilyUnsupported (canon))) canon)
  | B_dData_dMaybe.C_Maybe_Just (dtb__237) -> (Base_dDiag.C_Check_OkC (dtb__237))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 670 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_performCallExpr = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (opTy : Core_dTerm.t_Value) (op : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (let nd_uscrut5 = ((v_perfFamilyOfValue ec) opTy) in (match nd_uscrut5 with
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
  | Core_dTerm.C_Neutral_NGlobal (dtb__243, dtb__244) -> (match ((Elab_dMeta.v_dtDataLookup dtb__243) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__245) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__245) then (let nd_uscrut8 = (Elab_dTypes.v_dtDataCtors dtb__245) in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__246, dtb__247) -> (match dtb__247 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__245; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__246; B_dData_dPair.f_Pair_second = dtb__244 } }))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__248, dtb__249) -> (if ((dtb__248).Elab_dTypes.f_DtFieldMeta_dtFieldName = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (dtb__248).Elab_dTypes.f_DtFieldMeta_dtFieldIndex; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = (dtb__248).Elab_dTypes.f_DtFieldMeta_dtFieldType } })) else (((v_recordFieldLookupGo mc0) dtb__249) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1026 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordFieldLookup = (fun (fname : string) (dd : Elab_dTypes.t_DtData) -> (((v_recordFieldLookupGo fname) (Elab_dTypes.v_dtDataFields dd)) (B_dData_dList.v_length (Elab_dTypes.v_dtDataFields dd))))

# 1038 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdateUnknownGo = (fun (mc0 : Elab_dTypes.t_DtData) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__250, dtb__251) -> (match dtb__250 with
  | { B_dData_dPair.f_Pair_first = dtb__252; B_dData_dPair.f_Pair_second = dtb__253 } -> (match ((v_recordFieldLookup dtb__252) mc0) with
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
let v_recordUpdateUnknown = (fun (dd : Elab_dTypes.t_DtData) (fields : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((v_recordUpdateUnknownGo dd) fields))

# 1050 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdateValueFor = (fun (mc0 : string) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__255, dtb__256) -> (match dtb__255 with
  | { B_dData_dPair.f_Pair_first = dtb__257; B_dData_dPair.f_Pair_second = dtb__258 } -> (if (dtb__257 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__258)) else ((v_recordUpdateValueFor mc0) dtb__256))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1056 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdateArg = (fun (i : int) (f : Elab_dTypes.t_DtFieldMeta) (provided : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (match ((v_recordUpdateValueFor (f).Elab_dTypes.f_DtFieldMeta_dtFieldName) provided) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__259) -> dtb__259
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_recordProjBinderName i), (Frontend_dAst.v_detachedNodeRef sp)))
  | _ -> failwith "DT: impossible branch"
))

# 1063 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_recordUpdateArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) (mc2 : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__260, dtb__261) -> (B_dData_dList.C_List__x58__x58_ (((((v_recordUpdateArg mc0) dtb__260) mc2) mc3), ((((v_recordUpdateArgs (mc0 + 1)) dtb__261) mc2) mc3)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1069 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_recordUpdatedIndices = (fun (mc0 : Elab_dTypes.t_DtData) (mc1 : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__262, dtb__263) -> (match dtb__262 with
  | { B_dData_dPair.f_Pair_first = dtb__264; B_dData_dPair.f_Pair_second = dtb__265 } -> (let nd_uscrut9 = ((v_recordFieldLookup dtb__264) mc0) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_recordUpdatedIndices mc0) dtb__263)
  | B_dData_dMaybe.C_Maybe_Just (dtb__266) -> (match dtb__266 with
  | { B_dData_dPair.f_Pair_first = dtb__267; B_dData_dPair.f_Pair_second = dtb__268 } -> (B_dData_dList.C_List__x58__x58_ (dtb__267, ((v_recordUpdatedIndices mc0) dtb__263)))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__269) -> (match dtb__269 with
  | { B_dData_dPair.f_Pair_first = dtb__270; B_dData_dPair.f_Pair_second = dtb__271 } -> (match dtb__271 with
  | { B_dData_dPair.f_Pair_first = dtb__272; B_dData_dPair.f_Pair_second = dtb__273 } -> (let nd_uscrut15 = ((v_recordFieldLookup fname) dtb__270) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__274) -> (match dtb__274 with
  | { B_dData_dPair.f_Pair_first = dtb__275; B_dData_dPair.f_Pair_second = dtb__276 } -> (match dtb__276 with
  | { B_dData_dPair.f_Pair_first = dtb__277; B_dData_dPair.f_Pair_second = dtb__278 } -> (Base_dDiag.C_Check_OkC ({ f_FieldAccessPlan_planData = dtb__270; f_FieldAccessPlan_planCtor = dtb__272; f_FieldAccessPlan_planIdxs = dtb__273; f_FieldAccessPlan_planRecord = (dtb__270).Elab_dTypes.f_DtData_dtDataName; f_FieldAccessPlan_planField = dtb__275; f_FieldAccessPlan_planFieldCount = dtb__277; f_FieldAccessPlan_planType = ((Core_dEval.v_eval (B_dData_dList.v_reverse dtb__273)) dtb__278) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) ("record type has no field " ^ fname))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["cannot resolve record type for field "; fname; "; add a type signature"]))
  | _ -> failwith "DT: impossible branch"
)))

# 1112 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_recordUpdatePlan = (fun (ec : Elab_dTypes.t_Ec) (baseTy : Core_dTerm.t_Value) (fields : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (let nd_uscrut4 = ((v_recordTypeOf ec) baseTy) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> (match dtb__279 with
  | { B_dData_dPair.f_Pair_first = dtb__280; B_dData_dPair.f_Pair_second = dtb__281 } -> (match dtb__281 with
  | { B_dData_dPair.f_Pair_first = dtb__282; B_dData_dPair.f_Pair_second = dtb__283 } -> (match ((v_recordUpdateUnknown dtb__280) fields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__284) -> ((Elab_dTypes.v_errAt sp) ("record type has no field " ^ dtb__284))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let fs = (Elab_dTypes.v_dtDataFields dtb__280) in (let bodyArgs = ((((v_recordUpdateArgs 0) fs) fields) sp) in (Base_dDiag.C_Check_OkC ({ f_UpdateAccessPlan_upData = dtb__280; f_UpdateAccessPlan_upCtor = dtb__282; f_UpdateAccessPlan_upIdxs = dtb__283; f_UpdateAccessPlan_upRecord = (dtb__280).Elab_dTypes.f_DtData_dtDataName; f_UpdateAccessPlan_upFieldCount = (B_dData_dList.v_length fs); f_UpdateAccessPlan_upFieldIndices = ((v_recordUpdatedIndices dtb__280) fields); f_UpdateAccessPlan_upBodyArgs = bodyArgs }))))
  | _ -> failwith "DT: impossible branch"
)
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
let rec v_ctxHasFieldDictGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : string) (mc5 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__285, dtb__286) -> (match dtb__285 with
  | { B_dData_dPair.f_Pair_first = dtb__287; B_dData_dPair.f_Pair_second = dtb__288 } -> (let nd_uscrut13 = ((Elab_dTypes.v_forceVal mc3) (((Elab_dTypes.v_varTypeValue mc2) mc1) dtb__288)) in (match nd_uscrut13 with
  | Core_dTerm.C_Value_VNeutral (dtb__289) -> (match dtb__289 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__290, dtb__291) -> (if (dtb__290 = v_hasFieldDictName) then (let nd_uscrut17 = dtb__291 in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__292, dtb__293) -> (match dtb__293 with
  | B_dData_dList.C_List__x58__x58_ (dtb__294, dtb__295) -> (match dtb__295 with
  | B_dData_dList.C_List__x58__x58_ (dtb__296, dtb__297) -> (let nd_uscrut27 = ((Elab_dTypes.v_forceVal mc3) dtb__292) in (match nd_uscrut27 with
  | Core_dTerm.C_Value_VNeutral (dtb__298) -> (match dtb__298 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__299, dtb__300) -> (match dtb__300 with
  | B_dData_dList.C_List__x58__x58_ (dtb__301, dtb__302) -> (match dtb__301 with
  | Core_dTerm.C_Value_VStr (dtb__303) -> (if (dtb__303 = mc4) then (match ((((Elab_dMeta.v_convEc mc3) (Elab_dTypes.v_ctxDepth mc2)) dtb__294) mc5) with
  | Base_dDiag.C_Check_OkC (dtb__304) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TVar (dtb__287, mc1, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__296; B_dData_dPair.f_Pair_second = dtb__304 } }))
  | Base_dDiag.C_Check_ErrC (dtb__305) -> ((((((v_ctxHasFieldDictGo dtb__286) (mc1 + 1)) mc2) mc3) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
) else ((((((v_ctxHasFieldDictGo dtb__286) (mc1 + 1)) mc2) mc3) mc4) mc5))
  | _ -> ((((((v_ctxHasFieldDictGo dtb__286) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__286) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__286) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__286) (mc1 + 1)) mc2) mc3) mc4) mc5)
))
  | _ -> ((((((v_ctxHasFieldDictGo dtb__286) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__286) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__286) (mc1 + 1)) mc2) mc3) mc4) mc5)
)) else ((((((v_ctxHasFieldDictGo dtb__286) (mc1 + 1)) mc2) mc3) mc4) mc5))
  | _ -> ((((((v_ctxHasFieldDictGo dtb__286) (mc1 + 1)) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_ctxHasFieldDictGo dtb__286) (mc1 + 1)) mc2) mc3) mc4) mc5)
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1133 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctxHasFieldDict = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fname : string) (baseTy : Core_dTerm.t_Value) -> ((((((v_ctxHasFieldDictGo (ctx).Elab_dTypes.f_Ctx_ctxItems) 0) ctx) ec) fname) baseTy))

# 1165 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_hasFieldAccessFuel = (fun (_ufuel : int) (_uglobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (baseTerm : Core_dTerm.t_Term) (baseTy : Core_dTerm.t_Value) (fname : string) (sp : Base_dSource.t_Span) -> (let nd_uscrut8 = ((Elab_dTypes.v_forceVal ec) baseTy) in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__306) -> (match dtb__306 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__307, dtb__308) -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["type "; dtb__307; " is not a record"]))
  | _ -> (let nd_uscrut10 = ((((v_ctxHasFieldDict ctx) ec) fname) baseTy) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__309) -> (match dtb__309 with
  | { B_dData_dPair.f_Pair_first = dtb__310; B_dData_dPair.f_Pair_second = dtb__311 } -> (match dtb__311 with
  | { B_dData_dPair.f_Pair_first = dtb__312; B_dData_dPair.f_Pair_second = dtb__313 } -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let labelTerm = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldLabelName)), (Core_dTerm.C_Term_TStr (fname)), Core_dTerm.C_Rig_Rig0)) in (let proj = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldGetFieldName)), labelTerm, Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) baseTy), Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) dtb__312), Core_dTerm.C_Rig_Rig0)), dtb__310, Core_dTerm.C_Rig_RigOmega)), baseTerm, Core_dTerm.C_Rig_RigOmega)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = proj; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__312; B_dData_dPair.f_Pair_second = dtb__313 } })))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["cannot resolve field "; fname; "; add a HasField (Field \""; fname; "\") constraint or a record type annotation"]))
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut9 = ((((v_ctxHasFieldDict ctx) ec) fname) baseTy) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__314) -> (match dtb__314 with
  | { B_dData_dPair.f_Pair_first = dtb__315; B_dData_dPair.f_Pair_second = dtb__316 } -> (match dtb__316 with
  | { B_dData_dPair.f_Pair_first = dtb__317; B_dData_dPair.f_Pair_second = dtb__318 } -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let labelTerm = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldLabelName)), (Core_dTerm.C_Term_TStr (fname)), Core_dTerm.C_Rig_Rig0)) in (let proj = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_hasFieldGetFieldName)), labelTerm, Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) baseTy), Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) dtb__317), Core_dTerm.C_Rig_Rig0)), dtb__315, Core_dTerm.C_Rig_RigOmega)), baseTerm, Core_dTerm.C_Rig_RigOmega)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = proj; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__317; B_dData_dPair.f_Pair_second = dtb__318 } })))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt sp) (String.concat "" ["cannot resolve field "; fname; "; add a HasField (Field \""; fname; "\") constraint or a record type annotation"]))
  | _ -> failwith "DT: impossible branch"
))
)))

# 1435 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_listLitElems = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__319, dtb__320, dtb__321) -> (match dtb__319 with
  | Frontend_dAst.C_Expr_EVar (dtb__322, dtb__323) -> (match dtb__320 with
  | B_dData_dList.C_List__x58__x58_ (dtb__324, dtb__325) -> (match dtb__325 with
  | B_dData_dList.C_List__x58__x58_ (dtb__326, dtb__327) -> (match dtb__327 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut13 = (Frontend_dReserved.v_classify dtb__322) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__328) -> (match dtb__328 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((v_listLitConsTail dtb__324) dtb__326)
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
  | Frontend_dAst.C_Expr_EVar (dtb__329, dtb__330) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__329) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> (match dtb__331 with
  | Frontend_dReserved.C_Reserved_RsListNil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 1447 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_listLitConsTail = (fun (h : Frontend_dAst.t_Expr) (t : Frontend_dAst.t_Expr) -> (match (v_listLitElems t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__332) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (h, dtb__332))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1454 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_findCtorByShort = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__333, dtb__334) -> (if ((Frontend_dAst.v_ctorShortName (Elab_dTypes.v_dtCtorName dtb__333)) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__333)) else ((v_findCtorByShort mc0) dtb__334))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1460 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_litFamilyCtor = (fun (ec : Elab_dTypes.t_Ec) (fam : string) (short : string) -> (match ((Elab_dMeta.v_dtDataLookup fam) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__335) -> ((v_findCtorByShort short) (Elab_dTypes.v_dtDataCtors dtb__335))
  | _ -> failwith "DT: impossible branch"
))

# 1467 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandListLitGo = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc3 : Base_dSource.t_Span) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__336, dtb__337) -> ((Base_dCommon.v_bind ((((v_expandListLitGo mc0) mc1) dtb__337) mc3)) (fun (t : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, (Frontend_dAst.v_detachedNodeRef mc3))), (B_dData_dList.C_List__x58__x58_ (dtb__336, (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef mc3)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef mc3)))))
  | _ -> failwith "DT: impossible branch"
))

# 1478 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowAtParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__338, dtb__339, dtb__340) -> (match dtb__338 with
  | Frontend_dAst.C_Expr_EVar (dtb__341, dtb__342) -> (match dtb__339 with
  | B_dData_dList.C_List__x58__x58_ (dtb__343, dtb__344) -> (match dtb__344 with
  | B_dData_dList.C_List__x58__x58_ (dtb__345, dtb__346) -> (match dtb__346 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut13 = (Frontend_dReserved.v_classify dtb__341) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__347) -> (match dtb__347 with
  | Frontend_dReserved.C_Reserved_RsRowAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__343; B_dData_dPair.f_Pair_second = dtb__345 }))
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
  | Frontend_dAst.C_Expr_EApp (dtb__348, dtb__349, dtb__350) -> (match dtb__348 with
  | Frontend_dAst.C_Expr_EVar (dtb__351, dtb__352) -> (match dtb__349 with
  | B_dData_dList.C_List__x58__x58_ (dtb__353, dtb__354) -> (match dtb__354 with
  | B_dData_dList.C_List__x58__x58_ (dtb__355, dtb__356) -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__351) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__357) -> (match dtb__357 with
  | Frontend_dReserved.C_Reserved_RsAppAt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__353; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__355; B_dData_dPair.f_Pair_second = dtb__356 } }))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__358) -> (B_dData_dMaybe.C_Maybe_Just (dtb__358))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut2 = (v_appAtParts e) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__359) -> (match dtb__359 with
  | { B_dData_dPair.f_Pair_first = dtb__360; B_dData_dPair.f_Pair_second = dtb__361 } -> (match dtb__361 with
  | { B_dData_dPair.f_Pair_first = dtb__362; B_dData_dPair.f_Pair_second = dtb__363 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = ((v_applyExtra dtb__360) dtb__363); B_dData_dPair.f_Pair_second = dtb__362 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 1508 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitLabel = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = (v_rowEntryParts e) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> e
  | B_dData_dMaybe.C_Maybe_Just (dtb__364) -> (match dtb__364 with
  | { B_dData_dPair.f_Pair_first = dtb__365; B_dData_dPair.f_Pair_second = dtb__366 } -> dtb__365
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1514 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitNameArg = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = (v_rowEntryParts e) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__367) -> (match dtb__367 with
  | { B_dData_dPair.f_Pair_first = dtb__368; B_dData_dPair.f_Pair_second = dtb__369 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__369))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1520 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLitNameExpr = (fun (e : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (match (v_rowLitNameArg e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__370) -> dtb__370
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EStr (Base_dIntrinsics.v_effDefaultInstance, (Frontend_dAst.v_detachedNodeRef sp)))
  | _ -> failwith "DT: impossible branch"
))

# 1543 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_wrapRowEntry = (fun (e : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effNamedName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ (((v_rowLitNameExpr e) sp), (B_dData_dList.C_List__x58__x58_ ((v_rowLitLabel e), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef sp))))

# 1539 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowConsEntry = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Base_dSource.t_Span) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__371, dtb__372, dtb__373) -> (match dtb__371 with
  | Frontend_dAst.C_Expr_EVar (dtb__374, dtb__375) -> (match dtb__372 with
  | B_dData_dList.C_List__x58__x58_ (dtb__376, dtb__377) -> (match dtb__377 with
  | B_dData_dList.C_List__x58__x58_ (dtb__378, dtb__379) -> (match dtb__379 with
  | B_dData_dList.C_List_Nil -> (if (dtb__374 = Base_dIntrinsics.v_effNamedName) then mc0 else ((v_wrapRowEntry mc0) mc1))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__380, dtb__381) -> ((Base_dCommon.v_bind ((((v_expandRowListLitGo mc0) mc1) dtb__381) mc3)) (fun (t : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, (Frontend_dAst.v_detachedNodeRef mc3))), (((v_rowConsArgs dtb__380) t) mc3), (Frontend_dAst.v_detachedNodeRef mc3)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef mc3)))))
  | _ -> failwith "DT: impossible branch"
))

# 1554 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstCtorOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> (match (((v_litFamilyCtor mc0) mc1) dtb__382) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__384) -> (B_dData_dMaybe.C_Maybe_Just (dtb__384))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_firstCtorOf mc0) mc1) dtb__383)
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__385) -> (match ((v_litFamilyCons ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__386) -> ((((v_expandRowListLitGo (Elab_dTypes.v_dtCtorName dtb__385)) (Elab_dTypes.v_dtCtorName dtb__386)) elems) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (match (((v_litFamilyCtor ec) fam) "Nil") with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__387) -> (match ((v_litFamilyCons ec) fam) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (fam))) fam)
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> ((((v_expandListLitGo (Elab_dTypes.v_dtCtorName dtb__387)) (Elab_dTypes.v_dtCtorName dtb__388)) elems) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1580 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_listLitFamily = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) -> (match ((Elab_dMeta.v_expectedFamilyOf ec) expected) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__389) -> dtb__389
  | B_dData_dMaybe.C_Maybe_Nothing -> Base_dIntrinsics.v_listFamilyName
  | _ -> failwith "DT: impossible branch"
))

# 1587 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_expandArgListLit = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (a : Frontend_dAst.t_Expr) -> (match (v_listLitElems a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__390) -> ((((v_expandListLit ec) ((v_listLitFamily ec) ((Elab_dTypes.v_forceVal ec) dom))) dtb__390) (Frontend_dAst.v_exprSpan a))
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
  | Core_dTerm.C_Value_VNeutral (dtb__391) -> (match dtb__391 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__392, dtb__393) -> (match dtb__393 with
  | B_dData_dList.C_List_Nil -> (dtb__392 = Base_dIntrinsics.v_intTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 1833 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNatTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__394) -> (match dtb__394 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__395, dtb__396) -> (match dtb__396 with
  | B_dData_dList.C_List_Nil -> (dtb__395 = Base_dIntrinsics.v_natTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 450 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_natLitCaseFast = (fun (ec : Elab_dTypes.t_Ec) (scrutTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (if ((v_isNatTy ec) scrutTy) then (v_natLitCaseAlts alts) else false) then (v_natLitCaseHasCatchAll alts) else false))

# 1840 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isFloatTy = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__397) -> (match dtb__397 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__398, dtb__399) -> (match dtb__399 with
  | B_dData_dList.C_List_Nil -> (dtb__398 = Base_dIntrinsics.v_floatTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 1302 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_skipArithSpecForExpected = (fun (ec : Elab_dTypes.t_Ec) (name : string) (expected : Core_dTerm.t_Value) -> (match ((Elab_dDict.v_numMethodOpName ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__400) -> (if ((v_isIntTy ec) expected) then false else (if ((v_isNatTy ec) expected) then false else (if ((v_isFloatTy ec) expected) then false else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VMeta (dtb__401, dtb__402) -> false
  | _ -> true
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1319 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_skipArithSpecForHint = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__403) -> (((v_skipArithSpecForExpected mc0) mc1) dtb__403)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1847 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_coerceTerm = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (if (if ((v_isIntTy ec) expected) then ((v_isNatTy ec) actual) else false) then (B_dData_dMaybe.C_Maybe_Just ((v_natToIntTerm term))) else B_dData_dMaybe.C_Maybe_Nothing))

# 1852 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_coerceNatOperands = (fun (ec : Elab_dTypes.t_Ec) (aTy : Core_dTerm.t_Value) (bTy : Core_dTerm.t_Value) (aTerm : Core_dTerm.t_Term) (bTerm : Core_dTerm.t_Term) -> (if (if ((v_isNatTy ec) aTy) then ((v_isNatTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = v_intTyValue; B_dData_dPair.f_Pair_second = v_intTyValue }; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (v_natToIntTerm aTerm); B_dData_dPair.f_Pair_second = (v_natToIntTerm bTerm) } })) else (if (if ((v_isNatTy ec) aTy) then ((v_isIntTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = v_intTyValue; B_dData_dPair.f_Pair_second = bTy }; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (v_natToIntTerm aTerm); B_dData_dPair.f_Pair_second = bTerm } })) else (if (if ((v_isIntTy ec) aTy) then ((v_isNatTy ec) bTy) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = aTy; B_dData_dPair.f_Pair_second = v_intTyValue }; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = aTerm; B_dData_dPair.f_Pair_second = (v_natToIntTerm bTerm) } })) else B_dData_dMaybe.C_Maybe_Nothing))))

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
  | Frontend_dAst.C_Expr_EInt (dtb__404, dtb__405) -> (B_dData_dMaybe.C_Maybe_Just (dtb__404))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2010 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isSimpleComp = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__406, dtb__407) -> true
  | _ -> false
))

# 2067 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_literalClassLower = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (className : string) (methodName : string) (lit : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let dictDom = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName className), (B_dData_dList.C_List__x58__x58_ (((Elab_dTypes.v_forceVal ec) expected), B_dData_dList.C_List_Nil)))))) in (let nd_uscrut9 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec) dictDom) sp) in (match nd_uscrut9 with
  | Base_dDiag.C_Check_OkC (dtb__408) -> (match dtb__408 with
  | { B_dData_dPair.f_Pair_first = dtb__409; B_dData_dPair.f_Pair_second = dtb__410 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (methodName, (Frontend_dAst.v_detachedNodeRef sp))), (B_dData_dList.C_List__x58__x58_ (lit, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef sp))); B_dData_dPair.f_Pair_second = dtb__410 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__411) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 2077 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_exprFormName = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EFloat (dtb__412, dtb__413) -> "EFloat"
  | Frontend_dAst.C_Expr_EInterp (dtb__414, dtb__415) -> "EInterp"
  | Frontend_dAst.C_Expr_EDo (dtb__416, dtb__417) -> "EDo"
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__418, dtb__419, dtb__420) -> "ERecUpdate"
  | Frontend_dAst.C_Expr_ERecord (dtb__421, dtb__422, dtb__423) -> "ERecord"
  | Frontend_dAst.C_Expr_EField (dtb__424, dtb__425, dtb__426) -> "EField"
  | Frontend_dAst.C_Expr_ELet (dtb__427, dtb__428, dtb__429, dtb__430) -> "ELet"
  | Frontend_dAst.C_Expr_ECase (dtb__431, dtb__432, dtb__433) -> "ECase"
  | Frontend_dAst.C_Expr_EIf (dtb__434, dtb__435, dtb__436, dtb__437) -> "EIf"
  | Frontend_dAst.C_Expr_EPi (dtb__438, dtb__439, dtb__440, dtb__441, dtb__442, dtb__443) -> "EPi"
  | Frontend_dAst.C_Expr_EApp (dtb__444, dtb__445, dtb__446) -> "EApp"
  | Frontend_dAst.C_Expr_ELam (dtb__447, dtb__448, dtb__449) -> "ELam"
  | Frontend_dAst.C_Expr_EStr (dtb__450, dtb__451) -> "EStr"
  | Frontend_dAst.C_Expr_EInt (dtb__452, dtb__453) -> "EInt"
  | Frontend_dAst.C_Expr_EVar (dtb__454, dtb__455) -> "EVar"
  | _ -> failwith "DT: impossible branch"
))

# 2113 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueCandidateMatches = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (target : string) -> (let nd_uscrut5 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__456) -> (match dtb__456 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__457) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) (dtb__457).Elab_dTypes.f_DtCtor_dtCtorType)) expected) with
  | Base_dDiag.C_Check_OkC (dtb__458) -> true
  | Base_dDiag.C_Check_ErrC (dtb__459) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__460) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__460)) expected) with
  | Base_dDiag.C_Check_OkC (dtb__461) -> true
  | Base_dDiag.C_Check_ErrC (dtb__462) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 2149 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripPiWithMetasFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then { B_dData_dPair.f_Pair_first = v; B_dData_dPair.f_Pair_second = ec } else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__463, dtb__464, dtb__465, dtb__466, dtb__467) -> (let m = (Elab_dTypes.v_ecNext ec) in (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__468; B_dData_dPair.f_Pair_second = dtb__469 } -> ((((v_stripPiWithMetasFuel (fuel - 1)) ctx) dtb__469) ((Core_dEval.v_applyClosure dtb__467) (Core_dTerm.C_Value_VMeta (m, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> { B_dData_dPair.f_Pair_first = v; B_dData_dPair.f_Pair_second = ec }
)))

# 2146 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_stripPiWithMetas = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_stripPiWithMetasFuel 64) ctx) ec) v))

# 2138 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueAppResultMatches = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (v : Core_dTerm.t_Value) -> (match (((v_stripPiWithMetas ctx) ec) v) with
  | { B_dData_dPair.f_Pair_first = dtb__470; B_dData_dPair.f_Pair_second = dtb__471 } -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl dtb__471)) (Elab_dTypes.v_ecSolsP dtb__471)) (Elab_dTypes.v_ctxDepth ctx)) dtb__470) expected) with
  | Base_dDiag.C_Check_OkC (dtb__472) -> true
  | Base_dDiag.C_Check_ErrC (dtb__473) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2130 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_overValueAppCandidateMatches = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (target : string) -> (let nd_uscrut5 = (((Elab_dMeta.v_valueLookup globals) ec) target) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__474) -> (match dtb__474 with
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__475) -> ((((v_overValueAppResultMatches ctx) ec) expected) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) (dtb__475).Elab_dTypes.f_DtCtor_dtCtorType))
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__476) -> ((((v_overValueAppResultMatches ctx) ec) expected) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__476))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 2163 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverValueAppTarget = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (short : string) (targets : string B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let nd_uscrut7 = ((B_dData_dList.v_filter ((((v_overValueAppCandidateMatches globals) ctx) ec) expected)) targets) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__477, dtb__478) -> (match dtb__478 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__477))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)))

# 2169 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverValueTarget = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (short : string) (targets : string B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let nd_uscrut7 = ((B_dData_dList.v_filter ((((v_overValueCandidateMatches globals) ctx) ec) expected)) targets) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__479, dtb__480) -> (match dtb__480 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__479))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (short, (Frontend_dReserved.v_joinWithAt targets)))) short) (Frontend_dReserved.v_joinWithAt targets))
)))

# 2475 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_patHasOverCtor = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__481, dtb__482, dtb__483) -> (v_anyFieldHasOverCtor dtb__482)
  | Frontend_dAst.C_Pat_PAs (dtb__484, dtb__485, dtb__486) -> (v_patHasOverCtor dtb__485)
  | Frontend_dAst.C_Pat_PCon (dtb__487, dtb__488, dtb__489) -> (if (Frontend_dReserved.v_isInternalSyntaxName dtb__487) then true else (v_anyPatHasOverCtor dtb__488))
  | _ -> false
))
# 2483 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_anyPatHasOverCtor = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__490, dtb__491) -> (if (v_patHasOverCtor dtb__490) then true else (v_anyPatHasOverCtor dtb__491))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 2488 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_anyFieldHasOverCtor = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__492, dtb__493) -> (match dtb__492 with
  | { B_dData_dPair.f_Pair_first = dtb__494; B_dData_dPair.f_Pair_second = dtb__495 } -> (if (v_patHasOverCtor dtb__495) then true else (v_anyFieldHasOverCtor dtb__493))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2493 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_clausesHaveOverCtor = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__496, dtb__497) -> (match dtb__496 with
  | { B_dData_dPair.f_Pair_first = dtb__498; B_dData_dPair.f_Pair_second = dtb__499 } -> (if (v_anyPatHasOverCtor dtb__498) then true else (v_clausesHaveOverCtor dtb__497))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2552 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_firstDomExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__500, dtb__501, dtb__502) -> (match dtb__500 with
  | Frontend_dAst.C_Expr_EVar (dtb__503, dtb__504) -> (if (dtb__503 = "->") then (match dtb__501 with
  | B_dData_dList.C_List__x58__x58_ (dtb__505, dtb__506) -> (B_dData_dMaybe.C_Maybe_Just (dtb__505))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EPi (dtb__507, dtb__508, dtb__509, dtb__510, dtb__511, dtb__512) -> (if dtb__508 then (v_firstDomExpr dtb__511) else (B_dData_dMaybe.C_Maybe_Just (dtb__510)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2557 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNatDomExpr = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__513) -> (match dtb__513 with
  | Frontend_dAst.C_Expr_EVar (dtb__514, dtb__515) -> (if (if (dtb__514 = "Nat") then true else (dtb__514 = "Nat.Nat")) then true else (dtb__514 = "Base.Data.Nat.Nat"))
  | _ -> false
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2548 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_sigStartsNat = (fun (mc0 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__516) -> (v_isNatDomExpr (v_firstDomExpr (dtb__516).Frontend_dAst.f_BindingSig_sigType))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2582 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_pairsToBindings = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__517, dtb__518) -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (B_dData_dPair.v_firstOf dtb__517); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal ((B_dData_dPair.v_secondOf dtb__517))); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty) }, (v_pairsToBindings dtb__518)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2588 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_altsToPairs = (fun (mc0 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__519, dtb__520) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (dtb__519).Frontend_dAst.f_Alt_altPat; B_dData_dPair.f_Pair_second = (dtb__519).Frontend_dAst.f_Alt_altBody }, (v_altsToPairs dtb__520)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 826 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprWith = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) (headMode : bool) (nameArg : Frontend_dAst.t_Expr) -> (let nd_uscrut6 = (v_handleOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__521) -> (match dtb__521 with
  | { B_dData_dPair.f_Pair_first = dtb__522; B_dData_dPair.f_Pair_second = dtb__523 } -> (match dtb__523 with
  | { B_dData_dPair.f_Pair_first = dtb__524; B_dData_dPair.f_Pair_second = dtb__525 } -> (let nd_uscrut17 = dtb__525 in (match nd_uscrut17 with
  | Frontend_dAst.C_Expr_ELam (dtb__526, dtb__527, dtb__528) -> (match dtb__526 with
  | B_dData_dList.C_List__x58__x58_ (dtb__529, dtb__530) -> (match dtb__530 with
  | B_dData_dList.C_List__x58__x58_ (dtb__531, dtb__532) -> (match dtb__527 with
  | Frontend_dAst.C_Expr_ECase (dtb__533, dtb__534, dtb__535) -> ((Base_dCommon.v_bind ((v_handleClauseFamilies ec) (v_altsToPairs dtb__534))) (fun (fam : string) -> (let nd_uscrut31 = (v_perfFamilyOfCanonical fam) in (match nd_uscrut31 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__536) -> (match dtb__536 with
  | C_PerfFamily_PerfFamily (dtb__537, dtb__538, dtb__539) -> ((Base_dCommon.v_bind ((((v_opFamilyArityOf globals) ec) dtb__537) (Frontend_dAst.v_nodeRefSpan sp))) (fun (k : int) -> (Base_dDiag.C_Check_OkC (((((((((v_handleCall headMode) nameArg) dtb__537) k) dtb__522) dtb__524) dtb__525) sp)))))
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
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "handle marker expected")
  | _ -> failwith "DT: impossible branch"
)))

# 842 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExpr = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_handleCallExprWith globals) ec) expr) sp) false) (Frontend_dAst.C_Expr_EVar ("_", sp))))

# 846 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprAt = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_handleCallExprWith globals) ec) expr) sp) true) (Frontend_dAst.C_Expr_EStr (Base_dIntrinsics.v_effDefaultInstance, sp))))

# 851 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_handleCallExprAtHole = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_handleCallExprWith globals) ec) expr) sp) true) (Frontend_dAst.C_Expr_EVar ("_", sp))))

# 2592 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_localClausesToPairs = (fun (mc0 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__540, dtb__541) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (dtb__540).Frontend_dAst.f_LocalClause_lcPats; B_dData_dPair.f_Pair_second = (dtb__540).Frontend_dAst.f_LocalClause_lcBody }, (v_localClausesToPairs dtb__541)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2497 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_expandLocalFunsF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.C_Check_OkC (e)) else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__542, dtb__543) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__542, dtb__543))))
  | Frontend_dAst.C_Expr_EInt (dtb__544, dtb__545) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__544, dtb__545))))
  | Frontend_dAst.C_Expr_EStr (dtb__546, dtb__547) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__546, dtb__547))))
  | Frontend_dAst.C_Expr_EFloat (dtb__548, dtb__549) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__548, dtb__549))))
  | Frontend_dAst.C_Expr_ELam (dtb__550, dtb__551, dtb__552) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__551)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__550, b2, dtb__552))))))
  | Frontend_dAst.C_Expr_EApp (dtb__553, dtb__554, dtb__555) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__553)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandLocalFunsF (fuel - 1)) ec)) dtb__554)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, dtb__555))))))))
  | Frontend_dAst.C_Expr_EPi (dtb__556, dtb__557, dtb__558, dtb__559, dtb__560, dtb__561) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__559)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__560)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__556, dtb__557, dtb__558, dom2, cod2, dtb__561))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__562, dtb__563, dtb__564, dtb__565) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandBindingF (fuel - 1)) ec)) dtb__562)) (fun (binds2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__563)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (binds2, body2, dtb__564, dtb__565))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__566, dtb__567, dtb__568) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__566)) (fun (scrut2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandAltF (fuel - 1)) ec)) dtb__567)) (fun (alts2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (scrut2, alts2, dtb__568))))))))
  | Frontend_dAst.C_Expr_EIf (dtb__569, dtb__570, dtb__571, dtb__572) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__569)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__570)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__571)) (fun (el2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, el2, dtb__572))))))))))
  | Frontend_dAst.C_Expr_EField (dtb__573, dtb__574, dtb__575) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__573)) (fun (base2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EField (base2, dtb__574, dtb__575))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__576, dtb__577, dtb__578) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (fun (fv : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (B_dData_dPair.v_secondOf (Obj.magic fv)))) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf (Obj.magic fv)); B_dData_dPair.f_Pair_second = v2 })))))) dtb__577)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (dtb__576, fields2, dtb__578))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__579, dtb__580, dtb__581) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) dtb__579)) (fun (base2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse (fun (fv : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (B_dData_dPair.v_secondOf (Obj.magic fv)))) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf (Obj.magic fv)); B_dData_dPair.f_Pair_second = v2 })))))) dtb__580)) (fun (fields2 : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (base2, fields2, dtb__581))))))))
  | Frontend_dAst.C_Expr_EDo (dtb__582, dtb__583) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandDoStmtF (fuel - 1)) ec)) dtb__582)) (fun (stmts2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (stmts2, dtb__583))))))
  | Frontend_dAst.C_Expr_EInterp (dtb__584, dtb__585) -> (Base_dDiag.C_Check_OkC (e))
  | _ -> failwith "DT: impossible branch"
)))
# 2519 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandBindingF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind (((v_expandBindingValueF (fuel - 1)) ec) b)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ b with Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (e2)) })))))
# 2530 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandBindingValueF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__586) -> (((v_expandLocalFunsF (fuel - 1)) ec) dtb__586)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__587) -> (let pairs = (v_localClausesToPairs dtb__587) in (if (v_clausesHaveOverCtor pairs) then ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan (b).Frontend_dAst.f_Binding_bindRef)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor ("constructor pattern", "local function needs an explicit signature"))) "constructor pattern") "local function needs an explicit signature") else (if (if (Elab_dMatch.v_allPIntFirstCol pairs) then (v_sigStartsNat (b).Frontend_dAst.f_Binding_bindSig) else false) then (let missing = (if (Elab_dMatch.v_firstPIntHasZero pairs) then (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natSuccCtor) else (Frontend_dAst.v_ctorDisplayName Base_dIntrinsics.v_natZeroCtor)) in (((Base_dDiagnostics_dTc.v_tcErr1 (Elab_dMatch.v_firstPatSpan pairs)) (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive (missing))) missing)) else ((Elab_dMatch.v_multiToExpr (Elab_dMeta.v_ctorFamilyTable ec)) pairs))))
  | _ -> failwith "DT: impossible branch"
))
# 2564 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandAltF = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (alt : Frontend_dAst.t_Alt) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (fuel - 1)) ec) (alt).Frontend_dAst.f_Alt_altBody)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ({ alt with Frontend_dAst.f_Alt_altBody = b2 })))))
# 2570 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_expandDoStmtF = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_DoStmt) -> (match mc2 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__588, dtb__589) -> ((Base_dCommon.v_bind ((Base_dCommon.v_traverse ((v_expandBindingF (mc0 - 1)) mc1)) dtb__588)) (fun (b2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (b2, dtb__589))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__590, dtb__591) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (mc0 - 1)) mc1) dtb__590)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (v2, dtb__591))))))
  | Frontend_dAst.C_DoStmt_DBind (dtb__592, dtb__593, dtb__594) -> ((Base_dCommon.v_bind (((v_expandLocalFunsF (mc0 - 1)) mc1) dtb__593)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (dtb__592, v2, dtb__594))))))
  | _ -> failwith "DT: impossible branch"
))

# 2604 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindingToExpr = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (b : Frontend_dAst.t_Binding) -> ((Base_dCommon.v_bind (((v_expandBindingValueF (fuel - 1)) ec) b)) (fun (value : Frontend_dAst.t_Expr) -> (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__595) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsAscribe), (dtb__595).Frontend_dAst.f_BindingSig_sigRef)), (B_dData_dList.C_List__x58__x58_ (value, (B_dData_dList.C_List__x58__x58_ ((dtb__595).Frontend_dAst.f_BindingSig_sigType, B_dData_dList.C_List_Nil)))), (dtb__595).Frontend_dAst.f_BindingSig_sigRef))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (value))
  | _ -> failwith "DT: impossible branch"
))))

# 2597 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_letBindsToPairs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__596, dtb__597) -> ((Base_dCommon.v_bind (((v_bindingToExpr mc0) mc1) dtb__596)) (fun (e : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (mc0 - 1)) mc1) dtb__597)) (fun (r : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (dtb__596).Frontend_dAst.f_Binding_bindPat; B_dData_dPair.f_Pair_second = e }, r))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 2747 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_stripPisWithMetas = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__598, dtb__599, dtb__600, dtb__601, dtb__602) -> (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__603; B_dData_dPair.f_Pair_second = dtb__604 } -> ((((v_stripPisWithMetas (fuel - 1)) ctx) dtb__604) ((Core_dEval.v_applyClosure dtb__602) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__603)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = v; B_dData_dPair.f_Pair_second = ec }))
)))

# 2762 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isMetaHeadedValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VMeta (dtb__605, dtb__606) -> true
  | _ -> false
))

# 2769 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isRigidHeadValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VFloat (dtb__607) -> false
  | Core_dTerm.C_Value_VIf (dtb__608, dtb__609, dtb__610) -> false
  | Core_dTerm.C_Value_VBool (dtb__611) -> false
  | Core_dTerm.C_Value_VStr (dtb__612) -> false
  | Core_dTerm.C_Value_VNat (dtb__613) -> false
  | Core_dTerm.C_Value_VInt (dtb__614) -> false
  | Core_dTerm.C_Value_VProj (dtb__615, dtb__616, dtb__617, dtb__618, dtb__619) -> false
  | Core_dTerm.C_Value_VCase (dtb__620, dtb__621) -> false
  | Core_dTerm.C_Value_VApp (dtb__622, dtb__623) -> false
  | Core_dTerm.C_Value_VMeta (dtb__624, dtb__625) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__626) -> (match dtb__626 with
  | Core_dTerm.C_Neutral_NVar (dtb__627, dtb__628, dtb__629) -> true
  | Core_dTerm.C_Neutral_NGlobal (dtb__630, dtb__631) -> true
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VLam (dtb__632, dtb__633, dtb__634) -> false
  | Core_dTerm.C_Value_VPi (dtb__635, dtb__636, dtb__637, dtb__638, dtb__639) -> false
  | Core_dTerm.C_Value_VType (dtb__640) -> false
  | Core_dTerm.C_Value_VCon (dtb__641, dtb__642) -> true
  | _ -> failwith "DT: impossible branch"
)))

# 2793 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_remainingExplicitPis = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then 0 else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__643, dtb__644, dtb__645, dtb__646, dtb__647) -> (let v2 = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__643, (Elab_dTypes.v_ctxDepth ctx), B_dData_dList.C_List_Nil)))) in (let rest = ((((v_remainingExplicitPis (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__647) v2)) in (if dtb__644 then rest else (rest + 1))))
  | _ -> 0
)))

# 2811 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_tryUseHint = (fun (ctx : Elab_dTypes.t_Ctx) (expected : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) (piTy : Core_dTerm.t_Value) -> (let nd_uscrut4 = ((((v_stripPisWithMetas 64) ctx) ec) piTy) in (match nd_uscrut4 with
  | Base_dDiag.C_Check_OkC (dtb__648) -> (match dtb__648 with
  | { B_dData_dPair.f_Pair_first = dtb__649; B_dData_dPair.f_Pair_second = dtb__650 } -> (let forcedRes = ((Elab_dTypes.v_forceVal dtb__650) dtb__649) in (if ((v_isMetaHeadedValue dtb__650) forcedRes) then (if ((v_isRigidHeadValue dtb__650) expected) then (match ((((Elab_dMeta.v_convEc dtb__650) (Elab_dTypes.v_ctxDepth ctx)) expected) forcedRes) with
  | Base_dDiag.C_Check_ErrC (dtb__651) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiag.C_Check_OkC (dtb__652) -> (B_dData_dMaybe.C_Maybe_Just (dtb__652))
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__653) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 2858 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_effRowAndResult = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__654) -> (match dtb__654 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__655, dtb__656) -> (match dtb__656 with
  | B_dData_dList.C_List__x58__x58_ (dtb__657, dtb__658) -> (match dtb__658 with
  | B_dData_dList.C_List__x58__x58_ (dtb__659, dtb__660) -> (if (dtb__655 = Base_dIntrinsics.v_effTypeName) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__657; B_dData_dPair.f_Pair_second = dtb__659 })) else B_dData_dMaybe.C_Maybe_Nothing)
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__661) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_firstOf dtb__661)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2871 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isNilRowValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VCon (dtb__662, dtb__663) -> (dtb__662 = Base_dIntrinsics.v_effRowNilCtor)
  | _ -> false
))

# 2878 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryLabelTail = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VCon (dtb__664, dtb__665) -> (if (dtb__664 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut3 = dtb__665 in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__666, dtb__667) -> (match dtb__667 with
  | B_dData_dList.C_List__x58__x58_ (dtb__668, dtb__669) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__666; B_dData_dPair.f_Pair_second = dtb__668 }))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__670, dtb__671) -> ((v_labelHeadArgs (String.concat "" [mc0; " "; ((Core_dEval.v_showValueAt 6) dtb__670)])) dtb__671)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 2893 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowLabelText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__672) -> (match dtb__672 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__673, dtb__674) -> ((v_labelHeadArgs (v_shortGlobalName dtb__673)) dtb__674)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)))

# 2904 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowNameText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VStr (dtb__675) -> dtb__675
  | _ -> ((Core_dEval.v_showValueAt 6) v)
))

# 2911 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_rowEntryText = (fun (ec : Elab_dTypes.t_Ec) (n : Core_dTerm.t_Value) (h : Core_dTerm.t_Value) -> (if (((v_rowNameText ec) n) = "default") then ((v_rowLabelText ec) h) else (String.concat "" [((v_rowLabelText ec) h); "@"; ((v_rowNameText ec) n)])))

# 2919 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_namedLabelParts = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__676) -> (match dtb__676 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__677, dtb__678) -> (if (dtb__677 = Base_dIntrinsics.v_effNamedName) then (let nd_uscrut6 = dtb__678 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__679, dtb__680) -> (match dtb__680 with
  | B_dData_dList.C_List__x58__x58_ (dtb__681, dtb__682) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__679; B_dData_dPair.f_Pair_second = dtb__681 }))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__683) -> (match dtb__683 with
  | { B_dData_dPair.f_Pair_first = dtb__684; B_dData_dPair.f_Pair_second = dtb__685 } -> (((v_rowEntryText ec) dtb__684) dtb__685)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 2938 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowEffectLabels = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (row : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) row) with
  | Core_dTerm.C_Value_VCon (dtb__686, dtb__687) -> (if (dtb__686 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil)) else (if (dtb__686 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut5 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__686, dtb__687))) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__688) -> (match dtb__688 with
  | { B_dData_dPair.f_Pair_first = dtb__689; B_dData_dPair.f_Pair_second = dtb__690 } -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) dtb__689) then B_dData_dMaybe.C_Maybe_Nothing else (match (((v_rowEffectLabels (fuel - 1)) ec) dtb__690) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__691) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (((v_rowEntryTextOf ec) dtb__689), dtb__691))))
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
  | Core_dTerm.C_Value_VCon (dtb__692, dtb__693) -> (if (dtb__692 = Base_dIntrinsics.v_effRowNilCtor) then B_dData_dList.C_List_Nil else (if (dtb__692 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut5 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__692, dtb__693))) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__694) -> (match dtb__694 with
  | { B_dData_dPair.f_Pair_first = dtb__695; B_dData_dPair.f_Pair_second = dtb__696 } -> (let rest = (((v_rowNonDefaultHostEntries (fuel - 1)) ec) dtb__696) in (let nd_uscrut13 = ((v_namedLabelParts ec) dtb__695) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> rest
  | B_dData_dMaybe.C_Maybe_Just (dtb__697) -> (match dtb__697 with
  | { B_dData_dPair.f_Pair_first = dtb__698; B_dData_dPair.f_Pair_second = dtb__699 } -> (let nd_uscrut20 = ((Elab_dTypes.v_forceVal ec) dtb__699) in (match nd_uscrut20 with
  | Core_dTerm.C_Value_VNeutral (dtb__700) -> (match dtb__700 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__701, dtb__702) -> (if (Base_dIntrinsics.v_isBuiltinEffectTag dtb__701) then (if (((v_rowNameText ec) dtb__698) = "default") then rest else (B_dData_dList.C_List__x58__x58_ ((((v_rowEntryText ec) dtb__698) dtb__699), rest))) else rest)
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
  | B_dData_dList.C_List__x58__x58_ (dtb__703, dtb__704) -> (match dtb__704 with
  | B_dData_dList.C_List_Nil -> dtb__703
  | _ -> (String.concat "" [dtb__703; ", "; (v_joinEffectLabels dtb__704)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 2998 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_unhandledEffectLabel = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) -> (match (v_effRowOfValue ((Elab_dTypes.v_forceVal ec) expected)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__705) -> (if ((v_isNilRowValue ec) dtb__705) then (match (v_effRowOfValue ((Elab_dTypes.v_forceVal ec) actual)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__706) -> (match (((v_rowEffectLabels 64) ec) dtb__706) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__707) -> (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) dtb__707) B_dData_dList.C_List_Nil) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb__707)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 3020 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_sameLabelValue = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (let defs = (Elab_dTypes.v_ecDefTbl ec) in (let sols = (Elab_dTypes.v_ecSolsP ec) in (let fa = ((((Core_dEval.v_forceLabelArgs defs) sols) Core_dTerm.v_defaultFuel) a) in (let fb = ((((Core_dEval.v_forceLabelArgs defs) sols) Core_dTerm.v_defaultFuel) b) in (let nd_uscrut7 = (((Core_dEval.v_valueEqFuel Core_dTerm.v_defaultFuel) fa) fb) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__708) -> (if dtb__708 then true else false)
  | _ -> false
)))))))

# 3031 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowContainsValue = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (expected : Core_dTerm.t_Value) (label : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VCon (dtb__709, dtb__710) -> (if (dtb__709 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut6 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__709, dtb__710))) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__711) -> (match dtb__711 with
  | { B_dData_dPair.f_Pair_first = dtb__712; B_dData_dPair.f_Pair_second = dtb__713 } -> (if (((v_sameLabelValue ec) label) dtb__712) then true else ((((v_rowContainsValue ec) (fuel - 1)) ((Elab_dTypes.v_forceVal ec) dtb__713)) label))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false)
  | _ -> false
)))

# 3046 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_rowSubValue = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (actual : Core_dTerm.t_Value) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) actual) with
  | Core_dTerm.C_Value_VCon (dtb__714, dtb__715) -> (if (dtb__714 = Base_dIntrinsics.v_effRowNilCtor) then true else (if (dtb__714 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut6 = (v_rowEntryLabelTail (Core_dTerm.C_Value_VCon (dtb__714, dtb__715))) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__716) -> (match dtb__716 with
  | { B_dData_dPair.f_Pair_first = dtb__717; B_dData_dPair.f_Pair_second = dtb__718 } -> (if ((((v_rowContainsValue ec) (fuel - 1)) expected) dtb__717) then ((((v_rowSubValue ec) (fuel - 1)) ((Elab_dTypes.v_forceVal ec) dtb__718)) expected) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false))
  | _ -> false
)))

# 3110 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_weakenLabelTerm = (fun (d : int) (label : Core_dTerm.t_Value) (tailF : Core_dTerm.t_Value) (result : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_effWeakenName)), ((Core_dEval.v_quote d) label), Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) tailF), Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) result), Core_dTerm.C_Rig_Rig0)), term, Core_dTerm.C_Rig_RigOmega)))

# 3066 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_tryEffLift = (fun (ctx : Elab_dTypes.t_Ctx) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) (term : Core_dTerm.t_Term) -> (match (((Elab_dMeta.v_globalsLookup Base_dIntrinsics.v_effWeakenName) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__719) -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (match (v_effRowAndResult ((Elab_dTypes.v_forceVal ec) expected)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__720) -> (let nd_uscrut11 = (v_rowEntryLabelTail ((Elab_dTypes.v_forceVal ec) (B_dData_dPair.v_firstOf dtb__720))) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__721) -> (match dtb__721 with
  | { B_dData_dPair.f_Pair_first = dtb__722; B_dData_dPair.f_Pair_second = dtb__723 } -> (let tailF = ((Elab_dTypes.v_forceVal ec) dtb__723) in (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) tailF) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_effRowAndResult ((Elab_dTypes.v_forceVal ec) actual)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__724) -> (match ((((Elab_dMeta.v_convEc ec) d) (B_dData_dPair.v_secondOf dtb__720)) (B_dData_dPair.v_secondOf dtb__724)) with
  | Base_dDiag.C_Check_ErrC (dtb__725) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiag.C_Check_OkC (dtb__726) -> (let actualRow = (B_dData_dPair.v_firstOf dtb__724) in (if ((((v_rowSubValue dtb__726) 64) actualRow) (B_dData_dPair.v_firstOf dtb__720)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = term; B_dData_dPair.f_Pair_second = dtb__726 })) else (if ((v_isNilRowValue dtb__726) actualRow) then (match (((Elab_dMeta.v_globalsLookup Base_dIntrinsics.v_effRaiseName) globals) dtb__726) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__727) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_effRaiseName)), ((Core_dEval.v_quote d) (B_dData_dPair.v_firstOf dtb__720)), Core_dTerm.C_Rig_Rig0)), ((Core_dEval.v_quote d) (B_dData_dPair.v_secondOf dtb__720)), Core_dTerm.C_Rig_Rig0)), term, Core_dTerm.C_Rig_RigOmega)); B_dData_dPair.f_Pair_second = dtb__726 }))
  | _ -> failwith "DT: impossible branch"
) else (match ((((Elab_dMeta.v_convEc dtb__726) d) actualRow) tailF) with
  | Base_dDiag.C_Check_ErrC (dtb__728) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiag.C_Check_OkC (dtb__729) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (((((v_weakenLabelTerm d) dtb__722) tailF) (B_dData_dPair.v_secondOf dtb__720)) term); B_dData_dPair.f_Pair_second = dtb__729 }))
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
let v_typeHeadTerm = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((Elab_dMeta.v_dtDataLookup name) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__730) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__730) then (Core_dTerm.C_Term_TRecord (name, B_dData_dList.C_List_Nil)) else (Core_dTerm.C_Term_TGlobal (name)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (name))
  | _ -> failwith "DT: impossible branch"
))

# 3234 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_typeAppTerm = (fun (ec : Elab_dTypes.t_Ec) (name : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match ((Elab_dMeta.v_dtDataLookup name) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__731) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__731) then (Core_dTerm.C_Term_TRecord (name, args)) else ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (name))) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal (name))) args)
  | _ -> failwith "DT: impossible branch"
))

# 3549 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strFromIntTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("strFromInt")), t, Core_dTerm.C_Rig_Rig1)))

# 3553 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strFromFloatTerm = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("strFromFloat")), t, Core_dTerm.C_Rig_Rig1)))

# 3556 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_strTyValue = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_strTypeName, B_dData_dList.C_List_Nil))))

# 3559 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_isStringTyValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__732) -> (match dtb__732 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__733, dtb__734) -> (match dtb__734 with
  | B_dData_dList.C_List_Nil -> (dtb__733 = Base_dIntrinsics.v_strTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 3641 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorSpineOfType = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TGlobal (dtb__735) -> { B_dData_dPair.f_Pair_first = dtb__735; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | Core_dTerm.C_Term_TRecord (dtb__736, dtb__737) -> { B_dData_dPair.f_Pair_first = dtb__736; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb__737) }
  | Core_dTerm.C_Term_TApp (dtb__738, dtb__739, dtb__740) -> (match (v_ctorSpineOfType dtb__738) with
  | { B_dData_dPair.f_Pair_first = dtb__741; B_dData_dPair.f_Pair_second = dtb__742 } -> { B_dData_dPair.f_Pair_first = dtb__741; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__742) (B_dData_dList.C_List__x58__x58_ (dtb__739, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
))

# 3637 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorResultArgs = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__743, dtb__744, dtb__745, dtb__746, dtb__747) -> (v_ctorResultArgs dtb__747)
  | _ -> (B_dData_dPair.v_secondOf (v_ctorSpineOfType mc0))
))

# 3649 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_dropPis = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__748, dtb__749, dtb__750, dtb__751, dtb__752) -> (v_dropPis dtb__752)
  | _ -> mc0
))

# 3653 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_identityArgs = (fun (mc0 : int) (mc1 : int) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__753, dtb__754) -> (match dtb__753 with
  | Core_dTerm.C_Term_TVar (dtb__755, dtb__756, dtb__757) -> (if (dtb__756 = ((mc1 - 1) - mc0)) then (((v_identityArgs (mc0 + 1)) mc1) dtb__754) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 3663 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorIdentitySpine = (fun (fam : string) (ctor : Elab_dTypes.t_DtCtor) -> (let k = (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope ctor)) in (let args = (v_ctorResultArgs (Elab_dTypes.v_dtCtorType ctor)) in (match (v_ctorSpineOfType (v_dropPis (Elab_dTypes.v_dtCtorType ctor))) with
  | { B_dData_dPair.f_Pair_first = dtb__758; B_dData_dPair.f_Pair_second = dtb__759 } -> (if (dtb__758 = fam) then (if ((B_dData_dList.v_length args) > 0) then (if ((B_dData_dList.v_length args) <= k) then (((v_identityArgs 0) k) args) else false) else false) else false)
  | _ -> failwith "DT: impossible branch"
))))

# 3679 "Vuna/Compiler/Elab/Term/Impl.vuna"
let[@tail_mod_cons] rec v_takeRigsGo = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__760, dtb__761) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((B_dData_dPair.v_secondOf dtb__760), ((v_takeRigsGo (mc0 - 1)) dtb__761))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3676 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_takeRigs = (fun (n : int) (bs : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((v_takeRigsGo n) bs))

# 3697 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_ctorFamilyArgsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) (mc3 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc4 : int) (mc5 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__762, dtb__763) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__764, dtb__765) -> (match ((Elab_dTypes.v_forceVal mc0) mc1) with
  | Core_dTerm.C_Value_VPi (dtb__766, dtb__767, dtb__768, dtb__769, dtb__770) -> (if dtb__767 then ((((((v_ctorFamilyArgsGo mc0) ((Core_dEval.v_applyClosure dtb__770) dtb__762)) dtb__763) dtb__765) mc4) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((Core_dEval.v_quote mc4) dtb__762); B_dData_dPair.f_Pair_second = dtb__764 }, mc5))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc5); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc0 } }))
  | _ -> failwith "DT: impossible branch"
))

# 3683 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_ctorFamilyArgs = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ctor : Elab_dTypes.t_DtCtor) (expected : Core_dTerm.t_Value) -> (let fam = (Elab_dTypes.v_dtCtorFamily ctor) in (if ((v_ctorIdentitySpine fam) ctor) then (let nd_uscrut5 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut5 with
  | Core_dTerm.C_Value_VNeutral (dtb__771) -> (match dtb__771 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__772, dtb__773) -> (let arity = (B_dData_dList.v_length (v_ctorResultArgs (Elab_dTypes.v_dtCtorType ctor))) in (if (dtb__772 = fam) then (if ((B_dData_dList.v_length dtb__773) = arity) then ((((((v_ctorFamilyArgsGo ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType ctor))) dtb__773) ((v_takeRigs arity) (Elab_dTypes.v_dtCtorTelescope ctor))) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 3715 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverPatFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat) -> (let dtnat__774 = mc0 in (if (dtnat__774 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__775 = (dtnat__774 - 1) in (match mc4 with
  | Frontend_dAst.C_Pat_PCon (dtb__776, dtb__777, dtb__778) -> (let nd_uscrut9 = (Frontend_dReserved.v_classify dtb__776) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__779) -> (match dtb__779 with
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__780, dtb__781) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor mc1) (Frontend_dAst.v_nodeRefSpan dtb__778)) (B_dData_dMaybe.C_Maybe_Just (mc3))) dtb__780) dtb__781)) (fun (target : string) -> (((((((v_resolveCtorPatFuel dtb__775) mc1) mc2) mc3) target) dtb__777) (Frontend_dAst.v_nodeRefSpan dtb__778))))
  | Frontend_dReserved.C_Reserved_RsListCons -> (match ((v_litFamilyCons mc1) ((v_listLitFamily mc1) mc3)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__782) -> (((((((v_resolveCtorPatFuel dtb__775) mc1) mc2) mc3) (Elab_dTypes.v_dtCtorName dtb__782)) dtb__777) (Frontend_dAst.v_nodeRefSpan dtb__778))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Frontend_dAst.C_Pat_PCon ("__list_literal__", dtb__777, dtb__778)); B_dData_dPair.f_Pair_second = mc1 }))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dReserved.C_Reserved_RsListNil -> (match (((v_litFamilyCtor mc1) ((v_listLitFamily mc1) mc3)) "Nil") with
  | B_dData_dMaybe.C_Maybe_Just (dtb__783) -> (((((((v_resolveCtorPatFuel dtb__775) mc1) mc2) mc3) (Elab_dTypes.v_dtCtorName dtb__783)) dtb__777) (Frontend_dAst.v_nodeRefSpan dtb__778))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Frontend_dAst.C_Pat_PCon ("__list_literal__", dtb__777, dtb__778)); B_dData_dPair.f_Pair_second = mc1 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((((((v_resolveCtorPatFuel dtb__775) mc1) mc2) mc3) dtb__776) dtb__777) (Frontend_dAst.v_nodeRefSpan dtb__778))
)
  | _ -> (((((((v_resolveCtorPatFuel dtb__775) mc1) mc2) mc3) dtb__776) dtb__777) (Frontend_dAst.v_nodeRefSpan dtb__778))
))
  | Frontend_dAst.C_Pat_PInt (dtb__784, dtb__785) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc1 }))
  | Frontend_dAst.C_Pat_PAs (dtb__786, dtb__787, dtb__788) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc1 }))
  | Frontend_dAst.C_Pat_PRecord (dtb__789, dtb__790, dtb__791) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc1 }))
  | Frontend_dAst.C_Pat_PVar (dtb__792, dtb__793) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc1 }))
  | Frontend_dAst.C_Pat_PWild (dtb__794) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc1 }))
  | Frontend_dAst.C_Pat_PStr (dtb__795, dtb__796) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc1 }))
  | _ -> failwith "DT: impossible branch"
)))))
# 3742 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolveCtorPatFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : string) (mc5 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc6 : Base_dSource.t_Span) -> (let dtnat__797 = mc0 in (if (dtnat__797 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__798 = (dtnat__797 - 1) in (match ((Elab_dMeta.v_dtCtorLookupEc mc1) mc4) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Frontend_dAst.C_Pat_PCon (mc4, mc5, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dPair.f_Pair_second = mc1 }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__799) -> (let nd_uscrut10 = ((((v_ctorFamilyArgs mc1) mc2) dtb__799) mc3) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__800) -> (match dtb__800 with
  | { B_dData_dPair.f_Pair_first = dtb__801; B_dData_dPair.f_Pair_second = dtb__802 } -> (match dtb__802 with
  | { B_dData_dPair.f_Pair_first = dtb__803; B_dData_dPair.f_Pair_second = dtb__804 } -> ((Base_dCommon.v_bind (((((v_resolvePatArgsFuel dtb__798) dtb__804) mc2) dtb__803) mc5)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__805; B_dData_dPair.f_Pair_second = dtb__806 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Frontend_dAst.C_Pat_PCon (mc4, dtb__805, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dPair.f_Pair_second = dtb__806 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Frontend_dAst.C_Pat_PCon (mc4, mc5, (Frontend_dAst.v_detachedNodeRef mc6))); B_dData_dPair.f_Pair_second = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
# 3758 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_resolvePatArgsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__807 = mc0 in (if (dtnat__807 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__808 = (dtnat__807 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc1 }))
  | B_dData_dList.C_List__x58__x58_ (dtb__809, dtb__810) -> (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__811, dtb__812, dtb__813, dtb__814, dtb__815) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__811, (Elab_dTypes.v_ctxDepth mc2), B_dData_dList.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__811) dtb__814) mc2) in (let ty2 = ((Core_dEval.v_applyClosure dtb__815) v) in (if dtb__812 then (((((v_resolvePatArgsFuel dtb__808) mc1) ctx2) ty2) (B_dData_dList.C_List__x58__x58_ (dtb__809, dtb__810))) else ((Base_dCommon.v_bind (((((v_resolveOverPatFuel dtb__808) mc1) mc2) dtb__814) dtb__809)) (fun (p : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__816; B_dData_dPair.f_Pair_second = dtb__817 } -> ((Base_dCommon.v_bind (((((v_resolvePatArgsFuel dtb__808) dtb__817) ctx2) ty2) dtb__810)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__818; B_dData_dPair.f_Pair_second = dtb__819 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__816, dtb__818)); B_dData_dPair.f_Pair_second = dtb__819 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc1 }))
)
  | _ -> failwith "DT: impossible branch"
)))))

# 3790 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverAltsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtnat__820 = mc0 in (if (dtnat__820 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__821 = (dtnat__820 - 1) in (let nd_uscrut6 = mc4 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__822, dtb__823) -> (match dtb__822 with
  | { B_dData_dPair.f_Pair_first = dtb__824; B_dData_dPair.f_Pair_second = dtb__825 } -> ((Base_dCommon.v_bind (((((v_resolveOverPatFuel (bi_natFromInt 512)) mc1) mc2) mc3) dtb__824)) (fun (p : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__826; B_dData_dPair.f_Pair_second = dtb__827 } -> ((Base_dCommon.v_bind (((((v_resolveOverAltsGo dtb__821) dtb__827) mc2) mc3) dtb__823)) (fun (q : ((Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__828; B_dData_dPair.f_Pair_second = dtb__829 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__826; B_dData_dPair.f_Pair_second = dtb__825 }, dtb__828)); B_dData_dPair.f_Pair_second = dtb__829 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc1 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 3786 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverAlts = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((((v_resolveOverAltsGo (bi_natFromInt 512)) ec) ctx) ty) alts))

# 3832 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveClausePatsFuel = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let dtnat__830 = mc0 in (if (dtnat__830 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__831 = (dtnat__830 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc1 }))
  | B_dData_dList.C_List__x58__x58_ (dtb__832, dtb__833) -> (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__834, dtb__835, dtb__836, dtb__837, dtb__838) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__834, (Elab_dTypes.v_ctxDepth mc2), B_dData_dList.C_List_Nil)))) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__834) dtb__837) mc2) in (let ty2 = ((Core_dEval.v_applyClosure dtb__838) v) in (if dtb__835 then (((((v_resolveClausePatsFuel dtb__831) mc1) ctx2) ty2) (B_dData_dList.C_List__x58__x58_ (dtb__832, dtb__833))) else ((Base_dCommon.v_bind (((((v_resolveOverPatFuel dtb__831) mc1) mc2) dtb__837) dtb__832)) (fun (q : (Frontend_dAst.t_Pat, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__839; B_dData_dPair.f_Pair_second = dtb__840 } -> ((Base_dCommon.v_bind (((((v_resolveClausePatsFuel dtb__831) dtb__840) ctx2) ty2) dtb__833)) (fun (r : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match r with
  | { B_dData_dPair.f_Pair_first = dtb__841; B_dData_dPair.f_Pair_second = dtb__842 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__839, dtb__841)); B_dData_dPair.f_Pair_second = dtb__842 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc1 }))
)
  | _ -> failwith "DT: impossible branch"
)))))

# 3814 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_resolveOverFunPatsGo = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) (mc4 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtnat__843 = mc0 in (if (dtnat__843 = 0) then (Base_dDiag.v_icFuel "pattern resolve") else (let dtb__844 = (dtnat__843 - 1) in (let nd_uscrut6 = mc4 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__845, dtb__846) -> (match dtb__845 with
  | { B_dData_dPair.f_Pair_first = dtb__847; B_dData_dPair.f_Pair_second = dtb__848 } -> ((Base_dCommon.v_bind (((((v_resolveClausePatsFuel (bi_natFromInt 512)) mc1) mc2) mc3) dtb__847)) (fun (q : (Frontend_dAst.t_Pat B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__849; B_dData_dPair.f_Pair_second = dtb__850 } -> ((Base_dCommon.v_bind (((((v_resolveOverFunPatsGo dtb__844) dtb__850) mc2) mc3) dtb__846)) (fun (r : ((Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match r with
  | { B_dData_dPair.f_Pair_first = dtb__851; B_dData_dPair.f_Pair_second = dtb__852 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__849; B_dData_dPair.f_Pair_second = dtb__848 }, dtb__851)); B_dData_dPair.f_Pair_second = dtb__852 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc1 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 3809 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_resolveOverFunPats = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (expected : Core_dTerm.t_Value) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((((v_resolveOverFunPatsGo (bi_natFromInt 512)) ec) ctx) expected) clauses))

# 3913 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doMarkerHead = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__853, dtb__854, dtb__855) -> (match dtb__853 with
  | Frontend_dAst.C_Expr_EVar (dtb__856, dtb__857) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__856) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__858) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 3936 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_decodeDoChain = (fun (fuel : int) (canonical : string) (acc : t_DoChainStep B_dData_dList.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut4 = expr in (match nd_uscrut4 with
  | Frontend_dAst.C_Expr_EApp (dtb__859, dtb__860, dtb__861) -> (match dtb__859 with
  | Frontend_dAst.C_Expr_EVar (dtb__862, dtb__863) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__862) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse acc); B_dData_dPair.f_Pair_second = expr }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__864) -> (if (canonical <> dtb__864) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut12 = dtb__860 in (match nd_uscrut12 with
  | B_dData_dList.C_List__x58__x58_ (dtb__865, dtb__866) -> (match dtb__866 with
  | B_dData_dList.C_List__x58__x58_ (dtb__867, dtb__868) -> (match dtb__867 with
  | Frontend_dAst.C_Expr_ELam (dtb__869, dtb__870, dtb__871) -> (match dtb__869 with
  | B_dData_dList.C_List__x58__x58_ (dtb__872, dtb__873) -> (match dtb__872 with
  | { B_dData_dPair.f_Pair_first = dtb__874; B_dData_dPair.f_Pair_second = dtb__875 } -> (match dtb__873 with
  | B_dData_dList.C_List_Nil -> (match dtb__868 with
  | B_dData_dList.C_List_Nil -> ((((v_decodeDoChain (fuel - 1)) dtb__864) (B_dData_dList.C_List__x58__x58_ ((C_DoChainStep_DoChainStep (dtb__874, dtb__865, (Frontend_dAst.v_nodeRefSpan dtb__863), dtb__875)), acc))) dtb__870)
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
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse acc); B_dData_dPair.f_Pair_second = expr }))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse acc); B_dData_dPair.f_Pair_second = expr }))
))))

# 3955 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_decodeDoBlock = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__876, dtb__877, dtb__878) -> (match dtb__876 with
  | Frontend_dAst.C_Expr_EVar (dtb__879, dtb__880) -> (match (Frontend_dReserved.v_doSyntaxCanonical dtb__879) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__881) -> (let nd_uscrut8 = ((((v_decodeDoChain 4096) dtb__881) B_dData_dList.C_List_Nil) mc0) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__882) -> (match dtb__882 with
  | { B_dData_dPair.f_Pair_first = dtb__883; B_dData_dPair.f_Pair_second = dtb__884 } -> (B_dData_dMaybe.C_Maybe_Just ({ f_DoChain_doChainCanonical = dtb__881; f_DoChain_doChainSteps = dtb__883; f_DoChain_doChainLast = dtb__884; f_DoChain_doChainSpan = (Frontend_dAst.v_nodeRefSpan dtb__880) }))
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

# 3967 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_doChainBuild = (fun (mc0 : string) (mc1 : t_DoChainStep B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) (mc3 : Base_dSource.t_Span) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__885, dtb__886) -> (match dtb__885 with
  | C_DoChainStep_DoChainStep (dtb__887, dtb__888, dtb__889, dtb__890) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef dtb__889))), (B_dData_dList.C_List__x58__x58_ (dtb__888, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__887; B_dData_dPair.f_Pair_second = dtb__890 }, B_dData_dList.C_List_Nil)), ((((v_doChainBuild mc0) dtb__886) mc2) mc3), (Frontend_dAst.v_detachedNodeRef dtb__889))), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef dtb__889)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 3976 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainFallback = (fun (chain : t_DoChain) -> ((((v_doChainBuild (chain).f_DoChain_doChainCanonical) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast) (chain).f_DoChain_doChainSpan))

# 3983 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_splitDoSpine = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__891, dtb__892) -> (match ((v_splitDoSpine ((Core_dEval.v_applyValue mc0) dtb__891)) dtb__892) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__891 }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__893) -> (B_dData_dMaybe.C_Maybe_Just (dtb__893))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3991 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_splitDoExpected = (fun (ec : Elab_dTypes.t_Ec) (expected : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VNeutral (dtb__894) -> (match dtb__894 with
  | Core_dTerm.C_Neutral_NVar (dtb__895, dtb__896, dtb__897) -> ((v_splitDoSpine (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__895, dtb__896, B_dData_dList.C_List_Nil))))) dtb__897)
  | Core_dTerm.C_Neutral_NGlobal (dtb__898, dtb__899) -> ((v_splitDoSpine (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__898, B_dData_dList.C_List_Nil))))) dtb__899)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4009 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_bindShapeOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__900, dtb__901, dtb__902, dtb__903, dtb__904) -> (if dtb__901 then (match dtb__904 with
  | Core_dTerm.C_Term_TPi (dtb__905, dtb__906, dtb__907, dtb__908, dtb__909) -> (if dtb__906 then (match dtb__908 with
  | Core_dTerm.C_Term_TApp (dtb__910, dtb__911, dtb__912) -> (match dtb__910 with
  | Core_dTerm.C_Term_TGlobal (dtb__913) -> (match dtb__911 with
  | Core_dTerm.C_Term_TVar (dtb__914, dtb__915, dtb__916) -> (match dtb__909 with
  | Core_dTerm.C_Term_TPi (dtb__917, dtb__918, dtb__919, dtb__920, dtb__921) -> (if dtb__918 then (match dtb__921 with
  | Core_dTerm.C_Term_TPi (dtb__922, dtb__923, dtb__924, dtb__925, dtb__926) -> (if dtb__923 then (match dtb__926 with
  | Core_dTerm.C_Term_TPi (dtb__927, dtb__928, dtb__929, dtb__930, dtb__931) -> (if dtb__928 then B_dData_dMaybe.C_Maybe_Nothing else (match dtb__930 with
  | Core_dTerm.C_Term_TApp (dtb__932, dtb__933, dtb__934) -> (match dtb__932 with
  | Core_dTerm.C_Term_TVar (dtb__935, dtb__936, dtb__937) -> (match dtb__933 with
  | Core_dTerm.C_Term_TVar (dtb__938, dtb__939, dtb__940) -> (match dtb__931 with
  | Core_dTerm.C_Term_TPi (dtb__941, dtb__942, dtb__943, dtb__944, dtb__945) -> (if dtb__942 then B_dData_dMaybe.C_Maybe_Nothing else (match dtb__944 with
  | Core_dTerm.C_Term_TPi (dtb__946, dtb__947, dtb__948, dtb__949, dtb__950) -> (if dtb__947 then B_dData_dMaybe.C_Maybe_Nothing else (match dtb__949 with
  | Core_dTerm.C_Term_TVar (dtb__951, dtb__952, dtb__953) -> (match dtb__950 with
  | Core_dTerm.C_Term_TApp (dtb__954, dtb__955, dtb__956) -> (match dtb__954 with
  | Core_dTerm.C_Term_TVar (dtb__957, dtb__958, dtb__959) -> (match dtb__955 with
  | Core_dTerm.C_Term_TVar (dtb__960, dtb__961, dtb__962) -> (match dtb__945 with
  | Core_dTerm.C_Term_TApp (dtb__963, dtb__964, dtb__965) -> (match dtb__963 with
  | Core_dTerm.C_Term_TVar (dtb__966, dtb__967, dtb__968) -> (match dtb__964 with
  | Core_dTerm.C_Term_TVar (dtb__969, dtb__970, dtb__971) -> (if (if (if (if (dtb__915 = 0) then (dtb__936 = 3) else false) then (dtb__958 = 5) else false) then (dtb__967 = 5) else false) then (if (if (if (if (dtb__939 = 1) then (dtb__952 = 2) else false) then (dtb__961 = 2) else false) then (dtb__970 = 2) else false) then (B_dData_dMaybe.C_Maybe_Just ((C_DoBindShape_DoBindShape (dtb__929, dtb__943, dtb__948)))) else (if (if (if (if (dtb__939 = 0) then (dtb__952 = 1) else false) then (dtb__961 = 3) else false) then (dtb__970 = 3) else false) then (B_dData_dMaybe.C_Maybe_Just ((C_DoBindShape_DoBindShape (dtb__929, dtb__943, dtb__948)))) else B_dData_dMaybe.C_Maybe_Nothing)) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 4024 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBindHeadOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindName : string) -> (match ((Elab_dTypes.v_ctxLookup bindName) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__972) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup bindName) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__973) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TGlobal (bindName)); B_dData_dPair.f_Pair_second = dtb__973 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 4035 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBlockShapeOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindName : string) -> (let nd_uscrut4 = ((((v_doBindHeadOf globals) ctx) ec) bindName) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__974) -> (match dtb__974 with
  | { B_dData_dPair.f_Pair_first = dtb__975; B_dData_dPair.f_Pair_second = dtb__976 } -> (match (v_bindShapeOf dtb__976) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__977) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__975; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__976; B_dData_dPair.f_Pair_second = dtb__977 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 4047 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doDictDefer = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__978; B_dData_dPair.f_Pair_second = dtb__979 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__978; B_dData_dPair.f_Pair_second = ((((((Elab_dTypes.v_ecAddConstraint dtb__979) Elab_dTypes.C_ConstraintKind_CkDict) m) ((Elab_dTypes.v_forceVal dtb__979) dom)) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) }))
  | _ -> failwith "DT: impossible branch"
)))

# 4056 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doDictStep = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (dom : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if ((Elab_dDict.v_dictArgUnsolvedMeta ec) dom) then ((((v_doDictDefer ctx) ec) dom) sp) else (let nd_uscrut6 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec) ((Elab_dTypes.v_forceVal ec) dom)) sp) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_ErrC (dtb__980) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec)) ((Elab_dTypes.v_forceVal ec) dom)) then ((((v_doDictDefer ctx) ec) dom) sp) else (if ((Elab_dDict.v_isRigidDictArg ec) ((Elab_dTypes.v_forceVal ec) dom)) then ((((v_doDictDefer ctx) ec) dom) sp) else (Base_dDiag.C_Check_ErrC (dtb__980))))
  | Base_dDiag.C_Check_OkC (dtb__981) -> (match dtb__981 with
  | { B_dData_dPair.f_Pair_first = dtb__982; B_dData_dPair.f_Pair_second = dtb__983 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__982; B_dData_dPair.f_Pair_second = dtb__983 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 4084 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planDoBlock = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (bindName : string) (headTerm : Core_dTerm.t_Term) (bindTyTerm : Core_dTerm.t_Term) (shape : t_DoBindShape) (mVal : Core_dTerm.t_Value) (aVal : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match shape with
  | C_DoBindShape_DoBindShape (dtb__984, dtb__985, dtb__986) -> (let nd_uscrut14 = ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) bindTyTerm)) in (match nd_uscrut14 with
  | Core_dTerm.C_Value_VPi (dtb__987, dtb__988, dtb__989, dtb__990, dtb__991) -> (if dtb__988 then (let nd_uscrut20 = ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_applyClosure dtb__991) mVal)) in (match nd_uscrut20 with
  | Core_dTerm.C_Value_VPi (dtb__992, dtb__993, dtb__994, dtb__995, dtb__996) -> (if dtb__993 then (if ((Elab_dDict.v_isDictDomain ec) dtb__995) then ((Base_dCommon.v_bind ((((((v_doDictStep (fuel - 1)) globals) ctx) ec) sp) dtb__995)) (fun (dp : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match dp with
  | { B_dData_dPair.f_Pair_first = dtb__997; B_dData_dPair.f_Pair_second = dtb__998 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ f_DoPlan_planBind = bindName; f_DoPlan_planHead = headTerm; f_DoPlan_planMTerm = ((Core_dEval.v_quote (Elab_dTypes.v_ctxDepth ctx)) mVal); f_DoPlan_planMVal = mVal; f_DoPlan_planAVal = aVal; f_DoPlan_planDictTerm = dtb__997; f_DoPlan_planRigE = dtb__984; f_DoPlan_planRigL = dtb__985; f_DoPlan_planInnerRig = dtb__986; f_DoPlan_planEc = dtb__998 }))))
  | _ -> failwith "DT: impossible branch"
))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))
  | _ -> failwith "DT: impossible branch"
)))

# 4111 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doBindAppTerm = (fun (ecLinear : Elab_dTypes.t_Ec) (ecPaper : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (_usp : Base_dSource.t_Span) (binderSp : Base_dSource.t_Span) (plan : t_DoPlan) (binder : string) (aVal : Core_dTerm.t_Value) (eTerm : Core_dTerm.t_Term) (argRig : Core_dTerm.t_Rig) (lamRig : Core_dTerm.t_Rig) (inner : Core_dTerm.t_Term) -> (let depth = (Elab_dTypes.v_ctxDepth ctx) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue binder) aVal) ctx) in (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder ecPaper) ctx) lamRig) aVal) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) inner) else inner) in (let slot0 = ((Core_dTerm.v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) (B_dData_dMaybe.C_Maybe_Just ((((Core_dTerm.v_shift 0) 1) ((Core_dEval.v_quote depth) ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) (plan).f_DoPlan_planAVal)))))) in (let slot = (if ((Elab_dMeta.v_ctxHasLinear ecLinear) ctx) then (if (((Elab_dMeta.v_termHasOuterLinear ecLinear) ctx2) inner) then (Core_dTerm.v_markLamLinear slot0) else slot0) else slot0) in (let lamTerm = (Core_dTerm.C_Term_TLam (binder, lamRig, slot, binderSp, inner2)) in (let args = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (plan).f_DoPlan_planMTerm; B_dData_dPair.f_Pair_second = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (plan).f_DoPlan_planDictTerm; B_dData_dPair.f_Pair_second = Core_dTerm.C_Rig_RigOmega }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((Core_dEval.v_quote depth) aVal); B_dData_dPair.f_Pair_second = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((Core_dEval.v_quote depth) (plan).f_DoPlan_planAVal); B_dData_dPair.f_Pair_second = Core_dTerm.C_Rig_Rig0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = eTerm; B_dData_dPair.f_Pair_second = argRig }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = lamTerm; B_dData_dPair.f_Pair_second = (plan).f_DoPlan_planRigL }, B_dData_dList.C_List_Nil)))))))))))) in ((Elab_dMeta.v_foldAppTerms (plan).f_DoPlan_planHead) args)))))))))

# 67 "Vuna/Compiler/Elab/Term/Impl.vuna"
let rec v_elabConAltFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (scrutVal : Core_dTerm.t_Value) (expected : Core_dTerm.t_Value) (cname : string) (args : Frontend_dAst.t_Pat B_dData_dList.t_List) (psp : Base_dSource.t_Span) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dMeta.v_findCtorIn cname) (Elab_dTypes.v_dtDataCtors dd)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dTc.v_tcErr2 psp) (Base_dDiagnostics_dTc.C_TcErr_UnknownConstructorInCase ((Frontend_dAst.v_ctorDisplayName cname), (Elab_dTypes.v_dtDataName dd)))) (Frontend_dAst.v_ctorDisplayName cname)) (Elab_dTypes.v_dtDataName dd))
  | B_dData_dMaybe.C_Maybe_Just (dtb__999) -> ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan psp)) (((((Elab_dCase.v_bindCtorTele (Frontend_dAst.v_ctorDisplayName cname)) ((v_ctorFieldLabels dd) dtb__999)) ctx) (Elab_dTypes.v_dtCtorType dtb__999)) args))) (fun (p : (Elab_dTypes.t_Ctx, (Core_dTerm.t_Binder B_dData_dList.t_List, Frontend_dAst.t_Pat B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut15 = p in (match nd_uscrut15 with
  | { B_dData_dPair.f_Pair_first = dtb__1000; B_dData_dPair.f_Pair_second = dtb__1001 } -> (match dtb__1001 with
  | { B_dData_dPair.f_Pair_first = dtb__1002; B_dData_dPair.f_Pair_second = dtb__1003 } -> (if (Elab_dMeta.v_nonEmpty dtb__1003) then (((Base_dDiagnostics_dTc.v_tcErr1 psp) (Base_dDiagnostics_dTc.C_TcErr_BranchTooManyArgs ((Frontend_dAst.v_ctorDisplayName cname)))) (Frontend_dAst.v_ctorDisplayName cname)) else ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan psp)) (((((Elab_dCase.v_unifyIdxListDefault ec) B_dData_dList.C_List_Nil) (Elab_dTypes.v_ctxDepth dtb__1000)) ((Elab_dCase.v_ctorResultValsIn dtb__1000) dtb__999)) ((B_dData_dList.v_map (fun (v : Core_dTerm.t_Value) -> (((Elab_dTypes.v_refineValue B_dData_dList.C_List_Nil) Core_dTerm.v_defaultFuel) v))) idxs)))) (fun (refsIdx : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match (((Elab_dCase.v_branchAfterUnify ec) dtb__1000) refsIdx) with
  | Elab_dCase.C_BranchVerdict_BranchImpossibleIndex -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 psp) Base_dDiagnostics_dTc.C_TcErr_ImpossibleBranchIndex))
  | Elab_dCase.C_BranchVerdict_BranchImpossibleEmptyCtx -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 psp) Base_dDiagnostics_dTc.C_TcErr_ImpossibleBranchEmptyCtx))
  | Elab_dCase.C_BranchVerdict_BranchOk -> ((Base_dCommon.v_bind (((((Elab_dCase.v_reflectScrutinee ec) (Elab_dTypes.v_ctxDepth dtb__1000)) refsIdx) ((Elab_dCase.v_ctorValueIn dtb__1000) dtb__999)) scrutVal)) (fun (refs2 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let refinedExpected = (((Elab_dTypes.v_refineValue refs2) Core_dTerm.v_defaultFuel) expected) in (let branchCtx2 = ((Elab_dTypes.v_ctxRefine dtb__1000) refs2) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) branchCtx2) ec) body) refinedExpected)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pb with
  | { B_dData_dPair.f_Pair_first = dtb__1004; B_dData_dPair.f_Pair_second = dtb__1005 } -> (let n = (B_dData_dList.v_length dtb__1002) in (let opaqueIdxs = ((((v_opaqueBranchIndices dtb__1005) branchCtx2) n) (Core_dTerm.v_binderPairs dtb__1002)) in (let bodyTerm1 = ((Elab_dMeta.v_wrapOpaqueUses opaqueIdxs) dtb__1004) in (let bodyTerm2 = (if (((Elab_dMeta.v_isOpaqueRuntimeTyIn dtb__1005) ctx) expected) then (Elab_dMeta.v_castErased bodyTerm1) else bodyTerm1) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = { Core_dTerm.f_CaseAlt_caseAltName = cname; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__1002; Core_dTerm.f_CaseAlt_caseAltBody = bodyTerm2 }; B_dData_dPair.f_Pair_second = dtb__1005 }))))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))
# 108 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabCaseAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Value) (mc5 : Elab_dTypes.t_DtData) (mc6 : Core_dTerm.t_Value B_dData_dList.t_List) (mc7 : Core_dTerm.t_Value) (mc8 : Core_dTerm.t_Value) (mc9 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc10 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc9 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1006, dtb__1007) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1006 with
  | { B_dData_dPair.f_Pair_first = dtb__1008; B_dData_dPair.f_Pair_second = dtb__1009 } -> (match dtb__1008 with
  | Frontend_dAst.C_Pat_PCon (dtb__1010, dtb__1011, dtb__1012) -> ((Base_dCommon.v_bind ((((((((((((v_elabConAltFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) mc7) mc8) dtb__1010) dtb__1011) (Frontend_dAst.v_nodeRefSpan dtb__1012)) dtb__1009)) (fun (p : (Core_dTerm.t_CaseAlt, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1013; B_dData_dPair.f_Pair_second = dtb__1014 } -> (((((((((((v_elabCaseAltsFuel (mc0 - 1)) mc1) mc2) dtb__1014) mc4) mc5) mc6) mc7) mc8) dtb__1007) (B_dData_dList.C_List__x58__x58_ (dtb__1013, mc10)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PVar (dtb__1015, dtb__1016) -> (((((((((((((v_elabCatchAllFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) mc8) dtb__1007) mc10) dtb__1009) dtb__1015) (Frontend_dAst.v_nodeRefSpan dtb__1016))
  | Frontend_dAst.C_Pat_PWild (dtb__1017) -> (((((((((((((v_elabCatchAllFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) mc8) dtb__1007) mc10) dtb__1009) "_") (Frontend_dAst.v_nodeRefSpan dtb__1017))
  | Frontend_dAst.C_Pat_PAs (dtb__1018, dtb__1019, dtb__1020) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1008)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PInt (dtb__1021, dtb__1022) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1008)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PStr (dtb__1023, dtb__1024) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1008)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | Frontend_dAst.C_Pat_PRecord (dtb__1025, dtb__1026, dtb__1027) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1008)) Base_dDiagnostics_dTc.C_TcErr_OnlyCtorPatterns)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc10); B_dData_dPair.f_Pair_second = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 135 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabCatchAllFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTy : Core_dTerm.t_Value) (_udd : Elab_dTypes.t_DtData) (_uidxs : Core_dTerm.t_Value B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (acc : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (pname : string) (psp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let ctx2 = (if (pname = "_") then ctx else (((Elab_dTypes.v_ctxBindValue pname) scrutTy) ctx)) in (if (Elab_dMeta.v_nonEmpty rest) then ((Base_dDiagnostics_dTc.v_tcErr0 psp) Base_dDiagnostics_dTc.C_TcErr_CatchAllNotLast) else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pb with
  | { B_dData_dPair.f_Pair_first = dtb__1028; B_dData_dPair.f_Pair_second = dtb__1029 } -> (let binds = (if (pname = "_") then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_Binder_binderName = pname; Core_dTerm.f_Binder_binderRig = ((Elab_dMeta.v_rigOfLinearValue ec) scrutTy); Core_dTerm.f_Binder_binderSpan = ((Base_dSource.v_spanAtName pname) psp) }, B_dData_dList.C_List_Nil))) in (let bindsRig = ((Elab_dMeta.v_rigOfLinearValue ec) scrutTy) in (let bodyTerm1 = (if (pname = "_") then dtb__1028 else (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1029) ctx) bindsRig) scrutTy) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1028) else dtb__1028)) in (let bodyTerm2 = (if (((Elab_dMeta.v_isOpaqueRuntimeTyIn dtb__1029) ctx) expected) then (Elab_dMeta.v_castErased bodyTerm1) else bodyTerm1) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = ""; Core_dTerm.f_CaseAlt_caseAltBinders = binds; Core_dTerm.f_CaseAlt_caseAltBody = bodyTerm2 }, acc))); B_dData_dPair.f_Pair_second = dtb__1029 }))))))
  | _ -> failwith "DT: impossible branch"
)))))))
# 166 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) scrut)) (fun (ps : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut9 = ps in (match nd_uscrut9 with
  | { B_dData_dPair.f_Pair_first = dtb__1030; B_dData_dPair.f_Pair_second = dtb__1031 } -> (match dtb__1031 with
  | { B_dData_dPair.f_Pair_first = dtb__1032; B_dData_dPair.f_Pair_second = dtb__1033 } -> (if (((v_natLitCaseFast dtb__1033) dtb__1032) alts) then ((Base_dCommon.v_step ((Elab_dCase.v_checkCaseAltsFlat dtb__1033) alts)) (fun (_u : int) (ec3 : Elab_dTypes.t_Ec) -> ((((((((((v_checkNatLitCaseFuel (fuel - 1)) globals) ctx) ec3) (v_natToIntTerm dtb__1030)) dtb__1030) v_natTyValue) alts) expected) sp))) else ((Base_dCommon.v_bind ((((v_resolveOverAlts dtb__1033) ctx) dtb__1032) alts)) (fun (q : ((Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__1034; B_dData_dPair.f_Pair_second = dtb__1035 } -> (let caseFuel = (((B_dClass_dOrd.v_max B_dData_dInt.v_Ord_u771918f7a616b309_uInt) (fuel - 1)) (Elab_dCoverage.v_coverageFuelFor ((B_dData_dList.v_map (fun (alt : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> (B_dData_dList.C_List__x58__x58_ ((B_dData_dPair.v_firstOf (Obj.magic alt)), B_dData_dList.C_List_Nil)))) dtb__1034))) in ((Base_dCommon.v_step ((Elab_dCase.v_checkCaseAltsFlat dtb__1035) dtb__1034)) (fun (_u : int) (ec3 : Elab_dTypes.t_Ec) -> (if (if ((v_isNatTy ec3) dtb__1032) then (v_allPIntAlts dtb__1034) else false) then (let missing = (if (v_hasPIntZero dtb__1034) then Base_dIntrinsics.v_natSuccCtor else Base_dIntrinsics.v_natZeroCtor) in (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive ((Frontend_dAst.v_ctorDisplayName missing)))) (Frontend_dAst.v_ctorDisplayName missing))) else (if (if (v_needsMatrixCase dtb__1034) then true else (if ((v_isNatTy ec3) dtb__1032) then (v_hasPIntPat dtb__1034) else false)) then ((((((((v_checkCaseMatrixFuel caseFuel) globals) ctx) ec3) scrut) dtb__1034) expected) sp) else (((((((((v_checkCaseFamFuel caseFuel) globals) ctx) ec3) dtb__1030) dtb__1032) dtb__1034) expected) sp))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 272 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseMatrixFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let name = ("nd_scrut" ^ (string_of_int (Elab_dTypes.v_ctxDepth ctx))) in (let clauses = ((B_dData_dList.v_map (fun (alt : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ((B_dData_dPair.v_firstOf (Obj.magic alt)), B_dData_dList.C_List_Nil)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic alt)) })) alts) in (let table = (Elab_dMeta.v_ctorFamilyTable ec) in ((Base_dCommon.v_bind (((Elab_dMatch.v_multiToCaseExpr table) clauses) name)) (fun (bodyExpr : Frontend_dAst.t_Expr) -> ((((Elab_dCoverage.v_improveExhaustive table) (fun (_u : int) -> (Elab_dMatch.v_matrixOf clauses))) sp) ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ELet ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (name, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (scrut)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef sp) }, B_dData_dList.C_List_Nil)), bodyExpr, false, (Frontend_dAst.v_detachedNodeRef sp)))) expected)))))))))
# 283 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseFamFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (scrutTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) scrutTy) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VNeutral (dtb__1036) -> (match dtb__1036 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1037, dtb__1038) -> (if (if (Base_dIntrinsics.v_isBoolCanonical dtb__1037) then ((B_dData_dList.v_length dtb__1038) = 0) else false) then ((((((((v_checkBoolCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) alts) expected) sp) else (if (dtb__1037 = Base_dIntrinsics.v_intTypeName) then (((((((((v_checkLitCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) Base_dIntrinsics.v_intTypeName) alts) expected) sp) else (if (dtb__1037 = Base_dIntrinsics.v_strTypeName) then (((((((((v_checkLitCaseFuel (fuel - 1)) globals) ctx) ec) scrutTerm) Base_dIntrinsics.v_strTypeName) alts) expected) sp) else (((((((((((v_checkCaseOfFuel (fuel - 1)) globals) ctx) ec) scrutTerm) scrutTy) dtb__1037) dtb__1038) alts) expected) sp))))
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NotInductiveFamily)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NotInductiveFamily)
))))
# 293 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkBoolCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((((v_boolAltFuel (fuel - 1)) globals) ctx) ec) alts) Base_dIntrinsics.v_boolTrueCtor) expected) sp)) (fun (p : (Core_dTerm.t_Term, (Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut9 = p in (match nd_uscrut9 with
  | { B_dData_dPair.f_Pair_first = dtb__1039; B_dData_dPair.f_Pair_second = dtb__1040 } -> (match dtb__1040 with
  | { B_dData_dPair.f_Pair_first = dtb__1041; B_dData_dPair.f_Pair_second = dtb__1042 } -> (match dtb__1041 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1043) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TIf (scrutTerm, dtb__1039, dtb__1043)); B_dData_dPair.f_Pair_second = dtb__1042 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_boolAltFuel (fuel - 1)) globals) ctx) dtb__1042) alts) Base_dIntrinsics.v_boolFalseCtor) expected) sp)) (fun (q : (Core_dTerm.t_Term, (Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut20 = q in (match nd_uscrut20 with
  | { B_dData_dPair.f_Pair_first = dtb__1044; B_dData_dPair.f_Pair_second = dtb__1045 } -> (match dtb__1045 with
  | { B_dData_dPair.f_Pair_first = dtb__1046; B_dData_dPair.f_Pair_second = dtb__1047 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TIf (scrutTerm, dtb__1039, dtb__1044)); B_dData_dPair.f_Pair_second = dtb__1047 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 313 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_boolAltFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (target : string) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (((((((((v_boolAltGoFuel (fuel - 1)) globals) ctx) ec) alts) target) expected) sp) B_dData_dMaybe.C_Maybe_Nothing)))
# 320 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_boolAltGoFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : string) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dSource.t_Span) (mc8 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1048, dtb__1049) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1048 with
  | { B_dData_dPair.f_Pair_first = dtb__1050; B_dData_dPair.f_Pair_second = dtb__1051 } -> (match dtb__1050 with
  | Frontend_dAst.C_Pat_PCon (dtb__1052, dtb__1053, dtb__1054) -> (if (dtb__1052 = mc5) then ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1051) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1055; B_dData_dPair.f_Pair_second = dtb__1056 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1055; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc8; B_dData_dPair.f_Pair_second = dtb__1056 } }))
  | _ -> failwith "DT: impossible branch"
))) else (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1049) mc5) mc6) mc7) mc8))
  | Frontend_dAst.C_Pat_PVar (dtb__1057, dtb__1058) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1051) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1059; B_dData_dPair.f_Pair_second = dtb__1060 } -> (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) dtb__1060) dtb__1049) mc5) mc6) mc7) (B_dData_dMaybe.C_Maybe_Just (dtb__1059)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1061) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1051) mc6)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1062; B_dData_dPair.f_Pair_second = dtb__1063 } -> (((((((((v_boolAltGoFuel (mc0 - 1)) mc1) mc2) dtb__1063) dtb__1049) mc5) mc6) mc7) (B_dData_dMaybe.C_Maybe_Just (dtb__1062)))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1064, dtb__1065, dtb__1066) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1050)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PInt (dtb__1067, dtb__1068) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1050)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PStr (dtb__1069, dtb__1070) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1050)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1071, dtb__1072, dtb__1073) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1050)) Base_dDiagnostics_dTc.C_TcErr_BoolCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match mc8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1074) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1074; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = mc3 } }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 mc7) (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive ((Frontend_dAst.v_ctorDisplayName mc5)))) (Frontend_dAst.v_ctorDisplayName mc5))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 367 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((((((v_checkLitAltsFuel (fuel - 1)) globals) ctx) ec) scrutTerm) tyName) alts) expected) sp)) (fun (p : (Core_dTerm.t_Term, (bool, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut10 = p in (match nd_uscrut10 with
  | { B_dData_dPair.f_Pair_first = dtb__1075; B_dData_dPair.f_Pair_second = dtb__1076 } -> (match dtb__1076 with
  | { B_dData_dPair.f_Pair_first = dtb__1077; B_dData_dPair.f_Pair_second = dtb__1078 } -> (match (Elab_dCoverage.v_specializationCover dtb__1077) with
  | Elab_dCoverage.C_CoverVerdict_CoverMissing -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseNeedsFallback))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1075; B_dData_dPair.f_Pair_second = dtb__1078 }))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 383 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Term) (mc5 : string) (mc6 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc7 : Core_dTerm.t_Value) (mc8 : Base_dSource.t_Span) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1079, dtb__1080) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1079 with
  | { B_dData_dPair.f_Pair_first = dtb__1081; B_dData_dPair.f_Pair_second = dtb__1082 } -> (match dtb__1081 with
  | Frontend_dAst.C_Pat_PInt (dtb__1083, dtb__1084) -> (((((((((((v_litAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (Core_dTerm.C_Term_TInt (dtb__1083))) dtb__1082) dtb__1080) mc7) mc8)
  | Frontend_dAst.C_Pat_PStr (dtb__1085, dtb__1086) -> (((((((((((v_litAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) (Core_dTerm.C_Term_TStr (dtb__1085))) dtb__1082) dtb__1080) mc7) mc8)
  | Frontend_dAst.C_Pat_PVar (dtb__1087, dtb__1088) -> ((Base_dCommon.v_bind (((((((((((v_checkLitBoundVarFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) dtb__1087) dtb__1082) mc7) ((Base_dSource.v_spanAtName dtb__1087) (Frontend_dAst.v_nodeRefSpan dtb__1088))) mc8)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1089; B_dData_dPair.f_Pair_second = dtb__1090 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1089; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__1090 } }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1091) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1082) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1092; B_dData_dPair.f_Pair_second = dtb__1093 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1092; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__1093 } }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1094, dtb__1095, dtb__1096) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1081)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PCon (dtb__1097, dtb__1098, dtb__1099) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1081)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1100, dtb__1101, dtb__1102) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1081)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TBool (false)), (Core_dTerm.C_Term_TInt (0)), (Core_dTerm.C_Term_TInt (0)))); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = mc3 } })))
  | _ -> failwith "DT: impossible branch"
))
# 412 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_litAltStepFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (litTerm : Core_dTerm.t_Term) (body : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1103; B_dData_dPair.f_Pair_second = dtb__1104 } -> ((Base_dCommon.v_bind (((((((((v_checkLitAltsFuel (fuel - 1)) globals) ctx) dtb__1104) scrutTerm) tyName) rest) expected) sp)) (fun (q : (Core_dTerm.t_Term, (bool, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut17 = q in (match nd_uscrut17 with
  | { B_dData_dPair.f_Pair_first = dtb__1105; B_dData_dPair.f_Pair_second = dtb__1106 } -> (match dtb__1106 with
  | { B_dData_dPair.f_Pair_first = dtb__1107; B_dData_dPair.f_Pair_second = dtb__1108 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ((Elab_dMeta.v_litEqName tyName))), scrutTerm, Core_dTerm.C_Rig_Rig1)), litTerm, Core_dTerm.C_Rig_Rig1)), dtb__1103, dtb__1105)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1107; B_dData_dPair.f_Pair_second = dtb__1108 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 429 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLitBoundVarFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (tyName : string) (name : string) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (binderSp : Base_dSource.t_Span) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (tyName, B_dData_dList.C_List_Nil))))) ctx) in (let rig = ((Elab_dMeta.v_piBinderRig false) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (tyName, B_dData_dList.C_List_Nil))))) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1109; B_dData_dPair.f_Pair_second = dtb__1110 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, dtb__1109)), scrutTerm, Core_dTerm.C_Rig_Rig1)); B_dData_dPair.f_Pair_second = dtb__1110 }))
  | _ -> failwith "DT: impossible branch"
)))))))
# 478 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitCaseFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (cmpTerm : Core_dTerm.t_Term) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((((((v_checkNatLitAltsFuel (fuel - 1)) globals) ctx) ec) cmpTerm) bindTerm) binderTy) alts) expected) sp)) (fun (p : (Core_dTerm.t_Term, (bool, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut11 = p in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__1111; B_dData_dPair.f_Pair_second = dtb__1112 } -> (match dtb__1112 with
  | { B_dData_dPair.f_Pair_first = dtb__1113; B_dData_dPair.f_Pair_second = dtb__1114 } -> (match (Elab_dCoverage.v_specializationCover dtb__1113) with
  | Elab_dCoverage.C_CoverVerdict_CoverMissing -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseNeedsFallback))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1111; B_dData_dPair.f_Pair_second = dtb__1114 }))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 492 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitAltsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Term) (mc5 : Core_dTerm.t_Term) (mc6 : Core_dTerm.t_Value) (mc7 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc8 : Core_dTerm.t_Value) (mc9 : Base_dSource.t_Span) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1115, dtb__1116) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (match dtb__1115 with
  | { B_dData_dPair.f_Pair_first = dtb__1117; B_dData_dPair.f_Pair_second = dtb__1118 } -> (match dtb__1117 with
  | Frontend_dAst.C_Pat_PInt (dtb__1119, dtb__1120) -> ((((((((((((v_natLitAltStepFuel (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (Core_dTerm.C_Term_TInt (dtb__1119))) dtb__1118) dtb__1116) mc8) mc9)
  | Frontend_dAst.C_Pat_PVar (dtb__1121, dtb__1122) -> ((Base_dCommon.v_bind (((((((((((v_checkNatLitBoundVarFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc6) dtb__1121) dtb__1118) mc8) ((Base_dSource.v_spanAtName dtb__1121) (Frontend_dAst.v_nodeRefSpan dtb__1122))) mc9)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1123; B_dData_dPair.f_Pair_second = dtb__1124 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1123; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__1124 } }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PWild (dtb__1125) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1118) mc8)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1126; B_dData_dPair.f_Pair_second = dtb__1127 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1126; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__1127 } }))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Pat_PAs (dtb__1128, dtb__1129, dtb__1130) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1117)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PCon (dtb__1131, dtb__1132, dtb__1133) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1117)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PStr (dtb__1134, dtb__1135) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1117)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | Frontend_dAst.C_Pat_PRecord (dtb__1136, dtb__1137, dtb__1138) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__1117)) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseRestriction)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TBool (false)), (Core_dTerm.C_Term_TInt (0)), (Core_dTerm.C_Term_TInt (0)))); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = mc3 } })))
  | _ -> failwith "DT: impossible branch"
))
# 520 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_natLitAltStepFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (cmpTerm : Core_dTerm.t_Term) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (litTerm : Core_dTerm.t_Term) (body : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1139; B_dData_dPair.f_Pair_second = dtb__1140 } -> ((Base_dCommon.v_bind ((((((((((v_checkNatLitAltsFuel (fuel - 1)) globals) ctx) dtb__1140) cmpTerm) bindTerm) binderTy) rest) expected) sp)) (fun (q : (Core_dTerm.t_Term, (bool, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut18 = q in (match nd_uscrut18 with
  | { B_dData_dPair.f_Pair_first = dtb__1141; B_dData_dPair.f_Pair_second = dtb__1142 } -> (match dtb__1142 with
  | { B_dData_dPair.f_Pair_first = dtb__1143; B_dData_dPair.f_Pair_second = dtb__1144 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TIf ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal ("bi_eq_int")), cmpTerm, Core_dTerm.C_Rig_Rig1)), litTerm, Core_dTerm.C_Rig_Rig1)), dtb__1139, dtb__1141)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1143; B_dData_dPair.f_Pair_second = dtb__1144 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
# 536 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkNatLitBoundVarFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bindTerm : Core_dTerm.t_Term) (binderTy : Core_dTerm.t_Value) (name : string) (body : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (binderSp : Base_dSource.t_Span) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) binderTy) ctx) in (let rig = ((Elab_dMeta.v_piBinderRig false) binderTy) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx2) ec) body) expected)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1145; B_dData_dPair.f_Pair_second = dtb__1146 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, dtb__1145)), bindTerm, Core_dTerm.C_Rig_Rig1)); B_dData_dPair.f_Pair_second = dtb__1146 }))
  | _ -> failwith "DT: impossible branch"
)))))))
# 550 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCaseOfFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrutTerm : Core_dTerm.t_Term) (scrutTy : Core_dTerm.t_Value) (fam : string) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dMeta.v_dtDataLookup fam) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_NotInductiveFamily)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1147) -> ((Base_dCommon.v_bind (((((((((((v_elabCaseAltsFuel (fuel - 1)) globals) ctx) ec) scrutTy) dtb__1147) idxs) ((Elab_dTypes.v_evalCtx ctx) scrutTerm)) expected) alts) B_dData_dList.C_List_Nil)) (fun (p : (Core_dTerm.t_CaseAlt B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1148; B_dData_dPair.f_Pair_second = dtb__1149 } -> (((((((((Elab_dCase.v_checkCaseDone dtb__1149) ctx) dtb__1147) idxs) alts) expected) sp) scrutTerm) dtb__1148)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 566 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferCaseEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (scrut : Frontend_dAst.t_Expr) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let pmeta = (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) in (match pmeta with
  | { B_dData_dPair.f_Pair_first = dtb__1150; B_dData_dPair.f_Pair_second = dtb__1151 } -> (let metaTy = ((Elab_dTypes.v_evalCtx ctx) dtb__1150) in ((Base_dCommon.v_bind ((((((((v_checkCaseFuel (fuel - 1)) globals) ctx) dtb__1151) scrut) alts) metaTy) sp)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1152; B_dData_dPair.f_Pair_second = dtb__1153 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1152; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = metaTy; B_dData_dPair.f_Pair_second = dtb__1153 } }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
# 586 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkCondBoolFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (c : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) c) Elab_dPrelude.v_boolTyValue) with
  | Base_dDiag.C_Check_OkC (dtb__1154) -> (Base_dDiag.C_Check_OkC (dtb__1154))
  | Base_dDiag.C_Check_ErrC (dtb__1155) -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) c)) (fun (pc : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut9 = pc in (match nd_uscrut9 with
  | { B_dData_dPair.f_Pair_first = dtb__1156; B_dData_dPair.f_Pair_second = dtb__1157 } -> (match dtb__1157 with
  | { B_dData_dPair.f_Pair_first = dtb__1158; B_dData_dPair.f_Pair_second = dtb__1159 } -> (if (Elab_dMeta.v_isBoolType dtb__1158) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1156; B_dData_dPair.f_Pair_second = dtb__1159 })) else ((Elab_dTypes.v_errAt sp) (String.concat "" ["if condition must be "; Base_dIntrinsics.v_boolTypeName; " (got "; ((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__1158); ")"])))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))
# 854 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1160) -> ((Base_dCommon.v_bind ((((v_handleCallExprAt globals) ec) expr) (Frontend_dAst.v_exprRef expr))) (fun (callExpr : Frontend_dAst.t_Expr) -> (match (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr) with
  | Base_dDiag.C_Check_OkC (dtb__1161) -> (Base_dDiag.C_Check_OkC (dtb__1161))
  | Base_dDiag.C_Check_ErrC (dtb__1162) -> ((Base_dCommon.v_bind ((((v_handleCallExprAtHole globals) ec) expr) (Frontend_dAst.v_exprRef expr))) (fun (callExpr2 : Frontend_dAst.t_Expr) -> (match (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr2) with
  | Base_dDiag.C_Check_OkC (dtb__1163) -> (Base_dDiag.C_Check_OkC (dtb__1163))
  | Base_dDiag.C_Check_ErrC (dtb__1164) -> ((Base_dCommon.v_bind ((((v_handleCallExpr globals) ec) expr) (Frontend_dAst.v_exprRef expr))) (fun (callExpr3 : Frontend_dAst.t_Expr) -> (match (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr3) with
  | Base_dDiag.C_Check_OkC (dtb__1165) -> (Base_dDiag.C_Check_OkC (dtb__1165))
  | Base_dDiag.C_Check_ErrC (dtb__1166) -> (Base_dDiag.C_Check_ErrC (dtb__1162))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut6 = (v_performOperand expr) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1167) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_listLitElems expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1168) -> ((Base_dCommon.v_bind ((((v_expandListLit ec) Base_dIntrinsics.v_listFamilyName) dtb__1168) (Frontend_dAst.v_exprSpan expr))) (fun (e2 : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) e2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCore fuel) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1169) -> (match dtb__1169 with
  | { B_dData_dPair.f_Pair_first = dtb__1170; B_dData_dPair.f_Pair_second = dtb__1171 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1170)) (fun (p : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut14 = p in (match nd_uscrut14 with
  | { B_dData_dPair.f_Pair_first = dtb__1172; B_dData_dPair.f_Pair_second = dtb__1173 } -> (match dtb__1173 with
  | { B_dData_dPair.f_Pair_first = dtb__1174; B_dData_dPair.f_Pair_second = dtb__1175 } -> ((Base_dCommon.v_bind (((((v_performCallExpr globals) dtb__1175) dtb__1174) dtb__1170) (Frontend_dAst.v_exprSpan expr))) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1175) callExpr)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 896 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCore = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (v_doMarkerHead expr) then (match (v_decodeDoBlock expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1176) -> ((Base_dCommon.v_bind (((((v_inferDoBlockFuel (fuel - 1)) globals) ctx) ec) dtb__1176)) (fun (r : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1177) -> (Base_dDiag.C_Check_OkC (dtb__1177))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) (v_doChainFallback dtb__1176))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) expr)
  | _ -> failwith "DT: impossible branch"
) else (((((v_inferEFuelCorePlain fuel) globals) ctx) ec) expr))))
# 914 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCorePlain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (((((v_inferEFuelCorePlainGo fuel) globals) ctx) ec) expr)))
# 918 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelCorePlainGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut5 = expr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EInterp (dtb__1178, dtb__1179) -> (Base_dDiag.v_icInternal "unreordered infix/paren in elaboration")
  | Frontend_dAst.C_Expr_EDo (dtb__1180, dtb__1181) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1181)) Base_dDiagnostics_dTc.C_TcErr_DoUnsupported)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1182, dtb__1183, dtb__1184) -> (((((((v_elabERecUpdateFuel (fuel - 1)) globals) ctx) ec) dtb__1182) dtb__1183) (Frontend_dAst.v_nodeRefSpan dtb__1184))
  | Frontend_dAst.C_Expr_ERecord (dtb__1185, dtb__1186, dtb__1187) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1187)) Base_dDiagnostics_dTc.C_TcErr_RecordsUnsupported)
  | Frontend_dAst.C_Expr_EField (dtb__1188, dtb__1189, dtb__1190) -> (((((((v_elabEFieldFuel (fuel - 1)) globals) ctx) ec) dtb__1188) dtb__1189) (Frontend_dAst.v_nodeRefSpan dtb__1190))
  | Frontend_dAst.C_Expr_ECase (dtb__1191, dtb__1192, dtb__1193) -> (((((((v_inferCaseEFuel (fuel - 1)) globals) ctx) ec) dtb__1191) (v_altsToPairs dtb__1192)) (Frontend_dAst.v_nodeRefSpan dtb__1193))
  | Frontend_dAst.C_Expr_ELet (dtb__1194, dtb__1195, dtb__1196, dtb__1197) -> ((((((((v_inferLetFuel (fuel - 1)) globals) ctx) ec) dtb__1194) dtb__1195) dtb__1196) (Frontend_dAst.v_nodeRefSpan dtb__1197))
  | Frontend_dAst.C_Expr_EIf (dtb__1198, dtb__1199, dtb__1200, dtb__1201) -> ((Base_dCommon.v_bind ((((((v_checkCondBoolFuel (fuel - 1)) globals) ctx) ec) dtb__1198) (Frontend_dAst.v_nodeRefSpan dtb__1201))) (fun (pc : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pc with
  | { B_dData_dPair.f_Pair_first = dtb__1202; B_dData_dPair.f_Pair_second = dtb__1203 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1203) dtb__1199)) (fun (pt : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut16 = pt in (match nd_uscrut16 with
  | { B_dData_dPair.f_Pair_first = dtb__1204; B_dData_dPair.f_Pair_second = dtb__1205 } -> (match dtb__1205 with
  | { B_dData_dPair.f_Pair_first = dtb__1206; B_dData_dPair.f_Pair_second = dtb__1207 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1207) dtb__1200)) (fun (pe : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut26 = pe in (match nd_uscrut26 with
  | { B_dData_dPair.f_Pair_first = dtb__1208; B_dData_dPair.f_Pair_second = dtb__1209 } -> (match dtb__1209 with
  | { B_dData_dPair.f_Pair_first = dtb__1210; B_dData_dPair.f_Pair_second = dtb__1211 } -> (if (if ((v_isIntTy dtb__1211) dtb__1206) then ((v_isNatTy dtb__1211) dtb__1210) else false) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TIf (dtb__1202, dtb__1204, (v_natToIntTerm dtb__1208))); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1206; B_dData_dPair.f_Pair_second = dtb__1211 } })) else (if (if ((v_isNatTy dtb__1211) dtb__1206) then ((v_isIntTy dtb__1211) dtb__1210) else false) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TIf (dtb__1202, (v_natToIntTerm dtb__1204), dtb__1208)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = v_intTyValue; B_dData_dPair.f_Pair_second = dtb__1211 } })) else ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1211) (Elab_dTypes.v_ctxDepth ctx)) dtb__1206) dtb__1210)) (fun (ec4 : Elab_dTypes.t_Ec) -> (let branchOpaque = (((Elab_dMeta.v_isOpaqueRuntimeTyIn ec4) ctx) dtb__1206) in (let tTerm2 = (if branchOpaque then (Elab_dMeta.v_castErased dtb__1204) else dtb__1204) in (let eTerm2 = (if branchOpaque then (Elab_dMeta.v_castErased dtb__1208) else dtb__1208) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TIf (dtb__1202, tTerm2, eTerm2)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1206; B_dData_dPair.f_Pair_second = ec4 } })))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_ELam (dtb__1212, dtb__1213, dtb__1214) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1214)) Base_dDiagnostics_dTc.C_TcErr_LambdaNoSignature)
  | Frontend_dAst.C_Expr_EApp (dtb__1215, dtb__1216, dtb__1217) -> (match dtb__1215 with
  | Frontend_dAst.C_Expr_EVar (dtb__1218, dtb__1219) -> (match dtb__1216 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1220, dtb__1221) -> (match dtb__1221 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1222, dtb__1223) -> (match dtb__1223 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut18 = (Frontend_dReserved.v_classify dtb__1218) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1224) -> (match dtb__1224 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1225, dtb__1226) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1217)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1225, (Frontend_dReserved.v_joinWithAt dtb__1226)))) dtb__1225) (Frontend_dReserved.v_joinWithAt dtb__1226))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1217)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsAscribe -> (((((((v_inferAnnFuel (fuel - 1)) globals) ctx) ec) dtb__1220) dtb__1222) (Frontend_dAst.v_nodeRefSpan dtb__1217))
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1218, dtb__1219))) (B_dData_dList.C_List__x58__x58_ (dtb__1220, (B_dData_dList.C_List__x58__x58_ (dtb__1222, B_dData_dList.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1217)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1218, dtb__1219))) (B_dData_dList.C_List__x58__x58_ (dtb__1220, (B_dData_dList.C_List__x58__x58_ (dtb__1222, B_dData_dList.C_List_Nil))))) (Frontend_dAst.v_nodeRefSpan dtb__1217)) B_dData_dMaybe.C_Maybe_Nothing)
))
  | _ -> (let nd_uscrut17 = (Frontend_dReserved.v_classify dtb__1218) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1227) -> (match dtb__1227 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1228, dtb__1229) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1217)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1228, (Frontend_dReserved.v_joinWithAt dtb__1229)))) dtb__1228) (Frontend_dReserved.v_joinWithAt dtb__1229))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1217)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1218, dtb__1219))) dtb__1216) (Frontend_dAst.v_nodeRefSpan dtb__1217)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1218, dtb__1219))) dtb__1216) (Frontend_dAst.v_nodeRefSpan dtb__1217)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> (let nd_uscrut14 = (Frontend_dReserved.v_classify dtb__1218) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1230) -> (match dtb__1230 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1231, dtb__1232) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1217)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1231, (Frontend_dReserved.v_joinWithAt dtb__1232)))) dtb__1231) (Frontend_dReserved.v_joinWithAt dtb__1232))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1217)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1218, dtb__1219))) dtb__1216) (Frontend_dAst.v_nodeRefSpan dtb__1217)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1218, dtb__1219))) dtb__1216) (Frontend_dAst.v_nodeRefSpan dtb__1217)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> (let nd_uscrut11 = (Frontend_dReserved.v_classify dtb__1218) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1233) -> (match dtb__1233 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1234, dtb__1235) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1217)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1234, (Frontend_dReserved.v_joinWithAt dtb__1235)))) dtb__1234) (Frontend_dReserved.v_joinWithAt dtb__1235))
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1217)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1218, dtb__1219))) dtb__1216) (Frontend_dAst.v_nodeRefSpan dtb__1217)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1218, dtb__1219))) dtb__1216) (Frontend_dAst.v_nodeRefSpan dtb__1217)) B_dData_dMaybe.C_Maybe_Nothing)
))
)
  | _ -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) dtb__1215) dtb__1216) (Frontend_dAst.v_nodeRefSpan dtb__1217)) B_dData_dMaybe.C_Maybe_Nothing)
)
  | Frontend_dAst.C_Expr_EPi (dtb__1236, dtb__1237, dtb__1238, dtb__1239, dtb__1240, dtb__1241) -> ((((((((((v_inferPiFuel (fuel - 1)) globals) ctx) ec) dtb__1236) dtb__1237) dtb__1238) dtb__1239) dtb__1240) (Frontend_dAst.v_nodeRefSpan dtb__1241))
  | Frontend_dAst.C_Expr_EFloat (dtb__1242, dtb__1243) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TFloat (dtb__1242)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_floatTypeName, B_dData_dList.C_List_Nil)))); B_dData_dPair.f_Pair_second = ec } }))
  | Frontend_dAst.C_Expr_EStr (dtb__1244, dtb__1245) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TStr (dtb__1244)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_strTypeName, B_dData_dList.C_List_Nil)))); B_dData_dPair.f_Pair_second = ec } }))
  | Frontend_dAst.C_Expr_EInt (dtb__1246, dtb__1247) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TInt (dtb__1246)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_intTypeName, B_dData_dList.C_List_Nil)))); B_dData_dPair.f_Pair_second = ec } }))
  | Frontend_dAst.C_Expr_EVar (dtb__1248, dtb__1249) -> (if (dtb__1248 = "Type") then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Value_VType ((Core_dTerm.v_levelSucc Core_dTerm.v_levelZero))); B_dData_dPair.f_Pair_second = ec } })) else (let nd_uscrut8 = (Frontend_dReserved.v_classify dtb__1248) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1250) -> (match dtb__1250 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1251, dtb__1252) -> ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__1249)) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousName (dtb__1251, (Frontend_dReserved.v_joinWithAt dtb__1252)))) dtb__1251) (Frontend_dReserved.v_joinWithAt dtb__1252))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__1253, dtb__1254) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1249)) B_dData_dMaybe.C_Maybe_Nothing) dtb__1253) dtb__1254)) (fun (t : string) -> (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) t) (Frontend_dAst.v_nodeRefSpan dtb__1249))))
  | _ -> (if (Frontend_dReserved.v_isHoleName dtb__1248) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1249)) Base_dDiagnostics_dTc.C_TcErr_HoleNoExpectedType) else (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) dtb__1248) (Frontend_dAst.v_nodeRefSpan dtb__1249)))
)
  | _ -> (if (Frontend_dReserved.v_isHoleName dtb__1248) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1249)) Base_dDiagnostics_dTc.C_TcErr_HoleNoExpectedType) else (((((Elab_dTerm_dSupport.v_inferVarRef globals) ctx) ec) dtb__1248) (Frontend_dAst.v_nodeRefSpan dtb__1249)))
)))
  | _ -> failwith "DT: impossible branch"
))))
# 1187 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabEFieldFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (base : Frontend_dAst.t_Expr) (fname : string) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) base)) (fun (pb : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut8 = pb in (match nd_uscrut8 with
  | { B_dData_dPair.f_Pair_first = dtb__1255; B_dData_dPair.f_Pair_second = dtb__1256 } -> (match dtb__1256 with
  | { B_dData_dPair.f_Pair_first = dtb__1257; B_dData_dPair.f_Pair_second = dtb__1258 } -> (match ((v_recordTypeOf dtb__1258) dtb__1257) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1259) -> ((Base_dCommon.v_bind ((((v_recordFieldPlan dtb__1258) dtb__1257) fname) sp)) (fun (plan : t_FieldAccessPlan) -> (let arity = (B_dData_dList.v_length ((plan).f_FieldAccessPlan_planData).Elab_dTypes.f_DtData_dtDataParams) in (let tele = ((B_dData_dList.v_drop arity) (Elab_dTypes.v_dtCtorTelescope (plan).f_FieldAccessPlan_planCtor)) in (let proj = (Core_dTerm.C_Term_TProj (dtb__1255, (Elab_dTypes.v_dtCtorName (plan).f_FieldAccessPlan_planCtor), tele, (arity + (plan).f_FieldAccessPlan_planField), (plan).f_FieldAccessPlan_planField)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = proj; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (plan).f_FieldAccessPlan_planType; B_dData_dPair.f_Pair_second = dtb__1258 } })))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_hasFieldAccessFuel (fuel - 1)) globals) ctx) dtb__1258) dtb__1255) dtb__1257) fname) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 1213 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabERecUpdateFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (base : Frontend_dAst.t_Expr) (fields : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fields with
  | B_dData_dList.C_List_Nil -> ((Elab_dTypes.v_errAt sp) "record update needs at least one field")
  | _ -> (if (Elab_dRecords.v_hasDuplicateFieldNames fields) then ((Elab_dTypes.v_errAt sp) "duplicate field in record update") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) base)) (fun (pb : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut8 = pb in (match nd_uscrut8 with
  | { B_dData_dPair.f_Pair_first = dtb__1260; B_dData_dPair.f_Pair_second = dtb__1261 } -> (match dtb__1261 with
  | { B_dData_dPair.f_Pair_first = dtb__1262; B_dData_dPair.f_Pair_second = dtb__1263 } -> ((Base_dCommon.v_bind ((((v_recordUpdatePlan dtb__1263) dtb__1262) fields) sp)) (fun (plan : t_UpdateAccessPlan) -> (let body = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Elab_dTypes.v_dtCtorName (plan).f_UpdateAccessPlan_upCtor), (Frontend_dAst.v_detachedNodeRef sp))), (plan).f_UpdateAccessPlan_upBodyArgs, (Frontend_dAst.v_detachedNodeRef sp))) in ((Base_dCommon.v_bind ((((((((((((v_elabConAltFuel (fuel - 1)) globals) ctx) dtb__1263) (plan).f_UpdateAccessPlan_upData) (plan).f_UpdateAccessPlan_upIdxs) ((Elab_dTypes.v_evalCtx ctx) dtb__1260)) dtb__1262) (Elab_dTypes.v_dtCtorName (plan).f_UpdateAccessPlan_upCtor)) ((v_recordFieldPats (plan).f_UpdateAccessPlan_upFieldCount) sp)) sp) body)) (fun (q : (Core_dTerm.t_CaseAlt, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__1264; B_dData_dPair.f_Pair_second = dtb__1265 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TRecUpd (dtb__1260, (dtb__1264).Core_dTerm.f_CaseAlt_caseAltName, (Core_dTerm.v_binderPairs (dtb__1264).Core_dTerm.f_CaseAlt_caseAltBinders), (plan).f_UpdateAccessPlan_upFieldIndices, (dtb__1264).Core_dTerm.f_CaseAlt_caseAltBody)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1262; B_dData_dPair.f_Pair_second = dtb__1265 } }))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
)))
# 1242 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAnnFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (value : Frontend_dAst.t_Expr) (ty : Frontend_dAst.t_Expr) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) ty)) (fun (pt : (Core_dTerm.t_Term, (Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut8 = pt in (match nd_uscrut8 with
  | { B_dData_dPair.f_Pair_first = dtb__1266; B_dData_dPair.f_Pair_second = dtb__1267 } -> (match dtb__1267 with
  | { B_dData_dPair.f_Pair_first = dtb__1268; B_dData_dPair.f_Pair_second = dtb__1269 } -> (let tyVal = ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__1266) in ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1269) value) tyVal)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1270; B_dData_dPair.f_Pair_second = dtb__1271 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1270; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = tyVal; B_dData_dPair.f_Pair_second = dtb__1271 } }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 1260 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferPiFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (implicit : bool) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (dom : Frontend_dAst.t_Expr) (cod : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) dom)) (fun (pd : (Core_dTerm.t_Term, (Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut11 = pd in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__1272; B_dData_dPair.f_Pair_second = dtb__1273 } -> (match dtb__1273 with
  | { B_dData_dPair.f_Pair_first = dtb__1274; B_dData_dPair.f_Pair_second = dtb__1275 } -> (let domVal = ((Elab_dTypes.v_evalCtx ctx) dtb__1272) in (let isTypeDom = (Elab_dMeta.v_isTypeDomain domVal) in (let isLinDom = ((Elab_dMeta.v_isLinearType ec) domVal) in (let _ulvl = (Elab_dTypes.v_ctxDepth ctx) in (let ctx2 = (((Elab_dTypes.v_ctxBind name) dtb__1272) ctx) in (let badQty = (match qty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1281) -> (if implicit then true else isTypeDom)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) in (let badLinQty = (match qty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1280) -> (if (Frontend_dAst.v_qtyIsZero dtb__1280) then isLinDom else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) in (if badQty then (if implicit then (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_MultiplicityImplicit (name))) name) else (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_MultiplicityTypeDomain (name))) name)) else (if badLinQty then (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_LinearTypeNeedsOne (name))) name) else ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx2) dtb__1275) cod)) (fun (pc : (Core_dTerm.t_Term, (Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut28 = pc in (match nd_uscrut28 with
  | { B_dData_dPair.f_Pair_first = dtb__1276; B_dData_dPair.f_Pair_second = dtb__1277 } -> (match dtb__1277 with
  | { B_dData_dPair.f_Pair_first = dtb__1278; B_dData_dPair.f_Pair_second = dtb__1279 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TPi (name, implicit, (if isLinDom then Core_dTerm.C_Rig_Rig1 else (if implicit then ((Elab_dMeta.v_implicitBinderRig ec) domVal) else (((Elab_dMeta.v_rigOfQty false) isTypeDom) qty))), dtb__1272, dtb__1276)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Value_VType (((Core_dTerm.v_levelMax dtb__1274) dtb__1278))); B_dData_dPair.f_Pair_second = dtb__1279 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 1324 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut8 = fn in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EVar (dtb__1282, dtb__1283) -> (if (dtb__1282 = "->") then (let nd_uscrut11 = args in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1284, dtb__1285) -> (match dtb__1285 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1286, dtb__1287) -> (match dtb__1287 with
  | B_dData_dList.C_List_Nil -> ((((((((((v_inferPiFuel (fuel - 1)) globals) ctx) ec) "_") false) B_dData_dMaybe.C_Maybe_Nothing) dtb__1284) dtb__1286) sp)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_InvalidArrowType)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_InvalidArrowType)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_InvalidArrowType)
)) else (if (dtb__1282 = "Type") then (let nd_uscrut11 = args in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1288, dtb__1289) -> (match dtb__1288 with
  | Frontend_dAst.C_Expr_EInt (dtb__1290, dtb__1291) -> (match dtb__1289 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1290 < 0) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1291)) Base_dDiagnostics_dTc.C_TcErr_UniverseLevelNonNegative) else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TType ((Core_dTerm.v_levelOfInt dtb__1290))); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Value_VType ((Core_dTerm.v_levelSucc (Core_dTerm.v_levelOfInt dtb__1290)))); B_dData_dPair.f_Pair_second = ec } })))
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1283)) Base_dDiagnostics_dTc.C_TcErr_TypeLevelArg)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1283)) Base_dDiagnostics_dTc.C_TcErr_TypeLevelArg)
)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1283)) Base_dDiagnostics_dTc.C_TcErr_TypeLevelArg)
)) else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1292, dtb__1293) -> (if (Elab_dTerm_dSupport.v_isFieldSelectorName dtb__1292) then ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint) else (if (Frontend_dReserved.v_isOverCtorName dtb__1292) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1293)) B_dData_dMaybe.C_Maybe_Nothing) (Frontend_dReserved.v_overCtorShort dtb__1292)) (Frontend_dReserved.v_overCtorTargets dtb__1292))) (fun (t : string) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1293))) args) sp) hint))) else (match ((Elab_dTypes.v_ctxLookup dtb__1292) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1294) -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) dtb__1292) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1295) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__1295))) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut17 = pa in (match nd_uscrut17 with
  | { B_dData_dPair.f_Pair_first = dtb__1296; B_dData_dPair.f_Pair_second = dtb__1297 } -> (match dtb__1297 with
  | { B_dData_dPair.f_Pair_first = dtb__1298; B_dData_dPair.f_Pair_second = dtb__1299 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (((Elab_dMeta.v_ctorAppTermEc dtb__1299) (Core_dTerm.C_Term_TGlobal (dtb__1292))) dtb__1296); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1298; B_dData_dPair.f_Pair_second = dtb__1299 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup dtb__1292) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1300) -> (if (((v_skipArithSpecForHint ec) dtb__1292) hint) then ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1300)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut18 = pa in (match nd_uscrut18 with
  | { B_dData_dPair.f_Pair_first = dtb__1301; B_dData_dPair.f_Pair_second = dtb__1302 } -> (match dtb__1302 with
  | { B_dData_dPair.f_Pair_first = dtb__1303; B_dData_dPair.f_Pair_second = dtb__1304 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (((Elab_dMeta.v_ctorAppTermEc dtb__1304) (Core_dTerm.C_Term_TGlobal (dtb__1292))) dtb__1301); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1303; B_dData_dPair.f_Pair_second = dtb__1304 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1292) args) sp)) (fun (mspec : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1305) -> (Base_dDiag.C_Check_OkC (dtb__1305))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1300)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut20 = pa in (match nd_uscrut20 with
  | { B_dData_dPair.f_Pair_first = dtb__1306; B_dData_dPair.f_Pair_second = dtb__1307 } -> (match dtb__1307 with
  | { B_dData_dPair.f_Pair_first = dtb__1308; B_dData_dPair.f_Pair_second = dtb__1309 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (((Elab_dMeta.v_ctorAppTermEc dtb__1309) (Core_dTerm.C_Term_TGlobal (dtb__1292))) dtb__1306); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1308; B_dData_dPair.f_Pair_second = dtb__1309 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1292) args) sp)) (fun (mspec : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1310) -> (Base_dDiag.C_Check_OkC (dtb__1310))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__1293)) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__1292))) dtb__1292)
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
  | Frontend_dAst.C_Expr_EVar (dtb__1311, dtb__1312) -> (if (Elab_dTerm_dSupport.v_isFieldSelectorName dtb__1311) then ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint) else (if (Frontend_dReserved.v_isOverCtorName dtb__1311) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1312)) B_dData_dMaybe.C_Maybe_Nothing) (Frontend_dReserved.v_overCtorShort dtb__1311)) (Frontend_dReserved.v_overCtorTargets dtb__1311))) (fun (t : string) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1312))) args) sp) hint))) else (match ((Elab_dTypes.v_ctxLookup dtb__1311) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1313) -> ((((((((v_inferAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) dtb__1311) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1314) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__1314))) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut15 = pa in (match nd_uscrut15 with
  | { B_dData_dPair.f_Pair_first = dtb__1315; B_dData_dPair.f_Pair_second = dtb__1316 } -> (match dtb__1316 with
  | { B_dData_dPair.f_Pair_first = dtb__1317; B_dData_dPair.f_Pair_second = dtb__1318 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (((Elab_dMeta.v_ctorAppTermEc dtb__1318) (Core_dTerm.C_Term_TGlobal (dtb__1311))) dtb__1315); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1317; B_dData_dPair.f_Pair_second = dtb__1318 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_globalsLookup dtb__1311) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1319) -> (if (((v_skipArithSpecForHint ec) dtb__1311) hint) then ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1319)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut16 = pa in (match nd_uscrut16 with
  | { B_dData_dPair.f_Pair_first = dtb__1320; B_dData_dPair.f_Pair_second = dtb__1321 } -> (match dtb__1321 with
  | { B_dData_dPair.f_Pair_first = dtb__1322; B_dData_dPair.f_Pair_second = dtb__1323 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (((Elab_dMeta.v_ctorAppTermEc dtb__1323) (Core_dTerm.C_Term_TGlobal (dtb__1311))) dtb__1320); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1322; B_dData_dPair.f_Pair_second = dtb__1323 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1311) args) sp)) (fun (mspec : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1324) -> (Base_dDiag.C_Check_OkC (dtb__1324))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1319)) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut18 = pa in (match nd_uscrut18 with
  | { B_dData_dPair.f_Pair_first = dtb__1325; B_dData_dPair.f_Pair_second = dtb__1326 } -> (match dtb__1326 with
  | { B_dData_dPair.f_Pair_first = dtb__1327; B_dData_dPair.f_Pair_second = dtb__1328 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (((Elab_dMeta.v_ctorAppTermEc dtb__1328) (Core_dTerm.C_Term_TGlobal (dtb__1311))) dtb__1325); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1327; B_dData_dPair.f_Pair_second = dtb__1328 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1311) args) sp)) (fun (mspec : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1329) -> (Base_dDiag.C_Check_OkC (dtb__1329))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__1312)) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__1311))) dtb__1311)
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
and v_inferAppGeneralFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1330, dtb__1331) -> ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__1330) args) sp)) (fun (mspec : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mspec with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1332) -> (Base_dDiag.C_Check_OkC (dtb__1332))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_inferAppGeneralGoFuel (fuel - 1)) globals) ctx) ec) fn) args) sp) hint)
)))
# 1412 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppGeneralGoFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) fn)) (fun (pf : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut9 = pf in (match nd_uscrut9 with
  | { B_dData_dPair.f_Pair_first = dtb__1333; B_dData_dPair.f_Pair_second = dtb__1334 } -> (match dtb__1334 with
  | { B_dData_dPair.f_Pair_first = dtb__1335; B_dData_dPair.f_Pair_second = dtb__1336 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) dtb__1336) dtb__1335) args) sp) hint)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut19 = pa in (match nd_uscrut19 with
  | { B_dData_dPair.f_Pair_first = dtb__1337; B_dData_dPair.f_Pair_second = dtb__1338 } -> (match dtb__1338 with
  | { B_dData_dPair.f_Pair_first = dtb__1339; B_dData_dPair.f_Pair_second = dtb__1340 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (((Elab_dMeta.v_ctorAppTerm (Elab_dTypes.v_ecDatas dtb__1340)) dtb__1333) dtb__1337); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1339; B_dData_dPair.f_Pair_second = dtb__1340 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 1428 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferArgsFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((((v_inferArgsGo 64) globals) ctx) ec) ty) args) sp) hint)))
# 1593 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferArgsGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let forced = ((Elab_dTypes.v_forceVal ec) ty) in (match forced with
  | Core_dTerm.C_Value_VPi (dtb__1341, dtb__1342, dtb__1343, dtb__1344, dtb__1345) -> (if dtb__1342 then (if ((Elab_dDict.v_isDictDomain ec) dtb__1344) then (if ((Elab_dDict.v_dictArgUnsolvedMeta ec) dtb__1344) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec) dtb__1344) dtb__1345) args) sp) hint) else ((Base_dCommon.v_bind (((((((v_constrainDictDomFuel (fuel - 1)) globals) ec) ctx) dtb__1344) args) sp)) (fun (ec0 : Elab_dTypes.t_Ec) -> (let nd_uscrut15 = (((((Elab_dDict.v_searchInstanceIn globals) ctx) ec0) ((Elab_dTypes.v_forceVal ec0) dtb__1344)) sp) in (match nd_uscrut15 with
  | Base_dDiag.C_Check_ErrC (dtb__1346) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP ec0)) ((Elab_dTypes.v_forceVal ec0) dtb__1344)) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec0) dtb__1344) dtb__1345) args) sp) hint) else (if ((Elab_dDict.v_isRigidDictArg ec0) ((Elab_dTypes.v_forceVal ec0) dtb__1344)) then (((((((((v_deferDictBinderFuel (fuel - 1)) globals) ctx) ec0) dtb__1344) dtb__1345) args) sp) hint) else (Base_dDiag.C_Check_ErrC (dtb__1346))))
  | Base_dDiag.C_Check_OkC (dtb__1347) -> (match dtb__1347 with
  | { B_dData_dPair.f_Pair_first = dtb__1348; B_dData_dPair.f_Pair_second = dtb__1349 } -> (let ty2 = ((Core_dEval.v_applyClosure dtb__1345) ((Elab_dTypes.v_evalCtx ctx) dtb__1348)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1349) ty2) args) sp) hint)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut24 = q in (match nd_uscrut24 with
  | { B_dData_dPair.f_Pair_first = dtb__1350; B_dData_dPair.f_Pair_second = dtb__1351 } -> (match dtb__1351 with
  | { B_dData_dPair.f_Pair_first = dtb__1352; B_dData_dPair.f_Pair_second = dtb__1353 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__1348; B_dData_dPair.f_Pair_second = Core_dTerm.C_Rig_RigOmega }, dtb__1350)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1352; B_dData_dPair.f_Pair_second = dtb__1353 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))) else (if ((Elab_dDict.v_isMemberDomain ec) dtb__1344) then (match ((((Elab_dDict.v_memberLookup 64) (Elab_dTypes.v_ctxDepth ctx)) ec) dtb__1344) with
  | Elab_dDict.C_MemberLookup_MemberFound (dtb__1354, dtb__1355) -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1355) ((Core_dEval.v_applyClosure dtb__1345) dtb__1354)) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut17 = p in (match nd_uscrut17 with
  | { B_dData_dPair.f_Pair_first = dtb__1356; B_dData_dPair.f_Pair_second = dtb__1357 } -> (match dtb__1357 with
  | { B_dData_dPair.f_Pair_first = dtb__1358; B_dData_dPair.f_Pair_second = dtb__1359 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((Core_dEval.v_quote (Elab_dTypes.v_ctxDepth ctx)) dtb__1354); B_dData_dPair.f_Pair_second = Core_dTerm.C_Rig_Rig0 }, dtb__1356)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1358; B_dData_dPair.f_Pair_second = dtb__1359 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | Elab_dDict.C_MemberLookup_MemberAbsent -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_NoInstanceFound ("row membership"))) "row membership")
  | Elab_dDict.C_MemberLookup_MemberAmbiguous (dtb__1360) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__1361; B_dData_dPair.f_Pair_second = dtb__1362 } -> (let ec2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1362) Elab_dTypes.C_ConstraintKind_CkRow) m) dtb__1344) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ec2) ((Core_dEval.v_applyClosure dtb__1345) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__1361))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut22 = p in (match nd_uscrut22 with
  | { B_dData_dPair.f_Pair_first = dtb__1363; B_dData_dPair.f_Pair_second = dtb__1364 } -> (match dtb__1364 with
  | { B_dData_dPair.f_Pair_first = dtb__1365; B_dData_dPair.f_Pair_second = dtb__1366 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__1361; B_dData_dPair.f_Pair_second = Core_dTerm.C_Rig_Rig0 }, dtb__1363)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1365; B_dData_dPair.f_Pair_second = dtb__1366 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | Elab_dDict.C_MemberLookup_MemberStuck -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__1367; B_dData_dPair.f_Pair_second = dtb__1368 } -> (let ec2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__1368) Elab_dTypes.C_ConstraintKind_CkRow) m) dtb__1344) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) in ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ec2) ((Core_dEval.v_applyClosure dtb__1345) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__1367))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut21 = p in (match nd_uscrut21 with
  | { B_dData_dPair.f_Pair_first = dtb__1369; B_dData_dPair.f_Pair_second = dtb__1370 } -> (match dtb__1370 with
  | { B_dData_dPair.f_Pair_first = dtb__1371; B_dData_dPair.f_Pair_second = dtb__1372 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__1367; B_dData_dPair.f_Pair_second = Core_dTerm.C_Rig_Rig0 }, dtb__1369)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1371; B_dData_dPair.f_Pair_second = dtb__1372 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) else (if (((Elab_dMeta.v_isImplicitDomain ctx) ec) dtb__1344) then (if ((Elab_dMeta.v_isStringImplicitDomain ec) dtb__1344) then (match args with
  | B_dData_dList.C_List__x58__x58_ (dtb__1373, dtb__1374) -> (match (v_instArgOperand dtb__1373) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1375) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1375) dtb__1344)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1376; B_dData_dPair.f_Pair_second = dtb__1377 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1377) ((Core_dEval.v_applyClosure dtb__1345) ((Elab_dTypes.v_evalCtx ctx) dtb__1376))) dtb__1374) sp) hint)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut25 = q in (match nd_uscrut25 with
  | { B_dData_dPair.f_Pair_first = dtb__1378; B_dData_dPair.f_Pair_second = dtb__1379 } -> (match dtb__1379 with
  | { B_dData_dPair.f_Pair_first = dtb__1380; B_dData_dPair.f_Pair_second = dtb__1381 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__1376; B_dData_dPair.f_Pair_second = dtb__1343 }, dtb__1378)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1380; B_dData_dPair.f_Pair_second = dtb__1381 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__1382; B_dData_dPair.f_Pair_second = dtb__1383 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1383) ((Core_dEval.v_applyClosure dtb__1345) ((Elab_dTypes.v_evalCtx ctx) dtb__1382))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut23 = p in (match nd_uscrut23 with
  | { B_dData_dPair.f_Pair_first = dtb__1384; B_dData_dPair.f_Pair_second = dtb__1385 } -> (match dtb__1385 with
  | { B_dData_dPair.f_Pair_first = dtb__1386; B_dData_dPair.f_Pair_second = dtb__1387 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__1382; B_dData_dPair.f_Pair_second = dtb__1343 }, dtb__1384)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1386; B_dData_dPair.f_Pair_second = dtb__1387 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__1388; B_dData_dPair.f_Pair_second = dtb__1389 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1389) ((Core_dEval.v_applyClosure dtb__1345) ((Elab_dTypes.v_evalCtx ctx) dtb__1388))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut20 = p in (match nd_uscrut20 with
  | { B_dData_dPair.f_Pair_first = dtb__1390; B_dData_dPair.f_Pair_second = dtb__1391 } -> (match dtb__1391 with
  | { B_dData_dPair.f_Pair_first = dtb__1392; B_dData_dPair.f_Pair_second = dtb__1393 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__1388; B_dData_dPair.f_Pair_second = dtb__1343 }, dtb__1390)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1392; B_dData_dPair.f_Pair_second = dtb__1393 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__1394; B_dData_dPair.f_Pair_second = dtb__1395 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1395) ((Core_dEval.v_applyClosure dtb__1345) ((Elab_dTypes.v_evalCtx ctx) dtb__1394))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut19 = p in (match nd_uscrut19 with
  | { B_dData_dPair.f_Pair_first = dtb__1396; B_dData_dPair.f_Pair_second = dtb__1397 } -> (match dtb__1397 with
  | { B_dData_dPair.f_Pair_first = dtb__1398; B_dData_dPair.f_Pair_second = dtb__1399 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__1394; B_dData_dPair.f_Pair_second = dtb__1343 }, dtb__1396)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1398; B_dData_dPair.f_Pair_second = dtb__1399 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)) else ((Base_dDiagnostics_dTc.v_tcErr0 sp) Base_dDiagnostics_dTc.C_TcErr_ImplicitParamKind)))) else (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = forced; B_dData_dPair.f_Pair_second = ec } }))
  | B_dData_dList.C_List__x58__x58_ (dtb__1400, dtb__1401) -> (let ec0 = (match hint with
  | B_dData_dMaybe.C_Maybe_Nothing -> ec
  | B_dData_dMaybe.C_Maybe_Just (dtb__1408) -> (if (((((v_remainingExplicitPis 64) ctx) ec) forced) = (B_dData_dList.v_length args)) then (match ((((v_tryUseHint ctx) dtb__1408) ec) forced) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ec
  | B_dData_dMaybe.C_Maybe_Just (dtb__1409) -> dtb__1409
  | _ -> failwith "DT: impossible branch"
) else ec)
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain ec0) sp) dtb__1341) dtb__1343) dtb__1344)) (fun (argRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind (((v_expandArgListLit ec0) dtb__1344) dtb__1400)) (fun (a2 : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec0) a2) dtb__1344)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1402; B_dData_dPair.f_Pair_second = dtb__1403 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) dtb__1403) ((Core_dEval.v_applyClosure dtb__1345) ((Elab_dTypes.v_evalCtx ctx) dtb__1402))) dtb__1401) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (q : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut26 = q in (match nd_uscrut26 with
  | { B_dData_dPair.f_Pair_first = dtb__1404; B_dData_dPair.f_Pair_second = dtb__1405 } -> (match dtb__1405 with
  | { B_dData_dPair.f_Pair_first = dtb__1406; B_dData_dPair.f_Pair_second = dtb__1407 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__1402; B_dData_dPair.f_Pair_second = argRig }, dtb__1404)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1406; B_dData_dPair.f_Pair_second = dtb__1407 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = forced; B_dData_dPair.f_Pair_second = ec } }))
  | B_dData_dList.C_List__x58__x58_ (dtb__1410, dtb__1411) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_exprSpan dtb__1410)) Base_dDiagnostics_dTc.C_TcErr_TooManyArgs)
  | _ -> failwith "DT: impossible branch"
)
))))
# 1733 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_deferDictBinderFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (hint : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__1412; B_dData_dPair.f_Pair_second = dtb__1413 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsGo (fuel - 1)) globals) ctx) ((((((Elab_dTypes.v_ecAddConstraint dtb__1413) Elab_dTypes.C_ConstraintKind_CkDict) m) ((Elab_dTypes.v_forceVal dtb__1413) dom)) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx))) ((Core_dEval.v_applyClosure clo) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__1412))) args) sp) hint)) (fun (p : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut15 = p in (match nd_uscrut15 with
  | { B_dData_dPair.f_Pair_first = dtb__1414; B_dData_dPair.f_Pair_second = dtb__1415 } -> (match dtb__1415 with
  | { B_dData_dPair.f_Pair_first = dtb__1416; B_dData_dPair.f_Pair_second = dtb__1417 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__1412; B_dData_dPair.f_Pair_second = Core_dTerm.C_Rig_RigOmega }, dtb__1414)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1416; B_dData_dPair.f_Pair_second = dtb__1417 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))
# 1751 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_constrainDictDomFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (dom : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dDict.v_dictClassArg ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ec))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1418) -> (match ((Elab_dDict.v_dictArgKind ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ec))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1419) -> (let nd_uscrut11 = dtb__1418 in (match nd_uscrut11 with
  | Core_dTerm.C_Value_VMeta (dtb__1420, dtb__1421) -> (match dtb__1421 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1418) dtb__1419) args) sp)) (fun (ecProbe : Elab_dTypes.t_Ec) -> (match ((Core_dTerm.v_metaLookup dtb__1420) (Elab_dTypes.v_ecSolTbl ecProbe)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1422) -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) (Elab_dTypes.v_ctxDepth ctx)) dtb__1420) B_dData_dList.C_List_Nil) dtb__1422) with
  | Base_dDiag.C_Check_OkC (dtb__1423) -> (Base_dDiag.C_Check_OkC (((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__1423))))
  | Base_dDiag.C_Check_ErrC (dtb__1424) -> (Base_dDiag.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1418) dtb__1419) args) sp)
)
  | _ -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) ec) ctx) dtb__1418) dtb__1419) args) sp)
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1779 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_constrainDictDomGoKFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (argTy : Core_dTerm.t_Value) (argKind : Core_dTerm.t_Value) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match args with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (ec))
  | B_dData_dList.C_List__x58__x58_ (dtb__1425, dtb__1426) -> (let nd_uscrut11 = (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1425) in (match nd_uscrut11 with
  | Base_dDiag.C_Check_OkC (dtb__1427) -> (match dtb__1427 with
  | { B_dData_dPair.f_Pair_first = dtb__1428; B_dData_dPair.f_Pair_second = dtb__1429 } -> (match dtb__1429 with
  | { B_dData_dPair.f_Pair_first = dtb__1430; B_dData_dPair.f_Pair_second = dtb__1431 } -> (let forced = ((Elab_dTypes.v_forceVal dtb__1431) dtb__1430) in (if (Core_dTerm.v_isTypeValue forced) then ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1431) ctx) argTy) argKind) dtb__1426) sp) else (if (((((Elab_dDict.v_argHeadMatchesKind globals) dtb__1431) ctx) forced) argKind) then (match ((((Elab_dMeta.v_convEc dtb__1431) (Elab_dTypes.v_ctxDepth ctx)) argTy) (Elab_dDict.v_neutralHeadOrSelf forced)) with
  | Base_dDiag.C_Check_OkC (dtb__1432) -> (Base_dDiag.C_Check_OkC (dtb__1432))
  | Base_dDiag.C_Check_ErrC (dtb__1433) -> ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1431) ctx) argTy) argKind) dtb__1426) sp)
  | _ -> failwith "DT: impossible branch"
) else ((((((((v_constrainDictDomGoKFuel (fuel - 1)) globals) dtb__1431) ctx) argTy) argKind) dtb__1426) sp))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__1434) -> (Base_dDiag.C_Check_OkC (ec))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 1908 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithCheckFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((v_arithOpNameOf ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1435) -> ((((((((v_specializeArithCheckOpFuel (fuel - 1)) globals) ctx) ec) dtb__1435) args) expected) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))
# 1918 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithCheckOpFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut8 = args in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1436, dtb__1437) -> (match dtb__1437 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1438, dtb__1439) -> (match dtb__1439 with
  | B_dData_dList.C_List_Nil -> (if ((v_isNatTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1436) v_natTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pa with
  | { B_dData_dPair.f_Pair_first = dtb__1440; B_dData_dPair.f_Pair_second = dtb__1441 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1441) dtb__1438) v_natTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pb with
  | { B_dData_dPair.f_Pair_first = dtb__1442; B_dData_dPair.f_Pair_second = dtb__1443 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (((v_natApp2 op) dtb__1440) dtb__1442); B_dData_dPair.f_Pair_second = dtb__1443 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if ((v_isIntTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1436) v_intTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pa with
  | { B_dData_dPair.f_Pair_first = dtb__1444; B_dData_dPair.f_Pair_second = dtb__1445 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1445) dtb__1438) v_intTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pb with
  | { B_dData_dPair.f_Pair_first = dtb__1446; B_dData_dPair.f_Pair_second = dtb__1447 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (((v_intApp2 op) dtb__1444) dtb__1446); B_dData_dPair.f_Pair_second = dtb__1447 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) else (if ((v_isFloatTy ec) expected) then ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__1436) v_floatTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pa with
  | { B_dData_dPair.f_Pair_first = dtb__1448; B_dData_dPair.f_Pair_second = dtb__1449 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1449) dtb__1438) v_floatTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pb with
  | { B_dData_dPair.f_Pair_first = dtb__1450; B_dData_dPair.f_Pair_second = dtb__1451 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (((v_floatApp2 op) dtb__1448) dtb__1450); B_dData_dPair.f_Pair_second = dtb__1451 }))))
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
and v_specializeArithAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((v_arithOpNameOf ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1452) -> (((((((v_specializeArithAppOpFuel (fuel - 1)) globals) ctx) ec) dtb__1452) args) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))
# 1974 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeArithAppOpFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1453, dtb__1454) -> (match dtb__1454 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1455, dtb__1456) -> (match dtb__1456 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__1453)) (fun (pa : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut16 = pa in (match nd_uscrut16 with
  | { B_dData_dPair.f_Pair_first = dtb__1457; B_dData_dPair.f_Pair_second = dtb__1458 } -> (match dtb__1458 with
  | { B_dData_dPair.f_Pair_first = dtb__1459; B_dData_dPair.f_Pair_second = dtb__1460 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__1460) dtb__1455)) (fun (pb : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut26 = pb in (match nd_uscrut26 with
  | { B_dData_dPair.f_Pair_first = dtb__1461; B_dData_dPair.f_Pair_second = dtb__1462 } -> (match dtb__1462 with
  | { B_dData_dPair.f_Pair_first = dtb__1463; B_dData_dPair.f_Pair_second = dtb__1464 } -> (if (if ((v_isNatTy dtb__1464) dtb__1459) then ((v_isNatTy dtb__1464) dtb__1463) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (((v_natApp2 op) dtb__1457) dtb__1461); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = v_natTyValue; B_dData_dPair.f_Pair_second = dtb__1464 } })))) else (if (if ((v_isIntTy dtb__1464) dtb__1459) then ((v_isIntTy dtb__1464) dtb__1463) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (((v_intApp2 op) dtb__1457) dtb__1461); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = v_intTyValue; B_dData_dPair.f_Pair_second = dtb__1464 } })))) else (if (if ((v_isFloatTy dtb__1464) dtb__1459) then ((v_isFloatTy dtb__1464) dtb__1463) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (((v_floatApp2 op) dtb__1457) dtb__1461); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = v_floatTyValue; B_dData_dPair.f_Pair_second = dtb__1464 } })))) else (if (if ((v_isNatTy dtb__1464) dtb__1459) then ((v_isIntTy dtb__1464) dtb__1463) else false) then (match (v_isEIntExpr dtb__1455) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1465) -> ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_exprSpan dtb__1455)) dtb__1465)) (fun (bNat : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (((v_natApp2 op) dtb__1457) bNat); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = v_natTyValue; B_dData_dPair.f_Pair_second = dtb__1464 } }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (((v_intApp2 op) (v_natToIntTerm dtb__1457)) dtb__1461); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = v_intTyValue; B_dData_dPair.f_Pair_second = dtb__1464 } }))))
  | _ -> failwith "DT: impossible branch"
) else (if (if ((v_isIntTy dtb__1464) dtb__1459) then ((v_isNatTy dtb__1464) dtb__1463) else false) then (match (v_isEIntExpr dtb__1453) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1466) -> ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_exprSpan dtb__1453)) dtb__1466)) (fun (aNat : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (((v_natApp2 op) aNat) dtb__1461); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = v_natTyValue; B_dData_dPair.f_Pair_second = dtb__1464 } }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (((v_intApp2 op) dtb__1457) (v_natToIntTerm dtb__1461)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = v_intTyValue; B_dData_dPair.f_Pair_second = dtb__1464 } }))))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))))
# 2014 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1467) -> (let simpleComp = (let nd_uscrut8 = (v_handleOperand expr) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1474) -> (match dtb__1474 with
  | { B_dData_dPair.f_Pair_first = dtb__1475; B_dData_dPair.f_Pair_second = dtb__1476 } -> (v_isSimpleComp dtb__1475)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let firstCall = (if simpleComp then ((((v_handleCallExpr globals) ec) expr) (Frontend_dAst.v_exprRef expr)) else ((((v_handleCallExprAt globals) ec) expr) (Frontend_dAst.v_exprRef expr))) in (let thirdCall = (if simpleComp then ((((v_handleCallExprAt globals) ec) expr) (Frontend_dAst.v_exprRef expr)) else ((((v_handleCallExpr globals) ec) expr) (Frontend_dAst.v_exprRef expr))) in ((Base_dCommon.v_bind firstCall) (fun (callExpr : Frontend_dAst.t_Expr) -> (match ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr) expected) with
  | Base_dDiag.C_Check_OkC (dtb__1468) -> (Base_dDiag.C_Check_OkC (dtb__1468))
  | Base_dDiag.C_Check_ErrC (dtb__1469) -> ((Base_dCommon.v_bind ((((v_handleCallExprAtHole globals) ec) expr) (Frontend_dAst.v_exprRef expr))) (fun (callExpr2 : Frontend_dAst.t_Expr) -> (match ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr2) expected) with
  | Base_dDiag.C_Check_OkC (dtb__1470) -> (Base_dDiag.C_Check_OkC (dtb__1470))
  | Base_dDiag.C_Check_ErrC (dtb__1471) -> ((Base_dCommon.v_bind thirdCall) (fun (callExpr3 : Frontend_dAst.t_Expr) -> (match ((Base_dObs.v_obsCheck "vuna.elab.term.retry-third") (fun (_u : int) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr3) expected))) with
  | Base_dDiag.C_Check_OkC (dtb__1472) -> (Base_dDiag.C_Check_OkC (dtb__1472))
  | Base_dDiag.C_Check_ErrC (dtb__1473) -> (Base_dDiag.C_Check_ErrC (dtb__1469))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_performOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1477) -> ((Base_dObs.v_obsCheck "vuna.elab.term.infer") (fun (_u : int) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1478) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) callExpr) expected)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_listLitElems expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1479) -> ((Base_dCommon.v_bind ((((v_expandListLit ec) ((v_listLitFamily ec) ((Elab_dTypes.v_forceVal ec) expected))) dtb__1479) (Frontend_dAst.v_exprSpan expr))) (fun (e2 : Frontend_dAst.t_Expr) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) e2) expected)))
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
and v_checkEFuelNoRow = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (v_doMarkerHead expr) then (match (v_decodeDoBlock expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1480) -> ((Base_dCommon.v_bind ((((((v_checkDoBlockFuel (fuel - 1)) globals) ctx) ec) dtb__1480) expected)) (fun (r : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1481) -> (Base_dDiag.C_Check_OkC (dtb__1481))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) (v_doChainFallback dtb__1480)) expected)
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
) else ((((((v_checkEFuelNoRowPlain fuel) globals) ctx) ec) expr) expected))))
# 2175 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRowPlain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((v_checkEFuelNoRowPlainGo fuel) globals) ctx) ec) expr) expected)))
# 2179 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkEFuelNoRowPlainGo = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = expr in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EInterp (dtb__1482, dtb__1483) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EDo (dtb__1484, dtb__1485) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1486, dtb__1487, dtb__1488) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ERecord (dtb__1489, dtb__1490, dtb__1491) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EField (dtb__1492, dtb__1493, dtb__1494) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_ELet (dtb__1495, dtb__1496, dtb__1497, dtb__1498) -> (((((((((v_checkLetFuel (fuel - 1)) globals) ctx) ec) dtb__1495) dtb__1496) dtb__1497) expected) (Frontend_dAst.v_nodeRefSpan dtb__1498))
  | Frontend_dAst.C_Expr_ECase (dtb__1499, dtb__1500, dtb__1501) -> ((((((((v_checkCaseFuel (fuel - 1)) globals) ctx) ec) dtb__1499) (v_altsToPairs dtb__1500)) expected) (Frontend_dAst.v_nodeRefSpan dtb__1501))
  | Frontend_dAst.C_Expr_EIf (dtb__1502, dtb__1503, dtb__1504, dtb__1505) -> ((Base_dCommon.v_bind ((((((v_checkCondBoolFuel (fuel - 1)) globals) ctx) ec) dtb__1502) (Frontend_dAst.v_nodeRefSpan dtb__1505))) (fun (pc : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pc with
  | { B_dData_dPair.f_Pair_first = dtb__1506; B_dData_dPair.f_Pair_second = dtb__1507 } -> (let attempt = ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1507) dtb__1503) expected)) (fun (pt : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pt with
  | { B_dData_dPair.f_Pair_first = dtb__1512; B_dData_dPair.f_Pair_second = dtb__1513 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1513) dtb__1504) expected)) (fun (pe : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pe with
  | { B_dData_dPair.f_Pair_first = dtb__1514; B_dData_dPair.f_Pair_second = dtb__1515 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TIf (dtb__1506, dtb__1512, dtb__1514)); B_dData_dPair.f_Pair_second = dtb__1515 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))) in (match attempt with
  | Base_dDiag.C_Check_OkC (dtb__1508) -> (Base_dDiag.C_Check_OkC (dtb__1508))
  | Base_dDiag.C_Check_ErrC (dtb__1509) -> (match ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) dtb__1507) expr) expected) with
  | Base_dDiag.C_Check_OkC (dtb__1510) -> (Base_dDiag.C_Check_OkC (dtb__1510))
  | Base_dDiag.C_Check_ErrC (dtb__1511) -> (Base_dDiag.C_Check_ErrC (dtb__1509))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_EPi (dtb__1516, dtb__1517, dtb__1518, dtb__1519, dtb__1520, dtb__1521) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | Frontend_dAst.C_Expr_EApp (dtb__1522, dtb__1523, dtb__1524) -> (match dtb__1522 with
  | Frontend_dAst.C_Expr_EVar (dtb__1525, dtb__1526) -> (if (dtb__1525 = "->") then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (if (dtb__1525 = "Type") then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (match dtb__1523 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1527, dtb__1528) -> (match dtb__1528 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1529, dtb__1530) -> (match dtb__1530 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut19 = (Frontend_dReserved.v_classify dtb__1525) in (match nd_uscrut19 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1531) -> (match dtb__1531 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1524)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | Frontend_dReserved.C_Reserved_RsAscribe -> ((Base_dCommon.v_bind (((((v_checkTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1529)) (fun (pt : (Core_dTerm.t_Term, (Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut23 = pt in (match nd_uscrut23 with
  | { B_dData_dPair.f_Pair_first = dtb__1532; B_dData_dPair.f_Pair_second = dtb__1533 } -> (match dtb__1533 with
  | { B_dData_dPair.f_Pair_first = dtb__1534; B_dData_dPair.f_Pair_second = dtb__1535 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1535) dtb__1527) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__1532))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1525, dtb__1526))) (B_dData_dList.C_List__x58__x58_ (dtb__1527, (B_dData_dList.C_List__x58__x58_ (dtb__1529, B_dData_dList.C_List_Nil))))) expected) (Frontend_dAst.v_nodeRefSpan dtb__1524))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1525, dtb__1526))) (B_dData_dList.C_List__x58__x58_ (dtb__1527, (B_dData_dList.C_List__x58__x58_ (dtb__1529, B_dData_dList.C_List_Nil))))) expected) (Frontend_dAst.v_nodeRefSpan dtb__1524))
))
  | _ -> (let nd_uscrut18 = (Frontend_dReserved.v_classify dtb__1525) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1536) -> (match dtb__1536 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1524)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1525, dtb__1526))) dtb__1523) expected) (Frontend_dAst.v_nodeRefSpan dtb__1524))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1525, dtb__1526))) dtb__1523) expected) (Frontend_dAst.v_nodeRefSpan dtb__1524))
))
)
  | _ -> (let nd_uscrut15 = (Frontend_dReserved.v_classify dtb__1525) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1537) -> (match dtb__1537 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1524)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1525, dtb__1526))) dtb__1523) expected) (Frontend_dAst.v_nodeRefSpan dtb__1524))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1525, dtb__1526))) dtb__1523) expected) (Frontend_dAst.v_nodeRefSpan dtb__1524))
))
)
  | _ -> (let nd_uscrut12 = (Frontend_dReserved.v_classify dtb__1525) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1538) -> (match dtb__1538 with
  | Frontend_dReserved.C_Reserved_RsInstArg -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__1524)) Base_dDiagnostics_dTc.C_TcErr_NoInstParam)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1525, dtb__1526))) dtb__1523) expected) (Frontend_dAst.v_nodeRefSpan dtb__1524))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1525, dtb__1526))) dtb__1523) expected) (Frontend_dAst.v_nodeRefSpan dtb__1524))
))
)))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) dtb__1522) dtb__1523) expected) (Frontend_dAst.v_nodeRefSpan dtb__1524))
)
  | Frontend_dAst.C_Expr_ELam (dtb__1539, dtb__1540, dtb__1541) -> ((((((((v_checkLamFuel (fuel - 1)) globals) ctx) ec) dtb__1539) dtb__1540) expected) (Frontend_dAst.v_nodeRefSpan dtb__1541))
  | Frontend_dAst.C_Expr_EFloat (dtb__1542, dtb__1543) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1544) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1545) -> (match dtb__1545 with
  | { B_dData_dPair.f_Pair_first = dtb__1546; B_dData_dPair.f_Pair_second = dtb__1547 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1547) dtb__1546) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1548, dtb__1549, dtb__1550) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1551) -> (match dtb__1551 with
  | { B_dData_dPair.f_Pair_first = dtb__1552; B_dData_dPair.f_Pair_second = dtb__1553 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1553) dtb__1552) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1554) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1555) -> (match dtb__1555 with
  | { B_dData_dPair.f_Pair_first = dtb__1556; B_dData_dPair.f_Pair_second = dtb__1557 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1557) dtb__1556) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1558) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1559) -> (match dtb__1559 with
  | { B_dData_dPair.f_Pair_first = dtb__1560; B_dData_dPair.f_Pair_second = dtb__1561 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1561) dtb__1560) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1562) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1563) -> (match dtb__1563 with
  | { B_dData_dPair.f_Pair_first = dtb__1564; B_dData_dPair.f_Pair_second = dtb__1565 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1565) dtb__1564) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1566) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1567) -> (match dtb__1567 with
  | { B_dData_dPair.f_Pair_first = dtb__1568; B_dData_dPair.f_Pair_second = dtb__1569 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1569) dtb__1568) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1570, dtb__1571, dtb__1572, dtb__1573, dtb__1574) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1575) -> (match dtb__1575 with
  | { B_dData_dPair.f_Pair_first = dtb__1576; B_dData_dPair.f_Pair_second = dtb__1577 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1577) dtb__1576) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1578, dtb__1579) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1580) -> (match dtb__1580 with
  | { B_dData_dPair.f_Pair_first = dtb__1581; B_dData_dPair.f_Pair_second = dtb__1582 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1582) dtb__1581) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1583, dtb__1584) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1585) -> (match dtb__1585 with
  | { B_dData_dPair.f_Pair_first = dtb__1586; B_dData_dPair.f_Pair_second = dtb__1587 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1587) dtb__1586) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1588, dtb__1589) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1590) -> (match dtb__1590 with
  | { B_dData_dPair.f_Pair_first = dtb__1591; B_dData_dPair.f_Pair_second = dtb__1592 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1592) dtb__1591) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1593) -> (match dtb__1593 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1594, dtb__1595) -> (match dtb__1595 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1594 = Base_dIntrinsics.v_floatTypeName) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TFloat (dtb__1542)); B_dData_dPair.f_Pair_second = ec })) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1596) -> (match dtb__1596 with
  | { B_dData_dPair.f_Pair_first = dtb__1597; B_dData_dPair.f_Pair_second = dtb__1598 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1598) dtb__1597) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1599) -> (match dtb__1599 with
  | { B_dData_dPair.f_Pair_first = dtb__1600; B_dData_dPair.f_Pair_second = dtb__1601 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1601) dtb__1600) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1602) -> (match dtb__1602 with
  | { B_dData_dPair.f_Pair_first = dtb__1603; B_dData_dPair.f_Pair_second = dtb__1604 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1604) dtb__1603) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1605, dtb__1606, dtb__1607) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1608) -> (match dtb__1608 with
  | { B_dData_dPair.f_Pair_first = dtb__1609; B_dData_dPair.f_Pair_second = dtb__1610 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1610) dtb__1609) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1611, dtb__1612, dtb__1613, dtb__1614, dtb__1615) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1616) -> (match dtb__1616 with
  | { B_dData_dPair.f_Pair_first = dtb__1617; B_dData_dPair.f_Pair_second = dtb__1618 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1618) dtb__1617) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1619) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromFloatTypeName) Base_dIntrinsics.v_fromFloatMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1543)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1620) -> (match dtb__1620 with
  | { B_dData_dPair.f_Pair_first = dtb__1621; B_dData_dPair.f_Pair_second = dtb__1622 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1622) dtb__1621) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1623, dtb__1624) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EStr (dtb__1625, dtb__1626) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1627) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1628) -> (match dtb__1628 with
  | { B_dData_dPair.f_Pair_first = dtb__1629; B_dData_dPair.f_Pair_second = dtb__1630 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1630) dtb__1629) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1631, dtb__1632, dtb__1633) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1634) -> (match dtb__1634 with
  | { B_dData_dPair.f_Pair_first = dtb__1635; B_dData_dPair.f_Pair_second = dtb__1636 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1636) dtb__1635) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1637) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1638) -> (match dtb__1638 with
  | { B_dData_dPair.f_Pair_first = dtb__1639; B_dData_dPair.f_Pair_second = dtb__1640 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1640) dtb__1639) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1641) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1642) -> (match dtb__1642 with
  | { B_dData_dPair.f_Pair_first = dtb__1643; B_dData_dPair.f_Pair_second = dtb__1644 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1644) dtb__1643) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1645) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1646) -> (match dtb__1646 with
  | { B_dData_dPair.f_Pair_first = dtb__1647; B_dData_dPair.f_Pair_second = dtb__1648 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1648) dtb__1647) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1649) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1650) -> (match dtb__1650 with
  | { B_dData_dPair.f_Pair_first = dtb__1651; B_dData_dPair.f_Pair_second = dtb__1652 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1652) dtb__1651) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1653, dtb__1654, dtb__1655, dtb__1656, dtb__1657) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1658) -> (match dtb__1658 with
  | { B_dData_dPair.f_Pair_first = dtb__1659; B_dData_dPair.f_Pair_second = dtb__1660 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1660) dtb__1659) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1661, dtb__1662) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1663) -> (match dtb__1663 with
  | { B_dData_dPair.f_Pair_first = dtb__1664; B_dData_dPair.f_Pair_second = dtb__1665 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1665) dtb__1664) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1666, dtb__1667) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1668) -> (match dtb__1668 with
  | { B_dData_dPair.f_Pair_first = dtb__1669; B_dData_dPair.f_Pair_second = dtb__1670 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1670) dtb__1669) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1671, dtb__1672) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1673) -> (match dtb__1673 with
  | { B_dData_dPair.f_Pair_first = dtb__1674; B_dData_dPair.f_Pair_second = dtb__1675 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1675) dtb__1674) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1676) -> (match dtb__1676 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1677, dtb__1678) -> (match dtb__1678 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1677 = Base_dIntrinsics.v_strTypeName) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TStr (dtb__1625)); B_dData_dPair.f_Pair_second = ec })) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1679) -> (match dtb__1679 with
  | { B_dData_dPair.f_Pair_first = dtb__1680; B_dData_dPair.f_Pair_second = dtb__1681 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1681) dtb__1680) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1682) -> (match dtb__1682 with
  | { B_dData_dPair.f_Pair_first = dtb__1683; B_dData_dPair.f_Pair_second = dtb__1684 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1684) dtb__1683) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1685) -> (match dtb__1685 with
  | { B_dData_dPair.f_Pair_first = dtb__1686; B_dData_dPair.f_Pair_second = dtb__1687 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1687) dtb__1686) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1688, dtb__1689, dtb__1690) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1691) -> (match dtb__1691 with
  | { B_dData_dPair.f_Pair_first = dtb__1692; B_dData_dPair.f_Pair_second = dtb__1693 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1693) dtb__1692) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1694, dtb__1695, dtb__1696, dtb__1697, dtb__1698) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1699) -> (match dtb__1699 with
  | { B_dData_dPair.f_Pair_first = dtb__1700; B_dData_dPair.f_Pair_second = dtb__1701 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1701) dtb__1700) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1702) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromStringTypeName) Base_dIntrinsics.v_fromStringMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1626)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1703) -> (match dtb__1703 with
  | { B_dData_dPair.f_Pair_first = dtb__1704; B_dData_dPair.f_Pair_second = dtb__1705 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1705) dtb__1704) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1706, dtb__1707) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EInt (dtb__1708, dtb__1709) -> (let nd_uscrut9 = ((Elab_dTypes.v_forceVal ec) expected) in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VFloat (dtb__1710) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1711) -> (match dtb__1711 with
  | { B_dData_dPair.f_Pair_first = dtb__1712; B_dData_dPair.f_Pair_second = dtb__1713 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1713) dtb__1712) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VIf (dtb__1714, dtb__1715, dtb__1716) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1717) -> (match dtb__1717 with
  | { B_dData_dPair.f_Pair_first = dtb__1718; B_dData_dPair.f_Pair_second = dtb__1719 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1719) dtb__1718) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VBool (dtb__1720) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1721) -> (match dtb__1721 with
  | { B_dData_dPair.f_Pair_first = dtb__1722; B_dData_dPair.f_Pair_second = dtb__1723 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1723) dtb__1722) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VStr (dtb__1724) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1725) -> (match dtb__1725 with
  | { B_dData_dPair.f_Pair_first = dtb__1726; B_dData_dPair.f_Pair_second = dtb__1727 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1727) dtb__1726) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNat (dtb__1728) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1729) -> (match dtb__1729 with
  | { B_dData_dPair.f_Pair_first = dtb__1730; B_dData_dPair.f_Pair_second = dtb__1731 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1731) dtb__1730) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VInt (dtb__1732) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1733) -> (match dtb__1733 with
  | { B_dData_dPair.f_Pair_first = dtb__1734; B_dData_dPair.f_Pair_second = dtb__1735 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1735) dtb__1734) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VProj (dtb__1736, dtb__1737, dtb__1738, dtb__1739, dtb__1740) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1741) -> (match dtb__1741 with
  | { B_dData_dPair.f_Pair_first = dtb__1742; B_dData_dPair.f_Pair_second = dtb__1743 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1743) dtb__1742) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCase (dtb__1744, dtb__1745) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1746) -> (match dtb__1746 with
  | { B_dData_dPair.f_Pair_first = dtb__1747; B_dData_dPair.f_Pair_second = dtb__1748 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1748) dtb__1747) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VCon (dtb__1749, dtb__1750) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1751) -> (match dtb__1751 with
  | { B_dData_dPair.f_Pair_first = dtb__1752; B_dData_dPair.f_Pair_second = dtb__1753 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1753) dtb__1752) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VApp (dtb__1754, dtb__1755) -> (let nd_uscrut12 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1756) -> (match dtb__1756 with
  | { B_dData_dPair.f_Pair_first = dtb__1757; B_dData_dPair.f_Pair_second = dtb__1758 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1758) dtb__1757) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__1759) -> (match dtb__1759 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1760, dtb__1761) -> (match dtb__1761 with
  | B_dData_dList.C_List_Nil -> (if (dtb__1760 = Base_dIntrinsics.v_natTypeName) then ((Base_dCommon.v_bind ((v_natLitResult (Frontend_dAst.v_nodeRefSpan dtb__1709)) dtb__1708)) (fun (t : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = t; B_dData_dPair.f_Pair_second = ec })))) else (if (dtb__1760 = Base_dIntrinsics.v_intTypeName) then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected) else (let nd_uscrut14 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1762) -> (match dtb__1762 with
  | { B_dData_dPair.f_Pair_first = dtb__1763; B_dData_dPair.f_Pair_second = dtb__1764 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1764) dtb__1763) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1765) -> (match dtb__1765 with
  | { B_dData_dPair.f_Pair_first = dtb__1766; B_dData_dPair.f_Pair_second = dtb__1767 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1767) dtb__1766) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1768) -> (match dtb__1768 with
  | { B_dData_dPair.f_Pair_first = dtb__1769; B_dData_dPair.f_Pair_second = dtb__1770 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1770) dtb__1769) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core_dTerm.C_Value_VLam (dtb__1771, dtb__1772, dtb__1773) -> (let nd_uscrut13 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1774) -> (match dtb__1774 with
  | { B_dData_dPair.f_Pair_first = dtb__1775; B_dData_dPair.f_Pair_second = dtb__1776 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1776) dtb__1775) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VPi (dtb__1777, dtb__1778, dtb__1779, dtb__1780, dtb__1781) -> (let nd_uscrut15 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1782) -> (match dtb__1782 with
  | { B_dData_dPair.f_Pair_first = dtb__1783; B_dData_dPair.f_Pair_second = dtb__1784 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1784) dtb__1783) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VType (dtb__1785) -> (let nd_uscrut11 = ((((((((v_literalClassLower globals) ctx) ec) Base_dIntrinsics.v_fromIntTypeName) Base_dIntrinsics.v_fromIntMethodName) expr) expected) (Frontend_dAst.v_nodeRefSpan dtb__1709)) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1786) -> (match dtb__1786 with
  | { B_dData_dPair.f_Pair_first = dtb__1787; B_dData_dPair.f_Pair_second = dtb__1788 } -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__1788) dtb__1787) expected)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VMeta (dtb__1789, dtb__1790) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) expr) expected)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__1791, dtb__1792) -> (if (Frontend_dReserved.v_isHoleName dtb__1791) then (let pmeta = (((((Elab_dMetaSpans.v_newHoleMeta ctx) ec) (Frontend_dAst.v_nodeRefSpan dtb__1792)) expected) (Frontend_dReserved.v_holeNameOf dtb__1791)) in (match pmeta with
  | { B_dData_dPair.f_Pair_first = dtb__1793; B_dData_dPair.f_Pair_second = dtb__1794 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1793; B_dData_dPair.f_Pair_second = dtb__1794 }))
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = (Frontend_dReserved.v_classify dtb__1791) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1795) -> (match dtb__1795 with
  | Frontend_dReserved.C_Reserved_RsOverValue (dtb__1796, dtb__1797) -> ((Base_dCommon.v_bind (((((((v_resolveOverValueTarget globals) ctx) ec) dtb__1796) dtb__1797) expected) (Frontend_dAst.v_nodeRefSpan dtb__1792))) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1792))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1792))))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__1798, dtb__1799) -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1792)) (B_dData_dMaybe.C_Maybe_Just (expected))) dtb__1798) dtb__1799)) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1792))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1792))))
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1791, dtb__1792))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1792))
)
  | _ -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (dtb__1791, dtb__1792))) B_dData_dList.C_List_Nil) expected) (Frontend_dAst.v_nodeRefSpan dtb__1792))
)))
  | _ -> failwith "DT: impossible branch"
))))
# 2461 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((Elab_dTerm_dSupport.v_checkBindingSigs rec_u) binds)) (fun (_u : int) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (fuel - 1)) ec) binds)) (fun (binds2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx) ec) binds2) body) rec_u) expected) sp)))))))
# 2614 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind ((Elab_dTerm_dSupport.v_checkBindingSigs rec_u) binds)) (fun (_u : int) -> ((Base_dCommon.v_bind (((v_letBindsToPairs (fuel - 1)) ec) binds)) (fun (binds2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx) ec) binds2) body) rec_u) sp)))))))
# 2624 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetGoFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : bool) (mc7 : Core_dTerm.t_Value) (mc8 : Base_dSource.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1800, dtb__1801) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((((((v_checkLetOneFuel (mc0 - 1)) mc1) mc2) mc3) dtb__1800) dtb__1801) mc5) mc6) mc7) mc8))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else ((((((v_checkEFuel (mc0 - 1)) mc1) mc2) mc3) mc5) mc7))
  | _ -> failwith "DT: impossible branch"
))
# 2633 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLetOneFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (bnd : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (B_dData_dPair.v_firstOf bnd) with
  | Frontend_dAst.C_Pat_PVar (dtb__1802, dtb__1803) -> (let value = (B_dData_dPair.v_secondOf bnd) in ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut14 = pv in (match nd_uscrut14 with
  | { B_dData_dPair.f_Pair_first = dtb__1804; B_dData_dPair.f_Pair_second = dtb__1805 } -> (match dtb__1805 with
  | { B_dData_dPair.f_Pair_first = dtb__1806; B_dData_dPair.f_Pair_second = dtb__1807 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1806) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1802) dtb__1806) ctx) in ((Base_dCommon.v_bind (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx2) dtb__1807) rest) body) rec_u) expected) sp)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pb with
  | { B_dData_dPair.f_Pair_first = dtb__1808; B_dData_dPair.f_Pair_second = dtb__1809 } -> (let bodyTerm2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1809) ctx) rig) dtb__1806) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1808) else dtb__1808) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (dtb__1802, rig, B_dData_dMaybe.C_Maybe_Nothing, ((Base_dSource.v_spanAtName dtb__1802) (Frontend_dAst.v_nodeRefSpan dtb__1803)), bodyTerm2)), dtb__1804, Core_dTerm.C_Rig_Rig1)); B_dData_dPair.f_Pair_second = dtb__1809 })))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | Frontend_dAst.C_Pat_PWild (dtb__1810) -> (let value = (B_dData_dPair.v_secondOf bnd) in ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut13 = pv in (match nd_uscrut13 with
  | { B_dData_dPair.f_Pair_first = dtb__1811; B_dData_dPair.f_Pair_second = dtb__1812 } -> (match dtb__1812 with
  | { B_dData_dPair.f_Pair_first = dtb__1813; B_dData_dPair.f_Pair_second = dtb__1814 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1813) in ((Base_dCommon.v_bind (((((((((v_checkLetGoFuel (fuel - 1)) globals) ctx) dtb__1814) rest) body) rec_u) expected) sp)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pb with
  | { B_dData_dPair.f_Pair_first = dtb__1815; B_dData_dPair.f_Pair_second = dtb__1816 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam ("_", rig, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.v_nodeRefSpan dtb__1810), (((Core_dTerm.v_shift 0) 1) dtb__1815))), dtb__1811, Core_dTerm.C_Rig_Rig1)); B_dData_dPair.f_Pair_second = dtb__1816 }))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | Frontend_dAst.C_Pat_PAs (dtb__1817, dtb__1818, dtb__1819) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dPair.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dPair.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dPair.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dPair.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PCon (dtb__1820, dtb__1821, dtb__1822) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dPair.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dPair.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dPair.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dPair.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PInt (dtb__1823, dtb__1824) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dPair.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dPair.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dPair.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dPair.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PStr (dtb__1825, dtb__1826) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dPair.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dPair.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dPair.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dPair.v_firstOf bnd)))))) expected)
  | Frontend_dAst.C_Pat_PRecord (dtb__1827, dtb__1828, dtb__1829) -> ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase ((B_dData_dPair.v_secondOf bnd), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (B_dData_dPair.v_firstOf bnd); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings rest), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dPair.v_firstOf bnd))) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan (B_dData_dPair.v_firstOf bnd)))))) expected)
  | _ -> failwith "DT: impossible branch"
)))
# 2685 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetGoFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (binds : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut8 = binds in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1830, dtb__1831) -> (match dtb__1830 with
  | { B_dData_dPair.f_Pair_first = dtb__1832; B_dData_dPair.f_Pair_second = dtb__1833 } -> (match dtb__1832 with
  | Frontend_dAst.C_Pat_PVar (dtb__1834, dtb__1835) -> (((((((((((v_inferLetBoundFuel (fuel - 1)) globals) ctx) ec) dtb__1834) dtb__1833) dtb__1831) body) rec_u) ((Base_dSource.v_spanAtName dtb__1834) (Frontend_dAst.v_nodeRefSpan dtb__1835))) sp)
  | Frontend_dAst.C_Pat_PWild (dtb__1836) -> ((((((((((v_inferLetIgnoredFuel (fuel - 1)) globals) ctx) ec) dtb__1833) dtb__1831) body) rec_u) (Frontend_dAst.v_nodeRefSpan dtb__1836)) sp)
  | Frontend_dAst.C_Pat_PAs (dtb__1837, dtb__1838, dtb__1839) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1833, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1832; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1831), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1832)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1832)))))
  | Frontend_dAst.C_Pat_PCon (dtb__1840, dtb__1841, dtb__1842) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1833, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1832; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1831), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1832)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1832)))))
  | Frontend_dAst.C_Pat_PInt (dtb__1843, dtb__1844) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1833, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1832; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1831), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1832)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1832)))))
  | Frontend_dAst.C_Pat_PStr (dtb__1845, dtb__1846) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1833, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1832; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1831), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1832)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1832)))))
  | Frontend_dAst.C_Pat_PRecord (dtb__1847, dtb__1848, dtb__1849) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_ECase (dtb__1833, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__1832; Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_ELet ((v_pairsToBindings dtb__1831), body, rec_u, (Frontend_dAst.v_detachedNodeRef sp))); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1832)) }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__1832)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) body)
  | _ -> failwith "DT: impossible branch"
))))
# 2703 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetBoundFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (value : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (binderSp : Base_dSource.t_Span) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut12 = pv in (match nd_uscrut12 with
  | { B_dData_dPair.f_Pair_first = dtb__1850; B_dData_dPair.f_Pair_second = dtb__1851 } -> (match dtb__1851 with
  | { B_dData_dPair.f_Pair_first = dtb__1852; B_dData_dPair.f_Pair_second = dtb__1853 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1852) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue name) dtb__1852) ctx) in ((Base_dCommon.v_bind ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx2) dtb__1853) rest) body) rec_u) sp)) (fun (pb : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut24 = pb in (match nd_uscrut24 with
  | { B_dData_dPair.f_Pair_first = dtb__1854; B_dData_dPair.f_Pair_second = dtb__1855 } -> (match dtb__1855 with
  | { B_dData_dPair.f_Pair_first = dtb__1856; B_dData_dPair.f_Pair_second = dtb__1857 } -> (let bodyTerm2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1857) ctx) rig) dtb__1852) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1854) else dtb__1854) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam (name, rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, bodyTerm2)), dtb__1850, Core_dTerm.C_Rig_Rig1)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1856; B_dData_dPair.f_Pair_second = dtb__1857 } })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 2725 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferLetIgnoredFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (value : Frontend_dAst.t_Expr) (rest : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (rec_u : bool) (binderSp : Base_dSource.t_Span) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) value)) (fun (pv : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut11 = pv in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__1858; B_dData_dPair.f_Pair_second = dtb__1859 } -> (match dtb__1859 with
  | { B_dData_dPair.f_Pair_first = dtb__1860; B_dData_dPair.f_Pair_second = dtb__1861 } -> (let rig = ((Elab_dMeta.v_rigOfLinearValue ec) dtb__1860) in ((Base_dCommon.v_bind ((((((((v_inferLetGoFuel (fuel - 1)) globals) ctx) dtb__1861) rest) body) rec_u) sp)) (fun (pb : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut22 = pb in (match nd_uscrut22 with
  | { B_dData_dPair.f_Pair_first = dtb__1862; B_dData_dPair.f_Pair_second = dtb__1863 } -> (match dtb__1863 with
  | { B_dData_dPair.f_Pair_first = dtb__1864; B_dData_dPair.f_Pair_second = dtb__1865 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TLam ("_", rig, B_dData_dMaybe.C_Maybe_Nothing, binderSp, (((Core_dTerm.v_shift 0) 1) dtb__1862))), dtb__1858, Core_dTerm.C_Rig_Rig1)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1864; B_dData_dPair.f_Pair_second = dtb__1865 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 2831 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferEFuelHint = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (v_handleOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1866) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_performOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1867) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_appAtOperand expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1868) -> ((Base_dCommon.v_bind (v_appAtCallExpr expr)) (fun (callExpr : Frontend_dAst.t_Expr) -> (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) callExpr)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match expr with
  | Frontend_dAst.C_Expr_EApp (dtb__1869, dtb__1870, dtb__1871) -> ((((((((v_inferAppFuel (fuel - 1)) globals) ctx) ec) dtb__1869) dtb__1870) (Frontend_dAst.v_nodeRefSpan dtb__1871)) (B_dData_dMaybe.C_Maybe_Just (expected)))
  | _ -> (((((v_inferEFuel fuel) globals) ctx) ec) expr)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 3117 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkByInferFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = ((((((v_inferEFuelHint (fuel - 1)) globals) ctx) ec) expr) expected) in (match nd_uscrut6 with
  | Base_dDiag.C_Check_OkC (dtb__1872) -> (match dtb__1872 with
  | { B_dData_dPair.f_Pair_first = dtb__1873; B_dData_dPair.f_Pair_second = dtb__1874 } -> (match dtb__1874 with
  | { B_dData_dPair.f_Pair_first = dtb__1875; B_dData_dPair.f_Pair_second = dtb__1876 } -> (match ((((v_coerceTerm dtb__1876) expected) dtb__1875) dtb__1873) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1877) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1877; B_dData_dPair.f_Pair_second = ((Elab_dDict.v_resolveDictGoals globals) dtb__1876) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__1876) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__1875) with
  | Base_dDiag.C_Check_ErrC (dtb__1878) -> (match ((((((v_tryEffLift ctx) globals) dtb__1876) expected) dtb__1875) dtb__1873) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1879) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__1879); B_dData_dPair.f_Pair_second = ((Elab_dDict.v_resolveDictGoals globals) (B_dData_dPair.v_secondOf dtb__1879)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_unhandledEffectLabel dtb__1876) expected) dtb__1875) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1880) -> ((Base_dDiag.v_onErrDiag (fun (d : Base_dDiag.t_Diagnostic) -> ((Elab_dTerm_dSupport.v_withEffectLabels dtb__1880) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldEffect (("actual: " ^ (Core_dEval.v_showValue dtb__1875))))) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldEffect (("expected: " ^ (Core_dEval.v_showValue expected))))) d))))) (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dDiagnostics_dTc.C_TcErr_UnhandledEffects ((v_joinEffectLabels dtb__1880)))) (v_joinEffectLabels dtb__1880)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_exprSpan expr)) dtb__1878)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb__1881) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1873; B_dData_dPair.f_Pair_second = ((Elab_dDict.v_resolveDictGoals globals) dtb__1881) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__1882) -> (Base_dDiag.C_Check_ErrC (dtb__1882))
  | _ -> failwith "DT: impossible branch"
))))
# 3138 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkLamFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Elab_dTypes.t_Ec) (mc4 : (string, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Expr) (mc6 : Core_dTerm.t_Value) (mc7 : Base_dSource.t_Span) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1883, dtb__1884) -> (match dtb__1883 with
  | { B_dData_dPair.f_Pair_first = dtb__1885; B_dData_dPair.f_Pair_second = dtb__1886 } -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "inference") else (let forced = ((Elab_dTypes.v_forceVal mc3) mc6) in (let nd_uscrut16 = forced in (match nd_uscrut16 with
  | Core_dTerm.C_Value_VFloat (dtb__1887) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VIf (dtb__1888, dtb__1889, dtb__1890) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VBool (dtb__1891) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VStr (dtb__1892) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VNat (dtb__1893) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VInt (dtb__1894) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VProj (dtb__1895, dtb__1896, dtb__1897, dtb__1898, dtb__1899) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VCase (dtb__1900, dtb__1901) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VCon (dtb__1902, dtb__1903) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VApp (dtb__1904, dtb__1905) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VMeta (dtb__1906, dtb__1907) -> (match dtb__1907 with
  | B_dData_dList.C_List_Nil -> (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (match (((Elab_dMetaSpans.v_newMetaAt mc7) mc2) mc3) with
  | { B_dData_dPair.f_Pair_first = dtb__1908; B_dData_dPair.f_Pair_second = dtb__1909 } -> (let domVal = ((Elab_dTypes.v_evalCtx mc2) dtb__1908) in (match (((Elab_dMetaSpans.v_newMetaAt mc7) mc2) dtb__1909) with
  | { B_dData_dPair.f_Pair_first = dtb__1910; B_dData_dPair.f_Pair_second = dtb__1911 } -> (let piVal = (Core_dTerm.C_Value_VPi ("_", false, Core_dTerm.C_Rig_RigOmega, domVal, { Core_dTerm.f_Closure_closureEnv = B_dData_dList.C_List_Nil; Core_dTerm.f_Closure_closureBody = dtb__1910 })) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl dtb__1911)) (Elab_dTypes.v_ecSolsP dtb__1911)) lvl) dtb__1906) B_dData_dList.C_List_Nil) piVal) with
  | Base_dDiag.C_Check_OkC (dtb__1912) -> ((((((((v_checkLamFuel (mc0 - 1)) mc1) mc2) ((Elab_dTypes.v_ecPutSols dtb__1911) (Core_dTerm.v_solsList dtb__1912))) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__1885; B_dData_dPair.f_Pair_second = dtb__1886 }, dtb__1884))) mc5) piVal) mc7)
  | Base_dDiag.C_Check_ErrC (dtb__1913) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
)
  | Core_dTerm.C_Value_VNeutral (dtb__1914) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VLam (dtb__1915, dtb__1916, dtb__1917) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VType (dtb__1918) -> ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_LambdaTooManyParams)
  | Core_dTerm.C_Value_VPi (dtb__1919, dtb__1920, dtb__1921, dtb__1922, dtb__1923) -> (if dtb__1920 then (if (if ((Elab_dDict.v_isDictDomain mc3) dtb__1922) then true else (((Elab_dMeta.v_isImplicitDomain mc2) mc3) dtb__1922)) then (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let v = ((Elab_dMeta.v_freshVarValue dtb__1919) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1919) dtb__1922) mc2) in (let expected2 = ((Core_dEval.v_applyClosure dtb__1923) v) in ((Base_dCommon.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) mc3) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__1885; B_dData_dPair.f_Pair_second = dtb__1886 }, dtb__1884))) mc5) expected2) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1924; B_dData_dPair.f_Pair_second = dtb__1925 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TLam (dtb__1919, dtb__1921, ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__1922)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) expected2)))), Base_dSource.v_spanEmpty, dtb__1924)); B_dData_dPair.f_Pair_second = dtb__1925 }))
  | _ -> failwith "DT: impossible branch"
))))))) else ((Base_dDiagnostics_dTc.v_tcErr0 mc7) Base_dDiagnostics_dTc.C_TcErr_ImplicitParamKind)) else (let lvl = (Elab_dTypes.v_ctxDepth mc2) in (let v = ((Elab_dMeta.v_freshVarValue dtb__1919) lvl) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__1885) dtb__1922) mc2) in (let expected2 = ((Core_dEval.v_applyClosure dtb__1923) v) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain mc3) mc7) dtb__1885) dtb__1921) dtb__1922)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind ((((((((v_checkLamFuel (mc0 - 1)) mc1) ctx2) mc3) dtb__1884) mc5) expected2) mc7)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__1926; B_dData_dPair.f_Pair_second = dtb__1927 } -> (let inner2 = (if ((((Elab_dMeta.v_opaqueRuntimeBinder dtb__1927) mc2) lamRig) dtb__1922) then ((Elab_dMeta.v_wrapOpaqueUses (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) dtb__1926) else dtb__1926) in (let slot0 = ((Core_dTerm.v_lamTyOf (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote lvl) dtb__1922)))) (B_dData_dMaybe.C_Maybe_Just (((Core_dEval.v_quote (lvl + 1)) expected2)))) in (let slot = (if ((Elab_dMeta.v_ctxHasLinear mc3) mc2) then (if (((Elab_dMeta.v_termHasOuterLinear mc3) ctx2) dtb__1926) then (Core_dTerm.v_markLamLinear slot0) else slot0) else slot0) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TLam (dtb__1885, lamRig, slot, dtb__1886, inner2)); B_dData_dPair.f_Pair_second = dtb__1927 })))))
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
and v_checkTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut5 = expr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EFloat (dtb__1928, dtb__1929) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EInterp (dtb__1930, dtb__1931) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EDo (dtb__1932, dtb__1933) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__1934, dtb__1935, dtb__1936) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ERecord (dtb__1937, dtb__1938, dtb__1939) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EField (dtb__1940, dtb__1941, dtb__1942) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EIf (dtb__1943, dtb__1944, dtb__1945, dtb__1946) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ECase (dtb__1947, dtb__1948, dtb__1949) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_ELet (dtb__1950, dtb__1951, dtb__1952, dtb__1953) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EPi (dtb__1954, dtb__1955, dtb__1956, dtb__1957, dtb__1958, dtb__1959) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EApp (dtb__1960, dtb__1961, dtb__1962) -> (match dtb__1960 with
  | Frontend_dAst.C_Expr_EVar (dtb__1963, dtb__1964) -> (if (if (dtb__1963 = "->") then true else (dtb__1963 = "Type")) then (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr) else (match ((Elab_dTypes.v_ctxLookup dtb__1963) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1965) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__1963) then (match (((((((v_inferAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1963) dtb__1961) (Frontend_dAst.v_nodeRefSpan dtb__1964)) with
  | Base_dDiag.C_Check_ErrC (dtb__1966) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Base_dDiag.C_Check_OkC (dtb__1967) -> (Base_dDiag.C_Check_OkC (dtb__1967))
  | _ -> failwith "DT: impossible branch"
) else (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
)
  | Frontend_dAst.C_Expr_ELam (dtb__1968, dtb__1969, dtb__1970) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EStr (dtb__1971, dtb__1972) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EInt (dtb__1973, dtb__1974) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | Frontend_dAst.C_Expr_EVar (dtb__1975, dtb__1976) -> (match ((Elab_dTypes.v_ctxLookup dtb__1975) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1977) -> (((((v_checkTypeInferFuel (fuel - 1)) globals) ctx) ec) expr)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_typeLookup globals) ec) dtb__1975) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1978) -> (match (Core_dTerm.v_typeLevelOf ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1978))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1979) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_typeHeadTerm ec) dtb__1975); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1979; B_dData_dPair.f_Pair_second = ec } }))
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
and v_checkTypeInferFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) expr)) (fun (p : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut6 = p in (match nd_uscrut6 with
  | { B_dData_dPair.f_Pair_first = dtb__1980; B_dData_dPair.f_Pair_second = dtb__1981 } -> (match dtb__1981 with
  | { B_dData_dPair.f_Pair_first = dtb__1982; B_dData_dPair.f_Pair_second = dtb__1983 } -> (let forced = ((Elab_dTypes.v_forceVal dtb__1983) dtb__1982) in (match (Core_dTerm.v_typeLevelOf forced) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1984) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1980; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__1984; B_dData_dPair.f_Pair_second = dtb__1983 } }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dDiagnostics_dTc.C_TcErr_ExpectedType (((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__1982)))) ((Core_dEval.v_showValueAt (Elab_dTypes.v_ctxDepth ctx)) dtb__1982))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 3304 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__1985, dtb__1986) -> (if (Frontend_dReserved.v_isOverCtorName dtb__1985) then ((Base_dCommon.v_bind (((((Elab_dMeta.v_resolveOverCtor ec) (Frontend_dAst.v_nodeRefSpan dtb__1986)) (B_dData_dMaybe.C_Maybe_Just (expected))) (Frontend_dReserved.v_overCtorShort dtb__1985)) (Frontend_dReserved.v_overCtorTargets dtb__1985))) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1986))) args) expected) sp))) else (if (Frontend_dReserved.v_isOverValueName dtb__1985) then ((Base_dCommon.v_bind (((((((v_resolveOverValueAppTarget globals) ctx) ec) (Frontend_dReserved.v_overValueShort dtb__1985)) (Frontend_dReserved.v_overValueTargets dtb__1985)) expected) sp)) (fun (t : string) -> ((((((((v_checkAppFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EVar (t, dtb__1986))) args) expected) sp))) else (match ((Elab_dTypes.v_ctxLookup dtb__1985) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1987) -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((Elab_dMeta.v_isSortVal ec) expected) then (match ((Elab_dMeta.v_typeNameOfDualCtor ec) dtb__1985) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1988) -> ((((((((v_checkAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1988) args) expected) (Frontend_dAst.v_nodeRefSpan dtb__1986))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__1985) then ((((((((v_checkAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) dtb__1985) args) expected) (Frontend_dAst.v_nodeRefSpan dtb__1986)) else ((((((((((v_checkAppByValueFuel fuel) globals) ctx) ec) fn) dtb__1985) args) expected) sp) (Frontend_dAst.v_nodeRefSpan dtb__1986)))
  | _ -> failwith "DT: impossible branch"
) else ((((((((((v_checkAppByValueFuel fuel) globals) ctx) ec) fn) dtb__1985) args) expected) sp) (Frontend_dAst.v_nodeRefSpan dtb__1986)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
)))
# 3337 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppByValueFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) (vsp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut10 = (((Elab_dMeta.v_valueLookup globals) ec) name) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1989) -> (match dtb__1989 with
  | Elab_dMeta.C_ValueEntry_VEDef (dtb__1990) -> ((((((((v_checkAppGeneralFuel (fuel - 1)) globals) ctx) ec) fn) args) expected) sp)
  | Elab_dMeta.C_ValueEntry_VECtor (dtb__1991) -> ((((((((v_checkAppCtorFuel (fuel - 1)) globals) ctx) ec) name) args) expected) vsp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 3350 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppUnderTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else ((Base_dCommon.v_bind (((((((v_inferAppUnderTypeFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (p : (Core_dTerm.t_Term, (Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut9 = p in (match nd_uscrut9 with
  | { B_dData_dPair.f_Pair_first = dtb__1992; B_dData_dPair.f_Pair_second = dtb__1993 } -> (match dtb__1993 with
  | { B_dData_dPair.f_Pair_first = dtb__1994; B_dData_dPair.f_Pair_second = dtb__1995 } -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__1995) (Elab_dTypes.v_ctxDepth ctx)) expected) (Core_dTerm.C_Value_VType (dtb__1994)))) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__1992; B_dData_dPair.f_Pair_second = ec2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 3361 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferAppUnderTypeFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match (((Elab_dMeta.v_typeHeadLookup globals) ec) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1996) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__1996)) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut10 = pa in (match nd_uscrut10 with
  | { B_dData_dPair.f_Pair_first = dtb__1997; B_dData_dPair.f_Pair_second = dtb__1998 } -> (match dtb__1998 with
  | { B_dData_dPair.f_Pair_first = dtb__1999; B_dData_dPair.f_Pair_second = dtb__2000 } -> (match (Core_dTerm.v_typeLevelOf ((Elab_dTypes.v_forceVal dtb__2000) dtb__1999)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2001) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (((v_typeAppTerm dtb__2000) name) dtb__1997); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__2001; B_dData_dPair.f_Pair_second = dtb__2000 } }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_AppliedNotType (name))) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))
# 3448 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeEqAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if ((Elab_dDict.v_isEqMethod ec) name) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2002, dtb__2003) -> (match dtb__2003 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2004, dtb__2005) -> (match dtb__2005 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2002)) (fun (pa : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut16 = pa in (match nd_uscrut16 with
  | { B_dData_dPair.f_Pair_first = dtb__2006; B_dData_dPair.f_Pair_second = dtb__2007 } -> (match dtb__2007 with
  | { B_dData_dPair.f_Pair_first = dtb__2008; B_dData_dPair.f_Pair_second = dtb__2009 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__2009) dtb__2004)) (fun (pb : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut26 = pb in (match nd_uscrut26 with
  | { B_dData_dPair.f_Pair_first = dtb__2010; B_dData_dPair.f_Pair_second = dtb__2011 } -> (match dtb__2011 with
  | { B_dData_dPair.f_Pair_first = dtb__2012; B_dData_dPair.f_Pair_second = dtb__2013 } -> (match (((((v_coerceNatOperands dtb__2013) dtb__2008) dtb__2012) dtb__2006) dtb__2010) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2014) -> ((((((((Elab_dDict.v_specializeEqTy globals) ctx) name) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__2014))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__2014))) sp) (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb__2014))) dtb__2013)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2013) (Elab_dTypes.v_ctxDepth ctx)) dtb__2008) dtb__2012)) (fun (ec3 : Elab_dTypes.t_Ec) -> ((((((((Elab_dDict.v_specializeEqTy globals) ctx) name) dtb__2006) dtb__2010) sp) dtb__2008) ec3)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))
# 3472 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeCmpAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if ((Elab_dDict.v_isCmpMethod ec) name) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2015, dtb__2016) -> (match dtb__2016 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2017, dtb__2018) -> (match dtb__2018 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2015)) (fun (pa : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut16 = pa in (match nd_uscrut16 with
  | { B_dData_dPair.f_Pair_first = dtb__2019; B_dData_dPair.f_Pair_second = dtb__2020 } -> (match dtb__2020 with
  | { B_dData_dPair.f_Pair_first = dtb__2021; B_dData_dPair.f_Pair_second = dtb__2022 } -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) dtb__2022) dtb__2017)) (fun (pb : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut26 = pb in (match nd_uscrut26 with
  | { B_dData_dPair.f_Pair_first = dtb__2023; B_dData_dPair.f_Pair_second = dtb__2024 } -> (match dtb__2024 with
  | { B_dData_dPair.f_Pair_first = dtb__2025; B_dData_dPair.f_Pair_second = dtb__2026 } -> (match (((((v_coerceNatOperands dtb__2026) dtb__2021) dtb__2025) dtb__2019) dtb__2023) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2027) -> ((((((((Elab_dDict.v_specializeCmpTy globals) ctx) name) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__2027))) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__2027))) sp) (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb__2027))) dtb__2026)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2026) (Elab_dTypes.v_ctxDepth ctx)) dtb__2021) dtb__2025)) (fun (ec3 : Elab_dTypes.t_Ec) -> ((((((((Elab_dDict.v_specializeCmpTy globals) ctx) name) dtb__2019) dtb__2023) sp) dtb__2021) ec3)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))
# 3498 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeOpAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (name = Base_dIntrinsics.v_interpMethodName) then (((((((v_specializeInterpPrimApp (fuel - 1)) globals) ctx) ec) name) args) sp) else ((Base_dCommon.v_bind (((((((v_specializeEqAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match r with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2028) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2028))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeCmpAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r2 : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match r2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2029) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2029))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_specializeBoolAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)) (fun (r3 : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match r3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2030) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__2030))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_specializeArithAppFuel (fuel - 1)) globals) ctx) ec) name) args) sp)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))
# 3531 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeInterpPrimApp = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (_uname : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (_usp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2031, dtb__2032) -> (match dtb__2032 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_inferEFuel (fuel - 1)) globals) ctx) ec) dtb__2031)) (fun (pa : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut13 = pa in (match nd_uscrut13 with
  | { B_dData_dPair.f_Pair_first = dtb__2033; B_dData_dPair.f_Pair_second = dtb__2034 } -> (match dtb__2034 with
  | { B_dData_dPair.f_Pair_first = dtb__2035; B_dData_dPair.f_Pair_second = dtb__2036 } -> (let tyv = ((Elab_dTypes.v_forceVal dtb__2036) dtb__2035) in (if (v_isStringTyValue tyv) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__2033; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = tyv; B_dData_dPair.f_Pair_second = dtb__2036 } })))) else (if (if ((v_isIntTy dtb__2036) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2036) Base_dIntrinsics.v_intTypeName)) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (v_strFromIntTerm dtb__2033); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = v_strTyValue; B_dData_dPair.f_Pair_second = dtb__2036 } })))) else (if (if ((v_isNatTy dtb__2036) tyv) then (B_dData_dBool.v_not ((Elab_dDict.v_hasSpecificInterpInstance dtb__2036) Base_dIntrinsics.v_natTypeName)) else false) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (v_strFromIntTerm (v_natToIntTerm dtb__2033)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = v_strTyValue; B_dData_dPair.f_Pair_second = dtb__2036 } })))) else (if ((v_isFloatTy dtb__2036) tyv) then (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (v_strFromFloatTerm dtb__2033); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = v_strTyValue; B_dData_dPair.f_Pair_second = dtb__2036 } })))) else (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))))
# 3571 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_specializeBoolAppFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (if (if (name = "&&") then true else (name = "||")) then (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2037, dtb__2038) -> (match dtb__2038 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2039, dtb__2040) -> (match dtb__2040 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) ec) dtb__2037) Elab_dPrelude.v_boolTyValue)) (fun (pa : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pa with
  | { B_dData_dPair.f_Pair_first = dtb__2041; B_dData_dPair.f_Pair_second = dtb__2042 } -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__2042) dtb__2039) Elab_dPrelude.v_boolTyValue)) (fun (pb : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pb with
  | { B_dData_dPair.f_Pair_first = dtb__2043; B_dData_dPair.f_Pair_second = dtb__2044 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (((Elab_dDict.v_boolShortCircuit name) dtb__2041) dtb__2043); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = Elab_dPrelude.v_boolTyValue; B_dData_dPair.f_Pair_second = dtb__2044 } }))))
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
# 3592 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppGeneralFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__2045, dtb__2046) -> ((Base_dCommon.v_bind ((((((((v_specializeArithCheckFuel (fuel - 1)) globals) ctx) ec) dtb__2045) args) expected) sp)) (fun (arith : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (let nd_uscrut11 = arith in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_skipArithSpecForExpected ec) dtb__2045) expected) then ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected) else ((Base_dCommon.v_bind (((((((v_specializeOpAppFuel (fuel - 1)) globals) ctx) ec) dtb__2045) args) sp)) (fun (mspec : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (let nd_uscrut14 = mspec in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2047) -> (match dtb__2047 with
  | { B_dData_dPair.f_Pair_first = dtb__2048; B_dData_dPair.f_Pair_second = dtb__2049 } -> (match dtb__2049 with
  | { B_dData_dPair.f_Pair_first = dtb__2050; B_dData_dPair.f_Pair_second = dtb__2051 } -> (match ((((v_coerceTerm dtb__2051) expected) dtb__2050) dtb__2048) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2052) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__2052; B_dData_dPair.f_Pair_second = dtb__2051 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2051) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2050)) (fun (ec2 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__2048; B_dData_dPair.f_Pair_second = ec2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2053) -> (match dtb__2053 with
  | { B_dData_dPair.f_Pair_first = dtb__2054; B_dData_dPair.f_Pair_second = dtb__2055 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__2054; B_dData_dPair.f_Pair_second = dtb__2055 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> ((((((v_checkByInferFuel (fuel - 1)) globals) ctx) ec) (Frontend_dAst.C_Expr_EApp (fn, args, (Frontend_dAst.v_detachedNodeRef sp)))) expected)
)))
# 3859 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkAppCtorFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (match ((Elab_dMeta.v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2056) -> (let nd_uscrut10 = ((((v_ctorFamilyArgs ec) ctx) dtb__2056) expected) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__2056))) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut13 = pa in (match nd_uscrut13 with
  | { B_dData_dPair.f_Pair_first = dtb__2057; B_dData_dPair.f_Pair_second = dtb__2058 } -> (match dtb__2058 with
  | { B_dData_dPair.f_Pair_first = dtb__2059; B_dData_dPair.f_Pair_second = dtb__2060 } -> (let ctorTerm = (((Elab_dMeta.v_ctorAppTerm (Elab_dTypes.v_ecDatas dtb__2060)) (Core_dTerm.C_Term_TGlobal (name))) dtb__2057) in (match ((((v_coerceTerm dtb__2060) expected) dtb__2059) ctorTerm) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2061) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__2061; B_dData_dPair.f_Pair_second = dtb__2060 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__2060) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2059) with
  | Base_dDiag.C_Check_OkC (dtb__2062) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (((Elab_dMeta.v_ctorAppTerm (Elab_dTypes.v_ecDatas dtb__2062)) (Core_dTerm.C_Term_TGlobal (name))) dtb__2057); B_dData_dPair.f_Pair_second = dtb__2062 }))
  | Base_dDiag.C_Check_ErrC (dtb__2063) -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_CtorError ((Frontend_dAst.v_ctorDisplayName name), (Base_dDiag.v_diagText dtb__2063)))) (Frontend_dAst.v_ctorDisplayName name)) (Base_dDiag.v_diagText dtb__2063))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2064) -> (match dtb__2064 with
  | { B_dData_dPair.f_Pair_first = dtb__2065; B_dData_dPair.f_Pair_second = dtb__2066 } -> (match dtb__2066 with
  | { B_dData_dPair.f_Pair_first = dtb__2067; B_dData_dPair.f_Pair_second = dtb__2068 } -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel (fuel - 1)) globals) ctx) dtb__2068) dtb__2067) args) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut22 = pa in (match nd_uscrut22 with
  | { B_dData_dPair.f_Pair_first = dtb__2069; B_dData_dPair.f_Pair_second = dtb__2070 } -> (match dtb__2070 with
  | { B_dData_dPair.f_Pair_first = dtb__2071; B_dData_dPair.f_Pair_second = dtb__2072 } -> (let allArgs = ((B_dData_dList.v_append dtb__2065) dtb__2069) in (match ((((v_coerceTerm dtb__2072) expected) dtb__2071) (((Elab_dMeta.v_ctorAppTerm (Elab_dTypes.v_ecDatas dtb__2072)) (Core_dTerm.C_Term_TGlobal (name))) allArgs)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2073) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__2073; B_dData_dPair.f_Pair_second = dtb__2072 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Elab_dMeta.v_convEc dtb__2072) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2071) with
  | Base_dDiag.C_Check_OkC (dtb__2074) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (((Elab_dMeta.v_ctorAppTerm (Elab_dTypes.v_ecDatas dtb__2074)) (Core_dTerm.C_Term_TGlobal (name))) allArgs); B_dData_dPair.f_Pair_second = dtb__2074 }))
  | Base_dDiag.C_Check_ErrC (dtb__2075) -> ((((Base_dDiagnostics_dTc.v_tcErr2 sp) (Base_dDiagnostics_dTc.C_TcErr_CtorError ((Frontend_dAst.v_ctorDisplayName name), (Base_dDiag.v_diagText dtb__2075)))) (Frontend_dAst.v_ctorDisplayName name)) (Base_dDiag.v_diagText dtb__2075))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 4138 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_elabDoChain = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (plan : t_DoPlan) (steps : t_DoChainStep B_dData_dList.t_List) (last : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut7 = steps in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2076, dtb__2077) -> (match dtb__2076 with
  | C_DoChainStep_DoChainStep (dtb__2078, dtb__2079, dtb__2080, dtb__2081) -> (match (((Elab_dMetaSpans.v_newMetaAt dtb__2080) ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__2082; B_dData_dPair.f_Pair_second = dtb__2083 } -> (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2082) in (let mArgTy = ((Core_dEval.v_applyValue (plan).f_DoPlan_planMVal) aVal) in (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__2078) aVal) ctx) in ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain dtb__2083) dtb__2080) "_") (plan).f_DoPlan_planRigE) mArgTy)) (fun (argRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind ((((((v_checkEFuel (fuel - 1)) globals) ctx) dtb__2083) dtb__2079) mArgTy)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__2084; B_dData_dPair.f_Pair_second = dtb__2085 } -> ((Base_dCommon.v_bind (((((Elab_dMeta.v_rigForLinearDomain dtb__2085) dtb__2080) dtb__2078) (plan).f_DoPlan_planInnerRig) aVal)) (fun (lamRig : Core_dTerm.t_Rig) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx2) dtb__2085) plan) dtb__2077) last)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__2086; B_dData_dPair.f_Pair_second = dtb__2087 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((((((((((((v_doBindAppTerm dtb__2085) dtb__2087) ctx) dtb__2080) dtb__2081) plan) dtb__2078) aVal) dtb__2084) argRig) lamRig) dtb__2086); B_dData_dPair.f_Pair_second = dtb__2087 }))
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
# 4172 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_checkDoBlockFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (chain : t_DoChain) (expected : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut6 = ((((v_doBlockShapeOf globals) ctx) ec) (chain).f_DoChain_doChainCanonical) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2088) -> (match dtb__2088 with
  | { B_dData_dPair.f_Pair_first = dtb__2089; B_dData_dPair.f_Pair_second = dtb__2090 } -> (match dtb__2090 with
  | { B_dData_dPair.f_Pair_first = dtb__2091; B_dData_dPair.f_Pair_second = dtb__2092 } -> (let nd_uscrut17 = ((v_splitDoExpected ec) expected) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__2093; B_dData_dPair.f_Pair_second = dtb__2094 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) dtb__2094) with
  | { B_dData_dPair.f_Pair_first = dtb__2095; B_dData_dPair.f_Pair_second = dtb__2096 } -> (let mVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2093) in (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2095) in ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) dtb__2096) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2089) dtb__2091) dtb__2092) mVal) aVal)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2097) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2097).f_DoPlan_planEc) dtb__2097) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__2098; B_dData_dPair.f_Pair_second = dtb__2099 } -> ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc dtb__2099) (Elab_dTypes.v_ctxDepth ctx)) expected) ((Core_dEval.v_applyValue (dtb__2097).f_DoPlan_planMVal) (dtb__2097).f_DoPlan_planAVal))) (fun (ec4 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__2098; B_dData_dPair.f_Pair_second = ((Elab_dDict.v_resolveDictGoals globals) ec4) }))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2100) -> (match dtb__2100 with
  | { B_dData_dPair.f_Pair_first = dtb__2101; B_dData_dPair.f_Pair_second = dtb__2102 } -> ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) ec) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2089) dtb__2091) dtb__2092) dtb__2101) dtb__2102)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2103) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2103).f_DoPlan_planEc) dtb__2103) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__2104; B_dData_dPair.f_Pair_second = dtb__2105 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__2104; B_dData_dPair.f_Pair_second = ((Elab_dDict.v_resolveDictGoals globals) dtb__2105) }))))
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
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))))
# 4215 "Vuna/Compiler/Elab/Term/Impl.vuna"
and v_inferDoBlockFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (chain : t_DoChain) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "inference") else (let nd_uscrut5 = ((((v_doBlockShapeOf globals) ctx) ec) (chain).f_DoChain_doChainCanonical) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2106) -> (match dtb__2106 with
  | { B_dData_dPair.f_Pair_first = dtb__2107; B_dData_dPair.f_Pair_second = dtb__2108 } -> (match dtb__2108 with
  | { B_dData_dPair.f_Pair_first = dtb__2109; B_dData_dPair.f_Pair_second = dtb__2110 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__2111; B_dData_dPair.f_Pair_second = dtb__2112 } -> (match (((Elab_dMetaSpans.v_newMetaAt (chain).f_DoChain_doChainSpan) ctx) dtb__2112) with
  | { B_dData_dPair.f_Pair_first = dtb__2113; B_dData_dPair.f_Pair_second = dtb__2114 } -> (let mVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2111) in (let aVal = ((Elab_dTypes.v_evalCtx ctx) dtb__2113) in (let resultTy = ((Core_dEval.v_applyValue mVal) aVal) in ((Base_dCommon.v_bind (((((((((((v_planDoBlock (fuel - 1)) globals) ctx) dtb__2114) (chain).f_DoChain_doChainSpan) (chain).f_DoChain_doChainCanonical) dtb__2107) dtb__2109) dtb__2110) mVal) aVal)) (fun (mp : t_DoPlan B_dData_dMaybe.t_Maybe) -> (match mp with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2115) -> ((Base_dCommon.v_bind (((((((v_elabDoChain (fuel - 1)) globals) ctx) (dtb__2115).f_DoPlan_planEc) dtb__2115) (chain).f_DoChain_doChainSteps) (chain).f_DoChain_doChainLast)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__2116; B_dData_dPair.f_Pair_second = dtb__2117 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__2116; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = resultTy; B_dData_dPair.f_Pair_second = dtb__2117 } }))))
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
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))))

# 3385 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_checkTypeAtKind = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (expr : Frontend_dAst.t_Expr) (expected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) -> (match ((Elab_dTypes.v_forceVal ec) expected) with
  | Core_dTerm.C_Value_VType (dtb__2118) -> ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) (((((v_checkTypeFuel 256) globals) ctx) ec) expr))) (fun (p : (Core_dTerm.t_Term, (Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf p); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf p)) }))))
  | _ -> (let nd_uscrut6 = expr in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EFloat (dtb__2119, dtb__2120) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EInterp (dtb__2121, dtb__2122) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EDo (dtb__2123, dtb__2124) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__2125, dtb__2126, dtb__2127) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ERecord (dtb__2128, dtb__2129, dtb__2130) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EField (dtb__2131, dtb__2132, dtb__2133) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EIf (dtb__2134, dtb__2135, dtb__2136, dtb__2137) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ECase (dtb__2138, dtb__2139, dtb__2140) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_ELet (dtb__2141, dtb__2142, dtb__2143, dtb__2144) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EPi (dtb__2145, dtb__2146, dtb__2147, dtb__2148, dtb__2149, dtb__2150) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EApp (dtb__2151, dtb__2152, dtb__2153) -> (match dtb__2151 with
  | Frontend_dAst.C_Expr_EVar (dtb__2154, dtb__2155) -> (match ((Elab_dTypes.v_ctxLookup dtb__2154) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2156) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2154) then (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__2154) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__2154))) dtb__2154)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2157) -> ((Base_dCommon.v_bind ((((((((v_inferArgsFuel 256) globals) ctx) ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2157)) dtb__2152) sp) B_dData_dMaybe.C_Maybe_Nothing)) (fun (pa : ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut16 = pa in (match nd_uscrut16 with
  | { B_dData_dPair.f_Pair_first = dtb__2158; B_dData_dPair.f_Pair_second = dtb__2159 } -> (match dtb__2159 with
  | { B_dData_dPair.f_Pair_first = dtb__2160; B_dData_dPair.f_Pair_second = dtb__2161 } -> (match ((((Elab_dMeta.v_convEc dtb__2161) (Elab_dTypes.v_ctxDepth ctx)) expected) dtb__2160) with
  | Base_dDiag.C_Check_OkC (dtb__2162) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (((v_typeAppTerm dtb__2162) dtb__2154) dtb__2158); B_dData_dPair.f_Pair_second = dtb__2162 }))
  | Base_dDiag.C_Check_ErrC (dtb__2163) -> (((Base_dDiagnostics_dTc.v_tcTypeMismatch sp) (Core_dEval.v_showValue expected)) (Core_dEval.v_showValue dtb__2160))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
)
  | Frontend_dAst.C_Expr_ELam (dtb__2164, dtb__2165, dtb__2166) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EStr (dtb__2167, dtb__2168) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EInt (dtb__2169, dtb__2170) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | Frontend_dAst.C_Expr_EVar (dtb__2171, dtb__2172) -> (match ((Elab_dTypes.v_ctxLookup dtb__2171) ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2173) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((Elab_dMeta.v_isTypeName globals) ec) dtb__2171) then (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__2171) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_UnknownName (dtb__2171))) dtb__2171)
  | B_dData_dMaybe.C_Maybe_Just (dtb__2174) -> ((Base_dCommon.v_bind ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((Elab_dMeta.v_convEc ec) (Elab_dTypes.v_ctxDepth ctx)) expected) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__2174)))) (fun (ec1 : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_typeHeadTerm ec1) dtb__2171); B_dData_dPair.f_Pair_second = ec1 }))))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan sp)) ((((((v_checkEFuel 256) globals) ctx) ec) expr) expected)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
))

# 1081 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planData = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2175; f_FieldAccessPlan_planCtor = dtb__2176; f_FieldAccessPlan_planIdxs = dtb__2177; f_FieldAccessPlan_planRecord = dtb__2178; f_FieldAccessPlan_planField = dtb__2179; f_FieldAccessPlan_planFieldCount = dtb__2180; f_FieldAccessPlan_planType = dtb__2181 } -> dtb__2175
  | _ -> failwith "DT: impossible branch"
))

# 1082 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planCtor = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2182; f_FieldAccessPlan_planCtor = dtb__2183; f_FieldAccessPlan_planIdxs = dtb__2184; f_FieldAccessPlan_planRecord = dtb__2185; f_FieldAccessPlan_planField = dtb__2186; f_FieldAccessPlan_planFieldCount = dtb__2187; f_FieldAccessPlan_planType = dtb__2188 } -> dtb__2183
  | _ -> failwith "DT: impossible branch"
))

# 1083 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planIdxs = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2189; f_FieldAccessPlan_planCtor = dtb__2190; f_FieldAccessPlan_planIdxs = dtb__2191; f_FieldAccessPlan_planRecord = dtb__2192; f_FieldAccessPlan_planField = dtb__2193; f_FieldAccessPlan_planFieldCount = dtb__2194; f_FieldAccessPlan_planType = dtb__2195 } -> dtb__2191
  | _ -> failwith "DT: impossible branch"
))

# 1084 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRecord = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2196; f_FieldAccessPlan_planCtor = dtb__2197; f_FieldAccessPlan_planIdxs = dtb__2198; f_FieldAccessPlan_planRecord = dtb__2199; f_FieldAccessPlan_planField = dtb__2200; f_FieldAccessPlan_planFieldCount = dtb__2201; f_FieldAccessPlan_planType = dtb__2202 } -> dtb__2199
  | _ -> failwith "DT: impossible branch"
))

# 1085 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planField = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2203; f_FieldAccessPlan_planCtor = dtb__2204; f_FieldAccessPlan_planIdxs = dtb__2205; f_FieldAccessPlan_planRecord = dtb__2206; f_FieldAccessPlan_planField = dtb__2207; f_FieldAccessPlan_planFieldCount = dtb__2208; f_FieldAccessPlan_planType = dtb__2209 } -> dtb__2207
  | _ -> failwith "DT: impossible branch"
))

# 1086 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planFieldCount = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2210; f_FieldAccessPlan_planCtor = dtb__2211; f_FieldAccessPlan_planIdxs = dtb__2212; f_FieldAccessPlan_planRecord = dtb__2213; f_FieldAccessPlan_planField = dtb__2214; f_FieldAccessPlan_planFieldCount = dtb__2215; f_FieldAccessPlan_planType = dtb__2216 } -> dtb__2215
  | _ -> failwith "DT: impossible branch"
))

# 1087 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planType = (fun (p : t_FieldAccessPlan) -> (match p with
  | { f_FieldAccessPlan_planData = dtb__2217; f_FieldAccessPlan_planCtor = dtb__2218; f_FieldAccessPlan_planIdxs = dtb__2219; f_FieldAccessPlan_planRecord = dtb__2220; f_FieldAccessPlan_planField = dtb__2221; f_FieldAccessPlan_planFieldCount = dtb__2222; f_FieldAccessPlan_planType = dtb__2223 } -> dtb__2223
  | _ -> failwith "DT: impossible branch"
))

# 1091 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upData = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2224; f_UpdateAccessPlan_upCtor = dtb__2225; f_UpdateAccessPlan_upIdxs = dtb__2226; f_UpdateAccessPlan_upRecord = dtb__2227; f_UpdateAccessPlan_upFieldCount = dtb__2228; f_UpdateAccessPlan_upFieldIndices = dtb__2229; f_UpdateAccessPlan_upBodyArgs = dtb__2230 } -> dtb__2224
  | _ -> failwith "DT: impossible branch"
))

# 1092 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upCtor = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2231; f_UpdateAccessPlan_upCtor = dtb__2232; f_UpdateAccessPlan_upIdxs = dtb__2233; f_UpdateAccessPlan_upRecord = dtb__2234; f_UpdateAccessPlan_upFieldCount = dtb__2235; f_UpdateAccessPlan_upFieldIndices = dtb__2236; f_UpdateAccessPlan_upBodyArgs = dtb__2237 } -> dtb__2232
  | _ -> failwith "DT: impossible branch"
))

# 1093 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upIdxs = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2238; f_UpdateAccessPlan_upCtor = dtb__2239; f_UpdateAccessPlan_upIdxs = dtb__2240; f_UpdateAccessPlan_upRecord = dtb__2241; f_UpdateAccessPlan_upFieldCount = dtb__2242; f_UpdateAccessPlan_upFieldIndices = dtb__2243; f_UpdateAccessPlan_upBodyArgs = dtb__2244 } -> dtb__2240
  | _ -> failwith "DT: impossible branch"
))

# 1094 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upRecord = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2245; f_UpdateAccessPlan_upCtor = dtb__2246; f_UpdateAccessPlan_upIdxs = dtb__2247; f_UpdateAccessPlan_upRecord = dtb__2248; f_UpdateAccessPlan_upFieldCount = dtb__2249; f_UpdateAccessPlan_upFieldIndices = dtb__2250; f_UpdateAccessPlan_upBodyArgs = dtb__2251 } -> dtb__2248
  | _ -> failwith "DT: impossible branch"
))

# 1095 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upFieldCount = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2252; f_UpdateAccessPlan_upCtor = dtb__2253; f_UpdateAccessPlan_upIdxs = dtb__2254; f_UpdateAccessPlan_upRecord = dtb__2255; f_UpdateAccessPlan_upFieldCount = dtb__2256; f_UpdateAccessPlan_upFieldIndices = dtb__2257; f_UpdateAccessPlan_upBodyArgs = dtb__2258 } -> dtb__2256
  | _ -> failwith "DT: impossible branch"
))

# 1096 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upFieldIndices = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2259; f_UpdateAccessPlan_upCtor = dtb__2260; f_UpdateAccessPlan_upIdxs = dtb__2261; f_UpdateAccessPlan_upRecord = dtb__2262; f_UpdateAccessPlan_upFieldCount = dtb__2263; f_UpdateAccessPlan_upFieldIndices = dtb__2264; f_UpdateAccessPlan_upBodyArgs = dtb__2265 } -> dtb__2264
  | _ -> failwith "DT: impossible branch"
))

# 1097 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_upBodyArgs = (fun (p : t_UpdateAccessPlan) -> (match p with
  | { f_UpdateAccessPlan_upData = dtb__2266; f_UpdateAccessPlan_upCtor = dtb__2267; f_UpdateAccessPlan_upIdxs = dtb__2268; f_UpdateAccessPlan_upRecord = dtb__2269; f_UpdateAccessPlan_upFieldCount = dtb__2270; f_UpdateAccessPlan_upFieldIndices = dtb__2271; f_UpdateAccessPlan_upBodyArgs = dtb__2272 } -> dtb__2272
  | _ -> failwith "DT: impossible branch"
))

# 3927 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainCanonical = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2273; f_DoChain_doChainSteps = dtb__2274; f_DoChain_doChainLast = dtb__2275; f_DoChain_doChainSpan = dtb__2276 } -> dtb__2273
  | _ -> failwith "DT: impossible branch"
))

# 3928 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainSteps = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2277; f_DoChain_doChainSteps = dtb__2278; f_DoChain_doChainLast = dtb__2279; f_DoChain_doChainSpan = dtb__2280 } -> dtb__2278
  | _ -> failwith "DT: impossible branch"
))

# 3929 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainLast = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2281; f_DoChain_doChainSteps = dtb__2282; f_DoChain_doChainLast = dtb__2283; f_DoChain_doChainSpan = dtb__2284 } -> dtb__2283
  | _ -> failwith "DT: impossible branch"
))

# 3930 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_doChainSpan = (fun (p : t_DoChain) -> (match p with
  | { f_DoChain_doChainCanonical = dtb__2285; f_DoChain_doChainSteps = dtb__2286; f_DoChain_doChainLast = dtb__2287; f_DoChain_doChainSpan = dtb__2288 } -> dtb__2288
  | _ -> failwith "DT: impossible branch"
))

# 4070 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planBind = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2289; f_DoPlan_planHead = dtb__2290; f_DoPlan_planMTerm = dtb__2291; f_DoPlan_planMVal = dtb__2292; f_DoPlan_planAVal = dtb__2293; f_DoPlan_planDictTerm = dtb__2294; f_DoPlan_planRigE = dtb__2295; f_DoPlan_planRigL = dtb__2296; f_DoPlan_planInnerRig = dtb__2297; f_DoPlan_planEc = dtb__2298 } -> dtb__2289
  | _ -> failwith "DT: impossible branch"
))

# 4071 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planHead = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2299; f_DoPlan_planHead = dtb__2300; f_DoPlan_planMTerm = dtb__2301; f_DoPlan_planMVal = dtb__2302; f_DoPlan_planAVal = dtb__2303; f_DoPlan_planDictTerm = dtb__2304; f_DoPlan_planRigE = dtb__2305; f_DoPlan_planRigL = dtb__2306; f_DoPlan_planInnerRig = dtb__2307; f_DoPlan_planEc = dtb__2308 } -> dtb__2300
  | _ -> failwith "DT: impossible branch"
))

# 4072 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planMTerm = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2309; f_DoPlan_planHead = dtb__2310; f_DoPlan_planMTerm = dtb__2311; f_DoPlan_planMVal = dtb__2312; f_DoPlan_planAVal = dtb__2313; f_DoPlan_planDictTerm = dtb__2314; f_DoPlan_planRigE = dtb__2315; f_DoPlan_planRigL = dtb__2316; f_DoPlan_planInnerRig = dtb__2317; f_DoPlan_planEc = dtb__2318 } -> dtb__2311
  | _ -> failwith "DT: impossible branch"
))

# 4073 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planMVal = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2319; f_DoPlan_planHead = dtb__2320; f_DoPlan_planMTerm = dtb__2321; f_DoPlan_planMVal = dtb__2322; f_DoPlan_planAVal = dtb__2323; f_DoPlan_planDictTerm = dtb__2324; f_DoPlan_planRigE = dtb__2325; f_DoPlan_planRigL = dtb__2326; f_DoPlan_planInnerRig = dtb__2327; f_DoPlan_planEc = dtb__2328 } -> dtb__2322
  | _ -> failwith "DT: impossible branch"
))

# 4074 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planAVal = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2329; f_DoPlan_planHead = dtb__2330; f_DoPlan_planMTerm = dtb__2331; f_DoPlan_planMVal = dtb__2332; f_DoPlan_planAVal = dtb__2333; f_DoPlan_planDictTerm = dtb__2334; f_DoPlan_planRigE = dtb__2335; f_DoPlan_planRigL = dtb__2336; f_DoPlan_planInnerRig = dtb__2337; f_DoPlan_planEc = dtb__2338 } -> dtb__2333
  | _ -> failwith "DT: impossible branch"
))

# 4075 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planDictTerm = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2339; f_DoPlan_planHead = dtb__2340; f_DoPlan_planMTerm = dtb__2341; f_DoPlan_planMVal = dtb__2342; f_DoPlan_planAVal = dtb__2343; f_DoPlan_planDictTerm = dtb__2344; f_DoPlan_planRigE = dtb__2345; f_DoPlan_planRigL = dtb__2346; f_DoPlan_planInnerRig = dtb__2347; f_DoPlan_planEc = dtb__2348 } -> dtb__2344
  | _ -> failwith "DT: impossible branch"
))

# 4076 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRigE = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2349; f_DoPlan_planHead = dtb__2350; f_DoPlan_planMTerm = dtb__2351; f_DoPlan_planMVal = dtb__2352; f_DoPlan_planAVal = dtb__2353; f_DoPlan_planDictTerm = dtb__2354; f_DoPlan_planRigE = dtb__2355; f_DoPlan_planRigL = dtb__2356; f_DoPlan_planInnerRig = dtb__2357; f_DoPlan_planEc = dtb__2358 } -> dtb__2355
  | _ -> failwith "DT: impossible branch"
))

# 4077 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planRigL = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2359; f_DoPlan_planHead = dtb__2360; f_DoPlan_planMTerm = dtb__2361; f_DoPlan_planMVal = dtb__2362; f_DoPlan_planAVal = dtb__2363; f_DoPlan_planDictTerm = dtb__2364; f_DoPlan_planRigE = dtb__2365; f_DoPlan_planRigL = dtb__2366; f_DoPlan_planInnerRig = dtb__2367; f_DoPlan_planEc = dtb__2368 } -> dtb__2366
  | _ -> failwith "DT: impossible branch"
))

# 4078 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planInnerRig = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2369; f_DoPlan_planHead = dtb__2370; f_DoPlan_planMTerm = dtb__2371; f_DoPlan_planMVal = dtb__2372; f_DoPlan_planAVal = dtb__2373; f_DoPlan_planDictTerm = dtb__2374; f_DoPlan_planRigE = dtb__2375; f_DoPlan_planRigL = dtb__2376; f_DoPlan_planInnerRig = dtb__2377; f_DoPlan_planEc = dtb__2378 } -> dtb__2377
  | _ -> failwith "DT: impossible branch"
))

# 4079 "Vuna/Compiler/Elab/Term/Impl.vuna"
let v_planEc = (fun (p : t_DoPlan) -> (match p with
  | { f_DoPlan_planBind = dtb__2379; f_DoPlan_planHead = dtb__2380; f_DoPlan_planMTerm = dtb__2381; f_DoPlan_planMVal = dtb__2382; f_DoPlan_planAVal = dtb__2383; f_DoPlan_planDictTerm = dtb__2384; f_DoPlan_planRigE = dtb__2385; f_DoPlan_planRigL = dtb__2386; f_DoPlan_planInnerRig = dtb__2387; f_DoPlan_planEc = dtb__2388 } -> dtb__2388
  | _ -> failwith "DT: impossible branch"
))
