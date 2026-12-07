open Vuna_runtime
type t_DeclDictBinder = { f_DeclDictBinder_declDictName : string; f_DeclDictBinder_declDictLevel : int; f_DeclDictBinder_declDictDom : Core_dTerm.t_Value }
and t_DictSubst = { f_DictSubst_dictSubstMeta : int; f_DictSubst_dictSubstName : string; f_DictSubst_dictSubstQ : int }
and t_ElabCore = { f_ElabCore_coreDatas : Elab_dTypes.t_DtData Core.t_List; f_ElabCore_coreEc : Elab_dTypes.t_Ec; f_ElabCore_coreDefs : Elab_dTypes.t_DtDef Core.t_List; f_ElabCore_coreInstDefs : Elab_dTypes.t_DtDef Core.t_List; f_ElabCore_coreGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List; f_ElabCore_coreProjSpans : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_DtGoalInfo = { f_DtGoalInfo_dtGoalInfoSpan : Base_dLoc.t_Span; f_DtGoalInfo_dtGoalInfoGoal : string; f_DtGoalInfo_dtGoalInfoCtx : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_DtGoalInfo_dtGoalInfoName : string; f_DtGoalInfo_dtGoalInfoSplits : (string, Elab_dTypes.t_DtSplit) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_DtLocalBindInfo = { f_DtLocalBindInfo_dtLocalInfoName : string; f_DtLocalBindInfo_dtLocalInfoSpan : Base_dLoc.t_Span; f_DtLocalBindInfo_dtLocalInfoType : string }
and t_DtElabInfo = { f_DtElabInfo_dtElabGoals : t_DtGoalInfo Core.t_List; f_DtElabInfo_dtElabLocals : t_DtLocalBindInfo Core.t_List }

# 45 "Vunac/Elab/Driver.vuna"
let rec v_countNames = (fun (mc0 : string Core.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (let cur = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__0) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> dtb__2
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
) in ((v_countNames dtb__1) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__0) (cur + 1)) mc1)))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vunac/Elab/Driver.vuna"
let v_showCounters = (fun (names : string Core.t_List) -> ((B_dData_dString.v_join ",") ((B_dData_dList.v_map (fun (p : (string, int) B_dData_dTuple.t_Tuple2) -> (String.concat "" [((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); "="; ((Core.v_interp (Core.v_Interp_ucb964ee77653e38e_ua Core.v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Int)) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))]))) ((B_dData_dSort.v_sortBy (fun (a : (string, int) B_dData_dTuple.t_Tuple2) (b : (string, int) B_dData_dTuple.t_Tuple2) -> (((Core.v__x60_ B_dData_dString.v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic a))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic b))))) (B_dContainer_dHashMap.v_toList ((v_countNames names) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))))))

# 142 "Vunac/Elab/Driver.vuna"
let rec v_splitMemberCtx = (fun (mc0 : Frontend_dAst.t_Expr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__3, dtb__4) -> (let r = (v_splitMemberCtx dtb__4) in (if (Frontend_dName.v_isMemberConstraintExpr dtb__3) then { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__3, (B_dData_dTuple_dOps.v_firstOf r))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf r) } else { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (dtb__3, (B_dData_dTuple_dOps.v_secondOf r))) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vunac/Elab/Driver.vuna"
let v_memberSugarExpr = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__5, dtb__6, dtb__7) -> (match dtb__5 with
  | Frontend_dAst.C_Expr_EVar (dtb__8, dtb__9) -> (match dtb__6 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> (match dtb__11 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__13 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (match dtb__15 with
  | Core.C_List_Nil -> (if (dtb__8 = Base_dIntrinsics.v_effMemberFamilyName) then (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__8, dtb__9)), (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effNamedName, dtb__7)), (Core.C_List__x58__x58_ (dtb__10, (Core.C_List__x58__x58_ (dtb__12, Core.C_List_Nil)))), dtb__7)), (Core.C_List__x58__x58_ (dtb__14, Core.C_List_Nil)))), dtb__7)) else mc1)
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

# 159 "Vunac/Elab/Driver.vuna"
let rec v_elabMemberConstraintDoms = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Frontend_dAst.t_Expr Core.t_List) (mc4 : Base_dLoc.t_Span) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> ((Base_dCheck.v_bind ((((Elab_dTerm.v_checkType mc0) mc1) mc2) ((v_memberSugarExpr mc2) dtb__16))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__18; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__19; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__20 } -> ((Base_dCheck.v_bind (((((v_elabMemberConstraintDoms mc0) mc1) dtb__20) dtb__17) mc4)) (fun (q : (Core_dTerm.t_Term Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__21; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__22 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__18, dtb__21)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__22 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vunac/Elab/Driver.vuna"
let v_sigMemberName = (fun (k : int) -> ("_member" ^ (string_of_int k)))

# 181 "Vunac/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_prependSigMembers = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term Core.t_List) (mc2 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (Core_dTerm.C_Term_TPi ((v_sigMemberName mc2), true, Core_dTerm.C_Rig_Rig0, dtb__23, (((v_prependSigMembers mc0) dtb__24) (mc2 + 1))))
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vunac/Elab/Driver.vuna"
let rec v_insertSigMembersRev = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term Core.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__25, dtb__26) -> ((((v_insertSigMembersRev (((((Core_dTerm.v_insertImplicitBinder (v_sigMemberName mc2)) mc3) Core_dTerm.C_Rig_Rig0) dtb__25) mc0)) dtb__26) (mc2 - 1)) mc3)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vunac/Elab/Driver.vuna"
let v_insertSigMembers = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term Core.t_List) (mc2 : int) -> (match mc1 with
  | Core.C_List_Nil -> mc0
  | _ -> (if (mc2 <= 0) then (((v_prependSigMembers mc0) mc1) 0) else ((((v_insertSigMembersRev mc0) mc1) ((B_dData_dList.v_length mc1) - 1)) (mc2 - 1)))
))

# 116 "Vunac/Elab/Driver.vuna"
let v_elabSigDictBinders = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Term) (mc3 : Frontend_dAst.t_Expr Core.t_List) (mc4 : Base_dLoc.t_Span) -> (match mc3 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> (let split = (v_splitMemberCtx mc3) in (let memberExprs = (B_dData_dTuple_dOps.v_firstOf split) in (let otherExprs = (B_dData_dTuple_dOps.v_secondOf split) in (let leadCtx = (Elab_dMeta.v_leadingImplicitCtx mc2) in ((Base_dCheck.v_bind ((Elab_dSig.v_constraintPartsOf mc4) otherExprs)) (fun (parts : (string, Frontend_dAst.t_Expr Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((Base_dCheck.v_bind ((((((Elab_dClass.v_elabConstraintDomains (Elab_dTypes.v_ecClasses mc1)) mc0) leadCtx) parts) mc4) mc1)) (fun (q : (Core_dTerm.t_Term Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind (((((v_elabMemberConstraintDoms mc0) leadCtx) (B_dData_dTuple_dOps.v_secondOf q)) memberExprs) mc4)) (fun (m : (Core_dTerm.t_Term Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (let doms = (B_dData_dTuple_dOps.v_firstOf q) in (let _uec1 = (B_dData_dTuple_dOps.v_secondOf q) in (let memberDoms = (B_dData_dTuple_dOps.v_firstOf m) in (let ec2 = (B_dData_dTuple_dOps.v_secondOf m) in (let ty1 = (((Elab_dMeta.v_insertSigDicts mc2) doms) (Elab_dMeta.v_leadingImplicitCount mc2)) in (let ty2 = (((v_insertSigMembers ty1) memberDoms) (Elab_dMeta.v_leadingImplicitCount ty1)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ty2; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))))))))))))))))
))

# 92 "Vunac/Elab/Driver.vuna"
let rec v_elabSigsGo = (fun (mc0 : (string, Frontend_dAst.t_Expr Core.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 Core.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Elab_dTypes.t_Ec) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__27, dtb__28) -> (match dtb__27 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__29; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__30; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__31; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__32 } -> ((Base_dCheck.v_bind ((((Elab_dTerm.v_checkType mc1) Elab_dTypes.v_emptyCtx) mc2) dtb__31)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__33; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__34; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__35 } -> ((Base_dCheck.v_bind (((((v_elabSigDictBinders mc1) dtb__35) dtb__33) dtb__30) dtb__32)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__36; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__37 } -> (let sigTy0 = (((Elab_dMeta.v_zonkTerm dtb__37) 0) dtb__36) in ((((v_elabSigsGo dtb__28) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__29; B_dData_dTuple.f_Tuple2_t2_u1 = sigTy0 }, mc1))) ((Elab_dTypes.v_ecPutGlobalsTbl dtb__37) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__29) sigTy0) (Elab_dTypes.v_ecGlobalsTbl dtb__37)))) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__29; B_dData_dTuple.f_Tuple2_t2_u1 = sigTy0 }, mc3))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append mc1) (B_dData_dList.v_reverse mc3)); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vunac/Elab/Driver.vuna"
let v_elabSigs = (fun (sigs : (string, Frontend_dAst.t_Expr Core.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 Core.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) -> ((((v_elabSigsGo sigs) globals) ((Elab_dTypes.v_ecSetGlobalsComplete ((Elab_dTypes.v_ecPutGlobalsTbl ec) (Elab_dMeta.v_globalsTableOf globals))) true)) Core.C_List_Nil))

# 213 "Vunac/Elab/Driver.vuna"
let rec v_declaredDictBindersGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Core_dTerm.t_Term) (mc3 : t_DeclDictBinder Core.t_List) -> (match mc2 with
  | Core_dTerm.C_Term_TPi (dtb__38, dtb__39, dtb__40, dtb__41, dtb__42) -> (if dtb__39 then (let domVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc1)) dtb__41) in (let acc2 = (if ((Elab_dDict.v_isDictDomain mc0) domVal) then (Core.C_List__x58__x58_ ({ f_DeclDictBinder_declDictName = dtb__38; f_DeclDictBinder_declDictLevel = (Elab_dTypes.v_ctxDepth mc1); f_DeclDictBinder_declDictDom = domVal }, mc3)) else mc3) in ((((v_declaredDictBindersGo mc0) (((Elab_dTypes.v_ctxBindValue dtb__38) domVal) mc1)) dtb__42) acc2))) else (B_dData_dList.v_reverse mc3))
  | _ -> (B_dData_dList.v_reverse mc3)
))

# 210 "Vunac/Elab/Driver.vuna"
let v_declaredDictBinders = (fun (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Term) -> ((((v_declaredDictBindersGo ec) Elab_dTypes.v_emptyCtx) ty) Core.C_List_Nil))

# 271 "Vunac/Elab/Driver.vuna"
let v_dictDomMatches = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) 0) ((Elab_dTypes.v_forceVal ec) a)) ((Elab_dTypes.v_forceVal ec) b)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__43) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__44) -> false
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vunac/Elab/Driver.vuna"
let rec v_firstMatchDictBinder = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : t_DeclDictBinder Core.t_List) (mc2 : Core_dTerm.t_Value) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__45, dtb__46) -> (if (((v_dictDomMatches mc0) (dtb__45).f_DeclDictBinder_declDictDom) mc2) then (B_dData_dMaybe.C_Maybe_Just (dtb__45)) else (((v_firstMatchDictBinder mc0) dtb__46) mc2))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 241 "Vunac/Elab/Driver.vuna"
let rec v_solveDeclaredDictGoalsGo = (fun (ec : Elab_dTypes.t_Ec) (binders : t_DeclDictBinder Core.t_List) (goals : Elab_dTypes.t_Constraint Core.t_List) (kept : Elab_dTypes.t_Constraint Core.t_List) (acc : t_DictSubst Core.t_List) -> (let nd_uscrut5 = goals in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__47, dtb__48) -> (match dtb__47 with
  | { Elab_dTypes.f_Constraint_conId = dtb__49; Elab_dTypes.f_Constraint_conKind = dtb__50; Elab_dTypes.f_Constraint_conMeta = dtb__51; Elab_dTypes.f_Constraint_conDom = dtb__52; Elab_dTypes.f_Constraint_conSpan = dtb__53; Elab_dTypes.f_Constraint_conDepth = dtb__54 } -> (match ((Core_dTerm.v_metaLookup dtb__51) (Elab_dTypes.v_ecSolTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> (((((v_solveDeclaredDictGoalsGo ec) binders) dtb__48) (Core.C_List__x58__x58_ (dtb__47, kept))) acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_firstMatchDictBinder ec) binders) dtb__52) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_solveDeclaredDictGoalsGo ec) binders) dtb__48) (Core.C_List__x58__x58_ (dtb__47, kept))) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> (let q = ((dtb__56).f_DeclDictBinder_declDictLevel + 1) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) ((dtb__56).f_DeclDictBinder_declDictLevel + 1)) dtb__51) Core.C_List_Nil) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ((dtb__56).f_DeclDictBinder_declDictName, (dtb__56).f_DeclDictBinder_declDictLevel, Core.C_List_Nil))))) with
  | Base_dDiagnostic.C_Check_OkC (dtb__57) -> (((((v_solveDeclaredDictGoalsGo ((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__57))) binders) dtb__48) kept) (Core.C_List__x58__x58_ ({ f_DictSubst_dictSubstMeta = dtb__51; f_DictSubst_dictSubstName = (dtb__56).f_DeclDictBinder_declDictName; f_DictSubst_dictSubstQ = q }, acc)))
  | Base_dDiagnostic.C_Check_ErrC (dtb__58) -> (((((v_solveDeclaredDictGoalsGo ec) binders) dtb__48) (Core.C_List__x58__x58_ (dtb__47, kept))) acc)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dTypes.v_ecPutPending ec) (B_dData_dList.v_reverse kept)) }
  | _ -> failwith "DT: impossible branch"
)))

# 277 "Vunac/Elab/Driver.vuna"
let rec v_applyDeclaredDictSubsts = (fun (mc0 : t_DictSubst Core.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__59, dtb__60) -> ((v_applyDeclaredDictSubsts dtb__60) ((((Core_dTerm.v_substMetaVar (dtb__59).f_DictSubst_dictSubstMeta) (dtb__59).f_DictSubst_dictSubstName) (dtb__59).f_DictSubst_dictSubstQ) mc1))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vunac/Elab/Driver.vuna"
let v_solveDeclaredDictGoals = (fun (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Term) (body : Core_dTerm.t_Term) -> (match (Elab_dTypes.v_ecPendingList ec) with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = ec }
  | _ -> (match ((v_declaredDictBinders ec) ty) with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = ec }
  | dtb__61 -> (let solved = (((((v_solveDeclaredDictGoalsGo ec) dtb__61) (Elab_dTypes.v_ecPendingList ec)) Core.C_List_Nil) Core.C_List_Nil) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyDeclaredDictSubsts (B_dData_dTuple_dOps.v_firstOf solved)) body); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf solved) })
)
))

# 287 "Vunac/Elab/Driver.vuna"
let rec v_clausesTblGo = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) (mc1 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__62, dtb__63) -> (match dtb__62 with
  | Frontend_dAst.C_Decl_DFun (dtb__64, dtb__65, dtb__66, dtb__67) -> (let cur = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__64) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> dtb__68
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in ((v_clausesTblGo dtb__63) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__64) ((B_dData_dList.v_append cur) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 }, Core.C_List_Nil)))) mc1)))
  | _ -> ((v_clausesTblGo dtb__63) mc1)
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 284 "Vunac/Elab/Driver.vuna"
let v_clausesTblOf = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> ((v_clausesTblGo decls) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 300 "Vunac/Elab/Driver.vuna"
let v_clausesOfTbl = (fun (ec : Elab_dTypes.t_Ec) (decls : Frontend_dAst.t_Decl Core.t_List) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (ec).Elab_dTypes.f_Ec_ecClausesTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> dtb__69
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dAst.v_clausesFor decls) name)
  | _ -> failwith "DT: impossible branch"
))

# 306 "Vunac/Elab/Driver.vuna"
let v_defAlreadyDone = (fun (name : string) (ec : Elab_dTypes.t_Ec) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (Elab_dTypes.v_ecDefTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vunac/Elab/Driver.vuna"
let v_defBodyPair = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__71 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 313 "Vunac/Elab/Driver.vuna"
let v_defBodyPairs = (fun (defs : Elab_dTypes.t_DtDef Core.t_List) -> ((B_dData_dList.v_mapMaybe v_defBodyPair) defs))

# 418 "Vunac/Elab/Driver.vuna"
let rec v_checkAllDefinedGo = (fun (mc0 : (string, Frontend_dAst.t_Expr Core.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 Core.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, Base_dLoc.t_Span) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__72, dtb__73) -> (match dtb__72 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__74; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__75; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__76; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__77 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__74) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__78) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__74) mc2) then (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__78) (Base_dErrorCatalog_dElab.C_TcError_AxiomWithDefinition (dtb__74))) dtb__74) else ((((v_checkAllDefinedGo dtb__73) mc1) mc2) mc3))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__74) mc2) then (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__74) mc1) then ((((v_checkAllDefinedGo dtb__73) mc1) mc2) mc3) else (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan dtb__77) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_SignatureNoDef (dtb__74))) (((dtp_arrayInsertAt [||]) 0) dtb__74)))))) else (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan dtb__77) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_SignatureNoDef (dtb__74))) (((dtp_arrayInsertAt [||]) 0) dtb__74))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vunac/Elab/Driver.vuna"
let v_funNamesTbl = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> (B_dContainer_dHashMap.v_ofNames (Elab_dTermination.v_dfunNames decls)))

# 445 "Vunac/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_axiomSpanPairs = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__79, dtb__80) -> (match dtb__79 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__81, dtb__82, dtb__83) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__81; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__83) }, (v_axiomSpanPairs dtb__80)))
  | Frontend_dAst.C_Decl_DData (dtb__84, dtb__85, dtb__86, dtb__87, dtb__88, dtb__89, dtb__90, dtb__91, dtb__92, dtb__93) -> (v_axiomSpanPairs dtb__80)
  | Frontend_dAst.C_Decl_DSig (dtb__94, dtb__95, dtb__96, dtb__97) -> (v_axiomSpanPairs dtb__80)
  | Frontend_dAst.C_Decl_DFun (dtb__98, dtb__99, dtb__100, dtb__101) -> (v_axiomSpanPairs dtb__80)
  | Frontend_dAst.C_Decl_DRecord (dtb__102, dtb__103, dtb__104, dtb__105, dtb__106, dtb__107, dtb__108) -> (v_axiomSpanPairs dtb__80)
  | Frontend_dAst.C_Decl_DClass (dtb__109, dtb__110, dtb__111, dtb__112, dtb__113) -> (v_axiomSpanPairs dtb__80)
  | Frontend_dAst.C_Decl_DInstance (dtb__114, dtb__115, dtb__116, dtb__117) -> (v_axiomSpanPairs dtb__80)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 442 "Vunac/Elab/Driver.vuna"
let v_axiomSpansTbl = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (v_axiomSpanPairs decls)))

# 410 "Vunac/Elab/Driver.vuna"
let v_checkAllDefined = (fun (sigs : (string, Frontend_dAst.t_Expr Core.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 Core.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) -> ((((v_checkAllDefinedGo sigs) (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) globals))) (v_funNamesTbl decls)) (v_axiomSpansTbl decls)))

# 457 "Vunac/Elab/Driver.vuna"
let rec v_hasFunClause = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
  | Frontend_dAst.C_Decl_DFun (dtb__120, dtb__121, dtb__122, dtb__123) -> (if (dtb__120 = mc0) then true else ((v_hasFunClause mc0) dtb__119))
  | _ -> ((v_hasFunClause mc0) dtb__119)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 465 "Vunac/Elab/Driver.vuna"
let rec v_axiomSpanOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__124, dtb__125) -> (match dtb__124 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__126, dtb__127, dtb__128) -> (if (dtb__126 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__128))) else ((v_axiomSpanOf mc0) dtb__125))
  | Frontend_dAst.C_Decl_DData (dtb__129, dtb__130, dtb__131, dtb__132, dtb__133, dtb__134, dtb__135, dtb__136, dtb__137, dtb__138) -> ((v_axiomSpanOf mc0) dtb__125)
  | Frontend_dAst.C_Decl_DSig (dtb__139, dtb__140, dtb__141, dtb__142) -> ((v_axiomSpanOf mc0) dtb__125)
  | Frontend_dAst.C_Decl_DFun (dtb__143, dtb__144, dtb__145, dtb__146) -> ((v_axiomSpanOf mc0) dtb__125)
  | Frontend_dAst.C_Decl_DRecord (dtb__147, dtb__148, dtb__149, dtb__150, dtb__151, dtb__152, dtb__153) -> ((v_axiomSpanOf mc0) dtb__125)
  | Frontend_dAst.C_Decl_DClass (dtb__154, dtb__155, dtb__156, dtb__157, dtb__158) -> ((v_axiomSpanOf mc0) dtb__125)
  | Frontend_dAst.C_Decl_DInstance (dtb__159, dtb__160, dtb__161, dtb__162) -> ((v_axiomSpanOf mc0) dtb__125)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 495 "Vunac/Elab/Driver.vuna"
let rec v_allReplCtors = (fun (mc0 : Elab_dTypes.t_DtData Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__163, dtb__164) -> ((B_dData_dList.v_append (Elab_dTypes.v_dtDataCtors dtb__163)) (v_allReplCtors dtb__164))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 537 "Vunac/Elab/Driver.vuna"
let v_replShortName = (fun (g : string) -> (Base_dLoc.v_lastSeg g))

# 547 "Vunac/Elab/Driver.vuna"
let v_appendLastTerm = (fun (xs : Core_dTerm.t_Term Core.t_List) (x : Core_dTerm.t_Term) -> ((B_dData_dList.v_append xs) (Core.C_List__x58__x58_ (x, Core.C_List_Nil))))

# 540 "Vunac/Elab/Driver.vuna"
let rec v_spineOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__165, dtb__166, dtb__167, dtb__168) -> (match (v_spineOf dtb__165) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__169; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__170 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__169; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_appendLastTerm dtb__170) dtb__166) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp (dtb__165, dtb__166, dtb__167, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
))

# 551 "Vunac/Elab/Driver.vuna"
let v_replNatZeroName = Base_dIntrinsics.v_natZeroCtor

# 555 "Vunac/Elab/Driver.vuna"
let v_replNatSuccName = Base_dIntrinsics.v_natSuccCtor

# 698 "Vunac/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_zipKeptArgs = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__171, dtb__172) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__173, dtb__174) -> (match dtb__173 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__175; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__176 } -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf dtb__171)) then ((v_zipKeptArgs dtb__172) dtb__174) else (Core.C_List__x58__x58_ (dtb__175, ((v_zipKeptArgs dtb__172) dtb__174))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 692 "Vunac/Elab/Driver.vuna"
let v_keptCtorArgs = (fun (ctors : Elab_dTypes.t_DtCtor Core.t_List) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match ((Elab_dMeta.v_findCtorIn c) ctors) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) args)
  | B_dData_dMaybe.C_Maybe_Just (dtb__177) -> ((v_zipKeptArgs (Elab_dTypes.v_dtCtorTelescope dtb__177)) args)
  | _ -> failwith "DT: impossible branch"
))

# 558 "Vunac/Elab/Driver.vuna"
let rec v_replNatValue = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Core.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match t with
  | Core_dTerm.C_Term_TCon (dtb__178, dtb__179) -> (if (dtb__178 = v_replNatZeroName) then (B_dData_dMaybe.C_Maybe_Just (0)) else (if (dtb__178 = v_replNatSuccName) then (let nd_uscrut5 = (((v_keptCtorArgs ctors) dtb__178) dtb__179) in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__180, dtb__181) -> (match dtb__181 with
  | Core.C_List_Nil -> (match (((v_replNatValue (fuel - 1)) ctors) dtb__180) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__182 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 705 "Vunac/Elab/Driver.vuna"
let v_replListNilName = Base_dIntrinsics.v_listNilCtor

# 709 "Vunac/Elab/Driver.vuna"
let v_replListConsName = Base_dIntrinsics.v_listConsCtor

# 713 "Vunac/Elab/Driver.vuna"
let v_isReplTupleCtor = (fun (c : string) -> (match (Base_dTupleArity.v_tupleArityOfFamily c) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__183) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 720 "Vunac/Elab/Driver.vuna"
let v_replJustName = "Base.Data.Maybe.Maybe.Just"

# 724 "Vunac/Elab/Driver.vuna"
let v_replNothingName = "Base.Data.Maybe.Maybe.Nothing"

# 674 "Vunac/Elab/Driver.vuna"
let v_isReplAtom = (fun (mc0 : Elab_dTypes.t_DtCtor Core.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TCon (dtb__184, dtb__185) -> (if (if (if (dtb__184 = v_replListNilName) then true else (v_isReplTupleCtor dtb__184)) then true else (dtb__184 = v_replNothingName)) then true else ((B_dData_dList.v_length (((v_keptCtorArgs mc0) dtb__184) dtb__185)) = 0))
  | Core_dTerm.C_Term_TMeta (dtb__186) -> true
  | Core_dTerm.C_Term_TType (dtb__187) -> true
  | Core_dTerm.C_Term_TGlobal (dtb__188) -> true
  | Core_dTerm.C_Term_TVar (dtb__189, dtb__190, dtb__191) -> true
  | Core_dTerm.C_Term_TBool (dtb__192) -> true
  | Core_dTerm.C_Term_TFloat (dtb__193) -> true
  | Core_dTerm.C_Term_TStr (dtb__194) -> true
  | Core_dTerm.C_Term_TNat (dtb__195) -> true
  | Core_dTerm.C_Term_TInt (dtb__196) -> true
  | _ -> false
))

# 499 "Vunac/Elab/Driver.vuna"
let rec v_renderReplTerm = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Core.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Core_dTerm.v_showTerm t) else (match t with
  | Core_dTerm.C_Term_TCon (dtb__197, dtb__198) -> ((((v_renderReplCtor (fuel - 1)) ctors) dtb__197) dtb__198)
  | Core_dTerm.C_Term_TLam (dtb__199, dtb__200, dtb__201, dtb__202, dtb__203) -> "<\229\135\189\230\149\176>"
  | Core_dTerm.C_Term_TMeta (dtb__204) -> "_"
  | Core_dTerm.C_Term_TGlobal (dtb__205) -> (v_replShortName dtb__205)
  | Core_dTerm.C_Term_TApp (dtb__206, dtb__207, dtb__208, dtb__209) -> (((v_renderReplApp (fuel - 1)) ctors) (Core_dTerm.C_Term_TApp (dtb__206, dtb__207, dtb__208, Base_dLoc.v_spanEmpty)))
  | Core_dTerm.C_Term_TVar (dtb__210, dtb__211, dtb__212) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TType (dtb__213) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TPi (dtb__214, dtb__215, dtb__216, dtb__217, dtb__218) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TMk (dtb__219, dtb__220) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TCase (dtb__221, dtb__222) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TProj (dtb__223, dtb__224, dtb__225, dtb__226, dtb__227) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TRecUpd (dtb__228, dtb__229, dtb__230, dtb__231, dtb__232) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TInt (dtb__233) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TNat (dtb__234) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TStr (dtb__235) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TBool (dtb__236) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TIf (dtb__237, dtb__238, dtb__239) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TFloat (dtb__240) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TRecord (dtb__241, dtb__242) -> (Core_dTerm.v_showTerm t)
  | _ -> failwith "DT: impossible branch"
)))
# 526 "Vunac/Elab/Driver.vuna"
and v_renderReplApp = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Core.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Core_dTerm.v_showTerm t) else (match (v_spineOf t) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__243; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__244 } -> (match dtb__243 with
  | Core_dTerm.C_Term_TGlobal (dtb__245) -> ((v_replShortName dtb__245) ^ (((v_renderReplArgs (fuel - 1)) ctors) dtb__244))
  | _ -> (Core_dTerm.v_showTerm t)
)
  | _ -> failwith "DT: impossible branch"
)))
# 578 "Vunac/Elab/Driver.vuna"
and v_renderReplCtor = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Core.t_List) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (let kept = (((v_keptCtorArgs ctors) c) args) in (if (c = v_replNatZeroName) then "0" else (if (c = v_replNatSuccName) then (let nd_uscrut5 = kept in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__246, dtb__247) -> (match dtb__247 with
  | Core.C_List_Nil -> (match (((v_replNatValue (fuel - 1)) ctors) dtb__246) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> (string_of_int (dtb__248 + 1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Succ") kept)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Succ") kept)
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Succ") kept)
)) else (if (c = v_replListNilName) then "[]" else (if (c = v_replListConsName) then (((v_renderReplList (fuel - 1)) ctors) kept) else (if (v_isReplTupleCtor c) then (((v_renderReplTuple (fuel - 1)) ctors) kept) else (if (c = v_replJustName) then ((((v_renderReplUnary (fuel - 1)) ctors) "Just") kept) else (if (c = v_replNothingName) then "Nothing" else ((((v_renderReplGeneric (fuel - 1)) ctors) (v_replShortName c)) kept)))))))))))
# 596 "Vunac/Elab/Driver.vuna"
and v_renderReplList = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtCtor Core.t_List) (mc2 : Core_dTerm.t_Term Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__249, dtb__250) -> (if (mc0 <= 0) then "[]" else (let nd_uscrut6 = dtb__250 in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__251, dtb__252) -> (match dtb__252 with
  | Core.C_List_Nil -> (match (((v_renderReplListTail (mc0 - 1)) mc1) dtb__251) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__253) -> (String.concat "" ["["; (((v_renderReplArg (mc0 - 1)) mc1) dtb__249); dtb__253])
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_renderReplGeneric (mc0 - 1)) mc1) "(::)") (Core.C_List__x58__x58_ (dtb__249, (Core.C_List__x58__x58_ (dtb__251, Core.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_renderReplGeneric (mc0 - 1)) mc1) "(::)") (Core.C_List__x58__x58_ (dtb__249, dtb__250)))
)
  | _ -> ((((v_renderReplGeneric (mc0 - 1)) mc1) "(::)") (Core.C_List__x58__x58_ (dtb__249, dtb__250)))
)))
  | Core.C_List_Nil -> "[]"
  | _ -> failwith "DT: impossible branch"
))
# 609 "Vunac/Elab/Driver.vuna"
and v_renderReplListTail = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Core.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match t with
  | Core_dTerm.C_Term_TCon (dtb__254, dtb__255) -> (if (dtb__254 = v_replListNilName) then (B_dData_dMaybe.C_Maybe_Just ("]")) else (if (dtb__254 = v_replListConsName) then (let nd_uscrut5 = (((v_keptCtorArgs ctors) dtb__254) dtb__255) in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__256, dtb__257) -> (match dtb__257 with
  | Core.C_List__x58__x58_ (dtb__258, dtb__259) -> (match dtb__259 with
  | Core.C_List_Nil -> (match (((v_renderReplListTail (fuel - 1)) ctors) dtb__258) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__260) -> (B_dData_dMaybe.C_Maybe_Just ((String.concat "" [", "; (((v_renderReplArg (fuel - 1)) ctors) dtb__256); dtb__260])))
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
# 629 "Vunac/Elab/Driver.vuna"
and v_renderReplTuple = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Core.t_List) (args : Core_dTerm.t_Term Core.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (match args with
  | Core.C_List_Nil -> "()"
  | _ -> (String.concat "" ["("; (((v_renderReplTupleArgs (fuel - 1)) ctors) args); ")"])
)))
# 638 "Vunac/Elab/Driver.vuna"
and v_renderReplTupleArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtCtor Core.t_List) (mc2 : Core_dTerm.t_Term Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__261, dtb__262) -> (match dtb__262 with
  | Core.C_List_Nil -> (((v_renderReplArg (mc0 - 1)) mc1) dtb__261)
  | _ -> (String.concat "" [(((v_renderReplArg (mc0 - 1)) mc1) dtb__261); ", "; (((v_renderReplTupleArgs (mc0 - 1)) mc1) dtb__262)])
)
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 644 "Vunac/Elab/Driver.vuna"
and v_renderReplUnary = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Core.t_List) (label : string) (args : Core_dTerm.t_Term Core.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (let nd_uscrut4 = args in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__263, dtb__264) -> (match dtb__264 with
  | Core.C_List_Nil -> (String.concat "" [label; " "; (((v_renderReplArg (fuel - 1)) ctors) dtb__263)])
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) label) args)
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) label) args)
))))
# 653 "Vunac/Elab/Driver.vuna"
and v_renderReplGeneric = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Core.t_List) (label : string) (args : Core_dTerm.t_Term Core.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (label ^ (((v_renderReplArgs (fuel - 1)) ctors) args))))
# 657 "Vunac/Elab/Driver.vuna"
and v_renderReplArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtCtor Core.t_List) (mc2 : Core_dTerm.t_Term Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__265, dtb__266) -> (if (mc0 <= 0) then "" else (String.concat "" [" "; (((v_renderReplArg (mc0 - 1)) mc1) dtb__265); (((v_renderReplArgs (mc0 - 1)) mc1) dtb__266)]))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 665 "Vunac/Elab/Driver.vuna"
and v_renderReplArg = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor Core.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then "<\229\128\188>" else (if ((v_isReplAtom ctors) t) then (((v_renderReplTerm (fuel - 1)) ctors) t) else (String.concat "" ["("; (((v_renderReplTerm (fuel - 1)) ctors) t); ")"]))))

# 492 "Vunac/Elab/Driver.vuna"
let v_showValueRepl = (fun (datas : Elab_dTypes.t_DtData Core.t_List) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (((v_renderReplTerm 512) (v_allReplCtors datas)) (((Elab_dMeta.v_zonkTerm ec) 0) ((Core_dEval.v_quote 0) v))))

# 800 "Vunac/Elab/Driver.vuna"
let rec v_hasHasFieldDecls = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__267, dtb__268) -> (match dtb__267 with
  | Frontend_dAst.C_Decl_DClass (dtb__269, dtb__270, dtb__271, dtb__272, dtb__273) -> (if (dtb__269 = Base_dIntrinsics.v_hasFieldClassName) then true else (v_hasHasFieldDecls dtb__268))
  | _ -> (v_hasHasFieldDecls dtb__268)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 808 "Vunac/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_shortRecordMetas = (fun (mc0 : Elab_dRecords.t_RecordMeta Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__274, dtb__275) -> (if ((Elab_dMeta.v_baseNameOf (dtb__274).Elab_dRecords.f_RecordMeta_recordMetaName) = (dtb__274).Elab_dRecords.f_RecordMeta_recordMetaName) then (Core.C_List__x58__x58_ (dtb__274, (v_shortRecordMetas dtb__275))) else (v_shortRecordMetas dtb__275))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 817 "Vunac/Elab/Driver.vuna"
let v_hasFieldInstancesOfDecls = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> (Elab_dRecords.v_recordHasFieldInstances (v_shortRecordMetas (Elab_dRecords.v_recordsOfDecls decls))))

# 821 "Vunac/Elab/Driver.vuna"
let rec v_hasExplicitHasFieldInstance = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__276, dtb__277) -> (match dtb__276 with
  | Frontend_dAst.C_Decl_DInstance (dtb__278, dtb__279, dtb__280, dtb__281) -> (let nd_uscrut8 = dtb__279 in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EFloat (dtb__282, dtb__283) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_EInterp (dtb__284, dtb__285) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_EDo (dtb__286, dtb__287) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__288, dtb__289, dtb__290) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_ERecord (dtb__291, dtb__292, dtb__293) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_EField (dtb__294, dtb__295, dtb__296) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_EIf (dtb__297, dtb__298, dtb__299, dtb__300) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_ECase (dtb__301, dtb__302, dtb__303) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_ELet (dtb__304, dtb__305, dtb__306, dtb__307) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_EPi (dtb__308, dtb__309, dtb__310, dtb__311, dtb__312, dtb__313) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_EApp (dtb__314, dtb__315, dtb__316) -> (match dtb__314 with
  | Frontend_dAst.C_Expr_EVar (dtb__317, dtb__318) -> (if (dtb__317 = Base_dIntrinsics.v_hasFieldClassName) then true else (v_hasExplicitHasFieldInstance dtb__277))
  | _ -> (v_hasExplicitHasFieldInstance dtb__277)
)
  | Frontend_dAst.C_Expr_ELam (dtb__319, dtb__320, dtb__321) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_EStr (dtb__322, dtb__323) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_EInt (dtb__324, dtb__325) -> (v_hasExplicitHasFieldInstance dtb__277)
  | Frontend_dAst.C_Expr_EVar (dtb__326, dtb__327) -> (if (dtb__326 = Base_dIntrinsics.v_hasFieldClassName) then true else (v_hasExplicitHasFieldInstance dtb__277))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (v_hasExplicitHasFieldInstance dtb__277)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 847 "Vunac/Elab/Driver.vuna"
let v_maybeAddHasFieldInstances = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) -> (if (v_hasExplicitHasFieldInstance decls) then decls else (match ((Elab_dMeta.v_globalLookup Base_dIntrinsics.v_hasFieldGetFieldName) globals) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__328) -> ((B_dData_dList.v_append decls) (v_hasFieldInstancesOfDecls decls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (v_hasHasFieldDecls decls) then ((B_dData_dList.v_append decls) (v_hasFieldInstancesOfDecls decls)) else decls)
  | _ -> failwith "DT: impossible branch"
)))

# 1031 "Vunac/Elab/Driver.vuna"
let rec v_findDefByName = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__329, dtb__330) -> (if ((Elab_dTypes.v_dtDefName dtb__329) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__329)) else ((v_findDefByName mc0) dtb__330))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1038 "Vunac/Elab/Driver.vuna"
let v_mainActionOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__331, dtb__332, dtb__333, dtb__334) -> (match dtb__331 with
  | Core_dTerm.C_Term_TApp (dtb__335, dtb__336, dtb__337, dtb__338) -> (match dtb__335 with
  | Core_dTerm.C_Term_TGlobal (dtb__339) -> (if (dtb__339 = Base_dIntrinsics.v_effTypeName) then { B_dData_dTuple.f_Tuple2_t2_u0 = "eff"; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__332 } else { B_dData_dTuple.f_Tuple2_t2_u0 = "other"; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = "other"; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = "other"; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = "other"; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
))

# 1047 "Vunac/Elab/Driver.vuna"
let v_isBuiltinHostLabel = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__340) -> (match dtb__340 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__341, dtb__342) -> (Base_dIntrinsics.v_isBuiltinEffectTag dtb__341)
  | _ -> false
)
  | _ -> false
))

# 1052 "Vunac/Elab/Driver.vuna"
let v_builtinHostLabelOf = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__343) -> (match dtb__343 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__344, dtb__345) -> (if (dtb__344 = Base_dIntrinsics.v_effNamedName) then (let nd_uscrut4 = dtb__345 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__346, dtb__347) -> (match dtb__347 with
  | Core.C_List__x58__x58_ (dtb__348, dtb__349) -> (B_dData_dMaybe.C_Maybe_Just (dtb__348))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__344, dtb__345)))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1062 "Vunac/Elab/Driver.vuna"
let rec v_isBuiltinHostRowValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VCon (dtb__350, dtb__351) -> (if (dtb__350 = Base_dIntrinsics.v_effRowNilCtor) then true else (if (dtb__350 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut3 = dtb__351 in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__352, dtb__353) -> (match dtb__353 with
  | Core.C_List__x58__x58_ (dtb__354, dtb__355) -> (match (v_builtinHostLabelOf dtb__352) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__356) -> (if (v_isBuiltinHostLabel dtb__356) then (v_isBuiltinHostRowValue dtb__354) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
)) else false))
  | _ -> false
))

# 1078 "Vunac/Elab/Driver.vuna"
let v_mainEntryRowCheck = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Base_dLoc.t_Span) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TApp (dtb__357, dtb__358, dtb__359, dtb__360) -> (match dtb__357 with
  | Core_dTerm.C_Term_TApp (dtb__361, dtb__362, dtb__363, dtb__364) -> (match dtb__361 with
  | Core_dTerm.C_Term_TGlobal (dtb__365) -> (if (dtb__365 = Base_dIntrinsics.v_effTypeName) then (let rowV = ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl mc0)) (Elab_dTypes.v_ecSolsP mc0)) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval Core.C_List_Nil) dtb__362)) in (let named = (((Elab_dTerm_dImpl.v_rowNonDefaultHostEntries 64) mc0) rowV) in (if ((Elab_dTerm_dImpl.v_isNilRowValue mc0) rowV) then (Base_dDiagnostic.C_Check_OkC (0)) else (match named with
  | Core.C_List__x58__x58_ (dtb__366, dtb__367) -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_EntryInstanceNotDefault ((Elab_dTerm_dImpl.v_joinEffectLabels named)))) (Elab_dTerm_dImpl.v_joinEffectLabels named))
  | Core.C_List_Nil -> (if (v_isBuiltinHostRowValue rowV) then (Base_dDiagnostic.C_Check_OkC (0)) else (match (((Elab_dTerm_dImpl.v_rowEffectLabels 64) mc0) rowV) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__368) -> (if (((Core.v__x61__x61_ (B_dData_dList.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_List_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) dtb__368) Core.C_List_Nil) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_UnhandledEffects ((Elab_dTerm_dImpl.v_joinEffectLabels dtb__368)))) (Elab_dTerm_dImpl.v_joinEffectLabels dtb__368)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_UnhandledEffects ((Core_dTerm.v_showTerm dtb__362)))) (Core_dTerm.v_showTerm dtb__362))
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

# 1104 "Vunac/Elab/Driver.vuna"
let v_mainShowBuiltinTy = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__369) -> (let nd_uscrut2 = dtb__369 in (match nd_uscrut2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__370, dtb__371) -> (match dtb__371 with
  | Core.C_List_Nil -> ((B_dData_dList.v_memName dtb__370) (Core.C_List__x58__x58_ (Base_dIntrinsics.v_intTypeName, (Core.C_List__x58__x58_ (Base_dIntrinsics.v_natTypeName, (Core.C_List__x58__x58_ (Base_dIntrinsics.v_strTypeName, (Core.C_List__x58__x58_ (Base_dIntrinsics.v_boolTypeName, (Core.C_List__x58__x58_ (Base_dIntrinsics.v_floatTypeName, Core.C_List_Nil)))))))))))
  | _ -> false
)
  | _ -> false
))
  | _ -> false
))

# 1113 "Vunac/Elab/Driver.vuna"
let v_mainHasParams = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__372, dtb__373, dtb__374, dtb__375, dtb__376) -> true
  | _ -> false
))

# 1119 "Vunac/Elab/Driver.vuna"
let v_mainArityErr = (fun (sp : Base_dLoc.t_Span) (ty : Core_dTerm.t_Term) -> (let st = (Core_dTerm.v_showTerm ty) in (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_MainArity (st))) st)))

# 1150 "Vunac/Elab/Driver.vuna"
let v_matchedBodies = (fun (defs : Elab_dTypes.t_DtDef Core.t_List) -> ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__377) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__377 }, Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))) defs))

# 1190 "Vunac/Elab/Driver.vuna"
let v_mainShowMissing = (fun (sp : Base_dLoc.t_Span) (tyVal : Core_dTerm.t_Value) -> (let st = (Core_dTerm.v_showTerm ((Core_dEval.v_quote 0) tyVal)) in (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (st))) st)))

# 1300 "Vunac/Elab/Driver.vuna"
let v_dictFixRoundLimit = 8

# 1309 "Vunac/Elab/Driver.vuna"
let rec v_resolveDictGoalsFixGo = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) (n : int) -> (let ec2 = ((Elab_dDict.v_resolveDictGoals globals) ec) in (if (n <= 0) then ec2 else (if ((Elab_dTypes.v_ecPendingCount ec2) < (Elab_dTypes.v_ecPendingCount ec)) then (((v_resolveDictGoalsFixGo globals) ec2) (n - 1)) else ec2))))

# 1303 "Vunac/Elab/Driver.vuna"
let v_resolveDictGoalsFix = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) -> (match (Elab_dTypes.v_ecPendingList ec) with
  | Core.C_List_Nil -> ec
  | _ -> (((v_resolveDictGoalsFixGo globals) ec) v_dictFixRoundLimit)
))

# 1356 "Vunac/Elab/Driver.vuna"
let rec v_termHasMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__378, dtb__379, dtb__380) -> (if (if ((v_termHasMeta mc0) dtb__378) then true else ((v_termHasMeta mc0) dtb__379)) then true else ((v_termHasMeta mc0) dtb__380))
  | Core_dTerm.C_Term_TBool (dtb__381) -> false
  | Core_dTerm.C_Term_TFloat (dtb__382) -> false
  | Core_dTerm.C_Term_TStr (dtb__383) -> false
  | Core_dTerm.C_Term_TNat (dtb__384) -> false
  | Core_dTerm.C_Term_TInt (dtb__385) -> false
  | Core_dTerm.C_Term_TCase (dtb__386, dtb__387) -> (if ((v_termHasMeta mc0) dtb__386) then true else ((v_anyAltHasMeta mc0) dtb__387))
  | Core_dTerm.C_Term_TRecUpd (dtb__388, dtb__389, dtb__390, dtb__391, dtb__392) -> (if ((v_termHasMeta mc0) dtb__388) then true else ((v_termHasMeta mc0) dtb__392))
  | Core_dTerm.C_Term_TProj (dtb__393, dtb__394, dtb__395, dtb__396, dtb__397) -> ((v_termHasMeta mc0) dtb__393)
  | Core_dTerm.C_Term_TRecord (dtb__398, dtb__399) -> ((v_anyArgHasMeta mc0) dtb__399)
  | Core_dTerm.C_Term_TMk (dtb__400, dtb__401) -> ((v_anyArgHasMeta mc0) dtb__401)
  | Core_dTerm.C_Term_TCon (dtb__402, dtb__403) -> ((v_anyArgHasMeta mc0) dtb__403)
  | Core_dTerm.C_Term_TApp (dtb__404, dtb__405, dtb__406, dtb__407) -> (if ((v_termHasMeta mc0) dtb__404) then true else ((v_termHasMeta mc0) dtb__405))
  | Core_dTerm.C_Term_TLam (dtb__408, dtb__409, dtb__410, dtb__411, dtb__412) -> (let tys = (let nd_uscrut7 = dtb__410 in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__413) -> (match dtb__413 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__414; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__415; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__416 } -> (if ((v_termHasMetaMaybe mc0) dtb__415) then true else ((v_termHasMetaMaybe mc0) dtb__416))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else ((v_termHasMeta mc0) dtb__412)))
  | Core_dTerm.C_Term_TPi (dtb__417, dtb__418, dtb__419, dtb__420, dtb__421) -> (if ((v_termHasMeta mc0) dtb__420) then true else ((v_termHasMeta mc0) dtb__421))
  | Core_dTerm.C_Term_TType (dtb__422) -> false
  | Core_dTerm.C_Term_TGlobal (dtb__423) -> false
  | Core_dTerm.C_Term_TVar (dtb__424, dtb__425, dtb__426) -> false
  | Core_dTerm.C_Term_TMeta (dtb__427) -> (dtb__427 = mc0)
  | _ -> failwith "DT: impossible branch"
))
# 1383 "Vunac/Elab/Driver.vuna"
and v_anyArgHasMeta = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__428, dtb__429) -> (match dtb__428 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__430; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__431 } -> (if ((v_termHasMeta mc0) dtb__430) then true else ((v_anyArgHasMeta mc0) dtb__429))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1387 "Vunac/Elab/Driver.vuna"
and v_anyAltHasMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__432, dtb__433) -> (if ((v_termHasMeta mc0) (Core_dTerm.v_caseAltBody dtb__432)) then true else ((v_anyAltHasMeta mc0) dtb__433))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1391 "Vunac/Elab/Driver.vuna"
and v_termHasMetaMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__434) -> ((v_termHasMeta mc0) dtb__434)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1351 "Vunac/Elab/Driver.vuna"
let rec v_findDefWithMeta = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__435, dtb__436) -> (match dtb__435 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__437; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__438 } -> (if ((v_termHasMeta mc1) dtb__438) then (B_dData_dMaybe.C_Maybe_Just ((String.concat "" [dtb__437; " body="; (Core_dTerm.v_showTerm dtb__438)]))) else ((v_findDefWithMeta dtb__436) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1345 "Vunac/Elab/Driver.vuna"
let v_metaOwnerHint = (fun (ec : Elab_dTypes.t_Ec) (m : int) -> (match ((v_findDefWithMeta (Elab_dTypes.v_ecDefs ec)) m) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__439) -> (String.concat "" [" (in `"; dtb__439; "`)"])
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1397 "Vunac/Elab/Driver.vuna"
let rec v_termHasAnyMeta = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__440, dtb__441, dtb__442) -> (if (if (v_termHasAnyMeta dtb__440) then true else (v_termHasAnyMeta dtb__441)) then true else (v_termHasAnyMeta dtb__442))
  | Core_dTerm.C_Term_TBool (dtb__443) -> false
  | Core_dTerm.C_Term_TFloat (dtb__444) -> false
  | Core_dTerm.C_Term_TStr (dtb__445) -> false
  | Core_dTerm.C_Term_TNat (dtb__446) -> false
  | Core_dTerm.C_Term_TInt (dtb__447) -> false
  | Core_dTerm.C_Term_TCase (dtb__448, dtb__449) -> (if (v_termHasAnyMeta dtb__448) then true else (v_anyAltHasAnyMeta dtb__449))
  | Core_dTerm.C_Term_TRecUpd (dtb__450, dtb__451, dtb__452, dtb__453, dtb__454) -> (if (v_termHasAnyMeta dtb__450) then true else (v_termHasAnyMeta dtb__454))
  | Core_dTerm.C_Term_TProj (dtb__455, dtb__456, dtb__457, dtb__458, dtb__459) -> (v_termHasAnyMeta dtb__455)
  | Core_dTerm.C_Term_TRecord (dtb__460, dtb__461) -> (v_anyArgHasAnyMeta dtb__461)
  | Core_dTerm.C_Term_TMk (dtb__462, dtb__463) -> (v_anyArgHasAnyMeta dtb__463)
  | Core_dTerm.C_Term_TCon (dtb__464, dtb__465) -> (v_anyArgHasAnyMeta dtb__465)
  | Core_dTerm.C_Term_TApp (dtb__466, dtb__467, dtb__468, dtb__469) -> (if (v_termHasAnyMeta dtb__466) then true else (v_termHasAnyMeta dtb__467))
  | Core_dTerm.C_Term_TLam (dtb__470, dtb__471, dtb__472, dtb__473, dtb__474) -> (let tys = (let nd_uscrut6 = dtb__472 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__475) -> (match dtb__475 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__476; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__477; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__478 } -> (if (v_termHasAnyMetaMaybe dtb__477) then true else (v_termHasAnyMetaMaybe dtb__478))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (v_termHasAnyMeta dtb__474)))
  | Core_dTerm.C_Term_TPi (dtb__479, dtb__480, dtb__481, dtb__482, dtb__483) -> (if (v_termHasAnyMeta dtb__482) then true else (v_termHasAnyMeta dtb__483))
  | Core_dTerm.C_Term_TType (dtb__484) -> false
  | Core_dTerm.C_Term_TGlobal (dtb__485) -> false
  | Core_dTerm.C_Term_TVar (dtb__486, dtb__487, dtb__488) -> false
  | Core_dTerm.C_Term_TMeta (dtb__489) -> true
  | _ -> failwith "DT: impossible branch"
))
# 1424 "Vunac/Elab/Driver.vuna"
and v_anyArgHasAnyMeta = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__490, dtb__491) -> (match dtb__490 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__492; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__493 } -> (if (v_termHasAnyMeta dtb__492) then true else (v_anyArgHasAnyMeta dtb__491))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1428 "Vunac/Elab/Driver.vuna"
and v_anyAltHasAnyMeta = (fun (mc0 : Core_dTerm.t_CaseAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__494, dtb__495) -> (if (v_termHasAnyMeta (Core_dTerm.v_caseAltBody dtb__494)) then true else (v_anyAltHasAnyMeta dtb__495))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1432 "Vunac/Elab/Driver.vuna"
and v_termHasAnyMetaMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__496) -> (v_termHasAnyMeta dtb__496)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 326 "Vunac/Elab/Driver.vuna"
let v_elabOneDef = (fun (decls : Frontend_dAst.t_Decl Core.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (name : string) (tyTerm : Core_dTerm.t_Term) (sp : Base_dLoc.t_Span) (ec : Elab_dTypes.t_Ec) -> (let _u = (if ((dtp_log_on 3) "Vunac.Elab.Driver") then (((dtp_log_emit 3) "Vunac.Elab.Driver") ("DEF " ^ name)) else 0) in (let startCid = (Elab_dTypes.v_ecNextConstraintId ec) in ((Base_dCheck.v_bind (((Base_dCompilerObs.v_obsDefCheck "vuna.def.elab") name) (fun (_u : int) -> (((((Elab_dClass.v_elabFunDef globals) ec) (((v_clausesOfTbl ec) decls) name)) ((Core_dEval.v_eval Core.C_List_Nil) tyTerm)) sp)))) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (let _u = (if ((dtp_log_on 3) "Vunac.Elab.Driver") then (((dtp_log_emit 3) "Vunac.Elab.Driver") ("FUN " ^ name)) else 0) in ((Base_dCompilerObs.v_obsCheck "vuna.elab.post") (fun (_u : int) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__497; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__498 } -> (let solvedDecl = (((v_solveDeclaredDictGoals dtb__498) tyTerm) dtb__497) in (let bodyTerm1 = (B_dData_dTuple_dOps.v_firstOf solvedDecl) in (let ec1b = (B_dData_dTuple_dOps.v_secondOf solvedDecl) in (let lifted = (((((Elab_dClass.v_liftFreeDictGoals name) startCid) ec1b) tyTerm) bodyTerm1) in (match lifted with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__499; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__500; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__501 } -> (let cleanTerm = (if (v_termHasAnyMeta dtb__500) then ((Elab_dDict.v_substDictTerm dtb__501) dtb__500) else dtb__500) in (let ecGlobals = ((Elab_dTypes.v_ecPutGlobalsTbl dtb__501) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) dtb__499) (Elab_dTypes.v_ecGlobalsTbl dtb__501))) in (let ecWithDef = ((Elab_dTypes.v_ecAddDef ecGlobals) { B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = cleanTerm }) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.C_DtDef_DtDef (name, dtb__499, cleanTerm, (B_dData_dMaybe.C_Maybe_Just (sp)))); B_dData_dTuple.f_Tuple2_t2_u1 = ecWithDef })))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 361 "Vunac/Elab/Driver.vuna"
let rec v_resumeBodies = (fun (mc0 : bool) (mc1 : Frontend_dAst.t_Decl Core.t_List) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc4 : Elab_dTypes.t_DtDef Core.t_List) (mc5 : Elab_dTypes.t_Ec) (mc6 : Base_dDiagnostic.t_Diagnostic) -> (if mc0 then ((((((v_elabBodies mc0) mc1) mc2) mc3) mc4) ((Elab_dTypes.v_ecAddError mc5) mc6)) else (Base_dDiagnostic.C_Check_ErrC (mc6))))
# 368 "Vunac/Elab/Driver.vuna"
and v_elabBodies = (fun (mc0 : bool) (mc1 : Frontend_dAst.t_Decl Core.t_List) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc4 : Elab_dTypes.t_DtDef Core.t_List) (mc5 : Elab_dTypes.t_Ec) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__502, dtb__503) -> (match dtb__502 with
  | Frontend_dAst.C_Decl_DFun (dtb__504, dtb__505, dtb__506, dtb__507) -> (match (((Elab_dMeta.v_globalsLookup dtb__504) mc2) mc5) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__507)) (Base_dErrorCatalog_dElab.C_TcError_ExpectedSignature (dtb__504))) dtb__504) with
  | Base_dDiagnostic.C_Check_OkC (dtb__508) -> ((((((v_elabBodies mc0) dtb__503) mc2) mc3) mc4) mc5)
  | Base_dDiagnostic.C_Check_ErrC (dtb__509) -> (((((((v_resumeBodies mc0) dtb__503) mc2) mc3) mc4) mc5) dtb__509)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__510) -> (if ((v_defAlreadyDone dtb__504) mc5) then ((((((v_elabBodies mc0) dtb__503) mc2) mc3) mc4) mc5) else (match ((((((v_elabOneDef (Core.C_List__x58__x58_ (dtb__502, dtb__503))) mc2) dtb__504) dtb__510) (Frontend_dAst.v_nodeRefSpan dtb__507)) mc5) with
  | Base_dDiagnostic.C_Check_OkC (dtb__511) -> (match dtb__511 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__512; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__513 } -> ((((((v_elabBodies mc0) dtb__503) mc2) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__504; B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtDefType dtb__512) }, mc3))) (Core.C_List__x58__x58_ (dtb__512, mc4))) dtb__513)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__514) -> (((((((v_resumeBodies mc0) dtb__503) mc2) mc3) mc4) mc5) dtb__514)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Decl_DAxiom (dtb__515, dtb__516, dtb__517) -> (if ((B_dData_dString.v_startsWith "vuna_seal_") dtb__515) then (let target = (((dtp_substring 10) ((String.length dtb__515) - 10)) dtb__515) in ((((((v_elabBodies mc0) dtb__503) mc2) mc3) mc4) ((Elab_dTypes.v_ecRemoveDefTbl target) mc5))) else (match (((Elab_dMeta.v_globalsLookup dtb__515) mc2) mc5) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__517)) (Base_dErrorCatalog_dElab.C_TcError_ExpectedSignature (dtb__515))) dtb__515) with
  | Base_dDiagnostic.C_Check_OkC (dtb__518) -> ((((((v_elabBodies mc0) dtb__503) mc2) mc3) mc4) mc5)
  | Base_dDiagnostic.C_Check_ErrC (dtb__519) -> (((((((v_resumeBodies mc0) dtb__503) mc2) mc3) mc4) mc5) dtb__519)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__520) -> ((((((v_elabBodies mc0) dtb__503) mc2) mc3) (Core.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtAxiom (dtb__515, dtb__520, (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__517))))), mc4))) mc5)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Decl_DData (dtb__521, dtb__522, dtb__523, dtb__524, dtb__525, dtb__526, dtb__527, dtb__528, dtb__529, dtb__530) -> ((((((v_elabBodies mc0) dtb__503) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DSig (dtb__531, dtb__532, dtb__533, dtb__534) -> ((((((v_elabBodies mc0) dtb__503) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DRecord (dtb__535, dtb__536, dtb__537, dtb__538, dtb__539, dtb__540, dtb__541) -> ((((((v_elabBodies mc0) dtb__503) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DClass (dtb__542, dtb__543, dtb__544, dtb__545, dtb__546) -> ((((((v_elabBodies mc0) dtb__503) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DInstance (dtb__547, dtb__548, dtb__549, dtb__550) -> ((((((v_elabBodies mc0) dtb__503) mc2) mc3) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc4); B_dData_dTuple.f_Tuple2_t2_u1 = mc5 }))
  | _ -> failwith "DT: impossible branch"
))

# 1288 "Vunac/Elab/Driver.vuna"
let v_rezonkDefs = (fun (ec : Elab_dTypes.t_Ec) (defs : Elab_dTypes.t_DtDef Core.t_List) -> ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__551) -> (if (v_termHasAnyMeta dtb__551) then (Elab_dTypes.C_DtDef_DtDef ((Elab_dTypes.v_dtDefName d), (Elab_dTypes.v_dtDefType d), ((Elab_dDict.v_substDictTerm ec) dtb__551), (Elab_dTypes.v_dtDefSpan d))) else d)
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | _ -> failwith "DT: impossible branch"
))) defs))

# 942 "Vunac/Elab/Driver.vuna"
let v_elabProgramCoreWithAux = (fun (recover : bool) (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (records : Elab_dRecords.t_RecordMeta Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.collectsigs") (fun (_u : int) -> (Elab_dMeta.v_collectSigs decls)))) (fun (sigs : (string, Frontend_dAst.t_Expr Core.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 Core.t_List) -> (let _u = (if ((dtp_log_on 2) "Vunac.Elab.Driver") then (((dtp_log_emit 2) "Vunac.Elab.Driver") "collectSigs-done") else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.datas") (fun (_u : int) -> ((((Elab_dData.v_elabDatas ((Elab_dMeta.v_collectDataDecls decls) Core.C_List_Nil)) records) startGlobals) startEc)))) (fun (pd : (Elab_dTypes.t_DtData Core.t_List, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pd with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__552; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__553; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__554 } -> (let ec0b = ((Elab_dTypes.v_ecPutCtorTbl dtb__554) (Elab_dTypes.v_ctorTblOfDatas (Elab_dTypes.v_ecDatas dtb__554))) in (let _u = (if ((dtp_log_on 2) "Vunac.Elab.Driver") then (((dtp_log_emit 2) "Vunac.Elab.Driver") "datas-done") else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.classes") (fun (_u : int) -> (((Elab_dClass.v_elabClasses ((Elab_dMeta.v_collectClassDecls decls) Core.C_List_Nil)) dtb__553) ec0b)))) (fun (pt : (Elab_dTypes.t_DtData Core.t_List, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List, Elab_dTypes.t_DtClass Core.t_List, (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple5) -> (match pt with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__555; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__556; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__557; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__558; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__559 } -> (let globals1 = ((B_dData_dList.v_append dtb__553) dtb__556) in (let datas1 = ((B_dData_dList.v_append dtb__552) dtb__555) in (let classesAll = (Elab_dTypes.v_ecClasses dtb__559) in (let _u = (if ((dtp_log_on 2) "Vunac.Elab.Driver") then (((dtp_log_emit 2) "Vunac.Elab.Driver") "classes-done") else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.instheads") (fun (_u : int) -> (((((Elab_dClass.v_checkInstanceHeads ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_Decl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = d; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_declSpan d) })) decls)) ((Elab_dMeta.v_collectInstDecls decls) Core.C_List_Nil)) classesAll) globals1) dtb__559)))) (fun (pih : ((string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pih with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__560; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__561 } -> (let globals2 = ((B_dData_dList.v_append globals1) dtb__560) in (let _u = (if ((dtp_log_on 2) "Vunac.Elab.Driver") then (((dtp_log_emit 2) "Vunac.Elab.Driver") "instheads-done") else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.sigs") (fun (_u : int) -> (((v_elabSigs sigs) globals2) dtb__561)))) (fun (p : ((string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__562; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__563 } -> (let ec2b = ((Elab_dTypes.v_ecPutClausesTbl ((Elab_dTypes.v_ecSetGlobalsComplete ((Elab_dTypes.v_ecPutGlobalsTbl dtb__563) (Elab_dMeta.v_globalsTableOf dtb__562))) true)) (v_clausesTblOf decls)) in (let _u = (if ((dtp_log_on 2) "Vunac.Elab.Driver") then (((dtp_log_emit 2) "Vunac.Elab.Driver") "sigs-elab-done") else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.defined") (fun (_u : int) -> (((v_checkAllDefined sigs) dtb__562) decls)))) (fun (_u : string Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.bodies") (fun (_u : int) -> ((((((v_elabBodies recover) decls) dtb__562) Core.C_List_Nil) Core.C_List_Nil) ec2b)))) (fun (q : (Elab_dTypes.t_DtDef Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__564; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__565 } -> (let ec3 = ((Base_dCompilerObs.v_obsPure "vuna.elab.dictfix") (fun (_u : int) -> ((v_resolveDictGoalsFix dtb__562) dtb__565))) in (let defs = ((Base_dCompilerObs.v_obsPure "vuna.elab.rezonk") (fun (_u : int) -> ((v_rezonkDefs ec3) dtb__564))) in (let _u = (if ((dtp_log_on 2) "Vunac.Elab.Driver") then (((dtp_log_emit 2) "Vunac.Elab.Driver") (String.concat "" ["bodies-done g="; (string_of_int (B_dData_dList.v_length dtb__562)); " sols="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecSols dtb__565))); " defs="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecDefs dtb__565))); " metas="; (string_of_int (Elab_dTypes.v_ecNext dtb__565)); " dgoals="; (string_of_int (Elab_dTypes.v_ecPendingCount dtb__565)); " datas="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecDatas dtb__565))); " insts="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecInstList dtb__565))); " classes="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecClasses dtb__565))); " counters="; (v_showCounters (Elab_dTypes.v_ecCounters dtb__565))])) else 0) in (let _u = (if ((dtp_log_on 3) "Vunac.Elab.Driver") then (((dtp_log_emit 3) "Vunac.Elab.Driver") (if (Elab_dTypes.v_ecInstsAudit dtb__565) then "inst-index=ok" else "inst-index=MISMATCH")) else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.instbodies") (fun (_u : int) -> ((((((Elab_dClass.v_elabInstanceBodies recover) decls) classesAll) datas1) dtb__562) ec3)))) (fun (pi : (Elab_dTypes.t_DtDef Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pi with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__566; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__567 } -> (let ec4 = ((Base_dCompilerObs.v_obsPure "vuna.elab.dictfix") (fun (_u : int) -> ((v_resolveDictGoalsFix dtb__562) dtb__567))) in (let instDefs = ((Base_dCompilerObs.v_obsPure "vuna.elab.rezonk") (fun (_u : int) -> ((v_rezonkDefs ec4) dtb__566))) in (let _u = (if ((dtp_log_on 2) "Vunac.Elab.Driver") then (((dtp_log_emit 2) "Vunac.Elab.Driver") "instbodies-done") else 0) in (Base_dDiagnostic.C_Check_OkC ({ f_ElabCore_coreDatas = datas1; f_ElabCore_coreEc = ec4; f_ElabCore_coreDefs = defs; f_ElabCore_coreInstDefs = instDefs; f_ElabCore_coreGlobals = dtb__562; f_ElabCore_coreProjSpans = dtb__558 })))))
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

# 1166 "Vunac/Elab/Driver.vuna"
let v_synthMainShowGo = (fun (ec : Elab_dTypes.t_Ec) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (defs : Elab_dTypes.t_DtDef Core.t_List) (sp : Base_dLoc.t_Span) (tyVal : Core_dTerm.t_Value) -> (match ((Elab_dDict.v_findClass Base_dIntrinsics.v_showClassName) (Elab_dTypes.v_ecClasses ec)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_mainShowMissing sp) tyVal)
  | B_dData_dMaybe.C_Maybe_Just (dtb__568) -> (let mname = ((Elab_dBuiltinEnv.v_classMethodProjection (dtb__568).Elab_dTypes.f_DtClass_dtClassMethods) "show") in (let dictTy = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__568)), (Core.C_List__x58__x58_ (tyVal, Core.C_List_Nil)))))) in (let nd_uscrut9 = (((((Elab_dDict.v_searchInstanceIn globals) Elab_dTypes.v_emptyCtx) ec) dictTy) sp) in (match nd_uscrut9 with
  | Base_dDiagnostic.C_Check_OkC (dtb__569) -> (match dtb__569 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__570; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__571 } -> (let tyTerm = ((Core_dEval.v_quote 0) tyVal) in (let body = (Core_dTerm.C_Term_TLam ("x", Core_dTerm.C_Rig_Rig1, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (mname)), tyTerm, Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), dtb__570, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)), (Core_dTerm.C_Term_TVar ("x", 0, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })), Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)))) in (let def = (Elab_dTypes.C_DtDef_DtDef (Base_dIntrinsics.v_mainShowDefName, (Core_dTerm.C_Term_TPi ("x", false, Core_dTerm.C_Rig_Rig1, tyTerm, (Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_strTypeName)))), body, (B_dData_dMaybe.C_Maybe_Just (sp)))) in (Base_dDiagnostic.C_Check_OkC (((v_rezonkDefs ec) ((B_dData_dList.v_append defs) (Core.C_List__x58__x58_ (def, Core.C_List_Nil)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__572) -> ((v_mainShowMissing sp) tyVal)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 1159 "Vunac/Elab/Driver.vuna"
let v_synthMainShowInner = (fun (ec : Elab_dTypes.t_Ec) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (defs : Elab_dTypes.t_DtDef Core.t_List) (bodies : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (sp : Base_dLoc.t_Span) (inner : Core_dTerm.t_Term) (_ukind : string) -> (let tyVal = ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) bodies)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval Core.C_List_Nil) inner)) in (let _utyTerm = ((Core_dEval.v_quote 0) tyVal) in (if (v_mainShowBuiltinTy tyVal) then (Base_dDiagnostic.C_Check_OkC (defs)) else (((((v_synthMainShowGo ec) globals) defs) sp) tyVal)))))

# 1127 "Vunac/Elab/Driver.vuna"
let v_synthMainShow = (fun (ec : Elab_dTypes.t_Ec) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (defs : Elab_dTypes.t_DtDef Core.t_List) -> (match ((v_findDefByName "main") defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (defs))
  | B_dData_dMaybe.C_Maybe_Just (dtb__573) -> (let sp = (match (Elab_dTypes.v_dtDefSpan dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__574) -> dtb__574
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
) in (let ty = (Elab_dTypes.v_dtDefType dtb__573) in (let bodies = (v_matchedBodies defs) in (let p = (v_mainActionOf ty) in (let inner = (B_dData_dTuple_dOps.v_secondOf p) in (let kind = (B_dData_dTuple_dOps.v_firstOf p) in (if (v_mainHasParams inner) then ((v_mainArityErr sp) inner) else ((Base_dCheck.v_bind ((((v_mainEntryRowCheck ec) globals) sp) ty)) (fun (_u : int) -> (((((((v_synthMainShowInner ec) globals) defs) bodies) sp) inner) kind))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1437 "Vunac/Elab/Driver.vuna"
let v_ctxDepthOf = (fun (g : Elab_dTypes.t_DtGoal) -> (B_dData_dList.v_length (g).Elab_dTypes.f_DtGoal_dtGoalCtx))

# 1440 "Vunac/Elab/Driver.vuna"
let rec v_findGoal = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtGoal Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__575, dtb__576) -> (if ((dtb__575).Elab_dTypes.f_DtGoal_dtGoalMeta = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__575)) else ((v_findGoal mc0) dtb__576))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vunac/Elab/Driver.vuna"
let rec v_unsolvedFromRelevantGo = (fun (remaining : int) (stop : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (relevant : int Core.t_List) (goals : Elab_dTypes.t_DtGoal Core.t_List) -> (if (remaining <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let i = (stop - remaining) in (match ((Core_dTerm.v_metaLookup i) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__577) -> (((((v_unsolvedFromRelevantGo (remaining - 1)) stop) sols) relevant) goals)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if ((Elab_dMeta.v_memMetaId i) relevant) then true else (B_dData_dMaybe.v_isJust ((v_findGoal i) goals))) then (B_dData_dMaybe.C_Maybe_Just (i)) else (((((v_unsolvedFromRelevantGo (remaining - 1)) stop) sols) relevant) goals))
  | _ -> failwith "DT: impossible branch"
))))

# 62 "Vunac/Elab/Driver.vuna"
let v_unsolvedFromRelevant = (fun (i : int) (stop : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (relevant : int Core.t_List) (goals : Elab_dTypes.t_DtGoal Core.t_List) -> (((((v_unsolvedFromRelevantGo (stop - i)) stop) sols) relevant) goals))

# 55 "Vunac/Elab/Driver.vuna"
let v_unsolvedMeta = (fun (ec : Elab_dTypes.t_Ec) -> (((((v_unsolvedFromRelevant 0) (Elab_dTypes.v_ecNext ec)) (Elab_dTypes.v_ecSolTbl ec)) (Elab_dMeta.v_relevantMetas ec)) (Elab_dTypes.v_ecGoals ec)))

# 1469 "Vunac/Elab/Driver.vuna"
let rec v_goalSplitsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__578, dtb__579) -> (match dtb__578 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__580; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__581 } -> (let v = ((Core_dEval.v_eval (((Elab_dTypes.v_ctxEnvAt (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__580; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__581 }, dtb__579))) 0) mc3)) (((Core_dTerm.v_shift 0) (mc2 + 1)) dtb__581)) in (match (((Elab_dCase.v_reachableSplitOf mc0) mc3) v) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__582) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__580; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__582 }, ((((v_goalSplitsGo mc0) dtb__579) (mc2 + 1)) mc3)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_goalSplitsGo mc0) dtb__579) (mc2 + 1)) mc3)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1465 "Vunac/Elab/Driver.vuna"
let v_goalSplitsOf = (fun (ec : Elab_dTypes.t_Ec) (items : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((((v_goalSplitsGo ec) items) 0) (B_dData_dList.v_length items)))

# 1485 "Vunac/Elab/Driver.vuna"
let v_localBindInfoOf = (fun (ec : Elab_dTypes.t_Ec) (b : Elab_dTypes.t_DtLocalBind) -> (let depth = (B_dData_dList.v_length (b).Elab_dTypes.f_DtLocalBind_dtLocalBindCtx) in (let v = ((Core_dEval.v_eval (((Elab_dTypes.v_ctxEnvAt (b).Elab_dTypes.f_DtLocalBind_dtLocalBindCtx) 0) depth)) (((Core_dTerm.v_shift 0) 1) (b).Elab_dTypes.f_DtLocalBind_dtLocalBindType)) in (let v2 = ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v) in { f_DtLocalBindInfo_dtLocalInfoName = (b).Elab_dTypes.f_DtLocalBind_dtLocalBindName; f_DtLocalBindInfo_dtLocalInfoSpan = (b).Elab_dTypes.f_DtLocalBind_dtLocalBindSpan; f_DtLocalBindInfo_dtLocalInfoType = ((Core_dEval.v_showValueAt depth) v2) }))))

# 1499 "Vunac/Elab/Driver.vuna"
let v_dtElabInfoEmpty = { f_DtElabInfo_dtElabGoals = Core.C_List_Nil; f_DtElabInfo_dtElabLocals = Core.C_List_Nil }

# 1508 "Vunac/Elab/Driver.vuna"
let v_zonkGoal = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) (Core_dTerm.v_solsFromList sols)) Core_dTerm.v_defaultFuel) v))

# 1515 "Vunac/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_ctxEntriesAt = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__583, dtb__584) -> (match dtb__583 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__585; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__586 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__585; B_dData_dTuple.f_Tuple2_t2_u1 = ((Core_dEval.v_showValueAt mc2) ((Core_dEval.v_eval (((Elab_dTypes.v_ctxEnvAt (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__585; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__586 }, dtb__584))) 0) mc2)) (((Core_dTerm.v_shift 0) (mc1 + 1)) dtb__586))) }, (((v_ctxEntriesAt dtb__584) (mc1 + 1)) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1512 "Vunac/Elab/Driver.vuna"
let v_ctxEntriesOf = (fun (items : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((v_ctxEntriesAt items) 0) (B_dData_dList.v_length items)))

# 1455 "Vunac/Elab/Driver.vuna"
let v_goalInfoOf = (fun (ec : Elab_dTypes.t_Ec) (g : Elab_dTypes.t_DtGoal) -> { f_DtGoalInfo_dtGoalInfoSpan = (g).Elab_dTypes.f_DtGoal_dtGoalSpan; f_DtGoalInfo_dtGoalInfoGoal = ((Core_dEval.v_showValueAt (v_ctxDepthOf g)) ((v_zonkGoal (Elab_dTypes.v_ecSols ec)) (g).Elab_dTypes.f_DtGoal_dtGoalType)); f_DtGoalInfo_dtGoalInfoCtx = (v_ctxEntriesOf (g).Elab_dTypes.f_DtGoal_dtGoalCtx); f_DtGoalInfo_dtGoalInfoName = (g).Elab_dTypes.f_DtGoal_dtGoalName; f_DtGoalInfo_dtGoalInfoSplits = ((v_goalSplitsOf ec) (g).Elab_dTypes.f_DtGoal_dtGoalCtx) })

# 1503 "Vunac/Elab/Driver.vuna"
let v_elabInfoOfEc = (fun (ec : Elab_dTypes.t_Ec) -> { f_DtElabInfo_dtElabGoals = ((B_dData_dList.v_map (v_goalInfoOf ec)) (Elab_dTypes.v_ecGoals ec)); f_DtElabInfo_dtElabLocals = ((B_dData_dList.v_map (v_localBindInfoOf ec)) (B_dData_dList.v_reverse (Elab_dTypes.v_ecLocals ec))) })

# 1534 "Vunac/Elab/Driver.vuna"
let v_elabOfProgramTolerant = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (Elab_dRecords.v_prepareDecls decls)) (fun (p : (Elab_dRecords.t_RecordMeta Core.t_List, Frontend_dAst.t_Decl Core.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__587; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__588 } -> ((Base_dCheck.v_bind (Elab_dDerive.v_expandDerivings dtb__588)) (fun (ds2 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (((((v_elabProgramCoreWithAux false) ((Elab_dTypes.v_ecSetCollectLocals Elab_dTypes.v_ecEmpty) true)) Elab_dBuiltinEnv.v_builtinGlobals) dtb__587) ds2)) (fun (core : t_ElabCore) -> (Base_dDiagnostic.C_Check_OkC ((v_elabInfoOfEc (core).f_ElabCore_coreEc)))))))
  | _ -> failwith "DT: impossible branch"
))))

# 1542 "Vunac/Elab/Driver.vuna"
let v_goalsOfProgramTolerant = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (v_elabOfProgramTolerant decls)) (fun (info : t_DtElabInfo) -> (Base_dDiagnostic.C_Check_OkC ((info).f_DtElabInfo_dtElabGoals)))))

# 1550 "Vunac/Elab/Driver.vuna"
let v_elabInfoWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (termRecords : Elab_dRecords.t_RecordMeta Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta Core.t_List, Frontend_dAst.t_Decl Core.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__589; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__590 } -> ((Base_dCheck.v_bind (Elab_dDerive.v_expandDerivings dtb__590)) (fun (ds2 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (((((v_elabProgramCoreWithAux false) ((Elab_dTypes.v_ecSetCollectLocals startEc) true)) startGlobals) dtb__589) ds2)) (fun (core : t_ElabCore) -> (Base_dDiagnostic.C_Check_OkC ((v_elabInfoOfEc (core).f_ElabCore_coreEc)))))))
  | _ -> failwith "DT: impossible branch"
))))

# 1582 "Vunac/Elab/Driver.vuna"
let rec v_addDatasEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtData Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__591, dtb__592) -> ((v_addDatasEc ((Elab_dTypes.v_ecAddData mc0) dtb__591)) dtb__592)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1586 "Vunac/Elab/Driver.vuna"
let rec v_addInstsEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtInst Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__593, dtb__594) -> ((v_addInstsEc ((Elab_dTypes.v_ecAddInst mc0) dtb__593)) dtb__594)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1590 "Vunac/Elab/Driver.vuna"
let rec v_addClassesEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtClass Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__595, dtb__596) -> ((v_addClassesEc ((Elab_dTypes.v_ecAddClass mc0) dtb__595)) dtb__596)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1568 "Vunac/Elab/Driver.vuna"
let v_ecOfProgram = (fun (prog : Elab_dTypes.t_DtProgram) -> (let ec0 = Elab_dTypes.v_ecEmpty in (let ec1 = ((v_addDatasEc ec0) (Elab_dTypes.v_dtProgDatas prog)) in (let ec2 = ((v_addInstsEc ec1) (Elab_dTypes.v_dtProgInsts prog)) in (let ec3 = ((v_addClassesEc ec2) (Elab_dTypes.v_dtProgClasses prog)) in (let ec4 = ((Elab_dTypes.v_ecPutCtorTbl ec3) (Elab_dTypes.v_ctorTblOfDatas (Elab_dTypes.v_dtProgDatas prog))) in (let ec5 = ((Elab_dTypes.v_ecPutSols ec4) (Elab_dTypes.v_dtProgSols prog)) in (let ec5a = ((Elab_dTypes.v_ecPutDepths ec5) (Elab_dTypes.v_dtProgDepths prog)) in (let ec6 = ((Elab_dTypes.v_ecPutNext ec5a) (prog).Elab_dTypes.f_DtProgram_dtProgNext) in (let ec7 = ((Elab_dTypes.v_ecPutGlobalsTbl ec6) (Elab_dMeta.v_globalsTableOf (Elab_dTypes.v_dtProgGlobals prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = ec7; B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtProgGlobals prog) }))))))))))

# 1608 "Vunac/Elab/Driver.vuna"
let v_candidateLe = (fun (mc0 : Base_dDiagnostic.t_Candidate) (mc1 : Base_dDiagnostic.t_Candidate) -> (match mc0 with
  | { Base_dDiagnostic.f_Candidate_candidateText = dtb__597; Base_dDiagnostic.f_Candidate_candidateSpan = dtb__598; Base_dDiagnostic.f_Candidate_candidateReason = dtb__599 } -> (match mc1 with
  | { Base_dDiagnostic.f_Candidate_candidateText = dtb__600; Base_dDiagnostic.f_Candidate_candidateSpan = dtb__601; Base_dDiagnostic.f_Candidate_candidateReason = dtb__602 } -> (dtb__597 <= dtb__600)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1605 "Vunac/Elab/Driver.vuna"
let v_sortCandidates = (fun (cs : Base_dDiagnostic.t_Candidate Core.t_List) -> ((B_dData_dSort.v_sortBy v_candidateLe) cs))

# 1612 "Vunac/Elab/Driver.vuna"
let v_instCandidate = (fun (shown : string) (i : Elab_dTypes.t_DtInst) -> { Base_dDiagnostic.f_Candidate_candidateText = (Elab_dTypes.v_dtInstName i); Base_dDiagnostic.f_Candidate_candidateSpan = (i).Elab_dTypes.f_DtInst_dtInstSpan; Base_dDiagnostic.f_Candidate_candidateReason = (B_dData_dMaybe.C_Maybe_Just ((String.concat "" ["instance head "; (Core_dTerm.v_showTerm (i).Elab_dTypes.f_DtInst_dtInstHead); " does not match goal "; shown]))) })

# 1631 "Vunac/Elab/Driver.vuna"
let rec v_takeWhileDictChar = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__603, dtb__604) -> (if (if (dtb__603 = 32) then true else (dtb__603 = 41)) then (B_dData_dList.v_reverse mc1) else ((v_takeWhileDictChar dtb__604) (Core.C_List__x58__x58_ (dtb__603, mc1))))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1620 "Vunac/Elab/Driver.vuna"
let v_dictFamilyOfShown = (fun (s : string) -> (let cs = (Core.dtp_unpack s) in (let body = (match cs with
  | Core.C_List__x58__x58_ (dtb__605, dtb__606) -> (if (dtb__605 = 40) then dtb__606 else cs)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (Core.dtp_pack ((v_takeWhileDictChar body) Core.C_List_Nil)))))

# 1596 "Vunac/Elab/Driver.vuna"
let v_dictCandidatesOf = (fun (ec : Elab_dTypes.t_Ec) (shown : string) -> (let fam = (v_dictFamilyOfShown shown) in (let insts = (if (fam = "") then (Elab_dTypes.v_ecInstList ec) else ((Elab_dTypes.v_ecInstsFamily ec) fam)) in (v_sortCandidates ((B_dData_dList.v_map (v_instCandidate shown)) insts)))))

# 1637 "Vunac/Elab/Driver.vuna"
let v_withMetaCreated = (fun (ec : Elab_dTypes.t_Ec) (m : int) (d : Base_dDiagnostic.t_Diagnostic) -> (match ((Elab_dMetaSpans.v_metaSpanOf ec) m) with
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | B_dData_dMaybe.C_Maybe_Just (dtb__607) -> ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldSpan ("created", dtb__607))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldNote ("metavariable created here"))) d))
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vunac/Elab/Driver.vuna"
let v_dtEvalExprInInfoCore = (fun (prog : Elab_dTypes.t_DtProgram) (expr : Frontend_dAst.t_Expr) -> (match prog with
  | { Elab_dTypes.f_DtProgram_dtProgDatas = dtb__608; Elab_dTypes.f_DtProgram_dtProgDefs = dtb__609; Elab_dTypes.f_DtProgram_dtProgGoals = dtb__610; Elab_dTypes.f_DtProgram_dtProgSols = dtb__611; Elab_dTypes.f_DtProgram_dtProgGlobals = dtb__612; Elab_dTypes.f_DtProgram_dtProgInsts = dtb__613; Elab_dTypes.f_DtProgram_dtProgClasses = dtb__614; Elab_dTypes.f_DtProgram_dtProgNext = dtb__615; Elab_dTypes.f_DtProgram_dtProgDepths = dtb__616; Elab_dTypes.f_DtProgram_dtProgWarnings = dtb__617 } -> (let bodies = (v_defBodyPairs dtb__609) in (let ec0 = { Elab_dTypes.f_Ec_ecNext = dtb__615; Elab_dTypes.f_Ec_ecSols = dtb__611; Elab_dTypes.f_Ec_ecDefsRev = (B_dData_dList.v_reverse bodies); Elab_dTypes.f_Ec_ecDatas = dtb__608; Elab_dTypes.f_Ec_ecDataTbl = (Elab_dTypes.v_dataTblOfDatas dtb__608); Elab_dTypes.f_Ec_ecDepthRuns = Core.C_List_Nil; Elab_dTypes.f_Ec_ecGoals = Core.C_List_Nil; Elab_dTypes.f_Ec_ecLocals = Core.C_List_Nil; Elab_dTypes.f_Ec_ecCollectLocals = false; Elab_dTypes.f_Ec_ecInsts = (Elab_dTypes.v_instStoreOf dtb__613); Elab_dTypes.f_Ec_ecClasses = dtb__614; Elab_dTypes.f_Ec_ecConstraints = Elab_dTypes.v_csEmpty; Elab_dTypes.f_Ec_ecDefTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) bodies); Elab_dTypes.f_Ec_ecGlobalsTbl = (Elab_dMeta.v_globalsTableOf dtb__612); Elab_dTypes.f_Ec_ecSolTbl = (Elab_dTypes.v_solsToTbl dtb__611); Elab_dTypes.f_Ec_ecGlobalsComplete = true; Elab_dTypes.f_Ec_ecClausesTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil); Elab_dTypes.f_Ec_ecCtorTbl = (Elab_dTypes.v_ctorTblOfDatas dtb__608); Elab_dTypes.f_Ec_ecCtorFamily = (Elab_dTypes.v_ctorFamilyOfDatas dtb__608); Elab_dTypes.f_Ec_ecHasLinear = (Elab_dTypes.v_datasHaveLinear dtb__608); Elab_dTypes.f_Ec_ecMetaSpans = Core.C_List_Nil; Elab_dTypes.f_Ec_ecUseSpans = Core.C_List_Nil; Elab_dTypes.f_Ec_ecWarnings = dtb__617; Elab_dTypes.f_Ec_ecCounters = Core.C_List_Nil; Elab_dTypes.f_Ec_ecErrors = Core.C_List_Nil } in ((Base_dCheck.v_bind ((((Elab_dTerm.v_inferE dtb__612) Elab_dTypes.v_emptyCtx) ec0) expr)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__618; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__619; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__620 } -> (let ec2 = ((v_resolveDictGoalsFix dtb__612) dtb__620) in (let _usols2 = (Elab_dTypes.v_ecSols ec2) in (let tyText = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm ec2) 0) ((Core_dEval.v_quote 0) ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) bodies)) (Elab_dTypes.v_ecSolsP ec2)) Core_dTerm.v_defaultFuel) dtb__619)))) in (match (Elab_dDict.v_firstUnsolvedInterpGoal ec2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__621) -> (Obj.magic (match (Elab_dDict.v_firstUnsolvedInterpGoalSpan ec2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__622) -> (Obj.magic (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__622) (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (dtb__621))) dtb__621))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (dtb__621))) dtb__621))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_unsolvedFrom dtb__615) (Elab_dTypes.v_ecNext ec2)) (Elab_dTypes.v_ecSolTbl ec2)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__623) -> (Obj.magic ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> (((v_withMetaCreated ec2) dtb__623) d))) (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dErrorCatalog_dElab.C_TcError_UnsolvedMetavarInfer ((string_of_int dtb__623)))) (string_of_int dtb__623))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Core_dEval.v_normalize (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) bodies)) (Elab_dTypes.v_ecSolsP ec2)) Core_dEval.v_normalizeFuelBound) ((Core_dEval.v_eval Core.C_List_Nil) dtb__618)) with
  | Core_dTerm.C_Value_VInt (dtb__624) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (string_of_int dtb__624); B_dData_dTuple.f_Tuple2_t2_u1 = tyText }))
  | dtb__625 -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_showValueRepl dtb__608) ec2) dtb__625); B_dData_dTuple.f_Tuple2_t2_u1 = tyText }))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 732 "Vunac/Elab/Driver.vuna"
let v_dtEvalExprInInfo = (fun (prog : Elab_dTypes.t_DtProgram) (expr : Frontend_dAst.t_Expr) -> ((v_dtEvalExprInInfoCore prog) expr))

# 727 "Vunac/Elab/Driver.vuna"
let v_dtEvalExprIn = (fun (prog : Elab_dTypes.t_DtProgram) (expr : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_dtEvalExprInInfo prog) expr)) (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf p))))))

# 1321 "Vunac/Elab/Driver.vuna"
let v_unsolvedMessage = (fun (ec : Elab_dTypes.t_Ec) (m : int) -> (match ((v_findGoal m) (Elab_dTypes.v_ecGoals ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__626) -> (let spot = (if ((dtb__626).Elab_dTypes.f_DtGoal_dtGoalName = "") then "?" else ("?" ^ (dtb__626).Elab_dTypes.f_DtGoal_dtGoalName)) in (let goalTy = ((Core_dEval.v_showValueAt (v_ctxDepthOf dtb__626)) (dtb__626).Elab_dTypes.f_DtGoal_dtGoalType) in (let detail = (String.concat "" [spot; " with goal "; goalTy]) in (((v_withMetaCreated ec) (dtb__626).Elab_dTypes.f_DtGoal_dtGoalMeta) ((Base_dDiagnostic.v_withFallbackSpan (dtb__626).Elab_dTypes.f_DtGoal_dtGoalSpan) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldSpan ("goal", (dtb__626).Elab_dTypes.f_DtGoal_dtGoalSpan))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldNote (("goal: " ^ goalTy)))) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_UnsolvedHole (detail))) (((dtp_arrayInsertAt [||]) 0) detail)))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let num = (string_of_int m) in (let hint = ((v_metaOwnerHint ec) m) in (((v_withMetaCreated ec) m) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldName (num))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldNote (hint))) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_UnsolvedMetavar (num, hint))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) hint)) 0) num)))))))
  | _ -> failwith "DT: impossible branch"
))

# 1197 "Vunac/Elab/Driver.vuna"
let v_finishCore = (fun (termAux : Frontend_dAst.t_Decl Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) (core : t_ElabCore) -> (let ec4 = (core).f_ElabCore_coreEc in (let datas1 = (core).f_ElabCore_coreDatas in (let defs = (core).f_ElabCore_coreDefs in (let instDefs = (core).f_ElabCore_coreInstDefs in (let globals = (core).f_ElabCore_coreGlobals in (let projSpans = (core).f_ElabCore_coreProjSpans in (match (Elab_dDict.v_firstUnsolvedMemberGoal ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__627) -> (match (Elab_dDict.v_firstUnsolvedMemberGoalSpan ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__628) -> (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__628) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (dtb__627))) dtb__627)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (dtb__627))) dtb__627)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Elab_dDict.v_firstUnsolvedInterpGoal ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__629) -> (match (Elab_dDict.v_firstUnsolvedInterpGoalSpan ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__630) -> (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__630) (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (dtb__629))) dtb__629)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (dtb__629))) dtb__629)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_unsolvedMeta ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__631) -> (match ((Elab_dDict.v_firstUnsolvedDictGoalExhausted globals) ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__632) -> (Base_dDiagnostic.C_Check_ErrC ((((v_withMetaCreated ec4) dtb__631) dtb__632)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Elab_dDict.v_firstUnsolvedDictGoal ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__633) -> (let cands = ((v_dictCandidatesOf ec4) dtb__633) in (let createdOf = (match (Elab_dDict.v_firstUnsolvedDictGoalMeta ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__635) -> ((v_withMetaCreated ec4) dtb__635)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withMetaCreated ec4) dtb__631)
  | _ -> failwith "DT: impossible branch"
) in (match (Elab_dDict.v_firstUnsolvedDictGoalSpan ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__634) -> ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> (createdOf ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldCandidates (cands))) d)))) (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__634) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (dtb__633))) dtb__633))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> (createdOf ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldCandidates (cands))) d)))) ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (dtb__633))) dtb__633))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC (((v_unsolvedMessage ec4) dtb__631)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.extra") (fun (_u : int) -> ((((Elab_dClass.v_extraDefsOf globals) ec4) projSpans) ((B_dData_dList.v_append instDefs) defs))))) (fun (extra : Elab_dTypes.t_DtDef Core.t_List) -> (let allDefs0 = ((Base_dCompilerObs.v_obsPure "vuna.elab.rezonk") (fun (_u : int) -> ((v_rezonkDefs ec4) ((B_dData_dList.v_append instDefs) ((B_dData_dList.v_append extra) defs))))) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.main.show") (fun (_u : int) -> (((v_synthMainShow ec4) globals) allDefs0)))) (fun (allDefs : Elab_dTypes.t_DtDef Core.t_List) -> (let defsTblOut = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (x : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName x); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtDefType x) })) allDefs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) in (let globalsOut = ((B_dData_dList.v_map (fun (g : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf g)) defsTblOut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__636) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf g); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__636 }
  | B_dData_dMaybe.C_Maybe_Nothing -> g
  | _ -> failwith "DT: impossible branch"
))) globals) in (let _u = (if ((dtp_log_on 2) "Vunac.Elab.Driver") then (((dtp_log_emit 2) "Vunac.Elab.Driver") "extradefs-done") else 0) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.usage") (fun (_u : int) -> ((Elab_dUsage.v_checkProgramUsage ec4) allDefs)))) (fun (ec5 : Elab_dTypes.t_Ec) -> (let termInput = (((Elab_dTermination_dInput.v_elabTermInput datas1) (Elab_dTypes.v_ecClasses ec5)) allDefs) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.term") (fun (_u : int) -> ((((Elab_dTermination.v_checkTerminationGroups (B_dData_dTuple_dOps.v_firstOf termInput)) (B_dData_dTuple_dOps.v_secondOf termInput)) termAux) decls)))) (fun (_u : int) -> (let _u = (if ((dtp_log_on 2) "Vunac.Elab.Driver") then (((dtp_log_emit 2) "Vunac.Elab.Driver") "termination-done") else 0) in (Base_dDiagnostic.C_Check_OkC ({ Elab_dTypes.f_DtProgram_dtProgDatas = datas1; Elab_dTypes.f_DtProgram_dtProgDefs = allDefs; Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_ecGoals ec5); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_ecSols ec5); Elab_dTypes.f_DtProgram_dtProgGlobals = globalsOut; Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_ecInstList ec5); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_ecClasses ec5); Elab_dTypes.f_DtProgram_dtProgNext = (Elab_dTypes.v_ecNext ec5); Elab_dTypes.f_DtProgram_dtProgDepths = (Elab_dTypes.v_ecDepthRuns ec5); Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_ecWarnings ec5) }))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 872 "Vunac/Elab/Driver.vuna"
let v_elabProgramErrors = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> (let decls2 = ((v_maybeAddHasFieldInstances Elab_dBuiltinEnv.v_builtinGlobals) decls) in ((Base_dCheck.v_bind (Elab_dRecords.v_prepareDecls decls2)) (fun (p : (Elab_dRecords.t_RecordMeta Core.t_List, Frontend_dAst.t_Decl Core.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__637; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__638 } -> ((Base_dCheck.v_bind (Elab_dDerive.v_expandDerivings dtb__638)) (fun (ds2 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (((((v_elabProgramCoreWithAux true) Elab_dTypes.v_ecEmpty) Elab_dBuiltinEnv.v_builtinGlobals) dtb__637) ds2)) (fun (core : t_ElabCore) -> (let errs = (B_dData_dList.v_reverse (Elab_dTypes.v_ecErrors (core).f_ElabCore_coreEc)) in (if (Elab_dMeta.v_nonEmpty errs) then (Base_dDiagnostic.C_Check_OkC (errs)) else (match (((v_finishCore Core.C_List_Nil) ds2) core) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__639) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (dtb__639, Core.C_List_Nil))))
  | Base_dDiagnostic.C_Check_OkC (dtb__640) -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 1281 "Vunac/Elab/Driver.vuna"
let v_elabProgramGoWithAux = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (records : Elab_dRecords.t_RecordMeta Core.t_List) (termAux : Frontend_dAst.t_Decl Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (((((v_elabProgramCoreWithAux false) startEc) startGlobals) records) decls)) (fun (core : t_ElabCore) -> ((Base_dCompilerObs.v_obsCheck "vuna.elab.tail") (fun (_u : int) -> (((v_finishCore termAux) decls) core))))))

# 908 "Vunac/Elab/Driver.vuna"
let v_elabProgramFullWithAux = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (termAux : Frontend_dAst.t_Decl Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) -> (let decls2 = ((v_maybeAddHasFieldInstances startGlobals) decls) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.prepare") (fun (_u : int) -> ((Elab_dRecords.v_prepareDeclsWith termAux) decls2)))) (fun (p : (Elab_dRecords.t_RecordMeta Core.t_List, Frontend_dAst.t_Decl Core.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__641; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__642 } -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.deriving") (fun (_u : int) -> (Elab_dDerive.v_expandDerivings dtb__642)))) (fun (ds2 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.prepare") (fun (_u : int) -> (Elab_dRecords.v_prepareDecls termAux)))) (fun (ap : (Elab_dRecords.t_RecordMeta Core.t_List, Frontend_dAst.t_Decl Core.t_List) B_dData_dTuple.t_Tuple2) -> (match ap with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__643; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__644 } -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.deriving") (fun (_u : int) -> (Elab_dDerive.v_expandDerivings dtb__644)))) (fun (ads2 : Frontend_dAst.t_Decl Core.t_List) -> (((((v_elabProgramGoWithAux startEc) startGlobals) dtb__641) ads2) ds2)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))

# 902 "Vunac/Elab/Driver.vuna"
let v_elabProgramFullWith = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) -> ((((v_elabProgramFullWithAux startEc) startGlobals) Core.C_List_Nil) decls))

# 928 "Vunac/Elab/Driver.vuna"
let v_elabProgramGoWith = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (records : Elab_dRecords.t_RecordMeta Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) -> (((((v_elabProgramGoWithAux startEc) startGlobals) records) Core.C_List_Nil) decls))

# 858 "Vunac/Elab/Driver.vuna"
let v_elabProgramFull = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> (let decls2 = ((v_maybeAddHasFieldInstances Elab_dBuiltinEnv.v_builtinGlobals) decls) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.prepare") (fun (_u : int) -> (Elab_dRecords.v_prepareDecls decls2)))) (fun (p : (Elab_dRecords.t_RecordMeta Core.t_List, Frontend_dAst.t_Decl Core.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__645; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__646 } -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.deriving") (fun (_u : int) -> (Elab_dDerive.v_expandDerivings dtb__646)))) (fun (ds2 : Frontend_dAst.t_Decl Core.t_List) -> ((((v_elabProgramGoWith Elab_dTypes.v_ecEmpty) Elab_dBuiltinEnv.v_builtinGlobals) dtb__645) ds2)))
  | _ -> failwith "DT: impossible branch"
)))))

# 897 "Vunac/Elab/Driver.vuna"
let v_elabProgramGo = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> ((((v_elabProgramGoWith Elab_dTypes.v_ecEmpty) Elab_dBuiltinEnv.v_builtinGlobals) Core.C_List_Nil) decls))

# 1521 "Vunac/Elab/Driver.vuna"
let v_goalsOfProgram = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (v_elabProgramFull decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let ec = (B_dData_dTuple_dOps.v_firstOf (v_ecOfProgram prog)) in (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_map (v_goalInfoOf ec)) (Elab_dTypes.v_dtProgGoals prog))))))))

# 1560 "Vunac/Elab/Driver.vuna"
let v_elabProgram = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (v_elabProgramFull decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtProgDatas prog); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtProgDefs prog) })))))

# 204 "Vunac/Elab/Driver.vuna"
let v_declDictName = (fun (p : t_DeclDictBinder) -> (match p with
  | { f_DeclDictBinder_declDictName = dtb__647; f_DeclDictBinder_declDictLevel = dtb__648; f_DeclDictBinder_declDictDom = dtb__649 } -> dtb__647
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vunac/Elab/Driver.vuna"
let v_declDictLevel = (fun (p : t_DeclDictBinder) -> (match p with
  | { f_DeclDictBinder_declDictName = dtb__650; f_DeclDictBinder_declDictLevel = dtb__651; f_DeclDictBinder_declDictDom = dtb__652 } -> dtb__651
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vunac/Elab/Driver.vuna"
let v_declDictDom = (fun (p : t_DeclDictBinder) -> (match p with
  | { f_DeclDictBinder_declDictName = dtb__653; f_DeclDictBinder_declDictLevel = dtb__654; f_DeclDictBinder_declDictDom = dtb__655 } -> dtb__655
  | _ -> failwith "DT: impossible branch"
))

# 236 "Vunac/Elab/Driver.vuna"
let v_dictSubstMeta = (fun (p : t_DictSubst) -> (match p with
  | { f_DictSubst_dictSubstMeta = dtb__656; f_DictSubst_dictSubstName = dtb__657; f_DictSubst_dictSubstQ = dtb__658 } -> dtb__656
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vunac/Elab/Driver.vuna"
let v_dictSubstName = (fun (p : t_DictSubst) -> (match p with
  | { f_DictSubst_dictSubstMeta = dtb__659; f_DictSubst_dictSubstName = dtb__660; f_DictSubst_dictSubstQ = dtb__661 } -> dtb__660
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vunac/Elab/Driver.vuna"
let v_dictSubstQ = (fun (p : t_DictSubst) -> (match p with
  | { f_DictSubst_dictSubstMeta = dtb__662; f_DictSubst_dictSubstName = dtb__663; f_DictSubst_dictSubstQ = dtb__664 } -> dtb__664
  | _ -> failwith "DT: impossible branch"
))

# 934 "Vunac/Elab/Driver.vuna"
let v_coreDatas = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__665; f_ElabCore_coreEc = dtb__666; f_ElabCore_coreDefs = dtb__667; f_ElabCore_coreInstDefs = dtb__668; f_ElabCore_coreGlobals = dtb__669; f_ElabCore_coreProjSpans = dtb__670 } -> dtb__665
  | _ -> failwith "DT: impossible branch"
))

# 935 "Vunac/Elab/Driver.vuna"
let v_coreEc = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__671; f_ElabCore_coreEc = dtb__672; f_ElabCore_coreDefs = dtb__673; f_ElabCore_coreInstDefs = dtb__674; f_ElabCore_coreGlobals = dtb__675; f_ElabCore_coreProjSpans = dtb__676 } -> dtb__672
  | _ -> failwith "DT: impossible branch"
))

# 936 "Vunac/Elab/Driver.vuna"
let v_coreDefs = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__677; f_ElabCore_coreEc = dtb__678; f_ElabCore_coreDefs = dtb__679; f_ElabCore_coreInstDefs = dtb__680; f_ElabCore_coreGlobals = dtb__681; f_ElabCore_coreProjSpans = dtb__682 } -> dtb__679
  | _ -> failwith "DT: impossible branch"
))

# 937 "Vunac/Elab/Driver.vuna"
let v_coreInstDefs = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__683; f_ElabCore_coreEc = dtb__684; f_ElabCore_coreDefs = dtb__685; f_ElabCore_coreInstDefs = dtb__686; f_ElabCore_coreGlobals = dtb__687; f_ElabCore_coreProjSpans = dtb__688 } -> dtb__686
  | _ -> failwith "DT: impossible branch"
))

# 938 "Vunac/Elab/Driver.vuna"
let v_coreGlobals = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__689; f_ElabCore_coreEc = dtb__690; f_ElabCore_coreDefs = dtb__691; f_ElabCore_coreInstDefs = dtb__692; f_ElabCore_coreGlobals = dtb__693; f_ElabCore_coreProjSpans = dtb__694 } -> dtb__693
  | _ -> failwith "DT: impossible branch"
))

# 939 "Vunac/Elab/Driver.vuna"
let v_coreProjSpans = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__695; f_ElabCore_coreEc = dtb__696; f_ElabCore_coreDefs = dtb__697; f_ElabCore_coreInstDefs = dtb__698; f_ElabCore_coreGlobals = dtb__699; f_ElabCore_coreProjSpans = dtb__700 } -> dtb__700
  | _ -> failwith "DT: impossible branch"
))

# 1446 "Vunac/Elab/Driver.vuna"
let v_dtGoalInfoSpan = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__701; f_DtGoalInfo_dtGoalInfoGoal = dtb__702; f_DtGoalInfo_dtGoalInfoCtx = dtb__703; f_DtGoalInfo_dtGoalInfoName = dtb__704; f_DtGoalInfo_dtGoalInfoSplits = dtb__705 } -> dtb__701
  | _ -> failwith "DT: impossible branch"
))

# 1447 "Vunac/Elab/Driver.vuna"
let v_dtGoalInfoGoal = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__706; f_DtGoalInfo_dtGoalInfoGoal = dtb__707; f_DtGoalInfo_dtGoalInfoCtx = dtb__708; f_DtGoalInfo_dtGoalInfoName = dtb__709; f_DtGoalInfo_dtGoalInfoSplits = dtb__710 } -> dtb__707
  | _ -> failwith "DT: impossible branch"
))

# 1448 "Vunac/Elab/Driver.vuna"
let v_dtGoalInfoCtx = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__711; f_DtGoalInfo_dtGoalInfoGoal = dtb__712; f_DtGoalInfo_dtGoalInfoCtx = dtb__713; f_DtGoalInfo_dtGoalInfoName = dtb__714; f_DtGoalInfo_dtGoalInfoSplits = dtb__715 } -> dtb__713
  | _ -> failwith "DT: impossible branch"
))

# 1449 "Vunac/Elab/Driver.vuna"
let v_dtGoalInfoName = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__716; f_DtGoalInfo_dtGoalInfoGoal = dtb__717; f_DtGoalInfo_dtGoalInfoCtx = dtb__718; f_DtGoalInfo_dtGoalInfoName = dtb__719; f_DtGoalInfo_dtGoalInfoSplits = dtb__720 } -> dtb__719
  | _ -> failwith "DT: impossible branch"
))

# 1451 "Vunac/Elab/Driver.vuna"
let v_dtGoalInfoSplits = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__721; f_DtGoalInfo_dtGoalInfoGoal = dtb__722; f_DtGoalInfo_dtGoalInfoCtx = dtb__723; f_DtGoalInfo_dtGoalInfoName = dtb__724; f_DtGoalInfo_dtGoalInfoSplits = dtb__725 } -> dtb__725
  | _ -> failwith "DT: impossible branch"
))

# 1479 "Vunac/Elab/Driver.vuna"
let v_dtLocalInfoName = (fun (p : t_DtLocalBindInfo) -> (match p with
  | { f_DtLocalBindInfo_dtLocalInfoName = dtb__726; f_DtLocalBindInfo_dtLocalInfoSpan = dtb__727; f_DtLocalBindInfo_dtLocalInfoType = dtb__728 } -> dtb__726
  | _ -> failwith "DT: impossible branch"
))

# 1480 "Vunac/Elab/Driver.vuna"
let v_dtLocalInfoSpan = (fun (p : t_DtLocalBindInfo) -> (match p with
  | { f_DtLocalBindInfo_dtLocalInfoName = dtb__729; f_DtLocalBindInfo_dtLocalInfoSpan = dtb__730; f_DtLocalBindInfo_dtLocalInfoType = dtb__731 } -> dtb__730
  | _ -> failwith "DT: impossible branch"
))

# 1481 "Vunac/Elab/Driver.vuna"
let v_dtLocalInfoType = (fun (p : t_DtLocalBindInfo) -> (match p with
  | { f_DtLocalBindInfo_dtLocalInfoName = dtb__732; f_DtLocalBindInfo_dtLocalInfoSpan = dtb__733; f_DtLocalBindInfo_dtLocalInfoType = dtb__734 } -> dtb__734
  | _ -> failwith "DT: impossible branch"
))

# 1494 "Vunac/Elab/Driver.vuna"
let v_dtElabGoals = (fun (p : t_DtElabInfo) -> (match p with
  | { f_DtElabInfo_dtElabGoals = dtb__735; f_DtElabInfo_dtElabLocals = dtb__736 } -> dtb__735
  | _ -> failwith "DT: impossible branch"
))

# 1495 "Vunac/Elab/Driver.vuna"
let v_dtElabLocals = (fun (p : t_DtElabInfo) -> (match p with
  | { f_DtElabInfo_dtElabGoals = dtb__737; f_DtElabInfo_dtElabLocals = dtb__738 } -> dtb__738
  | _ -> failwith "DT: impossible branch"
))
