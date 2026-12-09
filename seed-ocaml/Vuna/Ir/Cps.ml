open Vuna_runtime
type t_HandlerTables = { f_HandlerTables_htArities : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List; f_HandlerTables_htSigs : (string, Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List }

# 39 "Vuna/Ir/Cps.vuna"
let v_irCpsPerformName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsPerform))

# 42 "Vuna/Ir/Cps.vuna"
let v_irCpsHandleName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsHandle))

# 45 "Vuna/Ir/Cps.vuna"
let v_irCpsSelfName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsSelf))

# 48 "Vuna/Ir/Cps.vuna"
let v_irMPerformName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMPerform))

# 51 "Vuna/Ir/Cps.vuna"
let v_irMHandleName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMHandle))

# 54 "Vuna/Ir/Cps.vuna"
let v_irMSelfName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf))

# 59 "Vuna/Ir/Cps.vuna"
let v_irMApplyName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMApply))

# 62 "Vuna/Ir/Cps.vuna"
let v_irMRunEffName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRunEff))

# 65 "Vuna/Ir/Cps.vuna"
let v_irMRunName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRun))

# 68 "Vuna/Ir/Cps.vuna"
let v_irMDoneName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMDone))

# 72 "Vuna/Ir/Cps.vuna"
let v_irScopedTypeName = "Base.Effect.Core.Scoped"

# 75 "Vuna/Ir/Cps.vuna"
let v_irScopedMkCtor = "Base.Effect.Core.Scoped.MkScoped"

# 79 "Vuna/Ir/Cps.vuna"
let v_runThunkName = "Core.runThunk"

# 82 "Vuna/Ir/Cps.vuna"
let v_runPureName = "Core.runPure"

# 85 "Vuna/Ir/Cps.vuna"
let v_runEffName = "Core.runEff"

# 88 "Vuna/Ir/Cps.vuna"
let v_runMainName = "Core.runMain"

# 92 "Vuna/Ir/Cps.vuna"
let v_runDetachedName = "Base.Effect.Core.runDetached"

# 95 "Vuna/Ir/Cps.vuna"
let v_handleScopedName = "Base.Effect.Core.handleScoped"

# 100 "Vuna/Ir/Cps.vuna"
let v_cpsFuelBase = 64

# 103 "Vuna/Ir/Cps.vuna"
let v_cpsFuelOfBody = (fun (body : Vuna_dIr_dModel.t_Ir) -> (v_cpsFuelBase + (8 * (Vuna_dIr_dModel.v_irSize body))))

# 106 "Vuna/Ir/Cps.vuna"
let rec v_cpsDefsSize = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (1 + (v_cpsDefsSize dtb__1))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> ((1 + (Vuna_dIr_dModel.v_irSize dtb__2)) + (v_cpsDefsSize dtb__1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Ir/Cps.vuna"
let v_cpsFuelOfDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (v_cpsFuelBase + (8 * (v_cpsDefsSize defs))))

# 119 "Vuna/Ir/Cps.vuna"
let v_binderEq = (fun (a : Vuna_dIr_dModel.t_IrBinder) (b : Vuna_dIr_dModel.t_IrBinder) -> ((Vuna_dIr_dModel.v_sameBinderId a) b))

# 122 "Vuna/Ir/Cps.vuna"
let rec v_memBinder = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__3, dtb__4) -> (if ((v_binderEq mc0) dtb__3) then true else ((v_memBinder mc0) dtb__4))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Ir/Cps.vuna"
let v_binderErased = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased)

# 130 "Vuna/Ir/Cps.vuna"
let v_runtimeBinders = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Core.v_not (v_binderErased b)))) bs))

# 136 "Vuna/Ir/Cps.vuna"
let v_cpsSynthId = (fun (kind : int) (fuel : int) (i : int) -> (0 - (((1 + (kind * 1000000000000000)) + (fuel * 1000000)) + i)))

# 139 "Vuna/Ir/Cps.vuna"
let v_cpsFixedId = (fun (n : int) -> (((v_cpsSynthId 9) 0) n))

# 142 "Vuna/Ir/Cps.vuna"
let v_mkBinderAt = (fun (id : int) (name : string) (ty : Vuna_dIr_dModel.t_IrTy) -> (((Vuna_dIr_dModel.v_mkIrBinderTyped id) name) ty))

# 147 "Vuna/Ir/Cps.vuna"
let v_boundTy = (fun (e : Vuna_dIr_dModel.t_Ir) -> (match (Vuna_dIr_dModel.v_irResultTyOf e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> dtb__5
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dIr_dModel.C_IrTy_IrTyOpaque
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vuna/Ir/Cps.vuna"
let v_tyOrOpaque = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> dtb__6
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dIr_dModel.C_IrTy_IrTyOpaque
  | _ -> failwith "DT: impossible branch"
))

# 159 "Vuna/Ir/Cps.vuna"
let v_answerTyOf = (fun (k : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut1 = (Vuna_dIr_dModel.v_irResultTyOf k) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> (match dtb__7 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__8, dtb__9) -> dtb__9
  | _ -> Vuna_dIr_dModel.C_IrTy_IrTyOpaque
)
  | _ -> Vuna_dIr_dModel.C_IrTy_IrTyOpaque
)))

# 165 "Vuna/Ir/Cps.vuna"
let v_freshV = (fun (fuel : int) (ty : Vuna_dIr_dModel.t_IrTy) -> (((v_mkBinderAt (((v_cpsSynthId 1) fuel) 0)) ("__cpsV" ^ (string_of_int fuel))) ty))

# 168 "Vuna/Ir/Cps.vuna"
let v_freshK = (fun (fuel : int) (ty : Vuna_dIr_dModel.t_IrTy) -> (((v_mkBinderAt (((v_cpsSynthId 2) fuel) 0)) ("__cpsK" ^ (string_of_int fuel))) ty))

# 171 "Vuna/Ir/Cps.vuna"
let v_freshU = (fun (fuel : int) (ty : Vuna_dIr_dModel.t_IrTy) -> (((v_mkBinderAt (((v_cpsSynthId 3) fuel) 0)) ("__cpsU" ^ (string_of_int fuel))) ty))

# 174 "Vuna/Ir/Cps.vuna"
let v_freshA = (fun (fuel : int) (i : int) (ty : Vuna_dIr_dModel.t_IrTy) -> (((v_mkBinderAt (((v_cpsSynthId 4) fuel) i)) (String.concat "" ["__cpsA"; (string_of_int fuel); "_"; (string_of_int i)])) ty))

# 178 "Vuna/Ir/Cps.vuna"
let rec v_applyAll = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), mc0, dtb__10))) dtb__11)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 183 "Vuna/Ir/Cps.vuna"
let rec v_applyAllAns = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__13 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTy_IrTyFun ((v_boundTy dtb__12), mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 })), mc1, dtb__12))
  | _ -> (((v_applyAllAns mc0) (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), mc1, dtb__12))) dtb__13)
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vuna/Ir/Cps.vuna"
let v_feedValue = (fun (ans : Vuna_dIr_dModel.t_IrTy) (k : Vuna_dIr_dModel.t_Ir) (v : Vuna_dIr_dModel.t_Ir) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTy_IrTyFun ((v_boundTy v), ans)); B_dData_dTuple.f_Tuple2_t2_u1 = ans })), k, v)))

# 194 "Vuna/Ir/Cps.vuna"
let rec v_flattenApp = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__14, dtb__15, dtb__16) -> (let p = (v_flattenApp dtb__15) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (Core.C_List__x58__x58_ (dtb__16, Core.C_List_Nil))) })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
))

# 202 "Vuna/Ir/Cps.vuna"
let v_rtHeadTy = (fun (e : Vuna_dIr_dModel.t_Ir) -> (match (B_dData_dTuple_dOps.v_firstOf (v_flattenApp e)) with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__17) -> (Vuna_dIr_dKinds.v_irRtKindToTy (Vuna_dIr_dKinds.v_irRtKindOf dtb__17))
  | _ -> Vuna_dIr_dModel.C_IrTy_IrTyOpaque
))

# 246 "Vuna/Ir/Cps.vuna"
let v_isThunkCtor = (fun (family : string) (ctor : string) -> (if (if (family = Vuna_dIr_dModel.v_irEffTypeName) then (ctor = Vuna_dIr_dModel.v_irEffMkCtor) else false) then true else (if (family = v_irScopedTypeName) then (ctor = v_irScopedMkCtor) else false)))

# 251 "Vuna/Ir/Cps.vuna"
let v_isThunkAlt = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> (let nd_uscrut1 = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> (match dtb__18 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__19; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__20 } -> ((v_isThunkCtor dtb__19) dtb__20)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 258 "Vuna/Ir/Cps.vuna"
let v_thunkBindersOfAlt = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> (if (v_isThunkAlt alt) then (v_runtimeBinders (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders) else Core.C_List_Nil))

# 209 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_mapDirect = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__21, dtb__22) -> (Core.C_List__x58__x58_ (((v_transformDirect (fuel - 1)) dtb__21), ((v_mapDirect (fuel - 1)) dtb__22)))
  | _ -> failwith "DT: impossible branch"
)))
# 218 "Vuna/Ir/Cps.vuna"
and v_mapAltDirect = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (Core.C_List__x58__x58_ (((v_transformAltDirect (fuel - 1)) dtb__23), ((v_mapAltDirect (fuel - 1)) dtb__24)))
  | _ -> failwith "DT: impossible branch"
)))
# 227 "Vuna/Ir/Cps.vuna"
and v_mapAltCps = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (xs : Vuna_dIr_dModel.t_IrAlt Core.t_List) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__25, dtb__26) -> (Core.C_List__x58__x58_ (((((v_cpsAlt (fuel - 1)) env) dtb__25) k), ((((v_mapAltCps (fuel - 1)) env) dtb__26) k)))
  | _ -> failwith "DT: impossible branch"
)))
# 236 "Vuna/Ir/Cps.vuna"
and v_mapFieldsDirect = (fun (fuel : int) (xs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__27, dtb__28) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__27); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_transformDirect (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__27)) }, ((v_mapFieldsDirect (fuel - 1)) dtb__28)))
  | _ -> failwith "DT: impossible branch"
)))
# 272 "Vuna/Ir/Cps.vuna"
and v_cpsFeed = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) (k : Vuna_dIr_dModel.t_Ir) -> (((v_feedValue (v_answerTyOf k)) k) ((v_transformDirect (fuel - 1)) e)))
# 277 "Vuna/Ir/Cps.vuna"
and v_cpsExpr = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (e : Vuna_dIr_dModel.t_Ir) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (((v_cpsFeed fuel) e) k) else (let ans = (v_answerTyOf k) in (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__29, dtb__30, dtb__31) -> ((((v_cpsApp (fuel - 1)) env) e) k)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__32, dtb__33, dtb__34, dtb__35) -> (let v = ((v_freshV fuel) (v_tyOrOpaque dtb__32)) in (let kCase = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), (Vuna_dIr_dModel.C_Ir_IrCase (dtb__32, (B_dData_dMaybe.C_Maybe_Just (ans)), (Vuna_dIr_dModel.C_Ir_IrVar (v)), ((((v_mapAltCps (fuel - 1)) env) dtb__35) k))))) in ((((v_cpsExpr (fuel - 1)) env) dtb__34) kCase)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__36, dtb__37, dtb__38, dtb__39, dtb__40) -> (let v = ((v_freshV fuel) Vuna_dIr_dModel.C_IrTy_IrTyInt) in (let kCase = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), (Vuna_dIr_dModel.C_Ir_IrNatCase ((Vuna_dIr_dModel.C_Ir_IrVar (v)), dtb__37, ((((v_cpsAltMaybe (fuel - 1)) env) dtb__38) k), ((((v_cpsAltMaybe (fuel - 1)) env) dtb__39) k), ((((v_cpsAltMaybe (fuel - 1)) env) dtb__40) k))))) in ((((v_cpsExpr (fuel - 1)) env) dtb__36) kCase)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__41, dtb__42, dtb__43) -> (let v = ((v_freshV fuel) Vuna_dIr_dModel.C_IrTy_IrTyBool) in (let kIf = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), (Vuna_dIr_dModel.C_Ir_IrIf ((Vuna_dIr_dModel.C_Ir_IrVar (v)), ((((v_cpsExpr (fuel - 1)) env) dtb__42) k), ((((v_cpsExpr (fuel - 1)) env) dtb__43) k))))) in ((((v_cpsExpr (fuel - 1)) env) dtb__41) kIf)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__44, dtb__45, dtb__46) -> (let v = ((v_freshV fuel) (v_boundTy dtb__45)) in (let kLet = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), (Vuna_dIr_dModel.C_Ir_IrLet (dtb__44, (Vuna_dIr_dModel.C_Ir_IrVar (v)), ((((v_cpsExpr (fuel - 1)) env) dtb__46) k))))) in ((((v_cpsExpr (fuel - 1)) env) dtb__45) kLet)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__47, dtb__48, dtb__49) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__47, dtb__48, ((((v_cpsExpr (fuel - 1)) env) dtb__49) k)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__50) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__51) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__52, dtb__53, dtb__54, dtb__55) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__56, dtb__57, dtb__58, dtb__59) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__60, dtb__61, dtb__62, dtb__63) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__64) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__65, dtb__66) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__67) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__68) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__69) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__70) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__71, dtb__72, dtb__73) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__74) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__75) -> (((v_cpsFeed fuel) e) k)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__76, dtb__77, dtb__78, dtb__79, dtb__80) -> (((v_cpsFeed fuel) e) k)
  | _ -> failwith "DT: impossible branch"
))))
# 323 "Vuna/Ir/Cps.vuna"
and v_cpsAlt = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (alt : Vuna_dIr_dModel.t_IrAlt) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then alt else (let env1 = ((B_dData_dList.v_append (v_thunkBindersOfAlt alt)) env) in { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_cpsExpr (fuel - 1)) env1) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) k) })))
# 332 "Vuna/Ir/Cps.vuna"
and v_cpsAltMaybe = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__81) -> (B_dData_dMaybe.C_Maybe_Just (((((v_cpsAlt (fuel - 1)) env) dtb__81) k)))
  | _ -> failwith "DT: impossible branch"
)))
# 342 "Vuna/Ir/Cps.vuna"
and v_cpsArgs = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (head : Vuna_dIr_dModel.t_Ir) (acc : Vuna_dIr_dModel.t_Ir Core.t_List) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (((v_feedValue (v_answerTyOf k)) k) ((v_applyAll head) (B_dData_dList.v_reverse acc))) else (match args with
  | Core.C_List_Nil -> (((v_feedValue (v_answerTyOf k)) k) ((v_applyAll head) (B_dData_dList.v_reverse acc)))
  | Core.C_List__x58__x58_ (dtb__82, dtb__83) -> (let v = ((v_freshV fuel) (v_boundTy dtb__82)) in (let ans = (v_answerTyOf k) in ((((v_cpsExpr (fuel - 1)) env) dtb__82) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), ((((((v_cpsArgs (fuel - 1)) env) dtb__83) head) (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (v)), acc))) k))))))
  | _ -> failwith "DT: impossible branch"
)))
# 356 "Vuna/Ir/Cps.vuna"
and v_cpsThunkCall = (fun (fuel : int) (head : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (((v_applyAllAns (v_answerTyOf k)) head) ((B_dData_dList.v_append args) (Core.C_List__x58__x58_ (k, Core.C_List_Nil)))) else (((v_applyAllAns (v_answerTyOf k)) ((v_transformDirect (fuel - 1)) head)) ((B_dData_dList.v_append ((v_mapDirect (fuel - 1)) args)) (Core.C_List__x58__x58_ (k, Core.C_List_Nil))))))
# 367 "Vuna/Ir/Cps.vuna"
and v_cpsPureApp = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (head : Vuna_dIr_dModel.t_Ir) (k : Vuna_dIr_dModel.t_Ir) -> (let v = ((v_freshV fuel) (v_boundTy head)) in (let ans = (v_answerTyOf k) in ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k)))))))
# 375 "Vuna/Ir/Cps.vuna"
and v_cpsApp = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (e : Vuna_dIr_dModel.t_Ir) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (((v_feedValue (v_answerTyOf k)) k) e) else (let p = (v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__84) -> (if ((v_memBinder dtb__84) env) then ((((v_cpsThunkCall (fuel - 1)) head) args) k) else (((((v_cpsPureApp (fuel - 1)) env) args) head) k))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__85) -> (if (dtb__85 = v_runThunkName) then ((((v_cpsThunkCall (fuel - 1)) head) args) k) else (((((v_cpsPureApp (fuel - 1)) env) args) head) k))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__86) -> (let nd_uscrut8 = dtb__86 in (match nd_uscrut8 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__87) -> (match dtb__87 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> ((((v_cpsThunkCall (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrRt (v_irCpsSelfName))) args) k)
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId -> ((((v_cpsThunkCall (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrRt (v_irCpsHandleName))) args) k)
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> ((((v_cpsThunkCall (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrRt (v_irCpsPerformName))) args) k)
  | _ -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
)
  | _ -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__88, dtb__89, dtb__90, dtb__91) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__92, dtb__93, dtb__94, dtb__95) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__96, dtb__97, dtb__98, dtb__99) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__100, dtb__101) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__102, dtb__103, dtb__104) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__105) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__106) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__107) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__108) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__109, dtb__110, dtb__111) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__112, dtb__113, dtb__114) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__115, dtb__116, dtb__117) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__118) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__119, dtb__120, dtb__121) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__122, dtb__123, dtb__124, dtb__125) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__126, dtb__127, dtb__128, dtb__129, dtb__130) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__131) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__132, dtb__133, dtb__134, dtb__135, dtb__136) -> (((((v_cpsPureApp (fuel - 1)) env) args) head) k)
  | _ -> failwith "DT: impossible branch"
))))))
# 415 "Vuna/Ir/Cps.vuna"
and v_transformDirect = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__137, dtb__138, dtb__139, dtb__140) -> (if ((v_isThunkCtor dtb__137) dtb__138) then (let nd_uscrut6 = dtb__140 in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__141, dtb__142) -> (match dtb__141 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__143, dtb__144, dtb__145) -> (match dtb__142 with
  | Core.C_List_Nil -> (let ans = (match dtb__144 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__146) -> dtb__146
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_rtHeadTy dtb__145)
  | _ -> failwith "DT: impossible branch"
) in (let k = ((v_freshK fuel) (Vuna_dIr_dModel.C_IrTy_IrTyFun ((v_boundTy dtb__145), ans))) in (let body1 = ((((v_cpsExpr (fuel - 1)) Core.C_List_Nil) dtb__145) (Vuna_dIr_dModel.C_Ir_IrVar (k))) in (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__137, dtb__138, dtb__139, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__143) (Core.C_List__x58__x58_ (k, Core.C_List_Nil))), (B_dData_dMaybe.C_Maybe_Just (ans)), body1)), Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__137, dtb__138, dtb__139, ((v_mapDirect (fuel - 1)) dtb__140)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__137, dtb__138, dtb__139, ((v_mapDirect (fuel - 1)) dtb__140)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__137, dtb__138, dtb__139, ((v_mapDirect (fuel - 1)) dtb__140)))
)) else (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__137, dtb__138, dtb__139, ((v_mapDirect (fuel - 1)) dtb__140))))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__147, dtb__148, dtb__149, dtb__150, dtb__151) -> (let ans = (v_rtHeadTy dtb__151) in (let u = ((v_freshU fuel) dtb__149) in (let k = ((v_freshK fuel) (Vuna_dIr_dModel.C_IrTy_IrTyFun (ans, ans))) in (let argBs = ((B_dData_dList.v_map (fun (i : int) -> (((v_freshA fuel) i) Vuna_dIr_dModel.C_IrTy_IrTyOpaque))) ((B_dData_dList.v_range 0) dtb__150)) in (let applied = ((v_applyAll ((v_transformDirect (fuel - 1)) dtb__151)) ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dIr_dModel.C_Ir_IrVar (_heta0)))) argBs)) in (let inner = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__147, dtb__148, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u, (Core.C_List__x58__x58_ (k, Core.C_List_Nil)))), (B_dData_dMaybe.C_Maybe_Just (ans)), (((v_feedValue ans) (Vuna_dIr_dModel.C_Ir_IrVar (k))) applied))), Core.C_List_Nil)))) in (if (dtb__150 <= 0) then inner else (Vuna_dIr_dModel.C_Ir_IrLam (argBs, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyBoxed)), inner)))))))))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__152, dtb__153, dtb__154, dtb__155) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_transformDirect (fuel - 1)) dtb__152), dtb__153, dtb__154, dtb__155))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__156, dtb__157, dtb__158, dtb__159) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_transformDirect (fuel - 1)) dtb__156), dtb__157, ((v_mapFieldsDirect (fuel - 1)) dtb__158), dtb__159))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__160, dtb__161) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__160, ((v_mapDirect (fuel - 1)) dtb__161)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__162, dtb__163, dtb__164) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__162, dtb__163, ((v_transformDirect (fuel - 1)) dtb__164)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__165, dtb__166, dtb__167) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__165, ((v_transformDirect (fuel - 1)) dtb__166), ((v_transformDirect (fuel - 1)) dtb__167)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__168, dtb__169, dtb__170) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__168, dtb__169, ((v_transformDirect (fuel - 1)) dtb__170)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__171, dtb__172, dtb__173) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__171, ((v_transformDirect (fuel - 1)) dtb__172), ((v_transformDirect (fuel - 1)) dtb__173)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__174) -> (Vuna_dIr_dModel.C_Ir_IrTail (((v_transformDirect (fuel - 1)) dtb__174)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__175, dtb__176, dtb__177) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_transformDirect (fuel - 1)) dtb__175), ((v_transformDirect (fuel - 1)) dtb__176), ((v_transformDirect (fuel - 1)) dtb__177)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__178, dtb__179, dtb__180, dtb__181) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__178, dtb__179, ((v_transformDirect (fuel - 1)) dtb__180), ((v_mapAltDirect (fuel - 1)) dtb__181)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__182, dtb__183, dtb__184, dtb__185, dtb__186) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_transformDirect (fuel - 1)) dtb__182), dtb__183, ((v_transformAltMaybe (fuel - 1)) dtb__184), ((v_transformAltMaybe (fuel - 1)) dtb__185), ((v_transformAltMaybe (fuel - 1)) dtb__186)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__187) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mapDirect (fuel - 1)) dtb__187)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__188) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__189) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__190) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__191) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__192) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__193) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__194) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 465 "Vuna/Ir/Cps.vuna"
and v_transformAltDirect = (fun (fuel : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> (if (fuel <= 0) then alt else { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_transformDirect (fuel - 1)) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
# 472 "Vuna/Ir/Cps.vuna"
and v_transformAltMaybe = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__195) -> (B_dData_dMaybe.C_Maybe_Just (((v_transformAltDirect (fuel - 1)) dtb__195)))
  | _ -> failwith "DT: impossible branch"
)))

# 262 "Vuna/Ir/Cps.vuna"
let v_identityCont = (let v = (((v_mkBinderAt (v_cpsFixedId 1)) "__cpsId") Vuna_dIr_dModel.C_IrTy_IrTyOpaque) in (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrVar (v)))))

# 486 "Vuna/Ir/Cps.vuna"
let rec v_trampolineBody = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__196, dtb__197, dtb__198) -> (match dtb__197 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__199, dtb__200, dtb__201) -> (match dtb__200 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__202) -> (if (dtb__202 = v_runThunkName) then (B_dData_dResult.C_Result_Ok (((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__202))) (Core.C_List__x58__x58_ (dtb__201, (Core.C_List__x58__x58_ (dtb__198, (Core.C_List__x58__x58_ (v_identityCont, Core.C_List_Nil))))))))) else (B_dData_dResult.C_Result_Err (("CPS: unexpected trampoline shape: " ^ mc0))))
  | _ -> (B_dData_dResult.C_Result_Err (("CPS: unexpected trampoline shape: " ^ mc0)))
)
  | _ -> (B_dData_dResult.C_Result_Err (("CPS: unexpected trampoline shape: " ^ mc0)))
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__203, dtb__204, dtb__205) -> (match ((v_trampolineBody mc0) dtb__205) with
  | B_dData_dResult.C_Result_Err (dtb__206) -> (B_dData_dResult.C_Result_Err (dtb__206))
  | B_dData_dResult.C_Result_Ok (dtb__207) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrCast (dtb__203, dtb__204, dtb__207))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__208, dtb__209, dtb__210) -> (match ((v_trampolineBody mc0) dtb__210) with
  | B_dData_dResult.C_Result_Err (dtb__211) -> (B_dData_dResult.C_Result_Err (dtb__211))
  | B_dData_dResult.C_Result_Ok (dtb__212) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__208, dtb__209, dtb__212))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (B_dData_dResult.C_Result_Err (("CPS: unexpected trampoline shape: " ^ mc0)))
))

# 503 "Vuna/Ir/Cps.vuna"
let rec v_selfAlt = (fun (fuel : int) (alt : Vuna_dIr_dModel.t_IrAlt) (name : string) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (alt)) else (match (((v_selfBody (fuel - 1)) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) name) with
  | B_dData_dResult.C_Result_Err (dtb__213) -> (B_dData_dResult.C_Result_Err (dtb__213))
  | B_dData_dResult.C_Result_Ok (dtb__214) -> (B_dData_dResult.C_Result_Ok ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__214 }))
  | _ -> failwith "DT: impossible branch"
)))
# 512 "Vuna/Ir/Cps.vuna"
and v_selfAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) (name : string) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (alts)) else (match alts with
  | Core.C_List_Nil -> (B_dData_dResult.C_Result_Ok (Core.C_List_Nil))
  | Core.C_List__x58__x58_ (dtb__215, dtb__216) -> (match (((v_selfAlt (fuel - 1)) dtb__215) name) with
  | B_dData_dResult.C_Result_Err (dtb__217) -> (B_dData_dResult.C_Result_Err (dtb__217))
  | B_dData_dResult.C_Result_Ok (dtb__218) -> (match (((v_selfAlts (fuel - 1)) dtb__216) name) with
  | B_dData_dResult.C_Result_Err (dtb__219) -> (B_dData_dResult.C_Result_Err (dtb__219))
  | B_dData_dResult.C_Result_Ok (dtb__220) -> (B_dData_dResult.C_Result_Ok ((Core.C_List__x58__x58_ (dtb__218, dtb__220))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 527 "Vuna/Ir/Cps.vuna"
and v_selfBody = (fun (fuel : int) (body : Vuna_dIr_dModel.t_Ir) (name : string) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (body)) else (let nd_uscrut3 = body in (match nd_uscrut3 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__221, dtb__222, dtb__223, dtb__224, dtb__225) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__226) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__227, dtb__228, dtb__229, dtb__230, dtb__231) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__232, dtb__233, dtb__234) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__235) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__236, dtb__237, dtb__238) -> (match dtb__237 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__239) -> (let nd_uscrut8 = dtb__239 in (match nd_uscrut8 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__240) -> (match dtb__240 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> (B_dData_dResult.C_Result_Ok (((v_applyAll (Vuna_dIr_dModel.C_Ir_IrRt (v_irCpsSelfName))) (Core.C_List__x58__x58_ (dtb__238, (Core.C_List__x58__x58_ (v_identityCont, Core.C_List_Nil)))))))
  | _ -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
)
  | _ -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
))
  | _ -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__241, dtb__242, dtb__243) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__244) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__245) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__246) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__247) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__248, dtb__249) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__250) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__251, dtb__252, dtb__253, dtb__254) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__255, dtb__256, dtb__257, dtb__258) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__259, dtb__260, dtb__261, dtb__262) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__263) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__264) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__265, dtb__266, dtb__267, dtb__268) -> (match (((v_selfAlts (fuel - 1)) dtb__268) name) with
  | B_dData_dResult.C_Result_Err (dtb__269) -> (B_dData_dResult.C_Result_Err (dtb__269))
  | B_dData_dResult.C_Result_Ok (dtb__270) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrCase (dtb__265, dtb__266, dtb__267, dtb__270))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__271, dtb__272, dtb__273) -> (match (((v_selfBody (fuel - 1)) dtb__273) name) with
  | B_dData_dResult.C_Result_Err (dtb__274) -> (B_dData_dResult.C_Result_Err (dtb__274))
  | B_dData_dResult.C_Result_Ok (dtb__275) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrCast (dtb__271, dtb__272, dtb__275))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__276, dtb__277, dtb__278) -> (match (((v_selfBody (fuel - 1)) dtb__278) name) with
  | B_dData_dResult.C_Result_Err (dtb__279) -> (B_dData_dResult.C_Result_Err (dtb__279))
  | B_dData_dResult.C_Result_Ok (dtb__280) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__276, dtb__277, dtb__280))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 568 "Vuna/Ir/Cps.vuna"
let v_transformDef = (fun (fuel : int) (d : Vuna_dIr_dModel.t_IrDef) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (d)) else (match d with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__281, dtb__282, dtb__283, dtb__284, dtb__285, dtb__286, dtb__287, dtb__288) -> (if (if (if (dtb__281 = v_runPureName) then true else (dtb__281 = v_runEffName)) then true else (dtb__281 = v_runMainName)) then (match ((v_trampolineBody dtb__281) dtb__285) with
  | B_dData_dResult.C_Result_Err (dtb__289) -> (B_dData_dResult.C_Result_Err (dtb__289))
  | B_dData_dResult.C_Result_Ok (dtb__290) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_IrDef_IrDef (dtb__281, dtb__282, dtb__283, dtb__284, dtb__290, dtb__286, dtb__287, dtb__288))))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__281 = v_handleScopedName) then (match (((v_selfBody (fuel - 1)) dtb__285) dtb__281) with
  | B_dData_dResult.C_Result_Err (dtb__291) -> (B_dData_dResult.C_Result_Err (dtb__291))
  | B_dData_dResult.C_Result_Ok (dtb__292) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_IrDef_IrDef (dtb__281, dtb__282, dtb__283, dtb__284, dtb__292, dtb__286, dtb__287, dtb__288))))
  | _ -> failwith "DT: impossible branch"
) else (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_IrDef_IrDef (dtb__281, dtb__282, dtb__283, dtb__284, ((v_transformDirect (fuel - 1)) dtb__285), dtb__286, dtb__287, dtb__288))))))
  | _ -> failwith "DT: impossible branch"
)))

# 586 "Vuna/Ir/Cps.vuna"
let rec v_transformDefs = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (xs)) else (match xs with
  | Core.C_List_Nil -> (B_dData_dResult.C_Result_Ok (Core.C_List_Nil))
  | Core.C_List__x58__x58_ (dtb__293, dtb__294) -> (match ((v_transformDef (fuel - 1)) dtb__293) with
  | B_dData_dResult.C_Result_Err (dtb__295) -> (B_dData_dResult.C_Result_Err (dtb__295))
  | B_dData_dResult.C_Result_Ok (dtb__296) -> (match ((v_transformDefs (fuel - 1)) dtb__294) with
  | B_dData_dResult.C_Result_Err (dtb__297) -> (B_dData_dResult.C_Result_Err (dtb__297))
  | B_dData_dResult.C_Result_Ok (dtb__298) -> (B_dData_dResult.C_Result_Ok ((Core.C_List__x58__x58_ (dtb__296, dtb__298))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 601 "Vuna/Ir/Cps.vuna"
let v_transformGroup = (fun (fuel : int) (g : Vuna_dIr_dModel.t_IrGroup) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (g)) else (match ((v_transformDefs (fuel - 1)) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) with
  | B_dData_dResult.C_Result_Err (dtb__299) -> (B_dData_dResult.C_Result_Err (dtb__299))
  | B_dData_dResult.C_Result_Ok (dtb__300) -> (B_dData_dResult.C_Result_Ok ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = (g).Vuna_dIr_dModel.f_IrGroup_irGroupIsRec; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = dtb__300 }))
  | _ -> failwith "DT: impossible branch"
)))

# 610 "Vuna/Ir/Cps.vuna"
let rec v_transformGroups = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_IrGroup Core.t_List) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (xs)) else (match xs with
  | Core.C_List_Nil -> (B_dData_dResult.C_Result_Ok (Core.C_List_Nil))
  | Core.C_List__x58__x58_ (dtb__301, dtb__302) -> (match ((v_transformGroup (fuel - 1)) dtb__301) with
  | B_dData_dResult.C_Result_Err (dtb__303) -> (B_dData_dResult.C_Result_Err (dtb__303))
  | B_dData_dResult.C_Result_Ok (dtb__304) -> (match ((v_transformGroups (fuel - 1)) dtb__302) with
  | B_dData_dResult.C_Result_Err (dtb__305) -> (B_dData_dResult.C_Result_Err (dtb__305))
  | B_dData_dResult.C_Result_Ok (dtb__306) -> (B_dData_dResult.C_Result_Ok ((Core.C_List__x58__x58_ (dtb__304, dtb__306))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 628 "Vuna/Ir/Cps.vuna"
let v_mBNameText = (fun (mc0 : Vuna_dIr_dModel.t_IrBName) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrBName_IrBWild -> "wild"
  | Vuna_dIr_dModel.C_IrBName_IrBNat (dtb__307) -> ("nat" ^ (string_of_int dtb__307))
  | Vuna_dIr_dModel.C_IrBName_IrBArm (dtb__308) -> ("arm" ^ (string_of_int dtb__308))
  | Vuna_dIr_dModel.C_IrBName_IrBUser (dtb__309) -> dtb__309
  | _ -> failwith "DT: impossible branch"
))

# 634 "Vuna/Ir/Cps.vuna"
let v_mIsOp = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (match (b).Vuna_dIr_dModel.f_IrBinder_irBinderName with
  | Vuna_dIr_dModel.C_IrBName_IrBUser (dtb__310) -> (dtb__310 = "@vuna@handle@o")
  | _ -> false
))

# 643 "Vuna/Ir/Cps.vuna"
let rec v_mResumeGo = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__311, dtb__312) -> (if (v_mIsOp dtb__311) then (match dtb__312 with
  | Core.C_List__x58__x58_ (dtb__313, dtb__314) -> (B_dData_dMaybe.C_Maybe_Just (dtb__313))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else (v_mResumeGo dtb__312))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 640 "Vuna/Ir/Cps.vuna"
let v_mResumption = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (v_mResumeGo (v_runtimeBinders bs)))

# 653 "Vuna/Ir/Cps.vuna"
let rec v_mEraseHead = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__315, dtb__316, dtb__317) -> (v_mEraseHead dtb__317)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__318, dtb__319, dtb__320) -> (match dtb__319 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__321) -> (let nd_uscrut5 = dtb__321 in (match nd_uscrut5 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__322) -> (match dtb__322 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (v_mEraseHead dtb__320)
  | _ -> mc0
)
  | _ -> mc0
))
  | _ -> mc0
)
  | _ -> mc0
))

# 663 "Vuna/Ir/Cps.vuna"
let rec v_mStripErase = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__323, dtb__324, dtb__325) -> (match dtb__324 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__326) -> (let nd_uscrut5 = dtb__326 in (match nd_uscrut5 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__327) -> (match dtb__327 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (v_mStripErase dtb__325)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (dtb__326)), dtb__325))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (dtb__326)), dtb__325))
))
  | _ -> mc0
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__328, dtb__329, dtb__330) -> (v_mStripErase dtb__330)
  | _ -> mc0
))

# 674 "Vuna/Ir/Cps.vuna"
let v_mIsResumeAppGo = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__331, dtb__332, dtb__333) -> (let p = (v_flattenApp mc1) in (match (v_mEraseHead (B_dData_dTuple_dOps.v_firstOf p)) with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__334) -> ((v_mBNameText (dtb__334).Vuna_dIr_dModel.f_IrBinder_irBinderName) = (v_mBNameText (mc0).Vuna_dIr_dModel.f_IrBinder_irBinderName))
  | _ -> (match (B_dData_dTuple_dOps.v_secondOf p) with
  | Core.C_List__x58__x58_ (dtb__335, dtb__336) -> (match (v_mEraseHead dtb__335) with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__337) -> ((v_mBNameText (dtb__337).Vuna_dIr_dModel.f_IrBinder_irBinderName) = (v_mBNameText (mc0).Vuna_dIr_dModel.f_IrBinder_irBinderName))
  | _ -> false
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
))
  | _ -> false
))

# 671 "Vuna/Ir/Cps.vuna"
let v_mIsResumeApp = (fun (r : Vuna_dIr_dModel.t_IrBinder) (e0 : Vuna_dIr_dModel.t_Ir) -> ((v_mIsResumeAppGo r) (v_mStripErase e0)))

# 718 "Vuna/Ir/Cps.vuna"
let v_mIsVarOf = (fun (r : Vuna_dIr_dModel.t_IrBinder) (x : Vuna_dIr_dModel.t_Ir) -> (match (v_mEraseHead x) with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__338) -> ((v_mBNameText (dtb__338).Vuna_dIr_dModel.f_IrBinder_irBinderName) = (v_mBNameText (r).Vuna_dIr_dModel.f_IrBinder_irBinderName))
  | _ -> false
))

# 692 "Vuna/Ir/Cps.vuna"
let v_mResumeSplit = (fun (r : Vuna_dIr_dModel.t_IrBinder) (e0 : Vuna_dIr_dModel.t_Ir) -> (let e = (v_mStripErase e0) in (let p = (v_flattenApp e) in (let h = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut6 = h in (match nd_uscrut6 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__339) -> (match dtb__339 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__340) -> (match dtb__340 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (match args with
  | Core.C_List__x58__x58_ (dtb__341, dtb__342) -> (if ((v_mIsVarOf r) dtb__341) then (match dtb__342 with
  | Core.C_List__x58__x58_ (dtb__343, dtb__344) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyAll h) (Core.C_List__x58__x58_ (dtb__341, (Core.C_List__x58__x58_ (dtb__343, Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__344 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (if ((v_mIsVarOf r) h) then (match args with
  | Core.C_List__x58__x58_ (dtb__345, dtb__346) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyAll h) (Core.C_List__x58__x58_ (dtb__345, Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__346 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if ((v_mIsVarOf r) h) then (match args with
  | Core.C_List__x58__x58_ (dtb__347, dtb__348) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyAll h) (Core.C_List__x58__x58_ (dtb__347, Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__348 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if ((v_mIsVarOf r) h) then (match args with
  | Core.C_List__x58__x58_ (dtb__349, dtb__350) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyAll h) (Core.C_List__x58__x58_ (dtb__349, Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__350 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
)))))))

# 724 "Vuna/Ir/Cps.vuna"
let v_mFreshV = (fun (n : int) (ty : Vuna_dIr_dModel.t_IrTy) -> (((v_mkBinderAt (((v_cpsSynthId 5) n) 0)) ("__mchV" ^ (string_of_int n))) ty))

# 727 "Vuna/Ir/Cps.vuna"
let v_mFreshK = (fun (n : int) (ty : Vuna_dIr_dModel.t_IrTy) -> (((v_mkBinderAt (((v_cpsSynthId 6) n) 0)) ("__mchK" ^ (string_of_int n))) ty))

# 731 "Vuna/Ir/Cps.vuna"
let v_mFreshTailK = (fun (n : int) (ty : Vuna_dIr_dModel.t_IrTy) -> (((v_mkBinderAt (((v_cpsSynthId 7) n) 0)) ("__mchTK" ^ (string_of_int n))) ty))

# 734 "Vuna/Ir/Cps.vuna"
let v_mFreshR = (fun (n : int) (ty : Vuna_dIr_dModel.t_IrTy) -> (((v_mkBinderAt (((v_cpsSynthId 8) n) 0)) ("__mchR" ^ (string_of_int n))) ty))

# 739 "Vuna/Ir/Cps.vuna"
let v_isEffResultTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__351) -> (match dtb__351 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__352, dtb__353) -> (dtb__352 = Vuna_dIr_dModel.v_irEffTypeName)
  | _ -> false
)
  | _ -> false
))

# 743 "Vuna/Ir/Cps.vuna"
let v_isEffContLambda = v_isEffResultTy

# 747 "Vuna/Ir/Cps.vuna"
let v_isEffThunkBody = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__354, dtb__355, dtb__356, dtb__357) -> (match dtb__357 with
  | Core.C_List__x58__x58_ (dtb__358, dtb__359) -> (match dtb__358 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__360, dtb__361, dtb__362) -> (match dtb__359 with
  | Core.C_List_Nil -> (if (dtb__354 = Vuna_dIr_dModel.v_irEffTypeName) then (dtb__355 = Vuna_dIr_dModel.v_irEffMkCtor) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 752 "Vuna/Ir/Cps.vuna"
let v_mRunEffTerm = (fun (eff : Vuna_dIr_dModel.t_Ir) (k : Vuna_dIr_dModel.t_Ir) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (v_irMRunEffName, (Core.C_List__x58__x58_ (eff, (Core.C_List__x58__x58_ (k, Core.C_List_Nil)))))))

# 755 "Vuna/Ir/Cps.vuna"
let v_mNoResumption = (((v_mkBinderAt (v_cpsFixedId 3)) "@vuna@noresume") Vuna_dIr_dModel.C_IrTy_IrTyOpaque)

# 838 "Vuna/Ir/Cps.vuna"
let v_isTailCont = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__363) -> ((B_dData_dString.v_startsWith "__mchTK") (v_mBNameText (dtb__363).Vuna_dIr_dModel.f_IrBinder_irBinderName))
  | _ -> false
))

# 760 "Vuna/Ir/Cps.vuna"
let rec v_mEffContLambda = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (ans : Vuna_dIr_dModel.t_IrTy) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (rt : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (body : Vuna_dIr_dModel.t_Ir) -> (let kd = ((v_mFreshK fuel) (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyOpaque, ans))) in (let u = (((v_mkBinderAt (v_cpsFixedId 4)) "__mEffU") Vuna_dIr_dModel.C_IrTy_IrTyOpaque) in (let v = ((v_mFreshV fuel) (v_boundTy body)) in (Vuna_dIr_dModel.C_Ir_IrLam (bs, rt, (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u, (Core.C_List__x58__x58_ (kd, Core.C_List_Nil)))), (B_dData_dMaybe.C_Maybe_Just (ans)), ((((v_mCps (fuel - 1)) r) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), ((v_mRunEffTerm (Vuna_dIr_dModel.C_Ir_IrVar (v))) (Vuna_dIr_dModel.C_Ir_IrVar (kd)))))) body))), Core.C_List_Nil))))))))))
# 771 "Vuna/Ir/Cps.vuna"
and v_mCpsAlts = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (k : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__364, dtb__365) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__364).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__364).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_mCps (fuel - 1)) r) k) (dtb__364).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((((v_mCpsAlts (fuel - 1)) r) k) dtb__365)))
  | _ -> failwith "DT: impossible branch"
)))
# 780 "Vuna/Ir/Cps.vuna"
and v_mCpsAltM = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (k : Vuna_dIr_dModel.t_Ir) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__366) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__366).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__366).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_mCps (fuel - 1)) r) k) (dtb__366).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))
# 791 "Vuna/Ir/Cps.vuna"
and v_mCpsArgs = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (k : Vuna_dIr_dModel.t_Ir) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (acc : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (((v_feedValue (v_answerTyOf k)) k) (Vuna_dIr_dModel.C_Ir_IrRtApp (sym, ((B_dData_dList.v_append (B_dData_dList.v_reverse acc)) args)))) else (match args with
  | Core.C_List_Nil -> (((v_feedValue (v_answerTyOf k)) k) (Vuna_dIr_dModel.C_Ir_IrRtApp (sym, (B_dData_dList.v_reverse acc))))
  | Core.C_List__x58__x58_ (dtb__367, dtb__368) -> (let v = ((v_mFreshV fuel) (v_boundTy dtb__367)) in (let ans = (v_answerTyOf k) in ((((v_mCps (fuel - 1)) r) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), ((((((v_mCpsArgs (fuel - 1)) r) k) sym) dtb__368) (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (v)), acc)))))) dtb__367)))
  | _ -> failwith "DT: impossible branch"
)))
# 807 "Vuna/Ir/Cps.vuna"
and v_mCpsApply = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (k : Vuna_dIr_dModel.t_Ir) (parts : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (match parts with
  | Core.C_List_Nil -> (((v_feedValue (v_answerTyOf k)) k) (Vuna_dIr_dModel.C_Ir_IrGlobal ("?")))
  | Core.C_List__x58__x58_ (dtb__369, dtb__370) -> (((v_feedValue (v_answerTyOf k)) k) ((v_applyAll dtb__369) dtb__370))
  | _ -> failwith "DT: impossible branch"
) else (let nd_uscrut4 = parts in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__371, dtb__372) -> (match dtb__372 with
  | Core.C_List_Nil -> ((((v_mCps (fuel - 1)) r) k) dtb__371)
  | _ -> (let v = ((v_mFreshV fuel) (v_boundTy dtb__371)) in (let ans = (v_answerTyOf k) in ((((v_mCps (fuel - 1)) r) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), ((((((v_mCpsApplyArgs (fuel - 1)) r) k) dtb__372) Core.C_List_Nil) v)))) dtb__371)))
)
  | Core.C_List_Nil -> (((v_feedValue (v_answerTyOf k)) k) (Vuna_dIr_dModel.C_Ir_IrGlobal ("?")))
  | _ -> failwith "DT: impossible branch"
))))
# 824 "Vuna/Ir/Cps.vuna"
and v_mCpsApplyArgs = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (k : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (acc : Vuna_dIr_dModel.t_Ir Core.t_List) (headV : Vuna_dIr_dModel.t_IrBinder) -> (if (fuel <= 0) then (((v_feedValue (v_answerTyOf k)) k) ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrVar (headV))) ((B_dData_dList.v_append (B_dData_dList.v_reverse acc)) args))) else (match args with
  | Core.C_List_Nil -> (((v_feedValue (v_answerTyOf k)) k) ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrVar (headV))) (B_dData_dList.v_reverse acc)))
  | Core.C_List__x58__x58_ (dtb__373, dtb__374) -> (let v = ((v_mFreshV fuel) (v_boundTy dtb__373)) in (let ans = (v_answerTyOf k) in ((((v_mCps (fuel - 1)) r) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), ((((((v_mCpsApplyArgs (fuel - 1)) r) k) dtb__374) (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (v)), acc))) headV)))) dtb__373)))
  | _ -> failwith "DT: impossible branch"
)))
# 842 "Vuna/Ir/Cps.vuna"
and v_mCps = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (k : Vuna_dIr_dModel.t_Ir) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (((v_feedValue (v_answerTyOf k)) k) e) else (if ((v_mIsResumeApp r) e) then (if (v_isTailCont k) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyBoxed, Vuna_dIr_dModel.C_IrTy_IrTyBoxed)); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyBoxed })), e, (Vuna_dIr_dModel.C_Ir_IrCtor ("Base.Effect.Core.Rest", "Base.Effect.Core.Rest.MkRestTail", B_dData_dMaybe.C_Maybe_Nothing, Core.C_List_Nil)))) else (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyBoxed, Vuna_dIr_dModel.C_IrTy_IrTyBoxed)); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyBoxed })), e, (Vuna_dIr_dModel.C_Ir_IrCtor ("Base.Effect.Core.Rest", "Base.Effect.Core.Rest.MkRestCont", B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ (k, Core.C_List_Nil))))))) else (let ans = (v_answerTyOf k) in (match e with
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__375, dtb__376, dtb__377) -> (let v = ((v_mFreshV fuel) (v_boundTy dtb__376)) in (let cont = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), (Vuna_dIr_dModel.C_Ir_IrLet (dtb__375, (Vuna_dIr_dModel.C_Ir_IrVar (v)), ((((v_mCps (fuel - 1)) r) k) dtb__377))))) in ((((v_mCps (fuel - 1)) r) cont) dtb__376)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__378, dtb__379, dtb__380, dtb__381) -> (let v = ((v_mFreshV fuel) (v_tyOrOpaque dtb__378)) in (let cont = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), (Vuna_dIr_dModel.C_Ir_IrCase (dtb__378, (B_dData_dMaybe.C_Maybe_Just (ans)), (Vuna_dIr_dModel.C_Ir_IrVar (v)), ((((v_mCpsAlts (fuel - 2)) r) k) dtb__381))))) in ((((v_mCps (fuel - 1)) r) cont) dtb__380)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__382, dtb__383, dtb__384) -> (let v = ((v_mFreshV fuel) Vuna_dIr_dModel.C_IrTy_IrTyBool) in (let cont = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), (Vuna_dIr_dModel.C_Ir_IrIf ((Vuna_dIr_dModel.C_Ir_IrVar (v)), ((((v_mCps (fuel - 2)) r) k) dtb__383), ((((v_mCps (fuel - 2)) r) k) dtb__384))))) in ((((v_mCps (fuel - 1)) r) cont) dtb__382)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__385, dtb__386, dtb__387, dtb__388, dtb__389) -> (let v = ((v_mFreshV fuel) Vuna_dIr_dModel.C_IrTy_IrTyInt) in (let cont = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (ans)), (Vuna_dIr_dModel.C_Ir_IrNatCase ((Vuna_dIr_dModel.C_Ir_IrVar (v)), dtb__386, ((((v_mCpsAltM (fuel - 2)) r) k) dtb__387), ((((v_mCpsAltM (fuel - 2)) r) k) dtb__388), ((((v_mCpsAltM (fuel - 2)) r) k) dtb__389))))) in ((((v_mCps (fuel - 1)) r) cont) dtb__385)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__390, dtb__391, dtb__392) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__390, dtb__391, ((((v_mCps (fuel - 1)) r) k) dtb__392)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__393, dtb__394) -> ((((((v_mCpsArgs (fuel - 1)) r) k) dtb__393) dtb__394) Core.C_List_Nil)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__395, dtb__396, dtb__397) -> (if (v_isEffContLambda dtb__396) then (((v_feedValue ans) k) ((((((v_mEffContLambda (fuel - 1)) r) ans) dtb__395) dtb__396) dtb__397)) else (((v_feedValue ans) k) e))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__398, dtb__399, dtb__400) -> (let p = (v_flattenApp e) in ((((v_mCpsApply (fuel - 1)) r) k) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), Core.C_List_Nil))) (B_dData_dTuple_dOps.v_secondOf p))))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__401) -> (((v_feedValue ans) k) e)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__402) -> (((v_feedValue ans) k) e)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__403, dtb__404, dtb__405, dtb__406) -> (((v_feedValue ans) k) e)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__407, dtb__408, dtb__409, dtb__410) -> (((v_feedValue ans) k) e)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__411, dtb__412, dtb__413, dtb__414) -> (((v_feedValue ans) k) e)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__415) -> (((v_feedValue ans) k) e)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__416) -> (((v_feedValue ans) k) e)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__417) -> (((v_feedValue ans) k) e)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__418) -> (((v_feedValue ans) k) e)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__419) -> (((v_feedValue ans) k) e)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__420) -> (((v_feedValue ans) k) e)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__421) -> (((v_feedValue ans) k) e)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__422, dtb__423, dtb__424, dtb__425, dtb__426) -> (((v_feedValue ans) k) e)
  | _ -> failwith "DT: impossible branch"
)))))

# 921 "Vuna/Ir/Cps.vuna"
let rec v_splitClauseParamsLegacy = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__427, dtb__428) -> (if (v_binderErased dtb__427) then (((v_splitClauseParamsLegacy mc0) (Core.C_List__x58__x58_ (dtb__427, mc1))) dtb__428) else (if (mc0 <= 0) then (((v_splitClauseParamsLegacy 1) (Core.C_List__x58__x58_ (dtb__427, mc1))) dtb__428) else (let prefix = (B_dData_dList.v_reverse (Core.C_List__x58__x58_ (dtb__427, mc1))) in (let answerParams = (v_runtimeBinders dtb__428) in (let erasedTail = ((B_dData_dList.v_filter (fun (x : Vuna_dIr_dModel.t_IrBinder) -> (v_binderErased x))) dtb__428) in (match answerParams with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append prefix) dtb__428); B_dData_dTuple.f_Tuple3_t3_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__427 }))
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append prefix) erasedTail); B_dData_dTuple.f_Tuple3_t3_u1 = answerParams; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__427 }))
))))))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 988 "Vuna/Ir/Cps.vuna"
let rec v_findRuntimeBinderIdx = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__429, dtb__430) -> (if (v_binderErased dtb__429) then ((((v_findRuntimeBinderIdx (mc0 + 1)) mc1) mc2) dtb__430) else (if (mc1 = mc2) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((((v_findRuntimeBinderIdx (mc0 + 1)) (mc1 + 1)) mc2) dtb__430)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 996 "Vuna/Ir/Cps.vuna"
let rec v_nthBinder = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__431, dtb__432) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__431)) else ((v_nthBinder (mc0 - 1)) dtb__432))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1001 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_takeBinders = (fun (n : int) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (if (n <= 0) then Core.C_List_Nil else (match bs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__433, dtb__434) -> (Core.C_List__x58__x58_ (dtb__433, ((v_takeBinders (n - 1)) dtb__434)))
  | _ -> failwith "DT: impossible branch"
)))

# 1011 "Vuna/Ir/Cps.vuna"
let rec v_dropBinders = (fun (n : int) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (if (n <= 0) then bs else (match bs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__435, dtb__436) -> ((v_dropBinders (n - 1)) dtb__436)
  | _ -> failwith "DT: impossible branch"
)))

# 976 "Vuna/Ir/Cps.vuna"
let v_splitAtBinder = (fun (kIdx : int) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (let pf = ((v_takeBinders (kIdx + 1)) bs) in (let rest = ((v_dropBinders (kIdx + 1)) bs) in (let extra = (v_runtimeBinders rest) in (let erasedTail = ((B_dData_dList.v_filter (fun (x : Vuna_dIr_dModel.t_IrBinder) -> (v_binderErased x))) rest) in (match ((v_nthBinder kIdx) bs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__437) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append pf) erasedTail); B_dData_dTuple.f_Tuple3_t3_u1 = extra; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__437 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 1024 "Vuna/Ir/Cps.vuna"
let rec v_mDetachedExpr = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (let nd_uscrut4 = ((v_mResumeSplit r) e) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match e with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__438, dtb__439, dtb__440, dtb__441) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__438, dtb__439, dtb__440, ((((v_mDetList (fuel - 1)) r) kd) dtb__441)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__442, dtb__443, dtb__444, dtb__445) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__442), dtb__443, dtb__444, dtb__445))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__446, dtb__447, dtb__448, dtb__449) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__446), dtb__447, ((((v_mDetFields (fuel - 1)) r) kd) dtb__448), dtb__449))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__450, dtb__451) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__450, ((((v_mDetList (fuel - 1)) r) kd) dtb__451)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__452, dtb__453, dtb__454) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__452, dtb__453, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__454)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__455, dtb__456, dtb__457) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__455, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__456), ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__457)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__458, dtb__459, dtb__460) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__458, dtb__459, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__460)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__461, dtb__462, dtb__463) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__461, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__462), ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__463)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__464) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__464)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__465, dtb__466, dtb__467) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__465), ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__466), ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__467)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__468, dtb__469, dtb__470, dtb__471) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__468, dtb__469, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__470), ((((v_mDetAlts (fuel - 1)) r) kd) dtb__471)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__472, dtb__473, dtb__474, dtb__475, dtb__476) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__472), dtb__473, ((((v_mDetAltM (fuel - 1)) r) kd) dtb__474), ((((v_mDetAltM (fuel - 1)) r) kd) dtb__475), ((((v_mDetAltM (fuel - 1)) r) kd) dtb__476)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__477) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((((v_mDetList (fuel - 1)) r) kd) dtb__477)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__478, dtb__479, dtb__480, dtb__481, dtb__482) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__478, dtb__479, dtb__480, dtb__481, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__482)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__483) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__484) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__485) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__486) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__487) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__488) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__489) -> e
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__490) -> (match dtb__490 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__491; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__492 } -> (match dtb__492 with
  | Core.C_List_Nil -> e
  | _ -> (let rv = ((v_mFreshV fuel) (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyOpaque, Vuna_dIr_dModel.C_IrTy_IrTyOpaque))) in (let answerCont = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (rv, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), kd, ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrVar (rv))) dtb__492))))) in (let rest = (Vuna_dIr_dModel.C_Ir_IrCtor ("Base.Effect.Core.Rest", "Base.Effect.Core.Rest.MkRestCont", B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ (answerCont, Core.C_List_Nil)))) in (let resumed = (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyBoxed, Vuna_dIr_dModel.C_IrTy_IrTyBoxed)); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyBoxed })), dtb__491, rest)) in (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyBoxed, Vuna_dIr_dModel.C_IrTy_IrTyOpaque)); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrGlobal (v_runDetachedName)), resumed))))))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 1064 "Vuna/Ir/Cps.vuna"
and v_mDetList = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__493, dtb__494) -> (Core.C_List__x58__x58_ (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__493), ((((v_mDetList (fuel - 1)) r) kd) dtb__494)))
  | _ -> failwith "DT: impossible branch"
)))
# 1073 "Vuna/Ir/Cps.vuna"
and v_mDetFields = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__495, dtb__496) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__495); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_mDetachedExpr (fuel - 1)) r) kd) (B_dData_dTuple_dOps.v_secondOf dtb__495)) }, ((((v_mDetFields (fuel - 1)) r) kd) dtb__496)))
  | _ -> failwith "DT: impossible branch"
)))
# 1082 "Vuna/Ir/Cps.vuna"
and v_mDetAlts = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__497, dtb__498) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__497).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__497).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_mDetachedExpr (fuel - 1)) r) kd) (dtb__497).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((((v_mDetAlts (fuel - 1)) r) kd) dtb__498)))
  | _ -> failwith "DT: impossible branch"
)))
# 1091 "Vuna/Ir/Cps.vuna"
and v_mDetAltM = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__499) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__499).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__499).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_mDetachedExpr (fuel - 1)) r) kd) (dtb__499).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1164 "Vuna/Ir/Cps.vuna"
let v_mSym = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__500) -> (match dtb__500 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsSelf -> v_irMSelfName
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsHandle -> v_irMHandleName
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsPerform -> v_irMPerformName
  | _ -> mc0
)
  | _ -> mc0
))

# 1170 "Vuna/Ir/Cps.vuna"
let rec v_mSyms = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__501) -> (Vuna_dIr_dModel.C_Ir_IrRt ((v_mSym dtb__501)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__502, dtb__503) -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((v_mSym dtb__502), ((v_mListS (fuel - 1)) dtb__503)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__504, dtb__505, dtb__506, dtb__507) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__504, dtb__505, dtb__506, ((v_mListS (fuel - 1)) dtb__507)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__508, dtb__509, dtb__510, dtb__511) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mSyms (fuel - 1)) dtb__508), dtb__509, dtb__510, dtb__511))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__512, dtb__513, dtb__514, dtb__515) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mSyms (fuel - 1)) dtb__512), dtb__513, ((v_mFieldsS (fuel - 1)) dtb__514), dtb__515))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__516, dtb__517, dtb__518) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__516, dtb__517, ((v_mSyms (fuel - 1)) dtb__518)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__519, dtb__520, dtb__521) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__519, ((v_mSyms (fuel - 1)) dtb__520), ((v_mSyms (fuel - 1)) dtb__521)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__522, dtb__523, dtb__524) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__522, dtb__523, ((v_mSyms (fuel - 1)) dtb__524)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__525, dtb__526, dtb__527) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__525, ((v_mSyms (fuel - 1)) dtb__526), ((v_mSyms (fuel - 1)) dtb__527)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__528, dtb__529, dtb__530) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mSyms (fuel - 1)) dtb__528), ((v_mSyms (fuel - 1)) dtb__529), ((v_mSyms (fuel - 1)) dtb__530)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__531, dtb__532, dtb__533, dtb__534) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__531, dtb__532, ((v_mSyms (fuel - 1)) dtb__533), ((v_mSymsAltsM (fuel - 1)) dtb__534)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__535, dtb__536, dtb__537, dtb__538, dtb__539) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mSyms (fuel - 1)) dtb__535), dtb__536, ((v_mSymsAltMM (fuel - 1)) dtb__537), ((v_mSymsAltMM (fuel - 1)) dtb__538), ((v_mSymsAltMM (fuel - 1)) dtb__539)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__540) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mListS (fuel - 1)) dtb__540)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__541, dtb__542, dtb__543, dtb__544, dtb__545) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__541, dtb__542, dtb__543, dtb__544, ((v_mSyms (fuel - 1)) dtb__545)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__546) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__547) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__548) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__549) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__550) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__551) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__552) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1198 "Vuna/Ir/Cps.vuna"
and v_mListS = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__553, dtb__554) -> (Core.C_List__x58__x58_ (((v_mSyms (fuel - 1)) dtb__553), ((v_mListS (fuel - 1)) dtb__554)))
  | _ -> failwith "DT: impossible branch"
)))
# 1207 "Vuna/Ir/Cps.vuna"
and v_mFieldsS = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__555, dtb__556) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__555); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mSyms (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__555)) }, ((v_mFieldsS (fuel - 1)) dtb__556)))
  | _ -> failwith "DT: impossible branch"
)))
# 1216 "Vuna/Ir/Cps.vuna"
and v_mSymsAltsM = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__557, dtb__558) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__557).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__557).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mSyms (fuel - 1)) (dtb__557).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mSymsAltsM (fuel - 1)) dtb__558)))
  | _ -> failwith "DT: impossible branch"
)))
# 1225 "Vuna/Ir/Cps.vuna"
and v_mSymsAltMM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__559) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__559).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__559).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mSyms (fuel - 1)) (dtb__559).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1234 "Vuna/Ir/Cps.vuna"
let v_mDoneCont = (let v = (((v_mkBinderAt (v_cpsFixedId 5)) "__mDoneV") Vuna_dIr_dModel.C_IrTy_IrTyOpaque) in (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (v_irMDoneName)), (Vuna_dIr_dModel.C_Ir_IrVar (v)))))))

# 1243 "Vuna/Ir/Cps.vuna"
let rec v_mTrampolineBody = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__560, dtb__561, dtb__562) -> (match dtb__561 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__563, dtb__564, dtb__565) -> (match dtb__564 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__566, dtb__567, dtb__568) -> (match dtb__567 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__569) -> (if (dtb__569 = v_runThunkName) then (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (v_irMRunName)), ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__569))) (Core.C_List__x58__x58_ (dtb__568, (Core.C_List__x58__x58_ (dtb__565, (Core.C_List__x58__x58_ (v_mDoneCont, Core.C_List_Nil))))))))))) else (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0))))
  | _ -> (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0)))
)
  | _ -> (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0)))
)
  | _ -> (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0)))
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__570, dtb__571, dtb__572) -> (match ((v_mTrampolineBody mc0) dtb__572) with
  | B_dData_dResult.C_Result_Err (dtb__573) -> (B_dData_dResult.C_Result_Err (dtb__573))
  | B_dData_dResult.C_Result_Ok (dtb__574) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrCast (dtb__570, dtb__571, dtb__574))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__575, dtb__576, dtb__577) -> (match ((v_mTrampolineBody mc0) dtb__577) with
  | B_dData_dResult.C_Result_Err (dtb__578) -> (B_dData_dResult.C_Result_Err (dtb__578))
  | B_dData_dResult.C_Result_Ok (dtb__579) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__575, dtb__576, dtb__579))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0)))
))

# 1266 "Vuna/Ir/Cps.vuna"
let v_mBodyOf = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__580) -> dtb__580
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrInt (0))
  | _ -> failwith "DT: impossible branch"
))

# 1276 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_defArities = (fun (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match ds with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__581, dtb__582) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName dtb__581); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dIr_dModel.v_irDefArity dtb__581) }, ((v_defArities (fuel - 1)) dtb__582)))
  | _ -> failwith "DT: impossible branch"
)))

# 1285 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_defSigs = (fun (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match ds with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__583, dtb__584) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName dtb__583); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dIr_dModel.v_irDefTy dtb__583) }, ((v_defSigs (fuel - 1)) dtb__584)))
  | _ -> failwith "DT: impossible branch"
)))

# 1294 "Vuna/Ir/Cps.vuna"
let v_handlerTables = (fun (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> { f_HandlerTables_htArities = ((v_defArities fuel) ds); f_HandlerTables_htSigs = ((v_defSigs fuel) ds) })

# 1297 "Vuna/Ir/Cps.vuna"
let rec v_arityOf = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__585, dtb__586) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__585) = mc1) then (B_dData_dTuple_dOps.v_secondOf dtb__585) else ((v_arityOf dtb__586) mc1))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1301 "Vuna/Ir/Cps.vuna"
let rec v_sigOf = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__587, dtb__588) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__587) = mc1) then (B_dData_dTuple_dOps.v_secondOf dtb__587) else ((v_sigOf dtb__588) mc1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1305 "Vuna/Ir/Cps.vuna"
let rec v_funArity = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__589, dtb__590) -> (1 + (v_funArity dtb__590))
  | _ -> 0
))

# 1309 "Vuna/Ir/Cps.vuna"
let rec v_funResult = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__591, dtb__592) -> (v_funResult dtb__592)
  | _ -> mc0
))

# 1313 "Vuna/Ir/Cps.vuna"
let v_isFunTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__593, dtb__594) -> true
  | _ -> false
))

# 1331 "Vuna/Ir/Cps.vuna"
let rec v_sameIrTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) (mc1 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__595, dtb__596) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__597, dtb__598) -> (if ((v_sameIrTy dtb__595) dtb__597) then ((v_sameIrTy dtb__596) dtb__598) else false)
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__599, dtb__600) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__601, dtb__602) -> (if (dtb__599 = dtb__601) then ((v_sameIrTyList dtb__600) dtb__602) else false)
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__603) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__604) -> ((v_sameIrTy dtb__603) dtb__604)
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__605) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__606) -> ((v_sameIrTy dtb__605) dtb__606)
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__607) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__608) -> (dtb__607 = dtb__608)
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyBoxed -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyBoxed -> true
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyOpaque -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyOpaque -> true
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> true
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> true
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> true
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
# 1346 "Vuna/Ir/Cps.vuna"
and v_sameIrTyList = (fun (mc0 : Vuna_dIr_dModel.t_IrTy Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrTy Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__609, dtb__610) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__611, dtb__612) -> (if ((v_sameIrTy dtb__609) dtb__611) then ((v_sameIrTyList dtb__610) dtb__612) else false)
  | _ -> false
)
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 958 "Vuna/Ir/Cps.vuna"
let rec v_contIndexGo = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrTy) (mc2 : Vuna_dIr_dModel.t_IrTy) -> (match mc2 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__613, dtb__614) -> (if (if (v_isFunTy dtb__613) then ((v_sameIrTy (v_funResult dtb__613)) mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else (((v_contIndexGo (mc0 + 1)) mc1) dtb__614))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 954 "Vuna/Ir/Cps.vuna"
let v_contIndexInSig = (fun (ty : Vuna_dIr_dModel.t_IrTy) -> (((v_contIndexGo 0) (v_funResult ty)) ty))

# 1325 "Vuna/Ir/Cps.vuna"
let rec v_clauseTySearch = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) (mc1 : Vuna_dIr_dModel.t_IrTy) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__615, dtb__616) -> (if (if (v_isFunTy dtb__615) then ((v_sameIrTy (v_funResult dtb__615)) mc0) else false) then true else ((v_clauseTySearch mc0) dtb__616))
  | _ -> false
))

# 1321 "Vuna/Ir/Cps.vuna"
let v_isClauseTy = (fun (ty : Vuna_dIr_dModel.t_IrTy) -> ((v_clauseTySearch (v_funResult ty)) ty))

# 1356 "Vuna/Ir/Cps.vuna"
let rec v_hasClauseParam = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__617, dtb__618) -> (if (v_isClauseTy dtb__617) then true else (v_hasClauseParam dtb__618))
  | _ -> false
))

# 1352 "Vuna/Ir/Cps.vuna"
let v_isHandlerCombinatorTy = (fun (ty : Vuna_dIr_dModel.t_IrTy) -> (if (if ((v_funArity ty) >= 2) then (v_isEffResultTy (B_dData_dMaybe.C_Maybe_Just ((v_funResult ty)))) else false) then (v_hasClauseParam ty) else false))

# 1362 "Vuna/Ir/Cps.vuna"
let v_isCoreHandleCombinator = (fun (n : string) -> (if (if (if (if (if (if (if (if (if (n = "Base.Effect.Core.handleCore") then true else (n = "Base.Effect.Core.handleCoreAt")) then true else (n = "Base.Effect.Core.handleCoreLin")) then true else (n = "Base.Effect.Core.handleWith")) then true else (n = "Base.Effect.Core.handleWithAt")) then true else (n = "Core.handleCoreId")) then true else (n = "Core.handleCoreAtId")) then true else (n = "Base.Effect.Core.handleCoreLinId")) then true else (n = "Base.Effect.Core.handleWithId")) then true else (n = "Base.Effect.Core.handleWithAtId")))

# 1382 "Vuna/Ir/Cps.vuna"
let v_isHandleCombinator = (fun (t : t_HandlerTables) (n : string) -> (match ((v_sigOf (t).f_HandlerTables_htSigs) n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__619) -> (if ((v_funArity dtb__619) = 0) then (v_isCoreHandleCombinator n) else (if (v_isHandlerCombinatorTy dtb__619) then true else (v_isCoreHandleCombinator n)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_isCoreHandleCombinator n)
  | _ -> failwith "DT: impossible branch"
))

# 1392 "Vuna/Ir/Cps.vuna"
let v_clauseArityOf = (fun (t : t_HandlerTables) (n : string) -> (match ((v_sigOf (t).f_HandlerTables_htSigs) n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__620) -> (if ((v_funArity dtb__620) > 0) then (v_funArity dtb__620) else ((v_arityOf (t).f_HandlerTables_htArities) n))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_arityOf (t).f_HandlerTables_htArities) n)
  | _ -> failwith "DT: impossible branch"
))

# 1398 "Vuna/Ir/Cps.vuna"
let v_isClauseGlobal = (fun (t : t_HandlerTables) (n : string) -> (match ((v_sigOf (t).f_HandlerTables_htSigs) n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__621) -> (if ((v_funArity dtb__621) > 0) then (v_isClauseTy dtb__621) else (((v_arityOf (t).f_HandlerTables_htArities) n) >= 2))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_arityOf (t).f_HandlerTables_htArities) n) >= 2)
  | _ -> failwith "DT: impossible branch"
))

# 1421 "Vuna/Ir/Cps.vuna"
let rec v_lenOf = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__622, dtb__623) -> (1 + (v_lenOf dtb__623))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 964 "Vuna/Ir/Cps.vuna"
let v_lastTwoSplit = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (let rt = (v_runtimeBinders bs) in (match rt with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (match ((((v_findRuntimeBinderIdx 0) 0) ((v_lenOf rt) - 1)) bs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__624) -> ((v_splitAtBinder dtb__624) bs)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
)))

# 940 "Vuna/Ir/Cps.vuna"
let v_clauseSplit = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_lastTwoSplit mc1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__625) -> (match (v_contIndexInSig dtb__625) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__626) -> (if (dtb__626 < (v_lenOf (v_runtimeBinders mc1))) then (match ((((v_findRuntimeBinderIdx 0) 0) dtb__626) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__627) -> ((v_splitAtBinder dtb__627) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_lastTwoSplit mc1)
  | _ -> failwith "DT: impossible branch"
) else (v_lastTwoSplit mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_lastTwoSplit mc1)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 913 "Vuna/Ir/Cps.vuna"
let v_splitClauseParams = (fun (sigTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match ((v_clauseSplit sigTy) bs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__628) -> (B_dData_dMaybe.C_Maybe_Just (dtb__628))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_splitClauseParamsLegacy 0) Core.C_List_Nil) bs)
  | _ -> failwith "DT: impossible branch"
))

# 1425 "Vuna/Ir/Cps.vuna"
let v_fuelOf = (fun (_u : Vuna_dIr_dModel.t_Ir Core.t_List) -> 1)

# 1404 "Vuna/Ir/Cps.vuna"
let rec v_clauseGlobals = (fun (t : t_HandlerTables) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if ((v_fuelOf args) <= 0) then Core.C_List_Nil else (match args with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__629, dtb__630) -> (match dtb__629 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__631) -> (if (if ((v_isClauseGlobal t) dtb__631) then (((v_clauseArityOf t) dtb__631) >= 2) else false) then (Core.C_List__x58__x58_ (dtb__631, ((v_clauseGlobals t) dtb__630))) else ((v_clauseGlobals t) dtb__630))
  | _ -> (let nd_uscrut5 = (v_flattenApp dtb__629) in (match nd_uscrut5 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__632; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__633 } -> (match dtb__632 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__634) -> (if (if ((v_isClauseGlobal t) dtb__634) then ((((v_clauseArityOf t) dtb__634) - (v_lenOf dtb__633)) >= 2) else false) then (Core.C_List__x58__x58_ (dtb__634, ((v_clauseGlobals t) dtb__630))) else ((v_clauseGlobals t) dtb__630))
  | _ -> ((v_clauseGlobals t) dtb__630)
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> failwith "DT: impossible branch"
)))

# 1428 "Vuna/Ir/Cps.vuna"
let rec v_collectHandlerGlobals = (fun (t : t_HandlerTables) (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then Core.C_List_Nil else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__635, dtb__636, dtb__637) -> (let p = (v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let here = (match head with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__638) -> (if ((v_isHandleCombinator t) dtb__638) then ((v_clauseGlobals t) args) else Core.C_List_Nil)
  | _ -> Core.C_List_Nil
) in ((B_dData_dList.v_append here) ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) head)) (((v_collectHandlerGlobalsList t) (fuel - 1)) args)))))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__639, dtb__640, dtb__641, dtb__642) -> (((v_collectHandlerGlobalsList t) (fuel - 1)) dtb__642)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__643, dtb__644, dtb__645, dtb__646) -> (((v_collectHandlerGlobals t) (fuel - 1)) dtb__643)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__647, dtb__648, dtb__649, dtb__650) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__647)) (((v_collectHandlerGlobalsFields t) (fuel - 1)) dtb__649))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__651, dtb__652) -> (((v_collectHandlerGlobalsList t) (fuel - 1)) dtb__652)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__653, dtb__654, dtb__655) -> (((v_collectHandlerGlobals t) (fuel - 1)) dtb__655)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__656, dtb__657, dtb__658) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__657)) (((v_collectHandlerGlobals t) (fuel - 1)) dtb__658))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__659, dtb__660, dtb__661) -> (((v_collectHandlerGlobals t) (fuel - 1)) dtb__661)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__662, dtb__663, dtb__664) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__662)) ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__663)) (((v_collectHandlerGlobals t) (fuel - 1)) dtb__664)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__665, dtb__666, dtb__667, dtb__668) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__667)) (((v_collectHandlerGlobalsAlts t) (fuel - 1)) dtb__668))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__669, dtb__670, dtb__671, dtb__672, dtb__673) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__669)) ((B_dData_dList.v_append (((v_collectHandlerGlobalsAltM t) (fuel - 1)) dtb__671)) ((B_dData_dList.v_append (((v_collectHandlerGlobalsAltM t) (fuel - 1)) dtb__672)) (((v_collectHandlerGlobalsAltM t) (fuel - 1)) dtb__673))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__674) -> (((v_collectHandlerGlobalsList t) (fuel - 1)) dtb__674)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__675, dtb__676, dtb__677, dtb__678, dtb__679) -> (((v_collectHandlerGlobals t) (fuel - 1)) dtb__679)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__680) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__681) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__682) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__683) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__684) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__685) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__686) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__687) -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
# 1465 "Vuna/Ir/Cps.vuna"
and v_collectHandlerGlobalsList = (fun (t : t_HandlerTables) (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__688, dtb__689) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__688)) (((v_collectHandlerGlobalsList t) (fuel - 1)) dtb__689))
  | _ -> failwith "DT: impossible branch"
)))
# 1474 "Vuna/Ir/Cps.vuna"
and v_collectHandlerGlobalsFields = (fun (t : t_HandlerTables) (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__690, dtb__691) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__690))) (((v_collectHandlerGlobalsFields t) (fuel - 1)) dtb__691))
  | _ -> failwith "DT: impossible branch"
)))
# 1483 "Vuna/Ir/Cps.vuna"
and v_collectHandlerGlobalsAlts = (fun (t : t_HandlerTables) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__692, dtb__693) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) (dtb__692).Vuna_dIr_dModel.f_IrAlt_irAltBody)) (((v_collectHandlerGlobalsAlts t) (fuel - 1)) dtb__693))
  | _ -> failwith "DT: impossible branch"
)))
# 1492 "Vuna/Ir/Cps.vuna"
and v_collectHandlerGlobalsAltM = (fun (t : t_HandlerTables) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then Core.C_List_Nil else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__694) -> (((v_collectHandlerGlobals t) (fuel - 1)) (dtb__694).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | _ -> failwith "DT: impossible branch"
)))

# 1507 "Vuna/Ir/Cps.vuna"
let rec v_collectHandleOpsDefsGo = (fun (fuel : int) (t : t_HandlerTables) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match ds with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__695, dtb__696) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) (v_mBodyOf dtb__695))) (((v_collectHandleOpsDefsGo (fuel - 1)) t) dtb__696))
  | _ -> failwith "DT: impossible branch"
)))

# 1501 "Vuna/Ir/Cps.vuna"
let v_collectHandleOpsDefs = (fun (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let tables = ((v_handlerTables 100000) ds) in (((v_collectHandleOpsDefsGo fuel) tables) ds)))

# 1516 "Vuna/Ir/Cps.vuna"
let rec v_memName = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__697, dtb__698) -> (if (mc0 = dtb__697) then true else ((v_memName mc0) dtb__698))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1522 "Vuna/Ir/Cps.vuna"
let v_scopedName = "Base.Effect.Core.handleScoped"

# 1527 "Vuna/Ir/Cps.vuna"
let v_scopedDirectName = "Base.Effect.Core.handleScopedDirect"

# 1530 "Vuna/Ir/Cps.vuna"
let v_selfName = "Base.Effect.Core.handleSelf"

# 1533 "Vuna/Ir/Cps.vuna"
let v_scopeName = "Base.Effect.Core.scope"

# 1536 "Vuna/Ir/Cps.vuna"
let v_cleanupPushName = "Base.Effect.Core.pushCleanup"

# 1539 "Vuna/Ir/Cps.vuna"
let v_cleanupPopName = "Base.Effect.Core.popCleanup"

# 1542 "Vuna/Ir/Cps.vuna"
let rec v_mScopedCalls = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__699, dtb__700, dtb__701) -> (let f1 = (((v_mScopedCalls (fuel - 1)) rs) dtb__700) in (let a1 = (((v_mScopedCalls (fuel - 1)) rs) dtb__701) in (match f1 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__702) -> (if (if (dtb__702 = v_scopedName) then true else (dtb__702 = v_scopedDirectName)) then (Vuna_dIr_dModel.C_Ir_IrApp (dtb__699, (Vuna_dIr_dModel.C_Ir_IrVar (rs)), a1)) else (if (dtb__702 = v_selfName) then (Vuna_dIr_dModel.C_Ir_IrApp (dtb__699, (Vuna_dIr_dModel.C_Ir_IrVar (rs)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrGlobal (v_scopeName)), a1)))) else (Vuna_dIr_dModel.C_Ir_IrApp (dtb__699, f1, a1))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__699, f1, a1))
)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__703, dtb__704) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__703, (((v_mScopedList (fuel - 1)) rs) dtb__704)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__705, dtb__706, dtb__707, dtb__708) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__705, dtb__706, dtb__707, (((v_mScopedList (fuel - 1)) rs) dtb__708)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__709, dtb__710, dtb__711, dtb__712) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_mScopedCalls (fuel - 1)) rs) dtb__709), dtb__710, dtb__711, dtb__712))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__713, dtb__714, dtb__715, dtb__716) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_mScopedCalls (fuel - 1)) rs) dtb__713), dtb__714, (((v_mScopedFields (fuel - 1)) rs) dtb__715), dtb__716))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__717, dtb__718, dtb__719) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__717, dtb__718, (((v_mScopedCalls (fuel - 1)) rs) dtb__719)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__720, dtb__721, dtb__722) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__720, (((v_mScopedCalls (fuel - 1)) rs) dtb__721), (((v_mScopedCalls (fuel - 1)) rs) dtb__722)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__723, dtb__724, dtb__725) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__723, dtb__724, (((v_mScopedCalls (fuel - 1)) rs) dtb__725)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__726, dtb__727, dtb__728) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_mScopedCalls (fuel - 1)) rs) dtb__726), (((v_mScopedCalls (fuel - 1)) rs) dtb__727), (((v_mScopedCalls (fuel - 1)) rs) dtb__728)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__729, dtb__730, dtb__731, dtb__732) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__729, dtb__730, (((v_mScopedCalls (fuel - 1)) rs) dtb__731), (((v_mScopedAlts (fuel - 1)) rs) dtb__732)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__733, dtb__734, dtb__735, dtb__736, dtb__737) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_mScopedCalls (fuel - 1)) rs) dtb__733), dtb__734, (((v_mScopedAltM (fuel - 1)) rs) dtb__735), (((v_mScopedAltM (fuel - 1)) rs) dtb__736), (((v_mScopedAltM (fuel - 1)) rs) dtb__737)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__738) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany ((((v_mScopedList (fuel - 1)) rs) dtb__738)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__739, dtb__740, dtb__741, dtb__742, dtb__743) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__739, dtb__740, dtb__741, dtb__742, (((v_mScopedCalls (fuel - 1)) rs) dtb__743)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__744) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__745) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__746) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__747) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__748) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__749) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__750) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__751) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1576 "Vuna/Ir/Cps.vuna"
and v_mScopedList = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__752, dtb__753) -> (Core.C_List__x58__x58_ ((((v_mScopedCalls (fuel - 1)) rs) dtb__752), (((v_mScopedList (fuel - 1)) rs) dtb__753)))
  | _ -> failwith "DT: impossible branch"
)))
# 1585 "Vuna/Ir/Cps.vuna"
and v_mScopedFields = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__754, dtb__755) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__754); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_mScopedCalls (fuel - 1)) rs) (B_dData_dTuple_dOps.v_secondOf dtb__754)) }, (((v_mScopedFields (fuel - 1)) rs) dtb__755)))
  | _ -> failwith "DT: impossible branch"
)))
# 1594 "Vuna/Ir/Cps.vuna"
and v_mScopedAlts = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__756, dtb__757) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__756).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__756).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_mScopedCalls (fuel - 1)) rs) (dtb__756).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, (((v_mScopedAlts (fuel - 1)) rs) dtb__757)))
  | _ -> failwith "DT: impossible branch"
)))
# 1603 "Vuna/Ir/Cps.vuna"
and v_mScopedAltM = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__758) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__758).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__758).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_mScopedCalls (fuel - 1)) rs) (dtb__758).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 894 "Vuna/Ir/Cps.vuna"
let rec v_mHandlerLam = (fun (fuel : int) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (let ans = (v_boundTy body) in (match (v_mResumption bs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrLam (bs, (B_dData_dMaybe.C_Maybe_Just (ans)), ((v_mHandlers (fuel - 1)) body)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__759) -> (let kd = ((v_mFreshTailK fuel) (Vuna_dIr_dModel.C_IrTy_IrTyFun ((v_boundTy body), ans))) in (let rs = ((v_mFreshR fuel) (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyOpaque, ans))) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append bs) (Core.C_List__x58__x58_ (kd, (Core.C_List__x58__x58_ (rs, Core.C_List_Nil))))), (B_dData_dMaybe.C_Maybe_Just (ans)), (((v_mScopedCalls (fuel - 1)) rs) ((((v_mCps (fuel - 1)) dtb__759) (Vuna_dIr_dModel.C_Ir_IrVar (kd))) body))))))
  | _ -> failwith "DT: impossible branch"
)))
# 1100 "Vuna/Ir/Cps.vuna"
and v_mListH = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__760, dtb__761) -> (Core.C_List__x58__x58_ (((v_mHandlers (fuel - 1)) dtb__760), ((v_mListH (fuel - 1)) dtb__761)))
  | _ -> failwith "DT: impossible branch"
)))
# 1109 "Vuna/Ir/Cps.vuna"
and v_mFieldsH = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__762, dtb__763) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__762); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mHandlers (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__762)) }, ((v_mFieldsH (fuel - 1)) dtb__763)))
  | _ -> failwith "DT: impossible branch"
)))
# 1118 "Vuna/Ir/Cps.vuna"
and v_mHandlers = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__764, dtb__765, dtb__766) -> (((v_mHandlerLam (fuel - 1)) dtb__764) dtb__766)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__767, dtb__768, dtb__769, dtb__770) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__767, dtb__768, dtb__769, ((v_mListH (fuel - 1)) dtb__770)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__771, dtb__772, dtb__773, dtb__774) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mHandlers (fuel - 1)) dtb__771), dtb__772, dtb__773, dtb__774))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__775, dtb__776, dtb__777, dtb__778) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mHandlers (fuel - 1)) dtb__775), dtb__776, ((v_mFieldsH (fuel - 1)) dtb__777), dtb__778))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__779, dtb__780) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__779, ((v_mListH (fuel - 1)) dtb__780)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__781, dtb__782, dtb__783) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__781, dtb__782, ((v_mHandlers (fuel - 1)) dtb__783)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__784, dtb__785, dtb__786) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__784, ((v_mHandlers (fuel - 1)) dtb__785), ((v_mHandlers (fuel - 1)) dtb__786)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__787, dtb__788, dtb__789) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__787, ((v_mHandlers (fuel - 1)) dtb__788), ((v_mHandlers (fuel - 1)) dtb__789)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__790, dtb__791, dtb__792) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mHandlers (fuel - 1)) dtb__790), ((v_mHandlers (fuel - 1)) dtb__791), ((v_mHandlers (fuel - 1)) dtb__792)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__793, dtb__794, dtb__795, dtb__796) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__793, dtb__794, ((v_mHandlers (fuel - 1)) dtb__795), ((v_mHandlersAlts (fuel - 1)) dtb__796)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__797, dtb__798, dtb__799, dtb__800, dtb__801) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mHandlers (fuel - 1)) dtb__797), dtb__798, ((v_mHandlersAltM (fuel - 1)) dtb__799), ((v_mHandlersAltM (fuel - 1)) dtb__800), ((v_mHandlersAltM (fuel - 1)) dtb__801)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__802) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mListH (fuel - 1)) dtb__802)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__803, dtb__804, dtb__805, dtb__806, dtb__807) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__803, dtb__804, dtb__805, dtb__806, ((v_mHandlers (fuel - 1)) dtb__807)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__808) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__809) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__810) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__811) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__812) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__813) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__814) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__815) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1146 "Vuna/Ir/Cps.vuna"
and v_mHandlersAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__816, dtb__817) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__816).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__816).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mHandlers (fuel - 1)) (dtb__816).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mHandlersAlts (fuel - 1)) dtb__817)))
  | _ -> failwith "DT: impossible branch"
)))
# 1155 "Vuna/Ir/Cps.vuna"
and v_mHandlersAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__818) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__818).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__818).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mHandlers (fuel - 1)) (dtb__818).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1612 "Vuna/Ir/Cps.vuna"
let rec v_lastBinderOf = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__819, dtb__820) -> (match dtb__820 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__819))
  | _ -> (v_lastBinderOf dtb__820)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1637 "Vuna/Ir/Cps.vuna"
let v_mHandlerFun = (fun (sigTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (fuel : int) (body : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then body else (match body with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__821, dtb__822, dtb__823) -> (let nd_uscrut6 = ((v_splitClauseParams sigTy) dtb__821) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__824) -> (match dtb__824 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__825; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__826; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__827 } -> (let ans = (v_boundTy dtb__823) in (let kd = ((v_mFreshTailK fuel) (Vuna_dIr_dModel.C_IrTy_IrTyFun ((v_boundTy dtb__823), ans))) in (let rs = ((v_mFreshR fuel) (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyOpaque, ans))) in (match dtb__826 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__825) (Core.C_List__x58__x58_ (kd, (Core.C_List__x58__x58_ (rs, Core.C_List_Nil))))), (B_dData_dMaybe.C_Maybe_Just (ans)), (((v_mScopedCalls (fuel - 1)) rs) ((((v_mCps (fuel - 1)) dtb__827) (Vuna_dIr_dModel.C_Ir_IrVar (kd))) dtb__823))))
  | _ -> (let answer = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__826, (B_dData_dMaybe.C_Maybe_Just (ans)), (((v_mScopedCalls (fuel - 1)) rs) ((((v_mDetachedExpr (fuel - 1)) dtb__827) (Vuna_dIr_dModel.C_Ir_IrVar (kd))) dtb__823)))) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__825) (Core.C_List__x58__x58_ (kd, (Core.C_List__x58__x58_ (rs, Core.C_List_Nil))))), (B_dData_dMaybe.C_Maybe_Just (ans)), (((v_feedValue ans) (Vuna_dIr_dModel.C_Ir_IrVar (kd))) answer))))
))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> body
  | _ -> failwith "DT: impossible branch"
))
  | _ -> body
)))

# 1667 "Vuna/Ir/Cps.vuna"
let v_lamRuntimeArity = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__828, dtb__829, dtb__830) -> (v_lenOf (v_runtimeBinders dtb__828))
  | _ -> mc0
))

# 1710 "Vuna/Ir/Cps.vuna"
let v_isContBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (let n = (v_mBNameText (b).Vuna_dIr_dModel.f_IrBinder_irBinderName) in (if (if ((B_dData_dString.v_startsWith "__cpsK") n) then true else ((B_dData_dString.v_startsWith "__mchTK") n)) then true else ((B_dData_dString.v_startsWith "__mchK") n))))

# 1716 "Vuna/Ir/Cps.vuna"
let rec v_mApplys = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__831, dtb__832, dtb__833) -> (match dtb__832 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__834) -> (if (v_isContBinder dtb__834) then (Vuna_dIr_dModel.C_Ir_IrRtApp (v_irMApplyName, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (dtb__834)), (Core.C_List__x58__x58_ (((v_mApplys (fuel - 1)) dtb__833), Core.C_List_Nil)))))) else (Vuna_dIr_dModel.C_Ir_IrApp (dtb__831, ((v_mApplys (fuel - 1)) dtb__832), ((v_mApplys (fuel - 1)) dtb__833))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__831, ((v_mApplys (fuel - 1)) dtb__832), ((v_mApplys (fuel - 1)) dtb__833)))
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__835, dtb__836) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__835, ((v_mApplysList (fuel - 1)) dtb__836)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__837, dtb__838, dtb__839, dtb__840) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__837, dtb__838, dtb__839, ((v_mApplysList (fuel - 1)) dtb__840)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__841, dtb__842, dtb__843, dtb__844) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mApplys (fuel - 1)) dtb__841), dtb__842, dtb__843, dtb__844))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__845, dtb__846, dtb__847, dtb__848) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mApplys (fuel - 1)) dtb__845), dtb__846, ((v_mApplysFields (fuel - 1)) dtb__847), dtb__848))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__849, dtb__850, dtb__851) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__849, dtb__850, ((v_mApplys (fuel - 1)) dtb__851)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__852, dtb__853, dtb__854) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__852, ((v_mApplys (fuel - 1)) dtb__853), ((v_mApplys (fuel - 1)) dtb__854)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__855, dtb__856, dtb__857) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__855, dtb__856, ((v_mApplys (fuel - 1)) dtb__857)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__858, dtb__859, dtb__860) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mApplys (fuel - 1)) dtb__858), ((v_mApplys (fuel - 1)) dtb__859), ((v_mApplys (fuel - 1)) dtb__860)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__861, dtb__862, dtb__863, dtb__864) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__861, dtb__862, ((v_mApplys (fuel - 1)) dtb__863), ((v_mApplysAlts (fuel - 1)) dtb__864)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__865, dtb__866, dtb__867, dtb__868, dtb__869) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mApplys (fuel - 1)) dtb__865), dtb__866, ((v_mApplysAltM (fuel - 1)) dtb__867), ((v_mApplysAltM (fuel - 1)) dtb__868), ((v_mApplysAltM (fuel - 1)) dtb__869)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__870) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mApplysList (fuel - 1)) dtb__870)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__871, dtb__872, dtb__873, dtb__874, dtb__875) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__871, dtb__872, dtb__873, dtb__874, ((v_mApplys (fuel - 1)) dtb__875)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__876) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__877) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__878) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__879) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__880) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__881) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__882) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__883) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1747 "Vuna/Ir/Cps.vuna"
and v_mApplysList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__884, dtb__885) -> (Core.C_List__x58__x58_ (((v_mApplys (fuel - 1)) dtb__884), ((v_mApplysList (fuel - 1)) dtb__885)))
  | _ -> failwith "DT: impossible branch"
)))
# 1756 "Vuna/Ir/Cps.vuna"
and v_mApplysFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__886, dtb__887) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__886); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mApplys (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__886)) }, ((v_mApplysFields (fuel - 1)) dtb__887)))
  | _ -> failwith "DT: impossible branch"
)))
# 1765 "Vuna/Ir/Cps.vuna"
and v_mApplysAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__888, dtb__889) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__888).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__888).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mApplys (fuel - 1)) (dtb__888).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mApplysAlts (fuel - 1)) dtb__889)))
  | _ -> failwith "DT: impossible branch"
)))
# 1774 "Vuna/Ir/Cps.vuna"
and v_mApplysAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__890) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__890).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__890).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mApplys (fuel - 1)) (dtb__890).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1789 "Vuna/Ir/Cps.vuna"
let rec v_mMarked = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (let nd_uscrut2 = e in (match nd_uscrut2 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__891) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__892) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__893) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__894) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__895) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__896) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__897) -> e
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__898) -> e
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__899, dtb__900, dtb__901, dtb__902, dtb__903) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__899, dtb__900, dtb__901, dtb__902, ((v_mMarked (fuel - 1)) dtb__903)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__904) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mMarkedList (fuel - 1)) dtb__904)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__905, dtb__906, dtb__907, dtb__908, dtb__909) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mMarked (fuel - 1)) dtb__905), dtb__906, ((v_mMarkedAltM (fuel - 1)) dtb__907), ((v_mMarkedAltM (fuel - 1)) dtb__908), ((v_mMarkedAltM (fuel - 1)) dtb__909)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__910, dtb__911, dtb__912, dtb__913) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__910, dtb__911, ((v_mMarked (fuel - 1)) dtb__912), ((v_mMarkedAlts (fuel - 1)) dtb__913)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__914, dtb__915, dtb__916) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mMarked (fuel - 1)) dtb__914), ((v_mMarked (fuel - 1)) dtb__915), ((v_mMarked (fuel - 1)) dtb__916)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__917, dtb__918, dtb__919) -> (match dtb__918 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__920, dtb__921, dtb__922) -> (match dtb__921 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__923) -> (match dtb__923 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__924) -> (match dtb__924 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf -> (match dtb__919 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__925, dtb__926, dtb__927) -> (match dtb__925 with
  | Core.C_List__x58__x58_ (dtb__928, dtb__929) -> (match dtb__929 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (v_irMRunName)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf)))), ((v_mMarked (fuel - 1)) dtb__922))), v_mDoneCont))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__917, ((v_mMarked (fuel - 1)) dtb__918), ((v_mMarked (fuel - 1)) dtb__919)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__917, ((v_mMarked (fuel - 1)) dtb__918), ((v_mMarked (fuel - 1)) dtb__919)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__917, ((v_mMarked (fuel - 1)) dtb__918), ((v_mMarked (fuel - 1)) dtb__919)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__917, ((v_mMarked (fuel - 1)) dtb__918), ((v_mMarked (fuel - 1)) dtb__919)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__917, ((v_mMarked (fuel - 1)) dtb__918), ((v_mMarked (fuel - 1)) dtb__919)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__917, ((v_mMarked (fuel - 1)) dtb__918), ((v_mMarked (fuel - 1)) dtb__919)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__917, ((v_mMarked (fuel - 1)) dtb__918), ((v_mMarked (fuel - 1)) dtb__919)))
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__930, dtb__931, dtb__932) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__930, ((v_mMarked (fuel - 1)) dtb__931), ((v_mMarked (fuel - 1)) dtb__932)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__933, dtb__934, dtb__935) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__933, dtb__934, ((v_mMarked (fuel - 1)) dtb__935)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__936, dtb__937, dtb__938, dtb__939) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mMarked (fuel - 1)) dtb__936), dtb__937, ((v_mMarkedFields (fuel - 1)) dtb__938), dtb__939))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__940, dtb__941, dtb__942, dtb__943) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mMarked (fuel - 1)) dtb__940), dtb__941, dtb__942, dtb__943))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__944, dtb__945, dtb__946, dtb__947) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__944, dtb__945, dtb__946, ((v_mMarkedList (fuel - 1)) dtb__947)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__948, dtb__949) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__948, ((v_mMarkedList (fuel - 1)) dtb__949)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__950, dtb__951, dtb__952) -> (if (if (v_isEffContLambda dtb__951) then (Core.v_not (v_isEffThunkBody dtb__952)) else false) then ((((((v_mEffContLambda (fuel - 1)) v_mNoResumption) Vuna_dIr_dModel.C_IrTy_IrTyOpaque) dtb__950) dtb__951) dtb__952) else (Vuna_dIr_dModel.C_Ir_IrLam (dtb__950, dtb__951, ((v_mMarked (fuel - 1)) dtb__952))))
  | _ -> failwith "DT: impossible branch"
))))
# 1819 "Vuna/Ir/Cps.vuna"
and v_mMarkedList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__953, dtb__954) -> (Core.C_List__x58__x58_ (((v_mMarked (fuel - 1)) dtb__953), ((v_mMarkedList (fuel - 1)) dtb__954)))
  | _ -> failwith "DT: impossible branch"
)))
# 1828 "Vuna/Ir/Cps.vuna"
and v_mMarkedFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__955, dtb__956) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__955); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mMarked (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__955)) }, ((v_mMarkedFields (fuel - 1)) dtb__956)))
  | _ -> failwith "DT: impossible branch"
)))
# 1837 "Vuna/Ir/Cps.vuna"
and v_mMarkedAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__957, dtb__958) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__957).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__957).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mMarked (fuel - 1)) (dtb__957).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mMarkedAlts (fuel - 1)) dtb__958)))
  | _ -> failwith "DT: impossible branch"
)))
# 1846 "Vuna/Ir/Cps.vuna"
and v_mMarkedAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__959) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__959).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__959).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mMarked (fuel - 1)) (dtb__959).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1855 "Vuna/Ir/Cps.vuna"
let v_mMarkedDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__960, dtb__961, dtb__962, dtb__963, dtb__964, dtb__965, dtb__966, dtb__967) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__960, dtb__961, dtb__962, dtb__963, ((v_mMarked (v_cpsFuelOfBody dtb__964)) dtb__964), dtb__965, dtb__966, dtb__967))
  | _ -> failwith "DT: impossible branch"
))

# 1860 "Vuna/Ir/Cps.vuna"
let v_mApplysDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__968, dtb__969, dtb__970, dtb__971, dtb__972, dtb__973, dtb__974, dtb__975) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__968, dtb__969, dtb__970, dtb__971, ((v_mApplys (v_cpsFuelOfBody dtb__972)) dtb__972), dtb__973, dtb__974, dtb__975))
  | _ -> failwith "DT: impossible branch"
))

# 1870 "Vuna/Ir/Cps.vuna"
let v_machineCtl = "Base.Effect.Core.Control"

# 1621 "Vuna/Ir/Cps.vuna"
let v_mCleanupDef = (fun (n : string) (body : Vuna_dIr_dModel.t_Ir) -> (if (n = v_cleanupPushName) then (match body with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__976, dtb__977, dtb__978) -> (match (v_lastBinderOf dtb__976) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__979) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__976, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ ((((v_mkBinderAt (v_cpsFixedId 6)) "__mCleanU") Vuna_dIr_dModel.C_IrTy_IrTyOpaque), (Core.C_List__x58__x58_ ((((v_mkBinderAt (v_cpsFixedId 7)) "__mCleanK") (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyOpaque, Vuna_dIr_dModel.C_IrTy_IrTyBoxed))), Core.C_List_Nil)))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCtor (v_machineCtl, (v_machineCtl ^ ".MkPushCleanup"), B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrCtor ("Base.Effect.Core.Cleanup", "Base.Effect.Core.Cleanup.MkCleanup", B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (dtb__979)), Core.C_List_Nil)))), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar ((((v_mkBinderAt (v_cpsFixedId 7)) "__mCleanK") (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyOpaque, Vuna_dIr_dModel.C_IrTy_IrTyBoxed))))), Core.C_List_Nil)))))))), Core.C_List_Nil))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (n = v_cleanupPopName) then (match body with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__980, dtb__981, dtb__982) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__980, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ ((((v_mkBinderAt (v_cpsFixedId 6)) "__mCleanU") Vuna_dIr_dModel.C_IrTy_IrTyOpaque), (Core.C_List__x58__x58_ ((((v_mkBinderAt (v_cpsFixedId 7)) "__mCleanK") (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyOpaque, Vuna_dIr_dModel.C_IrTy_IrTyBoxed))), Core.C_List_Nil)))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCtor (v_machineCtl, (v_machineCtl ^ ".MkPopCleanup"), B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar ((((v_mkBinderAt (v_cpsFixedId 7)) "__mCleanK") (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyOpaque, Vuna_dIr_dModel.C_IrTy_IrTyBoxed))))), Core.C_List_Nil)))))), Core.C_List_Nil))))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)))

# 1873 "Vuna/Ir/Cps.vuna"
let v_machineCtorOf = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__983) -> (match dtb__983 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf -> (B_dData_dMaybe.C_Maybe_Just ("MkSelf"))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMHandle -> (B_dData_dMaybe.C_Maybe_Just ("MkHandle"))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMPerform -> (B_dData_dMaybe.C_Maybe_Just ("MkPerform"))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMApply -> (B_dData_dMaybe.C_Maybe_Just ("MkApply"))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMDone -> (B_dData_dMaybe.C_Maybe_Just ("MkDone"))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1886 "Vuna/Ir/Cps.vuna"
let v_machineArgsOf = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__984) -> (match dtb__984 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMPerform -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__985, dtb__986) -> (match dtb__986 with
  | Core.C_List__x58__x58_ (dtb__987, dtb__988) -> (match dtb__988 with
  | Core.C_List__x58__x58_ (dtb__989, dtb__990) -> (match dtb__990 with
  | Core.C_List__x58__x58_ (dtb__991, dtb__992) -> (match dtb__992 with
  | Core.C_List__x58__x58_ (dtb__993, dtb__994) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (dtb__989, (Core.C_List__x58__x58_ (dtb__991, (Core.C_List__x58__x58_ (dtb__993, Core.C_List_Nil))))))) dtb__994)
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
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMHandle -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__995, dtb__996) -> (match dtb__996 with
  | Core.C_List__x58__x58_ (dtb__997, dtb__998) -> (match dtb__998 with
  | Core.C_List__x58__x58_ (dtb__999, dtb__1000) -> (match dtb__1000 with
  | Core.C_List__x58__x58_ (dtb__1001, dtb__1002) -> (match dtb__1002 with
  | Core.C_List__x58__x58_ (dtb__1003, dtb__1004) -> (match dtb__1004 with
  | Core.C_List__x58__x58_ (dtb__1005, dtb__1006) -> (match dtb__1006 with
  | Core.C_List__x58__x58_ (dtb__1007, dtb__1008) -> (match dtb__1008 with
  | Core.C_List__x58__x58_ (dtb__1009, dtb__1010) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (dtb__999, (Core.C_List__x58__x58_ (dtb__1001, (Core.C_List__x58__x58_ (dtb__1003, (Core.C_List__x58__x58_ (dtb__1005, (Core.C_List__x58__x58_ (dtb__1007, Core.C_List_Nil))))))))))) dtb__1010)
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
)
  | _ -> mc1
)
  | _ -> mc1
)
  | _ -> mc1
)
  | _ -> mc1
))

# 1894 "Vuna/Ir/Cps.vuna"
let rec v_mSteps = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1011, dtb__1012) -> (match (v_machineCtorOf dtb__1011) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1013) -> (Vuna_dIr_dModel.C_Ir_IrCtor (v_machineCtl, (String.concat "" [v_machineCtl; "."; dtb__1013]), B_dData_dMaybe.C_Maybe_Nothing, ((v_mStepsList (fuel - 1)) ((v_machineArgsOf dtb__1011) dtb__1012))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut5 = dtb__1011 in (match nd_uscrut5 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__1014) -> (match dtb__1014 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRun -> (let nd_uscrut7 = dtb__1012 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__1015, dtb__1016) -> (match dtb__1016 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrGlobal ("Base.Effect.Core.machineRun")), ((v_mSteps (fuel - 1)) dtb__1015)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1011, ((v_mStepsList (fuel - 1)) dtb__1012)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1011, ((v_mStepsList (fuel - 1)) dtb__1012)))
))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1011, ((v_mStepsList (fuel - 1)) dtb__1012)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1011, ((v_mStepsList (fuel - 1)) dtb__1012)))
))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1017, dtb__1018, dtb__1019) -> (let p = (v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1020) -> (match (v_machineCtorOf dtb__1020) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1021) -> (Vuna_dIr_dModel.C_Ir_IrCtor (v_machineCtl, (String.concat "" [v_machineCtl; "."; dtb__1021]), B_dData_dMaybe.C_Maybe_Nothing, ((v_mStepsList (fuel - 1)) ((v_machineArgsOf dtb__1020) args))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut10 = dtb__1020 in (match nd_uscrut10 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__1022) -> (match dtb__1022 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRun -> (let nd_uscrut12 = args in (match nd_uscrut12 with
  | Core.C_List__x58__x58_ (dtb__1023, dtb__1024) -> (match dtb__1024 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrGlobal ("Base.Effect.Core.machineRun")), ((v_mSteps (fuel - 1)) dtb__1023)))
  | _ -> (((v_foldAppMap (fuel - 1)) ((v_mSteps (fuel - 1)) head)) args)
)
  | _ -> (((v_foldAppMap (fuel - 1)) ((v_mSteps (fuel - 1)) head)) args)
))
  | _ -> (((v_foldAppMap (fuel - 1)) ((v_mSteps (fuel - 1)) head)) args)
)
  | _ -> (((v_foldAppMap (fuel - 1)) ((v_mSteps (fuel - 1)) head)) args)
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_foldAppMap (fuel - 1)) ((v_mSteps (fuel - 1)) head)) args)
))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1025, dtb__1026, dtb__1027, dtb__1028) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1025, dtb__1026, dtb__1027, ((v_mStepsList (fuel - 1)) dtb__1028)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1029, dtb__1030, dtb__1031, dtb__1032) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mSteps (fuel - 1)) dtb__1029), dtb__1030, dtb__1031, dtb__1032))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1033, dtb__1034, dtb__1035, dtb__1036) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mSteps (fuel - 1)) dtb__1033), dtb__1034, ((v_mStepsFields (fuel - 1)) dtb__1035), dtb__1036))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1037, dtb__1038, dtb__1039) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__1037, dtb__1038, ((v_mSteps (fuel - 1)) dtb__1039)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1040, dtb__1041, dtb__1042) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1040, ((v_mSteps (fuel - 1)) dtb__1041), ((v_mSteps (fuel - 1)) dtb__1042)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1043, dtb__1044, dtb__1045) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__1043, dtb__1044, ((v_mSteps (fuel - 1)) dtb__1045)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1046, dtb__1047, dtb__1048) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mSteps (fuel - 1)) dtb__1046), ((v_mSteps (fuel - 1)) dtb__1047), ((v_mSteps (fuel - 1)) dtb__1048)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1049, dtb__1050, dtb__1051, dtb__1052) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__1049, dtb__1050, ((v_mSteps (fuel - 1)) dtb__1051), ((v_mStepsAlts (fuel - 1)) dtb__1052)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1053, dtb__1054, dtb__1055, dtb__1056, dtb__1057) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mSteps (fuel - 1)) dtb__1053), dtb__1054, ((v_mStepsAltM (fuel - 1)) dtb__1055), ((v_mStepsAltM (fuel - 1)) dtb__1056), ((v_mStepsAltM (fuel - 1)) dtb__1057)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1058) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mStepsList (fuel - 1)) dtb__1058)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1059, dtb__1060, dtb__1061, dtb__1062, dtb__1063) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1059, dtb__1060, dtb__1061, dtb__1062, ((v_mSteps (fuel - 1)) dtb__1063)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1064) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1065) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1066) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1067) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1068) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1069) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1070) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1071) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1947 "Vuna/Ir/Cps.vuna"
and v_mStepsList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__1072, dtb__1073) -> (Core.C_List__x58__x58_ (((v_mSteps (fuel - 1)) dtb__1072), ((v_mStepsList (fuel - 1)) dtb__1073)))
  | _ -> failwith "DT: impossible branch"
)))
# 1956 "Vuna/Ir/Cps.vuna"
and v_mStepsFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__1074, dtb__1075) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1074); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mSteps (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__1074)) }, ((v_mStepsFields (fuel - 1)) dtb__1075)))
  | _ -> failwith "DT: impossible branch"
)))
# 1965 "Vuna/Ir/Cps.vuna"
and v_mStepsAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__1076, dtb__1077) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__1076).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__1076).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mSteps (fuel - 1)) (dtb__1076).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mStepsAlts (fuel - 1)) dtb__1077)))
  | _ -> failwith "DT: impossible branch"
)))
# 1974 "Vuna/Ir/Cps.vuna"
and v_mStepsAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1078) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__1078).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__1078).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mSteps (fuel - 1)) (dtb__1078).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))
# 1984 "Vuna/Ir/Cps.vuna"
and v_foldAppMap = (fun (fuel : int) (acc : Vuna_dIr_dModel.t_Ir) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then acc else (match xs with
  | Core.C_List_Nil -> acc
  | Core.C_List__x58__x58_ (dtb__1079, dtb__1080) -> (((v_foldAppMap (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), acc, ((v_mSteps (fuel - 1)) dtb__1079)))) dtb__1080)
  | _ -> failwith "DT: impossible branch"
)))

# 1994 "Vuna/Ir/Cps.vuna"
let v_machineRunGlobal = "Base.Effect.Core.machineRun"

# 1999 "Vuna/Ir/Cps.vuna"
let v_machineSeedRoots = (Core.C_List__x58__x58_ (v_machineRunGlobal, (Core.C_List__x58__x58_ (v_runDetachedName, Core.C_List_Nil))))

# 2002 "Vuna/Ir/Cps.vuna"
let v_addDepOnce = (fun (d : string) (ds : string Core.t_List) -> (if ((v_memName d) ds) then ds else ((B_dData_dList.v_append ds) (Core.C_List__x58__x58_ (d, Core.C_List_Nil)))))

# 1671 "Vuna/Ir/Cps.vuna"
let v_mDef = (fun (handlers : string Core.t_List) (fuel : int) (d : Vuna_dIr_dModel.t_IrDef) -> (if (fuel <= 0) then d else (match d with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1081, dtb__1082, dtb__1083, dtb__1084, dtb__1085, dtb__1086, dtb__1087, dtb__1088) -> (let marked = ((v_memName dtb__1081) handlers) in (let h = (match ((v_mCleanupDef dtb__1081) dtb__1085) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1091) -> dtb__1091
  | B_dData_dMaybe.C_Maybe_Nothing -> (if marked then (((v_mHandlerFun dtb__1084) (fuel - 1)) dtb__1085) else dtb__1085)
  | _ -> failwith "DT: impossible branch"
) in (let ar2 = (if marked then ((v_lamRuntimeArity (dtb__1082 + 2)) h) else dtb__1082) in (let sigTy1 = (if (ar2 = dtb__1082) then dtb__1084 else B_dData_dMaybe.C_Maybe_Nothing) in (let b = ((v_mSyms (fuel - 1)) ((v_mHandlers (fuel - 1)) h)) in (let deps1 = (if ((Vuna_dIr_dAnalysis.v_irMentionsGlobal v_runDetachedName) b) then ((v_addDepOnce v_runDetachedName) dtb__1083) else dtb__1083) in (if (if (if (dtb__1081 = v_runPureName) then true else (dtb__1081 = v_runEffName)) then true else (dtb__1081 = v_runMainName)) then (match ((v_mTrampolineBody dtb__1081) b) with
  | B_dData_dResult.C_Result_Ok (dtb__1089) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1081, ar2, deps1, sigTy1, dtb__1089, dtb__1086, dtb__1087, dtb__1088))
  | B_dData_dResult.C_Result_Err (dtb__1090) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1081, ar2, deps1, sigTy1, b, dtb__1086, dtb__1087, dtb__1088))
  | _ -> failwith "DT: impossible branch"
) else (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1081, ar2, deps1, sigTy1, b, dtb__1086, dtb__1087, dtb__1088)))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 1697 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_mDefs = (fun (handlers : string Core.t_List) (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then ds else (match ds with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__1092, dtb__1093) -> (Core.C_List__x58__x58_ ((((v_mDef handlers) (fuel - 1)) dtb__1092), (((v_mDefs handlers) (fuel - 1)) dtb__1093)))
  | _ -> failwith "DT: impossible branch"
)))

# 2045 "Vuna/Ir/Cps.vuna"
let v_isMachineProtocolName = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1094) -> false
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__1095) -> true
  | _ -> failwith "DT: impossible branch"
))

# 2025 "Vuna/Ir/Cps.vuna"
let rec v_mentionsMachine = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1096, dtb__1097, dtb__1098, dtb__1099, dtb__1100) -> (v_mentionsMachine dtb__1100)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1101) -> (v_anyMachine dtb__1101)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1102, dtb__1103, dtb__1104, dtb__1105, dtb__1106) -> (if (v_mentionsMachine dtb__1102) then true else (if (v_anyMachineAltM dtb__1104) then true else (if (v_anyMachineAltM dtb__1105) then true else (v_anyMachineAltM dtb__1106))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1107, dtb__1108, dtb__1109, dtb__1110) -> (if (v_mentionsMachine dtb__1109) then true else (v_anyMachineAlts dtb__1110))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1111, dtb__1112, dtb__1113) -> (if (v_mentionsMachine dtb__1111) then true else (if (v_mentionsMachine dtb__1112) then true else (v_mentionsMachine dtb__1113)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1114, dtb__1115, dtb__1116) -> (if (v_mentionsMachine dtb__1115) then true else (v_mentionsMachine dtb__1116))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1117, dtb__1118, dtb__1119) -> (v_mentionsMachine dtb__1119)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1120, dtb__1121, dtb__1122) -> (if (v_mentionsMachine dtb__1121) then true else (v_mentionsMachine dtb__1122))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1123, dtb__1124, dtb__1125) -> (v_mentionsMachine dtb__1125)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1126, dtb__1127, dtb__1128, dtb__1129) -> (if (v_mentionsMachine dtb__1126) then true else (v_anyMachineFields dtb__1128))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1130, dtb__1131, dtb__1132, dtb__1133) -> (v_mentionsMachine dtb__1130)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1134, dtb__1135, dtb__1136, dtb__1137) -> (if (dtb__1134 = v_machineCtl) then true else (v_anyMachine dtb__1137))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1138, dtb__1139) -> (if (v_isMachineProtocolName dtb__1138) then true else (v_anyMachine dtb__1139))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1140) -> (v_isMachineProtocolName dtb__1140)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1141) -> (if (v_isCoreHandleCombinator dtb__1141) then true else (dtb__1141 = v_runThunkName))
  | _ -> false
))
# 2049 "Vuna/Ir/Cps.vuna"
and v_anyMachine = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1142, dtb__1143) -> (if (v_mentionsMachine dtb__1142) then true else (v_anyMachine dtb__1143))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 2053 "Vuna/Ir/Cps.vuna"
and v_anyMachineFields = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1144, dtb__1145) -> (match dtb__1144 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1146; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1147 } -> (if (v_mentionsMachine dtb__1147) then true else (v_anyMachineFields dtb__1145))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 2057 "Vuna/Ir/Cps.vuna"
and v_anyMachineAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1148, dtb__1149) -> (if (v_mentionsMachine (Vuna_dIr_dModel.v_irAltBodyOf dtb__1148)) then true else (v_anyMachineAlts dtb__1149))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 2061 "Vuna/Ir/Cps.vuna"
and v_anyMachineAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1150) -> (v_mentionsMachine (Vuna_dIr_dModel.v_irAltBodyOf dtb__1150))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 2018 "Vuna/Ir/Cps.vuna"
let rec v_usesMachineLoop = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1151, dtb__1152) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__1151) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_usesMachineLoop dtb__1152)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1153) -> (if (v_mentionsMachine dtb__1153) then true else (v_usesMachineLoop dtb__1152))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2065 "Vuna/Ir/Cps.vuna"
let v_mStepsDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1154, dtb__1155, dtb__1156, dtb__1157, dtb__1158, dtb__1159, dtb__1160, dtb__1161) -> (let body2 = ((v_mSteps (v_cpsFuelOfBody dtb__1158)) dtb__1158) in (let deps2 = (if ((Vuna_dIr_dAnalysis.v_irMentionsGlobal v_machineRunGlobal) body2) then ((v_addDepOnce v_machineRunGlobal) dtb__1156) else dtb__1156) in (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1154, dtb__1155, deps2, dtb__1157, body2, dtb__1159, dtb__1160, dtb__1161))))
  | _ -> failwith "DT: impossible branch"
))

# 2090 "Vuna/Ir/Cps.vuna"
let rec v_runMachineStages = (fun (mc0 : string B_dData_dMaybe.t_Maybe) mc1 (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1162, dtb__1163) -> (match dtb__1162 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1164; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1165 } -> (match ((Vuna_dIr_dPassTable.v_checkPassBefore dtb__1164) mc2) with
  | B_dData_dResult.C_Result_Err (dtb__1166) -> (B_dData_dResult.C_Result_Err (dtb__1166))
  | B_dData_dResult.C_Result_Ok (dtb__1167) -> (match ((Vuna_dIr_dPassTable.v_passSpan dtb__1164) (fun (_u : int) -> (dtb__1165 mc2))) with
  | B_dData_dResult.C_Result_Err (dtb__1168) -> (B_dData_dResult.C_Result_Err (dtb__1168))
  | B_dData_dResult.C_Result_Ok (dtb__1169) -> (match ((Vuna_dIr_dPassTable.v_checkPassAfter dtb__1164) dtb__1169) with
  | B_dData_dResult.C_Result_Err (dtb__1170) -> (B_dData_dResult.C_Result_Err (dtb__1170))
  | B_dData_dResult.C_Result_Ok (dtb__1171) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1172) -> (if (dtb__1172 = (dtb__1164).Vuna_dIr_dPassTable.f_PassSpec_psName) then (B_dData_dResult.C_Result_Ok (dtb__1169)) else (((v_runMachineStages mc0) dtb__1163) dtb__1169))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_runMachineStages mc0) dtb__1163) dtb__1169)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dResult.C_Result_Ok (mc2))
  | _ -> failwith "DT: impossible branch"
))

# 2110 "Vuna/Ir/Cps.vuna"
let v_passNameOf = (fun (spec : Vuna_dIr_dPassTable.t_PassSpec) -> (spec).Vuna_dIr_dPassTable.f_PassSpec_psName)

# 2124 "Vuna/Ir/Cps.vuna"
let v_effCaseToLetGroup = (fun (g : Vuna_dIr_dModel.t_IrGroup) -> { Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = (g).Vuna_dIr_dModel.f_IrGroup_irGroupIsRec; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = ((B_dData_dList.v_map Vuna_dIr_dSynthetic.v_effCaseToLetDef) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) })

# 2128 "Vuna/Ir/Cps.vuna"
let v_cpsUnit = (fun (u : Vuna_dIr_dModel.t_IrUnit) -> (match ((v_transformGroups (v_cpsFuelOfDefs ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups))) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) with
  | B_dData_dResult.C_Result_Err (dtb__1173) -> (B_dData_dResult.C_Result_Err (dtb__1173))
  | B_dData_dResult.C_Result_Ok (dtb__1174) -> (let groups2 = ((B_dData_dList.v_map v_effCaseToLetGroup) dtb__1174) in (B_dData_dResult.C_Result_Ok ({ Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = groups2; Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = (u).Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs; Vuna_dIr_dModel.f_IrUnit_irUnitEntry = (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry })))
  | _ -> failwith "DT: impossible branch"
))

# 2138 "Vuna/Ir/Cps.vuna"
let v_cpsDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((v_transformDefs (v_cpsFuelOfDefs defs)) defs))

# 2074 "Vuna/Ir/Cps.vuna"
let v_cpsMachineStages = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let handlerNames = ((v_collectHandleOpsDefs 100000) defs) in (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irCps; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (_u : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (v_cpsDefs defs)) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irMachineHandlers; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dResult.C_Result_Ok ((((v_mDefs handlerNames) (v_cpsFuelOfDefs ds)) ds)))) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irMachineMark; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dResult.C_Result_Ok (((B_dData_dList.v_map v_mMarkedDef) ds)))) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irMachineApply; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dResult.C_Result_Ok (((B_dData_dList.v_map v_mApplysDef) ds)))) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irMachineSteps; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dResult.C_Result_Ok (((B_dData_dList.v_map v_mStepsDef) ds)))) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irTailAnnotate; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (Vuna_dIr_dTailMark.v_annotateDefs ((B_dData_dList.v_map Vuna_dIr_dSynthetic.v_effCaseToLetDef) ds))) }, Core.C_List_Nil))))))))))))))

# 2107 "Vuna/Ir/Cps.vuna"
let v_cpsDefsMachine = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_runMachineStages B_dData_dMaybe.C_Maybe_Nothing) (v_cpsMachineStages defs)) defs))

# 2114 "Vuna/Ir/Cps.vuna"
let v_cpsMachineAfter = (fun (name : string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let stages = (v_cpsMachineStages defs) in (let names = ((B_dData_dList.v_map (fun (p : (Vuna_dIr_dPassTable.t_PassSpec, (Vuna_dIr_dModel.t_IrDef Core.t_List) -> Vuna_dIr_dModel.t_IrDef Core.t_List B_dData_dResult.t_Result) B_dData_dTuple.t_Tuple2) -> (v_passNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))))) stages) in (if ((v_memName name) names) then (((v_runMachineStages (B_dData_dMaybe.C_Maybe_Just (name))) stages) defs) else (B_dData_dResult.C_Result_Err (("unknown pass: " ^ name)))))))

# 1272 "Vuna/Ir/Cps.vuna"
let v_htArities = (fun (p : t_HandlerTables) -> (match p with
  | { f_HandlerTables_htArities = dtb__1175; f_HandlerTables_htSigs = dtb__1176 } -> dtb__1175
  | _ -> failwith "DT: impossible branch"
))

# 1273 "Vuna/Ir/Cps.vuna"
let v_htSigs = (fun (p : t_HandlerTables) -> (match p with
  | { f_HandlerTables_htArities = dtb__1177; f_HandlerTables_htSigs = dtb__1178 } -> dtb__1178
  | _ -> failwith "DT: impossible branch"
))
