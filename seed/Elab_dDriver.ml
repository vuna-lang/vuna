open Vuna_runtime
type t_DeclDictBinder = { f_DeclDictBinder_declDictName : string; f_DeclDictBinder_declDictLevel : int; f_DeclDictBinder_declDictDom : Core_dTerm.t_Value }
and t_DictSubst = { f_DictSubst_dictSubstMeta : int; f_DictSubst_dictSubstName : string; f_DictSubst_dictSubstQ : int }
and t_ElabCore = { f_ElabCore_coreDatas : Elab_dTypes.t_DtData B_dData_dList.t_List; f_ElabCore_coreEc : Elab_dTypes.t_Ec; f_ElabCore_coreDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List; f_ElabCore_coreInstDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List; f_ElabCore_coreGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List; f_ElabCore_coreProjSpans : (string, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List }
and t_DtGoalInfo = { f_DtGoalInfo_dtGoalInfoSpan : Base_dSource.t_Span; f_DtGoalInfo_dtGoalInfoGoal : string; f_DtGoalInfo_dtGoalInfoCtx : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_DtGoalInfo_dtGoalInfoName : string }

# 41 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_countNames = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (let cur = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__0) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> dtb__2
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
) in ((v_countNames dtb__1) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__0) (cur + 1)) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vuna/Compiler/Elab/Driver.vuna"
let v_showCounters = (fun (names : string B_dData_dList.t_List) -> ((B_dData_dString.v_join ",") ((B_dData_dList.v_map (fun (p : (string, int) B_dData_dPair.t_Pair) -> (String.concat "" [((B_dTrait_dInterp.v_interp B_dTrait_dInterp.v_Interp_uc9feaa570847b590_uString) (B_dData_dPair.v_firstOf (Obj.magic p))); "="; ((B_dTrait_dInterp.v_interp (B_dTrait_dInterp.v_Interp_uc9feaa570847b590_ua B_dData_dInt.v_Show_u0077d73cf424e521_uInt)) (B_dData_dPair.v_secondOf (Obj.magic p)))]))) ((B_dData_dSort.v_sortBy (fun (a : (string, int) B_dData_dPair.t_Pair) (b : (string, int) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic a))) (B_dData_dPair.v_firstOf (Obj.magic b))))) (B_dContainer_dHashMap.v_toList ((v_countNames names) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))))))

# 109 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_leadingImplicitCtxGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TPi (dtb__3, dtb__4, dtb__5, dtb__6, dtb__7) -> (if dtb__4 then (let domVal = ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv mc0)) dtb__6) in ((v_leadingImplicitCtxGo (((Elab_dTypes.v_ctxBindValue dtb__3) domVal) mc0)) dtb__7)) else mc0)
  | _ -> mc0
))

# 106 "Vuna/Compiler/Elab/Driver.vuna"
let v_leadingImplicitCtx = (fun (ty0 : Core_dTerm.t_Term) -> ((v_leadingImplicitCtxGo Elab_dTypes.v_emptyCtx) ty0))

# 149 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_splitMemberCtx = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (let r = (v_splitMemberCtx dtb__9) in (if (Frontend_dName.v_isMemberConstraintExpr dtb__8) then { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__8, (B_dData_dPair.v_firstOf r))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf r) } else { B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf r); B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (dtb__8, (B_dData_dPair.v_secondOf r))) }))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 158 "Vuna/Compiler/Elab/Driver.vuna"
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

# 166 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_elabMemberConstraintDoms = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc4 : Base_dSource.t_Span) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> ((Base_dCommon.v_bind ((((Elab_dTerm.v_checkType mc0) mc1) mc2) ((v_memberSugarExpr mc2) dtb__21))) (fun (p : (Core_dTerm.t_Term, (Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut9 = p in (match nd_uscrut9 with
  | { B_dData_dPair.f_Pair_first = dtb__23; B_dData_dPair.f_Pair_second = dtb__24 } -> (match dtb__24 with
  | { B_dData_dPair.f_Pair_first = dtb__25; B_dData_dPair.f_Pair_second = dtb__26 } -> ((Base_dCommon.v_bind (((((v_elabMemberConstraintDoms mc0) mc1) dtb__26) dtb__22) mc4)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__27; B_dData_dPair.f_Pair_second = dtb__28 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__27)); B_dData_dPair.f_Pair_second = dtb__28 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 202 "Vuna/Compiler/Elab/Driver.vuna"
let v_sigMemberName = (fun (k : int) -> ("_member" ^ (string_of_int k)))

# 188 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_prependSigMembers = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> (Core_dTerm.C_Term_TPi ((v_sigMemberName mc2), true, Core_dTerm.C_Rig_Rig0, dtb__29, (((v_prependSigMembers mc0) dtb__30) (mc2 + 1))))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_insertSigMembersRev = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> ((((v_insertSigMembersRev (((((Core_dTerm.v_insertImplicitBinder (v_sigMemberName mc2)) mc3) Core_dTerm.C_Rig_Rig0) dtb__31) mc0)) dtb__32) (mc2 - 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vuna/Compiler/Elab/Driver.vuna"
let v_insertSigMembers = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> (if (mc2 <= 0) then (((v_prependSigMembers mc0) mc1) 0) else ((((v_insertSigMembersRev mc0) mc1) ((B_dData_dList.v_length mc1) - 1)) (mc2 - 1)))
))

# 229 "Vuna/Compiler/Elab/Driver.vuna"
let v_sigDictName = (fun (k : int) -> ("_ctx" ^ (string_of_int k)))

# 219 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_prependSigDicts = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (Core_dTerm.C_Term_TPi ((v_sigDictName mc2), true, Core_dTerm.C_Rig_RigOmega, dtb__33, (((v_prependSigDicts mc0) dtb__34) (mc2 + 1))))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_insertSigDictsRev = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__35, dtb__36) -> ((((v_insertSigDictsRev ((((Core_dTerm.v_insertDictBinder (v_sigDictName mc2)) mc3) dtb__35) mc0)) dtb__36) (mc2 - 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Elab/Driver.vuna"
let v_insertSigDicts = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> (if (mc2 <= 0) then (((v_prependSigDicts mc0) mc1) 0) else ((((v_insertSigDictsRev mc0) mc1) ((B_dData_dList.v_length mc1) - 1)) (mc2 - 1)))
))

# 123 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabSigDictBinders = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Term) (mc3 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc4 : Base_dSource.t_Span) -> (match mc3 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = mc1 }))
  | _ -> (let split = (v_splitMemberCtx mc3) in (let memberExprs = (B_dData_dPair.v_firstOf split) in (let otherExprs = (B_dData_dPair.v_secondOf split) in (let leadCtx = (v_leadingImplicitCtx mc2) in ((Base_dCommon.v_bind ((Elab_dTrait.v_constraintPartsOf mc4) otherExprs)) (fun (parts : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((((Elab_dTrait.v_elabConstraintDomains (Elab_dTypes.v_ecClasses mc1)) mc0) leadCtx) parts) mc4) mc1)) (fun (q : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((((v_elabMemberConstraintDoms mc0) leadCtx) (B_dData_dPair.v_secondOf q)) memberExprs) mc4)) (fun (m : (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (let doms = (B_dData_dPair.v_firstOf q) in (let ec1 = (B_dData_dPair.v_secondOf q) in (let memberDoms = (B_dData_dPair.v_firstOf m) in (let ec2 = (B_dData_dPair.v_secondOf m) in (let ty1 = (((v_insertSigDicts mc2) doms) (Elab_dTrait.v_leadingImplicitCount mc2)) in (let ty2 = (((v_insertSigMembers ty1) memberDoms) (Elab_dTrait.v_leadingImplicitCount ty1)) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ty2; B_dData_dPair.f_Pair_second = ec2 }))))))))))))))))))
))

# 88 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_elabSigsGo = (fun (mc0 : (string, (Frontend_dAst.t_Expr B_dData_dList.t_List, (Frontend_dAst.t_Expr, Base_dSource.t_Span) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ec) (mc3 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (match dtb__37 with
  | { B_dData_dPair.f_Pair_first = dtb__39; B_dData_dPair.f_Pair_second = dtb__40 } -> (match dtb__40 with
  | { B_dData_dPair.f_Pair_first = dtb__41; B_dData_dPair.f_Pair_second = dtb__42 } -> (match dtb__42 with
  | { B_dData_dPair.f_Pair_first = dtb__43; B_dData_dPair.f_Pair_second = dtb__44 } -> ((Base_dCommon.v_bind ((((Elab_dTerm.v_checkType mc1) Elab_dTypes.v_emptyCtx) mc2) dtb__43)) (fun (p : (Core_dTerm.t_Term, (Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut20 = p in (match nd_uscrut20 with
  | { B_dData_dPair.f_Pair_first = dtb__45; B_dData_dPair.f_Pair_second = dtb__46 } -> (match dtb__46 with
  | { B_dData_dPair.f_Pair_first = dtb__47; B_dData_dPair.f_Pair_second = dtb__48 } -> ((Base_dCommon.v_bind (((((v_elabSigDictBinders mc1) dtb__48) dtb__45) dtb__41) dtb__44)) (fun (q : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__49; B_dData_dPair.f_Pair_second = dtb__50 } -> (let sigTy0 = (((Elab_dMeta.v_zonkTerm dtb__50) 0) dtb__49) in ((((v_elabSigsGo dtb__38) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__39; B_dData_dPair.f_Pair_second = sigTy0 }, mc1))) ((Elab_dTypes.v_ecPutGlobalsTbl dtb__50) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__39) sigTy0) (Elab_dTypes.v_ecGlobalsTbl dtb__50)))) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__39; B_dData_dPair.f_Pair_second = sigTy0 }, mc3))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append mc1) (B_dData_dList.v_reverse mc3)); B_dData_dPair.f_Pair_second = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabSigs = (fun (sigs : (string, (Frontend_dAst.t_Expr B_dData_dList.t_List, (Frontend_dAst.t_Expr, Base_dSource.t_Span) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((((v_elabSigsGo sigs) globals) ((Elab_dTypes.v_ecSetGlobalsComplete ((Elab_dTypes.v_ecPutGlobalsTbl ec) (Elab_dMeta.v_globalsTableOf globals))) true)) B_dData_dList.C_List_Nil))

# 247 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_declaredDictBindersGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Core_dTerm.t_Term) (mc3 : t_DeclDictBinder B_dData_dList.t_List) -> (match mc2 with
  | Core_dTerm.C_Term_TPi (dtb__51, dtb__52, dtb__53, dtb__54, dtb__55) -> (if dtb__52 then (let domVal = ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv mc1)) dtb__54) in (let acc2 = (if ((Elab_dDict.v_isDictDomain mc0) domVal) then (B_dData_dList.C_List__x58__x58_ ({ f_DeclDictBinder_declDictName = dtb__51; f_DeclDictBinder_declDictLevel = (Elab_dTypes.v_ctxDepth mc1); f_DeclDictBinder_declDictDom = domVal }, mc3)) else mc3) in ((((v_declaredDictBindersGo mc0) (((Elab_dTypes.v_ctxBindValue dtb__51) domVal) mc1)) dtb__55) acc2))) else (B_dData_dList.v_reverse mc3))
  | _ -> (B_dData_dList.v_reverse mc3)
))

# 244 "Vuna/Compiler/Elab/Driver.vuna"
let v_declaredDictBinders = (fun (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Term) -> ((((v_declaredDictBindersGo ec) Elab_dTypes.v_emptyCtx) ty) B_dData_dList.C_List_Nil))

# 305 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictDomMatches = (fun (ec : Elab_dTypes.t_Ec) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) 0) ((Elab_dTypes.v_forceVal ec) a)) ((Elab_dTypes.v_forceVal ec) b)) with
  | Base_dDiag.C_Check_OkC (dtb__56) -> true
  | Base_dDiag.C_Check_ErrC (dtb__57) -> false
  | _ -> failwith "DT: impossible branch"
))

# 300 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_firstMatchDictBinder = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : t_DeclDictBinder B_dData_dList.t_List) (mc2 : Core_dTerm.t_Value) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__58, dtb__59) -> (if (((v_dictDomMatches mc0) (dtb__58).f_DeclDictBinder_declDictDom) mc2) then (B_dData_dMaybe.C_Maybe_Just (dtb__58)) else (((v_firstMatchDictBinder mc0) dtb__59) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 275 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_solveDeclaredDictGoalsGo = (fun (ec : Elab_dTypes.t_Ec) (binders : t_DeclDictBinder B_dData_dList.t_List) (goals : Elab_dTypes.t_Constraint B_dData_dList.t_List) (kept : Elab_dTypes.t_Constraint B_dData_dList.t_List) (acc : t_DictSubst B_dData_dList.t_List) -> (let nd_uscrut5 = goals in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__60, dtb__61) -> (match dtb__60 with
  | { Elab_dTypes.f_Constraint_conId = dtb__62; Elab_dTypes.f_Constraint_conKind = dtb__63; Elab_dTypes.f_Constraint_conMeta = dtb__64; Elab_dTypes.f_Constraint_conDom = dtb__65; Elab_dTypes.f_Constraint_conSpan = dtb__66; Elab_dTypes.f_Constraint_conDepth = dtb__67 } -> (match ((Core_dTerm.v_metaLookup dtb__64) (Elab_dTypes.v_ecSolTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> (((((v_solveDeclaredDictGoalsGo ec) binders) dtb__61) (B_dData_dList.C_List__x58__x58_ (dtb__60, kept))) acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_firstMatchDictBinder ec) binders) dtb__65) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_solveDeclaredDictGoalsGo ec) binders) dtb__61) (B_dData_dList.C_List__x58__x58_ (dtb__60, kept))) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> (let q = ((dtb__69).f_DeclDictBinder_declDictLevel + 1) in (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) ((dtb__69).f_DeclDictBinder_declDictLevel + 1)) dtb__64) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ((dtb__69).f_DeclDictBinder_declDictName, (dtb__69).f_DeclDictBinder_declDictLevel, B_dData_dList.C_List_Nil))))) with
  | Base_dDiag.C_Check_OkC (dtb__70) -> (((((v_solveDeclaredDictGoalsGo ((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__70))) binders) dtb__61) kept) (B_dData_dList.C_List__x58__x58_ ({ f_DictSubst_dictSubstMeta = dtb__64; f_DictSubst_dictSubstName = (dtb__69).f_DeclDictBinder_declDictName; f_DictSubst_dictSubstQ = q }, acc)))
  | Base_dDiag.C_Check_ErrC (dtb__71) -> (((((v_solveDeclaredDictGoalsGo ec) binders) dtb__61) (B_dData_dList.C_List__x58__x58_ (dtb__60, kept))) acc)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse acc); B_dData_dPair.f_Pair_second = ((Elab_dTypes.v_ecPutPending ec) (B_dData_dList.v_reverse kept)) }
  | _ -> failwith "DT: impossible branch"
)))

# 311 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_applyDeclaredDictSubsts = (fun (mc0 : t_DictSubst B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> ((v_applyDeclaredDictSubsts dtb__73) ((((Core_dTerm.v_substMetaVar (dtb__72).f_DictSubst_dictSubstMeta) (dtb__72).f_DictSubst_dictSubstName) (dtb__72).f_DictSubst_dictSubstQ) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vuna/Compiler/Elab/Driver.vuna"
let v_solveDeclaredDictGoals = (fun (ec : Elab_dTypes.t_Ec) (ty : Core_dTerm.t_Term) (body : Core_dTerm.t_Term) -> (match (Elab_dTypes.v_ecPendingList ec) with
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = body; B_dData_dPair.f_Pair_second = ec }
  | _ -> (match ((v_declaredDictBinders ec) ty) with
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = body; B_dData_dPair.f_Pair_second = ec }
  | dtb__74 -> (let solved = (((((v_solveDeclaredDictGoalsGo ec) dtb__74) (Elab_dTypes.v_ecPendingList ec)) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) in { B_dData_dPair.f_Pair_first = ((v_applyDeclaredDictSubsts (B_dData_dPair.v_firstOf solved)) body); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf solved) })
)
))

# 321 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_clausesTblGo = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (match dtb__75 with
  | Frontend_dAst.C_Decl_DFun (dtb__77, dtb__78, dtb__79, dtb__80) -> (let cur = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__77) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__81) -> dtb__81
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in ((v_clausesTblGo dtb__76) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__77) ((B_dData_dList.v_append cur) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__78; B_dData_dPair.f_Pair_second = dtb__79 }, B_dData_dList.C_List_Nil)))) mc1)))
  | _ -> ((v_clausesTblGo dtb__76) mc1)
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 318 "Vuna/Compiler/Elab/Driver.vuna"
let v_clausesTblOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_clausesTblGo decls) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 334 "Vuna/Compiler/Elab/Driver.vuna"
let v_clausesOfTbl = (fun (ec : Elab_dTypes.t_Ec) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) (ec).Elab_dTypes.f_Ec_ecClausesTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> dtb__82
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dAst.v_clausesFor decls) name)
  | _ -> failwith "DT: impossible branch"
))

# 340 "Vuna/Compiler/Elab/Driver.vuna"
let v_defAlreadyDone = (fun (name : string) (ec : Elab_dTypes.t_Ec) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) (Elab_dTypes.v_ecDefTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 350 "Vuna/Compiler/Elab/Driver.vuna"
let v_defBodyPair = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__84) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName d); B_dData_dPair.f_Pair_second = dtb__84 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 347 "Vuna/Compiler/Elab/Driver.vuna"
let v_defBodyPairs = (fun (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((B_dData_dList.v_mapMaybe v_defBodyPair) defs))

# 475 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_checkAllDefinedGo = (fun (mc0 : (string, (Frontend_dAst.t_Expr B_dData_dList.t_List, (Frontend_dAst.t_Expr, Base_dSource.t_Span) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, Base_dSource.t_Span) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__86) -> (match dtb__85 with
  | { B_dData_dPair.f_Pair_first = dtb__87; B_dData_dPair.f_Pair_second = dtb__88 } -> (match dtb__88 with
  | { B_dData_dPair.f_Pair_first = dtb__89; B_dData_dPair.f_Pair_second = dtb__90 } -> (match dtb__90 with
  | { B_dData_dPair.f_Pair_first = dtb__91; B_dData_dPair.f_Pair_second = dtb__92 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__87) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__87) mc2) then (((Base_dDiagnostics_dTc.v_tcErr1 dtb__93) (Base_dDiagnostics_dTc.C_TcErr_AxiomWithDefinition (dtb__87))) dtb__87) else ((((v_checkAllDefinedGo dtb__86) mc1) mc2) mc3))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__87) mc2) then (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__87) mc1) then ((((v_checkAllDefinedGo dtb__86) mc1) mc2) mc3) else (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withFallbackSpan dtb__92) ((Base_dDiagnostics_dTc.v_tcMsg (Base_dDiagnostics_dTc.C_TcErr_SignatureNoDef (dtb__87))) (B_dData_dVec.C_Vec__x58__x58_ (dtb__87, B_dData_dVec.C_Vec_Nil))))))) else (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withFallbackSpan dtb__92) ((Base_dDiagnostics_dTc.v_tcMsg (Base_dDiagnostics_dTc.C_TcErr_SignatureNoDef (dtb__87))) (B_dData_dVec.C_Vec__x58__x58_ (dtb__87, B_dData_dVec.C_Vec_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 494 "Vuna/Compiler/Elab/Driver.vuna"
let v_funNamesTbl = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (B_dContainer_dHashMap.v_ofNames (Elab_dTermination.v_dfunNames decls)))

# 502 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_axiomSpanPairs = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (let nd_uscrut4 = dtb__94 in (match nd_uscrut4 with
  | Frontend_dAst.C_Decl_DInstance (dtb__96, dtb__97, dtb__98, dtb__99) -> (v_axiomSpanPairs dtb__95)
  | Frontend_dAst.C_Decl_DTrait (dtb__100, dtb__101, dtb__102, dtb__103, dtb__104) -> (v_axiomSpanPairs dtb__95)
  | Frontend_dAst.C_Decl_DRecord (dtb__105, dtb__106, dtb__107, dtb__108, dtb__109, dtb__110, dtb__111) -> (v_axiomSpanPairs dtb__95)
  | Frontend_dAst.C_Decl_DFun (dtb__112, dtb__113, dtb__114, dtb__115) -> (v_axiomSpanPairs dtb__95)
  | Frontend_dAst.C_Decl_DSig (dtb__116, dtb__117, dtb__118, dtb__119) -> (v_axiomSpanPairs dtb__95)
  | Frontend_dAst.C_Decl_DExtern (dtb__120, dtb__121, dtb__122, dtb__123) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__120; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_nodeRefSpan dtb__123) }, (v_axiomSpanPairs dtb__95)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__124, dtb__125, dtb__126) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__124; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_nodeRefSpan dtb__126) }, (v_axiomSpanPairs dtb__95)))
  | Frontend_dAst.C_Decl_DData (dtb__127, dtb__128, dtb__129, dtb__130, dtb__131, dtb__132, dtb__133, dtb__134, dtb__135, dtb__136) -> (v_axiomSpanPairs dtb__95)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 499 "Vuna/Compiler/Elab/Driver.vuna"
let v_axiomSpansTbl = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (v_axiomSpanPairs decls)))

# 467 "Vuna/Compiler/Elab/Driver.vuna"
let v_checkAllDefined = (fun (sigs : (string, (Frontend_dAst.t_Expr B_dData_dList.t_List, (Frontend_dAst.t_Expr, Base_dSource.t_Span) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((((v_checkAllDefinedGo sigs) (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_map B_dData_dPair.v_firstOf) globals))) (v_funNamesTbl decls)) (v_axiomSpansTbl decls)))

# 517 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_hasFunClause = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (match dtb__137 with
  | Frontend_dAst.C_Decl_DFun (dtb__139, dtb__140, dtb__141, dtb__142) -> (if (dtb__139 = mc0) then true else ((v_hasFunClause mc0) dtb__138))
  | _ -> ((v_hasFunClause mc0) dtb__138)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 525 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_axiomSpanOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__143, dtb__144) -> (let nd_uscrut5 = dtb__143 in (match nd_uscrut5 with
  | Frontend_dAst.C_Decl_DInstance (dtb__145, dtb__146, dtb__147, dtb__148) -> ((v_axiomSpanOf mc0) dtb__144)
  | Frontend_dAst.C_Decl_DTrait (dtb__149, dtb__150, dtb__151, dtb__152, dtb__153) -> ((v_axiomSpanOf mc0) dtb__144)
  | Frontend_dAst.C_Decl_DRecord (dtb__154, dtb__155, dtb__156, dtb__157, dtb__158, dtb__159, dtb__160) -> ((v_axiomSpanOf mc0) dtb__144)
  | Frontend_dAst.C_Decl_DFun (dtb__161, dtb__162, dtb__163, dtb__164) -> ((v_axiomSpanOf mc0) dtb__144)
  | Frontend_dAst.C_Decl_DSig (dtb__165, dtb__166, dtb__167, dtb__168) -> ((v_axiomSpanOf mc0) dtb__144)
  | Frontend_dAst.C_Decl_DExtern (dtb__169, dtb__170, dtb__171, dtb__172) -> (if (dtb__169 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__172))) else ((v_axiomSpanOf mc0) dtb__144))
  | Frontend_dAst.C_Decl_DAxiom (dtb__173, dtb__174, dtb__175) -> (if (dtb__173 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__175))) else ((v_axiomSpanOf mc0) dtb__144))
  | Frontend_dAst.C_Decl_DData (dtb__176, dtb__177, dtb__178, dtb__179, dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185) -> ((v_axiomSpanOf mc0) dtb__144)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 575 "Vuna/Compiler/Elab/Driver.vuna"
let v_checkExternArrayElem = (fun (mc0 : Base_dSource.t_Span) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__186) -> (match dtb__186 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__187, dtb__188) -> (if (Base_dIntrinsics.v_isFfiScalarName dtb__187) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dTc.v_tcErr1 mc0) (Base_dDiagnostics_dTc.C_TcErr_FfiTypeUnsupported (("Array " ^ dtb__187)))) dtb__187))
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 mc0) (Base_dDiagnostics_dTc.C_TcErr_FfiTypeUnsupported ("Array element is not a basic type"))) "array-element")
)
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 mc0) (Base_dDiagnostics_dTc.C_TcErr_FfiTypeUnsupported ("Array element is not a basic type"))) "array-element")
))

# 562 "Vuna/Compiler/Elab/Driver.vuna"
let v_checkExternDomain = (fun (mc0 : Base_dSource.t_Span) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__189) -> (match dtb__189 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__190, dtb__191) -> (if (Base_dIntrinsics.v_isFfiScalarName dtb__190) then (Base_dDiag.C_Check_OkC (0)) else (if (dtb__190 = "Array") then (let nd_uscrut5 = dtb__191 in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__192, dtb__193) -> (match dtb__193 with
  | B_dData_dList.C_List_Nil -> ((v_checkExternArrayElem mc0) dtb__192)
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 mc0) (Base_dDiagnostics_dTc.C_TcErr_FfiTypeUnsupported ("Array needs one type argument"))) "Array")
)
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 mc0) (Base_dDiagnostics_dTc.C_TcErr_FfiTypeUnsupported ("Array needs one type argument"))) "Array")
)) else (((Base_dDiagnostics_dTc.v_tcErr1 mc0) (Base_dDiagnostics_dTc.C_TcErr_FfiTypeUnsupported (dtb__190))) dtb__190)))
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 mc0) (Base_dDiagnostics_dTc.C_TcErr_FfiTypeUnsupported ("non-global type"))) "non-global")
)
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 mc0) (Base_dDiagnostics_dTc.C_TcErr_FfiTypeUnsupported ("non-basic type"))) "non-basic")
))

# 546 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_checkExternValue = (fun (mc0 : Base_dSource.t_Span) (mc1 : int) (mc2 : int) (mc3 : Core_dTerm.t_Value) -> (match mc3 with
  | Core_dTerm.C_Value_VPi (dtb__194, dtb__195, dtb__196, dtb__197, dtb__198) -> (if (mc1 <= 0) then (((Base_dDiagnostics_dTc.v_tcErr1 mc0) (Base_dDiagnostics_dTc.C_TcErr_FfiTypeUnsupported ("too many parameters"))) "too many parameters") else (if dtb__195 then (((Base_dDiagnostics_dTc.v_tcErr1 mc0) (Base_dDiagnostics_dTc.C_TcErr_FfiTypeUnsupported ("implicit parameter"))) "implicit parameter") else ((Base_dCommon.v_bind ((v_checkExternDomain mc0) dtb__197)) (fun (_u : int) -> ((((v_checkExternValue mc0) (mc1 - 1)) (mc2 + 1)) ((Core_dEval.v_applyClosure dtb__198) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__194, mc2, B_dData_dList.C_List_Nil))))))))))
  | _ -> (if (mc1 <= 0) then (((Base_dDiagnostics_dTc.v_tcErr1 mc0) (Base_dDiagnostics_dTc.C_TcErr_FfiTypeUnsupported ("too many parameters"))) "too many parameters") else ((v_checkExternDomain mc0) mc3))
))

# 543 "Vuna/Compiler/Elab/Driver.vuna"
let v_checkExternTy = (fun (sp : Base_dSource.t_Span) (tyTerm : Core_dTerm.t_Term) -> ((((v_checkExternValue sp) 64) 0) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm)))

# 599 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_allReplCtors = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__199, dtb__200) -> ((B_dData_dList.v_append (Elab_dTypes.v_dtDataCtors dtb__199)) (v_allReplCtors dtb__200))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 645 "Vuna/Compiler/Elab/Driver.vuna"
let v_replShortName = (fun (g : string) -> (B_dData_dPair.v_secondOf (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot g))))

# 655 "Vuna/Compiler/Elab/Driver.vuna"
let v_appendLastTerm = (fun (xs : Core_dTerm.t_Term B_dData_dList.t_List) (x : Core_dTerm.t_Term) -> ((B_dData_dList.v_append xs) (B_dData_dList.C_List__x58__x58_ (x, B_dData_dList.C_List_Nil))))

# 648 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_spineOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__201, dtb__202, dtb__203) -> (match (v_spineOf dtb__201) with
  | { B_dData_dPair.f_Pair_first = dtb__204; B_dData_dPair.f_Pair_second = dtb__205 } -> { B_dData_dPair.f_Pair_first = dtb__204; B_dData_dPair.f_Pair_second = ((v_appendLastTerm dtb__205) dtb__202) }
  | _ -> { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TApp (dtb__201, dtb__202, dtb__203)); B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
)
  | _ -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
))

# 659 "Vuna/Compiler/Elab/Driver.vuna"
let v_replNatZeroName = "Base.Data.Nat.Nat.Zero"

# 663 "Vuna/Compiler/Elab/Driver.vuna"
let v_replNatSuccName = "Base.Data.Nat.Nat.Succ"

# 799 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_zipKeptArgs = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__206, dtb__207) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__208, dtb__209) -> (match dtb__208 with
  | { B_dData_dPair.f_Pair_first = dtb__210; B_dData_dPair.f_Pair_second = dtb__211 } -> (if (Core_dTerm.v_rigIsErased (B_dData_dPair.v_secondOf dtb__206)) then ((v_zipKeptArgs dtb__207) dtb__209) else (B_dData_dList.C_List__x58__x58_ (dtb__210, ((v_zipKeptArgs dtb__207) dtb__209))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_firstOf (Obj.magic p)))) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 793 "Vuna/Compiler/Elab/Driver.vuna"
let v_keptCtorArgs = (fun (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match ((Elab_dMeta.v_findCtorIn c) ctors) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_firstOf (Obj.magic p)))) args)
  | B_dData_dMaybe.C_Maybe_Just (dtb__212) -> ((v_zipKeptArgs (Elab_dTypes.v_dtCtorTelescope dtb__212)) args)
  | _ -> failwith "DT: impossible branch"
))

# 666 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_replNatValue = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match t with
  | Core_dTerm.C_Term_TCon (dtb__213, dtb__214) -> (if (dtb__213 = v_replNatZeroName) then (B_dData_dMaybe.C_Maybe_Just (0)) else (if (dtb__213 = v_replNatSuccName) then (let nd_uscrut5 = (((v_keptCtorArgs ctors) dtb__213) dtb__214) in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__215, dtb__216) -> (match dtb__216 with
  | B_dData_dList.C_List_Nil -> (match (((v_replNatValue (fuel - 1)) ctors) dtb__215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__217 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 806 "Vuna/Compiler/Elab/Driver.vuna"
let v_replListNilName = "Base.Data.List.List.Nil"

# 810 "Vuna/Compiler/Elab/Driver.vuna"
let v_replListConsName = "Base.Data.List.List.::"

# 813 "Vuna/Compiler/Elab/Driver.vuna"
let v_replPairName = "Base.Data.Pair.Pair"

# 817 "Vuna/Compiler/Elab/Driver.vuna"
let v_replJustName = "Base.Data.Maybe.Maybe.Just"

# 821 "Vuna/Compiler/Elab/Driver.vuna"
let v_replNothingName = "Base.Data.Maybe.Maybe.Nothing"

# 776 "Vuna/Compiler/Elab/Driver.vuna"
let v_isReplAtom = (fun (mc0 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TCon (dtb__218, dtb__219) -> (if (if (if (dtb__218 = v_replListNilName) then true else (dtb__218 = v_replPairName)) then true else (dtb__218 = v_replNothingName)) then true else ((B_dData_dList.v_length (((v_keptCtorArgs mc0) dtb__218) dtb__219)) = 0))
  | Core_dTerm.C_Term_TMeta (dtb__220) -> true
  | Core_dTerm.C_Term_TType (dtb__221) -> true
  | Core_dTerm.C_Term_TGlobal (dtb__222) -> true
  | Core_dTerm.C_Term_TVar (dtb__223, dtb__224, dtb__225) -> true
  | Core_dTerm.C_Term_TBool (dtb__226) -> true
  | Core_dTerm.C_Term_TFloat (dtb__227) -> true
  | Core_dTerm.C_Term_TStr (dtb__228) -> true
  | Core_dTerm.C_Term_TInt (dtb__229) -> true
  | _ -> false
))

# 603 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_renderReplTerm = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Core_dTerm.v_showTerm t) else (let nd_uscrut3 = t in (match nd_uscrut3 with
  | Core_dTerm.C_Term_TRecord (dtb__230, dtb__231) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TFloat (dtb__232) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TIf (dtb__233, dtb__234, dtb__235) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TBool (dtb__236) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TStr (dtb__237) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TInt (dtb__238) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TRecUpd (dtb__239, dtb__240, dtb__241, dtb__242, dtb__243) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TProj (dtb__244, dtb__245, dtb__246, dtb__247, dtb__248) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TCase (dtb__249, dtb__250) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TMk (dtb__251, dtb__252) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TCon (dtb__253, dtb__254) -> ((((v_renderReplCtor (fuel - 1)) ctors) dtb__253) dtb__254)
  | Core_dTerm.C_Term_TApp (dtb__255, dtb__256, dtb__257) -> (((v_renderReplApp (fuel - 1)) ctors) (Core_dTerm.C_Term_TApp (dtb__255, dtb__256, dtb__257)))
  | Core_dTerm.C_Term_TLam (dtb__258, dtb__259, dtb__260, dtb__261, dtb__262) -> "<\229\135\189\230\149\176>"
  | Core_dTerm.C_Term_TPi (dtb__263, dtb__264, dtb__265, dtb__266, dtb__267) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TType (dtb__268) -> (Core_dTerm.v_showTerm t)
  | Core_dTerm.C_Term_TGlobal (dtb__269) -> (v_replShortName dtb__269)
  | Core_dTerm.C_Term_TMeta (dtb__270) -> "_"
  | Core_dTerm.C_Term_TVar (dtb__271, dtb__272, dtb__273) -> (Core_dTerm.v_showTerm t)
  | _ -> failwith "DT: impossible branch"
))))
# 634 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplApp = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Core_dTerm.v_showTerm t) else (match (v_spineOf t) with
  | { B_dData_dPair.f_Pair_first = dtb__274; B_dData_dPair.f_Pair_second = dtb__275 } -> (match dtb__274 with
  | Core_dTerm.C_Term_TGlobal (dtb__276) -> ((v_replShortName dtb__276) ^ (((v_renderReplArgs (fuel - 1)) ctors) dtb__275))
  | _ -> (Core_dTerm.v_showTerm t)
)
  | _ -> failwith "DT: impossible branch"
)))
# 686 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplCtor = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (let kept = (((v_keptCtorArgs ctors) c) args) in (if (c = v_replNatZeroName) then "0" else (if (c = v_replNatSuccName) then (let nd_uscrut5 = kept in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__277, dtb__278) -> (match dtb__278 with
  | B_dData_dList.C_List_Nil -> (match (((v_replNatValue (fuel - 1)) ctors) dtb__277) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> (string_of_int (dtb__279 + 1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Succ") kept)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Succ") kept)
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Succ") kept)
)) else (if (c = v_replListNilName) then "[]" else (if (c = v_replListConsName) then (((v_renderReplList (fuel - 1)) ctors) kept) else (if (c = v_replPairName) then (((v_renderReplPair (fuel - 1)) ctors) kept) else (if (c = v_replJustName) then ((((v_renderReplUnary (fuel - 1)) ctors) "Just") kept) else (if (c = v_replNothingName) then "Nothing" else ((((v_renderReplGeneric (fuel - 1)) ctors) (v_replShortName c)) kept)))))))))))
# 704 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplList = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__280, dtb__281) -> (if (mc0 <= 0) then "[]" else (let nd_uscrut6 = dtb__281 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__282, dtb__283) -> (match dtb__283 with
  | B_dData_dList.C_List_Nil -> (match (((v_renderReplListTail (mc0 - 1)) mc1) dtb__282) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__284) -> (String.concat "" ["["; (((v_renderReplArg (mc0 - 1)) mc1) dtb__280); dtb__284])
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_renderReplGeneric (mc0 - 1)) mc1) "(::)") (B_dData_dList.C_List__x58__x58_ (dtb__280, (B_dData_dList.C_List__x58__x58_ (dtb__282, B_dData_dList.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_renderReplGeneric (mc0 - 1)) mc1) "(::)") (B_dData_dList.C_List__x58__x58_ (dtb__280, dtb__281)))
)
  | _ -> ((((v_renderReplGeneric (mc0 - 1)) mc1) "(::)") (B_dData_dList.C_List__x58__x58_ (dtb__280, dtb__281)))
)))
  | B_dData_dList.C_List_Nil -> "[]"
  | _ -> failwith "DT: impossible branch"
))
# 717 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplListTail = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match t with
  | Core_dTerm.C_Term_TCon (dtb__285, dtb__286) -> (if (dtb__285 = v_replListNilName) then (B_dData_dMaybe.C_Maybe_Just ("]")) else (if (dtb__285 = v_replListConsName) then (let nd_uscrut5 = (((v_keptCtorArgs ctors) dtb__285) dtb__286) in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__287, dtb__288) -> (match dtb__288 with
  | B_dData_dList.C_List__x58__x58_ (dtb__289, dtb__290) -> (match dtb__290 with
  | B_dData_dList.C_List_Nil -> (match (((v_renderReplListTail (fuel - 1)) ctors) dtb__289) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__291) -> (B_dData_dMaybe.C_Maybe_Just ((String.concat "" [", "; (((v_renderReplArg (fuel - 1)) ctors) dtb__287); dtb__291])))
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
# 737 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplPair = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (args : Core_dTerm.t_Term B_dData_dList.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__292, dtb__293) -> (match dtb__293 with
  | B_dData_dList.C_List__x58__x58_ (dtb__294, dtb__295) -> (match dtb__295 with
  | B_dData_dList.C_List_Nil -> (String.concat "" ["("; (((v_renderReplArg (fuel - 1)) ctors) dtb__292); ", "; (((v_renderReplArg (fuel - 1)) ctors) dtb__294); ")"])
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Pair") args)
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Pair") args)
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) "Pair") args)
))))
# 746 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplUnary = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (label : string) (args : Core_dTerm.t_Term B_dData_dList.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (let nd_uscrut4 = args in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__296, dtb__297) -> (match dtb__297 with
  | B_dData_dList.C_List_Nil -> (String.concat "" [label; " "; (((v_renderReplArg (fuel - 1)) ctors) dtb__296)])
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) label) args)
)
  | _ -> ((((v_renderReplGeneric (fuel - 1)) ctors) label) args)
))))
# 755 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplGeneric = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (label : string) (args : Core_dTerm.t_Term B_dData_dList.t_List) -> (if (fuel <= 0) then "<\229\128\188>" else (label ^ (((v_renderReplArgs (fuel - 1)) ctors) args))))
# 759 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplArgs = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__298, dtb__299) -> (if (mc0 <= 0) then "" else (String.concat "" [" "; (((v_renderReplArg (mc0 - 1)) mc1) dtb__298); (((v_renderReplArgs (mc0 - 1)) mc1) dtb__299)]))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 767 "Vuna/Compiler/Elab/Driver.vuna"
and v_renderReplArg = (fun (fuel : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then "<\229\128\188>" else (if ((v_isReplAtom ctors) t) then (((v_renderReplTerm (fuel - 1)) ctors) t) else (String.concat "" ["("; (((v_renderReplTerm (fuel - 1)) ctors) t); ")"]))))

# 596 "Vuna/Compiler/Elab/Driver.vuna"
let v_showValueRepl = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (((v_renderReplTerm 512) (v_allReplCtors datas)) (((Elab_dMeta.v_zonkTerm ec) 0) ((Core_dEval.v_quote 0) v))))

# 895 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_hasHasFieldDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__300, dtb__301) -> (match dtb__300 with
  | Frontend_dAst.C_Decl_DTrait (dtb__302, dtb__303, dtb__304, dtb__305, dtb__306) -> (if (dtb__302 = Base_dIntrinsics.v_hasFieldTraitName) then true else (v_hasHasFieldDecls dtb__301))
  | _ -> (v_hasHasFieldDecls dtb__301)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 903 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_shortRecordMetas = (fun (mc0 : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__307, dtb__308) -> (if ((Elab_dMeta.v_baseNameOf (dtb__307).Elab_dRecords.f_RecordMeta_recordMetaName) = (dtb__307).Elab_dRecords.f_RecordMeta_recordMetaName) then (B_dData_dList.C_List__x58__x58_ (dtb__307, (v_shortRecordMetas dtb__308))) else (v_shortRecordMetas dtb__308))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 912 "Vuna/Compiler/Elab/Driver.vuna"
let v_hasFieldInstancesOfDecls = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Elab_dRecords.v_recordHasFieldInstances (v_shortRecordMetas (Elab_dRecords.v_recordsOfDecls decls))))

# 916 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_hasExplicitHasFieldInstance = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__309, dtb__310) -> (match dtb__309 with
  | Frontend_dAst.C_Decl_DInstance (dtb__311, dtb__312, dtb__313, dtb__314) -> (let nd_uscrut8 = dtb__312 in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EFloat (dtb__315, dtb__316) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_EInterp (dtb__317, dtb__318) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_EDo (dtb__319, dtb__320) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__321, dtb__322, dtb__323) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_ERecord (dtb__324, dtb__325, dtb__326) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_EField (dtb__327, dtb__328, dtb__329) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_EIf (dtb__330, dtb__331, dtb__332, dtb__333) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_ECase (dtb__334, dtb__335, dtb__336) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_ELet (dtb__337, dtb__338, dtb__339, dtb__340) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_EPi (dtb__341, dtb__342, dtb__343, dtb__344, dtb__345, dtb__346) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_EApp (dtb__347, dtb__348, dtb__349) -> (match dtb__347 with
  | Frontend_dAst.C_Expr_EVar (dtb__350, dtb__351) -> (if (dtb__350 = Base_dIntrinsics.v_hasFieldTraitName) then true else (v_hasExplicitHasFieldInstance dtb__310))
  | _ -> (v_hasExplicitHasFieldInstance dtb__310)
)
  | Frontend_dAst.C_Expr_ELam (dtb__352, dtb__353, dtb__354) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_EStr (dtb__355, dtb__356) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_EInt (dtb__357, dtb__358) -> (v_hasExplicitHasFieldInstance dtb__310)
  | Frontend_dAst.C_Expr_EVar (dtb__359, dtb__360) -> (if (dtb__359 = Base_dIntrinsics.v_hasFieldTraitName) then true else (v_hasExplicitHasFieldInstance dtb__310))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (v_hasExplicitHasFieldInstance dtb__310)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 943 "Vuna/Compiler/Elab/Driver.vuna"
let v_maybeAddHasFieldInstances = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (if (v_hasExplicitHasFieldInstance decls) then decls else (match ((Elab_dMeta.v_globalLookup Base_dIntrinsics.v_hasFieldGetFieldName) globals) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__361) -> ((B_dData_dList.v_append decls) (v_hasFieldInstancesOfDecls decls))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (v_hasHasFieldDecls decls) then ((B_dData_dList.v_append decls) (v_hasFieldInstancesOfDecls decls)) else decls)
  | _ -> failwith "DT: impossible branch"
)))

# 1129 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_findDefByName = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__362, dtb__363) -> (if ((Elab_dTypes.v_dtDefName dtb__362) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__362)) else ((v_findDefByName mc0) dtb__363))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1136 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainActionOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__364, dtb__365, dtb__366) -> (match dtb__364 with
  | Core_dTerm.C_Term_TApp (dtb__367, dtb__368, dtb__369) -> (match dtb__367 with
  | Core_dTerm.C_Term_TGlobal (dtb__370) -> (if (dtb__370 = Base_dIntrinsics.v_effTypeName) then { B_dData_dPair.f_Pair_first = "eff"; B_dData_dPair.f_Pair_second = dtb__365 } else { B_dData_dPair.f_Pair_first = "other"; B_dData_dPair.f_Pair_second = mc0 })
  | _ -> { B_dData_dPair.f_Pair_first = "other"; B_dData_dPair.f_Pair_second = mc0 }
)
  | _ -> { B_dData_dPair.f_Pair_first = "other"; B_dData_dPair.f_Pair_second = mc0 }
)
  | _ -> { B_dData_dPair.f_Pair_first = "other"; B_dData_dPair.f_Pair_second = mc0 }
))

# 1144 "Vuna/Compiler/Elab/Driver.vuna"
let v_isNilRowTerm = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TCon (dtb__371, dtb__372) -> (match dtb__372 with
  | B_dData_dList.C_List_Nil -> (dtb__371 = Base_dIntrinsics.v_effRowNilCtor)
  | _ -> false
)
  | Core_dTerm.C_Term_TGlobal (dtb__373) -> (dtb__373 = Base_dIntrinsics.v_effRowNilCtor)
  | _ -> false
))

# 1151 "Vuna/Compiler/Elab/Driver.vuna"
let v_isBuiltinHostLabel = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__374) -> (match dtb__374 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__375, dtb__376) -> (Base_dIntrinsics.v_isBuiltinEffectTag dtb__375)
  | _ -> false
)
  | _ -> false
))

# 1156 "Vuna/Compiler/Elab/Driver.vuna"
let v_builtinHostLabelOf = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__377) -> (match dtb__377 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__378, dtb__379) -> (if (dtb__378 = Base_dIntrinsics.v_effNamedName) then (let nd_uscrut4 = dtb__379 in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__380, dtb__381) -> (match dtb__381 with
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> (B_dData_dMaybe.C_Maybe_Just (dtb__382))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__378, dtb__379)))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1166 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_isBuiltinHostRowValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VCon (dtb__384, dtb__385) -> (if (dtb__384 = Base_dIntrinsics.v_effRowNilCtor) then true else (if (dtb__384 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut3 = dtb__385 in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__386, dtb__387) -> (match dtb__387 with
  | B_dData_dList.C_List__x58__x58_ (dtb__388, dtb__389) -> (match (v_builtinHostLabelOf dtb__386) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__390) -> (if (v_isBuiltinHostLabel dtb__390) then (v_isBuiltinHostRowValue dtb__388) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
)) else false))
  | _ -> false
))

# 1182 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainEntryRowCheck = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Base_dSource.t_Span) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TApp (dtb__391, dtb__392, dtb__393) -> (match dtb__391 with
  | Core_dTerm.C_Term_TApp (dtb__394, dtb__395, dtb__396) -> (match dtb__394 with
  | Core_dTerm.C_Term_TGlobal (dtb__397) -> (if (dtb__397 = Base_dIntrinsics.v_effTypeName) then (let rowV = ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl mc0)) (Elab_dTypes.v_ecSolsP mc0)) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__395)) in (let named = (((Elab_dTerm_dImpl.v_rowNonDefaultHostEntries 64) mc0) rowV) in (if ((Elab_dTerm_dImpl.v_isNilRowValue mc0) rowV) then (Base_dDiag.C_Check_OkC (0)) else (match named with
  | B_dData_dList.C_List__x58__x58_ (dtb__398, dtb__399) -> (((Base_dDiagnostics_dTc.v_tcErr1 mc2) (Base_dDiagnostics_dTc.C_TcErr_EntryInstanceNotDefault ((Elab_dTerm_dImpl.v_joinEffectLabels named)))) (Elab_dTerm_dImpl.v_joinEffectLabels named))
  | B_dData_dList.C_List_Nil -> (if (v_isBuiltinHostRowValue rowV) then (Base_dDiag.C_Check_OkC (0)) else (match (((Elab_dTerm_dImpl.v_rowEffectLabels 64) mc0) rowV) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__400) -> (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) dtb__400) B_dData_dList.C_List_Nil) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dTc.v_tcErr1 mc2) (Base_dDiagnostics_dTc.C_TcErr_UnhandledEffects ((Elab_dTerm_dImpl.v_joinEffectLabels dtb__400)))) (Elab_dTerm_dImpl.v_joinEffectLabels dtb__400)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dTc.v_tcErr1 mc2) (Base_dDiagnostics_dTc.C_TcErr_UnhandledEffects ((Core_dTerm.v_showTerm dtb__395)))) (Core_dTerm.v_showTerm dtb__395))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))) else (Base_dDiag.C_Check_OkC (0)))
  | _ -> (Base_dDiag.C_Check_OkC (0))
)
  | _ -> (Base_dDiag.C_Check_OkC (0))
)
  | _ -> (Base_dDiag.C_Check_OkC (0))
))

# 1208 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainShowBuiltinTy = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__401) -> (let nd_uscrut2 = dtb__401 in (match nd_uscrut2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__402, dtb__403) -> (match dtb__403 with
  | B_dData_dList.C_List_Nil -> ((B_dData_dList.v_memName dtb__402) (B_dData_dList.C_List__x58__x58_ (Base_dIntrinsics.v_intTypeName, (B_dData_dList.C_List__x58__x58_ (Base_dIntrinsics.v_natTypeName, (B_dData_dList.C_List__x58__x58_ (Base_dIntrinsics.v_strTypeName, (B_dData_dList.C_List__x58__x58_ (Base_dIntrinsics.v_boolTypeName, (B_dData_dList.C_List__x58__x58_ (Base_dIntrinsics.v_floatTypeName, B_dData_dList.C_List_Nil)))))))))))
  | _ -> false
)
  | _ -> false
))
  | _ -> false
))

# 1217 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainHasParams = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__404, dtb__405, dtb__406, dtb__407, dtb__408) -> true
  | _ -> false
))

# 1223 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainArityErr = (fun (sp : Base_dSource.t_Span) (ty : Core_dTerm.t_Term) -> (let st = (Core_dTerm.v_showTerm ty) in (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_MainArity (st))) st)))

# 1254 "Vuna/Compiler/Elab/Driver.vuna"
let v_matchedBodies = (fun (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__409) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName d); B_dData_dPair.f_Pair_second = dtb__409 }, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))) defs))

# 1294 "Vuna/Compiler/Elab/Driver.vuna"
let v_mainShowMissing = (fun (sp : Base_dSource.t_Span) (tyVal : Core_dTerm.t_Value) -> (let st = (Core_dTerm.v_showTerm ((Core_dEval.v_quote 0) tyVal)) in (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_NoInstanceFound (st))) st)))

# 1409 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_resolveDictGoalsFixGo = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (n : int) -> (let ec2 = ((Elab_dDict.v_resolveDictGoals globals) ec) in (if (n <= 0) then ec2 else (if ((Elab_dTypes.v_ecPendingCount ec2) < (Elab_dTypes.v_ecPendingCount ec)) then (((v_resolveDictGoalsFixGo globals) ec2) (n - 1)) else ec2))))

# 1403 "Vuna/Compiler/Elab/Driver.vuna"
let v_resolveDictGoalsFix = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (n : int) -> (match (Elab_dTypes.v_ecPendingList ec) with
  | B_dData_dList.C_List_Nil -> ec
  | _ -> (((v_resolveDictGoalsFixGo globals) ec) n)
))

# 1456 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_termHasMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__410, dtb__411, dtb__412) -> (if (if ((v_termHasMeta mc0) dtb__410) then true else ((v_termHasMeta mc0) dtb__411)) then true else ((v_termHasMeta mc0) dtb__412))
  | Core_dTerm.C_Term_TBool (dtb__413) -> false
  | Core_dTerm.C_Term_TFloat (dtb__414) -> false
  | Core_dTerm.C_Term_TStr (dtb__415) -> false
  | Core_dTerm.C_Term_TInt (dtb__416) -> false
  | Core_dTerm.C_Term_TCase (dtb__417, dtb__418) -> (if ((v_termHasMeta mc0) dtb__417) then true else ((v_anyAltHasMeta mc0) dtb__418))
  | Core_dTerm.C_Term_TRecUpd (dtb__419, dtb__420, dtb__421, dtb__422, dtb__423) -> (if ((v_termHasMeta mc0) dtb__419) then true else ((v_termHasMeta mc0) dtb__423))
  | Core_dTerm.C_Term_TProj (dtb__424, dtb__425, dtb__426, dtb__427, dtb__428) -> ((v_termHasMeta mc0) dtb__424)
  | Core_dTerm.C_Term_TRecord (dtb__429, dtb__430) -> ((v_anyArgHasMeta mc0) dtb__430)
  | Core_dTerm.C_Term_TMk (dtb__431, dtb__432) -> ((v_anyArgHasMeta mc0) dtb__432)
  | Core_dTerm.C_Term_TCon (dtb__433, dtb__434) -> ((v_anyArgHasMeta mc0) dtb__434)
  | Core_dTerm.C_Term_TApp (dtb__435, dtb__436, dtb__437) -> (if ((v_termHasMeta mc0) dtb__435) then true else ((v_termHasMeta mc0) dtb__436))
  | Core_dTerm.C_Term_TLam (dtb__438, dtb__439, dtb__440, dtb__441, dtb__442) -> (let tys = (let nd_uscrut7 = dtb__440 in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__443) -> (match dtb__443 with
  | { B_dData_dPair.f_Pair_first = dtb__444; B_dData_dPair.f_Pair_second = dtb__445 } -> (match dtb__445 with
  | { B_dData_dPair.f_Pair_first = dtb__446; B_dData_dPair.f_Pair_second = dtb__447 } -> (if ((v_termHasMetaMaybe mc0) dtb__446) then true else ((v_termHasMetaMaybe mc0) dtb__447))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else ((v_termHasMeta mc0) dtb__442)))
  | Core_dTerm.C_Term_TPi (dtb__448, dtb__449, dtb__450, dtb__451, dtb__452) -> (if ((v_termHasMeta mc0) dtb__451) then true else ((v_termHasMeta mc0) dtb__452))
  | Core_dTerm.C_Term_TType (dtb__453) -> false
  | Core_dTerm.C_Term_TGlobal (dtb__454) -> false
  | Core_dTerm.C_Term_TVar (dtb__455, dtb__456, dtb__457) -> false
  | Core_dTerm.C_Term_TMeta (dtb__458) -> (dtb__458 = mc0)
  | _ -> failwith "DT: impossible branch"
))
# 1482 "Vuna/Compiler/Elab/Driver.vuna"
and v_anyArgHasMeta = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__459, dtb__460) -> (match dtb__459 with
  | { B_dData_dPair.f_Pair_first = dtb__461; B_dData_dPair.f_Pair_second = dtb__462 } -> (if ((v_termHasMeta mc0) dtb__461) then true else ((v_anyArgHasMeta mc0) dtb__460))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1486 "Vuna/Compiler/Elab/Driver.vuna"
and v_anyAltHasMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__463, dtb__464) -> (if ((v_termHasMeta mc0) (Core_dTerm.v_caseAltBody dtb__463)) then true else ((v_anyAltHasMeta mc0) dtb__464))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1490 "Vuna/Compiler/Elab/Driver.vuna"
and v_termHasMetaMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__465) -> ((v_termHasMeta mc0) dtb__465)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1451 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_findDefWithMeta = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__466, dtb__467) -> (match dtb__466 with
  | { B_dData_dPair.f_Pair_first = dtb__468; B_dData_dPair.f_Pair_second = dtb__469 } -> (if ((v_termHasMeta mc1) dtb__469) then (B_dData_dMaybe.C_Maybe_Just ((String.concat "" [dtb__468; " body="; (Core_dTerm.v_showTerm dtb__469)]))) else ((v_findDefWithMeta dtb__467) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1445 "Vuna/Compiler/Elab/Driver.vuna"
let v_metaOwnerHint = (fun (ec : Elab_dTypes.t_Ec) (m : int) -> (match ((v_findDefWithMeta (Elab_dTypes.v_ecDefs ec)) m) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__470) -> (String.concat "" [" (in `"; dtb__470; "`)"])
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1496 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_termHasAnyMeta = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__471, dtb__472, dtb__473) -> (if (if (v_termHasAnyMeta dtb__471) then true else (v_termHasAnyMeta dtb__472)) then true else (v_termHasAnyMeta dtb__473))
  | Core_dTerm.C_Term_TBool (dtb__474) -> false
  | Core_dTerm.C_Term_TFloat (dtb__475) -> false
  | Core_dTerm.C_Term_TStr (dtb__476) -> false
  | Core_dTerm.C_Term_TInt (dtb__477) -> false
  | Core_dTerm.C_Term_TCase (dtb__478, dtb__479) -> (if (v_termHasAnyMeta dtb__478) then true else (v_anyAltHasAnyMeta dtb__479))
  | Core_dTerm.C_Term_TRecUpd (dtb__480, dtb__481, dtb__482, dtb__483, dtb__484) -> (if (v_termHasAnyMeta dtb__480) then true else (v_termHasAnyMeta dtb__484))
  | Core_dTerm.C_Term_TProj (dtb__485, dtb__486, dtb__487, dtb__488, dtb__489) -> (v_termHasAnyMeta dtb__485)
  | Core_dTerm.C_Term_TRecord (dtb__490, dtb__491) -> (v_anyArgHasAnyMeta dtb__491)
  | Core_dTerm.C_Term_TMk (dtb__492, dtb__493) -> (v_anyArgHasAnyMeta dtb__493)
  | Core_dTerm.C_Term_TCon (dtb__494, dtb__495) -> (v_anyArgHasAnyMeta dtb__495)
  | Core_dTerm.C_Term_TApp (dtb__496, dtb__497, dtb__498) -> (if (v_termHasAnyMeta dtb__496) then true else (v_termHasAnyMeta dtb__497))
  | Core_dTerm.C_Term_TLam (dtb__499, dtb__500, dtb__501, dtb__502, dtb__503) -> (let tys = (let nd_uscrut6 = dtb__501 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__504) -> (match dtb__504 with
  | { B_dData_dPair.f_Pair_first = dtb__505; B_dData_dPair.f_Pair_second = dtb__506 } -> (match dtb__506 with
  | { B_dData_dPair.f_Pair_first = dtb__507; B_dData_dPair.f_Pair_second = dtb__508 } -> (if (v_termHasAnyMetaMaybe dtb__507) then true else (v_termHasAnyMetaMaybe dtb__508))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (v_termHasAnyMeta dtb__503)))
  | Core_dTerm.C_Term_TPi (dtb__509, dtb__510, dtb__511, dtb__512, dtb__513) -> (if (v_termHasAnyMeta dtb__512) then true else (v_termHasAnyMeta dtb__513))
  | Core_dTerm.C_Term_TType (dtb__514) -> false
  | Core_dTerm.C_Term_TGlobal (dtb__515) -> false
  | Core_dTerm.C_Term_TVar (dtb__516, dtb__517, dtb__518) -> false
  | Core_dTerm.C_Term_TMeta (dtb__519) -> true
  | _ -> failwith "DT: impossible branch"
))
# 1522 "Vuna/Compiler/Elab/Driver.vuna"
and v_anyArgHasAnyMeta = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__520, dtb__521) -> (match dtb__520 with
  | { B_dData_dPair.f_Pair_first = dtb__522; B_dData_dPair.f_Pair_second = dtb__523 } -> (if (v_termHasAnyMeta dtb__522) then true else (v_anyArgHasAnyMeta dtb__521))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1526 "Vuna/Compiler/Elab/Driver.vuna"
and v_anyAltHasAnyMeta = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__524, dtb__525) -> (if (v_termHasAnyMeta (Core_dTerm.v_caseAltBody dtb__524)) then true else (v_anyAltHasAnyMeta dtb__525))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1530 "Vuna/Compiler/Elab/Driver.vuna"
and v_termHasAnyMetaMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__526) -> (v_termHasAnyMeta dtb__526)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 360 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabOneDef = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (name : string) (tyTerm : Core_dTerm.t_Term) (sp : Base_dSource.t_Span) (ec : Elab_dTypes.t_Ec) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Driver") ("DEF " ^ name)) else 0) in (let startCid = (Elab_dTypes.v_ecNextConstraintId ec) in ((Base_dCommon.v_bind (((Base_dObs.v_obsDefCheck "vuna.def.elab") name) (fun (_u : int) -> (((((Elab_dTrait.v_elabFunDef globals) ec) (((v_clausesOfTbl ec) decls) name)) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm)) sp)))) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Driver") ("FUN " ^ name)) else 0) in ((Base_dObs.v_obsCheck "vuna.elab.post") (fun (_u : int) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__527; B_dData_dPair.f_Pair_second = dtb__528 } -> (let solvedDecl = (((v_solveDeclaredDictGoals dtb__528) tyTerm) dtb__527) in (let bodyTerm1 = (B_dData_dPair.v_firstOf solvedDecl) in (let ec1b = (B_dData_dPair.v_secondOf solvedDecl) in (let lifted = (((((Elab_dTrait.v_liftFreeDictGoals name) startCid) ec1b) tyTerm) bodyTerm1) in (let liftedTy = (B_dData_dPair.v_firstOf lifted) in (let liftedBody = (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf lifted)) in (let liftedEc = (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf lifted)) in (let cleanTerm = (if (v_termHasAnyMeta liftedBody) then ((Elab_dDict.v_substDictTerm liftedEc) liftedBody) else liftedBody) in (let ecGlobals = ((Elab_dTypes.v_ecPutGlobalsTbl liftedEc) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) liftedTy) (Elab_dTypes.v_ecGlobalsTbl liftedEc))) in (let ecWithDef = ((Elab_dTypes.v_ecAddDef ecGlobals) { B_dData_dPair.f_Pair_first = name; B_dData_dPair.f_Pair_second = cleanTerm }) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.C_DtDef_DtDef (name, liftedTy, cleanTerm, (B_dData_dMaybe.C_Maybe_Just (sp)))); B_dData_dPair.f_Pair_second = ecWithDef }))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 397 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_resumeBodies = (fun (mc0 : bool) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc5 : Elab_dTypes.t_Ec) (mc6 : Base_dDiag.t_Diagnostic) -> (if mc0 then ((((((v_elabBodies mc0) mc1) mc2) mc3) mc4) ((Elab_dTypes.v_ecAddError mc5) mc6)) else (Base_dDiag.C_Check_ErrC (mc6))))
# 404 "Vuna/Compiler/Elab/Driver.vuna"
and v_elabBodies = (fun (mc0 : bool) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc5 : Elab_dTypes.t_Ec) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__529, dtb__530) -> (let nd_uscrut9 = dtb__529 in (match nd_uscrut9 with
  | Frontend_dAst.C_Decl_DInstance (dtb__531, dtb__532, dtb__533, dtb__534) -> ((((((v_elabBodies mc0) dtb__530) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DTrait (dtb__535, dtb__536, dtb__537, dtb__538, dtb__539) -> ((((((v_elabBodies mc0) dtb__530) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DRecord (dtb__540, dtb__541, dtb__542, dtb__543, dtb__544, dtb__545, dtb__546) -> ((((((v_elabBodies mc0) dtb__530) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DFun (dtb__547, dtb__548, dtb__549, dtb__550) -> (match (((Elab_dMeta.v_globalsLookup dtb__547) mc2) mc5) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__550)) (Base_dDiagnostics_dTc.C_TcErr_ExpectedSignature (dtb__547))) dtb__547) with
  | Base_dDiag.C_Check_OkC (dtb__551) -> ((((((v_elabBodies mc0) dtb__530) mc2) mc3) mc4) mc5)
  | Base_dDiag.C_Check_ErrC (dtb__552) -> (((((((v_resumeBodies mc0) dtb__530) mc2) mc3) mc4) mc5) dtb__552)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__553) -> (if ((v_defAlreadyDone dtb__547) mc5) then ((((((v_elabBodies mc0) dtb__530) mc2) mc3) mc4) mc5) else (match ((((((v_elabOneDef (B_dData_dList.C_List__x58__x58_ (dtb__529, dtb__530))) mc2) dtb__547) dtb__553) (Frontend_dAst.v_nodeRefSpan dtb__550)) mc5) with
  | Base_dDiag.C_Check_OkC (dtb__554) -> (match dtb__554 with
  | { B_dData_dPair.f_Pair_first = dtb__555; B_dData_dPair.f_Pair_second = dtb__556 } -> ((((((v_elabBodies mc0) dtb__530) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__547; B_dData_dPair.f_Pair_second = (Elab_dTypes.v_dtDefType dtb__555) }, mc3))) (B_dData_dList.C_List__x58__x58_ (dtb__555, mc4))) dtb__556)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__557) -> (((((((v_resumeBodies mc0) dtb__530) mc2) mc3) mc4) mc5) dtb__557)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Decl_DSig (dtb__558, dtb__559, dtb__560, dtb__561) -> ((((((v_elabBodies mc0) dtb__530) mc2) mc3) mc4) mc5)
  | Frontend_dAst.C_Decl_DExtern (dtb__562, dtb__563, dtb__564, dtb__565) -> (match (((Elab_dMeta.v_globalsLookup dtb__562) mc2) mc5) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__565)) (Base_dDiagnostics_dTc.C_TcErr_ExpectedSignature (dtb__562))) dtb__562) with
  | Base_dDiag.C_Check_OkC (dtb__566) -> ((((((v_elabBodies mc0) dtb__530) mc2) mc3) mc4) mc5)
  | Base_dDiag.C_Check_ErrC (dtb__567) -> (((((((v_resumeBodies mc0) dtb__530) mc2) mc3) mc4) mc5) dtb__567)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__568) -> (match ((v_checkExternTy (Frontend_dAst.v_nodeRefSpan dtb__565)) dtb__568) with
  | Base_dDiag.C_Check_ErrC (dtb__569) -> (((((((v_resumeBodies mc0) dtb__530) mc2) mc3) mc4) mc5) dtb__569)
  | Base_dDiag.C_Check_OkC (dtb__570) -> ((((((v_elabBodies mc0) dtb__530) mc2) mc3) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtExtern (dtb__562, dtb__568, dtb__563, (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__565))))), mc4))) mc5)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Decl_DAxiom (dtb__571, dtb__572, dtb__573) -> (if ((B_dData_dString.v_startsWith "vuna_seal_") dtb__571) then (let target = (((dtp_substring 10) ((String.length dtb__571) - 10)) dtb__571) in ((((((v_elabBodies mc0) dtb__530) mc2) mc3) mc4) ((Elab_dTypes.v_ecRemoveDefTbl target) mc5))) else (match (((Elab_dMeta.v_globalsLookup dtb__571) mc2) mc5) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__573)) (Base_dDiagnostics_dTc.C_TcErr_ExpectedSignature (dtb__571))) dtb__571) with
  | Base_dDiag.C_Check_OkC (dtb__574) -> ((((((v_elabBodies mc0) dtb__530) mc2) mc3) mc4) mc5)
  | Base_dDiag.C_Check_ErrC (dtb__575) -> (((((((v_resumeBodies mc0) dtb__530) mc2) mc3) mc4) mc5) dtb__575)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__576) -> ((((((v_elabBodies mc0) dtb__530) mc2) mc3) (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.C_DtDef_DtAxiom (dtb__571, dtb__576, (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__573))))), mc4))) mc5)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Decl_DData (dtb__577, dtb__578, dtb__579, dtb__580, dtb__581, dtb__582, dtb__583, dtb__584, dtb__585, dtb__586) -> ((((((v_elabBodies mc0) dtb__530) mc2) mc3) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc4); B_dData_dPair.f_Pair_second = mc5 }))
  | _ -> failwith "DT: impossible branch"
))

# 1392 "Vuna/Compiler/Elab/Driver.vuna"
let v_rezonkDefs = (fun (ec : Elab_dTypes.t_Ec) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__587) -> (if (v_termHasAnyMeta dtb__587) then (Elab_dTypes.C_DtDef_DtDef ((Elab_dTypes.v_dtDefName d), (Elab_dTypes.v_dtDefType d), ((Elab_dDict.v_substDictTerm ec) dtb__587), (Elab_dTypes.v_dtDefSpan d))) else d)
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | _ -> failwith "DT: impossible branch"
))) defs))

# 1040 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramCoreWithAux = (fun (recover : bool) (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (records : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.collectsigs") (fun (_u : int) -> (Elab_dMeta.v_collectSigs decls)))) (fun (sigs : (string, (Frontend_dAst.t_Expr B_dData_dList.t_List, (Frontend_dAst.t_Expr, Base_dSource.t_Span) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "collectSigs-done") else 0) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.datas") (fun (_u : int) -> ((((Elab_dData.v_elabDatas ((Elab_dMeta.v_collectDataDecls decls) B_dData_dList.C_List_Nil)) records) startGlobals) startEc)))) (fun (pd : (Elab_dTypes.t_DtData B_dData_dList.t_List, ((string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut7 = pd in (match nd_uscrut7 with
  | { B_dData_dPair.f_Pair_first = dtb__588; B_dData_dPair.f_Pair_second = dtb__589 } -> (match dtb__589 with
  | { B_dData_dPair.f_Pair_first = dtb__590; B_dData_dPair.f_Pair_second = dtb__591 } -> (let ec0b = ((Elab_dTypes.v_ecPutCtorTbl dtb__591) (Elab_dTypes.v_ctorTblOfDatas (Elab_dTypes.v_ecDatas dtb__591))) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "datas-done") else 0) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.traits") (fun (_u : int) -> (((Elab_dTrait.v_elabTraits ((Elab_dMeta.v_collectTraitDecls decls) B_dData_dList.C_List_Nil)) dtb__590) ec0b)))) (fun (pt : (Elab_dTypes.t_DtData B_dData_dList.t_List, ((string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List, (Elab_dTypes.t_DtClass B_dData_dList.t_List, ((string, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut18 = pt in (match nd_uscrut18 with
  | { B_dData_dPair.f_Pair_first = dtb__592; B_dData_dPair.f_Pair_second = dtb__593 } -> (match dtb__593 with
  | { B_dData_dPair.f_Pair_first = dtb__594; B_dData_dPair.f_Pair_second = dtb__595 } -> (match dtb__595 with
  | { B_dData_dPair.f_Pair_first = dtb__596; B_dData_dPair.f_Pair_second = dtb__597 } -> (match dtb__597 with
  | { B_dData_dPair.f_Pair_first = dtb__598; B_dData_dPair.f_Pair_second = dtb__599 } -> (let globals1 = ((B_dData_dList.v_append dtb__590) dtb__594) in (let datas1 = ((B_dData_dList.v_append dtb__588) dtb__592) in (let classesAll = (Elab_dTypes.v_ecClasses dtb__599) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "traits-done") else 0) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.instheads") (fun (_u : int) -> (((((Elab_dTrait.v_checkInstanceHeads ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_Decl) -> { B_dData_dPair.f_Pair_first = d; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_declSpan d) })) decls)) ((Elab_dMeta.v_collectInstDecls decls) B_dData_dList.C_List_Nil)) classesAll) globals1) dtb__599)))) (fun (pih : ((string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pih with
  | { B_dData_dPair.f_Pair_first = dtb__600; B_dData_dPair.f_Pair_second = dtb__601 } -> (let globals2 = ((B_dData_dList.v_append globals1) dtb__600) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "instheads-done") else 0) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.sigs") (fun (_u : int) -> (((v_elabSigs sigs) globals2) dtb__601)))) (fun (p : ((string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__602; B_dData_dPair.f_Pair_second = dtb__603 } -> (let ec2b = ((Elab_dTypes.v_ecPutClausesTbl ((Elab_dTypes.v_ecSetGlobalsComplete ((Elab_dTypes.v_ecPutGlobalsTbl dtb__603) (Elab_dMeta.v_globalsTableOf dtb__602))) true)) (v_clausesTblOf decls)) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "sigs-elab-done") else 0) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.defined") (fun (_u : int) -> (((v_checkAllDefined sigs) dtb__602) decls)))) (fun (_u : string B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.bodies") (fun (_u : int) -> ((((((v_elabBodies recover) decls) dtb__602) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) ec2b)))) (fun (q : (Elab_dTypes.t_DtDef B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match q with
  | { B_dData_dPair.f_Pair_first = dtb__604; B_dData_dPair.f_Pair_second = dtb__605 } -> (let ec3 = ((Base_dObs.v_obsPure "vuna.elab.dictfix") (fun (_u : int) -> (((v_resolveDictGoalsFix dtb__602) dtb__605) 8))) in (let defs = ((Base_dObs.v_obsPure "vuna.elab.rezonk") (fun (_u : int) -> ((v_rezonkDefs ec3) dtb__604))) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") (String.concat "" ["bodies-done g="; (string_of_int (B_dData_dList.v_length dtb__602)); " sols="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecSols dtb__605))); " defs="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecDefs dtb__605))); " metas="; (string_of_int (Elab_dTypes.v_ecNext dtb__605)); " dgoals="; (string_of_int (Elab_dTypes.v_ecPendingCount dtb__605)); " datas="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecDatas dtb__605))); " insts="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecInstList dtb__605))); " classes="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecClasses dtb__605))); " counters="; (v_showCounters (Elab_dTypes.v_ecCounters dtb__605))])) else 0) in (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Driver") (if (Elab_dTypes.v_ecInstsAudit dtb__605) then "inst-index=ok" else "inst-index=MISMATCH")) else 0) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.instbodies") (fun (_u : int) -> ((((((Elab_dTrait.v_elabInstanceBodies recover) decls) classesAll) datas1) dtb__602) ec3)))) (fun (pi : (Elab_dTypes.t_DtDef B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) -> (match pi with
  | { B_dData_dPair.f_Pair_first = dtb__606; B_dData_dPair.f_Pair_second = dtb__607 } -> (let ec4 = ((Base_dObs.v_obsPure "vuna.elab.dictfix") (fun (_u : int) -> (((v_resolveDictGoalsFix dtb__602) dtb__607) 8))) in (let instDefs = ((Base_dObs.v_obsPure "vuna.elab.rezonk") (fun (_u : int) -> ((v_rezonkDefs ec4) dtb__606))) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "instbodies-done") else 0) in (Base_dDiag.C_Check_OkC ({ f_ElabCore_coreDatas = datas1; f_ElabCore_coreEc = ec4; f_ElabCore_coreDefs = defs; f_ElabCore_coreInstDefs = instDefs; f_ElabCore_coreGlobals = dtb__602; f_ElabCore_coreProjSpans = dtb__598 })))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 1270 "Vuna/Compiler/Elab/Driver.vuna"
let v_synthMainShowGo = (fun (ec : Elab_dTypes.t_Ec) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (sp : Base_dSource.t_Span) (tyVal : Core_dTerm.t_Value) -> (match ((Elab_dDict.v_findClass "Base.Trait.Show.Show") (Elab_dTypes.v_ecClasses ec)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_mainShowMissing sp) tyVal)
  | B_dData_dMaybe.C_Maybe_Just (dtb__608) -> (let mname = ((Elab_dPrelude.v_classMethodProjection (dtb__608).Elab_dTypes.f_DtClass_dtClassMethods) "show") in (let dictTy = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__608)), (B_dData_dList.C_List__x58__x58_ (tyVal, B_dData_dList.C_List_Nil)))))) in (let nd_uscrut9 = (((((Elab_dDict.v_searchInstanceIn globals) Elab_dTypes.v_emptyCtx) ec) dictTy) sp) in (match nd_uscrut9 with
  | Base_dDiag.C_Check_OkC (dtb__609) -> (match dtb__609 with
  | { B_dData_dPair.f_Pair_first = dtb__610; B_dData_dPair.f_Pair_second = dtb__611 } -> (let tyTerm = ((Core_dEval.v_quote 0) tyVal) in (let body = (Core_dTerm.C_Term_TLam ("x", Core_dTerm.C_Rig_Rig1, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (mname)), tyTerm, Core_dTerm.C_Rig_Rig0)), dtb__610, Core_dTerm.C_Rig_RigOmega)), (Core_dTerm.C_Term_TVar ("x", 0, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })), Core_dTerm.C_Rig_Rig1)))) in (let def = (Elab_dTypes.C_DtDef_DtDef (Base_dIntrinsics.v_mainShowDefName, (Core_dTerm.C_Term_TPi ("x", false, Core_dTerm.C_Rig_Rig1, tyTerm, (Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_strTypeName)))), body, (B_dData_dMaybe.C_Maybe_Just (sp)))) in (Base_dDiag.C_Check_OkC (((v_rezonkDefs ec) ((B_dData_dList.v_append defs) (B_dData_dList.C_List__x58__x58_ (def, B_dData_dList.C_List_Nil)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__612) -> ((v_mainShowMissing sp) tyVal)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 1263 "Vuna/Compiler/Elab/Driver.vuna"
let v_synthMainShowInner = (fun (ec : Elab_dTypes.t_Ec) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (bodies : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (sp : Base_dSource.t_Span) (inner : Core_dTerm.t_Term) (kind : string) -> (let tyVal = ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) bodies)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) inner)) in (let tyTerm = ((Core_dEval.v_quote 0) tyVal) in (if (v_mainShowBuiltinTy tyVal) then (Base_dDiag.C_Check_OkC (defs)) else (((((v_synthMainShowGo ec) globals) defs) sp) tyVal)))))

# 1231 "Vuna/Compiler/Elab/Driver.vuna"
let v_synthMainShow = (fun (ec : Elab_dTypes.t_Ec) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match ((v_findDefByName "main") defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (defs))
  | B_dData_dMaybe.C_Maybe_Just (dtb__613) -> (let sp = (match (Elab_dTypes.v_dtDefSpan dtb__613) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__614) -> dtb__614
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
) in (let ty = (Elab_dTypes.v_dtDefType dtb__613) in (let bodies = (v_matchedBodies defs) in (let p = (v_mainActionOf ty) in (let inner = (B_dData_dPair.v_secondOf p) in (let kind = (B_dData_dPair.v_firstOf p) in (if (v_mainHasParams inner) then ((v_mainArityErr sp) inner) else ((Base_dCommon.v_bind ((((v_mainEntryRowCheck ec) globals) sp) ty)) (fun (_u : int) -> (((((((v_synthMainShowInner ec) globals) defs) bodies) sp) inner) kind))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1535 "Vuna/Compiler/Elab/Driver.vuna"
let v_ctxDepthOf = (fun (g : Elab_dTypes.t_DtGoal) -> (B_dData_dList.v_length (g).Elab_dTypes.f_DtGoal_dtGoalCtx))

# 1538 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_findGoal = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtGoal B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__615, dtb__616) -> (if ((dtb__615).Elab_dTypes.f_DtGoal_dtGoalMeta = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__615)) else ((v_findGoal mc0) dtb__616))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_unsolvedFromRelevantGo = (fun (remaining : int) (stop : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (relevant : int B_dData_dList.t_List) (goals : Elab_dTypes.t_DtGoal B_dData_dList.t_List) -> (if (remaining <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let i = (stop - remaining) in (match ((Core_dTerm.v_metaLookup i) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__617) -> (((((v_unsolvedFromRelevantGo (remaining - 1)) stop) sols) relevant) goals)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if ((Elab_dMeta.v_memMetaId i) relevant) then true else (B_dData_dMaybe.v_isJust ((v_findGoal i) goals))) then (B_dData_dMaybe.C_Maybe_Just (i)) else (((((v_unsolvedFromRelevantGo (remaining - 1)) stop) sols) relevant) goals))
  | _ -> failwith "DT: impossible branch"
))))

# 58 "Vuna/Compiler/Elab/Driver.vuna"
let v_unsolvedFromRelevant = (fun (i : int) (stop : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (relevant : int B_dData_dList.t_List) (goals : Elab_dTypes.t_DtGoal B_dData_dList.t_List) -> (((((v_unsolvedFromRelevantGo (stop - i)) stop) sols) relevant) goals))

# 51 "Vuna/Compiler/Elab/Driver.vuna"
let v_unsolvedMeta = (fun (ec : Elab_dTypes.t_Ec) -> (((((v_unsolvedFromRelevant 0) (Elab_dTypes.v_ecNext ec)) (Elab_dTypes.v_ecSolTbl ec)) (Elab_dMeta.v_relevantMetas ec)) (Elab_dTypes.v_ecGoals ec)))

# 1559 "Vuna/Compiler/Elab/Driver.vuna"
let v_zonkGoal = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) (Core_dTerm.v_solsFromList sols)) Core_dTerm.v_defaultFuel) v))

# 1566 "Vuna/Compiler/Elab/Driver.vuna"
let[@tail_mod_cons] rec v_ctxEntriesAt = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__618, dtb__619) -> (match dtb__618 with
  | { B_dData_dPair.f_Pair_first = dtb__620; B_dData_dPair.f_Pair_second = dtb__621 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__620; B_dData_dPair.f_Pair_second = ((Core_dEval.v_showValueAt mc2) ((Core_dEval.v_eval (((Elab_dTypes.v_ctxEnvAt (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__620; B_dData_dPair.f_Pair_second = dtb__621 }, dtb__619))) 0) mc2)) (((Core_dTerm.v_shift 0) (mc1 + 1)) dtb__621))) }, (((v_ctxEntriesAt dtb__619) (mc1 + 1)) mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1563 "Vuna/Compiler/Elab/Driver.vuna"
let v_ctxEntriesOf = (fun (items : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_ctxEntriesAt items) 0) (B_dData_dList.v_length items)))

# 1550 "Vuna/Compiler/Elab/Driver.vuna"
let v_goalInfoOf = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (g : Elab_dTypes.t_DtGoal) -> { f_DtGoalInfo_dtGoalInfoSpan = (g).Elab_dTypes.f_DtGoal_dtGoalSpan; f_DtGoalInfo_dtGoalInfoGoal = ((Core_dEval.v_showValueAt (v_ctxDepthOf g)) ((v_zonkGoal sols) (g).Elab_dTypes.f_DtGoal_dtGoalType)); f_DtGoalInfo_dtGoalInfoCtx = (v_ctxEntriesOf (g).Elab_dTypes.f_DtGoal_dtGoalCtx); f_DtGoalInfo_dtGoalInfoName = (g).Elab_dTypes.f_DtGoal_dtGoalName })

# 1581 "Vuna/Compiler/Elab/Driver.vuna"
let v_goalsOfProgramTolerant = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Elab_dRecords.v_prepareDecls decls)) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__622; B_dData_dPair.f_Pair_second = dtb__623 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__623)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_elabProgramCoreWithAux false) Elab_dTypes.v_ecEmpty) Elab_dPrelude.v_preludeGlobals) dtb__622) ds2)) (fun (core : t_ElabCore) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (v_goalInfoOf (Elab_dTypes.v_ecSols (core).f_ElabCore_coreEc))) (Elab_dTypes.v_ecGoals (core).f_ElabCore_coreEc))))))))
  | _ -> failwith "DT: impossible branch"
))))

# 1592 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabGoalsWithPrepared = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (termRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Elab_dRecords.v_prepareDeclsWithRecords termRecords) ((v_maybeAddHasFieldInstances startGlobals) decls))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__624; B_dData_dPair.f_Pair_second = dtb__625 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__625)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_elabProgramCoreWithAux false) startEc) startGlobals) dtb__624) ds2)) (fun (core : t_ElabCore) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (v_goalInfoOf (Elab_dTypes.v_ecSols (core).f_ElabCore_coreEc))) (Elab_dTypes.v_ecGoals (core).f_ElabCore_coreEc))))))))
  | _ -> failwith "DT: impossible branch"
))))

# 1625 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_addDatasEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__626, dtb__627) -> ((v_addDatasEc ((Elab_dTypes.v_ecAddData mc0) dtb__626)) dtb__627)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1629 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_addInstsEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__628, dtb__629) -> ((v_addInstsEc ((Elab_dTypes.v_ecAddInst mc0) dtb__628)) dtb__629)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1633 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_addClassesEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtClass B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__630, dtb__631) -> ((v_addClassesEc ((Elab_dTypes.v_ecAddClass mc0) dtb__630)) dtb__631)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1612 "Vuna/Compiler/Elab/Driver.vuna"
let v_ecOfProgram = (fun (prog : Elab_dTypes.t_DtProgram) -> (let ec0 = Elab_dTypes.v_ecEmpty in (let ec1 = ((v_addDatasEc ec0) (Elab_dTypes.v_dtProgDatas prog)) in (let ec2 = ((v_addInstsEc ec1) (Elab_dTypes.v_dtProgInsts prog)) in (let ec3 = ((v_addClassesEc ec2) (Elab_dTypes.v_dtProgClasses prog)) in (let ec4 = ((Elab_dTypes.v_ecPutCtorTbl ec3) (Elab_dTypes.v_ctorTblOfDatas (Elab_dTypes.v_dtProgDatas prog))) in (let ec5 = ((Elab_dTypes.v_ecPutSols ec4) (Elab_dTypes.v_dtProgSols prog)) in (let ec6 = ((Elab_dTypes.v_ecPutNext ec5) (prog).Elab_dTypes.f_DtProgram_dtProgNext) in (let ec7 = ((Elab_dTypes.v_ecPutGlobalsTbl ec6) (Elab_dMeta.v_globalsTableOf (Elab_dTypes.v_dtProgGlobals prog))) in { B_dData_dPair.f_Pair_first = ec7; B_dData_dPair.f_Pair_second = (Elab_dTypes.v_dtProgGlobals prog) })))))))))

# 1651 "Vuna/Compiler/Elab/Driver.vuna"
let v_candidateLe = (fun (mc0 : Base_dDiag.t_Candidate) (mc1 : Base_dDiag.t_Candidate) -> (match mc0 with
  | { Base_dDiag.f_Candidate_candidateText = dtb__632; Base_dDiag.f_Candidate_candidateSpan = dtb__633; Base_dDiag.f_Candidate_candidateReason = dtb__634 } -> (match mc1 with
  | { Base_dDiag.f_Candidate_candidateText = dtb__635; Base_dDiag.f_Candidate_candidateSpan = dtb__636; Base_dDiag.f_Candidate_candidateReason = dtb__637 } -> (dtb__632 <= dtb__635)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1648 "Vuna/Compiler/Elab/Driver.vuna"
let v_sortCandidates = (fun (cs : Base_dDiag.t_Candidate B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy v_candidateLe) cs))

# 1655 "Vuna/Compiler/Elab/Driver.vuna"
let v_instCandidate = (fun (shown : string) (i : Elab_dTypes.t_DtInst) -> { Base_dDiag.f_Candidate_candidateText = (Elab_dTypes.v_dtInstName i); Base_dDiag.f_Candidate_candidateSpan = (i).Elab_dTypes.f_DtInst_dtInstSpan; Base_dDiag.f_Candidate_candidateReason = (B_dData_dMaybe.C_Maybe_Just ((String.concat "" ["instance head "; (Core_dTerm.v_showTerm (i).Elab_dTypes.f_DtInst_dtInstHead); " does not match goal "; shown]))) })

# 1674 "Vuna/Compiler/Elab/Driver.vuna"
let rec v_takeWhileDictChar = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__638, dtb__639) -> (if (if (dtb__638 = 32) then true else (dtb__638 = 41)) then (B_dData_dList.v_reverse mc1) else ((v_takeWhileDictChar dtb__639) (B_dData_dList.C_List__x58__x58_ (dtb__638, mc1))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1663 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictFamilyOfShown = (fun (s : string) -> (let cs = (B_dData_dList.dtp_unpack s) in (let body = (match cs with
  | B_dData_dList.C_List__x58__x58_ (dtb__640, dtb__641) -> (if (dtb__640 = 40) then dtb__641 else cs)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dList.dtp_pack ((v_takeWhileDictChar body) B_dData_dList.C_List_Nil)))))

# 1639 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictCandidatesOf = (fun (ec : Elab_dTypes.t_Ec) (shown : string) -> (let fam = (v_dictFamilyOfShown shown) in (let insts = (if (fam = "") then (Elab_dTypes.v_ecInstList ec) else ((Elab_dTypes.v_ecInstsFamily ec) fam)) in (v_sortCandidates ((B_dData_dList.v_map (v_instCandidate shown)) insts)))))

# 1680 "Vuna/Compiler/Elab/Driver.vuna"
let v_withMetaCreated = (fun (ec : Elab_dTypes.t_Ec) (m : int) (d : Base_dDiag.t_Diagnostic) -> (match ((Elab_dMetaSpans.v_metaSpanOf ec) m) with
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | B_dData_dMaybe.C_Maybe_Just (dtb__642) -> ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldSpan ("created", dtb__642))) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldNote ("metavariable created here"))) d))
  | _ -> failwith "DT: impossible branch"
))

# 835 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtEvalExprInInfoCore = (fun (prog : Elab_dTypes.t_DtProgram) (expr : Frontend_dAst.t_Expr) -> (match prog with
  | { Elab_dTypes.f_DtProgram_dtProgDatas = dtb__643; Elab_dTypes.f_DtProgram_dtProgDefs = dtb__644; Elab_dTypes.f_DtProgram_dtProgGoals = dtb__645; Elab_dTypes.f_DtProgram_dtProgSols = dtb__646; Elab_dTypes.f_DtProgram_dtProgGlobals = dtb__647; Elab_dTypes.f_DtProgram_dtProgInsts = dtb__648; Elab_dTypes.f_DtProgram_dtProgClasses = dtb__649; Elab_dTypes.f_DtProgram_dtProgNext = dtb__650; Elab_dTypes.f_DtProgram_dtProgDepths = dtb__651; Elab_dTypes.f_DtProgram_dtProgWarnings = dtb__652 } -> (let bodies = (v_defBodyPairs dtb__644) in (let ec0 = { Elab_dTypes.f_Ec_ecNext = dtb__650; Elab_dTypes.f_Ec_ecSols = dtb__646; Elab_dTypes.f_Ec_ecDefsRev = (B_dData_dList.v_reverse bodies); Elab_dTypes.f_Ec_ecDatas = dtb__643; Elab_dTypes.f_Ec_ecDepthOfMeta = B_dData_dList.C_List_Nil; Elab_dTypes.f_Ec_ecGoals = B_dData_dList.C_List_Nil; Elab_dTypes.f_Ec_ecInsts = (Elab_dTypes.v_instStoreOf dtb__648); Elab_dTypes.f_Ec_ecClasses = dtb__649; Elab_dTypes.f_Ec_ecConstraints = Elab_dTypes.v_csEmpty; Elab_dTypes.f_Ec_ecDefTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) bodies); Elab_dTypes.f_Ec_ecGlobalsTbl = (Elab_dMeta.v_globalsTableOf dtb__647); Elab_dTypes.f_Ec_ecSolTbl = (Elab_dTypes.v_solsToTbl dtb__646); Elab_dTypes.f_Ec_ecDepthTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil); Elab_dTypes.f_Ec_ecGlobalsComplete = true; Elab_dTypes.f_Ec_ecClausesTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil); Elab_dTypes.f_Ec_ecCtorTbl = (Elab_dTypes.v_ctorTblOfDatas dtb__643); Elab_dTypes.f_Ec_ecHasLinear = (Elab_dTypes.v_datasHaveLinear dtb__643); Elab_dTypes.f_Ec_ecMetaSpans = B_dData_dList.C_List_Nil; Elab_dTypes.f_Ec_ecUseSpans = B_dData_dList.C_List_Nil; Elab_dTypes.f_Ec_ecWarnings = dtb__652; Elab_dTypes.f_Ec_ecCounters = B_dData_dList.C_List_Nil; Elab_dTypes.f_Ec_ecErrors = B_dData_dList.C_List_Nil } in ((Base_dCommon.v_bind ((((Elab_dTerm.v_inferE dtb__647) Elab_dTypes.v_emptyCtx) ec0) expr)) (fun (p : (Core_dTerm.t_Term, (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut15 = p in (match nd_uscrut15 with
  | { B_dData_dPair.f_Pair_first = dtb__653; B_dData_dPair.f_Pair_second = dtb__654 } -> (match dtb__654 with
  | { B_dData_dPair.f_Pair_first = dtb__655; B_dData_dPair.f_Pair_second = dtb__656 } -> (let ec2 = (((v_resolveDictGoalsFix dtb__647) dtb__656) 8) in (let sols2 = (Elab_dTypes.v_ecSols ec2) in (let tyText = (Core_dTerm.v_showTypeSig (((Elab_dMeta.v_zonkTerm ec2) 0) ((Core_dEval.v_quote 0) ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) bodies)) (Elab_dTypes.v_ecSolsP ec2)) Core_dTerm.v_defaultFuel) dtb__655)))) in (match (Elab_dDict.v_firstUnsolvedInterpGoal ec2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__657) -> (Obj.magic (match (Elab_dDict.v_firstUnsolvedInterpGoalSpan ec2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__658) -> (Obj.magic (((Base_dDiagnostics_dTc.v_tcErr1 dtb__658) (Base_dDiagnostics_dTc.C_TcErr_InterpNoInstance (dtb__657))) dtb__657))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_InterpNoInstance (dtb__657))) dtb__657))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Elab_dMeta.v_unsolvedFrom dtb__650) (Elab_dTypes.v_ecNext ec2)) (Elab_dTypes.v_ecSolTbl ec2)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__659) -> (Obj.magic ((Base_dDiag.v_onErrDiag (fun (d : Base_dDiag.t_Diagnostic) -> (((v_withMetaCreated ec2) dtb__659) d))) (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_exprSpan expr)) (Base_dDiagnostics_dTc.C_TcErr_UnsolvedMetavarInfer ((string_of_int dtb__659)))) (string_of_int dtb__659))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((Core_dEval.v_normalize (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) bodies)) (Elab_dTypes.v_ecSolsP ec2)) Core_dEval.v_normalizeFuelBound) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__653)) with
  | Core_dTerm.C_Value_VInt (dtb__660) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (string_of_int dtb__660); B_dData_dPair.f_Pair_second = tyText }))
  | dtb__661 -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (((v_showValueRepl dtb__643) ec2) dtb__661); B_dData_dPair.f_Pair_second = tyText }))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 830 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtEvalExprInInfo = (fun (prog : Elab_dTypes.t_DtProgram) (expr : Frontend_dAst.t_Expr) -> ((v_dtEvalExprInInfoCore prog) expr))

# 824 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtEvalExprIn = (fun (prog : Elab_dTypes.t_DtProgram) (expr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((v_dtEvalExprInInfo prog) expr)) (fun (p : (string, string) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_firstOf p))))))

# 1421 "Vuna/Compiler/Elab/Driver.vuna"
let v_unsolvedMessage = (fun (ec : Elab_dTypes.t_Ec) (m : int) -> (match ((v_findGoal m) (Elab_dTypes.v_ecGoals ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__662) -> (let spot = (if ((dtb__662).Elab_dTypes.f_DtGoal_dtGoalName = "") then "?" else ("?" ^ (dtb__662).Elab_dTypes.f_DtGoal_dtGoalName)) in (let goalTy = ((Core_dEval.v_showValueAt (v_ctxDepthOf dtb__662)) (dtb__662).Elab_dTypes.f_DtGoal_dtGoalType) in (let detail = (String.concat "" [spot; " with goal "; goalTy]) in (((v_withMetaCreated ec) (dtb__662).Elab_dTypes.f_DtGoal_dtGoalMeta) ((Base_dDiag.v_withFallbackSpan (dtb__662).Elab_dTypes.f_DtGoal_dtGoalSpan) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldSpan ("goal", (dtb__662).Elab_dTypes.f_DtGoal_dtGoalSpan))) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldNote (("goal: " ^ goalTy)))) ((Base_dDiagnostics_dTc.v_tcMsg (Base_dDiagnostics_dTc.C_TcErr_UnsolvedHole (detail))) (B_dData_dVec.C_Vec__x58__x58_ (detail, B_dData_dVec.C_Vec_Nil))))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let num = (string_of_int m) in (let hint = ((v_metaOwnerHint ec) m) in (((v_withMetaCreated ec) m) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldName (num))) ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldNote (hint))) ((Base_dDiagnostics_dTc.v_tcMsg (Base_dDiagnostics_dTc.C_TcErr_UnsolvedMetavar (num, hint))) (B_dData_dVec.C_Vec__x58__x58_ (num, (B_dData_dVec.C_Vec__x58__x58_ (hint, B_dData_dVec.C_Vec_Nil))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1301 "Vuna/Compiler/Elab/Driver.vuna"
let v_finishCore = (fun (termAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (core : t_ElabCore) -> (let ec4 = (core).f_ElabCore_coreEc in (let datas1 = (core).f_ElabCore_coreDatas in (let defs = (core).f_ElabCore_coreDefs in (let instDefs = (core).f_ElabCore_coreInstDefs in (let globals = (core).f_ElabCore_coreGlobals in (let projSpans = (core).f_ElabCore_coreProjSpans in (match (Elab_dDict.v_firstUnsolvedMemberGoal ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__663) -> (match (Elab_dDict.v_firstUnsolvedMemberGoalSpan ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__664) -> (((Base_dDiagnostics_dTc.v_tcErr1 dtb__664) (Base_dDiagnostics_dTc.C_TcErr_NoInstanceFound (dtb__663))) dtb__663)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_NoInstanceFound (dtb__663))) dtb__663)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Elab_dDict.v_firstUnsolvedInterpGoal ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__665) -> (match (Elab_dDict.v_firstUnsolvedInterpGoalSpan ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__666) -> (((Base_dDiagnostics_dTc.v_tcErr1 dtb__666) (Base_dDiagnostics_dTc.C_TcErr_InterpNoInstance (dtb__665))) dtb__665)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_InterpNoInstance (dtb__665))) dtb__665)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_unsolvedMeta ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__667) -> (match ((Elab_dDict.v_firstUnsolvedDictGoalExhausted globals) ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__668) -> (Base_dDiag.C_Check_ErrC ((((v_withMetaCreated ec4) dtb__667) dtb__668)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Elab_dDict.v_firstUnsolvedDictGoal ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__669) -> (let cands = ((v_dictCandidatesOf ec4) dtb__669) in (let createdOf = (match (Elab_dDict.v_firstUnsolvedDictGoalMeta ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__671) -> ((v_withMetaCreated ec4) dtb__671)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withMetaCreated ec4) dtb__667)
  | _ -> failwith "DT: impossible branch"
) in (match (Elab_dDict.v_firstUnsolvedDictGoalSpan ec4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__670) -> ((Base_dDiag.v_onErrDiag (fun (d : Base_dDiag.t_Diagnostic) -> (createdOf ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldCandidates (cands))) d)))) (((Base_dDiagnostics_dTc.v_tcErr1 dtb__670) (Base_dDiagnostics_dTc.C_TcErr_NoInstanceFound (dtb__669))) dtb__669))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiag.v_onErrDiag (fun (d : Base_dDiag.t_Diagnostic) -> (createdOf ((Base_dDiag.v_withField (Base_dDiag.C_DiagField_FieldCandidates (cands))) d)))) ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_NoInstanceFound (dtb__669))) dtb__669))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_ErrC (((v_unsolvedMessage ec4) dtb__667)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.extra") (fun (_u : int) -> ((((Elab_dTrait.v_extraDefsOf globals) ec4) projSpans) ((B_dData_dList.v_append instDefs) defs))))) (fun (extra : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let allDefs0 = ((Base_dObs.v_obsPure "vuna.elab.rezonk") (fun (_u : int) -> ((v_rezonkDefs ec4) ((B_dData_dList.v_append instDefs) ((B_dData_dList.v_append extra) defs))))) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.main.show") (fun (_u : int) -> (((v_synthMainShow ec4) globals) allDefs0)))) (fun (allDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let defsTblOut = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map (fun (x : Elab_dTypes.t_DtDef) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName x); B_dData_dPair.f_Pair_second = (Elab_dTypes.v_dtDefType x) })) allDefs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) in (let globalsOut = ((B_dData_dList.v_map (fun (g : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (B_dData_dPair.v_firstOf g)) defsTblOut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__672) -> { B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf g); B_dData_dPair.f_Pair_second = dtb__672 }
  | B_dData_dMaybe.C_Maybe_Nothing -> g
  | _ -> failwith "DT: impossible branch"
))) globals) in (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "extradefs-done") else 0) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.usage") (fun (_u : int) -> ((Elab_dUsage.v_checkProgramUsage ec4) allDefs)))) (fun (ec5 : Elab_dTypes.t_Ec) -> (let termInput = (((Elab_dTermination_dElabInput.v_elabTermInput datas1) (Elab_dTypes.v_ecClasses ec5)) allDefs) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.term") (fun (_u : int) -> ((((Elab_dTermination.v_checkTerminationGroups (B_dData_dPair.v_firstOf termInput)) (B_dData_dPair.v_secondOf termInput)) termAux) decls)))) (fun (_u : int) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Elab.Driver") then (((dtp_log_emit 2) "Vuna.Compiler.Elab.Driver") "termination-done") else 0) in (Base_dDiag.C_Check_OkC ({ Elab_dTypes.f_DtProgram_dtProgDatas = datas1; Elab_dTypes.f_DtProgram_dtProgDefs = allDefs; Elab_dTypes.f_DtProgram_dtProgGoals = (Elab_dTypes.v_ecGoals ec5); Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_ecSols ec5); Elab_dTypes.f_DtProgram_dtProgGlobals = globalsOut; Elab_dTypes.f_DtProgram_dtProgInsts = (Elab_dTypes.v_ecInstList ec5); Elab_dTypes.f_DtProgram_dtProgClasses = (Elab_dTypes.v_ecClasses ec5); Elab_dTypes.f_DtProgram_dtProgNext = (Elab_dTypes.v_ecNext ec5); Elab_dTypes.f_DtProgram_dtProgDepths = (B_dContainer_dHashMap.v_toList (Elab_dTypes.v_ecDepthTbl ec5)); Elab_dTypes.f_DtProgram_dtProgWarnings = (Elab_dTypes.v_ecWarnings ec5) }))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 968 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramErrors = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let decls2 = ((v_maybeAddHasFieldInstances Elab_dPrelude.v_preludeGlobals) decls) in ((Base_dCommon.v_bind (Elab_dRecords.v_prepareDecls decls2)) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__673; B_dData_dPair.f_Pair_second = dtb__674 } -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings dtb__674)) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_elabProgramCoreWithAux true) Elab_dTypes.v_ecEmpty) Elab_dPrelude.v_preludeGlobals) dtb__673) ds2)) (fun (core : t_ElabCore) -> (let errs = (B_dData_dList.v_reverse (Elab_dTypes.v_ecErrors (core).f_ElabCore_coreEc)) in (if (Elab_dMeta.v_nonEmpty errs) then (Base_dDiag.C_Check_OkC (errs)) else (match (((v_finishCore B_dData_dList.C_List_Nil) ds2) core) with
  | Base_dDiag.C_Check_ErrC (dtb__675) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb__675, B_dData_dList.C_List_Nil))))
  | Base_dDiag.C_Check_OkC (dtb__676) -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 1385 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramGoWithAux = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (records : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (termAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_elabProgramCoreWithAux false) startEc) startGlobals) records) decls)) (fun (core : t_ElabCore) -> ((Base_dObs.v_obsCheck "vuna.elab.tail") (fun (_u : int) -> (((v_finishCore termAux) decls) core))))))

# 1004 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramFullWithAux = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (termAux : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let decls2 = ((v_maybeAddHasFieldInstances startGlobals) decls) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.prepare") (fun (_u : int) -> ((Elab_dRecords.v_prepareDeclsWith termAux) decls2)))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__677; B_dData_dPair.f_Pair_second = dtb__678 } -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.deriving") (fun (_u : int) -> (Elab_dDerive.v_expandDerivings dtb__678)))) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.prepare") (fun (_u : int) -> (Elab_dRecords.v_prepareDecls termAux)))) (fun (ap : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match ap with
  | { B_dData_dPair.f_Pair_first = dtb__679; B_dData_dPair.f_Pair_second = dtb__680 } -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.deriving") (fun (_u : int) -> (Elab_dDerive.v_expandDerivings dtb__680)))) (fun (ads2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((v_elabProgramGoWithAux startEc) startGlobals) dtb__677) ads2) ds2)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))

# 998 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramFullWith = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((((v_elabProgramFullWithAux startEc) startGlobals) B_dData_dList.C_List_Nil) decls))

# 1026 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramGoWith = (fun (startEc : Elab_dTypes.t_Ec) (startGlobals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (records : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((((v_elabProgramGoWithAux startEc) startGlobals) records) B_dData_dList.C_List_Nil) decls))

# 954 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramFull = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let decls2 = ((v_maybeAddHasFieldInstances Elab_dPrelude.v_preludeGlobals) decls) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.prepare") (fun (_u : int) -> (Elab_dRecords.v_prepareDecls decls2)))) (fun (p : (Elab_dRecords.t_RecordMeta B_dData_dList.t_List, Frontend_dAst.t_Decl B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match p with
  | { B_dData_dPair.f_Pair_first = dtb__681; B_dData_dPair.f_Pair_second = dtb__682 } -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.elab.deriving") (fun (_u : int) -> (Elab_dDerive.v_expandDerivings dtb__682)))) (fun (ds2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((((v_elabProgramGoWith Elab_dTypes.v_ecEmpty) Elab_dPrelude.v_preludeGlobals) dtb__681) ds2)))
  | _ -> failwith "DT: impossible branch"
)))))

# 993 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgramGo = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((((v_elabProgramGoWith Elab_dTypes.v_ecEmpty) Elab_dPrelude.v_preludeGlobals) B_dData_dList.C_List_Nil) decls))

# 1572 "Vuna/Compiler/Elab/Driver.vuna"
let v_goalsOfProgram = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_elabProgramFull decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_map (v_goalInfoOf (Elab_dTypes.v_dtProgSols prog))) (Elab_dTypes.v_dtProgGoals prog)))))))

# 1602 "Vuna/Compiler/Elab/Driver.vuna"
let v_elabProgram = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_elabProgramFull decls)) (fun (prog : Elab_dTypes.t_DtProgram) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtProgDatas prog); B_dData_dPair.f_Pair_second = (Elab_dTypes.v_dtProgDefs prog) })))))

# 238 "Vuna/Compiler/Elab/Driver.vuna"
let v_declDictName = (fun (p : t_DeclDictBinder) -> (match p with
  | { f_DeclDictBinder_declDictName = dtb__683; f_DeclDictBinder_declDictLevel = dtb__684; f_DeclDictBinder_declDictDom = dtb__685 } -> dtb__683
  | _ -> failwith "DT: impossible branch"
))

# 239 "Vuna/Compiler/Elab/Driver.vuna"
let v_declDictLevel = (fun (p : t_DeclDictBinder) -> (match p with
  | { f_DeclDictBinder_declDictName = dtb__686; f_DeclDictBinder_declDictLevel = dtb__687; f_DeclDictBinder_declDictDom = dtb__688 } -> dtb__687
  | _ -> failwith "DT: impossible branch"
))

# 240 "Vuna/Compiler/Elab/Driver.vuna"
let v_declDictDom = (fun (p : t_DeclDictBinder) -> (match p with
  | { f_DeclDictBinder_declDictName = dtb__689; f_DeclDictBinder_declDictLevel = dtb__690; f_DeclDictBinder_declDictDom = dtb__691 } -> dtb__691
  | _ -> failwith "DT: impossible branch"
))

# 270 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictSubstMeta = (fun (p : t_DictSubst) -> (match p with
  | { f_DictSubst_dictSubstMeta = dtb__692; f_DictSubst_dictSubstName = dtb__693; f_DictSubst_dictSubstQ = dtb__694 } -> dtb__692
  | _ -> failwith "DT: impossible branch"
))

# 271 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictSubstName = (fun (p : t_DictSubst) -> (match p with
  | { f_DictSubst_dictSubstMeta = dtb__695; f_DictSubst_dictSubstName = dtb__696; f_DictSubst_dictSubstQ = dtb__697 } -> dtb__696
  | _ -> failwith "DT: impossible branch"
))

# 272 "Vuna/Compiler/Elab/Driver.vuna"
let v_dictSubstQ = (fun (p : t_DictSubst) -> (match p with
  | { f_DictSubst_dictSubstMeta = dtb__698; f_DictSubst_dictSubstName = dtb__699; f_DictSubst_dictSubstQ = dtb__700 } -> dtb__700
  | _ -> failwith "DT: impossible branch"
))

# 1032 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreDatas = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__701; f_ElabCore_coreEc = dtb__702; f_ElabCore_coreDefs = dtb__703; f_ElabCore_coreInstDefs = dtb__704; f_ElabCore_coreGlobals = dtb__705; f_ElabCore_coreProjSpans = dtb__706 } -> dtb__701
  | _ -> failwith "DT: impossible branch"
))

# 1033 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreEc = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__707; f_ElabCore_coreEc = dtb__708; f_ElabCore_coreDefs = dtb__709; f_ElabCore_coreInstDefs = dtb__710; f_ElabCore_coreGlobals = dtb__711; f_ElabCore_coreProjSpans = dtb__712 } -> dtb__708
  | _ -> failwith "DT: impossible branch"
))

# 1034 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreDefs = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__713; f_ElabCore_coreEc = dtb__714; f_ElabCore_coreDefs = dtb__715; f_ElabCore_coreInstDefs = dtb__716; f_ElabCore_coreGlobals = dtb__717; f_ElabCore_coreProjSpans = dtb__718 } -> dtb__715
  | _ -> failwith "DT: impossible branch"
))

# 1035 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreInstDefs = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__719; f_ElabCore_coreEc = dtb__720; f_ElabCore_coreDefs = dtb__721; f_ElabCore_coreInstDefs = dtb__722; f_ElabCore_coreGlobals = dtb__723; f_ElabCore_coreProjSpans = dtb__724 } -> dtb__722
  | _ -> failwith "DT: impossible branch"
))

# 1036 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreGlobals = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__725; f_ElabCore_coreEc = dtb__726; f_ElabCore_coreDefs = dtb__727; f_ElabCore_coreInstDefs = dtb__728; f_ElabCore_coreGlobals = dtb__729; f_ElabCore_coreProjSpans = dtb__730 } -> dtb__729
  | _ -> failwith "DT: impossible branch"
))

# 1037 "Vuna/Compiler/Elab/Driver.vuna"
let v_coreProjSpans = (fun (p : t_ElabCore) -> (match p with
  | { f_ElabCore_coreDatas = dtb__731; f_ElabCore_coreEc = dtb__732; f_ElabCore_coreDefs = dtb__733; f_ElabCore_coreInstDefs = dtb__734; f_ElabCore_coreGlobals = dtb__735; f_ElabCore_coreProjSpans = dtb__736 } -> dtb__736
  | _ -> failwith "DT: impossible branch"
))

# 1544 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoSpan = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__737; f_DtGoalInfo_dtGoalInfoGoal = dtb__738; f_DtGoalInfo_dtGoalInfoCtx = dtb__739; f_DtGoalInfo_dtGoalInfoName = dtb__740 } -> dtb__737
  | _ -> failwith "DT: impossible branch"
))

# 1545 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoGoal = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__741; f_DtGoalInfo_dtGoalInfoGoal = dtb__742; f_DtGoalInfo_dtGoalInfoCtx = dtb__743; f_DtGoalInfo_dtGoalInfoName = dtb__744 } -> dtb__742
  | _ -> failwith "DT: impossible branch"
))

# 1546 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoCtx = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__745; f_DtGoalInfo_dtGoalInfoGoal = dtb__746; f_DtGoalInfo_dtGoalInfoCtx = dtb__747; f_DtGoalInfo_dtGoalInfoName = dtb__748 } -> dtb__747
  | _ -> failwith "DT: impossible branch"
))

# 1547 "Vuna/Compiler/Elab/Driver.vuna"
let v_dtGoalInfoName = (fun (p : t_DtGoalInfo) -> (match p with
  | { f_DtGoalInfo_dtGoalInfoSpan = dtb__749; f_DtGoalInfo_dtGoalInfoGoal = dtb__750; f_DtGoalInfo_dtGoalInfoCtx = dtb__751; f_DtGoalInfo_dtGoalInfoName = dtb__752 } -> dtb__752
  | _ -> failwith "DT: impossible branch"
))
