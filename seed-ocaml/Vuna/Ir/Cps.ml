open Vuna_runtime
type t_HandlerTables = { f_HandlerTables_htArities : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List; f_HandlerTables_htSigs : (string, Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List }

# 38 "Vuna/Ir/Cps.vuna"
let v_irCpsPerformName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsPerform))

# 41 "Vuna/Ir/Cps.vuna"
let v_irCpsHandleName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsHandle))

# 44 "Vuna/Ir/Cps.vuna"
let v_irCpsSelfName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsSelf))

# 47 "Vuna/Ir/Cps.vuna"
let v_irMPerformName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMPerform))

# 50 "Vuna/Ir/Cps.vuna"
let v_irMHandleName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMHandle))

# 53 "Vuna/Ir/Cps.vuna"
let v_irMSelfName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf))

# 58 "Vuna/Ir/Cps.vuna"
let v_irMApplyName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMApply))

# 61 "Vuna/Ir/Cps.vuna"
let v_irMRunEffName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRunEff))

# 64 "Vuna/Ir/Cps.vuna"
let v_irMRunName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRun))

# 67 "Vuna/Ir/Cps.vuna"
let v_irMDoneName = (Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMDone))

# 71 "Vuna/Ir/Cps.vuna"
let v_irScopedTypeName = "Base.Effect.Core.Scoped"

# 74 "Vuna/Ir/Cps.vuna"
let v_irScopedMkCtor = "Base.Effect.Core.Scoped.MkScoped"

# 78 "Vuna/Ir/Cps.vuna"
let v_runThunkName = "Core.runThunk"

# 81 "Vuna/Ir/Cps.vuna"
let v_runPureName = "Core.runPure"

# 84 "Vuna/Ir/Cps.vuna"
let v_runEffName = "Core.runEff"

# 87 "Vuna/Ir/Cps.vuna"
let v_runMainName = "Core.runMain"

# 91 "Vuna/Ir/Cps.vuna"
let v_runDetachedName = "Base.Effect.Core.runDetached"

# 94 "Vuna/Ir/Cps.vuna"
let v_handleScopedName = "Base.Effect.Core.handleScoped"

# 99 "Vuna/Ir/Cps.vuna"
let v_cpsFuelBase = 64

# 102 "Vuna/Ir/Cps.vuna"
let v_cpsFuelOfBody = (fun (body : Vuna_dIr_dModel.t_Ir) -> (v_cpsFuelBase + (8 * (Vuna_dIr_dModel.v_irSize body))))

# 105 "Vuna/Ir/Cps.vuna"
let rec v_cpsDefsSize = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (1 + (v_cpsDefsSize dtb__1))
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> ((1 + (Vuna_dIr_dModel.v_irSize dtb__2)) + (v_cpsDefsSize dtb__1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vuna/Ir/Cps.vuna"
let v_cpsFuelOfDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (v_cpsFuelBase + (8 * (v_cpsDefsSize defs))))

# 118 "Vuna/Ir/Cps.vuna"
let v_binderEq = (fun (a : Vuna_dIr_dModel.t_IrBinder) (b : Vuna_dIr_dModel.t_IrBinder) -> ((Vuna_dIr_dModel.v_sameBinderId a) b))

# 121 "Vuna/Ir/Cps.vuna"
let rec v_memBinder = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__3, dtb__4) -> (if ((v_binderEq mc0) dtb__3) then true else ((v_memBinder mc0) dtb__4))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Ir/Cps.vuna"
let v_binderErased = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased)

# 129 "Vuna/Ir/Cps.vuna"
let v_runtimeBinders = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Core.v_not (v_binderErased b)))) bs))

# 135 "Vuna/Ir/Cps.vuna"
let v_cpsSynthId = (fun (kind : int) (fuel : int) (i : int) -> (0 - (((1 + (kind * 1000000000000000)) + (fuel * 1000000)) + i)))

# 138 "Vuna/Ir/Cps.vuna"
let v_cpsFixedId = (fun (n : int) -> (((v_cpsSynthId 9) 0) n))

# 141 "Vuna/Ir/Cps.vuna"
let v_mkBinderAt = (fun (id : int) (name : string) -> ((Vuna_dIr_dModel.v_mkIrBinder id) name))

# 144 "Vuna/Ir/Cps.vuna"
let v_freshV = (fun (fuel : int) -> ((v_mkBinderAt (((v_cpsSynthId 1) fuel) 0)) ("__cpsV" ^ (string_of_int fuel))))

# 147 "Vuna/Ir/Cps.vuna"
let v_freshK = (fun (fuel : int) -> ((v_mkBinderAt (((v_cpsSynthId 2) fuel) 0)) ("__cpsK" ^ (string_of_int fuel))))

# 150 "Vuna/Ir/Cps.vuna"
let v_freshU = (fun (fuel : int) -> ((v_mkBinderAt (((v_cpsSynthId 3) fuel) 0)) ("__cpsU" ^ (string_of_int fuel))))

# 153 "Vuna/Ir/Cps.vuna"
let v_freshA = (fun (fuel : int) (i : int) -> ((v_mkBinderAt (((v_cpsSynthId 4) fuel) i)) (String.concat "" ["__cpsA"; (string_of_int fuel); "_"; (string_of_int i)])))

# 157 "Vuna/Ir/Cps.vuna"
let rec v_applyAll = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__5, dtb__6) -> ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), mc0, dtb__5))) dtb__6)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vuna/Ir/Cps.vuna"
let rec v_flattenApp = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__7, dtb__8, dtb__9) -> (let p = (v_flattenApp dtb__8) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (Core.C_List__x58__x58_ (dtb__9, Core.C_List_Nil))) })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
))

# 206 "Vuna/Ir/Cps.vuna"
let v_isThunkCtor = (fun (family : string) (ctor : string) -> (if (if (family = Vuna_dIr_dModel.v_irEffTypeName) then (ctor = Vuna_dIr_dModel.v_irEffMkCtor) else false) then true else (if (family = v_irScopedTypeName) then (ctor = v_irScopedMkCtor) else false)))

# 211 "Vuna/Ir/Cps.vuna"
let v_isThunkAlt = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> (let nd_uscrut1 = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (match dtb__10 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__11; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__12 } -> ((v_isThunkCtor dtb__11) dtb__12)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 218 "Vuna/Ir/Cps.vuna"
let v_thunkBindersOfAlt = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> (if (v_isThunkAlt alt) then (v_runtimeBinders (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders) else Core.C_List_Nil))

# 169 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_mapDirect = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__13, dtb__14) -> (Core.C_List__x58__x58_ (((v_transformDirect (fuel - 1)) dtb__13), ((v_mapDirect (fuel - 1)) dtb__14)))
  | _ -> failwith "DT: impossible branch"
)))
# 178 "Vuna/Ir/Cps.vuna"
and v_mapAltDirect = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__15, dtb__16) -> (Core.C_List__x58__x58_ (((v_transformAltDirect (fuel - 1)) dtb__15), ((v_mapAltDirect (fuel - 1)) dtb__16)))
  | _ -> failwith "DT: impossible branch"
)))
# 187 "Vuna/Ir/Cps.vuna"
and v_mapAltCps = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (xs : Vuna_dIr_dModel.t_IrAlt Core.t_List) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__17, dtb__18) -> (Core.C_List__x58__x58_ (((((v_cpsAlt (fuel - 1)) env) dtb__17) k), ((((v_mapAltCps (fuel - 1)) env) dtb__18) k)))
  | _ -> failwith "DT: impossible branch"
)))
# 196 "Vuna/Ir/Cps.vuna"
and v_mapFieldsDirect = (fun (fuel : int) (xs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__19, dtb__20) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__19); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_transformDirect (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__19)) }, ((v_mapFieldsDirect (fuel - 1)) dtb__20)))
  | _ -> failwith "DT: impossible branch"
)))
# 233 "Vuna/Ir/Cps.vuna"
and v_cpsExpr = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (e : Vuna_dIr_dModel.t_Ir) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e))) else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__21, dtb__22, dtb__23) -> ((((v_cpsApp (fuel - 1)) env) e) k)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__24, dtb__25, dtb__26, dtb__27) -> (let v = (v_freshV fuel) in (let kCase = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCase (dtb__24, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrVar (v)), ((((v_mapAltCps (fuel - 1)) env) dtb__27) k))))) in ((((v_cpsExpr (fuel - 1)) env) dtb__26) kCase)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__28, dtb__29, dtb__30, dtb__31, dtb__32) -> (let v = (v_freshV fuel) in (let kCase = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrNatCase ((Vuna_dIr_dModel.C_Ir_IrVar (v)), dtb__29, ((((v_cpsAltMaybe (fuel - 1)) env) dtb__30) k), ((((v_cpsAltMaybe (fuel - 1)) env) dtb__31) k), ((((v_cpsAltMaybe (fuel - 1)) env) dtb__32) k))))) in ((((v_cpsExpr (fuel - 1)) env) dtb__28) kCase)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__33, dtb__34, dtb__35) -> (let v = (v_freshV fuel) in (let kIf = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrIf ((Vuna_dIr_dModel.C_Ir_IrVar (v)), ((((v_cpsExpr (fuel - 1)) env) dtb__34) k), ((((v_cpsExpr (fuel - 1)) env) dtb__35) k))))) in ((((v_cpsExpr (fuel - 1)) env) dtb__33) kIf)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__36, dtb__37, dtb__38) -> (let v = (v_freshV fuel) in (let kLet = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrLet (dtb__36, (Vuna_dIr_dModel.C_Ir_IrVar (v)), ((((v_cpsExpr (fuel - 1)) env) dtb__38) k))))) in ((((v_cpsExpr (fuel - 1)) env) dtb__37) kLet)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__39, dtb__40, dtb__41) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__39, dtb__40, ((((v_cpsExpr (fuel - 1)) env) dtb__41) k)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__42) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__43) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__44, dtb__45, dtb__46, dtb__47) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__48, dtb__49, dtb__50, dtb__51) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__52, dtb__53, dtb__54, dtb__55) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__56) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__57, dtb__58) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__59) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__60) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__61) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__62) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__63, dtb__64, dtb__65) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__66) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__67) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__68, dtb__69, dtb__70, dtb__71, dtb__72) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_transformDirect (fuel - 1)) e)))
  | _ -> failwith "DT: impossible branch"
)))
# 277 "Vuna/Ir/Cps.vuna"
and v_cpsAlt = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (alt : Vuna_dIr_dModel.t_IrAlt) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then alt else (let env1 = ((B_dData_dList.v_append (v_thunkBindersOfAlt alt)) env) in { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_cpsExpr (fuel - 1)) env1) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) k) })))
# 286 "Vuna/Ir/Cps.vuna"
and v_cpsAltMaybe = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (B_dData_dMaybe.C_Maybe_Just (((((v_cpsAlt (fuel - 1)) env) dtb__73) k)))
  | _ -> failwith "DT: impossible branch"
)))
# 296 "Vuna/Ir/Cps.vuna"
and v_cpsArgs = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (head : Vuna_dIr_dModel.t_Ir) (acc : Vuna_dIr_dModel.t_Ir Core.t_List) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_applyAll head) (B_dData_dList.v_reverse acc)))) else (match args with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_applyAll head) (B_dData_dList.v_reverse acc))))
  | Core.C_List__x58__x58_ (dtb__74, dtb__75) -> (let v = (v_freshV fuel) in ((((v_cpsExpr (fuel - 1)) env) dtb__74) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) dtb__75) head) (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (v)), acc))) k)))))
  | _ -> failwith "DT: impossible branch"
)))
# 309 "Vuna/Ir/Cps.vuna"
and v_cpsThunkCall = (fun (fuel : int) (head : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ((v_applyAll head) ((B_dData_dList.v_append args) (Core.C_List__x58__x58_ (k, Core.C_List_Nil)))) else ((v_applyAll ((v_transformDirect (fuel - 1)) head)) ((B_dData_dList.v_append ((v_mapDirect (fuel - 1)) args)) (Core.C_List__x58__x58_ (k, Core.C_List_Nil))))))
# 317 "Vuna/Ir/Cps.vuna"
and v_cpsApp = (fun (fuel : int) (env : Vuna_dIr_dModel.t_IrBinder Core.t_List) (e : Vuna_dIr_dModel.t_Ir) (k : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e)) else (let p = (v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let v = (v_freshV fuel) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__76) -> (if ((v_memBinder dtb__76) env) then ((((v_cpsThunkCall (fuel - 1)) head) args) k) else ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k)))))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__77) -> (if (dtb__77 = v_runThunkName) then ((((v_cpsThunkCall (fuel - 1)) head) args) k) else ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k)))))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__78) -> (let nd_uscrut9 = dtb__78 in (match nd_uscrut9 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__79) -> (match dtb__79 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> ((((v_cpsThunkCall (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrRt (v_irCpsSelfName))) args) k)
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId -> ((((v_cpsThunkCall (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrRt (v_irCpsHandleName))) args) k)
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> ((((v_cpsThunkCall (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrRt (v_irCpsPerformName))) args) k)
  | _ -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
)
  | _ -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__80, dtb__81, dtb__82, dtb__83) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__84, dtb__85, dtb__86, dtb__87) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__88, dtb__89, dtb__90, dtb__91) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__92, dtb__93) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__94, dtb__95, dtb__96) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__97) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__98) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__99) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__100) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__101, dtb__102, dtb__103) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__104, dtb__105, dtb__106) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__107, dtb__108, dtb__109) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__110) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__111, dtb__112, dtb__113) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__114, dtb__115, dtb__116, dtb__117) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__118, dtb__119, dtb__120, dtb__121, dtb__122) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__123) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__124, dtb__125, dtb__126, dtb__127, dtb__128) -> ((((v_cpsExpr (fuel - 1)) env) head) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_cpsArgs (fuel - 1)) env) args) (Vuna_dIr_dModel.C_Ir_IrVar (v))) Core.C_List_Nil) k))))
  | _ -> failwith "DT: impossible branch"
)))))))
# 358 "Vuna/Ir/Cps.vuna"
and v_transformDirect = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__129, dtb__130, dtb__131, dtb__132) -> (if ((v_isThunkCtor dtb__129) dtb__130) then (let nd_uscrut6 = dtb__132 in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__133, dtb__134) -> (match dtb__133 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__135, dtb__136, dtb__137) -> (match dtb__134 with
  | Core.C_List_Nil -> (let k = (v_freshK fuel) in (let body1 = ((((v_cpsExpr (fuel - 1)) Core.C_List_Nil) dtb__137) (Vuna_dIr_dModel.C_Ir_IrVar (k))) in (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__129, dtb__130, dtb__131, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__135) (Core.C_List__x58__x58_ (k, Core.C_List_Nil))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), body1)), Core.C_List_Nil))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__129, dtb__130, dtb__131, ((v_mapDirect (fuel - 1)) dtb__132)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__129, dtb__130, dtb__131, ((v_mapDirect (fuel - 1)) dtb__132)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__129, dtb__130, dtb__131, ((v_mapDirect (fuel - 1)) dtb__132)))
)) else (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__129, dtb__130, dtb__131, ((v_mapDirect (fuel - 1)) dtb__132))))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__138, dtb__139, dtb__140, dtb__141, dtb__142) -> (let u = (v_freshU fuel) in (let k = (v_freshK fuel) in (let argBs = ((B_dData_dList.v_map (fun (i : int) -> ((v_freshA fuel) i))) ((B_dData_dList.v_range 0) dtb__141)) in (let applied = ((v_applyAll ((v_transformDirect (fuel - 1)) dtb__142)) ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dIr_dModel.C_Ir_IrVar (_heta0)))) argBs)) in (let inner = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__138, dtb__139, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u, (Core.C_List__x58__x58_ (k, Core.C_List_Nil)))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrVar (k)), applied)))), Core.C_List_Nil)))) in (if (dtb__141 <= 0) then inner else (Vuna_dIr_dModel.C_Ir_IrLam (argBs, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), inner))))))))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__143, dtb__144, dtb__145, dtb__146) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_transformDirect (fuel - 1)) dtb__143), dtb__144, dtb__145, dtb__146))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__147, dtb__148, dtb__149, dtb__150) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_transformDirect (fuel - 1)) dtb__147), dtb__148, ((v_mapFieldsDirect (fuel - 1)) dtb__149), dtb__150))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__151, dtb__152) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__151, ((v_mapDirect (fuel - 1)) dtb__152)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__153, dtb__154, dtb__155) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__153, dtb__154, ((v_transformDirect (fuel - 1)) dtb__155)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__156, dtb__157, dtb__158) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__156, ((v_transformDirect (fuel - 1)) dtb__157), ((v_transformDirect (fuel - 1)) dtb__158)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__159, dtb__160, dtb__161) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__159, dtb__160, ((v_transformDirect (fuel - 1)) dtb__161)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__162, dtb__163, dtb__164) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__162, ((v_transformDirect (fuel - 1)) dtb__163), ((v_transformDirect (fuel - 1)) dtb__164)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__165) -> (Vuna_dIr_dModel.C_Ir_IrTail (((v_transformDirect (fuel - 1)) dtb__165)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__166, dtb__167, dtb__168) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_transformDirect (fuel - 1)) dtb__166), ((v_transformDirect (fuel - 1)) dtb__167), ((v_transformDirect (fuel - 1)) dtb__168)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__169, dtb__170, dtb__171, dtb__172) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__169, dtb__170, ((v_transformDirect (fuel - 1)) dtb__171), ((v_mapAltDirect (fuel - 1)) dtb__172)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__173, dtb__174, dtb__175, dtb__176, dtb__177) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_transformDirect (fuel - 1)) dtb__173), dtb__174, ((v_transformAltMaybe (fuel - 1)) dtb__175), ((v_transformAltMaybe (fuel - 1)) dtb__176), ((v_transformAltMaybe (fuel - 1)) dtb__177)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__178) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mapDirect (fuel - 1)) dtb__178)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__179) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__180) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__181) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__182) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__183) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__184) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__185) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 403 "Vuna/Ir/Cps.vuna"
and v_transformAltDirect = (fun (fuel : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> (if (fuel <= 0) then alt else { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_transformDirect (fuel - 1)) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
# 410 "Vuna/Ir/Cps.vuna"
and v_transformAltMaybe = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__186) -> (B_dData_dMaybe.C_Maybe_Just (((v_transformAltDirect (fuel - 1)) dtb__186)))
  | _ -> failwith "DT: impossible branch"
)))

# 222 "Vuna/Ir/Cps.vuna"
let v_identityCont = (let v = ((v_mkBinderAt (v_cpsFixedId 1)) "__cpsId") in (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrVar (v)))))

# 424 "Vuna/Ir/Cps.vuna"
let rec v_trampolineBody = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__187, dtb__188, dtb__189) -> (match dtb__188 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__190, dtb__191, dtb__192) -> (match dtb__191 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__193) -> (if (dtb__193 = v_runThunkName) then (B_dData_dResult.C_Result_Ok (((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__193))) (Core.C_List__x58__x58_ (dtb__192, (Core.C_List__x58__x58_ (dtb__189, (Core.C_List__x58__x58_ (v_identityCont, Core.C_List_Nil))))))))) else (B_dData_dResult.C_Result_Err (("CPS: unexpected trampoline shape: " ^ mc0))))
  | _ -> (B_dData_dResult.C_Result_Err (("CPS: unexpected trampoline shape: " ^ mc0)))
)
  | _ -> (B_dData_dResult.C_Result_Err (("CPS: unexpected trampoline shape: " ^ mc0)))
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__194, dtb__195, dtb__196) -> (match ((v_trampolineBody mc0) dtb__196) with
  | B_dData_dResult.C_Result_Err (dtb__197) -> (B_dData_dResult.C_Result_Err (dtb__197))
  | B_dData_dResult.C_Result_Ok (dtb__198) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrCast (dtb__194, dtb__195, dtb__198))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__199, dtb__200, dtb__201) -> (match ((v_trampolineBody mc0) dtb__201) with
  | B_dData_dResult.C_Result_Err (dtb__202) -> (B_dData_dResult.C_Result_Err (dtb__202))
  | B_dData_dResult.C_Result_Ok (dtb__203) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__199, dtb__200, dtb__203))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (B_dData_dResult.C_Result_Err (("CPS: unexpected trampoline shape: " ^ mc0)))
))

# 441 "Vuna/Ir/Cps.vuna"
let rec v_selfAlt = (fun (fuel : int) (alt : Vuna_dIr_dModel.t_IrAlt) (name : string) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (alt)) else (match (((v_selfBody (fuel - 1)) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) name) with
  | B_dData_dResult.C_Result_Err (dtb__204) -> (B_dData_dResult.C_Result_Err (dtb__204))
  | B_dData_dResult.C_Result_Ok (dtb__205) -> (B_dData_dResult.C_Result_Ok ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__205 }))
  | _ -> failwith "DT: impossible branch"
)))
# 450 "Vuna/Ir/Cps.vuna"
and v_selfAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) (name : string) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (alts)) else (match alts with
  | Core.C_List_Nil -> (B_dData_dResult.C_Result_Ok (Core.C_List_Nil))
  | Core.C_List__x58__x58_ (dtb__206, dtb__207) -> (match (((v_selfAlt (fuel - 1)) dtb__206) name) with
  | B_dData_dResult.C_Result_Err (dtb__208) -> (B_dData_dResult.C_Result_Err (dtb__208))
  | B_dData_dResult.C_Result_Ok (dtb__209) -> (match (((v_selfAlts (fuel - 1)) dtb__207) name) with
  | B_dData_dResult.C_Result_Err (dtb__210) -> (B_dData_dResult.C_Result_Err (dtb__210))
  | B_dData_dResult.C_Result_Ok (dtb__211) -> (B_dData_dResult.C_Result_Ok ((Core.C_List__x58__x58_ (dtb__209, dtb__211))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 465 "Vuna/Ir/Cps.vuna"
and v_selfBody = (fun (fuel : int) (body : Vuna_dIr_dModel.t_Ir) (name : string) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (body)) else (let nd_uscrut3 = body in (match nd_uscrut3 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__212, dtb__213, dtb__214, dtb__215, dtb__216) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__217) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__218, dtb__219, dtb__220, dtb__221, dtb__222) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__223, dtb__224, dtb__225) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__226) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__227, dtb__228, dtb__229) -> (match dtb__228 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__230) -> (let nd_uscrut8 = dtb__230 in (match nd_uscrut8 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__231) -> (match dtb__231 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> (B_dData_dResult.C_Result_Ok (((v_applyAll (Vuna_dIr_dModel.C_Ir_IrRt (v_irCpsSelfName))) (Core.C_List__x58__x58_ (dtb__229, (Core.C_List__x58__x58_ (v_identityCont, Core.C_List_Nil)))))))
  | _ -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
)
  | _ -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
))
  | _ -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__232, dtb__233, dtb__234) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__235) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__236) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__237) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__238) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__239, dtb__240) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__241) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__242, dtb__243, dtb__244, dtb__245) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__246, dtb__247, dtb__248, dtb__249) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__250, dtb__251, dtb__252, dtb__253) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__254) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__255) -> (B_dData_dResult.C_Result_Err (("CPS: unexpected handleScoped shape: " ^ name)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__256, dtb__257, dtb__258, dtb__259) -> (match (((v_selfAlts (fuel - 1)) dtb__259) name) with
  | B_dData_dResult.C_Result_Err (dtb__260) -> (B_dData_dResult.C_Result_Err (dtb__260))
  | B_dData_dResult.C_Result_Ok (dtb__261) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrCase (dtb__256, dtb__257, dtb__258, dtb__261))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__262, dtb__263, dtb__264) -> (match (((v_selfBody (fuel - 1)) dtb__264) name) with
  | B_dData_dResult.C_Result_Err (dtb__265) -> (B_dData_dResult.C_Result_Err (dtb__265))
  | B_dData_dResult.C_Result_Ok (dtb__266) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrCast (dtb__262, dtb__263, dtb__266))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__267, dtb__268, dtb__269) -> (match (((v_selfBody (fuel - 1)) dtb__269) name) with
  | B_dData_dResult.C_Result_Err (dtb__270) -> (B_dData_dResult.C_Result_Err (dtb__270))
  | B_dData_dResult.C_Result_Ok (dtb__271) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__267, dtb__268, dtb__271))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 506 "Vuna/Ir/Cps.vuna"
let v_transformDef = (fun (fuel : int) (d : Vuna_dIr_dModel.t_IrDef) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (d)) else (match d with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__272, dtb__273, dtb__274, dtb__275, dtb__276, dtb__277, dtb__278, dtb__279) -> (if (if (if (dtb__272 = v_runPureName) then true else (dtb__272 = v_runEffName)) then true else (dtb__272 = v_runMainName)) then (match ((v_trampolineBody dtb__272) dtb__276) with
  | B_dData_dResult.C_Result_Err (dtb__280) -> (B_dData_dResult.C_Result_Err (dtb__280))
  | B_dData_dResult.C_Result_Ok (dtb__281) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_IrDef_IrDef (dtb__272, dtb__273, dtb__274, dtb__275, dtb__281, dtb__277, dtb__278, dtb__279))))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__272 = v_handleScopedName) then (match (((v_selfBody (fuel - 1)) dtb__276) dtb__272) with
  | B_dData_dResult.C_Result_Err (dtb__282) -> (B_dData_dResult.C_Result_Err (dtb__282))
  | B_dData_dResult.C_Result_Ok (dtb__283) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_IrDef_IrDef (dtb__272, dtb__273, dtb__274, dtb__275, dtb__283, dtb__277, dtb__278, dtb__279))))
  | _ -> failwith "DT: impossible branch"
) else (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_IrDef_IrDef (dtb__272, dtb__273, dtb__274, dtb__275, ((v_transformDirect (fuel - 1)) dtb__276), dtb__277, dtb__278, dtb__279))))))
  | _ -> failwith "DT: impossible branch"
)))

# 524 "Vuna/Ir/Cps.vuna"
let rec v_transformDefs = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (xs)) else (match xs with
  | Core.C_List_Nil -> (B_dData_dResult.C_Result_Ok (Core.C_List_Nil))
  | Core.C_List__x58__x58_ (dtb__284, dtb__285) -> (match ((v_transformDef (fuel - 1)) dtb__284) with
  | B_dData_dResult.C_Result_Err (dtb__286) -> (B_dData_dResult.C_Result_Err (dtb__286))
  | B_dData_dResult.C_Result_Ok (dtb__287) -> (match ((v_transformDefs (fuel - 1)) dtb__285) with
  | B_dData_dResult.C_Result_Err (dtb__288) -> (B_dData_dResult.C_Result_Err (dtb__288))
  | B_dData_dResult.C_Result_Ok (dtb__289) -> (B_dData_dResult.C_Result_Ok ((Core.C_List__x58__x58_ (dtb__287, dtb__289))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 539 "Vuna/Ir/Cps.vuna"
let v_transformGroup = (fun (fuel : int) (g : Vuna_dIr_dModel.t_IrGroup) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (g)) else (match ((v_transformDefs (fuel - 1)) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) with
  | B_dData_dResult.C_Result_Err (dtb__290) -> (B_dData_dResult.C_Result_Err (dtb__290))
  | B_dData_dResult.C_Result_Ok (dtb__291) -> (B_dData_dResult.C_Result_Ok ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = (g).Vuna_dIr_dModel.f_IrGroup_irGroupIsRec; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = dtb__291 }))
  | _ -> failwith "DT: impossible branch"
)))

# 548 "Vuna/Ir/Cps.vuna"
let rec v_transformGroups = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_IrGroup Core.t_List) -> (if (fuel <= 0) then (B_dData_dResult.C_Result_Ok (xs)) else (match xs with
  | Core.C_List_Nil -> (B_dData_dResult.C_Result_Ok (Core.C_List_Nil))
  | Core.C_List__x58__x58_ (dtb__292, dtb__293) -> (match ((v_transformGroup (fuel - 1)) dtb__292) with
  | B_dData_dResult.C_Result_Err (dtb__294) -> (B_dData_dResult.C_Result_Err (dtb__294))
  | B_dData_dResult.C_Result_Ok (dtb__295) -> (match ((v_transformGroups (fuel - 1)) dtb__293) with
  | B_dData_dResult.C_Result_Err (dtb__296) -> (B_dData_dResult.C_Result_Err (dtb__296))
  | B_dData_dResult.C_Result_Ok (dtb__297) -> (B_dData_dResult.C_Result_Ok ((Core.C_List__x58__x58_ (dtb__295, dtb__297))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 566 "Vuna/Ir/Cps.vuna"
let v_mBNameText = (fun (mc0 : Vuna_dIr_dModel.t_IrBName) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrBName_IrBWild -> "wild"
  | Vuna_dIr_dModel.C_IrBName_IrBNat (dtb__298) -> ("nat" ^ (string_of_int dtb__298))
  | Vuna_dIr_dModel.C_IrBName_IrBArm (dtb__299) -> ("arm" ^ (string_of_int dtb__299))
  | Vuna_dIr_dModel.C_IrBName_IrBUser (dtb__300) -> dtb__300
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vuna/Ir/Cps.vuna"
let v_mIsOp = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (match (b).Vuna_dIr_dModel.f_IrBinder_irBinderName with
  | Vuna_dIr_dModel.C_IrBName_IrBUser (dtb__301) -> (dtb__301 = "@vuna@handle@o")
  | _ -> false
))

# 581 "Vuna/Ir/Cps.vuna"
let rec v_mResumeGo = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__302, dtb__303) -> (if (v_mIsOp dtb__302) then (match dtb__303 with
  | Core.C_List__x58__x58_ (dtb__304, dtb__305) -> (B_dData_dMaybe.C_Maybe_Just (dtb__304))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else (v_mResumeGo dtb__303))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 578 "Vuna/Ir/Cps.vuna"
let v_mResumption = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (v_mResumeGo (v_runtimeBinders bs)))

# 591 "Vuna/Ir/Cps.vuna"
let rec v_mEraseHead = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__306, dtb__307, dtb__308) -> (v_mEraseHead dtb__308)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__309, dtb__310, dtb__311) -> (match dtb__310 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__312) -> (let nd_uscrut5 = dtb__312 in (match nd_uscrut5 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__313) -> (match dtb__313 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (v_mEraseHead dtb__311)
  | _ -> mc0
)
  | _ -> mc0
))
  | _ -> mc0
)
  | _ -> mc0
))

# 601 "Vuna/Ir/Cps.vuna"
let rec v_mStripErase = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__314, dtb__315, dtb__316) -> (match dtb__315 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__317) -> (let nd_uscrut5 = dtb__317 in (match nd_uscrut5 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__318) -> (match dtb__318 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (v_mStripErase dtb__316)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (dtb__317)), dtb__316))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (dtb__317)), dtb__316))
))
  | _ -> mc0
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__319, dtb__320, dtb__321) -> (v_mStripErase dtb__321)
  | _ -> mc0
))

# 612 "Vuna/Ir/Cps.vuna"
let v_mIsResumeAppGo = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__322, dtb__323, dtb__324) -> (let p = (v_flattenApp mc1) in (match (v_mEraseHead (B_dData_dTuple_dOps.v_firstOf p)) with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__325) -> ((v_mBNameText (dtb__325).Vuna_dIr_dModel.f_IrBinder_irBinderName) = (v_mBNameText (mc0).Vuna_dIr_dModel.f_IrBinder_irBinderName))
  | _ -> (match (B_dData_dTuple_dOps.v_secondOf p) with
  | Core.C_List__x58__x58_ (dtb__326, dtb__327) -> (match (v_mEraseHead dtb__326) with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__328) -> ((v_mBNameText (dtb__328).Vuna_dIr_dModel.f_IrBinder_irBinderName) = (v_mBNameText (mc0).Vuna_dIr_dModel.f_IrBinder_irBinderName))
  | _ -> false
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
))
  | _ -> false
))

# 609 "Vuna/Ir/Cps.vuna"
let v_mIsResumeApp = (fun (r : Vuna_dIr_dModel.t_IrBinder) (e0 : Vuna_dIr_dModel.t_Ir) -> ((v_mIsResumeAppGo r) (v_mStripErase e0)))

# 656 "Vuna/Ir/Cps.vuna"
let v_mIsVarOf = (fun (r : Vuna_dIr_dModel.t_IrBinder) (x : Vuna_dIr_dModel.t_Ir) -> (match (v_mEraseHead x) with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__329) -> ((v_mBNameText (dtb__329).Vuna_dIr_dModel.f_IrBinder_irBinderName) = (v_mBNameText (r).Vuna_dIr_dModel.f_IrBinder_irBinderName))
  | _ -> false
))

# 630 "Vuna/Ir/Cps.vuna"
let v_mResumeSplit = (fun (r : Vuna_dIr_dModel.t_IrBinder) (e0 : Vuna_dIr_dModel.t_Ir) -> (let e = (v_mStripErase e0) in (let p = (v_flattenApp e) in (let h = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut6 = h in (match nd_uscrut6 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__330) -> (match dtb__330 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__331) -> (match dtb__331 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (match args with
  | Core.C_List__x58__x58_ (dtb__332, dtb__333) -> (if ((v_mIsVarOf r) dtb__332) then (match dtb__333 with
  | Core.C_List__x58__x58_ (dtb__334, dtb__335) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyAll h) (Core.C_List__x58__x58_ (dtb__332, (Core.C_List__x58__x58_ (dtb__334, Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__335 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (if ((v_mIsVarOf r) h) then (match args with
  | Core.C_List__x58__x58_ (dtb__336, dtb__337) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyAll h) (Core.C_List__x58__x58_ (dtb__336, Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__337 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if ((v_mIsVarOf r) h) then (match args with
  | Core.C_List__x58__x58_ (dtb__338, dtb__339) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyAll h) (Core.C_List__x58__x58_ (dtb__338, Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__339 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if ((v_mIsVarOf r) h) then (match args with
  | Core.C_List__x58__x58_ (dtb__340, dtb__341) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_applyAll h) (Core.C_List__x58__x58_ (dtb__340, Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__341 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
)))))))

# 662 "Vuna/Ir/Cps.vuna"
let v_mFreshV = (fun (n : int) -> ((v_mkBinderAt (((v_cpsSynthId 5) n) 0)) ("__mchV" ^ (string_of_int n))))

# 665 "Vuna/Ir/Cps.vuna"
let v_mFreshK = (fun (n : int) -> ((v_mkBinderAt (((v_cpsSynthId 6) n) 0)) ("__mchK" ^ (string_of_int n))))

# 669 "Vuna/Ir/Cps.vuna"
let v_mFreshTailK = (fun (n : int) -> ((v_mkBinderAt (((v_cpsSynthId 7) n) 0)) ("__mchTK" ^ (string_of_int n))))

# 672 "Vuna/Ir/Cps.vuna"
let v_mFreshR = (fun (n : int) -> ((v_mkBinderAt (((v_cpsSynthId 8) n) 0)) ("__mchR" ^ (string_of_int n))))

# 677 "Vuna/Ir/Cps.vuna"
let v_isEffResultTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__342) -> (match dtb__342 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__343, dtb__344) -> (dtb__343 = Vuna_dIr_dModel.v_irEffTypeName)
  | _ -> false
)
  | _ -> false
))

# 681 "Vuna/Ir/Cps.vuna"
let v_isEffContLambda = v_isEffResultTy

# 685 "Vuna/Ir/Cps.vuna"
let v_isEffThunkBody = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__345, dtb__346, dtb__347, dtb__348) -> (match dtb__348 with
  | Core.C_List__x58__x58_ (dtb__349, dtb__350) -> (match dtb__349 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__351, dtb__352, dtb__353) -> (match dtb__350 with
  | Core.C_List_Nil -> (if (dtb__345 = Vuna_dIr_dModel.v_irEffTypeName) then (dtb__346 = Vuna_dIr_dModel.v_irEffMkCtor) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 690 "Vuna/Ir/Cps.vuna"
let v_mRunEffTerm = (fun (eff : Vuna_dIr_dModel.t_Ir) (k : Vuna_dIr_dModel.t_Ir) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (v_irMRunEffName, (Core.C_List__x58__x58_ (eff, (Core.C_List__x58__x58_ (k, Core.C_List_Nil)))))))

# 693 "Vuna/Ir/Cps.vuna"
let v_mNoResumption = ((v_mkBinderAt (v_cpsFixedId 3)) "@vuna@noresume")

# 773 "Vuna/Ir/Cps.vuna"
let v_isTailCont = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__354) -> ((B_dData_dString.v_startsWith "__mchTK") (v_mBNameText (dtb__354).Vuna_dIr_dModel.f_IrBinder_irBinderName))
  | _ -> false
))

# 698 "Vuna/Ir/Cps.vuna"
let rec v_mEffContLambda = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (rt : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (body : Vuna_dIr_dModel.t_Ir) -> (let kd = (v_mFreshK fuel) in (let u = ((v_mkBinderAt (v_cpsFixedId 4)) "__mEffU") in (let v = (v_mFreshV fuel) in (Vuna_dIr_dModel.C_Ir_IrLam (bs, rt, (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u, (Core.C_List__x58__x58_ (kd, Core.C_List_Nil)))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((v_mCps (fuel - 1)) r) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mRunEffTerm (Vuna_dIr_dModel.C_Ir_IrVar (v))) (Vuna_dIr_dModel.C_Ir_IrVar (kd)))))) body))), Core.C_List_Nil))))))))))
# 709 "Vuna/Ir/Cps.vuna"
and v_mCpsAlts = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (k : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__355, dtb__356) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__355).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__355).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_mCps (fuel - 1)) r) k) (dtb__355).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((((v_mCpsAlts (fuel - 1)) r) k) dtb__356)))
  | _ -> failwith "DT: impossible branch"
)))
# 718 "Vuna/Ir/Cps.vuna"
and v_mCpsAltM = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (k : Vuna_dIr_dModel.t_Ir) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__357) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__357).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__357).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_mCps (fuel - 1)) r) k) (dtb__357).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))
# 729 "Vuna/Ir/Cps.vuna"
and v_mCpsArgs = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (k : Vuna_dIr_dModel.t_Ir) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (acc : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, (Vuna_dIr_dModel.C_Ir_IrRtApp (sym, ((B_dData_dList.v_append (B_dData_dList.v_reverse acc)) args))))) else (match args with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, (Vuna_dIr_dModel.C_Ir_IrRtApp (sym, (B_dData_dList.v_reverse acc)))))
  | Core.C_List__x58__x58_ (dtb__358, dtb__359) -> (let v = (v_mFreshV fuel) in ((((v_mCps (fuel - 1)) r) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_mCpsArgs (fuel - 1)) r) k) sym) dtb__359) (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (v)), acc)))))) dtb__358))
  | _ -> failwith "DT: impossible branch"
)))
# 744 "Vuna/Ir/Cps.vuna"
and v_mCpsApply = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (k : Vuna_dIr_dModel.t_Ir) (parts : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (match parts with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, (Vuna_dIr_dModel.C_Ir_IrGlobal ("?"))))
  | Core.C_List__x58__x58_ (dtb__360, dtb__361) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_applyAll dtb__360) dtb__361)))
  | _ -> failwith "DT: impossible branch"
) else (let nd_uscrut4 = parts in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__362, dtb__363) -> (match dtb__363 with
  | Core.C_List_Nil -> ((((v_mCps (fuel - 1)) r) k) dtb__362)
  | _ -> (let v = (v_mFreshV fuel) in ((((v_mCps (fuel - 1)) r) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_mCpsApplyArgs (fuel - 1)) r) k) dtb__363) Core.C_List_Nil) v)))) dtb__362))
)
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, (Vuna_dIr_dModel.C_Ir_IrGlobal ("?"))))
  | _ -> failwith "DT: impossible branch"
))))
# 760 "Vuna/Ir/Cps.vuna"
and v_mCpsApplyArgs = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (k : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (acc : Vuna_dIr_dModel.t_Ir Core.t_List) (headV : Vuna_dIr_dModel.t_IrBinder) -> (if (fuel <= 0) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrVar (headV))) ((B_dData_dList.v_append (B_dData_dList.v_reverse acc)) args)))) else (match args with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrVar (headV))) (B_dData_dList.v_reverse acc))))
  | Core.C_List__x58__x58_ (dtb__364, dtb__365) -> (let v = (v_mFreshV fuel) in ((((v_mCps (fuel - 1)) r) (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((((((v_mCpsApplyArgs (fuel - 1)) r) k) dtb__365) (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (v)), acc))) headV)))) dtb__364))
  | _ -> failwith "DT: impossible branch"
)))
# 777 "Vuna/Ir/Cps.vuna"
and v_mCps = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (k : Vuna_dIr_dModel.t_Ir) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e)) else (if ((v_mIsResumeApp r) e) then (if (v_isTailCont k) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), e, (Vuna_dIr_dModel.C_Ir_IrCtor ("Base.Effect.Core.Rest", "Base.Effect.Core.Rest.MkRestTail", B_dData_dMaybe.C_Maybe_Nothing, Core.C_List_Nil)))) else (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), e, (Vuna_dIr_dModel.C_Ir_IrCtor ("Base.Effect.Core.Rest", "Base.Effect.Core.Rest.MkRestCont", B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ (k, Core.C_List_Nil))))))) else (match e with
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__366, dtb__367, dtb__368) -> (let v = (v_mFreshV fuel) in (let cont = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrLet (dtb__366, (Vuna_dIr_dModel.C_Ir_IrVar (v)), ((((v_mCps (fuel - 1)) r) k) dtb__368))))) in ((((v_mCps (fuel - 1)) r) cont) dtb__367)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__369, dtb__370, dtb__371, dtb__372) -> (let v = (v_mFreshV fuel) in (let cont = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCase (dtb__369, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrVar (v)), ((((v_mCpsAlts (fuel - 2)) r) k) dtb__372))))) in ((((v_mCps (fuel - 1)) r) cont) dtb__371)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__373, dtb__374, dtb__375) -> (let v = (v_mFreshV fuel) in (let cont = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrIf ((Vuna_dIr_dModel.C_Ir_IrVar (v)), ((((v_mCps (fuel - 2)) r) k) dtb__374), ((((v_mCps (fuel - 2)) r) k) dtb__375))))) in ((((v_mCps (fuel - 1)) r) cont) dtb__373)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__376, dtb__377, dtb__378, dtb__379, dtb__380) -> (let v = (v_mFreshV fuel) in (let cont = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrNatCase ((Vuna_dIr_dModel.C_Ir_IrVar (v)), dtb__377, ((((v_mCpsAltM (fuel - 2)) r) k) dtb__378), ((((v_mCpsAltM (fuel - 2)) r) k) dtb__379), ((((v_mCpsAltM (fuel - 2)) r) k) dtb__380))))) in ((((v_mCps (fuel - 1)) r) cont) dtb__376)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__381, dtb__382, dtb__383) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__381, dtb__382, ((((v_mCps (fuel - 1)) r) k) dtb__383)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__384, dtb__385) -> ((((((v_mCpsArgs (fuel - 1)) r) k) dtb__384) dtb__385) Core.C_List_Nil)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__386, dtb__387, dtb__388) -> (if (v_isEffContLambda dtb__387) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, (((((v_mEffContLambda (fuel - 1)) r) dtb__386) dtb__387) dtb__388))) else (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__389, dtb__390, dtb__391) -> (let p = (v_flattenApp e) in ((((v_mCpsApply (fuel - 1)) r) k) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), Core.C_List_Nil))) (B_dData_dTuple_dOps.v_secondOf p))))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__392) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__393) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__394, dtb__395, dtb__396, dtb__397) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__398, dtb__399, dtb__400, dtb__401) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__402, dtb__403, dtb__404, dtb__405) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__406) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__407) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__408) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__409) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__410) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__411) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__412) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__413, dtb__414, dtb__415, dtb__416, dtb__417) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), k, e))
  | _ -> failwith "DT: impossible branch"
))))

# 843 "Vuna/Ir/Cps.vuna"
let rec v_splitClauseParams = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__418, dtb__419) -> (if (v_binderErased dtb__418) then (((v_splitClauseParams mc0) (Core.C_List__x58__x58_ (dtb__418, mc1))) dtb__419) else (if (mc0 <= 0) then (((v_splitClauseParams 1) (Core.C_List__x58__x58_ (dtb__418, mc1))) dtb__419) else (let prefix = (B_dData_dList.v_reverse (Core.C_List__x58__x58_ (dtb__418, mc1))) in (let answerParams = (v_runtimeBinders dtb__419) in (let erasedTail = ((B_dData_dList.v_filter (fun (x : Vuna_dIr_dModel.t_IrBinder) -> (v_binderErased x))) dtb__419) in (match answerParams with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append prefix) dtb__419); B_dData_dTuple.f_Tuple3_t3_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__418 }))
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append prefix) erasedTail); B_dData_dTuple.f_Tuple3_t3_u1 = answerParams; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__418 }))
))))))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 863 "Vuna/Ir/Cps.vuna"
let rec v_mDetachedExpr = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (let nd_uscrut4 = ((v_mResumeSplit r) e) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match e with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__420, dtb__421, dtb__422, dtb__423) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__420, dtb__421, dtb__422, ((((v_mDetList (fuel - 1)) r) kd) dtb__423)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__424, dtb__425, dtb__426, dtb__427) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__424), dtb__425, dtb__426, dtb__427))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__428, dtb__429, dtb__430, dtb__431) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__428), dtb__429, ((((v_mDetFields (fuel - 1)) r) kd) dtb__430), dtb__431))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__432, dtb__433) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__432, ((((v_mDetList (fuel - 1)) r) kd) dtb__433)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__434, dtb__435, dtb__436) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__434, dtb__435, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__436)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__437, dtb__438, dtb__439) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__437, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__438), ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__439)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__440, dtb__441, dtb__442) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__440, dtb__441, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__442)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__443, dtb__444, dtb__445) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__443, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__444), ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__445)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__446) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__446)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__447, dtb__448, dtb__449) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__447), ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__448), ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__449)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__450, dtb__451, dtb__452, dtb__453) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__450, dtb__451, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__452), ((((v_mDetAlts (fuel - 1)) r) kd) dtb__453)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__454, dtb__455, dtb__456, dtb__457, dtb__458) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__454), dtb__455, ((((v_mDetAltM (fuel - 1)) r) kd) dtb__456), ((((v_mDetAltM (fuel - 1)) r) kd) dtb__457), ((((v_mDetAltM (fuel - 1)) r) kd) dtb__458)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__459) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((((v_mDetList (fuel - 1)) r) kd) dtb__459)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__460, dtb__461, dtb__462, dtb__463, dtb__464) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__460, dtb__461, dtb__462, dtb__463, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__464)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__465) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__466) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__467) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__468) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__469) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__470) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__471) -> e
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__472) -> (match dtb__472 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__473; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__474 } -> (match dtb__474 with
  | Core.C_List_Nil -> e
  | _ -> (let rv = (v_mFreshV fuel) in (let answerCont = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (rv, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), kd, ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrVar (rv))) dtb__474))))) in (let rest = (Vuna_dIr_dModel.C_Ir_IrCtor ("Base.Effect.Core.Rest", "Base.Effect.Core.Rest.MkRestCont", B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ (answerCont, Core.C_List_Nil)))) in (let resumed = (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), dtb__473, rest)) in (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrGlobal (v_runDetachedName)), resumed))))))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 903 "Vuna/Ir/Cps.vuna"
and v_mDetList = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__475, dtb__476) -> (Core.C_List__x58__x58_ (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__475), ((((v_mDetList (fuel - 1)) r) kd) dtb__476)))
  | _ -> failwith "DT: impossible branch"
)))
# 912 "Vuna/Ir/Cps.vuna"
and v_mDetFields = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__477, dtb__478) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__477); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_mDetachedExpr (fuel - 1)) r) kd) (B_dData_dTuple_dOps.v_secondOf dtb__477)) }, ((((v_mDetFields (fuel - 1)) r) kd) dtb__478)))
  | _ -> failwith "DT: impossible branch"
)))
# 921 "Vuna/Ir/Cps.vuna"
and v_mDetAlts = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__479, dtb__480) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__479).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__479).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_mDetachedExpr (fuel - 1)) r) kd) (dtb__479).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((((v_mDetAlts (fuel - 1)) r) kd) dtb__480)))
  | _ -> failwith "DT: impossible branch"
)))
# 930 "Vuna/Ir/Cps.vuna"
and v_mDetAltM = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__481) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__481).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__481).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_mDetachedExpr (fuel - 1)) r) kd) (dtb__481).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1003 "Vuna/Ir/Cps.vuna"
let v_mSym = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__482) -> (match dtb__482 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsSelf -> v_irMSelfName
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsHandle -> v_irMHandleName
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsPerform -> v_irMPerformName
  | _ -> mc0
)
  | _ -> mc0
))

# 1009 "Vuna/Ir/Cps.vuna"
let rec v_mSyms = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__483) -> (Vuna_dIr_dModel.C_Ir_IrRt ((v_mSym dtb__483)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__484, dtb__485) -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((v_mSym dtb__484), ((v_mListS (fuel - 1)) dtb__485)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__486, dtb__487, dtb__488, dtb__489) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__486, dtb__487, B_dData_dMaybe.C_Maybe_Nothing, ((v_mListS (fuel - 1)) dtb__489)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__490, dtb__491, dtb__492, dtb__493) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mSyms (fuel - 1)) dtb__490), dtb__491, dtb__492, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__494, dtb__495, dtb__496, dtb__497) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mSyms (fuel - 1)) dtb__494), dtb__495, ((v_mFieldsS (fuel - 1)) dtb__496), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__498, dtb__499, dtb__500) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__498, dtb__499, ((v_mSyms (fuel - 1)) dtb__500)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__501, dtb__502, dtb__503) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__501, ((v_mSyms (fuel - 1)) dtb__502), ((v_mSyms (fuel - 1)) dtb__503)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__504, dtb__505, dtb__506) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__504, dtb__505, ((v_mSyms (fuel - 1)) dtb__506)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__507, dtb__508, dtb__509) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mSyms (fuel - 1)) dtb__508), ((v_mSyms (fuel - 1)) dtb__509)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__510, dtb__511, dtb__512) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mSyms (fuel - 1)) dtb__510), ((v_mSyms (fuel - 1)) dtb__511), ((v_mSyms (fuel - 1)) dtb__512)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__513, dtb__514, dtb__515, dtb__516) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__513, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mSyms (fuel - 1)) dtb__515), ((v_mSymsAltsM (fuel - 1)) dtb__516)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__517, dtb__518, dtb__519, dtb__520, dtb__521) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mSyms (fuel - 1)) dtb__517), dtb__518, ((v_mSymsAltMM (fuel - 1)) dtb__519), ((v_mSymsAltMM (fuel - 1)) dtb__520), ((v_mSymsAltMM (fuel - 1)) dtb__521)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__522) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mListS (fuel - 1)) dtb__522)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__523, dtb__524, dtb__525, dtb__526, dtb__527) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__523, dtb__524, dtb__525, dtb__526, ((v_mSyms (fuel - 1)) dtb__527)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__528) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__529) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__530) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__531) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__532) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__533) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__534) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1037 "Vuna/Ir/Cps.vuna"
and v_mListS = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__535, dtb__536) -> (Core.C_List__x58__x58_ (((v_mSyms (fuel - 1)) dtb__535), ((v_mListS (fuel - 1)) dtb__536)))
  | _ -> failwith "DT: impossible branch"
)))
# 1046 "Vuna/Ir/Cps.vuna"
and v_mFieldsS = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__537, dtb__538) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__537); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mSyms (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__537)) }, ((v_mFieldsS (fuel - 1)) dtb__538)))
  | _ -> failwith "DT: impossible branch"
)))
# 1055 "Vuna/Ir/Cps.vuna"
and v_mSymsAltsM = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__539, dtb__540) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__539).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__539).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mSyms (fuel - 1)) (dtb__539).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mSymsAltsM (fuel - 1)) dtb__540)))
  | _ -> failwith "DT: impossible branch"
)))
# 1064 "Vuna/Ir/Cps.vuna"
and v_mSymsAltMM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__541) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__541).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__541).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mSyms (fuel - 1)) (dtb__541).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1073 "Vuna/Ir/Cps.vuna"
let v_mDoneCont = (let v = ((v_mkBinderAt (v_cpsFixedId 5)) "__mDoneV") in (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (v_irMDoneName)), (Vuna_dIr_dModel.C_Ir_IrVar (v)))))))

# 1082 "Vuna/Ir/Cps.vuna"
let rec v_mTrampolineBody = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__542, dtb__543, dtb__544) -> (match dtb__543 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__545, dtb__546, dtb__547) -> (match dtb__546 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__548, dtb__549, dtb__550) -> (match dtb__549 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__551) -> (if (dtb__551 = v_runThunkName) then (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (v_irMRunName)), ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__551))) (Core.C_List__x58__x58_ (dtb__550, (Core.C_List__x58__x58_ (dtb__547, (Core.C_List__x58__x58_ (v_mDoneCont, Core.C_List_Nil))))))))))) else (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0))))
  | _ -> (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0)))
)
  | _ -> (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0)))
)
  | _ -> (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0)))
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__552, dtb__553, dtb__554) -> (match ((v_mTrampolineBody mc0) dtb__554) with
  | B_dData_dResult.C_Result_Err (dtb__555) -> (B_dData_dResult.C_Result_Err (dtb__555))
  | B_dData_dResult.C_Result_Ok (dtb__556) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrCast (dtb__552, dtb__553, dtb__556))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__557, dtb__558, dtb__559) -> (match ((v_mTrampolineBody mc0) dtb__559) with
  | B_dData_dResult.C_Result_Err (dtb__560) -> (B_dData_dResult.C_Result_Err (dtb__560))
  | B_dData_dResult.C_Result_Ok (dtb__561) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__557, dtb__558, dtb__561))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0)))
))

# 1105 "Vuna/Ir/Cps.vuna"
let v_mBodyOf = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__562) -> dtb__562
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrInt (0))
  | _ -> failwith "DT: impossible branch"
))

# 1115 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_defArities = (fun (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match ds with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__563, dtb__564) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName dtb__563); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dIr_dModel.v_irDefArity dtb__563) }, ((v_defArities (fuel - 1)) dtb__564)))
  | _ -> failwith "DT: impossible branch"
)))

# 1124 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_defSigs = (fun (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match ds with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__565, dtb__566) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName dtb__565); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dIr_dModel.v_irDefTy dtb__565) }, ((v_defSigs (fuel - 1)) dtb__566)))
  | _ -> failwith "DT: impossible branch"
)))

# 1133 "Vuna/Ir/Cps.vuna"
let v_handlerTables = (fun (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> { f_HandlerTables_htArities = ((v_defArities fuel) ds); f_HandlerTables_htSigs = ((v_defSigs fuel) ds) })

# 1136 "Vuna/Ir/Cps.vuna"
let rec v_arityOf = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__567, dtb__568) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__567) = mc1) then (B_dData_dTuple_dOps.v_secondOf dtb__567) else ((v_arityOf dtb__568) mc1))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1140 "Vuna/Ir/Cps.vuna"
let rec v_sigOf = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__569, dtb__570) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__569) = mc1) then (B_dData_dTuple_dOps.v_secondOf dtb__569) else ((v_sigOf dtb__570) mc1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1144 "Vuna/Ir/Cps.vuna"
let rec v_funArity = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__571, dtb__572) -> (1 + (v_funArity dtb__572))
  | _ -> 0
))

# 1148 "Vuna/Ir/Cps.vuna"
let rec v_funResult = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__573, dtb__574) -> (v_funResult dtb__574)
  | _ -> mc0
))

# 1152 "Vuna/Ir/Cps.vuna"
let v_isFunTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__575, dtb__576) -> true
  | _ -> false
))

# 1159 "Vuna/Ir/Cps.vuna"
let v_isClauseTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__577, dtb__578) -> (match dtb__578 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__579, dtb__580) -> (v_isFunTy dtb__579)
  | _ -> false
)
  | _ -> false
))

# 1168 "Vuna/Ir/Cps.vuna"
let rec v_hasClauseParam = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__581, dtb__582) -> (if (v_isClauseTy dtb__581) then true else (v_hasClauseParam dtb__582))
  | _ -> false
))

# 1164 "Vuna/Ir/Cps.vuna"
let v_isHandlerCombinatorTy = (fun (ty : Vuna_dIr_dModel.t_IrTy) -> (if (if ((v_funArity ty) >= 2) then (v_isEffResultTy (B_dData_dMaybe.C_Maybe_Just ((v_funResult ty)))) else false) then (v_hasClauseParam ty) else false))

# 1174 "Vuna/Ir/Cps.vuna"
let v_isCoreHandleCombinator = (fun (n : string) -> (if (if (if (if (if (if (if (if (if (n = "Base.Effect.Core.handleCore") then true else (n = "Base.Effect.Core.handleCoreAt")) then true else (n = "Base.Effect.Core.handleCoreLin")) then true else (n = "Base.Effect.Core.handleWith")) then true else (n = "Base.Effect.Core.handleWithAt")) then true else (n = "Core.handleCoreId")) then true else (n = "Core.handleCoreAtId")) then true else (n = "Base.Effect.Core.handleCoreLinId")) then true else (n = "Base.Effect.Core.handleWithId")) then true else (n = "Base.Effect.Core.handleWithAtId")))

# 1194 "Vuna/Ir/Cps.vuna"
let v_isHandleCombinator = (fun (t : t_HandlerTables) (n : string) -> (match ((v_sigOf (t).f_HandlerTables_htSigs) n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__583) -> (if ((v_funArity dtb__583) = 0) then (v_isCoreHandleCombinator n) else (if (v_isHandlerCombinatorTy dtb__583) then true else (v_isCoreHandleCombinator n)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_isCoreHandleCombinator n)
  | _ -> failwith "DT: impossible branch"
))

# 1204 "Vuna/Ir/Cps.vuna"
let v_clauseArityOf = (fun (t : t_HandlerTables) (n : string) -> (match ((v_sigOf (t).f_HandlerTables_htSigs) n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__584) -> (if ((v_funArity dtb__584) > 0) then (v_funArity dtb__584) else ((v_arityOf (t).f_HandlerTables_htArities) n))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_arityOf (t).f_HandlerTables_htArities) n)
  | _ -> failwith "DT: impossible branch"
))

# 1210 "Vuna/Ir/Cps.vuna"
let v_isClauseGlobal = (fun (t : t_HandlerTables) (n : string) -> (match ((v_sigOf (t).f_HandlerTables_htSigs) n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__585) -> (if ((v_funArity dtb__585) > 0) then (v_isClauseTy dtb__585) else (((v_arityOf (t).f_HandlerTables_htArities) n) >= 2))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_arityOf (t).f_HandlerTables_htArities) n) >= 2)
  | _ -> failwith "DT: impossible branch"
))

# 1233 "Vuna/Ir/Cps.vuna"
let rec v_lenOf = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__586, dtb__587) -> (1 + (v_lenOf dtb__587))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1237 "Vuna/Ir/Cps.vuna"
let v_fuelOf = (fun (_u : Vuna_dIr_dModel.t_Ir Core.t_List) -> 1)

# 1216 "Vuna/Ir/Cps.vuna"
let rec v_clauseGlobals = (fun (t : t_HandlerTables) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if ((v_fuelOf args) <= 0) then Core.C_List_Nil else (match args with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__588, dtb__589) -> (match dtb__588 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__590) -> (if (if ((v_isClauseGlobal t) dtb__590) then (((v_clauseArityOf t) dtb__590) >= 2) else false) then (Core.C_List__x58__x58_ (dtb__590, ((v_clauseGlobals t) dtb__589))) else ((v_clauseGlobals t) dtb__589))
  | _ -> (let nd_uscrut5 = (v_flattenApp dtb__588) in (match nd_uscrut5 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__591; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__592 } -> (match dtb__591 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__593) -> (if (if ((v_isClauseGlobal t) dtb__593) then ((((v_clauseArityOf t) dtb__593) - (v_lenOf dtb__592)) >= 2) else false) then (Core.C_List__x58__x58_ (dtb__593, ((v_clauseGlobals t) dtb__589))) else ((v_clauseGlobals t) dtb__589))
  | _ -> ((v_clauseGlobals t) dtb__589)
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> failwith "DT: impossible branch"
)))

# 1240 "Vuna/Ir/Cps.vuna"
let rec v_collectHandlerGlobals = (fun (t : t_HandlerTables) (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then Core.C_List_Nil else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__594, dtb__595, dtb__596) -> (let p = (v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let here = (match head with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__597) -> (if ((v_isHandleCombinator t) dtb__597) then ((v_clauseGlobals t) args) else Core.C_List_Nil)
  | _ -> Core.C_List_Nil
) in ((B_dData_dList.v_append here) ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) head)) (((v_collectHandlerGlobalsList t) (fuel - 1)) args)))))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__598, dtb__599, dtb__600, dtb__601) -> (((v_collectHandlerGlobalsList t) (fuel - 1)) dtb__601)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__602, dtb__603, dtb__604, dtb__605) -> (((v_collectHandlerGlobals t) (fuel - 1)) dtb__602)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__606, dtb__607, dtb__608, dtb__609) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__606)) (((v_collectHandlerGlobalsFields t) (fuel - 1)) dtb__608))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__610, dtb__611) -> (((v_collectHandlerGlobalsList t) (fuel - 1)) dtb__611)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__612, dtb__613, dtb__614) -> (((v_collectHandlerGlobals t) (fuel - 1)) dtb__614)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__615, dtb__616, dtb__617) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__616)) (((v_collectHandlerGlobals t) (fuel - 1)) dtb__617))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__618, dtb__619, dtb__620) -> (((v_collectHandlerGlobals t) (fuel - 1)) dtb__620)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__621, dtb__622, dtb__623) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__621)) ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__622)) (((v_collectHandlerGlobals t) (fuel - 1)) dtb__623)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__624, dtb__625, dtb__626, dtb__627) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__626)) (((v_collectHandlerGlobalsAlts t) (fuel - 1)) dtb__627))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__628, dtb__629, dtb__630, dtb__631, dtb__632) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__628)) ((B_dData_dList.v_append (((v_collectHandlerGlobalsAltM t) (fuel - 1)) dtb__630)) ((B_dData_dList.v_append (((v_collectHandlerGlobalsAltM t) (fuel - 1)) dtb__631)) (((v_collectHandlerGlobalsAltM t) (fuel - 1)) dtb__632))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__633) -> (((v_collectHandlerGlobalsList t) (fuel - 1)) dtb__633)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__634, dtb__635, dtb__636, dtb__637, dtb__638) -> (((v_collectHandlerGlobals t) (fuel - 1)) dtb__638)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__639) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__640) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__641) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__642) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__643) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__644) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__645) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__646) -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
# 1277 "Vuna/Ir/Cps.vuna"
and v_collectHandlerGlobalsList = (fun (t : t_HandlerTables) (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__647, dtb__648) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__647)) (((v_collectHandlerGlobalsList t) (fuel - 1)) dtb__648))
  | _ -> failwith "DT: impossible branch"
)))
# 1286 "Vuna/Ir/Cps.vuna"
and v_collectHandlerGlobalsFields = (fun (t : t_HandlerTables) (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__649, dtb__650) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__649))) (((v_collectHandlerGlobalsFields t) (fuel - 1)) dtb__650))
  | _ -> failwith "DT: impossible branch"
)))
# 1295 "Vuna/Ir/Cps.vuna"
and v_collectHandlerGlobalsAlts = (fun (t : t_HandlerTables) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__651, dtb__652) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) (dtb__651).Vuna_dIr_dModel.f_IrAlt_irAltBody)) (((v_collectHandlerGlobalsAlts t) (fuel - 1)) dtb__652))
  | _ -> failwith "DT: impossible branch"
)))
# 1304 "Vuna/Ir/Cps.vuna"
and v_collectHandlerGlobalsAltM = (fun (t : t_HandlerTables) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then Core.C_List_Nil else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__653) -> (((v_collectHandlerGlobals t) (fuel - 1)) (dtb__653).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | _ -> failwith "DT: impossible branch"
)))

# 1319 "Vuna/Ir/Cps.vuna"
let rec v_collectHandleOpsDefsGo = (fun (fuel : int) (t : t_HandlerTables) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match ds with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__654, dtb__655) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) (v_mBodyOf dtb__654))) (((v_collectHandleOpsDefsGo (fuel - 1)) t) dtb__655))
  | _ -> failwith "DT: impossible branch"
)))

# 1313 "Vuna/Ir/Cps.vuna"
let v_collectHandleOpsDefs = (fun (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let tables = ((v_handlerTables 100000) ds) in (((v_collectHandleOpsDefsGo fuel) tables) ds)))

# 1328 "Vuna/Ir/Cps.vuna"
let rec v_memName = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__656, dtb__657) -> (if (mc0 = dtb__656) then true else ((v_memName mc0) dtb__657))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1334 "Vuna/Ir/Cps.vuna"
let v_scopedName = "Base.Effect.Core.handleScoped"

# 1337 "Vuna/Ir/Cps.vuna"
let v_selfName = "Base.Effect.Core.handleSelf"

# 1340 "Vuna/Ir/Cps.vuna"
let v_scopeName = "Base.Effect.Core.scope"

# 1343 "Vuna/Ir/Cps.vuna"
let v_cleanupPushName = "Base.Effect.Core.pushCleanup"

# 1346 "Vuna/Ir/Cps.vuna"
let v_cleanupPopName = "Base.Effect.Core.popCleanup"

# 1349 "Vuna/Ir/Cps.vuna"
let rec v_mScopedCalls = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__658, dtb__659, dtb__660) -> (let f1 = (((v_mScopedCalls (fuel - 1)) rs) dtb__659) in (let a1 = (((v_mScopedCalls (fuel - 1)) rs) dtb__660) in (match f1 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__661) -> (if (dtb__661 = v_scopedName) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrVar (rs)), a1)) else (if (dtb__661 = v_selfName) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrVar (rs)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrGlobal (v_scopeName)), a1)))) else (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), f1, a1))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), f1, a1))
)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__662, dtb__663) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__662, (((v_mScopedList (fuel - 1)) rs) dtb__663)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__664, dtb__665, dtb__666, dtb__667) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__664, dtb__665, B_dData_dMaybe.C_Maybe_Nothing, (((v_mScopedList (fuel - 1)) rs) dtb__667)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__668, dtb__669, dtb__670, dtb__671) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_mScopedCalls (fuel - 1)) rs) dtb__668), dtb__669, dtb__670, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__672, dtb__673, dtb__674, dtb__675) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_mScopedCalls (fuel - 1)) rs) dtb__672), dtb__673, (((v_mScopedFields (fuel - 1)) rs) dtb__674), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__676, dtb__677, dtb__678) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__676, dtb__677, (((v_mScopedCalls (fuel - 1)) rs) dtb__678)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__679, dtb__680, dtb__681) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__679, (((v_mScopedCalls (fuel - 1)) rs) dtb__680), (((v_mScopedCalls (fuel - 1)) rs) dtb__681)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__682, dtb__683, dtb__684) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__682, dtb__683, (((v_mScopedCalls (fuel - 1)) rs) dtb__684)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__685, dtb__686, dtb__687) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_mScopedCalls (fuel - 1)) rs) dtb__685), (((v_mScopedCalls (fuel - 1)) rs) dtb__686), (((v_mScopedCalls (fuel - 1)) rs) dtb__687)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__688, dtb__689, dtb__690, dtb__691) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__688, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (((v_mScopedCalls (fuel - 1)) rs) dtb__690), (((v_mScopedAlts (fuel - 1)) rs) dtb__691)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__692, dtb__693, dtb__694, dtb__695, dtb__696) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_mScopedCalls (fuel - 1)) rs) dtb__692), dtb__693, (((v_mScopedAltM (fuel - 1)) rs) dtb__694), (((v_mScopedAltM (fuel - 1)) rs) dtb__695), (((v_mScopedAltM (fuel - 1)) rs) dtb__696)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__697) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany ((((v_mScopedList (fuel - 1)) rs) dtb__697)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__698, dtb__699, dtb__700, dtb__701, dtb__702) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__698, dtb__699, dtb__700, dtb__701, (((v_mScopedCalls (fuel - 1)) rs) dtb__702)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__703) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__704) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__705) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__706) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__707) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__708) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__709) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__710) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1383 "Vuna/Ir/Cps.vuna"
and v_mScopedList = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__711, dtb__712) -> (Core.C_List__x58__x58_ ((((v_mScopedCalls (fuel - 1)) rs) dtb__711), (((v_mScopedList (fuel - 1)) rs) dtb__712)))
  | _ -> failwith "DT: impossible branch"
)))
# 1392 "Vuna/Ir/Cps.vuna"
and v_mScopedFields = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__713, dtb__714) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__713); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_mScopedCalls (fuel - 1)) rs) (B_dData_dTuple_dOps.v_secondOf dtb__713)) }, (((v_mScopedFields (fuel - 1)) rs) dtb__714)))
  | _ -> failwith "DT: impossible branch"
)))
# 1401 "Vuna/Ir/Cps.vuna"
and v_mScopedAlts = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__715, dtb__716) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__715).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__715).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_mScopedCalls (fuel - 1)) rs) (dtb__715).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, (((v_mScopedAlts (fuel - 1)) rs) dtb__716)))
  | _ -> failwith "DT: impossible branch"
)))
# 1410 "Vuna/Ir/Cps.vuna"
and v_mScopedAltM = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__717) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__717).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__717).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_mScopedCalls (fuel - 1)) rs) (dtb__717).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 826 "Vuna/Ir/Cps.vuna"
let rec v_mHandlerLam = (fun (fuel : int) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (match (v_mResumption bs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrLam (bs, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mHandlers (fuel - 1)) body)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__718) -> (let kd = (v_mFreshTailK fuel) in (let rs = (v_mFreshR fuel) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append bs) (Core.C_List__x58__x58_ (kd, (Core.C_List__x58__x58_ (rs, Core.C_List_Nil))))), B_dData_dMaybe.C_Maybe_Nothing, (((v_mScopedCalls (fuel - 1)) rs) ((((v_mCps (fuel - 1)) dtb__718) (Vuna_dIr_dModel.C_Ir_IrVar (kd))) body))))))
  | _ -> failwith "DT: impossible branch"
))
# 939 "Vuna/Ir/Cps.vuna"
and v_mListH = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__719, dtb__720) -> (Core.C_List__x58__x58_ (((v_mHandlers (fuel - 1)) dtb__719), ((v_mListH (fuel - 1)) dtb__720)))
  | _ -> failwith "DT: impossible branch"
)))
# 948 "Vuna/Ir/Cps.vuna"
and v_mFieldsH = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__721, dtb__722) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__721); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mHandlers (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__721)) }, ((v_mFieldsH (fuel - 1)) dtb__722)))
  | _ -> failwith "DT: impossible branch"
)))
# 957 "Vuna/Ir/Cps.vuna"
and v_mHandlers = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__723, dtb__724, dtb__725) -> (((v_mHandlerLam (fuel - 1)) dtb__723) dtb__725)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__726, dtb__727, dtb__728, dtb__729) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__726, dtb__727, B_dData_dMaybe.C_Maybe_Nothing, ((v_mListH (fuel - 1)) dtb__729)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__730, dtb__731, dtb__732, dtb__733) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mHandlers (fuel - 1)) dtb__730), dtb__731, dtb__732, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__734, dtb__735, dtb__736, dtb__737) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mHandlers (fuel - 1)) dtb__734), dtb__735, ((v_mFieldsH (fuel - 1)) dtb__736), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__738, dtb__739) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__738, ((v_mListH (fuel - 1)) dtb__739)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__740, dtb__741, dtb__742) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__740, dtb__741, ((v_mHandlers (fuel - 1)) dtb__742)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__743, dtb__744, dtb__745) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__743, ((v_mHandlers (fuel - 1)) dtb__744), ((v_mHandlers (fuel - 1)) dtb__745)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__746, dtb__747, dtb__748) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mHandlers (fuel - 1)) dtb__747), ((v_mHandlers (fuel - 1)) dtb__748)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__749, dtb__750, dtb__751) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mHandlers (fuel - 1)) dtb__749), ((v_mHandlers (fuel - 1)) dtb__750), ((v_mHandlers (fuel - 1)) dtb__751)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__752, dtb__753, dtb__754, dtb__755) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__752, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mHandlers (fuel - 1)) dtb__754), ((v_mHandlersAlts (fuel - 1)) dtb__755)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__756, dtb__757, dtb__758, dtb__759, dtb__760) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mHandlers (fuel - 1)) dtb__756), dtb__757, ((v_mHandlersAltM (fuel - 1)) dtb__758), ((v_mHandlersAltM (fuel - 1)) dtb__759), ((v_mHandlersAltM (fuel - 1)) dtb__760)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__761) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mListH (fuel - 1)) dtb__761)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__762, dtb__763, dtb__764, dtb__765, dtb__766) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__762, dtb__763, dtb__764, dtb__765, ((v_mHandlers (fuel - 1)) dtb__766)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__767) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__768) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__769) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__770) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__771) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__772) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__773) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__774) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 985 "Vuna/Ir/Cps.vuna"
and v_mHandlersAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__775, dtb__776) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__775).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__775).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mHandlers (fuel - 1)) (dtb__775).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mHandlersAlts (fuel - 1)) dtb__776)))
  | _ -> failwith "DT: impossible branch"
)))
# 994 "Vuna/Ir/Cps.vuna"
and v_mHandlersAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__777) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__777).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__777).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mHandlers (fuel - 1)) (dtb__777).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1419 "Vuna/Ir/Cps.vuna"
let rec v_lastBinderOf = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__778, dtb__779) -> (match dtb__779 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__778))
  | _ -> (v_lastBinderOf dtb__779)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1444 "Vuna/Ir/Cps.vuna"
let v_mHandlerFun = (fun (fuel : int) (body : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then body else (match body with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__780, dtb__781, dtb__782) -> (let nd_uscrut5 = (((v_splitClauseParams 0) Core.C_List_Nil) dtb__780) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__783) -> (match dtb__783 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__784; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__785; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__786 } -> (let kd = (v_mFreshTailK fuel) in (let rs = (v_mFreshR fuel) in (match dtb__785 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__784) (Core.C_List__x58__x58_ (kd, (Core.C_List__x58__x58_ (rs, Core.C_List_Nil))))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (((v_mScopedCalls (fuel - 1)) rs) ((((v_mCps (fuel - 1)) dtb__786) (Vuna_dIr_dModel.C_Ir_IrVar (kd))) dtb__782))))
  | _ -> (let answer = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__785, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (((v_mScopedCalls (fuel - 1)) rs) ((((v_mDetachedExpr (fuel - 1)) dtb__786) (Vuna_dIr_dModel.C_Ir_IrVar (kd))) dtb__782)))) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__784) (Core.C_List__x58__x58_ (kd, (Core.C_List__x58__x58_ (rs, Core.C_List_Nil))))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrVar (kd)), answer)))))
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> body
  | _ -> failwith "DT: impossible branch"
))
  | _ -> body
)))

# 1473 "Vuna/Ir/Cps.vuna"
let v_lamRuntimeArity = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__787, dtb__788, dtb__789) -> (v_lenOf (v_runtimeBinders dtb__787))
  | _ -> mc0
))

# 1516 "Vuna/Ir/Cps.vuna"
let v_isContBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (let n = (v_mBNameText (b).Vuna_dIr_dModel.f_IrBinder_irBinderName) in (if (if ((B_dData_dString.v_startsWith "__cpsK") n) then true else ((B_dData_dString.v_startsWith "__mchTK") n)) then true else ((B_dData_dString.v_startsWith "__mchK") n))))

# 1522 "Vuna/Ir/Cps.vuna"
let rec v_mApplys = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__790, dtb__791, dtb__792) -> (match dtb__791 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__793) -> (if (v_isContBinder dtb__793) then (Vuna_dIr_dModel.C_Ir_IrRtApp (v_irMApplyName, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (dtb__793)), (Core.C_List__x58__x58_ (((v_mApplys (fuel - 1)) dtb__792), Core.C_List_Nil)))))) else (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mApplys (fuel - 1)) dtb__791), ((v_mApplys (fuel - 1)) dtb__792))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mApplys (fuel - 1)) dtb__791), ((v_mApplys (fuel - 1)) dtb__792)))
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__794, dtb__795) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__794, ((v_mApplysList (fuel - 1)) dtb__795)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__796, dtb__797, dtb__798, dtb__799) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__796, dtb__797, B_dData_dMaybe.C_Maybe_Nothing, ((v_mApplysList (fuel - 1)) dtb__799)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__800, dtb__801, dtb__802, dtb__803) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mApplys (fuel - 1)) dtb__800), dtb__801, dtb__802, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__804, dtb__805, dtb__806, dtb__807) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mApplys (fuel - 1)) dtb__804), dtb__805, ((v_mApplysFields (fuel - 1)) dtb__806), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__808, dtb__809, dtb__810) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__808, dtb__809, ((v_mApplys (fuel - 1)) dtb__810)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__811, dtb__812, dtb__813) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__811, ((v_mApplys (fuel - 1)) dtb__812), ((v_mApplys (fuel - 1)) dtb__813)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__814, dtb__815, dtb__816) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__814, dtb__815, ((v_mApplys (fuel - 1)) dtb__816)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__817, dtb__818, dtb__819) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mApplys (fuel - 1)) dtb__817), ((v_mApplys (fuel - 1)) dtb__818), ((v_mApplys (fuel - 1)) dtb__819)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__820, dtb__821, dtb__822, dtb__823) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__820, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mApplys (fuel - 1)) dtb__822), ((v_mApplysAlts (fuel - 1)) dtb__823)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__824, dtb__825, dtb__826, dtb__827, dtb__828) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mApplys (fuel - 1)) dtb__824), dtb__825, ((v_mApplysAltM (fuel - 1)) dtb__826), ((v_mApplysAltM (fuel - 1)) dtb__827), ((v_mApplysAltM (fuel - 1)) dtb__828)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__829) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mApplysList (fuel - 1)) dtb__829)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__830, dtb__831, dtb__832, dtb__833, dtb__834) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__830, dtb__831, dtb__832, dtb__833, ((v_mApplys (fuel - 1)) dtb__834)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__835) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__836) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__837) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__838) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__839) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__840) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__841) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__842) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1553 "Vuna/Ir/Cps.vuna"
and v_mApplysList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__843, dtb__844) -> (Core.C_List__x58__x58_ (((v_mApplys (fuel - 1)) dtb__843), ((v_mApplysList (fuel - 1)) dtb__844)))
  | _ -> failwith "DT: impossible branch"
)))
# 1562 "Vuna/Ir/Cps.vuna"
and v_mApplysFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__845, dtb__846) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__845); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mApplys (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__845)) }, ((v_mApplysFields (fuel - 1)) dtb__846)))
  | _ -> failwith "DT: impossible branch"
)))
# 1571 "Vuna/Ir/Cps.vuna"
and v_mApplysAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__847, dtb__848) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__847).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__847).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mApplys (fuel - 1)) (dtb__847).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mApplysAlts (fuel - 1)) dtb__848)))
  | _ -> failwith "DT: impossible branch"
)))
# 1580 "Vuna/Ir/Cps.vuna"
and v_mApplysAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__849) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__849).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__849).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mApplys (fuel - 1)) (dtb__849).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1595 "Vuna/Ir/Cps.vuna"
let rec v_mMarked = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (let nd_uscrut2 = e in (match nd_uscrut2 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__850) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__851) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__852) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__853) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__854) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__855) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__856) -> e
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__857) -> e
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__858, dtb__859, dtb__860, dtb__861, dtb__862) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__858, dtb__859, dtb__860, dtb__861, ((v_mMarked (fuel - 1)) dtb__862)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__863) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mMarkedList (fuel - 1)) dtb__863)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__864, dtb__865, dtb__866, dtb__867, dtb__868) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mMarked (fuel - 1)) dtb__864), dtb__865, ((v_mMarkedAltM (fuel - 1)) dtb__866), ((v_mMarkedAltM (fuel - 1)) dtb__867), ((v_mMarkedAltM (fuel - 1)) dtb__868)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__869, dtb__870, dtb__871, dtb__872) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__869, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mMarked (fuel - 1)) dtb__871), ((v_mMarkedAlts (fuel - 1)) dtb__872)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__873, dtb__874, dtb__875) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mMarked (fuel - 1)) dtb__873), ((v_mMarked (fuel - 1)) dtb__874), ((v_mMarked (fuel - 1)) dtb__875)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__876, dtb__877, dtb__878) -> (match dtb__877 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__879, dtb__880, dtb__881) -> (match dtb__880 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__882) -> (match dtb__882 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__883) -> (match dtb__883 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf -> (match dtb__878 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__884, dtb__885, dtb__886) -> (match dtb__884 with
  | Core.C_List__x58__x58_ (dtb__887, dtb__888) -> (match dtb__888 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (v_irMRunName)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf)))), ((v_mMarked (fuel - 1)) dtb__881))), v_mDoneCont))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__877), ((v_mMarked (fuel - 1)) dtb__878)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__877), ((v_mMarked (fuel - 1)) dtb__878)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__877), ((v_mMarked (fuel - 1)) dtb__878)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__877), ((v_mMarked (fuel - 1)) dtb__878)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__877), ((v_mMarked (fuel - 1)) dtb__878)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__877), ((v_mMarked (fuel - 1)) dtb__878)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__877), ((v_mMarked (fuel - 1)) dtb__878)))
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__889, dtb__890, dtb__891) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__889, ((v_mMarked (fuel - 1)) dtb__890), ((v_mMarked (fuel - 1)) dtb__891)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__892, dtb__893, dtb__894) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__892, dtb__893, ((v_mMarked (fuel - 1)) dtb__894)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__895, dtb__896, dtb__897, dtb__898) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mMarked (fuel - 1)) dtb__895), dtb__896, ((v_mMarkedFields (fuel - 1)) dtb__897), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__899, dtb__900, dtb__901, dtb__902) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mMarked (fuel - 1)) dtb__899), dtb__900, dtb__901, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__903, dtb__904, dtb__905, dtb__906) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__903, dtb__904, B_dData_dMaybe.C_Maybe_Nothing, ((v_mMarkedList (fuel - 1)) dtb__906)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__907, dtb__908) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__907, ((v_mMarkedList (fuel - 1)) dtb__908)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__909, dtb__910, dtb__911) -> (if (if (v_isEffContLambda dtb__910) then (Core.v_not (v_isEffThunkBody dtb__911)) else false) then (((((v_mEffContLambda (fuel - 1)) v_mNoResumption) dtb__909) dtb__910) dtb__911) else (Vuna_dIr_dModel.C_Ir_IrLam (dtb__909, dtb__910, ((v_mMarked (fuel - 1)) dtb__911))))
  | _ -> failwith "DT: impossible branch"
))))
# 1625 "Vuna/Ir/Cps.vuna"
and v_mMarkedList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__912, dtb__913) -> (Core.C_List__x58__x58_ (((v_mMarked (fuel - 1)) dtb__912), ((v_mMarkedList (fuel - 1)) dtb__913)))
  | _ -> failwith "DT: impossible branch"
)))
# 1634 "Vuna/Ir/Cps.vuna"
and v_mMarkedFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__914, dtb__915) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__914); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mMarked (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__914)) }, ((v_mMarkedFields (fuel - 1)) dtb__915)))
  | _ -> failwith "DT: impossible branch"
)))
# 1643 "Vuna/Ir/Cps.vuna"
and v_mMarkedAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__916, dtb__917) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__916).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__916).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mMarked (fuel - 1)) (dtb__916).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mMarkedAlts (fuel - 1)) dtb__917)))
  | _ -> failwith "DT: impossible branch"
)))
# 1652 "Vuna/Ir/Cps.vuna"
and v_mMarkedAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__918) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__918).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__918).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mMarked (fuel - 1)) (dtb__918).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1661 "Vuna/Ir/Cps.vuna"
let v_mMarkedDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__919, dtb__920, dtb__921, dtb__922, dtb__923, dtb__924, dtb__925, dtb__926) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__919, dtb__920, dtb__921, dtb__922, ((v_mMarked (v_cpsFuelOfBody dtb__923)) dtb__923), dtb__924, dtb__925, dtb__926))
  | _ -> failwith "DT: impossible branch"
))

# 1666 "Vuna/Ir/Cps.vuna"
let v_mApplysDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__927, dtb__928, dtb__929, dtb__930, dtb__931, dtb__932, dtb__933, dtb__934) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__927, dtb__928, dtb__929, dtb__930, ((v_mApplys (v_cpsFuelOfBody dtb__931)) dtb__931), dtb__932, dtb__933, dtb__934))
  | _ -> failwith "DT: impossible branch"
))

# 1676 "Vuna/Ir/Cps.vuna"
let v_machineCtl = "Base.Effect.Core.Control"

# 1428 "Vuna/Ir/Cps.vuna"
let v_mCleanupDef = (fun (n : string) (body : Vuna_dIr_dModel.t_Ir) -> (if (n = v_cleanupPushName) then (match body with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__935, dtb__936, dtb__937) -> (match (v_lastBinderOf dtb__935) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__938) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__935, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (((v_mkBinderAt (v_cpsFixedId 6)) "__mCleanU"), (Core.C_List__x58__x58_ (((v_mkBinderAt (v_cpsFixedId 7)) "__mCleanK"), Core.C_List_Nil)))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCtor (v_machineCtl, (v_machineCtl ^ ".MkPushCleanup"), B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrCtor ("Base.Effect.Core.Cleanup", "Base.Effect.Core.Cleanup.MkCleanup", B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (dtb__938)), Core.C_List_Nil)))), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (((v_mkBinderAt (v_cpsFixedId 7)) "__mCleanK"))), Core.C_List_Nil)))))))), Core.C_List_Nil))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (n = v_cleanupPopName) then (match body with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__939, dtb__940, dtb__941) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__939, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (((v_mkBinderAt (v_cpsFixedId 6)) "__mCleanU"), (Core.C_List__x58__x58_ (((v_mkBinderAt (v_cpsFixedId 7)) "__mCleanK"), Core.C_List_Nil)))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCtor (v_machineCtl, (v_machineCtl ^ ".MkPopCleanup"), B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (((v_mkBinderAt (v_cpsFixedId 7)) "__mCleanK"))), Core.C_List_Nil)))))), Core.C_List_Nil))))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)))

# 1679 "Vuna/Ir/Cps.vuna"
let v_machineCtorOf = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__942) -> (match dtb__942 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf -> (B_dData_dMaybe.C_Maybe_Just ("MkSelf"))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMHandle -> (B_dData_dMaybe.C_Maybe_Just ("MkHandle"))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMPerform -> (B_dData_dMaybe.C_Maybe_Just ("MkPerform"))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMApply -> (B_dData_dMaybe.C_Maybe_Just ("MkApply"))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMDone -> (B_dData_dMaybe.C_Maybe_Just ("MkDone"))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1692 "Vuna/Ir/Cps.vuna"
let v_machineArgsOf = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__943) -> (match dtb__943 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMPerform -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__944, dtb__945) -> (match dtb__945 with
  | Core.C_List__x58__x58_ (dtb__946, dtb__947) -> (match dtb__947 with
  | Core.C_List__x58__x58_ (dtb__948, dtb__949) -> (match dtb__949 with
  | Core.C_List__x58__x58_ (dtb__950, dtb__951) -> (match dtb__951 with
  | Core.C_List__x58__x58_ (dtb__952, dtb__953) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (dtb__948, (Core.C_List__x58__x58_ (dtb__950, (Core.C_List__x58__x58_ (dtb__952, Core.C_List_Nil))))))) dtb__953)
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
  | Core.C_List__x58__x58_ (dtb__954, dtb__955) -> (match dtb__955 with
  | Core.C_List__x58__x58_ (dtb__956, dtb__957) -> (match dtb__957 with
  | Core.C_List__x58__x58_ (dtb__958, dtb__959) -> (match dtb__959 with
  | Core.C_List__x58__x58_ (dtb__960, dtb__961) -> (match dtb__961 with
  | Core.C_List__x58__x58_ (dtb__962, dtb__963) -> (match dtb__963 with
  | Core.C_List__x58__x58_ (dtb__964, dtb__965) -> (match dtb__965 with
  | Core.C_List__x58__x58_ (dtb__966, dtb__967) -> (match dtb__967 with
  | Core.C_List__x58__x58_ (dtb__968, dtb__969) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (dtb__958, (Core.C_List__x58__x58_ (dtb__960, (Core.C_List__x58__x58_ (dtb__962, (Core.C_List__x58__x58_ (dtb__964, (Core.C_List__x58__x58_ (dtb__966, Core.C_List_Nil))))))))))) dtb__969)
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

# 1700 "Vuna/Ir/Cps.vuna"
let rec v_mSteps = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__970, dtb__971) -> (match (v_machineCtorOf dtb__970) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__972) -> (Vuna_dIr_dModel.C_Ir_IrCtor (v_machineCtl, (String.concat "" [v_machineCtl; "."; dtb__972]), B_dData_dMaybe.C_Maybe_Nothing, ((v_mStepsList (fuel - 1)) ((v_machineArgsOf dtb__970) dtb__971))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut5 = dtb__970 in (match nd_uscrut5 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__973) -> (match dtb__973 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRun -> (let nd_uscrut7 = dtb__971 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__974, dtb__975) -> (match dtb__975 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrGlobal ("Base.Effect.Core.machineRun")), ((v_mSteps (fuel - 1)) dtb__974)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__970, ((v_mStepsList (fuel - 1)) dtb__971)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__970, ((v_mStepsList (fuel - 1)) dtb__971)))
))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__970, ((v_mStepsList (fuel - 1)) dtb__971)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__970, ((v_mStepsList (fuel - 1)) dtb__971)))
))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__976, dtb__977, dtb__978) -> (let p = (v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__979) -> (match (v_machineCtorOf dtb__979) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__980) -> (Vuna_dIr_dModel.C_Ir_IrCtor (v_machineCtl, (String.concat "" [v_machineCtl; "."; dtb__980]), B_dData_dMaybe.C_Maybe_Nothing, ((v_mStepsList (fuel - 1)) ((v_machineArgsOf dtb__979) args))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut10 = dtb__979 in (match nd_uscrut10 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__981) -> (match dtb__981 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRun -> (let nd_uscrut12 = args in (match nd_uscrut12 with
  | Core.C_List__x58__x58_ (dtb__982, dtb__983) -> (match dtb__983 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrGlobal ("Base.Effect.Core.machineRun")), ((v_mSteps (fuel - 1)) dtb__982)))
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
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__984, dtb__985, dtb__986, dtb__987) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__984, dtb__985, B_dData_dMaybe.C_Maybe_Nothing, ((v_mStepsList (fuel - 1)) dtb__987)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__988, dtb__989, dtb__990, dtb__991) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mSteps (fuel - 1)) dtb__988), dtb__989, dtb__990, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__992, dtb__993, dtb__994, dtb__995) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mSteps (fuel - 1)) dtb__992), dtb__993, ((v_mStepsFields (fuel - 1)) dtb__994), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__996, dtb__997, dtb__998) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__996, dtb__997, ((v_mSteps (fuel - 1)) dtb__998)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__999, dtb__1000, dtb__1001) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__999, ((v_mSteps (fuel - 1)) dtb__1000), ((v_mSteps (fuel - 1)) dtb__1001)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1002, dtb__1003, dtb__1004) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__1002, dtb__1003, ((v_mSteps (fuel - 1)) dtb__1004)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1005, dtb__1006, dtb__1007) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mSteps (fuel - 1)) dtb__1005), ((v_mSteps (fuel - 1)) dtb__1006), ((v_mSteps (fuel - 1)) dtb__1007)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1008, dtb__1009, dtb__1010, dtb__1011) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__1008, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mSteps (fuel - 1)) dtb__1010), ((v_mStepsAlts (fuel - 1)) dtb__1011)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1012, dtb__1013, dtb__1014, dtb__1015, dtb__1016) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mSteps (fuel - 1)) dtb__1012), dtb__1013, ((v_mStepsAltM (fuel - 1)) dtb__1014), ((v_mStepsAltM (fuel - 1)) dtb__1015), ((v_mStepsAltM (fuel - 1)) dtb__1016)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1017) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mStepsList (fuel - 1)) dtb__1017)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1018, dtb__1019, dtb__1020, dtb__1021, dtb__1022) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1018, dtb__1019, dtb__1020, dtb__1021, ((v_mSteps (fuel - 1)) dtb__1022)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1023) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1024) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1025) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1026) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1027) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1028) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1029) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1030) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1753 "Vuna/Ir/Cps.vuna"
and v_mStepsList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__1031, dtb__1032) -> (Core.C_List__x58__x58_ (((v_mSteps (fuel - 1)) dtb__1031), ((v_mStepsList (fuel - 1)) dtb__1032)))
  | _ -> failwith "DT: impossible branch"
)))
# 1762 "Vuna/Ir/Cps.vuna"
and v_mStepsFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__1033, dtb__1034) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1033); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mSteps (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__1033)) }, ((v_mStepsFields (fuel - 1)) dtb__1034)))
  | _ -> failwith "DT: impossible branch"
)))
# 1771 "Vuna/Ir/Cps.vuna"
and v_mStepsAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__1035, dtb__1036) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__1035).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__1035).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mSteps (fuel - 1)) (dtb__1035).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mStepsAlts (fuel - 1)) dtb__1036)))
  | _ -> failwith "DT: impossible branch"
)))
# 1780 "Vuna/Ir/Cps.vuna"
and v_mStepsAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1037) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__1037).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__1037).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mSteps (fuel - 1)) (dtb__1037).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))
# 1790 "Vuna/Ir/Cps.vuna"
and v_foldAppMap = (fun (fuel : int) (acc : Vuna_dIr_dModel.t_Ir) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then acc else (match xs with
  | Core.C_List_Nil -> acc
  | Core.C_List__x58__x58_ (dtb__1038, dtb__1039) -> (((v_foldAppMap (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), acc, ((v_mSteps (fuel - 1)) dtb__1038)))) dtb__1039)
  | _ -> failwith "DT: impossible branch"
)))

# 1800 "Vuna/Ir/Cps.vuna"
let v_machineRunGlobal = "Base.Effect.Core.machineRun"

# 1805 "Vuna/Ir/Cps.vuna"
let v_machineSeedRoots = (Core.C_List__x58__x58_ (v_machineRunGlobal, (Core.C_List__x58__x58_ (v_runDetachedName, Core.C_List_Nil))))

# 1808 "Vuna/Ir/Cps.vuna"
let v_addDepOnce = (fun (d : string) (ds : string Core.t_List) -> (if ((v_memName d) ds) then ds else ((B_dData_dList.v_append ds) (Core.C_List__x58__x58_ (d, Core.C_List_Nil)))))

# 1477 "Vuna/Ir/Cps.vuna"
let v_mDef = (fun (handlers : string Core.t_List) (fuel : int) (d : Vuna_dIr_dModel.t_IrDef) -> (if (fuel <= 0) then d else (match d with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1040, dtb__1041, dtb__1042, dtb__1043, dtb__1044, dtb__1045, dtb__1046, dtb__1047) -> (let marked = ((v_memName dtb__1040) handlers) in (let h = (match ((v_mCleanupDef dtb__1040) dtb__1044) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1050) -> dtb__1050
  | B_dData_dMaybe.C_Maybe_Nothing -> (if marked then ((v_mHandlerFun (fuel - 1)) dtb__1044) else dtb__1044)
  | _ -> failwith "DT: impossible branch"
) in (let ar2 = (if marked then ((v_lamRuntimeArity (dtb__1041 + 2)) h) else dtb__1041) in (let sigTy1 = (if (ar2 = dtb__1041) then dtb__1043 else B_dData_dMaybe.C_Maybe_Nothing) in (let b = ((v_mSyms (fuel - 1)) ((v_mHandlers (fuel - 1)) h)) in (let deps1 = (if ((Vuna_dIr_dAnalysis.v_irMentionsGlobal v_runDetachedName) b) then ((v_addDepOnce v_runDetachedName) dtb__1042) else dtb__1042) in (if (if (if (dtb__1040 = v_runPureName) then true else (dtb__1040 = v_runEffName)) then true else (dtb__1040 = v_runMainName)) then (match ((v_mTrampolineBody dtb__1040) b) with
  | B_dData_dResult.C_Result_Ok (dtb__1048) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1040, ar2, deps1, sigTy1, dtb__1048, dtb__1045, dtb__1046, dtb__1047))
  | B_dData_dResult.C_Result_Err (dtb__1049) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1040, ar2, deps1, sigTy1, b, dtb__1045, dtb__1046, dtb__1047))
  | _ -> failwith "DT: impossible branch"
) else (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1040, ar2, deps1, sigTy1, b, dtb__1045, dtb__1046, dtb__1047)))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 1503 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_mDefs = (fun (handlers : string Core.t_List) (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then ds else (match ds with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__1051, dtb__1052) -> (Core.C_List__x58__x58_ ((((v_mDef handlers) (fuel - 1)) dtb__1051), (((v_mDefs handlers) (fuel - 1)) dtb__1052)))
  | _ -> failwith "DT: impossible branch"
)))

# 1851 "Vuna/Ir/Cps.vuna"
let v_isMachineProtocolName = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1053) -> false
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__1054) -> true
  | _ -> failwith "DT: impossible branch"
))

# 1831 "Vuna/Ir/Cps.vuna"
let rec v_mentionsMachine = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1055, dtb__1056, dtb__1057, dtb__1058, dtb__1059) -> (v_mentionsMachine dtb__1059)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1060) -> (v_anyMachine dtb__1060)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1061, dtb__1062, dtb__1063, dtb__1064, dtb__1065) -> (if (v_mentionsMachine dtb__1061) then true else (if (v_anyMachineAltM dtb__1063) then true else (if (v_anyMachineAltM dtb__1064) then true else (v_anyMachineAltM dtb__1065))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1066, dtb__1067, dtb__1068, dtb__1069) -> (if (v_mentionsMachine dtb__1068) then true else (v_anyMachineAlts dtb__1069))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1070, dtb__1071, dtb__1072) -> (if (v_mentionsMachine dtb__1070) then true else (if (v_mentionsMachine dtb__1071) then true else (v_mentionsMachine dtb__1072)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1073, dtb__1074, dtb__1075) -> (if (v_mentionsMachine dtb__1074) then true else (v_mentionsMachine dtb__1075))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1076, dtb__1077, dtb__1078) -> (v_mentionsMachine dtb__1078)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1079, dtb__1080, dtb__1081) -> (if (v_mentionsMachine dtb__1080) then true else (v_mentionsMachine dtb__1081))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1082, dtb__1083, dtb__1084) -> (v_mentionsMachine dtb__1084)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1085, dtb__1086, dtb__1087, dtb__1088) -> (if (v_mentionsMachine dtb__1085) then true else (v_anyMachineFields dtb__1087))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1089, dtb__1090, dtb__1091, dtb__1092) -> (v_mentionsMachine dtb__1089)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1093, dtb__1094, dtb__1095, dtb__1096) -> (if (dtb__1093 = v_machineCtl) then true else (v_anyMachine dtb__1096))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1097, dtb__1098) -> (if (v_isMachineProtocolName dtb__1097) then true else (v_anyMachine dtb__1098))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1099) -> (v_isMachineProtocolName dtb__1099)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1100) -> (if (v_isCoreHandleCombinator dtb__1100) then true else (dtb__1100 = v_runThunkName))
  | _ -> false
))
# 1855 "Vuna/Ir/Cps.vuna"
and v_anyMachine = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1101, dtb__1102) -> (if (v_mentionsMachine dtb__1101) then true else (v_anyMachine dtb__1102))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1859 "Vuna/Ir/Cps.vuna"
and v_anyMachineFields = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1103, dtb__1104) -> (match dtb__1103 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1105; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1106 } -> (if (v_mentionsMachine dtb__1106) then true else (v_anyMachineFields dtb__1104))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1863 "Vuna/Ir/Cps.vuna"
and v_anyMachineAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1107, dtb__1108) -> (if (v_mentionsMachine (Vuna_dIr_dModel.v_irAltBodyOf dtb__1107)) then true else (v_anyMachineAlts dtb__1108))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1867 "Vuna/Ir/Cps.vuna"
and v_anyMachineAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1109) -> (v_mentionsMachine (Vuna_dIr_dModel.v_irAltBodyOf dtb__1109))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1824 "Vuna/Ir/Cps.vuna"
let rec v_usesMachineLoop = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1110, dtb__1111) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__1110) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_usesMachineLoop dtb__1111)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1112) -> (if (v_mentionsMachine dtb__1112) then true else (v_usesMachineLoop dtb__1111))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1871 "Vuna/Ir/Cps.vuna"
let v_mStepsDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1113, dtb__1114, dtb__1115, dtb__1116, dtb__1117, dtb__1118, dtb__1119, dtb__1120) -> (let body2 = ((v_mSteps (v_cpsFuelOfBody dtb__1117)) dtb__1117) in (let deps2 = (if ((Vuna_dIr_dAnalysis.v_irMentionsGlobal v_machineRunGlobal) body2) then ((v_addDepOnce v_machineRunGlobal) dtb__1115) else dtb__1115) in (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1113, dtb__1114, deps2, dtb__1116, body2, dtb__1118, dtb__1119, dtb__1120))))
  | _ -> failwith "DT: impossible branch"
))

# 1896 "Vuna/Ir/Cps.vuna"
let rec v_runMachineStages = (fun (mc0 : string B_dData_dMaybe.t_Maybe) mc1 (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1121, dtb__1122) -> (match dtb__1121 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1123; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1124 } -> (match ((Vuna_dIr_dPassTable.v_checkPassBefore dtb__1123) mc2) with
  | B_dData_dResult.C_Result_Err (dtb__1125) -> (B_dData_dResult.C_Result_Err (dtb__1125))
  | B_dData_dResult.C_Result_Ok (dtb__1126) -> (match ((Vuna_dIr_dPassTable.v_passSpan dtb__1123) (fun (_u : int) -> (dtb__1124 mc2))) with
  | B_dData_dResult.C_Result_Err (dtb__1127) -> (B_dData_dResult.C_Result_Err (dtb__1127))
  | B_dData_dResult.C_Result_Ok (dtb__1128) -> (match ((Vuna_dIr_dPassTable.v_checkPassAfter dtb__1123) dtb__1128) with
  | B_dData_dResult.C_Result_Err (dtb__1129) -> (B_dData_dResult.C_Result_Err (dtb__1129))
  | B_dData_dResult.C_Result_Ok (dtb__1130) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1131) -> (if (dtb__1131 = (dtb__1123).Vuna_dIr_dPassTable.f_PassSpec_psName) then (B_dData_dResult.C_Result_Ok (dtb__1128)) else (((v_runMachineStages mc0) dtb__1122) dtb__1128))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_runMachineStages mc0) dtb__1122) dtb__1128)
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

# 1916 "Vuna/Ir/Cps.vuna"
let v_passNameOf = (fun (spec : Vuna_dIr_dPassTable.t_PassSpec) -> (spec).Vuna_dIr_dPassTable.f_PassSpec_psName)

# 1930 "Vuna/Ir/Cps.vuna"
let v_effCaseToLetGroup = (fun (g : Vuna_dIr_dModel.t_IrGroup) -> { Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = (g).Vuna_dIr_dModel.f_IrGroup_irGroupIsRec; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = ((B_dData_dList.v_map Vuna_dIr_dSynthetic.v_effCaseToLetDef) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) })

# 1934 "Vuna/Ir/Cps.vuna"
let v_cpsUnit = (fun (u : Vuna_dIr_dModel.t_IrUnit) -> (match ((v_transformGroups (v_cpsFuelOfDefs ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups))) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) with
  | B_dData_dResult.C_Result_Err (dtb__1132) -> (B_dData_dResult.C_Result_Err (dtb__1132))
  | B_dData_dResult.C_Result_Ok (dtb__1133) -> (let groups2 = ((B_dData_dList.v_map v_effCaseToLetGroup) dtb__1133) in (B_dData_dResult.C_Result_Ok ({ Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = groups2; Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = (u).Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs; Vuna_dIr_dModel.f_IrUnit_irUnitEntry = (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry })))
  | _ -> failwith "DT: impossible branch"
))

# 1944 "Vuna/Ir/Cps.vuna"
let v_cpsDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((v_transformDefs (v_cpsFuelOfDefs defs)) defs))

# 1880 "Vuna/Ir/Cps.vuna"
let v_cpsMachineStages = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let handlerNames = ((v_collectHandleOpsDefs 100000) defs) in (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irCps; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (_u : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (v_cpsDefs defs)) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irMachineHandlers; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dResult.C_Result_Ok ((((v_mDefs handlerNames) (v_cpsFuelOfDefs ds)) ds)))) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irMachineMark; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dResult.C_Result_Ok (((B_dData_dList.v_map v_mMarkedDef) ds)))) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irMachineApply; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dResult.C_Result_Ok (((B_dData_dList.v_map v_mApplysDef) ds)))) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irMachineSteps; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dResult.C_Result_Ok (((B_dData_dList.v_map v_mStepsDef) ds)))) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irTailAnnotate; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (Vuna_dIr_dTailMark.v_annotateDefs ((B_dData_dList.v_map Vuna_dIr_dSynthetic.v_effCaseToLetDef) ds))) }, Core.C_List_Nil))))))))))))))

# 1913 "Vuna/Ir/Cps.vuna"
let v_cpsDefsMachine = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_runMachineStages B_dData_dMaybe.C_Maybe_Nothing) (v_cpsMachineStages defs)) defs))

# 1920 "Vuna/Ir/Cps.vuna"
let v_cpsMachineAfter = (fun (name : string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let stages = (v_cpsMachineStages defs) in (let names = ((B_dData_dList.v_map (fun (p : (Vuna_dIr_dPassTable.t_PassSpec, (Vuna_dIr_dModel.t_IrDef Core.t_List) -> Vuna_dIr_dModel.t_IrDef Core.t_List B_dData_dResult.t_Result) B_dData_dTuple.t_Tuple2) -> (v_passNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))))) stages) in (if ((v_memName name) names) then (((v_runMachineStages (B_dData_dMaybe.C_Maybe_Just (name))) stages) defs) else (B_dData_dResult.C_Result_Err (("unknown pass: " ^ name)))))))

# 1111 "Vuna/Ir/Cps.vuna"
let v_htArities = (fun (p : t_HandlerTables) -> (match p with
  | { f_HandlerTables_htArities = dtb__1134; f_HandlerTables_htSigs = dtb__1135 } -> dtb__1134
  | _ -> failwith "DT: impossible branch"
))

# 1112 "Vuna/Ir/Cps.vuna"
let v_htSigs = (fun (p : t_HandlerTables) -> (match p with
  | { f_HandlerTables_htArities = dtb__1136; f_HandlerTables_htSigs = dtb__1137 } -> dtb__1137
  | _ -> failwith "DT: impossible branch"
))
