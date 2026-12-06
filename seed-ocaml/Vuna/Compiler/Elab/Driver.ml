open Vuna_runtime
type t_DeclDictBinder = { f_DeclDictBinder_declDictName : string; f_DeclDictBinder_declDictLevel : int; f_DeclDictBinder_declDictDom : Core_dTerm.t_Value }
and t_DictSubst = { f_DictSubst_dictSubstMeta : int; f_DictSubst_dictSubstName : string; f_DictSubst_dictSubstQ : int }
and t_ElabCore = { f_ElabCore_coreDatas : Elab_dTypes.t_DtData B_dData_dList.t_List; f_ElabCore_coreEc : Elab_dTypes.t_Ec; f_ElabCore_coreDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List; f_ElabCore_coreInstDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List; f_ElabCore_coreGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_ElabCore_coreProjSpans : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }
and t_DtGoalInfo = { f_DtGoalInfo_dtGoalInfoSpan : Base_dLoc.t_Span; f_DtGoalInfo_dtGoalInfoGoal : string; f_DtGoalInfo_dtGoalInfoCtx : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_DtGoalInfo_dtGoalInfoName : string; f_DtGoalInfo_dtGoalInfoSplits : (string, Elab_dTypes.t_DtSplit) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }
and t_DtLocalBindInfo = { f_DtLocalBindInfo_dtLocalInfoName : string; f_DtLocalBindInfo_dtLocalInfoSpan : Base_dLoc.t_Span; f_DtLocalBindInfo_dtLocalInfoType : string }
and t_DtElabInfo = { f_DtElabInfo_dtElabGoals : t_DtGoalInfo B_dData_dList.t_List; f_DtElabInfo_dtElabLocals : t_DtLocalBindInfo B_dData_dList.t_List }

# 43 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_countNames = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (let cur = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__0) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> dtb__2
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
) in ((v_countNames dtb__1) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__0) (cur + 1)) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 37 "Vuna/Compiler/Elab/Driver.vuna"
let v_showCounters = (fun (names : string B_dData_dList.t_List) -> ((B_dData_dString.v_join ",") ((B_dData_dList.v_map (fun (p : (string, int) B_dData_dTuple.t_Tuple2) -> (String.concat "" [((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); "="; ((B_dClass_dInterp.v_interp (B_dClass_dInterp.v_Interp_u51011357a64af849_ua B_dData_dInt.v_Show_u5d50346ebccee41e_uInt)) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))]))) ((B_dData_dSort.v_sortBy (fun (a : (string, int) B_dData_dTuple.t_Tuple2) (b : (string, int) B_dData_dTuple.t_Tuple2) -> (((B_dClass_dOrd.v__x60_ B_dData_dString.v_Ord_u771918f7a616b309_uString) (B_dData_dTuple_dOps.v_firstOf (Obj.magic a))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic b))))) (B_dContainer_dHashMap.v_toList ((v_countNames names) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))))))

# 111 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_leadingImplicitCtxGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TPi (dtb__3, dtb__4, dtb__5, dtb__6, dtb__7) -> (if dtb__4 then (let domVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc0)) dtb__6) in ((v_leadingImplicitCtxGo (((Elab_dTypes.v_ctxBindValue dtb__3) domVal) mc0)) dtb__7)) else mc0)
  | _ -> mc0
))

# 108 "Vuna/Compiler/Elab/Driver.vuna"
let v_leadingImplicitCtx = (fun (ty0 : Core_dTerm.t_Term) -> ((v_leadingImplicitCtxGo Elab_dTypes.v_emptyCtx) ty0))

# 151 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_splitMemberCtx = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (let r = (v_splitMemberCtx dtb__9) in (if (Frontend_dName.v_isMemberConstraintExpr dtb__8) then { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__8, (B_dData_dTuple_dOps.v_firstOf r))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf r) } else { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (dtb__8, (B_dData_dTuple_dOps.v_secondOf r))) }))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 160 "Vuna/Compiler/Elab/Driver.vuna"
let v_memberSugarExpr = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__10, dtb__11, dtb__12) -> (match dtb__10 with
  | Frontend_dAst.C_Expr_EVar (dtb__13, dtb__14) -> (match dtb__11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16) -> (match dtb__16 with
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (match dtb__18 with
  | B_dData_dList.C_List__x58__x58_ (dtb__19, dtb__20) -> (match dtb__20 with
  | B_dData_dList.C_List_Nil -> (if (dtb__13 = Base_dIntrinsics.v_effMemberFamilyName) then (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__13, dtb__14)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effNamedName, dtb__12)), (B_dData_dList.C_List__x58__x58_ (dtb__15, (B_dData_dList.C_List__x58__x58_ (dtb__17, B_dData_dList.C_List_Nil)))), dtb__12)), (B_dData_dList.C_List__x58__x58_ (dtb__19, B_dData_dList.C_List_Nil)))), dtb__12)) else mc1)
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

# 168 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_elabMemberConstraintDoms = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc4 : Base_dLoc.t_Span) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> ((Base_dCommon.v_bind ((((Elab_dTerm.v_checkType mc0) mc1) mc2) ((v_memberSugarExpr mc2) dtb__21))) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__23; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__24; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__25 } -> ((Base_dCommon.v_bind (((((v_elabMemberConstraintDoms mc0) mc1) dtb__25) dtb__22) mc4)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__26; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__27 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__26)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__27 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Elab/Driver.vuna"
let v_sigMemberName = (fun (k : int) -> ("_member" ^ (string_of_int k)))

# 190 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_prependSigMembers = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (Core_dTerm.C_Term_TPi ((v_sigMemberName mc2), true, Core_dTerm.C_Rig_Rig0, dtb__28, (((v_prependSigMembers mc0) dtb__29) (mc2 + 1))))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_insertSigMembersRev = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> ((((v_insertSigMembersRev (((((Core_dTerm.v_insertImplicitBinder (v_sigMemberName mc2)) mc3) Core_dTerm.C_Rig_Rig0) dtb__30) mc0)) dtb__31) (mc2 - 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Compiler/Elab/Driver.vuna"
let v_insertSigMembers = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> (if (mc2 <= 0) then (((v_prependSigMembers mc0) mc1) 0) else ((((v_insertSigMembersRev mc0) mc1) ((B_dData_dList.v_length mc1) - 1)) (mc2 - 1)))
))

# 231 "Vuna/Compiler/Elab/Driver.vuna"
let v_sigDictName = (fun (k : int) -> ("_ctx" ^ (string_of_int k)))

# 221 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_prependSigDicts = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (Core_dTerm.C_Term_TPi ((v_sigDictName mc2), true, Core_dTerm.C_Rig_RigOmega, dtb__32, (((v_prependSigDicts mc0) dtb__33) (mc2 + 1))))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_insertSigDictsRev = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> ((((v_insertSigDictsRev ((((Core_dTerm.v_insertDictBinder (v_sigDictName mc2)) mc3) dtb__34) mc0)) dtb__35) (mc2 - 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Compiler/Elab/Driver.vuna"
let v_insertSigDicts = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> (if (mc2 <= 0) then (((v_prependSigDicts mc0) mc1) 0) else ((((v_insertSigDictsRev mc0) mc1) ((B_dData_dList.v_length mc1) - 1)) (mc2 - 1)))
))

# 125 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabSigDictBinders = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Term) (mc3 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc4 : Base_dLoc.t_Span) -> (match mc3 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> (let split = (v_splitMemberCtx mc3) in (let memberExprs = (B_dData_dTuple_dOps.v_firstOf split) in (let otherExprs = (B_dData_dTuple_dOps.v_secondOf split) in (let leadCtx = (v_leadingImplicitCtx mc2) in ((Base_dCommon.v_bind ((Elab_dClass.v_constraintPartsOf mc4) otherExprs)) (fun (parts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((((Elab_dClass.v_elabConstraintDomains (Elab_dTypes.v_ecClasses mc1)) mc0) leadCtx) parts) mc4) mc1)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((((v_elabMemberConstraintDoms mc0) leadCtx) (B_dData_dTuple_dOps.v_secondOf q)) memberExprs) mc4)) (fun (m : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (let doms = (B_dData_dTuple_dOps.v_firstOf q) in (let _uec1 = (B_dData_dTuple_dOps.v_secondOf q) in (let memberDoms = (B_dData_dTuple_dOps.v_firstOf m) in (let ec2 = (B_dData_dTuple_dOps.v_secondOf m) in (let ty1 = (((v_insertSigDicts mc2) doms) (Elab_dClass.v_leadingImplicitCount mc2)) in (let ty2 = (((v_insertSigMembers ty1) memberDoms) (Elab_dClass.v_leadingImplicitCount ty1)) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ty2; B_dData_dTuple.f_Tuple2_t2_u1 = ec2 }))))))))))))))))))
))

# 90 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_elabSigsGo = (fun (mc0 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ec) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (match dtb__36 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__38; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__39; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__40; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__41 } -> ((Base_dCommon.v_bind ((((Elab_dTerm.v_checkType mc1) Elab_dTypes.v_emptyCtx) mc2) dtb__40)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__42; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__43; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__44 } -> ((Base_dCommon.v_bind (((((v_elabSigDictBinders mc1) dtb__44) dtb__42) dtb__39) dtb__41)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__45; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__46 } -> (let sigTy0 = (((Elab_dMeta.v_zonkTerm dtb__46) 0) dtb__45) in ((((v_elabSigsGo dtb__37) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__38; B_dData_dTuple.f_Tuple2_t2_u1 = sigTy0 }, mc1))) ((Elab_dTypes.v_ecPutGlobalsTbl dtb__46) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__38) sigTy0) (Elab_dTypes.v_ecGlobalsTbl dtb__46)))) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__38; B_dData_dTuple.f_Tuple2_t2_u1 = sigTy0 }, mc3))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append mc1) (B_dData_dList.v_reverse mc3)); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabSigs = (fun (sigs : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((v_elabSigsGo sigs) globals) ((Elab_dTypes.v_ecSetGlobalsComplete ((Elab_dTypes.v_ecPutGlobalsTbl ec) (Elab_dMeta.v_globalsTableOf globals))) true)) B_dData_dList.C_List_Nil))

# 249 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_declaredDictBindersGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Core_dTerm.t_Term) (mc3 : t_DeclDictBinder B_dData_dList.t_List) -> (match mc2 with
  | Core_dTerm.C_Term_TPi (dtb__47, dtb__48, dtb__49, dtb__50, dtb__51) -> (if dtb__48 then (let domVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc1)) dtb__50) in (let acc2 = (if ((Elab_dDict.v_isDictDomain mc0) domVal) then (B_dData_dList.C_List__x58__x58_ ({ f_DeclDictBinder_declDictName = dtb__47; f_DeclDictBinder_declDictLevel = (Elab_dTypes.v_ctxDepth mc1); f_DeclDictBinder_declDictDom = domVal }, mc3)) else mc3) in ((((v_declaredDictBindersGo mc0) (((Elab_dTypes.v_ctxBindValue dtb__47) domVal) mc1)) dtb__51) acc2))) else (B_dData_dList.v_reverse mc3))
  | _ -> (B_dData_dList.v_reverse mc3)
))

# 246 "Vuna/Compiler/Elab/Driver.vuna"
let v_declaredDictBinders = (fun (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Term) -> ((((v_declaredDictBindersGo ec) Elab_dTypes.v_emptyCtx) ty) B_dData_dList.C_List_Nil))

# 307 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictDomMatches = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) 0) ((Elab_dTypes.v_forceVal ec) a)) ((Elab_dTypes.v_forceVal ec) b)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__52) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__53) -> false
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_firstMatchDictBinder = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : t_DeclDictBinder B_dData_dList.t_List) (mc2 : Core_dTerm.t_Value) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (if (((v_dictDomMatches mc0) (dtb__54).f_DeclDictBinder_declDictDom) mc2) then (B_dData_dMaybe.C_Maybe_Just (dtb__54)) else (((v_firstMatchDictBinder mc0) dtb__55) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_solveDeclaredDictGoalsGo = (fun (ec : Elab_dTypes.t_Ec) (binders : t_DeclDictBinder B_dData_dList.t_List) (goals : Elab_dTypes.t_Constraint B_dData_dList.t_List) (kept : Elab_dTypes.t_Constraint B_dData_dList.t_List) (acc : t_DictSubst B_dData_dList.t_List) -> (let nd_uscrut5 = goals in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__56, dtb__57) -> (match dtb__56 with
  | { Elab_dTypes.f_Constraint_conId = dtb__58; Elab_dTypes.f_Constraint_conKind = dtb__59; Elab_dTypes.f_Constraint_conMeta = dtb__60; Elab_dTypes.f_Constraint_conDom = dtb__61; Elab_dTypes.f_Constraint_conSpan = dtb__62; Elab_dTypes.f_Constraint_conDepth = dtb__63 } -> (match ((Core_dTerm.v_metaLookup dtb__60) (Elab_dTypes.v_ecSolTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> (((((v_solveDeclaredDictGoalsGo ec) binders) dtb__57) (B_dData_dList.C_List__x58__x58_ (dtb__56, kept))) acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_firstMatchDictBinder ec) binders) dtb__61) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_solveDeclaredDictGoalsGo ec) binders) dtb__57) (B_dData_dList.C_List__x58__x58_ (dtb__56, kept))) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (let q = ((dtb__65).f_DeclDictBinder_declDictLevel + 1) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) ((dtb__65).f_DeclDictBinder_declDictLevel + 1)) dtb__60) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ((dtb__65).f_DeclDictBinder_declDictName, (dtb__65).f_DeclDictBinder_declDictLevel, B_dData_dList.C_List_Nil))))) with
  | Base_dDiagnostic.C_Check_OkC (dtb__66) -> (((((v_solveDeclaredDictGoalsGo ((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__66))) binders) dtb__57) kept) (B_dData_dList.C_List__x58__x58_ ({ f_DictSubst_dictSubstMeta = dtb__60; f_DictSubst_dictSubstName = (dtb__65).f_DeclDictBinder_declDictName; f_DictSubst_dictSubstQ = q }, acc)))
  | Base_dDiagnostic.C_Check_ErrC (dtb__67) -> (((((v_solveDeclaredDictGoalsGo ec) binders) dtb__57) (B_dData_dList.C_List__x58__x58_ (dtb__56, kept))) acc)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dTypes.v_ecPutPending ec) (B_dData_dList.v_reverse kept)) }
  | _ -> failwith "DT: impossible branch"
)))

# 313 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_applyDeclaredDictSubsts = (fun (mc0 : t_DictSubst B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__68, dtb__69) -> ((v_applyDeclaredDictSubsts dtb__69) ((((Core_dTerm.v_substMetaVar (dtb__68).f_DictSubst_dictSubstMeta) (dtb__68).f_DictSubst_dictSubstName) (dtb__68).f_DictSubst_dictSubstQ) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Compiler/Elab/Driver.vuna"
let v_solveDeclaredDictGoals = (fun (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Term) (body : Core_dTerm.t_Term) -> (match (Elab_dTypes.v_ecPendingList ec) with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = ec }
  | _ -> (match ((v_declaredDictBinders ec) ty) with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = ec }
  | dtb__70 -> (let solved = (((((v_solveDeclaredDictGoalsGo ec) dtb__70) (Elab_dTypes.v_ecPendingList ec)) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyDeclaredDictSubsts (B_dData_dTuple_dOps.v_firstOf solved)) body); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf solved) })
)
))

# 323 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_clausesTblGo = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (match dtb__71 with
  | Frontend_dAst.C_Decl_DFun (dtb__73, dtb__74, dtb__75, dtb__76) -> (let cur = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__73) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__77) -> dtb__77
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in ((v_clausesTblGo dtb__72) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__73) ((B_dData_dList.v_append cur) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__74; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__75 }, B_dData_dList.C_List_Nil)))) mc1)))
  | _ -> ((v_clausesTblGo dtb__72) mc1)
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 320 "Vuna/Compiler/Elab/Driver.vuna"
let v_clausesTblOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_clausesTblGo decls) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 336 "Vuna/Compiler/Elab/Driver.vuna"
let v_clausesOfTbl = (fun (ec : Elab_dTypes.t_Ec) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (ec).Elab_dTypes.f_Ec_ecClausesTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__78) -> dtb__78
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dAst.v_clausesFor decls) name)
  | _ -> failwith "DT: impossible branch"
))

# 342 "Vuna/Compiler/Elab/Driver.vuna"
let v_defAlreadyDone = (fun (name : string) (ec : Elab_dTypes.t_Ec) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (Elab_dTypes.v_ecDefTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Compiler/Elab/Driver.vuna"
let v_defBodyPair = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__80 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Elab/Driver.vuna"
let v_defBodyPairs = (fun (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((B_dData_dList.v_mapMaybe v_defBodyPair) defs))

# 472 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_checkAllDefinedGo = (fun (mc0 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, Base_dLoc.t_Span) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (match dtb__81 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__83; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__84; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__85; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__86 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__83) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__87) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__83) mc2) then (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__87) (Base_dErrorCatalog_dElab.C_TcError_AxiomWithDefinition (dtb__83))) dtb__83) else ((((v_checkAllDefinedGo dtb__82) mc1) mc2) mc3))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__83) mc2) then (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__83) mc1) then ((((v_checkAllDefinedGo dtb__82) mc1) mc2) mc3) else (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan dtb__86) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_SignatureNoDef (dtb__83))) (((dtp_arrayInsertAt [||]) 0) dtb__83)))))) else (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan dtb__86) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_SignatureNoDef (dtb__83))) (((dtp_arrayInsertAt [||]) 0) dtb__83))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 491 "Vuna/Compiler/Elab/Driver.vuna"
let v_funNamesTbl = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (B_dContainer_dHashMap.v_ofNames (Elab_dTermination.v_dfunNames decls)))

# 499 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_axiomSpanPairs = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__88, dtb__89) -> (match dtb__88 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__90, dtb__91, dtb__92) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__90; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__92) }, (v_axiomSpanPairs dtb__89)))
  | Frontend_dAst.C_Decl_DExtern (dtb__93, dtb__94, dtb__95, dtb__96) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__93; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__96) }, (v_axiomSpanPairs dtb__89)))
  | Frontend_dAst.C_Decl_DData (dtb__97, dtb__98, dtb__99, dtb__100, dtb__101, dtb__102, dtb__103, dtb__104, dtb__105, dtb__106) -> (v_axiomSpanPairs dtb__89)
  | Frontend_dAst.C_Decl_DSig (dtb__107, dtb__108, dtb__109, dtb__110) -> (v_axiomSpanPairs dtb__89)
  | Frontend_dAst.C_Decl_DFun (dtb__111, dtb__112, dtb__113, dtb__114) -> (v_axiomSpanPairs dtb__89)
  | Frontend_dAst.C_Decl_DRecord (dtb__115, dtb__116, dtb__117, dtb__118, dtb__119, dtb__120, dtb__121) -> (v_axiomSpanPairs dtb__89)
  | Frontend_dAst.C_Decl_DClass (dtb__122, dtb__123, dtb__124, dtb__125, dtb__126) -> (v_axiomSpanPairs dtb__89)
  | Frontend_dAst.C_Decl_DInstance (dtb__127, dtb__128, dtb__129, dtb__130) -> (v_axiomSpanPairs dtb__89)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 496 "Vuna/Compiler/Elab/Driver.vuna"
let v_axiomSpansTbl = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (v_axiomSpanPairs decls)))

# 464 "Vuna/Compiler/Elab/Driver.vuna"
let v_checkAllDefined = (fun (sigs : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((((v_checkAllDefinedGo sigs) (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) globals))) (v_funNamesTbl decls)) (v_axiomSpansTbl decls)))

# 512 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_hasFunClause = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__131, dtb__132) -> (match dtb__131 with
  | Frontend_dAst.C_Decl_DFun (dtb__133, dtb__134, dtb__135, dtb__136) -> (if (dtb__133 = mc0) then true else ((v_hasFunClause mc0) dtb__132))
  | _ -> ((v_hasFunClause mc0) dtb__132)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 520 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_axiomSpanOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (match dtb__137 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__139, dtb__140, dtb__141) -> (if (dtb__139 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__141))) else ((v_axiomSpanOf mc0) dtb__138))
  | Frontend_dAst.C_Decl_DExtern (dtb__142, dtb__143, dtb__144, dtb__145) -> (if (dtb__142 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__145))) else ((v_axiomSpanOf mc0) dtb__138))
  | Frontend_dAst.C_Decl_DData (dtb__146, dtb__147, dtb__148, dtb__149, dtb__150, dtb__151, dtb__152, dtb__153, dtb__154, dtb__155) -> ((v_axiomSpanOf mc0) dtb__138)
  | Frontend_dAst.C_Decl_DSig (dtb__156, dtb__157, dtb__158, dtb__159) -> ((v_axiomSpanOf mc0) dtb__138)
  | Frontend_dAst.C_Decl_DFun (dtb__160, dtb__161, dtb__162, dtb__163) -> ((v_axiomSpanOf mc0) dtb__138)
  | Frontend_dAst.C_Decl_DRecord (dtb__164, dtb__165, dtb__166, dtb__167, dtb__168, dtb__169, dtb__170) -> ((v_axiomSpanOf mc0) dtb__138)
  | Frontend_dAst.C_Decl_DClass (dtb__171, dtb__172, dtb__173, dtb__174, dtb__175) -> ((v_axiomSpanOf mc0) dtb__138)
  | Frontend_dAst.C_Decl_DInstance (dtb__176, dtb__177, dtb__178, dtb__179) -> ((v_axiomSpanOf mc0) dtb__138)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 568 "Vuna/Compiler/Elab/Driver.vuna"
let v_checkExternArrayElem = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__180) -> (match dtb__180 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__181, dtb__182) -> (if (Base_dIntrinsics.v_isFfiScalarName dtb__181) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported (("Array " ^ dtb__181)))) dtb__181))
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("Array element is not a basic type"))) "array-element")
)
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("Array element is not a basic type"))) "array-element")
))

# 555 "Vuna/Compiler/Elab/Driver.vuna"
let v_checkExternDomain = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__183) -> (match dtb__183 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__184, dtb__185) -> (if (Base_dIntrinsics.v_isFfiScalarName dtb__184) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (dtb__184 = "Array") then (let nd_uscrut5 = dtb__185 in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__186, dtb__187) -> (match dtb__187 with
  | B_dData_dList.C_List_Nil -> ((v_checkExternArrayElem mc0) dtb__186)
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("Array needs one type argument"))) "Array")
)
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("Array needs one type argument"))) "Array")
)) else (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported (dtb__184))) dtb__184)))
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("non-global type"))) "non-global")
)
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("non-basic type"))) "non-basic")
))

# 539 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_checkExternValue = (fun (mc0 : Base_dLoc.t_Span) (mc1 : int) (mc2 : int) (mc3 : Core_dTerm.t_Value) -> (match mc3 with
  | Core_dTerm.C_Value_VPi (dtb__188, dtb__189, dtb__190, dtb__191, dtb__192) -> (if (mc1 <= 0) then (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("too many parameters"))) "too many parameters") else (if dtb__189 then (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("implicit parameter"))) "implicit parameter") else ((Base_dCommon.v_bind ((v_checkExternDomain mc0) dtb__191)) (fun (_u : int) -> ((((v_checkExternValue mc0) (mc1 - 1)) (mc2 + 1)) ((Core_dEval.v_applyClosure dtb__192) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__188, mc2, B_dData_dList.C_List_Nil))))))))))
  | _ -> (if (mc1 <= 0) then (((Base_dErrorCatalog_dElab.v_tcErr1 mc0) (Base_dErrorCatalog_dElab.C_TcError_FfiTypeUnsupported ("too many parameters"))) "too many parameters") else ((v_checkExternDomain mc0) mc3))
))

# 536 "Vuna/Compiler/Elab/Driver.vuna"
let v_checkExternTy = (fun (sp : Base_dLoc.t_Span) (tyTerm : Core_dTerm.t_Term) -> ((((v_checkExternValue sp) 64) 0) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm)))

# 592 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_allReplCtors = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__193, dtb__194) -> ((B_dData_dList.v_append (Elab_dTypes.v_dtDataCtors dtb__193)) (v_allReplCtors dtb__194))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 634 "Vuna/Compiler/Elab/Driver.vuna"
let v_replShortName = (fun (g : string) -> (Base_dLoc.v_lastSeg g))

# 644 "Vuna/Compiler/Elab/Driver.vuna"
let v_appendLastTerm = (fun (xs : Core_dTerm.t_Term B_dData_dList.t_List) (x : Core_dTerm.t_Term) -> ((B_dData_dList.v_append xs) (B_dData_dList.C_List__x58__x58_ (x, B_dData_dList.C_List_Nil))))

# 637 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_spineOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__195, dtb__196, dtb__197, dtb__198) -> (match (v_spineOf dtb__195) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__199; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__200 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__199; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_appendLastTerm dtb__200) dtb__196) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp (dtb__195, dtb__196, dtb__197, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 648 "Vuna/Compiler/Elab/Driver.vuna"
let v_replNatZeroName = "Base.Data.Nat.Nat.Zero"

# 652 "Vuna/Compiler/Elab/Driver.vuna"
let v_replNatSuccName = "Base.Data.Nat.Nat.Succ"

# 795 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_zipKeptArgs = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__201, dtb__202) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__203, dtb__204) -> (match dtb__203 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__205; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__206 } -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf dtb__201)) then ((v_zipKeptArgs dtb__202) dtb__204) else (B_dData_dList.C_List__x58__x58_ (dtb__205, ((v_zipKeptArgs dtb__202) dtb__204))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 789 "Vuna/Compiler/Elab/Driver.vuna"
let v_keptCtorArgs = (fun (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match ((Elab_dMeta.v_findCtorIn c) ctors) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) args)
  | B_dData_dMaybe.C_Maybe_Just (dtb__207) -> ((v_zipKeptArgs (Elab_dTypes.v_dtCtorTelescope dtb__207)) args)
  | _ -> failwith "DT: impossible branch"
))

# 655 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_replNatValue = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match t with
  | Core_dTerm.C_Term_TCon (dtb__208, dtb__209) -> (if (dtb__208 = v_replNatZeroName) then (B_dData_dMaybe.C_Maybe_Just (0)) else (if (dtb__208 = v_replNatSuccName) then (let nd_uscrut5 = (((v_keptCtorArgs ctors) dtb__208) dtb__209) in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__210, dtb__211) -> (match dtb__211 with
  | B_dData_dList.C_List_Nil -> (match (((v_replNatValue (fuel - 1)) ctors) dtb__210) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__212) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__212 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 802 "Vuna/Compiler/Elab/Driver.vuna"
let v_replListNilName = "Base.Data.List.List.Nil"

# 806 "Vuna/Compiler/Elab/Driver.vuna"
let v_replListConsName = "Base.Data.List.List.::"

# 810 "Vuna/Compiler/Elab/Driver.vuna"
let v_isReplTupleCtor = (fun (c : string) -> (match (Base_dTupleArity.v_tupleArityOfFamily c) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__213) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 817 "Vuna/Compiler/Elab/Driver.vuna"
let v_replJustName = "Base.Data.Maybe.Maybe.Just"

# 821 "Vuna/Compiler/Elab/Driver.vuna"
let v_replNothingName = "Base.Data.Maybe.Maybe.Nothing"

# 771 "Vuna/Compiler/Elab/Driver.vuna"
let v_isReplAtom = (fun (mc0 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TCon (dtb__214, dtb__215) -> (if (if (if (dtb__214 = v_replListNilName) then true else (v_isReplTupleCtor dtb__214)) then true else (dtb__214 = v_replNothingName)) then true else ((B_dData_dList.v_length (((v_keptCtorArgs mc0) dtb__214) dtb__215)) = 0))
  | Core_dTerm.C_Term_TMeta (dtb__216) -> true
  | Core_dTerm.C_Term_TType (dtb__217) -> true
  | Core_dTerm.C_Term_TGlobal (dtb__218) -> true
  | Core_dTerm.C_Term_TVar (dtb__219, dtb__220, dtb__221) -> true
  | Core_dTerm.C_Term_TBool (dtb__222) -> true
  | Core_dTerm.C_Term_TFloat (dtb__223) -> true
  | Core_dTerm.C_Term_TStr (dtb__224) -> true
  | Core_dTerm.C_Term_TNat (dtb__225) -> true
  | Core_dTerm.C_Term_TInt (dtb__226) -> true
  | _ -> false
))

# 596 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_renderReplTerm = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Core_dTerm.v_showTerm t) else (match t with
  | Core_dTerm.C_Term_TCon (dtb__227, dtb__228) -> ((((v_renderReplCtor (fuel - 1)) ctors) dtb__227) dtb__228)
  | Core_dTerm.C_Term_TLam (dtb__229, dtb__230, dtb__231, dtb__232, dtb__233) -> "<\229\135\189\230\149\176>"
  | Core_dTerm.C_Term_TMeta (dtb__234) -> "_"
  | Core_dTerm.C_Term_TGlobal (dtb__235) -> (v_replShortName dtb__235)
  | Core_dTerm.C_Term_TApp (dtb__236, dtb__237, dtb__238, dtb__239) -> (((v_renderReplApp (fuel - 1)) ctors) (Core_dTerm.C_Term_TApp (dtb__236, dtb__237, dtb__238, Base_dLoc.v_spanEmpty)))
  | Core_dTerm.C_Term_TVar (dtb__240, dtb__241, dtb__242) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TType (dtb__243) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TPi (dtb__244, dtb__245, dtb__246, dtb__247, dtb__248) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TMk (dtb__249, dtb__250) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TCase (dtb__251, dtb__252) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TProj (dtb__253, dtb__254, dtb__255, dtb__256, dtb__257) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TRecUpd (dtb__258, dtb__259, dtb__260, dtb__261, dtb__262) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TInt (dtb__263) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TNat (dtb__264) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TStr (dtb__265) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TBool (dtb__266) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TIf (dtb__267, dtb__268, dtb__269) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TFloat (dtb__270) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TRecord (dtb__271, dtb__272) -> (Core_dTerm.v_showTerm t)
  | _ -> failwith "DT: impossible branch"
)))
# 623 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplApp = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Core_dTerm.v_showTerm t) else (match (v_spineOf t) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__273; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__274 } -> (match dtb__273 with
  | Core_dTerm.C_Term_TGlobal (dtb__275) -> ((v_replShortName dtb__275) ^ (((v_renderReplArgs (fuel - 1)) ctors) dtb__274))
  | _ -> (Core_dTerm.v_showTerm t)
)
  | _ -> failwith "DT: impossible branch"
)))
# 675 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplCtor = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (let kept = (((v_keptCtorArgs ctors) c) args) in (if (c = v_replNatZeroName) then "0" else (if (c = v_replNatSuccName) then (let nd_uscrut5 = kept in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__276, dtb__277) -> (match dtb__277 with
  | B_dData_dList.C_List_Nil -> (match (((v_replNatValue (fuel - 1)) ctors) dtb__276) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (string_of_int (dtb__278 + 1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Succ") kept)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Succ") kept)
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Succ") kept)
)) else (if (c = v_replListNilName) then "[]" else (if (c = v_replListConsName) then (((v_renderReplList (fuel - 1)) ctors) kept) else (if (v_isReplTupleCtor c) then (((v_renderReplTuple (fuel - 1)) ctors) kept) else (if (c = v_replJustName) then ((((v_renderReplUnary (fuel - 1)) ctors) "Just") kept) else (if (c = v_replNothingName) then "Nothing" else ((((v_renderReplGeneric (fuel - 1)) ctors) (v_replShortName c)) kept)))))))))))
# 693 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplList = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__279, dtb__280) -> (if (mc0 <= 0) then "[]" else (let nd_uscrut6 = dtb__280 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__281, dtb__282) -> (match dtb__282 with
  | B_dData_dList.C_List_Nil -> (match (((v_renderReplListTail (mc0 - 1)) mc1) dtb__281) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__283) -> (String.concat "" ["["; (((v_renderReplArg (mc0 - 1)) mc1) dtb__279); dtb__283])
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_renderReplGeneric (mc0 - 1)) mc1) "(::)") (B_dData_dList.C_List__x58__x58_ (dtb__279, (B_dData_dList.C_List__x58__x58_ (dtb__281, B_dData_dList.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_renderReplGeneric (mc0 - 1)) mc1) "(::)") (B_dData_dList.C_List__x58__x58_ (dtb__279, dtb__280)))
)
  | _ -> ((((v_renderReplGeneric (mc0 - 1)) mc1) "(::)") (B_dData_dList.C_List__x58__x58_ (dtb__279, dtb__280)))
)))
  | B_dData_dList.C_List_Nil -> "[]"
  | _ -> failwith "DT: impossible branch"
))
# 706 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplListTail = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match t with
  | Core_dTerm.C_Term_TCon (dtb__284, dtb__285) -> (if (dtb__284 = v_replListNilName) then (B_dData_dMaybe.C_Maybe_Just ("]")) else (if (dtb__284 = v_replListConsName) then (let nd_uscrut5 = (((v_keptCtorArgs ctors) dtb__284) dtb__285) in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__286, dtb__287) -> (match dtb__287 with
  | B_dData_dList.C_List__x58__x58_ (dtb__288, dtb__289) -> (match dtb__289 with
  | B_dData_dList.C_List_Nil -> (match (((v_renderReplListTail (fuel - 1)) ctors) dtb__288) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__290) -> (B_dData_dMaybe.C_Maybe_Just ((String.concat "" [", "; (((v_renderReplArg (fuel - 1)) ctors) dtb__286); dtb__290])))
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
# 726 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplTuple = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (args : Core_dTerm.t_Term B_dData_dList.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (match args with
  | B_dData_dList.C_List_Nil -> "()"
  | _ -> (String.concat "" ["("; (((v_renderReplTupleArgs (fuel - 1)) ctors) args); ")"])
)))
# 735 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplTupleArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__291, dtb__292) -> (match dtb__292 with
  | B_dData_dList.C_List_Nil -> (((v_renderReplArg (mc0 - 1)) mc1) dtb__291)
  | _ -> (String.concat "" [(((v_renderReplArg (mc0 - 1)) mc1) dtb__291); ", "; (((v_renderReplTupleArgs (mc0 - 1)) mc1) dtb__292)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 741 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplUnary = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (label : string) (args : Core_dTerm.t_Term B_dData_dList.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (let nd_uscrut4 = args in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__293, dtb__294) -> (match dtb__294 with
  | B_dData_dList.C_List_Nil -> (String.concat "" [label; " "; (((v_renderReplArg (fuel - 1)) ctors) dtb__293)])
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) label) args)
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) label) args)
))))
# 750 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplGeneric = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (label : string) (args : Core_dTerm.t_Term B_dData_dList.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (label ^ (((v_renderReplArgs (fuel - 1)) ctors) args))))
# 754 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__295, dtb__296) -> (if (mc0 <= 0) then "" else (String.concat "" [" "; (((v_renderReplArg (mc0 - 1)) mc1) dtb__295); (((v_renderReplArgs (mc0 - 1)) mc1) dtb__296)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 762 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplArg = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then "<\229\128\188>" else (if ((v_isReplAtom ctors) t) then (((v_renderReplTerm (fuel - 1)) ctors) t) else (String.concat "" ["("; (((v_renderReplTerm (fuel - 1)) ctors) t); ")"]))))

# 589 "Vuna/Compiler/Elab/Driver.vuna"
let v_showValueRepl = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (((v_renderReplTerm 512) (v_allReplCtors datas)) (((Elab_dMeta.v_zonkTerm ec) 0) ((Core_dEval.v_quote 0) v))))

# 898 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_hasHasFieldDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__297, dtb__298) -> (match dtb__297 with
  | Frontend_dAst.C_Decl_DClass (dtb__299, dtb__300, dtb__301, dtb__302, dtb__303) -> (if (dtb__299 = Base_dIntrinsics.v_hasFieldClassName) then true else (v_hasHasFieldDecls dtb__298))
  | _ -> (v_hasHasFieldDecls dtb__298)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 906 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_shortRecordMetas = (fun (mc0 : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> (if ((Elab_dMeta.v_baseNameOf (dtb__304).Elab_dRecords.f_RecordMeta_recordMetaName) = (dtb__304).Elab_dRecords.f_RecordMeta_recordMetaName) then (B_dData_dList.C_List__x58__x58_ (dtb__304, (v_shortRecordMetas dtb__305))) else (v_shortRecordMetas dtb__305))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 915 "Vuna/Compiler/Elab/Driver.vuna"
let v_hasFieldInstancesOfDecls = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Elab_dRecords.v_recordHasFieldInstances (v_shortRecordMetas (Elab_dRecords.v_recordsOfDecls decls))))

# 919 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_hasExplicitHasFieldInstance = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> (match dtb__306 with
  | Frontend_dAst.C_Decl_DInstance (dtb__308, dtb__309, dtb__310, dtb__311) -> (let nd_uscrut8 = dtb__309 in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EFloat (dtb__312, dtb__313) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_EInterp (dtb__314, dtb__315) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_EDo (dtb__316, dtb__317) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__318, dtb__319, dtb__320) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_ERecord (dtb__321, dtb__322, dtb__323) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_EField (dtb__324, dtb__325, dtb__326) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_EIf (dtb__327, dtb__328, dtb__329, dtb__330) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_ECase (dtb__331, dtb__332, dtb__333) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_ELet (dtb__334, dtb__335, dtb__336, dtb__337) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_EPi (dtb__338, dtb__339, dtb__340, dtb__341, dtb__342, dtb__343) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_EApp (dtb__344, dtb__345, dtb__346) -> (match dtb__344 with
  | Frontend_dAst.C_Expr_EVar (dtb__347, dtb__348) -> (if (dtb__347 = Base_dIntrinsics.v_hasFieldClassName) then true else (v_hasExplicitHasFieldInstance dtb__307))
  | _ -> (v_hasExplicitHasFieldInstance dtb__307)
)
  | Frontend_dAst.C_Expr_ELam (dtb__349, dtb__350, dtb__351) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_EStr (dtb__352, dtb__353) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_EInt (dtb__354, dtb__355) -> (v_hasExplicitHasFieldInstance dtb__307)
  | Frontend_dAst.C_Expr_EVar (dtb__356, dtb__357) -> (if (dtb__356 = Base_dIntrinsics.v_hasFieldClassName) then true else (v_hasExplicitHasFieldInstance dtb__307))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (v_hasExplicitHasFieldInstance dtb__307)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 945 "Vuna/Compiler/Elab/Driver.vuna"
let v_maybeAddHasFieldInstances = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (if (v_hasExplicitHasFieldInstance decls) then decls else (match ((Elab_dMeta.v_globalLookup Base_dIntrinsics.v_hasFieldGetFieldName) globals) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__358) -> ((B_dData_dList.v_append decls) (v_hasFieldInstancesOfDecls decls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (v_hasHasFieldDecls decls) then ((B_dData_dList.v_append decls) (v_hasFieldInstancesOfDecls decls)) else decls)
  | _ -> failwith "DT: impossible branch"
)))

# 1131 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_findDefByName = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__359, dtb__360) -> (if ((Elab_dTypes.v_dtDefName dtb__359) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__359)) else ((v_findDefByName mc0) dtb__360))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1138 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainActionOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__361, dtb__362, dtb__363, dtb__364) -> (match dtb__361 with
  | Core_dTerm.C_Term_TApp (dtb__365, dtb__366, dtb__367, dtb__368) -> (match dtb__365 with
  | Core_dTerm.C_Term_TGlobal (dtb__369) -> (if (dtb__369 = Base_dIntrinsics.v_effTypeName) then { B_dData_dTuple.f_Tuple2_t2_u0 = "eff"; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__362 } else { B_dData_dTuple.f_Tuple2_t2_u0 = "other"; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = "other"; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = "other"; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = "other"; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
))

# 1147 "Vuna/Compiler/Elab/Driver.vuna"
let v_isBuiltinHostLabel = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__370) -> (match dtb__370 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__371, dtb__372) -> (Base_dIntrinsics.v_isBuiltinEffectTag dtb__371)
  | _ -> false
)
  | _ -> false
))

# 1152 "Vuna/Compiler/Elab/Driver.vuna"
let v_builtinHostLabelOf = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__373) -> (match dtb__373 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__374, dtb__375) -> (if (dtb__374 = Base_dIntrinsics.v_effNamedName) then (let nd_uscrut4 = dtb__375 in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__376, dtb__377) -> (match dtb__377 with
  | B_dData_dList.C_List__x58__x58_ (dtb__378, dtb__379) -> (B_dData_dMaybe.C_Maybe_Just (dtb__378))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__374, dtb__375)))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1162 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_isBuiltinHostRowValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VCon (dtb__380, dtb__381) -> (if (dtb__380 = Base_dIntrinsics.v_effRowNilCtor) then true else (if (dtb__380 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut3 = dtb__381 in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> (match dtb__383 with
  | B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__385) -> (match (v_builtinHostLabelOf dtb__382) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__386) -> (if (v_isBuiltinHostLabel dtb__386) then (v_isBuiltinHostRowValue dtb__384) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
)) else false))
  | _ -> false
))

# 1178 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainEntryRowCheck = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Base_dLoc.t_Span) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TApp (dtb__387, dtb__388, dtb__389, dtb__390) -> (match dtb__387 with
  | Core_dTerm.C_Term_TApp (dtb__391, dtb__392, dtb__393, dtb__394) -> (match dtb__391 with
  | Core_dTerm.C_Term_TGlobal (dtb__395) -> (if (dtb__395 = Base_dIntrinsics.v_effTypeName) then (let rowV = ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl mc0)) (Elab_dTypes.v_ecSolsP mc0)) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__392)) in (let named = (((Elab_dTerm_dImpl.v_rowNonDefaultHostEntries 64) mc0) rowV) in (if ((Elab_dTerm_dImpl.v_isNilRowValue mc0) rowV) then (Base_dDiagnostic.C_Check_OkC (0)) else (match named with
  | B_dData_dList.C_List__x58__x58_ (dtb__396, dtb__397) -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_EntryInstanceNotDefault ((Elab_dTerm_dImpl.v_joinEffectLabels named)))) (Elab_dTerm_dImpl.v_joinEffectLabels named))
  | B_dData_dList.C_List_Nil -> (if (v_isBuiltinHostRowValue rowV) then (Base_dDiagnostic.C_Check_OkC (0)) else (match (((Elab_dTerm_dImpl.v_rowEffectLabels 64) mc0) rowV) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__398) -> (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) dtb__398) B_dData_dList.C_List_Nil) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_UnhandledEffects ((Elab_dTerm_dImpl.v_joinEffectLabels dtb__398)))) (Elab_dTerm_dImpl.v_joinEffectLabels dtb__398)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_UnhandledEffects ((Core_dTerm.v_showTerm dtb__392)))) (Core_dTerm.v_showTerm dtb__392))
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

# 1204 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainShowBuiltinTy = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__399) -> (let nd_uscrut2 = dtb__399 in (match nd_uscrut2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__400, dtb__401) -> (match dtb__401 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_memName dtb__400) (B_dData_dList.C_List__x58__x58_ (Base_dIntrinsics.v_intTypeName, (B_dData_dList.C_List__x58__x58_ (Base_dIntrinsics.v_natTypeName, (B_dData_dList.C_List__x58__x58_ (Base_dIntrinsics.v_strTypeName, (B_dData_dList.C_List__x58__x58_ (Base_dIntrinsics.v_boolTypeName, (B_dData_dList.C_List__x58__x58_ (Base_dIntrinsics.v_floatTypeName, B_dData_dList.C_List_Nil)))))))))))
  | _ -> false
)
  | _ -> false
))
  | _ -> false
))

# 1213 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainHasParams = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__402, dtb__403, dtb__404, dtb__405, dtb__406) -> true
  | _ -> false
))

# 1219 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainArityErr = (fun (sp : Base_dLoc.t_Span) (ty : Core_dTerm.t_Term) -> (let st = (Core_dTerm.v_showTerm ty) in (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_MainArity (st))) st)))

# 1250 "Vuna/Compiler/Elab/Driver.vuna"
let v_matchedBodies = (fun (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__407) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__407 }, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))) defs))

# 1290 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainShowMissing = (fun (sp : Base_dLoc.t_Span) (tyVal : Core_dTerm.t_Value) -> (let st = (Core_dTerm.v_showTerm ((Core_dEval.v_quote 0) tyVal)) in (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (st))) st)))

# 1400 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictFixRoundLimit = 8

# 1409 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_resolveDictGoalsFixGo = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (n : int) -> (let ec2 = ((Elab_dDict.v_resolveDictGoals globals) ec) in (if (n <= 0) then ec2 else (if ((Elab_dTypes.v_ecPendingCount ec2) < (Elab_dTypes.v_ecPendingCount ec)) then (((v_resolveDictGoalsFixGo globals) ec2) (n - 1)) else ec2))))

# 1403 "Vuna/Compiler/Elab/Driver.vuna"
let v_resolveDictGoalsFix = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (match (Elab_dTypes.v_ecPendingList ec) with
  | B_dData_dList.C_List_Nil -> ec
  | _ -> (((v_resolveDictGoalsFixGo globals) ec) v_dictFixRoundLimit)
))

# 1456 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_termHasMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__408, dtb__409, dtb__410) -> (if (if ((v_termHasMeta mc0) dtb__408) then true else ((v_termHasMeta mc0) dtb__409)) then true else ((v_termHasMeta mc0) dtb__410))
  | Core_dTerm.C_Term_TBool (dtb__411) -> false
  | Core_dTerm.C_Term_TFloat (dtb__412) -> false
  | Core_dTerm.C_Term_TStr (dtb__413) -> false
  | Core_dTerm.C_Term_TNat (dtb__414) -> false
  | Core_dTerm.C_Term_TInt (dtb__415) -> false
  | Core_dTerm.C_Term_TCase (dtb__416, dtb__417) -> (if ((v_termHasMeta mc0) dtb__416) then true else ((v_anyAltHasMeta mc0) dtb__417))
  | Core_dTerm.C_Term_TRecUpd (dtb__418, dtb__419, dtb__420, dtb__421, dtb__422) -> (if ((v_termHasMeta mc0) dtb__418) then true else ((v_termHasMeta mc0) dtb__422))
  | Core_dTerm.C_Term_TProj (dtb__423, dtb__424, dtb__425, dtb__426, dtb__427) -> ((v_termHasMeta mc0) dtb__423)
  | Core_dTerm.C_Term_TRecord (dtb__428, dtb__429) -> ((v_anyArgHasMeta mc0) dtb__429)
  | Core_dTerm.C_Term_TMk (dtb__430, dtb__431) -> ((v_anyArgHasMeta mc0) dtb__431)
  | Core_dTerm.C_Term_TCon (dtb__432, dtb__433) -> ((v_anyArgHasMeta mc0) dtb__433)
  | Core_dTerm.C_Term_TApp (dtb__434, dtb__435, dtb__436, dtb__437) -> (if ((v_termHasMeta mc0) dtb__434) then true else ((v_termHasMeta mc0) dtb__435))
  | Core_dTerm.C_Term_TLam (dtb__438, dtb__439, dtb__440, dtb__441, dtb__442) -> (let tys = (let nd_uscrut7 = dtb__440 in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__443) -> (match dtb__443 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__444; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__445; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__446 } -> (if ((v_termHasMetaMaybe mc0) dtb__445) then true else ((v_termHasMetaMaybe mc0) dtb__446))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else ((v_termHasMeta mc0) dtb__442)))
  | Core_dTerm.C_Term_TPi (dtb__447, dtb__448, dtb__449, dtb__450, dtb__451) -> (if ((v_termHasMeta mc0) dtb__450) then true else ((v_termHasMeta mc0) dtb__451))
  | Core_dTerm.C_Term_TType (dtb__452) -> false
  | Core_dTerm.C_Term_TGlobal (dtb__453) -> false
  | Core_dTerm.C_Term_TVar (dtb__454, dtb__455, dtb__456) -> false
  | Core_dTerm.C_Term_TMeta (dtb__457) -> (dtb__457 = mc0)
  | _ -> failwith "DT: impossible branch"
))
# 1483 "Vuna/Compiler/Elab/Driver.vuna"
and v_anyArgHasMeta = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__458, dtb__459) -> (match dtb__458 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__460; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__461 } -> (if ((v_termHasMeta mc0) dtb__460) then true else ((v_anyArgHasMeta mc0) dtb__459))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1487 "Vuna/Compiler/Elab/Driver.vuna"
and v_anyAltHasMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__462, dtb__463) -> (if ((v_termHasMeta mc0) (Core_dTerm.v_caseAltBody dtb__462)) then true else ((v_anyAltHasMeta mc0) dtb__463))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1491 "Vuna/Compiler/Elab/Driver.vuna"
and v_termHasMetaMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__464) -> ((v_termHasMeta mc0) dtb__464)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1451 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_findDefWithMeta = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__465, dtb__466) -> (match dtb__465 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__467; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__468 } -> (if ((v_termHasMeta mc1) dtb__468) then (B_dData_dMaybe.C_Maybe_Just ((String.concat "" [dtb__467; " body="; (Core_dTerm.v_showTerm dtb__468)]))) else ((v_findDefWithMeta dtb__466) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1445 "Vuna/Compiler/Elab/Driver.vuna"
let v_metaOwnerHint = (fun (ec : Elab_dTypes.t_Ec) (m : int) -> (match ((v_findDefWithMeta (Elab_dTypes.v_ecDefs ec)) m) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__469) -> (String.concat "" [" (in `"; dtb__469; "`)"])
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1497 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_termHasAnyMeta = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__470, dtb__471, dtb__472) -> (if (if (v_termHasAnyMeta dtb__470) then true else (v_termHasAnyMeta dtb__471)) then true else (v_termHasAnyMeta dtb__472))
  | Core_dTerm.C_Term_TBool (dtb__473) -> false
  | Core_dTerm.C_Term_TFloat (dtb__474) -> false
  | Core_dTerm.C_Term_TStr (dtb__475) -> false
  | Core_dTerm.C_Term_TNat (dtb__476) -> false
  | Core_dTerm.C_Term_TInt (dtb__477) -> false
  | Core_dTerm.C_Term_TCase (dtb__478, dtb__479) -> (if (v_termHasAnyMeta dtb__478) then true else (v_anyAltHasAnyMeta dtb__479))
  | Core_dTerm.C_Term_TRecUpd (dtb__480, dtb__481, dtb__482, dtb__483, dtb__484) -> (if (v_termHasAnyMeta dtb__480) then true else (v_termHasAnyMeta dtb__484))
  | Core_dTerm.C_Term_TProj (dtb__485, dtb__486, dtb__487, dtb__488, dtb__489) -> (v_termHasAnyMeta dtb__485)
  | Core_dTerm.C_Term_TRecord (dtb__490, dtb__491) -> (v_anyArgHasAnyMeta dtb__491)
  | Core_dTerm.C_Term_TMk (dtb__492, dtb__493) -> (v_anyArgHasAnyMeta dtb__493)
  | Core_dTerm.C_Term_TCon (dtb__494, dtb__495) -> (v_anyArgHasAnyMeta dtb__495)
  | Core_dTerm.C_Term_TApp (dtb__496, dtb__497, dtb__498, dtb__499) -> (if (v_termHasAnyMeta dtb__496) then true else (v_termHasAnyMeta dtb__497))
  | Core_dTerm.C_Term_TLam (dtb__500, dtb__501, dtb__502, dtb__503, dtb__504) -> (let tys = (let nd_uscrut6 = dtb__502 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__505) -> (match dtb__505 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__506; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__507; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__508 } -> (if (v_termHasAnyMetaMaybe dtb__507) then true else (v_termHasAnyMetaMaybe dtb__508))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (v_termHasAnyMeta dtb__504)))
  | Core_dTerm.C_Term_TPi (dtb__509, dtb__510, dtb__511, dtb__512, dtb__513) -> (if (v_termHasAnyMeta dtb__512) then true else (v_termHasAnyMeta dtb__513))
  | Core_dTerm.C_Term_TType (dtb__514) -> false
  | Core_dTerm.C_Term_TGlobal (dtb__515) -> false
  | Core_dTerm.C_Term_TVar (dtb__516, dtb__517, dtb__518) -> false
  | Core_dTerm.C_Term_TMeta (dtb__519) -> true
  | _ -> failwith "DT: impossible branch"
))
# 1524 "Vuna/Compiler/Elab/Driver.vuna"
and v_anyArgHasAnyMeta = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__520, dtb__521) -> (match dtb__520 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__522; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__523 } -> (if (v_termHasAnyMeta dtb__522) then true else (v_anyArgHasAnyMeta dtb__521))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1528 "Vuna/Compiler/Elab/Driver.vuna"
and v_anyAltHasAnyMeta = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__524, dtb__525) -> (if (v_termHasAnyMeta (Core_dTerm.v_caseAltBody dtb__524)) then true else (v_anyAltHasAnyMeta dtb__525))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1532 "Vuna/Compiler/Elab/Driver.vuna"
and v_termHasAnyMetaMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__526) -> (v_termHasAnyMeta dtb__526)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 362 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabOneDef = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) (tyTerm : Core_dTerm.t_Term) (sp : Base_dLoc.t_Span) (ec : Elab_dTypes.t_Ec) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Driver") ("DEF " ^ name)) else 0) in (let startCid = (Elab_dTypes.v_ecNextConstraintId ec) in ((Base_dCommon.v_bind (((Base_dCompilerObs.v_obsDefCheck "vuna.def.elab") name) (fun (_u : int) -> (((((Elab_dClass.v_elabFunDef globals) ec) (((v_clausesOfTbl ec) decls) name)) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm)) sp)))) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Driver") ("FUN " ^ name)) else 0) in ((Base_dCompilerObs.v_obsCheck "vuna.elab.post") (fun (_u : int) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__527; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__528 } -> (let solvedDecl = (((v_solveDeclaredDictGoals dtb__528) tyTerm) dtb__527) in (let bodyTerm1 = (B_dData_dTuple_dOps.v_firstOf solvedDecl) in (let ec1b = (B_dData_dTuple_dOps.v_secondOf solvedDecl) in (let lifted = (((((Elab_dClass.v_liftFreeDictGoals name) startCid) ec1b) tyTerm) bodyTerm1) in (match lifted with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__529; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__530; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__531 } -> (let cleanTerm = (if (v_termHasAnyMeta dtb__530) then ((Elab_dDict.v_substDictTerm dtb__531) dtb__530) else dtb__530) in (let ecGlobals = ((Elab_dTypes.v_ecPutGlobalsTbl dtb__531) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) dtb__529) (Elab_dTypes.v_ecGlobalsTbl dtb__531))) in (let ecWithDef = ((Elab_dTypes.v_ecAddDef ecGlobals) { B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = cleanTerm }) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.C_DtDef_DtDef (name, dtb__529, cleanTerm, (B_dData_dMaybe.C_Maybe_Just (sp)))); B_dData_dTuple.f_Tuple2_t2_u1 = ecWithDef })))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 397 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_resumeBodies = (fun (mc0 : bool) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc5 : Elab_dTypes.t_Ec) (mc6 : Base_dDiagnostic.t_Diagnostic) -> (if mc0 then ((((((v_elabBodies mc0) mc1) mc2) mc3) mc4) ((Elab_dTypes.v_ecAddError mc5) mc6)) else (Base_dDiagnostic.C_Check_ErrC (mc6))))
# 404 "Vuna/Compiler/Elab/Driver.vuna"
and v_elabBodies = (fun (mc0 : bool) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc5 : Elab_dTypes.t_Ec) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__532, dtb__533) -> (match dtb__532 with
  | Frontend_dAst.C_Decl_DFun (dtb__534, dtb__535, dtb__536, dtb__537) -> (match (((Elab_dMeta.v_globalsLookup dtb__534) mc2) mc5) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__537)) (Base_dErrorCatalog_dElab.C_TcError_ExpectedSignature (dtb__534))) dtb__534) with
  | Base_dDiagnostic.C_Check_OkC (dtb__538) -> ((((((v_elabBodies mc0) dtb__533) mc2) mc3) mc4) mc5)
  | Base_dDiagnostic.C_Check_ErrC (dtb__539) -> (((((((v_resumeBodies mc0) dtb__533) mc2) mc3) mc4) mc5) dtb__539)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__540) -> (if ((v_defAlreadyDone dtb__534) mc5) then ((((((v_elabBodies mc0) dtb__533) mc2) mc3) mc4) mc5) else (match ((((((v_elabOneDef (B_dData_dList.C_List__x58__x58_ (dtb__532, dtb__533))) mc2) dtb__534) dtb__540) (Frontend_dAst.v_nodeRefSpan dtb__537)) mc5) with
  | Base_dDiagnostic.C_Check_OkC (dtb__541) -> (match dtb__541 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__542; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__543 } -> ((((((v_elabBodies mc0) dtb__533) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__534; B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtDefType dtb__542) }, mc3))) (B_dData_dList.C_List__x58__x58_ (dtb__542, mc4))) dtb__543)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__544) -> (((((((v_resumeBodies mc0) dtb__533) mc2) mc3) mc4) mc5) dtb__544)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Decl_DAxiom (dtb__545, dtb__546, dtb__547) -> (if ((B_dData_dString.v_startsWith "vuna_seal_") dtb__545) then (let target = (((dtp_substring 10) ((String.length dtb__545) - 10)) dtb__545) in ((((((v_elabBodies mc0) dtb__533) mc2) mc3) mc4) ((Elab_dTypes.v_ecRemoveDefTbl target) mc5))) else (match (((Elab_dMeta.v_globalsLookup dtb__545) mc2) mc5) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__547)) (Base_dErrorCatalog_dElab.C_TcError_ExpectedSignature (dtb__545))) dtb__545) with
  | Base_dDiagnostic.C_Check_OkC (dtb__548) -> ((((((v_elabBodies mc0) dtb__533) mc2) mc3) mc4) mc5)
  | Base_dDiagnostic.C_Check_ErrC (dtb__549) -> (((((((v_resumeBodies mc0) dtb__533) mc2) mc3) mc4) mc5) dtb__549)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__550) -> ((((((v_elabBodies mc0) dtb__533) mc2) mc3) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtAxiom (dtb__545, dtb__550, (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__547))))), mc4))) mc5)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Decl_DExtern (dtb__551, dtb__552, dtb__553, dtb__554) -> (match (((Elab_dMeta.v_globalsLookup dtb__551) mc2) mc5) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__554)) (Base_dErrorCatalog_dElab.C_TcError_ExpectedSignature (dtb__551))) dtb__551) with
  | Base_dDiagnostic.C_Check_OkC (dtb__555) -> ((((((v_elabBodies mc0) dtb__533) mc2) mc3) mc4) mc5)
  | Base_dDiagnostic.C_Check_ErrC (dtb__556) -> (((((((v_resumeBodies mc0) dtb__533) mc2) mc3) mc4) mc5) dtb__556)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__557) -> (match ((v_checkExternTy (Frontend_dAst.v_nodeRefSpan dtb__554)) dtb__557) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__558) -> (((((((v_resumeBodies mc0) dtb__533) mc2) mc3) mc4) mc5) dtb__558)
  | Base_dDiagnostic.C_Check_OkC (dtb__559) -> ((((((v_elabBodies mc0) dtb__533) mc2) mc3) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtExtern (dtb__551, dtb__557, dtb__552, (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__554))))), mc4))) mc5)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Decl_DData (dtb__560, dtb__561, dtb__562, dtb__563, dtb__564, dtb__565, dtb__566, dtb__567, dtb__568, dtb__569) -> ((((((v_elabBodies mc0) dtb__533) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DSig (dtb__570, dtb__571, dtb__572, dtb__573) -> ((((((v_elabBodies mc0) dtb__533) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DRecord (dtb__574, dtb__575, dtb__576, dtb__577, dtb__578, dtb__579, dtb__580) -> ((((((v_elabBodies mc0) dtb__533) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DClass (dtb__581, dtb__582, dtb__583, dtb__584, dtb__585) -> ((((((v_elabBodies mc0) dtb__533) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DInstance (dtb__586, dtb__587, dtb__588, dtb__589) -> ((((((v_elabBodies mc0) dtb__533) mc2) mc3) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc4); B_dData_dTuple.f_Tuple2_t2_u1 = mc5 }))
  | _ -> failwith "DT: impossible branch"
))

# 1388 "Vuna/Compiler/Elab/Driver.vuna"
let v_rezonkDefs = (fun (ec : Elab_dTypes.t_Ec) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__590) -> (if (v_termHasAnyMeta dtb__590) then (Elab_dTypes.C_DtDef_DtDef ((Elab_dTypes.v_dtDefName d), (Elab_dTypes.v_dtDefType d), ((Elab_dDict.v_substDictTerm ec) dtb__590), (Elab_dTypes.v_dtDefSpan d))) else d)
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | _ -> failwith "DT: impossible branch"
))) defs))

# 1042 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramCoreWithAux = (fun (recover : bool) (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (records : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.collectsigs") (fun (_u : int) -> (Elab_dMeta.v_collectSigs decls)))) (fun (sigs : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "collectSigs-done") else 0) in ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.datas") (fun (_u : int) -> ((((Elab_dData.v_elabDatas ((Elab_dMeta.v_collectDataDecls decls) B_dData_dList.C_List_Nil)) records) startGlobals) startEc)))) (fun (pd : (Elab_dTypes.t_DtData B_dData_dList.t_List, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pd with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__591; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__592; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__593 } -> (let ec0b = ((Elab_dTypes.v_ecPutCtorTbl dtb__593) (Elab_dTypes.v_ctorTblOfDatas (Elab_dTypes.v_ecDatas dtb__593))) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "datas-done") else 0) in ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.classes") (fun (_u : int) -> (((Elab_dClass.v_elabClasses ((Elab_dMeta.v_collectClassDecls decls) B_dData_dList.C_List_Nil)) dtb__592) ec0b)))) (fun (pt : (Elab_dTypes.t_DtData B_dData_dList.t_List, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_DtClass B_dData_dList.t_List, (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple5) -> (match pt with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__594; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__595; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__596; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__597; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__598 } -> (let globals1 = ((B_dData_dList.v_append dtb__592) dtb__595) in (let datas1 = ((B_dData_dList.v_append dtb__591) dtb__594) in (let classesAll = (Elab_dTypes.v_ecClasses dtb__598) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "classes-done") else 0) in ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.instheads") (fun (_u : int) -> (((((Elab_dClass.v_checkInstanceHeads ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_Decl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = d; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_declSpan d) })) decls)) ((Elab_dMeta.v_collectInstDecls decls) B_dData_dList.C_List_Nil)) classesAll) globals1) dtb__598)))) (fun (pih : ((string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pih with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__599; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__600 } -> (let globals2 = ((B_dData_dList.v_append globals1) dtb__599) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "instheads-done") else 0) in ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.sigs") (fun (_u : int) -> (((v_elabSigs sigs) globals2) dtb__600)))) (fun (p : ((string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__601; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__602 } -> (let ec2b = ((Elab_dTypes.v_ecPutClausesTbl ((Elab_dTypes.v_ecSetGlobalsComplete ((Elab_dTypes.v_ecPutGlobalsTbl dtb__602) (Elab_dMeta.v_globalsTableOf dtb__601))) true)) (v_clausesTblOf decls)) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "sigs-elab-done") else 0) in ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.defined") (fun (_u : int) -> (((v_checkAllDefined sigs) dtb__601) decls)))) (fun (_u : string B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.bodies") (fun (_u : int) -> ((((((v_elabBodies recover) decls) dtb__601) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) ec2b)))) (fun (q : (Elab_dTypes.t_DtDef B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__603; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__604 } -> (let ec3 = ((Base_dCompilerObs.v_obsPure "vuna.elab.dictfix") (fun (_u : int) -> ((v_resolveDictGoalsFix dtb__601) dtb__604))) in (let defs = ((Base_dCompilerObs.v_obsPure "vuna.elab.rezonk") (fun (_u : int) -> ((v_rezonkDefs ec3) dtb__603))) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") (String.concat "" ["bodies-done g="; (string_of_int (B_dData_dList.v_length dtb__601)); " sols="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecSols dtb__604))); " defs="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecDefs dtb__604))); " metas="; (string_of_int (Elab_dTypes.v_ecNext dtb__604)); " dgoals="; (string_of_int (Elab_dTypes.v_ecPendingCount dtb__604)); " datas="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecDatas dtb__604))); " insts="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecInstList dtb__604))); " classes="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecClasses dtb__604))); " counters="; (v_showCounters (Elab_dTypes.v_ecCounters dtb__604))])) else 0) in (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Driver") (if (Elab_dTypes.v_ecInstsAudit dtb__604) then "inst-index=ok" else "inst-index=MISMATCH")) else 0) in ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.instbodies") (fun (_u : int) -> ((((((Elab_dClass.v_elabInstanceBodies recover) decls) classesAll) datas1) dtb__601) ec3)))) (fun (pi : (Elab_dTypes.t_DtDef B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match pi with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__605; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__606 } -> (let ec4 = ((Base_dCompilerObs.v_obsPure "vuna.elab.dictfix") (fun (_u : int) -> ((v_resolveDictGoalsFix dtb__601) dtb__606))) in (let instDefs = ((Base_dCompilerObs.v_obsPure "vuna.elab.rezonk") (fun (_u : int) -> ((v_rezonkDefs ec4) dtb__605))) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "instbodies-done") else 0) in (Base_dDiagnostic.C_Check_OkC ({ f_ElabCore_coreDatas = datas1; f_ElabCore_coreEc = ec4; f_ElabCore_coreDefs = defs; f_ElabCore_coreInstDefs = instDefs; f_ElabCore_coreGlobals = dtb__601; f_ElabCore_coreProjSpans = dtb__597 })))))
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

# 1266 "Vuna/Compiler/Elab/Driver.vuna"
let v_synthMainShowGo = (fun (ec : Elab_dTypes.t_Ec) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (tyVal : Core_dTerm.t_Value) -> (match ((Elab_dDict.v_findClass "Base.Class.Show.Show") (Elab_dTypes.v_ecClasses ec)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_mainShowMissing sp) tyVal)
  | B_dData_dMaybe.C_Maybe_Just (dtb__607) -> (let mname = ((Elab_dPrelude.v_classMethodProjection (dtb__607).Elab_dTypes.f_DtClass_dtClassMethods) "show") in (let dictTy = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__607)), (B_dData_dList.C_List__x58__x58_ (tyVal, B_dData_dList.C_List_Nil)))))) in (let nd_uscrut9 = (((((Elab_dDict.v_searchInstanceIn globals) Elab_dTypes.v_emptyCtx) ec) dictTy) sp) in (match nd_uscrut9 with
  | Base_dDiagnostic.C_Check_OkC (dtb__608) -> (match dtb__608 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__609; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__610 } -> (let tyTerm = ((Core_dEval.v_quote 0) tyVal) in (let body = (Core_dTerm.C_Term_TLam ("x", Core_dTerm.C_Rig_Rig1, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (mname)), tyTerm, Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), dtb__609, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)), (Core_dTerm.C_Term_TVar ("x", 0, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })), Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)))) in (let def = (Elab_dTypes.C_DtDef_DtDef (Base_dIntrinsics.v_mainShowDefName, (Core_dTerm.C_Term_TPi ("x", false, Core_dTerm.C_Rig_Rig1, tyTerm, (Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_strTypeName)))), body, (B_dData_dMaybe.C_Maybe_Just (sp)))) in (Base_dDiagnostic.C_Check_OkC (((v_rezonkDefs ec) ((B_dData_dList.v_append defs) (B_dData_dList.C_List__x58__x58_ (def, B_dData_dList.C_List_Nil)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__611) -> ((v_mainShowMissing sp) tyVal)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 1259 "Vuna/Compiler/Elab/Driver.vuna"
let v_synthMainShowInner = (fun (ec : Elab_dTypes.t_Ec) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (bodies : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (inner : Core_dTerm.t_Term) (_ukind : string) -> (let tyVal = ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) bodies)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) inner)) in (let _utyTerm = ((Core_dEval.v_quote 0) tyVal) in (if (v_mainShowBuiltinTy tyVal) then (Base_dDiagnostic.C_Check_OkC (defs)) else (((((v_synthMainShowGo ec) globals) defs) sp) tyVal)))))

# 1227 "Vuna/Compiler/Elab/Driver.vuna"
let v_synthMainShow = (fun (ec : Elab_dTypes.t_Ec) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match ((v_findDefByName "main") defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (defs))
  | B_dData_dMaybe.C_Maybe_Just (dtb__612) -> (let sp = (match (Elab_dTypes.v_dtDefSpan dtb__612) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__613) -> dtb__613
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
) in (let ty = (Elab_dTypes.v_dtDefType dtb__612) in (let bodies = (v_matchedBodies defs) in (let p = (v_mainActionOf ty) in (let inner = (B_dData_dTuple_dOps.v_secondOf p) in (let kind = (B_dData_dTuple_dOps.v_firstOf p) in (if (v_mainHasParams inner) then ((v_mainArityErr sp) inner) else ((Base_dCommon.v_bind ((((v_mainEntryRowCheck ec) globals) sp) ty)) (fun (_u : int) -> (((((((v_synthMainShowInner ec) globals) defs) bodies) sp) inner) kind))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1537 "Vuna/Compiler/Elab/Driver.vuna"
let v_ctxDepthOf = (fun (g : Elab_dTypes.t_DtGoal) -> (B_dData_dList.v_length (g).Elab_dTypes.f_DtGoal_dtGoalCtx))

# 1540 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_findGoal = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtGoal B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__614, dtb__615) -> (if ((dtb__614).Elab_dTypes.f_DtGoal_dtGoalMeta = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__614)) else ((v_findGoal mc0) dtb__615))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_unsolvedFromRelevantGo = (fun (remaining : int) (stop : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (relevant : int B_dData_dList.t_List) (goals : Elab_dTypes.t_DtGoal B_dData_dList.t_List) -> (if (remaining <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let i = (stop - remaining) in (match ((Core_dTerm.v_metaLookup i) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__616) -> (((((v_unsolvedFromRelevantGo (remaining - 1)) stop) sols) relevant) goals)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if ((Elab_dMeta.v_memMetaId i) relevant) then true else (B_dData_dMaybe.v_isJust ((v_findGoal i) goals))) then (B_dData_dMaybe.C_Maybe_Just (i)) else (((((v_unsolvedFromRelevantGo (remaining - 1)) stop) sols) relevant) goals))
  | _ -> failwith "DT: impossible branch"
))))

# 60 "Vuna/Compiler/Elab/Driver.vuna"
let v_unsolvedFromRelevant = (fun (i : int) (stop : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (relevant : int B_dData_dList.t_List) (goals : Elab_dTypes.t_DtGoal B_dData_dList.t_List) -> (((((v_unsolvedFromRelevantGo (stop - i)) stop) sols) relevant) goals))

# 53 "Vuna/Compiler/Elab/Driver.vuna"
let v_unsolvedMeta = (fun (ec : Elab_dTypes.t_Ec) -> (((((v_unsolvedFromRelevant 0) (Elab_dTypes.v_ecNext ec)) (Elab_dTypes.v_ecSolTbl ec)) (Elab_dMeta.v_relevantMetas ec)) (Elab_dTypes.v_ecGoals ec)))

# 1569 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_goalSplitsGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__617, dtb__618) -> (match dtb__617 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__619; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__620 } -> (let v = ((Core_dEval.v_eval (((Elab_dTypes.v_ctxEnvAt (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__619; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__620 }, dtb__618))) 0) mc3)) (((Core_dTerm.v_shift 0) (mc2 + 1)) dtb__620)) in (match (((Elab_dCase.v_reachableSplitOf mc0) mc3) v) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__621) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__619; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__621 }, ((((v_goalSplitsGo mc0) dtb__618) (mc2 + 1)) mc3)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_goalSplitsGo mc0) dtb__618) (mc2 + 1)) mc3)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1565 "Vuna/Compiler/Elab/Driver.vuna"
let v_goalSplitsOf = (fun (ec : Elab_dTypes.t_Ec) (items : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((v_goalSplitsGo ec) items) 0) (B_dData_dList.v_length items)))

# 1585 "Vuna/Compiler/Elab/Driver.vuna"
let v_localBindInfoOf = (fun (ec : Elab_dTypes.t_Ec) (b : Elab_dTypes.t_DtLocalBind) -> (let depth = (B_dData_dList.v_length (b).Elab_dTypes.f_DtLocalBind_dtLocalBindCtx) in (let v = ((Core_dEval.v_eval (((Elab_dTypes.v_ctxEnvAt (b).Elab_dTypes.f_DtLocalBind_dtLocalBindCtx) 0) depth)) (((Core_dTerm.v_shift 0) 1) (b).Elab_dTypes.f_DtLocalBind_dtLocalBindType)) in (let v2 = ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v) in { f_DtLocalBindInfo_dtLocalInfoName = (b).Elab_dTypes.f_DtLocalBind_dtLocalBindName; f_DtLocalBindInfo_dtLocalInfoSpan = (b).Elab_dTypes.f_DtLocalBind_dtLocalBindSpan; f_DtLocalBindInfo_dtLocalInfoType = ((Core_dEval.v_showValueAt depth) v2) }))))

# 1599 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtElabInfoEmpty = { f_DtElabInfo_dtElabGoals = B_dData_dList.C_List_Nil; f_DtElabInfo_dtElabLocals = B_dData_dList.C_List_Nil }

# 1608 "Vuna/Compiler/Elab/Driver.vuna"
let v_zonkGoal = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) (Core_dTerm.v_solsFromList sols)) Core_dTerm.v_defaultFuel) v))

# 1615 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_ctxEntriesAt = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__622, dtb__623) -> (match dtb__622 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__624; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__625 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__624; B_dData_dTuple.f_Tuple2_t2_u1 = ((Core_dEval.v_showValueAt mc2) ((Core_dEval.v_eval (((Elab_dTypes.v_ctxEnvAt (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__624; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__625 }, dtb__623))) 0) mc2)) (((Core_dTerm.v_shift 0) (mc1 + 1)) dtb__625))) }, (((v_ctxEntriesAt dtb__623) (mc1 + 1)) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1612 "Vuna/Compiler/Elab/Driver.vuna"
let v_ctxEntriesOf = (fun (items : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_ctxEntriesAt items) 0) (B_dData_dList.v_length items)))

# 1555 "Vuna/Compiler/Elab/Driver.vuna"
let v_goalInfoOf = (fun (ec : Elab_dTypes.t_Ec) (g : Elab_dTypes.t_DtGoal) -> { f_DtGoalInfo_dtGoalInfoSpan = (g).Elab_dTypes.f_DtGoal_dtGoalSpan; f_DtGoalInfo_dtGoalInfoGoal = ((Core_dEval.v_showValueAt (v_ctxDepthOf g)) ((v_zonkGoal (Elab_dTypes.v_ecSols ec)) (g).Elab_dTypes.f_DtGoal_dtGoalType)); f_DtGoalInfo_dtGoalInfoCtx = (v_ctxEntriesOf (g).Elab_dTypes.f_DtGoal_dtGoalCtx); f_DtGoalInfo_dtGoalInfoName = (g).Elab_dTypes.f_DtGoal_dtGoalName; f_DtGoalInfo_dtGoalInfoSplits = ((v_goalSplitsOf ec) (g).Elab_dTypes.f_DtGoal_dtGoalCtx) })

# 1603 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabInfoOfEc = (fun (ec : Elab_dTypes.t_Ec) -> { f_DtElabInfo_dtElabGoals = ((B_dData_dList.v_map (v_goalInfoOf ec)) (Elab_dTypes.v_ecGoals ec)); f_DtElabInfo_dtElabLocals = ((B_dData_dList.v_map (v_localBindInfoOf ec)) (B_dData_dList.v_reverse (Elab_dTypes.v_ecLocals ec))) })

# 1634 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabOfProgramTolerant = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Elab_dRecords.v_prepareDecls decls)) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__626; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__627 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__627)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_elabProgramCoreWithAux false) ((Elab_dTypes.v_ecSetCollectLocals Elab_dTypes.v_ecEmpty) true)) Elab_dPrelude.v_preludeGlobals) dtb__626) ds2)) (fun (core : t_ElabCore) -> (Base_dDiagnostic.C_Check_OkC ((v_elabInfoOfEc (core).f_ElabCore_coreEc)))))))
  | _ -> failwith "DT: impossible branch"
))))

# 1642 "Vuna/Compiler/Elab/Driver.vuna"
let v_goalsOfProgramTolerant = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_elabOfProgramTolerant decls)) (fun (info : t_DtElabInfo) -> (Base_dDiagnostic.C_Check_OkC ((info).f_DtElabInfo_dtElabGoals)))))

# 1650 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabInfoWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__628; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__629 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__629)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_elabProgramCoreWithAux false) ((Elab_dTypes.v_ecSetCollectLocals startEc) true)) startGlobals) dtb__628) ds2)) (fun (core : t_ElabCore) -> (Base_dDiagnostic.C_Check_OkC ((v_elabInfoOfEc (core).f_ElabCore_coreEc)))))))
  | _ -> failwith "DT: impossible branch"
))))

# 1684 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_addDatasEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__630, dtb__631) -> ((v_addDatasEc ((Elab_dTypes.v_ecAddData mc0) dtb__630)) dtb__631)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1688 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_addInstsEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__632, dtb__633) -> ((v_addInstsEc ((Elab_dTypes.v_ecAddInst mc0) dtb__632)) dtb__633)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1692 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_addClassesEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtClass B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__634, dtb__635) -> ((v_addClassesEc ((Elab_dTypes.v_ecAddClass mc0) dtb__634)) dtb__635)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1670 "Vuna/Compiler/Elab/Driver.vuna"
let v_ecOfProgram = (fun (prog : Elab_dTypes.t_DtProgram) -> (let ec0 = Elab_dTypes.v_ecEmpty in (let ec1 = ((v_addDatasEc ec0) (Elab_dTypes.v_dtProgDatas prog)) in (let ec2 = ((v_addInstsEc ec1) (Elab_dTypes.v_dtProgInsts prog)) in (let ec3 = ((v_addClassesEc ec2) (Elab_dTypes.v_dtProgClasses prog)) in (let ec4 = ((Elab_dTypes.v_ecPutCtorTbl ec3) (Elab_dTypes.v_ctorTblOfDatas (Elab_dTypes.v_dtProgDatas prog))) in (let ec5 = ((Elab_dTypes.v_ecPutSols ec4) (Elab_dTypes.v_dtProgSols prog)) in (let ec5a = ((Elab_dTypes.v_ecPutDepths ec5) (Elab_dTypes.v_dtProgDepths prog)) in (let ec6 = ((Elab_dTypes.v_ecPutNext ec5a) (prog).Elab_dTypes.f_DtProgram_dtProgNext) in (let ec7 = ((Elab_dTypes.v_ecPutGlobalsTbl ec6) (Elab_dMeta.v_globalsTableOf (Elab_dTypes.v_dtProgGlobals prog))) in { B_dData_dTuple.f_Tuple2_t2_u0 = ec7; B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtProgGlobals prog) }))))))))))

# 1710 "Vuna/Compiler/Elab/Driver.vuna"
let v_candidateLe = (fun (mc0 : Base_dDiagnostic.t_Candidate) (mc1 : Base_dDiagnostic.t_Candidate) -> (match mc0 with
  | { Base_dDiagnostic.f_Candidate_candidateText = dtb__636; Base_dDiagnostic.f_Candidate_candidateSpan = dtb__637; Base_dDiagnostic.f_Candidate_candidateReason = dtb__638 } -> (match mc1 with
  | { Base_dDiagnostic.f_Candidate_candidateText = dtb__639; Base_dDiagnostic.f_Candidate_candidateSpan = dtb__640; Base_dDiagnostic.f_Candidate_candidateReason = dtb__641 } -> (dtb__636 <= dtb__639)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1707 "Vuna/Compiler/Elab/Driver.vuna"
let v_sortCandidates = (fun (cs : Base_dDiagnostic.t_Candidate B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_candidateLe) cs))

# 1714 "Vuna/Compiler/Elab/Driver.vuna"
let v_instCandidate = (fun (shown : string) (i : Elab_dTypes.t_DtInst) -> { Base_dDiagnostic.f_Candidate_candidateText = (Elab_dTypes.v_dtInstName i); Base_dDiagnostic.f_Candidate_candidateSpan = (i).Elab_dTypes.f_DtInst_dtInstSpan; Base_dDiagnostic.f_Candidate_candidateReason = (B_dData_dMaybe.C_Maybe_Just ((String.concat "" ["instance head "; (Core_dTerm.v_showTerm (i).Elab_dTypes.f_DtInst_dtInstHead); " does not match goal "; shown]))) })

# 1733 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_takeWhileDictChar = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__642, dtb__643) -> (if (if (dtb__642 = 32) then true else (dtb__642 = 41)) then (B_dData_dList.v_reverse mc1) else ((v_takeWhileDictChar dtb__643) (B_dData_dList.C_List__x58__x58_ (dtb__642, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1722 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictFamilyOfShown = (fun (s : string) -> (let cs = (B_dData_dList.dtp_unpack s) in (let body = (match cs with
  | B_dData_dList.C_List__x58__x58_ (dtb__644, dtb__645) -> (if (dtb__644 = 40) then dtb__645 else cs)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dList.dtp_pack ((v_takeWhileDictChar body) B_dData_dList.C_List_Nil)))))

# 1698 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictCandidatesOf = (fun (ec : Elab_dTypes.t_Ec) (shown : string) -> (let fam = (v_dictFamilyOfShown shown) in (let insts = (if (fam = "") then (Elab_dTypes.v_ecInstList ec) else ((Elab_dTypes.v_ecInstsFamily ec) fam)) in (v_sortCandidates ((B_dData_dList.v_map (v_instCandidate shown)) insts)))))

# 1739 "Vuna/Compiler/Elab/Driver.vuna"
let v_withMetaCreated = (fun (ec : Elab_dTypes.t_Ec) (m : int) (d : Base_dDiagnostic.t_Diagnostic) -> (match ((Elab_dMetaSpans.v_metaSpanOf ec) m) with
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | B_dData_dMaybe.C_Maybe_Just (dtb__646) -> ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldSpan ("created", dtb__646))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldNote ("metavariable created here"))) d))
  | _ -> failwith "DT: impossible branch"
))

# 835 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtEvalExprInInfoCore = (fun (prog : Elab_dTypes.t_DtProgram) (expr : Frontend_dAst.t_Expr) -> (match prog with
  | { Elab_dTypes.f_DtProgram_dtProgDatas = dtb__647; Elab_dTypes.f_DtProgram_dtProgDefs = dtb__648; Elab_dTypes.f_DtProgram_dtProgGoals = dtb__649; Elab_dTypes.f_DtProgram_dtProgSols = dtb__650; Elab_dTypes.f_DtProgram_dtProgGlobals = dtb__651; Elab_dTypes.f_DtProgram_dtProgInsts = dtb__652; Elab_dTypes.f_DtProgram_dtProgClasses = dtb__653; Elab_dTypes.f_DtProgram_dtProgNext = dtb__654; Elab_dTypes.f_DtProgram_dtProgDepths = dtb__655; Elab_dTypes.f_DtProgram_dtProgWarnings = dtb__656 } -> (let bodies = (v_defBodyPairs dtb__648) in (let ec0 = { Elab_dTypes.f_Ec_ecNext = dtb__654; Elab_dTypes.f_Ec_ecSols = dtb__650; Elab_dTypes.f_Ec_ecDefsRev = (B_dData_dList.v_reverse bodies); Elab_dTypes.f_Ec_ecDatas = dtb__647; Elab_dTypes.f_Ec_ecDataTbl = (Elab_dTypes.v_dataTblOfDatas dtb__647); Elab_dTypes.f_Ec_ecDepthRuns = B_dData_dList.C_List_Nil; Elab_dTypes.f_Ec_ecGoals = B_dData_dList.C_List_Nil; Elab_dTypes.f_Ec_ecLocals = B_dData_dList.C_List_Nil; Elab_dTypes.f_Ec_ecCollectLocals = false; Elab_dTypes.f_Ec_ecInsts = (Elab_dTypes.v_instStoreOf dtb__652); Elab_dTypes.f_Ec_ecClasses = dtb__653; Elab_dTypes.f_Ec_ecConstraints = Elab_dTypes.v_csEmpty; Elab_dTypes.f_Ec_ecDefTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) bodies); Elab_dTypes.f_Ec_ecGlobalsTbl = (Elab_dMeta.v_globalsTableOf dtb__651); Elab_dTypes.f_Ec_ecSolTbl = (Elab_dTypes.v_solsToTbl dtb__650); Elab_dTypes.f_Ec_ecGlobalsComplete = true; Elab_dTypes.f_Ec_ecClausesTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil); Elab_dTypes.f_Ec_ecCtorTbl = (Elab_dTypes.v_ctorTblOfDatas dtb__647); Elab_dTypes.f_Ec_ecCtorFamily = (Elab_dTypes.v_ctorFamilyOfDatas dtb__647); Elab_dTypes.f_Ec_ecHasLinear = (Elab_dTypes.v_datasHaveLinear dtb__647); Elab_dTypes.f_Ec_ecMetaSpans = B_dData_dList.C_List_Nil; Elab_dTypes.f_Ec_ecUseSpans = B_dData_dList.C_List_Nil; Elab_dTypes.f_Ec_ecWarnings = dtb__656; Elab_dTypes.f_Ec_ecCounters = B_dData_dList.C_List_Nil; Elab_dTypes.f_Ec_ecErrors = B_dData_dList.C_List_Nil } in ((Base_dCommon.v_bind ((((Elab_dTerm.v_inferE dtb__651) Elab_dTypes.v_emptyCtx) ec0) expr)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__657; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__658; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__659 } -> (let ec2 = ((v_resolveDictGoalsFix dtb__651) dtb__659) in (let _usols2 = (Elab_dTypes.v_ecSols ec2) in (let tyText = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm ec2) 0) ((Core_dEval.v_quote 0) ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) bodies)) (Elab_dTypes.v_ecSolsP ec2)) Core_dTerm.v_defaultFuel) dtb__658)))) in (match (Elab_dDict.v_firstUnsolvedInterpGoal ec2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__660) -> (Obj.magic (match (Elab_dDict.v_firstUnsolvedInterpGoalSpan ec2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__661) -> (Obj.magic (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__661) (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (dtb__660))) dtb__660))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (dtb__660))) dtb__660))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_unsolvedFrom dtb__654) (Elab_dTypes.v_ecNext ec2)) (Elab_dTypes.v_ecSolTbl ec2)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__662) -> (Obj.magic ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> (((v_withMetaCreated ec2) dtb__662) d))) (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dErrorCatalog_dElab.C_TcError_UnsolvedMetavarInfer ((string_of_int dtb__662)))) (string_of_int dtb__662))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Core_dEval.v_normalize (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) bodies)) (Elab_dTypes.v_ecSolsP ec2)) Core_dEval.v_normalizeFuelBound) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__657)) with
  | Core_dTerm.C_Value_VInt (dtb__663) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (string_of_int dtb__663); B_dData_dTuple.f_Tuple2_t2_u1 = tyText }))
  | dtb__664 -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_showValueRepl dtb__647) ec2) dtb__664); B_dData_dTuple.f_Tuple2_t2_u1 = tyText }))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 830 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtEvalExprInInfo = (fun (prog : Elab_dTypes.t_DtProgram) (expr : Frontend_dAst.t_Expr) -> ((v_dtEvalExprInInfoCore prog) expr))

# 824 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtEvalExprIn = (fun (prog : Elab_dTypes.t_DtProgram) (expr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_dtEvalExprInInfo prog) expr)) (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf p))))))

# 1421 "Vuna/Compiler/Elab/Driver.vuna"
let v_unsolvedMessage = (fun (ec : Elab_dTypes.t_Ec) (m : int) -> (match ((v_findGoal m) (Elab_dTypes.v_ecGoals ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__665) -> (let spot = (if ((dtb__665).Elab_dTypes.f_DtGoal_dtGoalName = "") then "?" else ("?" ^ (dtb__665).Elab_dTypes.f_DtGoal_dtGoalName)) in (let goalTy = ((Core_dEval.v_showValueAt (v_ctxDepthOf dtb__665)) (dtb__665).Elab_dTypes.f_DtGoal_dtGoalType) in (let detail = (String.concat "" [spot; " with goal "; goalTy]) in (((v_withMetaCreated ec) (dtb__665).Elab_dTypes.f_DtGoal_dtGoalMeta) ((Base_dDiagnostic.v_withFallbackSpan (dtb__665).Elab_dTypes.f_DtGoal_dtGoalSpan) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldSpan ("goal", (dtb__665).Elab_dTypes.f_DtGoal_dtGoalSpan))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldNote (("goal: " ^ goalTy)))) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_UnsolvedHole (detail))) (((dtp_arrayInsertAt [||]) 0) detail)))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let num = (string_of_int m) in (let hint = ((v_metaOwnerHint ec) m) in (((v_withMetaCreated ec) m) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldName (num))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldNote (hint))) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_UnsolvedMetavar (num, hint))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) hint)) 0) num)))))))
  | _ -> failwith "DT: impossible branch"
))

# 1297 "Vuna/Compiler/Elab/Driver.vuna"
let v_finishCore = (fun (termAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (core : t_ElabCore) -> (let ec4 = (core).f_ElabCore_coreEc in (let datas1 = (core).f_ElabCore_coreDatas in (let defs = (core).f_ElabCore_coreDefs in (let instDefs = (core).f_ElabCore_coreInstDefs in (let globals = (core).f_ElabCore_coreGlobals in (let projSpans = (core).f_ElabCore_coreProjSpans in (match (Elab_dDict.v_firstUnsolvedMemberGoal ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__666) -> (match (Elab_dDict.v_firstUnsolvedMemberGoalSpan ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__667) -> (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__667) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (dtb__666))) dtb__666)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (dtb__666))) dtb__666)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Elab_dDict.v_firstUnsolvedInterpGoal ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__668) -> (match (Elab_dDict.v_firstUnsolvedInterpGoalSpan ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__669) -> (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__669) (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (dtb__668))) dtb__668)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (dtb__668))) dtb__668)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_unsolvedMeta ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__670) -> (match ((Elab_dDict.v_firstUnsolvedDictGoalExhausted globals) ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__671) -> (Base_dDiagnostic.C_Check_ErrC ((((v_withMetaCreated ec4) dtb__670) dtb__671)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Elab_dDict.v_firstUnsolvedDictGoal ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__672) -> (let cands = ((v_dictCandidatesOf ec4) dtb__672) in (let createdOf = (match (Elab_dDict.v_firstUnsolvedDictGoalMeta ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__674) -> ((v_withMetaCreated ec4) dtb__674)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withMetaCreated ec4) dtb__670)
  | _ -> failwith "DT: impossible branch"
) in (match (Elab_dDict.v_firstUnsolvedDictGoalSpan ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__673) -> ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> (createdOf ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldCandidates (cands))) d)))) (((Base_dErrorCatalog_dElab.v_tcErr1 dtb__673) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (dtb__672))) dtb__672))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostic.v_onErrDiag (fun (d : Base_dDiagnostic.t_Diagnostic) -> (createdOf ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldCandidates (cands))) d)))) ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (dtb__672))) dtb__672))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC (((v_unsolvedMessage ec4) dtb__670)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.extra") (fun (_u : int) -> ((((Elab_dClass.v_extraDefsOf globals) ec4) projSpans) ((B_dData_dList.v_append instDefs) defs))))) (fun (extra : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let allDefs0 = ((Base_dCompilerObs.v_obsPure "vuna.elab.rezonk") (fun (_u : int) -> ((v_rezonkDefs ec4) ((B_dData_dList.v_append instDefs) ((B_dData_dList.v_append extra) defs))))) in ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.main.show") (fun (_u : int) -> (((v_synthMainShow ec4) globals) allDefs0)))) (fun (allDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let defsTblOut = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map (fun (x : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName x); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtDefType x) })) allDefs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) in (let globalsOut = ((B_dData_dList.v_map (fun (g : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dTuple_dOps.v_firstOf g)) defsTblOut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__675) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf g); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__675 }
  | B_dData_dMaybe.C_Maybe_Nothing -> g
  | _ -> failwith "DT: impossible branch"
))) globals) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "extradefs-done") else 0) in ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.usage") (fun (_u : int) -> ((Elab_dUsage.v_checkProgramUsage ec4) allDefs)))) (fun (ec5 : Elab_dTypes.t_Ec) -> (let termInput = (((Elab_dTermination_dInput.v_elabTermInput datas1) (Elab_dTypes.v_ecClasses ec5)) allDefs) in ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.term") (fun (_u : int) -> ((((Elab_dTermination.v_checkTerminationGroups (B_dData_dTuple_dOps.v_firstOf termInput)) (B_dData_dTuple_dOps.v_secondOf termInput)) termAux) decls)))) (fun (_u : int) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "termination-done") else 0) in (Base_dDiagnostic.C_Check_OkC ({ Elab_dTypes.f_DtProgram_dtProgDatas = datas1; Elab_dTypes.f_DtProgram_dtProgDefs = allDefs; Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_ecGoals ec5); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_ecSols ec5); Elab_dTypes.f_DtProgram_dtProgGlobals = globalsOut; Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_ecInstList ec5); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_ecClasses ec5); Elab_dTypes.f_DtProgram_dtProgNext = (Elab_dTypes.v_ecNext ec5); Elab_dTypes.f_DtProgram_dtProgDepths = (Elab_dTypes.v_ecDepthRuns ec5); Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_ecWarnings ec5) }))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 970 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramErrors = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let decls2 = ((v_maybeAddHasFieldInstances Elab_dPrelude.v_preludeGlobals) decls) in ((Base_dCommon.v_bind (Elab_dRecords.v_prepareDecls decls2)) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__676; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__677 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__677)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_elabProgramCoreWithAux true) Elab_dTypes.v_ecEmpty) Elab_dPrelude.v_preludeGlobals) dtb__676) ds2)) (fun (core : t_ElabCore) -> (let errs = (B_dData_dList.v_reverse (Elab_dTypes.v_ecErrors (core).f_ElabCore_coreEc)) in (if (Elab_dMeta.v_nonEmpty errs) then (Base_dDiagnostic.C_Check_OkC (errs)) else (match (((v_finishCore B_dData_dList.C_List_Nil) ds2) core) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__678) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb__678, B_dData_dList.C_List_Nil))))
  | Base_dDiagnostic.C_Check_OkC (dtb__679) -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 1381 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramGoWithAux = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (records : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (termAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_elabProgramCoreWithAux false) startEc) startGlobals) records) decls)) (fun (core : t_ElabCore) -> ((Base_dCompilerObs.v_obsCheck "vuna.elab.tail") (fun (_u : int) -> (((v_finishCore termAux) decls) core))))))

# 1006 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramFullWithAux = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (termAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let decls2 = ((v_maybeAddHasFieldInstances startGlobals) decls) in ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.prepare") (fun (_u : int) -> ((Elab_dRecords.v_prepareDeclsWith termAux) decls2)))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__680; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__681 } -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.deriving") (fun (_u : int) -> (Elab_dDerive.v_expandDerivings dtb__681)))) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.prepare") (fun (_u : int) -> (Elab_dRecords.v_prepareDecls termAux)))) (fun (ap : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match ap with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__682; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__683 } -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.deriving") (fun (_u : int) -> (Elab_dDerive.v_expandDerivings dtb__683)))) (fun (ads2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((v_elabProgramGoWithAux startEc) startGlobals) dtb__680) ads2) ds2)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))

# 1000 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramFullWith = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((((v_elabProgramFullWithAux startEc) startGlobals) B_dData_dList.C_List_Nil) decls))

# 1028 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramGoWith = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (records : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((v_elabProgramGoWithAux startEc) startGlobals) records) B_dData_dList.C_List_Nil) decls))

# 956 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramFull = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let decls2 = ((v_maybeAddHasFieldInstances Elab_dPrelude.v_preludeGlobals) decls) in ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.prepare") (fun (_u : int) -> (Elab_dRecords.v_prepareDecls decls2)))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__684; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__685 } -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.elab.deriving") (fun (_u : int) -> (Elab_dDerive.v_expandDerivings dtb__685)))) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((((v_elabProgramGoWith Elab_dTypes.v_ecEmpty) Elab_dPrelude.v_preludeGlobals) dtb__684) ds2)))
  | _ -> failwith "DT: impossible branch"
)))))

# 995 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramGo = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((((v_elabProgramGoWith Elab_dTypes.v_ecEmpty) Elab_dPrelude.v_preludeGlobals) B_dData_dList.C_List_Nil) decls))

# 1621 "Vuna/Compiler/Elab/Driver.vuna"
let v_goalsOfProgram = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_elabProgramFull decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (let ec = (B_dData_dTuple_dOps.v_firstOf (v_ecOfProgram prog)) in (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_map (v_goalInfoOf ec)) (Elab_dTypes.v_dtProgGoals prog))))))))

# 1660 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgram = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_elabProgramFull decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtProgDatas prog); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtProgDefs prog) })))))

# 240 "Vuna/Compiler/Elab/Driver.vuna"
let v_declDictName = (fun (p : t_DeclDictBinder) -> (match p with
  | { f_DeclDictBinder_declDictName = dtb__686; f_DeclDictBinder_declDictLevel = dtb__687; f_DeclDictBinder_declDictDom = dtb__688 } -> dtb__686
  | _ -> failwith "DT: impossible branch"
))

# 241 "Vuna/Compiler/Elab/Driver.vuna"
let v_declDictLevel = (fun (p : t_DeclDictBinder) -> (match p with
  | { f_DeclDictBinder_declDictName = dtb__689; f_DeclDictBinder_declDictLevel = dtb__690; f_DeclDictBinder_declDictDom = dtb__691 } -> dtb__690
  | _ -> failwith "DT: impossible branch"
))

# 242 "Vuna/Compiler/Elab/Driver.vuna"
let v_declDictDom = (fun (p : t_DeclDictBinder) -> (match p with
  | { f_DeclDictBinder_declDictName = dtb__692; f_DeclDictBinder_declDictLevel = dtb__693; f_DeclDictBinder_declDictDom = dtb__694 } -> dtb__694
  | _ -> failwith "DT: impossible branch"
))

# 272 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictSubstMeta = (fun (p : t_DictSubst) -> (match p with
  | { f_DictSubst_dictSubstMeta = dtb__695; f_DictSubst_dictSubstName = dtb__696; f_DictSubst_dictSubstQ = dtb__697 } -> dtb__695
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictSubstName = (fun (p : t_DictSubst) -> (match p with
  | { f_DictSubst_dictSubstMeta = dtb__698; f_DictSubst_dictSubstName = dtb__699; f_DictSubst_dictSubstQ = dtb__700 } -> dtb__699
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictSubstQ = (fun (p : t_DictSubst) -> (match p with
  | { f_DictSubst_dictSubstMeta = dtb__701; f_DictSubst_dictSubstName = dtb__702; f_DictSubst_dictSubstQ = dtb__703 } -> dtb__703
  | _ -> failwith "DT: impossible branch"
))

# 1034 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreDatas = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__704; f_ElabCore_coreEc = dtb__705; f_ElabCore_coreDefs = dtb__706; f_ElabCore_coreInstDefs = dtb__707; f_ElabCore_coreGlobals = dtb__708; f_ElabCore_coreProjSpans = dtb__709 } -> dtb__704
  | _ -> failwith "DT: impossible branch"
))

# 1035 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreEc = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__710; f_ElabCore_coreEc = dtb__711; f_ElabCore_coreDefs = dtb__712; f_ElabCore_coreInstDefs = dtb__713; f_ElabCore_coreGlobals = dtb__714; f_ElabCore_coreProjSpans = dtb__715 } -> dtb__711
  | _ -> failwith "DT: impossible branch"
))

# 1036 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreDefs = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__716; f_ElabCore_coreEc = dtb__717; f_ElabCore_coreDefs = dtb__718; f_ElabCore_coreInstDefs = dtb__719; f_ElabCore_coreGlobals = dtb__720; f_ElabCore_coreProjSpans = dtb__721 } -> dtb__718
  | _ -> failwith "DT: impossible branch"
))

# 1037 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreInstDefs = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__722; f_ElabCore_coreEc = dtb__723; f_ElabCore_coreDefs = dtb__724; f_ElabCore_coreInstDefs = dtb__725; f_ElabCore_coreGlobals = dtb__726; f_ElabCore_coreProjSpans = dtb__727 } -> dtb__725
  | _ -> failwith "DT: impossible branch"
))

# 1038 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreGlobals = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__728; f_ElabCore_coreEc = dtb__729; f_ElabCore_coreDefs = dtb__730; f_ElabCore_coreInstDefs = dtb__731; f_ElabCore_coreGlobals = dtb__732; f_ElabCore_coreProjSpans = dtb__733 } -> dtb__732
  | _ -> failwith "DT: impossible branch"
))

# 1039 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreProjSpans = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__734; f_ElabCore_coreEc = dtb__735; f_ElabCore_coreDefs = dtb__736; f_ElabCore_coreInstDefs = dtb__737; f_ElabCore_coreGlobals = dtb__738; f_ElabCore_coreProjSpans = dtb__739 } -> dtb__739
  | _ -> failwith "DT: impossible branch"
))

# 1546 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoSpan = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__740; f_DtGoalInfo_dtGoalInfoGoal = dtb__741; f_DtGoalInfo_dtGoalInfoCtx = dtb__742; f_DtGoalInfo_dtGoalInfoName = dtb__743; f_DtGoalInfo_dtGoalInfoSplits = dtb__744 } -> dtb__740
  | _ -> failwith "DT: impossible branch"
))

# 1547 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoGoal = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__745; f_DtGoalInfo_dtGoalInfoGoal = dtb__746; f_DtGoalInfo_dtGoalInfoCtx = dtb__747; f_DtGoalInfo_dtGoalInfoName = dtb__748; f_DtGoalInfo_dtGoalInfoSplits = dtb__749 } -> dtb__746
  | _ -> failwith "DT: impossible branch"
))

# 1548 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoCtx = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__750; f_DtGoalInfo_dtGoalInfoGoal = dtb__751; f_DtGoalInfo_dtGoalInfoCtx = dtb__752; f_DtGoalInfo_dtGoalInfoName = dtb__753; f_DtGoalInfo_dtGoalInfoSplits = dtb__754 } -> dtb__752
  | _ -> failwith "DT: impossible branch"
))

# 1549 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoName = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__755; f_DtGoalInfo_dtGoalInfoGoal = dtb__756; f_DtGoalInfo_dtGoalInfoCtx = dtb__757; f_DtGoalInfo_dtGoalInfoName = dtb__758; f_DtGoalInfo_dtGoalInfoSplits = dtb__759 } -> dtb__758
  | _ -> failwith "DT: impossible branch"
))

# 1551 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoSplits = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__760; f_DtGoalInfo_dtGoalInfoGoal = dtb__761; f_DtGoalInfo_dtGoalInfoCtx = dtb__762; f_DtGoalInfo_dtGoalInfoName = dtb__763; f_DtGoalInfo_dtGoalInfoSplits = dtb__764 } -> dtb__764
  | _ -> failwith "DT: impossible branch"
))

# 1579 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtLocalInfoName = (fun (p : t_DtLocalBindInfo) -> (match p with
  | { f_DtLocalBindInfo_dtLocalInfoName = dtb__765; f_DtLocalBindInfo_dtLocalInfoSpan = dtb__766; f_DtLocalBindInfo_dtLocalInfoType = dtb__767 } -> dtb__765
  | _ -> failwith "DT: impossible branch"
))

# 1580 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtLocalInfoSpan = (fun (p : t_DtLocalBindInfo) -> (match p with
  | { f_DtLocalBindInfo_dtLocalInfoName = dtb__768; f_DtLocalBindInfo_dtLocalInfoSpan = dtb__769; f_DtLocalBindInfo_dtLocalInfoType = dtb__770 } -> dtb__769
  | _ -> failwith "DT: impossible branch"
))

# 1581 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtLocalInfoType = (fun (p : t_DtLocalBindInfo) -> (match p with
  | { f_DtLocalBindInfo_dtLocalInfoName = dtb__771; f_DtLocalBindInfo_dtLocalInfoSpan = dtb__772; f_DtLocalBindInfo_dtLocalInfoType = dtb__773 } -> dtb__773
  | _ -> failwith "DT: impossible branch"
))

# 1594 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtElabGoals = (fun (p : t_DtElabInfo) -> (match p with
  | { f_DtElabInfo_dtElabGoals = dtb__774; f_DtElabInfo_dtElabLocals = dtb__775 } -> dtb__774
  | _ -> failwith "DT: impossible branch"
))

# 1595 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtElabLocals = (fun (p : t_DtElabInfo) -> (match p with
  | { f_DtElabInfo_dtElabGoals = dtb__776; f_DtElabInfo_dtElabLocals = dtb__777 } -> dtb__777
  | _ -> failwith "DT: impossible branch"
))
