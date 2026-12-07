open Vuna_runtime
type t_DeclDictBinder = { f_DeclDictBinder_declDictName : string; f_DeclDictBinder_declDictLevel : int; f_DeclDictBinder_declDictDom : Core_dTerm.t_Value }
and t_DictSubst = { f_DictSubst_dictSubstMeta : int; f_DictSubst_dictSubstName : string; f_DictSubst_dictSubstQ : int }
and t_ElabCore = { f_ElabCore_coreDatas : Elab_dTypes.t_DtData Vuna_dCore.t_List; f_ElabCore_coreEc : Elab_dTypes.t_Ec; f_ElabCore_coreDefs : Elab_dTypes.t_DtDef Vuna_dCore.t_List; f_ElabCore_coreInstDefs : Elab_dTypes.t_DtDef Vuna_dCore.t_List; f_ElabCore_coreGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_ElabCore_coreProjSpans : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List }
and t_DtGoalInfo = { f_DtGoalInfo_dtGoalInfoSpan : Base_dLoc.t_Span; f_DtGoalInfo_dtGoalInfoGoal : string; f_DtGoalInfo_dtGoalInfoCtx : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_DtGoalInfo_dtGoalInfoName : string; f_DtGoalInfo_dtGoalInfoSplits : (string, Elab_dTypes.t_DtSplit) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List }
and t_DtLocalBindInfo = { f_DtLocalBindInfo_dtLocalInfoName : string; f_DtLocalBindInfo_dtLocalInfoSpan : Base_dLoc.t_Span; f_DtLocalBindInfo_dtLocalInfoType : string }
and t_DtElabInfo = { f_DtElabInfo_dtElabGoals : t_DtGoalInfo Vuna_dCore.t_List; f_DtElabInfo_dtElabLocals : t_DtLocalBindInfo Vuna_dCore.t_List }

# 44 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_countNames = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__0, dtb__1) -> (let cur = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__0) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> dtb__2
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
) in ((v_countNames dtb__1) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__0) (cur + 1)) mc1)))
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 38 "Vuna/Compiler/Elab/Driver.vuna"
let v_showCounters = (fun (names : string Vuna_dCore.t_List) -> ((B_dData_dString.v_join ",") ((B_dData_dList.v_map (fun (p : (string, int) B_dData_dTuple.t_Tuple2) -> (String.concat "" [((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); "="; ((Vuna_dCore.v_interp (Vuna_dCore.v_Interp_u3c3051b2959760c5_ua Vuna_dCore.v_Show_u80a6a2355a295350_uVuna_x36_46_x36_Core_x36_46_x36_Int)) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))]))) ((B_dData_dSort.v_sortBy (fun (a : (string, int) B_dData_dTuple.t_Tuple2) (b : (string, int) B_dData_dTuple.t_Tuple2) -> (((Vuna_dCore.v__x60_ B_dData_dString.v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic a))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic b))))) (B_dContainer_dHashMap.v_toList ((v_countNames names) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))))))

# 141 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_splitMemberCtx = (fun (mc0 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__3, dtb__4) -> (let r = (v_splitMemberCtx dtb__4) in (if (Frontend_dName.v_isMemberConstraintExpr dtb__3) then { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ (dtb__3, (B_dData_dTuple_dOps.v_firstOf r))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf r) } else { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dCore.C_List__x58__x58_ (dtb__3, (B_dData_dTuple_dOps.v_secondOf r))) }))
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vuna/Compiler/Elab/Driver.vuna"
let v_memberSugarExpr = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__5, dtb__6, dtb__7) -> (match dtb__5 with
  | Frontend_dAst.C_Expr_EVar (dtb__8, dtb__9) -> (match dtb__6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__10, dtb__11) -> (match dtb__11 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__13 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__14, dtb__15) -> (match dtb__15 with
  | Vuna_dCore.C_List_Nil -> (if (dtb__8 = Base_dIntrinsics.v_effMemberFamilyName) then (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__8, dtb__9)), (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effNamedName, dtb__7)), (Vuna_dCore.C_List__x58__x58_ (dtb__10, (Vuna_dCore.C_List__x58__x58_ (dtb__12, Vuna_dCore.C_List_Nil)))), dtb__7)), (Vuna_dCore.C_List__x58__x58_ (dtb__14, Vuna_dCore.C_List_Nil)))), dtb__7)) else mc1)
  | _ -> mc1
)
  | _ -> mc1
)
  | _ -> mc1
)
  | _ -> mc1
)
  | _ -> mc1
)
  | _ -> mc1
))

# 158 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_elabMemberConstraintDoms = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Frontend_dAst.t_Expr Vuna_dCore.t_List) (mc4 : Base_dLoc.t_Span) -> (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__16, dtb__17) -> ((Base_dCheck.v_bind ((((Elab_dTerm.v_checkType mc0) mc1) mc2) ((v_memberSugarExpr mc2) dtb__16))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__18; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__19; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__20 } -> ((Base_dCheck.v_bind (((((v_elabMemberConstraintDoms mc0) mc1) dtb__20) dtb__17) mc4)) (fun (q : (Core_dTerm.t_Term Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__21; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__22 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ (dtb__18, dtb__21)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__22 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Elab/Driver.vuna"
let v_sigMemberName = (fun (k : int) -> ("_member" ^ (string_of_int k)))

# 180 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_prependSigMembers = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term Vuna_dCore.t_List) (mc2 : int) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__23, dtb__24) -> (Core_dTerm.C_Term_TPi ((v_sigMemberName mc2), true, Core_dTerm.C_Rig_Rig0, dtb__23, (((v_prependSigMembers mc0) dtb__24) (mc2 + 1))))
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_insertSigMembersRev = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term Vuna_dCore.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__25, dtb__26) -> ((((v_insertSigMembersRev (((((Core_dTerm.v_insertImplicitBinder (v_sigMemberName mc2)) mc3) Core_dTerm.C_Rig_Rig0) dtb__25) mc0)) dtb__26) (mc2 - 1)) mc3)
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 172 "Vuna/Compiler/Elab/Driver.vuna"
let v_insertSigMembers = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term Vuna_dCore.t_List) (mc2 : int) -> (match mc1 with
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> (if (mc2 <= 0) then (((v_prependSigMembers mc0) mc1) 0) else ((((v_insertSigMembersRev mc0) mc1) ((B_dData_dList.v_length mc1) - 1)) (mc2 - 1)))
))

# 115 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabSigDictBinders = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Term) (mc3 : Frontend_dAst.t_Expr Vuna_dCore.t_List) (mc4 : Base_dLoc.t_Span) -> (match mc3 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> (let split = (v_splitMemberCtx mc3) in (let memberExprs = (B_dData_dTuple_dOps.v_firstOf split) in (let otherExprs = (B_dData_dTuple_dOps.v_secondOf split) in (let leadCtx = (Elab_dMeta.v_leadingImplicitCtx mc2) in ((Base_dCheck.v_bind ((Elab_dSig.v_constraintPartsOf mc4) otherExprs)) (fun (parts : (string, Frontend_dAst.t_Expr Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((((((Elab_dClass.v_elabConstraintDomains (Elab_dTypes.v_ecClasses mc1)) mc0) leadCtx) parts) mc4) mc1)) (fun (q : (Core_dTerm.t_Term Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind (((((v_elabMemberConstraintDoms mc0) leadCtx) (B_dData_dTuple_dOps.v_secondOf q)) memberExprs) mc4)) (fun (m : (Core_dTerm.t_Term Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (let doms = (B_dData_dTuple_dOps.v_firstOf q) in (let _uec1 = (B_dData_dTuple_dOps.v_secondOf q) in (let memberDoms = (B_dData_dTuple_dOps.v_firstOf m) in (let ec2 = (B_dData_dTuple_dOps.v_secondOf m) in (let ty1 = (((Elab_dMeta.v_insertSigDicts mc2) doms) (Elab_dMeta.v_leadingImplicitCount mc2)) in (let ty2 = (((v_insertSigMembers ty1) memberDoms) (Elab_dMeta.v_leadingImplicitCount ty1)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ty2; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))))))))))))))))
))

# 91 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_elabSigsGo = (fun (mc0 : (string, Frontend_dAst.t_Expr Vuna_dCore.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 Vuna_dCore.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : Elab_dTypes.t_Ec) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__27, dtb__28) -> (match dtb__27 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__29; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__30; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__31; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__32 } -> ((Base_dCheck.v_bind ((((Elab_dTerm.v_checkType mc1) Elab_dTypes.v_emptyCtx) mc2) dtb__31)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__33; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__34; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__35 } -> ((Base_dCheck.v_bind (((((v_elabSigDictBinders mc1) dtb__35) dtb__33) dtb__30) dtb__32)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__36; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__37 } -> (let sigTy0 = (((Elab_dMeta.v_zonkTerm dtb__37) 0) dtb__36) in ((((v_elabSigsGo dtb__28) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__29; B_dData_dTuple.f_Tuple2_t2_u1 = sigTy0 }, mc1))) ((Elab_dTypes.v_ecPutGlobalsTbl dtb__37) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__29) sigTy0) (Elab_dTypes.v_ecGlobalsTbl dtb__37)))) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__29; B_dData_dTuple.f_Tuple2_t2_u1 = sigTy0 }, mc3))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append mc1) (B_dData_dList.v_reverse mc3)); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabSigs = (fun (sigs : (string, Frontend_dAst.t_Expr Vuna_dCore.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 Vuna_dCore.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) -> ((((v_elabSigsGo sigs) globals) ((Elab_dTypes.v_ecSetGlobalsComplete ((Elab_dTypes.v_ecPutGlobalsTbl ec) (Elab_dMeta.v_globalsTableOf globals))) true)) Vuna_dCore.C_List_Nil))

# 212 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_declaredDictBindersGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Core_dTerm.t_Term) (mc3 : t_DeclDictBinder Vuna_dCore.t_List) -> (match mc2 with
  | Core_dTerm.C_Term_TPi (dtb__38, dtb__39, dtb__40, dtb__41, dtb__42) -> (if dtb__39 then (let domVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc1)) dtb__41) in (let acc2 = (if ((Elab_dDict.v_isDictDomain mc0) domVal) then (Vuna_dCore.C_List__x58__x58_ ({ f_DeclDictBinder_declDictName = dtb__38; f_DeclDictBinder_declDictLevel = (Elab_dTypes.v_ctxDepth mc1); f_DeclDictBinder_declDictDom = domVal }, mc3)) else mc3) in ((((v_declaredDictBindersGo mc0) (((Elab_dTypes.v_ctxBindValue dtb__38) domVal) mc1)) dtb__42) acc2))) else (B_dData_dList.v_reverse mc3))
  | _ -> (B_dData_dList.v_reverse mc3)
))

# 209 "Vuna/Compiler/Elab/Driver.vuna"
let v_declaredDictBinders = (fun (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Term) -> ((((v_declaredDictBindersGo ec) Elab_dTypes.v_emptyCtx) ty) Vuna_dCore.C_List_Nil))

# 270 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictDomMatches = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) 0) ((Elab_dTypes.v_forceVal ec) a)) ((Elab_dTypes.v_forceVal ec) b)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__43) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__44) -> false
  | _ -> failwith "DT: impossible branch"
))

# 265 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_firstMatchDictBinder = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : t_DeclDictBinder Vuna_dCore.t_List) (mc2 : Core_dTerm.t_Value) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__45, dtb__46) -> (if (((v_dictDomMatches mc0) (dtb__45).f_DeclDictBinder_declDictDom) mc2) then (B_dData_dMaybe.C_Maybe_Just (dtb__45)) else (((v_firstMatchDictBinder mc0) dtb__46) mc2))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 240 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_solveDeclaredDictGoalsGo = (fun (ec : Elab_dTypes.t_Ec) (binders : t_DeclDictBinder Vuna_dCore.t_List) (goals : Elab_dTypes.t_Constraint Vuna_dCore.t_List) (kept : Elab_dTypes.t_Constraint Vuna_dCore.t_List) (acc : t_DictSubst Vuna_dCore.t_List) -> (let nd_uscrut5 = goals in (match nd_uscrut5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__47, dtb__48) -> (match dtb__47 with
  | { Elab_dTypes.f_Constraint_conId = dtb__49; Elab_dTypes.f_Constraint_conKind = dtb__50; Elab_dTypes.f_Constraint_conMeta = dtb__51; Elab_dTypes.f_Constraint_conDom = dtb__52; Elab_dTypes.f_Constraint_conSpan = dtb__53; Elab_dTypes.f_Constraint_conDepth = dtb__54 } -> (match ((Core_dTerm.v_metaLookup dtb__51) (Elab_dTypes.v_ecSolTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> (((((v_solveDeclaredDictGoalsGo ec) binders) dtb__48) (Vuna_dCore.C_List__x58__x58_ (dtb__47, kept))) acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_firstMatchDictBinder ec) binders) dtb__52) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_solveDeclaredDictGoalsGo ec) binders) dtb__48) (Vuna_dCore.C_List__x58__x58_ (dtb__47, kept))) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> (let q = ((dtb__56).f_DeclDictBinder_declDictLevel + 1) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) ((dtb__56).f_DeclDictBinder_declDictLevel + 1)) dtb__51) Vuna_dCore.C_List_Nil) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ((dtb__56).f_DeclDictBinder_declDictName, (dtb__56).f_DeclDictBinder_declDictLevel, Vuna_dCore.C_List_Nil))))) with
  | Base_dDiagnostic.C_Check_OkC (dtb__57) -> (((((v_solveDeclaredDictGoalsGo ((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__57))) binders) dtb__48) kept) (Vuna_dCore.C_List__x58__x58_ ({ f_DictSubst_dictSubstMeta = dtb__51; f_DictSubst_dictSubstName = (dtb__56).f_DeclDictBinder_declDictName; f_DictSubst_dictSubstQ = q }, acc)))
  | Base_dDiagnostic.C_Check_ErrC (dtb__58) -> (((((v_solveDeclaredDictGoalsGo ec) binders) dtb__48) (Vuna_dCore.C_List__x58__x58_ (dtb__47, kept))) acc)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dTypes.v_ecPutPending ec) (B_dData_dList.v_reverse kept)) }
  | _ -> failwith "DT: impossible branch"
)))

# 276 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_applyDeclaredDictSubsts = (fun (mc0 : t_DictSubst Vuna_dCore.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__59, dtb__60) -> ((v_applyDeclaredDictSubsts dtb__60) ((((Core_dTerm.v_substMetaVar (dtb__59).f_DictSubst_dictSubstMeta) (dtb__59).f_DictSubst_dictSubstName) (dtb__59).f_DictSubst_dictSubstQ) mc1))
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Elab/Driver.vuna"
let v_solveDeclaredDictGoals = (fun (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Term) (body : Core_dTerm.t_Term) -> (match (Elab_dTypes.v_ecPendingList ec) with
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = ec }
  | _ -> (match ((v_declaredDictBinders ec) ty) with
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = ec }
  | dtb__61 -> (let solved = (((((v_solveDeclaredDictGoalsGo ec) dtb__61) (Elab_dTypes.v_ecPendingList ec)) Vuna_dCore.C_List_Nil) Vuna_dCore.C_List_Nil) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyDeclaredDictSubsts (B_dData_dTuple_dOps.v_firstOf solved)) body); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf solved) })
)
))

# 286 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_clausesTblGo = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (mc1 : (string, (Frontend_dAst.t_Pat Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__62, dtb__63) -> (match dtb__62 with
  | Frontend_dAst.C_Decl_DFun (dtb__64, dtb__65, dtb__66, dtb__67) -> (let cur = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__64) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> dtb__68
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in ((v_clausesTblGo dtb__63) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__64) ((B_dData_dList.v_append cur) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 }, Vuna_dCore.C_List_Nil)))) mc1)))
  | _ -> ((v_clausesTblGo dtb__63) mc1)
)
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Elab/Driver.vuna"
let v_clausesTblOf = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((v_clausesTblGo decls) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 299 "Vuna/Compiler/Elab/Driver.vuna"
let v_clausesOfTbl = (fun (ec : Elab_dTypes.t_Ec) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (ec).Elab_dTypes.f_Ec_ecClausesTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> dtb__69
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dAst.v_clausesFor decls) name)
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vuna/Compiler/Elab/Driver.vuna"
let v_defAlreadyDone = (fun (name : string) (ec : Elab_dTypes.t_Ec) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (Elab_dTypes.v_ecDefTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 315 "Vuna/Compiler/Elab/Driver.vuna"
let v_defBodyPair = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__71 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Compiler/Elab/Driver.vuna"
let v_defBodyPairs = (fun (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> ((B_dData_dList.v_mapMaybe v_defBodyPair) defs))

# 435 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_checkAllDefinedGo = (fun (mc0 : (string, Frontend_dAst.t_Expr Vuna_dCore.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 Vuna_dCore.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, Base_dLoc.t_Span) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__72, dtb__73) -> (match dtb__72 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__74; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__75; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__76; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__77 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__74) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__78) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__74) mc2) then (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__78) (Base_dErrorCatalog_dElab.C_TcError_AxiomWithDefinition (dtb__74))) dtb__74) else ((((v_checkAllDefinedGo dtb__73) mc1) mc2) mc3))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__74) mc2) then (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__74) mc1) then ((((v_checkAllDefinedGo dtb__73) mc1) mc2) mc3) else (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan dtb__77) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_SignatureNoDef (dtb__74))) (Vuna_dCore.C_Vec__x58__x58_ (dtb__74, Vuna_dCore.C_Vec_Nil))))))) else (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan dtb__77) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_SignatureNoDef (dtb__74))) (Vuna_dCore.C_Vec__x58__x58_ (dtb__74, Vuna_dCore.C_Vec_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 454 "Vuna/Compiler/Elab/Driver.vuna"
let v_funNamesTbl = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (B_dContainer_dHashMap.v_ofNames (Elab_dTermination.v_dfunNames decls)))

# 462 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_axiomSpanPairs = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__79, dtb__80) -> (match dtb__79 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__81, dtb__82, dtb__83) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__81; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__83) }, (v_axiomSpanPairs dtb__80)))
  | Frontend_dAst.C_Decl_DExtern (dtb__84, dtb__85, dtb__86, dtb__87) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__84; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__87) }, (v_axiomSpanPairs dtb__80)))
  | Frontend_dAst.C_Decl_DData (dtb__88, dtb__89, dtb__90, dtb__91, dtb__92, dtb__93, dtb__94, dtb__95, dtb__96, dtb__97) -> (v_axiomSpanPairs dtb__80)
  | Frontend_dAst.C_Decl_DSig (dtb__98, dtb__99, dtb__100, dtb__101) -> (v_axiomSpanPairs dtb__80)
  | Frontend_dAst.C_Decl_DFun (dtb__102, dtb__103, dtb__104, dtb__105) -> (v_axiomSpanPairs dtb__80)
  | Frontend_dAst.C_Decl_DRecord (dtb__106, dtb__107, dtb__108, dtb__109, dtb__110, dtb__111, dtb__112) -> (v_axiomSpanPairs dtb__80)
  | Frontend_dAst.C_Decl_DClass (dtb__113, dtb__114, dtb__115, dtb__116, dtb__117) -> (v_axiomSpanPairs dtb__80)
  | Frontend_dAst.C_Decl_DInstance (dtb__118, dtb__119, dtb__120, dtb__121) -> (v_axiomSpanPairs dtb__80)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 459 "Vuna/Compiler/Elab/Driver.vuna"
let v_axiomSpansTbl = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (v_axiomSpanPairs decls)))

# 427 "Vuna/Compiler/Elab/Driver.vuna"
let v_checkAllDefined = (fun (sigs : (string, Frontend_dAst.t_Expr Vuna_dCore.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 Vuna_dCore.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((((v_checkAllDefinedGo sigs) (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) globals))) (v_funNamesTbl decls)) (v_axiomSpansTbl decls)))

# 475 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_hasFunClause = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__122, dtb__123) -> (match dtb__122 with
  | Frontend_dAst.C_Decl_DFun (dtb__124, dtb__125, dtb__126, dtb__127) -> (if (dtb__124 = mc0) then true else ((v_hasFunClause mc0) dtb__123))
  | _ -> ((v_hasFunClause mc0) dtb__123)
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 483 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_axiomSpanOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__128, dtb__129) -> (match dtb__128 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__130, dtb__131, dtb__132) -> (if (dtb__130 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__132))) else ((v_axiomSpanOf mc0) dtb__129))
  | Frontend_dAst.C_Decl_DExtern (dtb__133, dtb__134, dtb__135, dtb__136) -> (if (dtb__133 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__136))) else ((v_axiomSpanOf mc0) dtb__129))
  | Frontend_dAst.C_Decl_DData (dtb__137, dtb__138, dtb__139, dtb__140, dtb__141, dtb__142, dtb__143, dtb__144, dtb__145, dtb__146) -> ((v_axiomSpanOf mc0) dtb__129)
  | Frontend_dAst.C_Decl_DSig (dtb__147, dtb__148, dtb__149, dtb__150) -> ((v_axiomSpanOf mc0) dtb__129)
  | Frontend_dAst.C_Decl_DFun (dtb__151, dtb__152, dtb__153, dtb__154) -> ((v_axiomSpanOf mc0) dtb__129)
  | Frontend_dAst.C_Decl_DRecord (dtb__155, dtb__156, dtb__157, dtb__158, dtb__159, dtb__160, dtb__161) -> ((v_axiomSpanOf mc0) dtb__129)
  | Frontend_dAst.C_Decl_DClass (dtb__162, dtb__163, dtb__164, dtb__165, dtb__166) -> ((v_axiomSpanOf mc0) dtb__129)
  | Frontend_dAst.C_Decl_DInstance (dtb__167, dtb__168, dtb__169, dtb__170) -> ((v_axiomSpanOf mc0) dtb__129)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 531 "Vuna/Compiler/Elab/Driver.vuna"
let v_checkExternArrayElem = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__171) -> (match dtb__171 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__172, dtb__173) -> (if (Base_dIntrinsics.v_isFfiScalarName dtb__172) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported (("Array " ^ dtb__172)))) dtb__172))
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("Array element is not a basic type"))) "array-element")
)
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("Array element is not a basic type"))) "array-element")
))

# 518 "Vuna/Compiler/Elab/Driver.vuna"
let v_checkExternDomain = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__174) -> (match dtb__174 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__175, dtb__176) -> (if (Base_dIntrinsics.v_isFfiScalarName dtb__175) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (dtb__175 = "Array") then (let nd_uscrut5 = dtb__176 in (match nd_uscrut5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__177, dtb__178) -> (match dtb__178 with
  | Vuna_dCore.C_List_Nil -> ((v_checkExternArrayElem mc0) dtb__177)
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("Array needs one type argument"))) "Array")
)
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("Array needs one type argument"))) "Array")
)) else (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported (dtb__175))) dtb__175)))
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("non-global type"))) "non-global")
)
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("non-basic type"))) "non-basic")
))

# 502 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_checkExternValue = (fun (mc0 : Base_dLoc.t_Span) (mc1 : int) (mc2 : int) (mc3 : Core_dTerm.t_Value) -> (match mc3 with
  | Core_dTerm.C_Value_VPi (dtb__179, dtb__180, dtb__181, dtb__182, dtb__183) -> (if (mc1 <= 0) then (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("too many parameters"))) "too many parameters") else (if dtb__180 then (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("implicit parameter"))) "implicit parameter") else ((Base_dCheck.v_bind ((v_checkExternDomain mc0) dtb__182)) (fun (_u : int) -> ((((v_checkExternValue mc0) (mc1 - 1)) (mc2 + 1)) ((Core_dEval.v_applyClosure dtb__183) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__179, mc2, Vuna_dCore.C_List_Nil))))))))))
  | _ -> (if (mc1 <= 0) then (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("too many parameters"))) "too many parameters") else ((v_checkExternDomain mc0) mc3))
))

# 499 "Vuna/Compiler/Elab/Driver.vuna"
let v_checkExternTy = (fun (sp : Base_dLoc.t_Span) (tyTerm : Core_dTerm.t_Term) -> ((((v_checkExternValue sp) 64) 0) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) tyTerm)))

# 555 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_allReplCtors = (fun (mc0 : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__184, dtb__185) -> ((B_dData_dList.v_append (Elab_dTypes.v_dtDataCtors dtb__184)) (v_allReplCtors dtb__185))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 597 "Vuna/Compiler/Elab/Driver.vuna"
let v_replShortName = (fun (g : string) -> (Base_dLoc.v_lastSeg g))

# 607 "Vuna/Compiler/Elab/Driver.vuna"
let v_appendLastTerm = (fun (xs : Core_dTerm.t_Term Vuna_dCore.t_List) (x : Core_dTerm.t_Term) -> ((B_dData_dList.v_append xs) (Vuna_dCore.C_List__x58__x58_ (x, Vuna_dCore.C_List_Nil))))

# 600 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_spineOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__186, dtb__187, dtb__188, dtb__189) -> (match (v_spineOf dtb__186) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__190; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__191 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__190; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_appendLastTerm dtb__191) dtb__187) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp (dtb__186, dtb__187, dtb__188, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }
))

# 611 "Vuna/Compiler/Elab/Driver.vuna"
let v_replNatZeroName = Base_dIntrinsics.v_natZeroCtor

# 615 "Vuna/Compiler/Elab/Driver.vuna"
let v_replNatSuccName = Base_dIntrinsics.v_natSuccCtor

# 758 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_zipKeptArgs = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__192, dtb__193) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__194, dtb__195) -> (match dtb__194 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__196; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__197 } -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf dtb__192)) then ((v_zipKeptArgs dtb__193) dtb__195) else (Vuna_dCore.C_List__x58__x58_ (dtb__196, ((v_zipKeptArgs dtb__193) dtb__195))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 752 "Vuna/Compiler/Elab/Driver.vuna"
let v_keptCtorArgs = (fun (ctors : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match ((Elab_dMeta.v_findCtorIn c) ctors) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) args)
  | B_dData_dMaybe.C_Maybe_Just (dtb__198) -> ((v_zipKeptArgs (Elab_dTypes.v_dtCtorTelescope dtb__198)) args)
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_replNatValue = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match t with
  | Core_dTerm.C_Term_TCon (dtb__199, dtb__200) -> (if (dtb__199 = v_replNatZeroName) then (B_dData_dMaybe.C_Maybe_Just (0)) else (if (dtb__199 = v_replNatSuccName) then (let nd_uscrut5 = (((v_keptCtorArgs ctors) dtb__199) dtb__200) in (match nd_uscrut5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__201, dtb__202) -> (match dtb__202 with
  | Vuna_dCore.C_List_Nil -> (match (((v_replNatValue (fuel - 1)) ctors) dtb__201) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__203) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__203 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 765 "Vuna/Compiler/Elab/Driver.vuna"
let v_replListNilName = Base_dIntrinsics.v_listNilCtor

# 769 "Vuna/Compiler/Elab/Driver.vuna"
let v_replListConsName = Base_dIntrinsics.v_listConsCtor

# 773 "Vuna/Compiler/Elab/Driver.vuna"
let v_isReplTupleCtor = (fun (c : string) -> (match (Base_dTupleArity.v_tupleArityOfFamily c) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__204) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 780 "Vuna/Compiler/Elab/Driver.vuna"
let v_replJustName = "Base.Data.Maybe.Maybe.Just"

# 784 "Vuna/Compiler/Elab/Driver.vuna"
let v_replNothingName = "Base.Data.Maybe.Maybe.Nothing"

# 734 "Vuna/Compiler/Elab/Driver.vuna"
let v_isReplAtom = (fun (mc0 : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TCon (dtb__205, dtb__206) -> (if (if (if (dtb__205 = v_replListNilName) then true else (v_isReplTupleCtor dtb__205)) then true else (dtb__205 = v_replNothingName)) then true else ((B_dData_dList.v_length (((v_keptCtorArgs mc0) dtb__205) dtb__206)) = 0))
  | Core_dTerm.C_Term_TMeta (dtb__207) -> true
  | Core_dTerm.C_Term_TType (dtb__208) -> true
  | Core_dTerm.C_Term_TGlobal (dtb__209) -> true
  | Core_dTerm.C_Term_TVar (dtb__210, dtb__211, dtb__212) -> true
  | Core_dTerm.C_Term_TBool (dtb__213) -> true
  | Core_dTerm.C_Term_TFloat (dtb__214) -> true
  | Core_dTerm.C_Term_TStr (dtb__215) -> true
  | Core_dTerm.C_Term_TNat (dtb__216) -> true
  | Core_dTerm.C_Term_TInt (dtb__217) -> true
  | _ -> false
))

# 559 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_renderReplTerm = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Core_dTerm.v_showTerm t) else (match t with
  | Core_dTerm.C_Term_TCon (dtb__218, dtb__219) -> ((((v_renderReplCtor (fuel - 1)) ctors) dtb__218) dtb__219)
  | Core_dTerm.C_Term_TLam (dtb__220, dtb__221, dtb__222, dtb__223, dtb__224) -> "<\229\135\189\230\149\176>"
  | Core_dTerm.C_Term_TMeta (dtb__225) -> "_"
  | Core_dTerm.C_Term_TGlobal (dtb__226) -> (v_replShortName dtb__226)
  | Core_dTerm.C_Term_TApp (dtb__227, dtb__228, dtb__229, dtb__230) -> (((v_renderReplApp (fuel - 1)) ctors) (Core_dTerm.C_Term_TApp (dtb__227, dtb__228, dtb__229, Base_dLoc.v_spanEmpty)))
  | Core_dTerm.C_Term_TVar (dtb__231, dtb__232, dtb__233) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TType (dtb__234) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TPi (dtb__235, dtb__236, dtb__237, dtb__238, dtb__239) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TMk (dtb__240, dtb__241) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TCase (dtb__242, dtb__243) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TProj (dtb__244, dtb__245, dtb__246, dtb__247, dtb__248) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TRecUpd (dtb__249, dtb__250, dtb__251, dtb__252, dtb__253) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TInt (dtb__254) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TNat (dtb__255) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TStr (dtb__256) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TBool (dtb__257) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TIf (dtb__258, dtb__259, dtb__260) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TFloat (dtb__261) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TRecord (dtb__262, dtb__263) -> (Core_dTerm.v_showTerm t)
  | _ -> failwith "DT: impossible branch"
)))
# 586 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplApp = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Core_dTerm.v_showTerm t) else (match (v_spineOf t) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__264; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__265 } -> (match dtb__264 with
  | Core_dTerm.C_Term_TGlobal (dtb__266) -> ((v_replShortName dtb__266) ^ (((v_renderReplArgs (fuel - 1)) ctors) dtb__265))
  | _ -> (Core_dTerm.v_showTerm t)
)
  | _ -> failwith "DT: impossible branch"
)))
# 638 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplCtor = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (let kept = (((v_keptCtorArgs ctors) c) args) in (if (c = v_replNatZeroName) then "0" else (if (c = v_replNatSuccName) then (let nd_uscrut5 = kept in (match nd_uscrut5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__267, dtb__268) -> (match dtb__268 with
  | Vuna_dCore.C_List_Nil -> (match (((v_replNatValue (fuel - 1)) ctors) dtb__267) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__269) -> (string_of_int (dtb__269 + 1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Succ") kept)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Succ") kept)
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Succ") kept)
)) else (if (c = v_replListNilName) then "[]" else (if (c = v_replListConsName) then (((v_renderReplList (fuel - 1)) ctors) kept) else (if (v_isReplTupleCtor c) then (((v_renderReplTuple (fuel - 1)) ctors) kept) else (if (c = v_replJustName) then ((((v_renderReplUnary (fuel - 1)) ctors) "Just") kept) else (if (c = v_replNothingName) then "Nothing" else ((((v_renderReplGeneric (fuel - 1)) ctors) (v_replShortName c)) kept)))))))))))
# 656 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplList = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (mc2 : Core_dTerm.t_Term Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__270, dtb__271) -> (if (mc0 <= 0) then "[]" else (let nd_uscrut6 = dtb__271 in (match nd_uscrut6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__272, dtb__273) -> (match dtb__273 with
  | Vuna_dCore.C_List_Nil -> (match (((v_renderReplListTail (mc0 - 1)) mc1) dtb__272) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__274) -> (String.concat "" ["["; (((v_renderReplArg (mc0 - 1)) mc1) dtb__270); dtb__274])
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_renderReplGeneric (mc0 - 1)) mc1) "(::)") (Vuna_dCore.C_List__x58__x58_ (dtb__270, (Vuna_dCore.C_List__x58__x58_ (dtb__272, Vuna_dCore.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_renderReplGeneric (mc0 - 1)) mc1) "(::)") (Vuna_dCore.C_List__x58__x58_ (dtb__270, dtb__271)))
)
  | _ -> ((((v_renderReplGeneric (mc0 - 1)) mc1) "(::)") (Vuna_dCore.C_List__x58__x58_ (dtb__270, dtb__271)))
)))
  | Vuna_dCore.C_List_Nil -> "[]"
  | _ -> failwith "DT: impossible branch"
))
# 669 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplListTail = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match t with
  | Core_dTerm.C_Term_TCon (dtb__275, dtb__276) -> (if (dtb__275 = v_replListNilName) then (B_dData_dMaybe.C_Maybe_Just ("]")) else (if (dtb__275 = v_replListConsName) then (let nd_uscrut5 = (((v_keptCtorArgs ctors) dtb__275) dtb__276) in (match nd_uscrut5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__277, dtb__278) -> (match dtb__278 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__279, dtb__280) -> (match dtb__280 with
  | Vuna_dCore.C_List_Nil -> (match (((v_renderReplListTail (fuel - 1)) ctors) dtb__279) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (B_dData_dMaybe.C_Maybe_Just ((String.concat "" [", "; (((v_renderReplArg (fuel - 1)) ctors) dtb__277); dtb__281])))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
# 689 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplTuple = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (args : Core_dTerm.t_Term Vuna_dCore.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (match args with
  | Vuna_dCore.C_List_Nil -> "()"
  | _ -> (String.concat "" ["("; (((v_renderReplTupleArgs (fuel - 1)) ctors) args); ")"])
)))
# 698 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplTupleArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (mc2 : Core_dTerm.t_Term Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__282, dtb__283) -> (match dtb__283 with
  | Vuna_dCore.C_List_Nil -> (((v_renderReplArg (mc0 - 1)) mc1) dtb__282)
  | _ -> (String.concat "" [(((v_renderReplArg (mc0 - 1)) mc1) dtb__282); ", "; (((v_renderReplTupleArgs (mc0 - 1)) mc1) dtb__283)])
)
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 704 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplUnary = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (label : string) (args : Core_dTerm.t_Term Vuna_dCore.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (let nd_uscrut4 = args in (match nd_uscrut4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__284, dtb__285) -> (match dtb__285 with
  | Vuna_dCore.C_List_Nil -> (String.concat "" [label; " "; (((v_renderReplArg (fuel - 1)) ctors) dtb__284)])
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) label) args)
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) label) args)
))))
# 713 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplGeneric = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (label : string) (args : Core_dTerm.t_Term Vuna_dCore.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (label ^ (((v_renderReplArgs (fuel - 1)) ctors) args))))
# 717 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (mc2 : Core_dTerm.t_Term Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__286, dtb__287) -> (if (mc0 <= 0) then "" else (String.concat "" [" "; (((v_renderReplArg (mc0 - 1)) mc1) dtb__286); (((v_renderReplArgs (mc0 - 1)) mc1) dtb__287)]))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 725 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplArg = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then "<\229\128\188>" else (if ((v_isReplAtom ctors) t) then (((v_renderReplTerm (fuel - 1)) ctors) t) else (String.concat "" ["("; (((v_renderReplTerm (fuel - 1)) ctors) t); ")"]))))

# 552 "Vuna/Compiler/Elab/Driver.vuna"
let v_showValueRepl = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (((v_renderReplTerm 512) (v_allReplCtors datas)) (((Elab_dMeta.v_zonkTerm ec) 0) ((Core_dEval.v_quote 0) v))))

# 861 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_hasHasFieldDecls = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__288, dtb__289) -> (match dtb__288 with
  | Frontend_dAst.C_Decl_DClass (dtb__290, dtb__291, dtb__292, dtb__293, dtb__294) -> (if (dtb__290 = Base_dIntrinsics.v_hasFieldClassName) then true else (v_hasHasFieldDecls dtb__289))
  | _ -> (v_hasHasFieldDecls dtb__289)
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 869 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_shortRecordMetas = (fun (mc0 : Elab_dRecords.t_RecordMeta Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__295, dtb__296) -> (if ((Elab_dMeta.v_baseNameOf (dtb__295).Elab_dRecords.f_RecordMeta_recordMetaName) = (dtb__295).Elab_dRecords.f_RecordMeta_recordMetaName) then (Vuna_dCore.C_List__x58__x58_ (dtb__295, (v_shortRecordMetas dtb__296))) else (v_shortRecordMetas dtb__296))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 878 "Vuna/Compiler/Elab/Driver.vuna"
let v_hasFieldInstancesOfDecls = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (Elab_dRecords.v_recordHasFieldInstances (v_shortRecordMetas (Elab_dRecords.v_recordsOfDecls decls))))

# 882 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_hasExplicitHasFieldInstance = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__297, dtb__298) -> (match dtb__297 with
  | Frontend_dAst.C_Decl_DInstance (dtb__299, dtb__300, dtb__301, dtb__302) -> (let nd_uscrut8 = dtb__300 in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EFloat (dtb__303, dtb__304) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_EInterp (dtb__305, dtb__306) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_EDo (dtb__307, dtb__308) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__309, dtb__310, dtb__311) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_ERecord (dtb__312, dtb__313, dtb__314) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_EField (dtb__315, dtb__316, dtb__317) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_EIf (dtb__318, dtb__319, dtb__320, dtb__321) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_ECase (dtb__322, dtb__323, dtb__324) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_ELet (dtb__325, dtb__326, dtb__327, dtb__328) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_EPi (dtb__329, dtb__330, dtb__331, dtb__332, dtb__333, dtb__334) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_EApp (dtb__335, dtb__336, dtb__337) -> (match dtb__335 with
  | Frontend_dAst.C_Expr_EVar (dtb__338, dtb__339) -> (if (dtb__338 = Base_dIntrinsics.v_hasFieldClassName) then true else (v_hasExplicitHasFieldInstance dtb__298))
  | _ -> (v_hasExplicitHasFieldInstance dtb__298)
)
  | Frontend_dAst.C_Expr_ELam (dtb__340, dtb__341, dtb__342) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_EStr (dtb__343, dtb__344) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_EInt (dtb__345, dtb__346) -> (v_hasExplicitHasFieldInstance dtb__298)
  | Frontend_dAst.C_Expr_EVar (dtb__347, dtb__348) -> (if (dtb__347 = Base_dIntrinsics.v_hasFieldClassName) then true else (v_hasExplicitHasFieldInstance dtb__298))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (v_hasExplicitHasFieldInstance dtb__298)
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 908 "Vuna/Compiler/Elab/Driver.vuna"
let v_maybeAddHasFieldInstances = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (if (v_hasExplicitHasFieldInstance decls) then decls else (match ((Elab_dMeta.v_globalLookup Base_dIntrinsics.v_hasFieldGetFieldName) globals) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__349) -> ((B_dData_dList.v_append decls) (v_hasFieldInstancesOfDecls decls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (v_hasHasFieldDecls decls) then ((B_dData_dList.v_append decls) (v_hasFieldInstancesOfDecls decls)) else decls)
  | _ -> failwith "DT: impossible branch"
)))

# 1094 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_findDefByName = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__350, dtb__351) -> (if ((Elab_dTypes.v_dtDefName dtb__350) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__350)) else ((v_findDefByName mc0) dtb__351))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1101 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainActionOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__352, dtb__353, dtb__354, dtb__355) -> (match dtb__352 with
  | Core_dTerm.C_Term_TApp (dtb__356, dtb__357, dtb__358, dtb__359) -> (match dtb__356 with
  | Core_dTerm.C_Term_TGlobal (dtb__360) -> (if (dtb__360 = Base_dIntrinsics.v_effTypeName) then { B_dData_dTuple.f_Tuple2_t2_u0 = "eff"; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__353 } else { B_dData_dTuple.f_Tuple2_t2_u0 = "other"; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = "other"; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = "other"; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = "other"; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
))

# 1110 "Vuna/Compiler/Elab/Driver.vuna"
let v_isBuiltinHostLabel = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__361) -> (match dtb__361 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__362, dtb__363) -> (Base_dIntrinsics.v_isBuiltinEffectTag dtb__362)
  | _ -> false
)
  | _ -> false
))

# 1115 "Vuna/Compiler/Elab/Driver.vuna"
let v_builtinHostLabelOf = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__364) -> (match dtb__364 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__365, dtb__366) -> (if (dtb__365 = Base_dIntrinsics.v_effNamedName) then (let nd_uscrut4 = dtb__366 in (match nd_uscrut4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__367, dtb__368) -> (match dtb__368 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__369, dtb__370) -> (B_dData_dMaybe.C_Maybe_Just (dtb__369))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__365, dtb__366)))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1125 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_isBuiltinHostRowValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VCon (dtb__371, dtb__372) -> (if (dtb__371 = Base_dIntrinsics.v_effRowNilCtor) then true else (if (dtb__371 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut3 = dtb__372 in (match nd_uscrut3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__373, dtb__374) -> (match dtb__374 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__375, dtb__376) -> (match (v_builtinHostLabelOf dtb__373) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__377) -> (if (v_isBuiltinHostLabel dtb__377) then (v_isBuiltinHostRowValue dtb__375) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
)) else false))
  | _ -> false
))

# 1141 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainEntryRowCheck = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : Base_dLoc.t_Span) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TApp (dtb__378, dtb__379, dtb__380, dtb__381) -> (match dtb__378 with
  | Core_dTerm.C_Term_TApp (dtb__382, dtb__383, dtb__384, dtb__385) -> (match dtb__382 with
  | Core_dTerm.C_Term_TGlobal (dtb__386) -> (if (dtb__386 = Base_dIntrinsics.v_effTypeName) then (let rowV = ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl mc0)) (Elab_dTypes.v_ecSolsP mc0)) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__383)) in (let named = (((Elab_dTerm_dImpl.v_rowNonDefaultHostEntries 64) mc0) rowV) in (if ((Elab_dTerm_dImpl.v_isNilRowValue mc0) rowV) then (Base_dDiagnostic.C_Check_OkC (0)) else (match named with
  | Vuna_dCore.C_List__x58__x58_ (dtb__387, dtb__388) -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_EntryInstanceNotDefault ((Elab_dTerm_dImpl.v_joinEffectLabels named)))) (Elab_dTerm_dImpl.v_joinEffectLabels named))
  | Vuna_dCore.C_List_Nil -> (if (v_isBuiltinHostRowValue rowV) then (Base_dDiagnostic.C_Check_OkC (0)) else (match (((Elab_dTerm_dImpl.v_rowEffectLabels 64) mc0) rowV) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__389) -> (if (((Vuna_dCore.v__x61__x61_ (B_dData_dList.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_List_ua B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String)) dtb__389) Vuna_dCore.C_List_Nil) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_UnhandledEffects ((Elab_dTerm_dImpl.v_joinEffectLabels dtb__389)))) (Elab_dTerm_dImpl.v_joinEffectLabels dtb__389)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_UnhandledEffects ((Core_dTerm.v_showTerm dtb__383)))) (Core_dTerm.v_showTerm dtb__383))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))) else (Base_dDiagnostic.C_Check_OkC (0)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (0))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (0))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (0))
))

# 1167 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainShowBuiltinTy = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__390) -> (let nd_uscrut2 = dtb__390 in (match nd_uscrut2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__391, dtb__392) -> (match dtb__392 with
  | Vuna_dCore.C_List_Nil -> ((B_dData_dList.v_memName dtb__391) (Vuna_dCore.C_List__x58__x58_ (Base_dIntrinsics.v_intTypeName, (Vuna_dCore.C_List__x58__x58_ (Base_dIntrinsics.v_natTypeName, (Vuna_dCore.C_List__x58__x58_ (Base_dIntrinsics.v_strTypeName, (Vuna_dCore.C_List__x58__x58_ (Base_dIntrinsics.v_boolTypeName, (Vuna_dCore.C_List__x58__x58_ (Base_dIntrinsics.v_floatTypeName, Vuna_dCore.C_List_Nil)))))))))))
  | _ -> false
)
  | _ -> false
))
  | _ -> false
))

# 1176 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainHasParams = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__393, dtb__394, dtb__395, dtb__396, dtb__397) -> true
  | _ -> false
))

# 1182 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainArityErr = (fun (sp : Base_dLoc.t_Span) (ty : Core_dTerm.t_Term) -> (let st = (Core_dTerm.v_showTerm ty) in (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_MainArity (st))) st)))

# 1213 "Vuna/Compiler/Elab/Driver.vuna"
let v_matchedBodies = (fun (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__398) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__398 }, Vuna_dCore.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))) defs))

# 1253 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainShowMissing = (fun (sp : Base_dLoc.t_Span) (tyVal : Core_dTerm.t_Value) -> (let st = (Core_dTerm.v_showTerm ((Core_dEval.v_quote 0) tyVal)) in (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (st))) st)))

# 1363 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictFixRoundLimit = 8

# 1372 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_resolveDictGoalsFixGo = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) (n : int) -> (let ec2 = ((Elab_dDict.v_resolveDictGoals globals) ec) in (if (n <= 0) then ec2 else (if ((Elab_dTypes.v_ecPendingCount ec2) < (Elab_dTypes.v_ecPendingCount ec)) then (((v_resolveDictGoalsFixGo globals) ec2) (n - 1)) else ec2))))

# 1366 "Vuna/Compiler/Elab/Driver.vuna"
let v_resolveDictGoalsFix = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ec : Elab_dTypes.t_Ec) -> (match (Elab_dTypes.v_ecPendingList ec) with
  | Vuna_dCore.C_List_Nil -> ec
  | _ -> (((v_resolveDictGoalsFixGo globals) ec) v_dictFixRoundLimit)
))

# 1419 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_termHasMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__399, dtb__400, dtb__401) -> (if (if ((v_termHasMeta mc0) dtb__399) then true else ((v_termHasMeta mc0) dtb__400)) then true else ((v_termHasMeta mc0) dtb__401))
  | Core_dTerm.C_Term_TBool (dtb__402) -> false
  | Core_dTerm.C_Term_TFloat (dtb__403) -> false
  | Core_dTerm.C_Term_TStr (dtb__404) -> false
  | Core_dTerm.C_Term_TNat (dtb__405) -> false
  | Core_dTerm.C_Term_TInt (dtb__406) -> false
  | Core_dTerm.C_Term_TCase (dtb__407, dtb__408) -> (if ((v_termHasMeta mc0) dtb__407) then true else ((v_anyAltHasMeta mc0) dtb__408))
  | Core_dTerm.C_Term_TRecUpd (dtb__409, dtb__410, dtb__411, dtb__412, dtb__413) -> (if ((v_termHasMeta mc0) dtb__409) then true else ((v_termHasMeta mc0) dtb__413))
  | Core_dTerm.C_Term_TProj (dtb__414, dtb__415, dtb__416, dtb__417, dtb__418) -> ((v_termHasMeta mc0) dtb__414)
  | Core_dTerm.C_Term_TRecord (dtb__419, dtb__420) -> ((v_anyArgHasMeta mc0) dtb__420)
  | Core_dTerm.C_Term_TMk (dtb__421, dtb__422) -> ((v_anyArgHasMeta mc0) dtb__422)
  | Core_dTerm.C_Term_TCon (dtb__423, dtb__424) -> ((v_anyArgHasMeta mc0) dtb__424)
  | Core_dTerm.C_Term_TApp (dtb__425, dtb__426, dtb__427, dtb__428) -> (if ((v_termHasMeta mc0) dtb__425) then true else ((v_termHasMeta mc0) dtb__426))
  | Core_dTerm.C_Term_TLam (dtb__429, dtb__430, dtb__431, dtb__432, dtb__433) -> (let tys = (let nd_uscrut7 = dtb__431 in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__434) -> (match dtb__434 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__435; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__436; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__437 } -> (if ((v_termHasMetaMaybe mc0) dtb__436) then true else ((v_termHasMetaMaybe mc0) dtb__437))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else ((v_termHasMeta mc0) dtb__433)))
  | Core_dTerm.C_Term_TPi (dtb__438, dtb__439, dtb__440, dtb__441, dtb__442) -> (if ((v_termHasMeta mc0) dtb__441) then true else ((v_termHasMeta mc0) dtb__442))
  | Core_dTerm.C_Term_TType (dtb__443) -> false
  | Core_dTerm.C_Term_TGlobal (dtb__444) -> false
  | Core_dTerm.C_Term_TVar (dtb__445, dtb__446, dtb__447) -> false
  | Core_dTerm.C_Term_TMeta (dtb__448) -> (dtb__448 = mc0)
  | _ -> failwith "DT: impossible branch"
))
# 1446 "Vuna/Compiler/Elab/Driver.vuna"
and v_anyArgHasMeta = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__449, dtb__450) -> (match dtb__449 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__451; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__452 } -> (if ((v_termHasMeta mc0) dtb__451) then true else ((v_anyArgHasMeta mc0) dtb__450))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1450 "Vuna/Compiler/Elab/Driver.vuna"
and v_anyAltHasMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__453, dtb__454) -> (if ((v_termHasMeta mc0) (Core_dTerm.v_caseAltBody dtb__453)) then true else ((v_anyAltHasMeta mc0) dtb__454))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1454 "Vuna/Compiler/Elab/Driver.vuna"
and v_termHasMetaMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__455) -> ((v_termHasMeta mc0) dtb__455)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1414 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_findDefWithMeta = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : int) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__456, dtb__457) -> (match dtb__456 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__458; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__459 } -> (if ((v_termHasMeta mc1) dtb__459) then (B_dData_dMaybe.C_Maybe_Just ((String.concat "" [dtb__458; " body="; (Core_dTerm.v_showTerm dtb__459)]))) else ((v_findDefWithMeta dtb__457) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1408 "Vuna/Compiler/Elab/Driver.vuna"
let v_metaOwnerHint = (fun (ec : Elab_dTypes.t_Ec) (m : int) -> (match ((v_findDefWithMeta (Elab_dTypes.v_ecDefs ec)) m) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__460) -> (String.concat "" [" (in `"; dtb__460; "`)"])
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1460 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_termHasAnyMeta = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__461, dtb__462, dtb__463) -> (if (if (v_termHasAnyMeta dtb__461) then true else (v_termHasAnyMeta dtb__462)) then true else (v_termHasAnyMeta dtb__463))
  | Core_dTerm.C_Term_TBool (dtb__464) -> false
  | Core_dTerm.C_Term_TFloat (dtb__465) -> false
  | Core_dTerm.C_Term_TStr (dtb__466) -> false
  | Core_dTerm.C_Term_TNat (dtb__467) -> false
  | Core_dTerm.C_Term_TInt (dtb__468) -> false
  | Core_dTerm.C_Term_TCase (dtb__469, dtb__470) -> (if (v_termHasAnyMeta dtb__469) then true else (v_anyAltHasAnyMeta dtb__470))
  | Core_dTerm.C_Term_TRecUpd (dtb__471, dtb__472, dtb__473, dtb__474, dtb__475) -> (if (v_termHasAnyMeta dtb__471) then true else (v_termHasAnyMeta dtb__475))
  | Core_dTerm.C_Term_TProj (dtb__476, dtb__477, dtb__478, dtb__479, dtb__480) -> (v_termHasAnyMeta dtb__476)
  | Core_dTerm.C_Term_TRecord (dtb__481, dtb__482) -> (v_anyArgHasAnyMeta dtb__482)
  | Core_dTerm.C_Term_TMk (dtb__483, dtb__484) -> (v_anyArgHasAnyMeta dtb__484)
  | Core_dTerm.C_Term_TCon (dtb__485, dtb__486) -> (v_anyArgHasAnyMeta dtb__486)
  | Core_dTerm.C_Term_TApp (dtb__487, dtb__488, dtb__489, dtb__490) -> (if (v_termHasAnyMeta dtb__487) then true else (v_termHasAnyMeta dtb__488))
  | Core_dTerm.C_Term_TLam (dtb__491, dtb__492, dtb__493, dtb__494, dtb__495) -> (let tys = (let nd_uscrut6 = dtb__493 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__496) -> (match dtb__496 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__497; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__498; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__499 } -> (if (v_termHasAnyMetaMaybe dtb__498) then true else (v_termHasAnyMetaMaybe dtb__499))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (v_termHasAnyMeta dtb__495)))
  | Core_dTerm.C_Term_TPi (dtb__500, dtb__501, dtb__502, dtb__503, dtb__504) -> (if (v_termHasAnyMeta dtb__503) then true else (v_termHasAnyMeta dtb__504))
  | Core_dTerm.C_Term_TType (dtb__505) -> false
  | Core_dTerm.C_Term_TGlobal (dtb__506) -> false
  | Core_dTerm.C_Term_TVar (dtb__507, dtb__508, dtb__509) -> false
  | Core_dTerm.C_Term_TMeta (dtb__510) -> true
  | _ -> failwith "DT: impossible branch"
))
# 1487 "Vuna/Compiler/Elab/Driver.vuna"
and v_anyArgHasAnyMeta = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__511, dtb__512) -> (match dtb__511 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__513; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__514 } -> (if (v_termHasAnyMeta dtb__513) then true else (v_anyArgHasAnyMeta dtb__512))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1491 "Vuna/Compiler/Elab/Driver.vuna"
and v_anyAltHasAnyMeta = (fun (mc0 : Core_dTerm.t_CaseAlt Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__515, dtb__516) -> (if (v_termHasAnyMeta (Core_dTerm.v_caseAltBody dtb__515)) then true else (v_anyAltHasAnyMeta dtb__516))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1495 "Vuna/Compiler/Elab/Driver.vuna"
and v_termHasAnyMetaMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__517) -> (v_termHasAnyMeta dtb__517)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 325 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabOneDef = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (name : string) (tyTerm : Core_dTerm.t_Term) (sp : Base_dLoc.t_Span) (ec : Elab_dTypes.t_Ec) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Driver") ("DEF " ^ name)) else 0) in (let startCid = (Elab_dTypes.v_ecNextConstraintId ec) in ((Base_dCheck.v_bind (((Base_dCompilerObs.v_obsDefCheck "vuna.def.elab") name) (fun (_u : int) -> (((((Elab_dClass.v_elabFunDef globals) ec) (((v_clausesOfTbl ec) decls) name)) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) tyTerm)) sp)))) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Driver") ("FUN " ^ name)) else 0) in ((Base_dCompilerObs.v_obsCheck "vuna.elab.post") (fun (_u : int) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__518; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__519 } -> (let solvedDecl = (((v_solveDeclaredDictGoals dtb__519) tyTerm) dtb__518) in (let bodyTerm1 = (B_dData_dTuple_dOps.v_firstOf solvedDecl) in (let ec1b = (B_dData_dTuple_dOps.v_secondOf solvedDecl) in (let lifted = (((((Elab_dClass.v_liftFreeDictGoals name) startCid) ec1b) tyTerm) bodyTerm1) in (match lifted with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__520; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__521; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__522 } -> (let cleanTerm = (if (v_termHasAnyMeta dtb__521) then ((Elab_dDict.v_substDictTerm dtb__522) dtb__521) else dtb__521) in (let ecGlobals = ((Elab_dTypes.v_ecPutGlobalsTbl dtb__522) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) dtb__520) (Elab_dTypes.v_ecGlobalsTbl dtb__522))) in (let ecWithDef = ((Elab_dTypes.v_ecAddDef ecGlobals) { B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = cleanTerm }) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.C_DtDef_DtDef (name, dtb__520, cleanTerm, (B_dData_dMaybe.C_Maybe_Just (sp)))); B_dData_dTuple.f_Tuple2_t2_u1 = ecWithDef })))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 360 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_resumeBodies = (fun (mc0 : bool) (mc1 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc4 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (mc5 : Elab_dTypes.t_Ec) (mc6 : Base_dDiagnostic.t_Diagnostic) -> (if mc0 then ((((((v_elabBodies mc0) mc1) mc2) mc3) mc4) ((Elab_dTypes.v_ecAddError mc5) mc6)) else (Base_dDiagnostic.C_Check_ErrC (mc6))))
# 367 "Vuna/Compiler/Elab/Driver.vuna"
and v_elabBodies = (fun (mc0 : bool) (mc1 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc4 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (mc5 : Elab_dTypes.t_Ec) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__523, dtb__524) -> (match dtb__523 with
  | Frontend_dAst.C_Decl_DFun (dtb__525, dtb__526, dtb__527, dtb__528) -> (match (((Elab_dMeta.v_globalsLookup dtb__525) mc2) mc5) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__528)) (Base_dErrorCatalog_dElab.C_TcError_ExpectedSignature (dtb__525))) dtb__525) with
  | Base_dDiagnostic.C_Check_OkC (dtb__529) -> ((((((v_elabBodies mc0) dtb__524) mc2) mc3) mc4) mc5)
  | Base_dDiagnostic.C_Check_ErrC (dtb__530) -> (((((((v_resumeBodies mc0) dtb__524) mc2) mc3) mc4) mc5) dtb__530)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__531) -> (if ((v_defAlreadyDone dtb__525) mc5) then ((((((v_elabBodies mc0) dtb__524) mc2) mc3) mc4) mc5) else (match ((((((v_elabOneDef (Vuna_dCore.C_List__x58__x58_ (dtb__523, dtb__524))) mc2) dtb__525) dtb__531) (Frontend_dAst.v_nodeRefSpan dtb__528)) mc5) with
  | Base_dDiagnostic.C_Check_OkC (dtb__532) -> (match dtb__532 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__533; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__534 } -> ((((((v_elabBodies mc0) dtb__524) mc2) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__525; B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtDefType dtb__533) }, mc3))) (Vuna_dCore.C_List__x58__x58_ (dtb__533, mc4))) dtb__534)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__535) -> (((((((v_resumeBodies mc0) dtb__524) mc2) mc3) mc4) mc5) dtb__535)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Decl_DAxiom (dtb__536, dtb__537, dtb__538) -> (if ((B_dData_dString.v_startsWith "vuna_seal_") dtb__536) then (let target = (((dtp_substring 10) ((String.length dtb__536) - 10)) dtb__536) in ((((((v_elabBodies mc0) dtb__524) mc2) mc3) mc4) ((Elab_dTypes.v_ecRemoveDefTbl target) mc5))) else (match (((Elab_dMeta.v_globalsLookup dtb__536) mc2) mc5) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__538)) (Base_dErrorCatalog_dElab.C_TcError_ExpectedSignature (dtb__536))) dtb__536) with
  | Base_dDiagnostic.C_Check_OkC (dtb__539) -> ((((((v_elabBodies mc0) dtb__524) mc2) mc3) mc4) mc5)
  | Base_dDiagnostic.C_Check_ErrC (dtb__540) -> (((((((v_resumeBodies mc0) dtb__524) mc2) mc3) mc4) mc5) dtb__540)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__541) -> ((((((v_elabBodies mc0) dtb__524) mc2) mc3) (Vuna_dCore.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtAxiom (dtb__536, dtb__541, (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__538))))), mc4))) mc5)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Decl_DExtern (dtb__542, dtb__543, dtb__544, dtb__545) -> (match (((Elab_dMeta.v_globalsLookup dtb__542) mc2) mc5) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__545)) (Base_dErrorCatalog_dElab.C_TcError_ExpectedSignature (dtb__542))) dtb__542) with
  | Base_dDiagnostic.C_Check_OkC (dtb__546) -> ((((((v_elabBodies mc0) dtb__524) mc2) mc3) mc4) mc5)
  | Base_dDiagnostic.C_Check_ErrC (dtb__547) -> (((((((v_resumeBodies mc0) dtb__524) mc2) mc3) mc4) mc5) dtb__547)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__548) -> (match ((v_checkExternTy (Frontend_dAst.v_nodeRefSpan dtb__545)) dtb__548) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__549) -> (((((((v_resumeBodies mc0) dtb__524) mc2) mc3) mc4) mc5) dtb__549)
  | Base_dDiagnostic.C_Check_OkC (dtb__550) -> ((((((v_elabBodies mc0) dtb__524) mc2) mc3) (Vuna_dCore.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtExtern (dtb__542, dtb__548, dtb__543, (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__545))))), mc4))) mc5)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Decl_DData (dtb__551, dtb__552, dtb__553, dtb__554, dtb__555, dtb__556, dtb__557, dtb__558, dtb__559, dtb__560) -> ((((((v_elabBodies mc0) dtb__524) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DSig (dtb__561, dtb__562, dtb__563, dtb__564) -> ((((((v_elabBodies mc0) dtb__524) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DRecord (dtb__565, dtb__566, dtb__567, dtb__568, dtb__569, dtb__570, dtb__571) -> ((((((v_elabBodies mc0) dtb__524) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DClass (dtb__572, dtb__573, dtb__574, dtb__575, dtb__576) -> ((((((v_elabBodies mc0) dtb__524) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DInstance (dtb__577, dtb__578, dtb__579, dtb__580) -> ((((((v_elabBodies mc0) dtb__524) mc2) mc3) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc4); B_dData_dTuple.f_Tuple2_t2_u1 = mc5 }))
  | _ -> failwith "DT: impossible branch"
))

# 1351 "Vuna/Compiler/Elab/Driver.vuna"
let v_rezonkDefs = (fun (ec : Elab_dTypes.t_Ec) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__581) -> (if (v_termHasAnyMeta dtb__581) then (Elab_dTypes.C_DtDef_DtDef ((Elab_dTypes.v_dtDefName d), (Elab_dTypes.v_dtDefType d), ((Elab_dDict.v_substDictTerm ec) dtb__581), (Elab_dTypes.v_dtDefSpan d))) else d)
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | _ -> failwith "DT: impossible branch"
))) defs))

# 1005 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramCoreWithAux = (fun (recover : bool) (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (records : Elab_dRecords.t_RecordMeta Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.collectsigs") (fun (_u : int) -> (Elab_dMeta.v_collectSigs decls)))) (fun (sigs : (string, Frontend_dAst.t_Expr Vuna_dCore.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 Vuna_dCore.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "collectSigs-done") else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.datas") (fun (_u : int) -> ((((Elab_dData.v_elabDatas ((Elab_dMeta.v_collectDataDecls decls) Vuna_dCore.C_List_Nil)) records) startGlobals) startEc)))) (fun (pd : (Elab_dTypes.t_DtData Vuna_dCore.t_List, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pd with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__582; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__583; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__584 } -> (let ec0b = ((Elab_dTypes.v_ecPutCtorTbl dtb__584) (Elab_dTypes.v_ctorTblOfDatas (Elab_dTypes.v_ecDatas dtb__584))) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "datas-done") else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.classes") (fun (_u : int) -> (((Elab_dClass.v_elabClasses ((Elab_dMeta.v_collectClassDecls decls) Vuna_dCore.C_List_Nil)) dtb__583) ec0b)))) (fun (pt : (Elab_dTypes.t_DtData Vuna_dCore.t_List, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Elab_dTypes.t_DtClass Vuna_dCore.t_List, (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple5) -> (match pt with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__585; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__586; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__587; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__588; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__589 } -> (let globals1 = ((B_dData_dList.v_append dtb__583) dtb__586) in (let datas1 = ((B_dData_dList.v_append dtb__582) dtb__585) in (let classesAll = (Elab_dTypes.v_ecClasses dtb__589) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "classes-done") else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.instheads") (fun (_u : int) -> (((((Elab_dClass.v_checkInstanceHeads ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_Decl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = d; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_declSpan d) })) decls)) ((Elab_dMeta.v_collectInstDecls decls) Vuna_dCore.C_List_Nil)) classesAll) globals1) dtb__589)))) (fun (pih : ((string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pih with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__590; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__591 } -> (let globals2 = ((B_dData_dList.v_append globals1) dtb__590) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "instheads-done") else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.sigs") (fun (_u : int) -> (((v_elabSigs sigs) globals2) dtb__591)))) (fun (p : ((string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__592; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__593 } -> (let ec2b = ((Elab_dTypes.v_ecPutClausesTbl ((Elab_dTypes.v_ecSetGlobalsComplete ((Elab_dTypes.v_ecPutGlobalsTbl dtb__593) (Elab_dMeta.v_globalsTableOf dtb__592))) true)) (v_clausesTblOf decls)) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "sigs-elab-done") else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.defined") (fun (_u : int) -> (((v_checkAllDefined sigs) dtb__592) decls)))) (fun (_u : string Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.bodies") (fun (_u : int) -> ((((((v_elabBodies recover) decls) dtb__592) Vuna_dCore.C_List_Nil) Vuna_dCore.C_List_Nil) ec2b)))) (fun (q : (Elab_dTypes.t_DtDef Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__594; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__595 } -> (let ec3 = ((Base_dCompilerObs.v_obsPure "vuna.elab.dictfix") (fun (_u : int) -> ((v_resolveDictGoalsFix dtb__592) dtb__595))) in (let defs = ((Base_dCompilerObs.v_obsPure "vuna.elab.rezonk") (fun (_u : int) -> ((v_rezonkDefs ec3) dtb__594))) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") (String.concat "" ["bodies-done g="; (string_of_int (B_dData_dList.v_length dtb__592)); " sols="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecSols dtb__595))); " defs="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecDefs dtb__595))); " metas="; (string_of_int (Elab_dTypes.v_ecNext dtb__595)); " dgoals="; (string_of_int (Elab_dTypes.v_ecPendingCount dtb__595)); " datas="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecDatas dtb__595))); " insts="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecInstList dtb__595))); " classes="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecClasses dtb__595))); " counters="; (v_showCounters (Elab_dTypes.v_ecCounters dtb__595))])) else 0) in (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Driver") (if (Elab_dTypes.v_ecInstsAudit dtb__595) then "inst-index=ok" else "inst-index=MISMATCH")) else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.instbodies") (fun (_u : int) -> ((((((Elab_dClass.v_elabInstanceBodies recover) decls) classesAll) datas1) dtb__592) ec3)))) (fun (pi : (Elab_dTypes.t_DtDef Vuna_dCore.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pi with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__596; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__597 } -> (let ec4 = ((Base_dCompilerObs.v_obsPure "vuna.elab.dictfix") (fun (_u : int) -> ((v_resolveDictGoalsFix dtb__592) dtb__597))) in (let instDefs = ((Base_dCompilerObs.v_obsPure "vuna.elab.rezonk") (fun (_u : int) -> ((v_rezonkDefs ec4) dtb__596))) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "instbodies-done") else 0) in (Base_dDiagnostic.C_Check_OkC ({ f_ElabCore_coreDatas = datas1; f_ElabCore_coreEc = ec4; f_ElabCore_coreDefs = defs; f_ElabCore_coreInstDefs = instDefs; f_ElabCore_coreGlobals = dtb__592; f_ElabCore_coreProjSpans = dtb__588 })))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1229 "Vuna/Compiler/Elab/Driver.vuna"
let v_synthMainShowGo = (fun (ec : Elab_dTypes.t_Ec) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) (tyVal : Core_dTerm.t_Value) -> (match ((Elab_dDict.v_findClass Base_dIntrinsics.v_showClassName) (Elab_dTypes.v_ecClasses ec)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_mainShowMissing sp) tyVal)
  | B_dData_dMaybe.C_Maybe_Just (dtb__598) -> (let mname = ((Elab_dPrelude.v_classMethodProjection (dtb__598).Elab_dTypes.f_DtClass_dtClassMethods) "show") in (let dictTy = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__598)), (Vuna_dCore.C_List__x58__x58_ (tyVal, Vuna_dCore.C_List_Nil)))))) in (let nd_uscrut9 = (((((Elab_dDict.v_searchInstanceIn globals) Elab_dTypes.v_emptyCtx) ec) dictTy) sp) in (match nd_uscrut9 with
  | Base_dDiagnostic.C_Check_OkC (dtb__599) -> (match dtb__599 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__600; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__601 } -> (let tyTerm = ((Core_dEval.v_quote 0) tyVal) in (let body = (Core_dTerm.C_Term_TLam ("x", Core_dTerm.C_Rig_Rig1, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (mname)), tyTerm, Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), dtb__600, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)), (Core_dTerm.C_Term_TVar ("x", 0, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })), Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)))) in (let def = (Elab_dTypes.C_DtDef_DtDef (Base_dIntrinsics.v_mainShowDefName, (Core_dTerm.C_Term_TPi ("x", false, Core_dTerm.C_Rig_Rig1, tyTerm, (Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_strTypeName)))), body, (B_dData_dMaybe.C_Maybe_Just (sp)))) in (Base_dDiagnostic.C_Check_OkC (((v_rezonkDefs ec) ((B_dData_dList.v_append defs) (Vuna_dCore.C_List__x58__x58_ (def, Vuna_dCore.C_List_Nil)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__602) -> ((v_mainShowMissing sp) tyVal)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 1222 "Vuna/Compiler/Elab/Driver.vuna"
let v_synthMainShowInner = (fun (ec : Elab_dTypes.t_Ec) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (bodies : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (sp : Base_dLoc.t_Span) (inner : Core_dTerm.t_Term) (_ukind : string) -> (let tyVal = ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) bodies)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) inner)) in (let _utyTerm = ((Core_dEval.v_quote 0) tyVal) in (if (v_mainShowBuiltinTy tyVal) then (Base_dDiagnostic.C_Check_OkC (defs)) else (((((v_synthMainShowGo ec) globals) defs) sp) tyVal)))))

# 1190 "Vuna/Compiler/Elab/Driver.vuna"
let v_synthMainShow = (fun (ec : Elab_dTypes.t_Ec) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match ((v_findDefByName "main") defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (defs))
  | B_dData_dMaybe.C_Maybe_Just (dtb__603) -> (let sp = (match (Elab_dTypes.v_dtDefSpan dtb__603) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__604) -> dtb__604
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
) in (let ty = (Elab_dTypes.v_dtDefType dtb__603) in (let bodies = (v_matchedBodies defs) in (let p = (v_mainActionOf ty) in (let inner = (B_dData_dTuple_dOps.v_secondOf p) in (let kind = (B_dData_dTuple_dOps.v_firstOf p) in (if (v_mainHasParams inner) then ((v_mainArityErr sp) inner) else ((Base_dCheck.v_bind ((((v_mainEntryRowCheck ec) globals) sp) ty)) (fun (_u : int) -> (((((((v_synthMainShowInner ec) globals) defs) bodies) sp) inner) kind))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1500 "Vuna/Compiler/Elab/Driver.vuna"
let v_ctxDepthOf = (fun (g : Elab_dTypes.t_DtGoal) -> (B_dData_dList.v_length (g).Elab_dTypes.f_DtGoal_dtGoalCtx))

# 1503 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_findGoal = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtGoal Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__605, dtb__606) -> (if ((dtb__605).Elab_dTypes.f_DtGoal_dtGoalMeta = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__605)) else ((v_findGoal mc0) dtb__606))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_unsolvedFromRelevantGo = (fun (remaining : int) (stop : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (relevant : int Vuna_dCore.t_List) (goals : Elab_dTypes.t_DtGoal Vuna_dCore.t_List) -> (if (remaining <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let i = (stop - remaining) in (match ((Core_dTerm.v_metaLookup i) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__607) -> (((((v_unsolvedFromRelevantGo (remaining - 1)) stop) sols) relevant) goals)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if ((Elab_dMeta.v_memMetaId i) relevant) then true else (B_dData_dMaybe.v_isJust ((v_findGoal i) goals))) then (B_dData_dMaybe.C_Maybe_Just (i)) else (((((v_unsolvedFromRelevantGo (remaining - 1)) stop) sols) relevant) goals))
  | _ -> failwith "DT: impossible branch"
))))

# 61 "Vuna/Compiler/Elab/Driver.vuna"
let v_unsolvedFromRelevant = (fun (i : int) (stop : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (relevant : int Vuna_dCore.t_List) (goals : Elab_dTypes.t_DtGoal Vuna_dCore.t_List) -> (((((v_unsolvedFromRelevantGo (stop - i)) stop) sols) relevant) goals))

# 54 "Vuna/Compiler/Elab/Driver.vuna"
let v_unsolvedMeta = (fun (ec : Elab_dTypes.t_Ec) -> (((((v_unsolvedFromRelevant 0) (Elab_dTypes.v_ecNext ec)) (Elab_dTypes.v_ecSolTbl ec)) (Elab_dMeta.v_relevantMetas ec)) (Elab_dTypes.v_ecGoals ec)))

# 1532 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_goalSplitsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__608, dtb__609) -> (match dtb__608 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__610; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__611 } -> (let v = ((Core_dEval.v_eval (((Elab_dTypes.v_ctxEnvAt (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__610; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__611 }, dtb__609))) 0) mc3)) (((Core_dTerm.v_shift 0) (mc2 + 1)) dtb__611)) in (match (((Elab_dCase.v_reachableSplitOf mc0) mc3) v) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__612) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__610; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__612 }, ((((v_goalSplitsGo mc0) dtb__609) (mc2 + 1)) mc3)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_goalSplitsGo mc0) dtb__609) (mc2 + 1)) mc3)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1528 "Vuna/Compiler/Elab/Driver.vuna"
let v_goalSplitsOf = (fun (ec : Elab_dTypes.t_Ec) (items : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((((v_goalSplitsGo ec) items) 0) (B_dData_dList.v_length items)))

# 1548 "Vuna/Compiler/Elab/Driver.vuna"
let v_localBindInfoOf = (fun (ec : Elab_dTypes.t_Ec) (b : Elab_dTypes.t_DtLocalBind) -> (let depth = (B_dData_dList.v_length (b).Elab_dTypes.f_DtLocalBind_dtLocalBindCtx) in (let v = ((Core_dEval.v_eval (((Elab_dTypes.v_ctxEnvAt (b).Elab_dTypes.f_DtLocalBind_dtLocalBindCtx) 0) depth)) (((Core_dTerm.v_shift 0) 1) (b).Elab_dTypes.f_DtLocalBind_dtLocalBindType)) in (let v2 = ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v) in { f_DtLocalBindInfo_dtLocalInfoName = (b).Elab_dTypes.f_DtLocalBind_dtLocalBindName; f_DtLocalBindInfo_dtLocalInfoSpan = (b).Elab_dTypes.f_DtLocalBind_dtLocalBindSpan; f_DtLocalBindInfo_dtLocalInfoType = ((Core_dEval.v_showValueAt depth) v2) }))))

# 1562 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtElabInfoEmpty = { f_DtElabInfo_dtElabGoals = Vuna_dCore.C_List_Nil; f_DtElabInfo_dtElabLocals = Vuna_dCore.C_List_Nil }

# 1571 "Vuna/Compiler/Elab/Driver.vuna"
let v_zonkGoal = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) (Core_dTerm.v_solsFromList sols)) Core_dTerm.v_defaultFuel) v))

# 1578 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_ctxEntriesAt = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__613, dtb__614) -> (match dtb__613 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__615; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__616 } -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__615; B_dData_dTuple.f_Tuple2_t2_u1 = ((Core_dEval.v_showValueAt mc2) ((Core_dEval.v_eval (((Elab_dTypes.v_ctxEnvAt (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__615; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__616 }, dtb__614))) 0) mc2)) (((Core_dTerm.v_shift 0) (mc1 + 1)) dtb__616))) }, (((v_ctxEntriesAt dtb__614) (mc1 + 1)) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1575 "Vuna/Compiler/Elab/Driver.vuna"
let v_ctxEntriesOf = (fun (items : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (((v_ctxEntriesAt items) 0) (B_dData_dList.v_length items)))

# 1518 "Vuna/Compiler/Elab/Driver.vuna"
let v_goalInfoOf = (fun (ec : Elab_dTypes.t_Ec) (g : Elab_dTypes.t_DtGoal) -> { f_DtGoalInfo_dtGoalInfoSpan = (g).Elab_dTypes.f_DtGoal_dtGoalSpan; f_DtGoalInfo_dtGoalInfoGoal = ((Core_dEval.v_showValueAt (v_ctxDepthOf g)) ((v_zonkGoal (Elab_dTypes.v_ecSols ec)) (g).Elab_dTypes.f_DtGoal_dtGoalType)); f_DtGoalInfo_dtGoalInfoCtx = (v_ctxEntriesOf (g).Elab_dTypes.f_DtGoal_dtGoalCtx); f_DtGoalInfo_dtGoalInfoName = (g).Elab_dTypes.f_DtGoal_dtGoalName; f_DtGoalInfo_dtGoalInfoSplits = ((v_goalSplitsOf ec) (g).Elab_dTypes.f_DtGoal_dtGoalCtx) })

# 1566 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabInfoOfEc = (fun (ec : Elab_dTypes.t_Ec) -> { f_DtElabInfo_dtElabGoals = ((B_dData_dList.v_map (v_goalInfoOf ec)) (Elab_dTypes.v_ecGoals ec)); f_DtElabInfo_dtElabLocals = ((B_dData_dList.v_map (v_localBindInfoOf ec)) (B_dData_dList.v_reverse (Elab_dTypes.v_ecLocals ec))) })

# 1597 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabOfProgramTolerant = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (Elab_dRecords.v_prepareDecls decls)) (fun (p : (Elab_dRecords.t_RecordMeta Vuna_dCore.t_List, Frontend_dAst.t_Decl Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__617; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__618 } -> ((Base_dCheck.v_bind (Elab_dDerive.v_expandDerivings dtb__618)) (fun (ds2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (((((v_elabProgramCoreWithAux false) ((Elab_dTypes.v_ecSetCollectLocals Elab_dTypes.v_ecEmpty) true)) Elab_dPrelude.v_preludeGlobals) dtb__617) ds2)) (fun (core : t_ElabCore) -> (Base_dDiagnostic.C_Check_OkC ((v_elabInfoOfEc (core).f_ElabCore_coreEc)))))))
  | _ -> failwith "DT: impossible branch"
))))

# 1605 "Vuna/Compiler/Elab/Driver.vuna"
let v_goalsOfProgramTolerant = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (v_elabOfProgramTolerant decls)) (fun (info : t_DtElabInfo) -> (Base_dDiagnostic.C_Check_OkC ((info).f_DtElabInfo_dtElabGoals)))))

# 1613 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabInfoWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (termRecords : Elab_dRecords.t_RecordMeta Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta Vuna_dCore.t_List, Frontend_dAst.t_Decl Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__619; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__620 } -> ((Base_dCheck.v_bind (Elab_dDerive.v_expandDerivings dtb__620)) (fun (ds2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (((((v_elabProgramCoreWithAux false) ((Elab_dTypes.v_ecSetCollectLocals startEc) true)) startGlobals) dtb__619) ds2)) (fun (core : t_ElabCore) -> (Base_dDiagnostic.C_Check_OkC ((v_elabInfoOfEc (core).f_ElabCore_coreEc)))))))
  | _ -> failwith "DT: impossible branch"
))))

# 1647 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_addDatasEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__621, dtb__622) -> ((v_addDatasEc ((Elab_dTypes.v_ecAddData mc0) dtb__621)) dtb__622)
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1651 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_addInstsEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtInst Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__623, dtb__624) -> ((v_addInstsEc ((Elab_dTypes.v_ecAddInst mc0) dtb__623)) dtb__624)
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1655 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_addClassesEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtClass Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__625, dtb__626) -> ((v_addClassesEc ((Elab_dTypes.v_ecAddClass mc0) dtb__625)) dtb__626)
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1633 "Vuna/Compiler/Elab/Driver.vuna"
let v_ecOfProgram = (fun (prog : Elab_dTypes.t_DtProgram) -> (let ec0 = Elab_dTypes.v_ecEmpty in (let ec1 = ((v_addDatasEc ec0) (Elab_dTypes.v_dtProgDatas prog)) in (let ec2 = ((v_addInstsEc ec1) (Elab_dTypes.v_dtProgInsts prog)) in (let ec3 = ((v_addClassesEc ec2) (Elab_dTypes.v_dtProgClasses prog)) in (let ec4 = ((Elab_dTypes.v_ecPutCtorTbl ec3) (Elab_dTypes.v_ctorTblOfDatas (Elab_dTypes.v_dtProgDatas prog))) in (let ec5 = ((Elab_dTypes.v_ecPutSols ec4) (Elab_dTypes.v_dtProgSols prog)) in (let ec5a = ((Elab_dTypes.v_ecPutDepths ec5) (Elab_dTypes.v_dtProgDepths prog)) in (let ec6 = ((Elab_dTypes.v_ecPutNext ec5a) (prog).Elab_dTypes.f_DtProgram_dtProgNext) in (let ec7 = ((Elab_dTypes.v_ecPutGlobalsTbl ec6) (Elab_dMeta.v_globalsTableOf (Elab_dTypes.v_dtProgGlobals prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = ec7; B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtProgGlobals prog) }))))))))))

# 1673 "Vuna/Compiler/Elab/Driver.vuna"
let v_candidateLe = (fun (mc0 : Base_dDiagnostic.t_Candidate) (mc1 : Base_dDiagnostic.t_Candidate) -> (match mc0 with
  | { Base_dDiagnostic.f_Candidate_candidateText = dtb__627; Base_dDiagnostic.f_Candidate_candidateSpan = dtb__628; Base_dDiagnostic.f_Candidate_candidateReason = dtb__629 } -> (match mc1 with
  | { Base_dDiagnostic.f_Candidate_candidateText = dtb__630; Base_dDiagnostic.f_Candidate_candidateSpan = dtb__631; Base_dDiagnostic.f_Candidate_candidateReason = dtb__632 } -> (dtb__627 <= dtb__630)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1670 "Vuna/Compiler/Elab/Driver.vuna"
let v_sortCandidates = (fun (cs : Base_dDiagnostic.t_Candidate Vuna_dCore.t_List) -> ((B_dData_dSort.v_sortBy v_candidateLe) cs))

# 1677 "Vuna/Compiler/Elab/Driver.vuna"
let v_instCandidate = (fun (shown : string) (i : Elab_dTypes.t_DtInst) -> { Base_dDiagnostic.f_Candidate_candidateText = (Elab_dTypes.v_dtInstName i); Base_dDiagnostic.f_Candidate_candidateSpan = (i).Elab_dTypes.f_DtInst_dtInstSpan; Base_dDiagnostic.f_Candidate_candidateReason = (B_dData_dMaybe.C_Maybe_Just ((String.concat "" ["instance head "; (Core_dTerm.v_showTerm (i).Elab_dTypes.f_DtInst_dtInstHead); " does not match goal "; shown]))) })

# 1696 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_takeWhileDictChar = (fun (mc0 : int Vuna_dCore.t_List) (mc1 : int Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__633, dtb__634) -> (if (if (dtb__633 = 32) then true else (dtb__633 = 41)) then (B_dData_dList.v_reverse mc1) else ((v_takeWhileDictChar dtb__634) (Vuna_dCore.C_List__x58__x58_ (dtb__633, mc1))))
  | Vuna_dCore.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1685 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictFamilyOfShown = (fun (s : string) -> (let cs = (Vuna_dCore.dtp_unpack s) in (let body = (match cs with
  | Vuna_dCore.C_List__x58__x58_ (dtb__635, dtb__636) -> (if (dtb__635 = 40) then dtb__636 else cs)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (Vuna_dCore.dtp_pack ((v_takeWhileDictChar body) Vuna_dCore.C_List_Nil)))))

# 1661 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictCandidatesOf = (fun (ec : Elab_dTypes.t_Ec) (shown : string) -> (let fam = (v_dictFamilyOfShown shown) in (let insts = (if (fam = "") then (Elab_dTypes.v_ecInstList ec) else ((Elab_dTypes.v_ecInstsFamily ec) fam)) in (v_sortCandidates ((B_dData_dList.v_map (v_instCandidate shown)) insts)))))

# 1702 "Vuna/Compiler/Elab/Driver.vuna"
let v_withMetaCreated = (fun (ec : Elab_dTypes.t_Ec) (m : int) (d : Base_dDiagnostic.t_Diagnostic) -> (match ((Elab_dMetaSpans.v_metaSpanOf ec) m) with
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | B_dData_dMaybe.C_Maybe_Just (dtb__637) -> ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldSpan ("created", dtb__637))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldNote ("metavariable created here"))) d))
  | _ -> failwith "DT: impossible branch"
))

# 798 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtEvalExprInInfoCore = (fun (prog : Elab_dTypes.t_DtProgram) (expr : Frontend_dAst.t_Expr) -> (match prog with
  | { Elab_dTypes.f_DtProgram_dtProgDatas = dtb__638; Elab_dTypes.f_DtProgram_dtProgDefs = dtb__639; Elab_dTypes.f_DtProgram_dtProgGoals = dtb__640; Elab_dTypes.f_DtProgram_dtProgSols = dtb__641; Elab_dTypes.f_DtProgram_dtProgGlobals = dtb__642; Elab_dTypes.f_DtProgram_dtProgInsts = dtb__643; Elab_dTypes.f_DtProgram_dtProgClasses = dtb__644; Elab_dTypes.f_DtProgram_dtProgNext = dtb__645; Elab_dTypes.f_DtProgram_dtProgDepths = dtb__646; Elab_dTypes.f_DtProgram_dtProgWarnings = dtb__647 } -> (let bodies = (v_defBodyPairs dtb__639) in (let ec0 = { Elab_dTypes.f_Ec_ecNext = dtb__645; Elab_dTypes.f_Ec_ecSols = dtb__641; Elab_dTypes.f_Ec_ecDefsRev = (B_dData_dList.v_reverse bodies); Elab_dTypes.f_Ec_ecDatas = dtb__638; Elab_dTypes.f_Ec_ecDataTbl = (Elab_dTypes.v_dataTblOfDatas dtb__638); Elab_dTypes.f_Ec_ecDepthRuns = Vuna_dCore.C_List_Nil; Elab_dTypes.f_Ec_ecGoals = Vuna_dCore.C_List_Nil; Elab_dTypes.f_Ec_ecLocals = Vuna_dCore.C_List_Nil; Elab_dTypes.f_Ec_ecCollectLocals = false; Elab_dTypes.f_Ec_ecInsts = (Elab_dTypes.v_instStoreOf dtb__643); Elab_dTypes.f_Ec_ecClasses = dtb__644; Elab_dTypes.f_Ec_ecConstraints = Elab_dTypes.v_csEmpty; Elab_dTypes.f_Ec_ecDefTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) bodies); Elab_dTypes.f_Ec_ecGlobalsTbl = (Elab_dMeta.v_globalsTableOf dtb__642); Elab_dTypes.f_Ec_ecSolTbl = (Elab_dTypes.v_solsToTbl dtb__641); Elab_dTypes.f_Ec_ecGlobalsComplete = true; Elab_dTypes.f_Ec_ecClausesTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil); Elab_dTypes.f_Ec_ecCtorTbl = (Elab_dTypes.v_ctorTblOfDatas dtb__638); Elab_dTypes.f_Ec_ecCtorFamily = (Elab_dTypes.v_ctorFamilyOfDatas dtb__638); Elab_dTypes.f_Ec_ecHasLinear = (Elab_dTypes.v_datasHaveLinear dtb__638); Elab_dTypes.f_Ec_ecMetaSpans = Vuna_dCore.C_List_Nil; Elab_dTypes.f_Ec_ecUseSpans = Vuna_dCore.C_List_Nil; Elab_dTypes.f_Ec_ecWarnings = dtb__647; Elab_dTypes.f_Ec_ecCounters = Vuna_dCore.C_List_Nil; Elab_dTypes.f_Ec_ecErrors = Vuna_dCore.C_List_Nil } in ((Base_dCheck.v_bind ((((Elab_dTerm.v_inferE dtb__642) Elab_dTypes.v_emptyCtx) ec0) expr)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__648; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__649; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__650 } -> (let ec2 = ((v_resolveDictGoalsFix dtb__642) dtb__650) in (let _usols2 = (Elab_dTypes.v_ecSols ec2) in (let tyText = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm ec2) 0) ((Core_dEval.v_quote 0) ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) bodies)) (Elab_dTypes.v_ecSolsP ec2)) Core_dTerm.v_defaultFuel) dtb__649)))) in (match (Elab_dDict.v_firstUnsolvedInterpGoal ec2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__651) -> (Obj.magic (match (Elab_dDict.v_firstUnsolvedInterpGoalSpan ec2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__652) -> (Obj.magic (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__652) (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (dtb__651))) dtb__651))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (dtb__651))) dtb__651))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_unsolvedFrom dtb__645) (Elab_dTypes.v_ecNext ec2)) (Elab_dTypes.v_ecSolTbl ec2)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__653) -> (Obj.magic ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> (((v_withMetaCreated ec2) dtb__653) d))) (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dErrorCatalog_dElab.C_TcError_UnsolvedMetavarInfer ((string_of_int dtb__653)))) (string_of_int dtb__653))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Core_dEval.v_normalize (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) bodies)) (Elab_dTypes.v_ecSolsP ec2)) Core_dEval.v_normalizeFuelBound) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__648)) with
  | Core_dTerm.C_Value_VInt (dtb__654) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (string_of_int dtb__654); B_dData_dTuple.f_Tuple2_t2_u1 = tyText }))
  | dtb__655 -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_showValueRepl dtb__638) ec2) dtb__655); B_dData_dTuple.f_Tuple2_t2_u1 = tyText }))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 793 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtEvalExprInInfo = (fun (prog : Elab_dTypes.t_DtProgram) (expr : Frontend_dAst.t_Expr) -> ((v_dtEvalExprInInfoCore prog) expr))

# 787 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtEvalExprIn = (fun (prog : Elab_dTypes.t_DtProgram) (expr : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_dtEvalExprInInfo prog) expr)) (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf p))))))

# 1384 "Vuna/Compiler/Elab/Driver.vuna"
let v_unsolvedMessage = (fun (ec : Elab_dTypes.t_Ec) (m : int) -> (match ((v_findGoal m) (Elab_dTypes.v_ecGoals ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__656) -> (let spot = (if ((dtb__656).Elab_dTypes.f_DtGoal_dtGoalName = "") then "?" else ("?" ^ (dtb__656).Elab_dTypes.f_DtGoal_dtGoalName)) in (let goalTy = ((Core_dEval.v_showValueAt (v_ctxDepthOf dtb__656)) (dtb__656).Elab_dTypes.f_DtGoal_dtGoalType) in (let detail = (String.concat "" [spot; " with goal "; goalTy]) in (((v_withMetaCreated ec) (dtb__656).Elab_dTypes.f_DtGoal_dtGoalMeta) ((Base_dDiagnostic.v_withFallbackSpan (dtb__656).Elab_dTypes.f_DtGoal_dtGoalSpan) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldSpan ("goal", (dtb__656).Elab_dTypes.f_DtGoal_dtGoalSpan))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldNote (("goal: " ^ goalTy)))) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_UnsolvedHole (detail))) (Vuna_dCore.C_Vec__x58__x58_ (detail, Vuna_dCore.C_Vec_Nil))))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let num = (string_of_int m) in (let hint = ((v_metaOwnerHint ec) m) in (((v_withMetaCreated ec) m) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldName (num))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldNote (hint))) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_UnsolvedMetavar (num, hint))) (Vuna_dCore.C_Vec__x58__x58_ (num, (Vuna_dCore.C_Vec__x58__x58_ (hint, Vuna_dCore.C_Vec_Nil))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1260 "Vuna/Compiler/Elab/Driver.vuna"
let v_finishCore = (fun (termAux : Frontend_dAst.t_Decl Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (core : t_ElabCore) -> (let ec4 = (core).f_ElabCore_coreEc in (let datas1 = (core).f_ElabCore_coreDatas in (let defs = (core).f_ElabCore_coreDefs in (let instDefs = (core).f_ElabCore_coreInstDefs in (let globals = (core).f_ElabCore_coreGlobals in (let projSpans = (core).f_ElabCore_coreProjSpans in (match (Elab_dDict.v_firstUnsolvedMemberGoal ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__657) -> (match (Elab_dDict.v_firstUnsolvedMemberGoalSpan ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__658) -> (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__658) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (dtb__657))) dtb__657)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (dtb__657))) dtb__657)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Elab_dDict.v_firstUnsolvedInterpGoal ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__659) -> (match (Elab_dDict.v_firstUnsolvedInterpGoalSpan ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__660) -> (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__660) (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (dtb__659))) dtb__659)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (dtb__659))) dtb__659)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_unsolvedMeta ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__661) -> (match ((Elab_dDict.v_firstUnsolvedDictGoalExhausted globals) ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__662) -> (Base_dDiagnostic.C_Check_ErrC ((((v_withMetaCreated ec4) dtb__661) dtb__662)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Elab_dDict.v_firstUnsolvedDictGoal ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__663) -> (let cands = ((v_dictCandidatesOf ec4) dtb__663) in (let createdOf = (match (Elab_dDict.v_firstUnsolvedDictGoalMeta ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__665) -> ((v_withMetaCreated ec4) dtb__665)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withMetaCreated ec4) dtb__661)
  | _ -> failwith "DT: impossible branch"
) in (match (Elab_dDict.v_firstUnsolvedDictGoalSpan ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__664) -> ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> (createdOf ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldCandidates (cands))) d)))) (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__664) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (dtb__663))) dtb__663))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> (createdOf ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldCandidates (cands))) d)))) ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (dtb__663))) dtb__663))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC (((v_unsolvedMessage ec4) dtb__661)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.extra") (fun (_u : int) -> ((((Elab_dClass.v_extraDefsOf globals) ec4) projSpans) ((B_dData_dList.v_append instDefs) defs))))) (fun (extra : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (let allDefs0 = ((Base_dCompilerObs.v_obsPure "vuna.elab.rezonk") (fun (_u : int) -> ((v_rezonkDefs ec4) ((B_dData_dList.v_append instDefs) ((B_dData_dList.v_append extra) defs))))) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.main.show") (fun (_u : int) -> (((v_synthMainShow ec4) globals) allDefs0)))) (fun (allDefs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (let defsTblOut = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map (fun (x : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName x); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtDefType x) })) allDefs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) in (let globalsOut = ((B_dData_dList.v_map (fun (g : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf g)) defsTblOut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__666) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf g); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__666 }
  | B_dData_dMaybe.C_Maybe_Nothing -> g
  | _ -> failwith "DT: impossible branch"
))) globals) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "extradefs-done") else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.usage") (fun (_u : int) -> ((Elab_dUsage.v_checkProgramUsage ec4) allDefs)))) (fun (ec5 : Elab_dTypes.t_Ec) -> (let termInput = (((Elab_dTermination_dInput.v_elabTermInput datas1) (Elab_dTypes.v_ecClasses ec5)) allDefs) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.term") (fun (_u : int) -> ((((Elab_dTermination.v_checkTerminationGroups (B_dData_dTuple_dOps.v_firstOf termInput)) (B_dData_dTuple_dOps.v_secondOf termInput)) termAux) decls)))) (fun (_u : int) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "termination-done") else 0) in (Base_dDiagnostic.C_Check_OkC ({ Elab_dTypes.f_DtProgram_dtProgDatas = datas1; Elab_dTypes.f_DtProgram_dtProgDefs = allDefs; Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_ecGoals ec5); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_ecSols ec5); Elab_dTypes.f_DtProgram_dtProgGlobals = globalsOut; Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_ecInstList ec5); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_ecClasses ec5); Elab_dTypes.f_DtProgram_dtProgNext = (Elab_dTypes.v_ecNext ec5); Elab_dTypes.f_DtProgram_dtProgDepths = (Elab_dTypes.v_ecDepthRuns ec5); Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_ecWarnings ec5) }))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 933 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramErrors = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (let decls2 = ((v_maybeAddHasFieldInstances Elab_dPrelude.v_preludeGlobals) decls) in ((Base_dCheck.v_bind (Elab_dRecords.v_prepareDecls decls2)) (fun (p : (Elab_dRecords.t_RecordMeta Vuna_dCore.t_List, Frontend_dAst.t_Decl Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__667; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__668 } -> ((Base_dCheck.v_bind (Elab_dDerive.v_expandDerivings dtb__668)) (fun (ds2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (((((v_elabProgramCoreWithAux true) Elab_dTypes.v_ecEmpty) Elab_dPrelude.v_preludeGlobals) dtb__667) ds2)) (fun (core : t_ElabCore) -> (let errs = (B_dData_dList.v_reverse (Elab_dTypes.v_ecErrors (core).f_ElabCore_coreEc)) in (if (Elab_dMeta.v_nonEmpty errs) then (Base_dDiagnostic.C_Check_OkC (errs)) else (match (((v_finishCore Vuna_dCore.C_List_Nil) ds2) core) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__669) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (dtb__669, Vuna_dCore.C_List_Nil))))
  | Base_dDiagnostic.C_Check_OkC (dtb__670) -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 1344 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramGoWithAux = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (records : Elab_dRecords.t_RecordMeta Vuna_dCore.t_List) (termAux : Frontend_dAst.t_Decl Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (((((v_elabProgramCoreWithAux false) startEc) startGlobals) records) decls)) (fun (core : t_ElabCore) -> ((Base_dCompilerObs.v_obsCheck "vuna.elab.tail") (fun (_u : int) -> (((v_finishCore termAux) decls) core))))))

# 969 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramFullWithAux = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (termAux : Frontend_dAst.t_Decl Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (let decls2 = ((v_maybeAddHasFieldInstances startGlobals) decls) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.prepare") (fun (_u : int) -> ((Elab_dRecords.v_prepareDeclsWith termAux) decls2)))) (fun (p : (Elab_dRecords.t_RecordMeta Vuna_dCore.t_List, Frontend_dAst.t_Decl Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__671; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__672 } -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.deriving") (fun (_u : int) -> (Elab_dDerive.v_expandDerivings dtb__672)))) (fun (ds2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.prepare") (fun (_u : int) -> (Elab_dRecords.v_prepareDecls termAux)))) (fun (ap : (Elab_dRecords.t_RecordMeta Vuna_dCore.t_List, Frontend_dAst.t_Decl Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match ap with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__673; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__674 } -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.deriving") (fun (_u : int) -> (Elab_dDerive.v_expandDerivings dtb__674)))) (fun (ads2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (((((v_elabProgramGoWithAux startEc) startGlobals) dtb__671) ads2) ds2)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))

# 963 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramFullWith = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((((v_elabProgramFullWithAux startEc) startGlobals) Vuna_dCore.C_List_Nil) decls))

# 991 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramGoWith = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (records : Elab_dRecords.t_RecordMeta Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (((((v_elabProgramGoWithAux startEc) startGlobals) records) Vuna_dCore.C_List_Nil) decls))

# 919 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramFull = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (let decls2 = ((v_maybeAddHasFieldInstances Elab_dPrelude.v_preludeGlobals) decls) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.prepare") (fun (_u : int) -> (Elab_dRecords.v_prepareDecls decls2)))) (fun (p : (Elab_dRecords.t_RecordMeta Vuna_dCore.t_List, Frontend_dAst.t_Decl Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__675; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__676 } -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.deriving") (fun (_u : int) -> (Elab_dDerive.v_expandDerivings dtb__676)))) (fun (ds2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((((v_elabProgramGoWith Elab_dTypes.v_ecEmpty) Elab_dPrelude.v_preludeGlobals) dtb__675) ds2)))
  | _ -> failwith "DT: impossible branch"
)))))

# 958 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramGo = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((((v_elabProgramGoWith Elab_dTypes.v_ecEmpty) Elab_dPrelude.v_preludeGlobals) Vuna_dCore.C_List_Nil) decls))

# 1584 "Vuna/Compiler/Elab/Driver.vuna"
let v_goalsOfProgram = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (v_elabProgramFull decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let ec = (B_dData_dTuple_dOps.v_firstOf (v_ecOfProgram prog)) in (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_map (v_goalInfoOf ec)) (Elab_dTypes.v_dtProgGoals prog))))))))

# 1623 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgram = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (v_elabProgramFull decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtProgDatas prog); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtProgDefs prog) })))))

# 203 "Vuna/Compiler/Elab/Driver.vuna"
let v_declDictName = (fun (p : t_DeclDictBinder) -> (match p with
  | { f_DeclDictBinder_declDictName = dtb__677; f_DeclDictBinder_declDictLevel = dtb__678; f_DeclDictBinder_declDictDom = dtb__679 } -> dtb__677
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Elab/Driver.vuna"
let v_declDictLevel = (fun (p : t_DeclDictBinder) -> (match p with
  | { f_DeclDictBinder_declDictName = dtb__680; f_DeclDictBinder_declDictLevel = dtb__681; f_DeclDictBinder_declDictDom = dtb__682 } -> dtb__681
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Elab/Driver.vuna"
let v_declDictDom = (fun (p : t_DeclDictBinder) -> (match p with
  | { f_DeclDictBinder_declDictName = dtb__683; f_DeclDictBinder_declDictLevel = dtb__684; f_DeclDictBinder_declDictDom = dtb__685 } -> dtb__685
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictSubstMeta = (fun (p : t_DictSubst) -> (match p with
  | { f_DictSubst_dictSubstMeta = dtb__686; f_DictSubst_dictSubstName = dtb__687; f_DictSubst_dictSubstQ = dtb__688 } -> dtb__686
  | _ -> failwith "DT: impossible branch"
))

# 236 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictSubstName = (fun (p : t_DictSubst) -> (match p with
  | { f_DictSubst_dictSubstMeta = dtb__689; f_DictSubst_dictSubstName = dtb__690; f_DictSubst_dictSubstQ = dtb__691 } -> dtb__690
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictSubstQ = (fun (p : t_DictSubst) -> (match p with
  | { f_DictSubst_dictSubstMeta = dtb__692; f_DictSubst_dictSubstName = dtb__693; f_DictSubst_dictSubstQ = dtb__694 } -> dtb__694
  | _ -> failwith "DT: impossible branch"
))

# 997 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreDatas = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__695; f_ElabCore_coreEc = dtb__696; f_ElabCore_coreDefs = dtb__697; f_ElabCore_coreInstDefs = dtb__698; f_ElabCore_coreGlobals = dtb__699; f_ElabCore_coreProjSpans = dtb__700 } -> dtb__695
  | _ -> failwith "DT: impossible branch"
))

# 998 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreEc = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__701; f_ElabCore_coreEc = dtb__702; f_ElabCore_coreDefs = dtb__703; f_ElabCore_coreInstDefs = dtb__704; f_ElabCore_coreGlobals = dtb__705; f_ElabCore_coreProjSpans = dtb__706 } -> dtb__702
  | _ -> failwith "DT: impossible branch"
))

# 999 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreDefs = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__707; f_ElabCore_coreEc = dtb__708; f_ElabCore_coreDefs = dtb__709; f_ElabCore_coreInstDefs = dtb__710; f_ElabCore_coreGlobals = dtb__711; f_ElabCore_coreProjSpans = dtb__712 } -> dtb__709
  | _ -> failwith "DT: impossible branch"
))

# 1000 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreInstDefs = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__713; f_ElabCore_coreEc = dtb__714; f_ElabCore_coreDefs = dtb__715; f_ElabCore_coreInstDefs = dtb__716; f_ElabCore_coreGlobals = dtb__717; f_ElabCore_coreProjSpans = dtb__718 } -> dtb__716
  | _ -> failwith "DT: impossible branch"
))

# 1001 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreGlobals = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__719; f_ElabCore_coreEc = dtb__720; f_ElabCore_coreDefs = dtb__721; f_ElabCore_coreInstDefs = dtb__722; f_ElabCore_coreGlobals = dtb__723; f_ElabCore_coreProjSpans = dtb__724 } -> dtb__723
  | _ -> failwith "DT: impossible branch"
))

# 1002 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreProjSpans = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__725; f_ElabCore_coreEc = dtb__726; f_ElabCore_coreDefs = dtb__727; f_ElabCore_coreInstDefs = dtb__728; f_ElabCore_coreGlobals = dtb__729; f_ElabCore_coreProjSpans = dtb__730 } -> dtb__730
  | _ -> failwith "DT: impossible branch"
))

# 1509 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoSpan = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__731; f_DtGoalInfo_dtGoalInfoGoal = dtb__732; f_DtGoalInfo_dtGoalInfoCtx = dtb__733; f_DtGoalInfo_dtGoalInfoName = dtb__734; f_DtGoalInfo_dtGoalInfoSplits = dtb__735 } -> dtb__731
  | _ -> failwith "DT: impossible branch"
))

# 1510 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoGoal = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__736; f_DtGoalInfo_dtGoalInfoGoal = dtb__737; f_DtGoalInfo_dtGoalInfoCtx = dtb__738; f_DtGoalInfo_dtGoalInfoName = dtb__739; f_DtGoalInfo_dtGoalInfoSplits = dtb__740 } -> dtb__737
  | _ -> failwith "DT: impossible branch"
))

# 1511 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoCtx = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__741; f_DtGoalInfo_dtGoalInfoGoal = dtb__742; f_DtGoalInfo_dtGoalInfoCtx = dtb__743; f_DtGoalInfo_dtGoalInfoName = dtb__744; f_DtGoalInfo_dtGoalInfoSplits = dtb__745 } -> dtb__743
  | _ -> failwith "DT: impossible branch"
))

# 1512 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoName = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__746; f_DtGoalInfo_dtGoalInfoGoal = dtb__747; f_DtGoalInfo_dtGoalInfoCtx = dtb__748; f_DtGoalInfo_dtGoalInfoName = dtb__749; f_DtGoalInfo_dtGoalInfoSplits = dtb__750 } -> dtb__749
  | _ -> failwith "DT: impossible branch"
))

# 1514 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoSplits = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__751; f_DtGoalInfo_dtGoalInfoGoal = dtb__752; f_DtGoalInfo_dtGoalInfoCtx = dtb__753; f_DtGoalInfo_dtGoalInfoName = dtb__754; f_DtGoalInfo_dtGoalInfoSplits = dtb__755 } -> dtb__755
  | _ -> failwith "DT: impossible branch"
))

# 1542 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtLocalInfoName = (fun (p : t_DtLocalBindInfo) -> (match p with
  | { f_DtLocalBindInfo_dtLocalInfoName = dtb__756; f_DtLocalBindInfo_dtLocalInfoSpan = dtb__757; f_DtLocalBindInfo_dtLocalInfoType = dtb__758 } -> dtb__756
  | _ -> failwith "DT: impossible branch"
))

# 1543 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtLocalInfoSpan = (fun (p : t_DtLocalBindInfo) -> (match p with
  | { f_DtLocalBindInfo_dtLocalInfoName = dtb__759; f_DtLocalBindInfo_dtLocalInfoSpan = dtb__760; f_DtLocalBindInfo_dtLocalInfoType = dtb__761 } -> dtb__760
  | _ -> failwith "DT: impossible branch"
))

# 1544 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtLocalInfoType = (fun (p : t_DtLocalBindInfo) -> (match p with
  | { f_DtLocalBindInfo_dtLocalInfoName = dtb__762; f_DtLocalBindInfo_dtLocalInfoSpan = dtb__763; f_DtLocalBindInfo_dtLocalInfoType = dtb__764 } -> dtb__764
  | _ -> failwith "DT: impossible branch"
))

# 1557 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtElabGoals = (fun (p : t_DtElabInfo) -> (match p with
  | { f_DtElabInfo_dtElabGoals = dtb__765; f_DtElabInfo_dtElabLocals = dtb__766 } -> dtb__765
  | _ -> failwith "DT: impossible branch"
))

# 1558 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtElabLocals = (fun (p : t_DtElabInfo) -> (match p with
  | { f_DtElabInfo_dtElabGoals = dtb__767; f_DtElabInfo_dtElabLocals = dtb__768 } -> dtb__768
  | _ -> failwith "DT: impossible branch"
))
