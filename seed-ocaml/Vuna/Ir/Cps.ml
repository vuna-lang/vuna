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

# 851 "Vuna/Ir/Cps.vuna"
let rec v_splitClauseParamsLegacy = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__418, dtb__419) -> (if (v_binderErased dtb__418) then (((v_splitClauseParamsLegacy mc0) (Core.C_List__x58__x58_ (dtb__418, mc1))) dtb__419) else (if (mc0 <= 0) then (((v_splitClauseParamsLegacy 1) (Core.C_List__x58__x58_ (dtb__418, mc1))) dtb__419) else (let prefix = (B_dData_dList.v_reverse (Core.C_List__x58__x58_ (dtb__418, mc1))) in (let answerParams = (v_runtimeBinders dtb__419) in (let erasedTail = ((B_dData_dList.v_filter (fun (x : Vuna_dIr_dModel.t_IrBinder) -> (v_binderErased x))) dtb__419) in (match answerParams with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append prefix) dtb__419); B_dData_dTuple.f_Tuple3_t3_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__418 }))
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append prefix) erasedTail); B_dData_dTuple.f_Tuple3_t3_u1 = answerParams; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__418 }))
))))))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 918 "Vuna/Ir/Cps.vuna"
let rec v_findRuntimeBinderIdx = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__420, dtb__421) -> (if (v_binderErased dtb__420) then ((((v_findRuntimeBinderIdx (mc0 + 1)) mc1) mc2) dtb__421) else (if (mc1 = mc2) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((((v_findRuntimeBinderIdx (mc0 + 1)) (mc1 + 1)) mc2) dtb__421)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 926 "Vuna/Ir/Cps.vuna"
let rec v_nthBinder = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__422, dtb__423) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__422)) else ((v_nthBinder (mc0 - 1)) dtb__423))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 931 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_takeBinders = (fun (n : int) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (if (n <= 0) then Core.C_List_Nil else (match bs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__424, dtb__425) -> (Core.C_List__x58__x58_ (dtb__424, ((v_takeBinders (n - 1)) dtb__425)))
  | _ -> failwith "DT: impossible branch"
)))

# 941 "Vuna/Ir/Cps.vuna"
let rec v_dropBinders = (fun (n : int) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (if (n <= 0) then bs else (match bs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__426, dtb__427) -> ((v_dropBinders (n - 1)) dtb__427)
  | _ -> failwith "DT: impossible branch"
)))

# 906 "Vuna/Ir/Cps.vuna"
let v_splitAtBinder = (fun (kIdx : int) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (let pf = ((v_takeBinders (kIdx + 1)) bs) in (let rest = ((v_dropBinders (kIdx + 1)) bs) in (let extra = (v_runtimeBinders rest) in (let erasedTail = ((B_dData_dList.v_filter (fun (x : Vuna_dIr_dModel.t_IrBinder) -> (v_binderErased x))) rest) in (match ((v_nthBinder kIdx) bs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__428) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append pf) erasedTail); B_dData_dTuple.f_Tuple3_t3_u1 = extra; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__428 }))
  | _ -> failwith "DT: impossible branch"
))))))

# 954 "Vuna/Ir/Cps.vuna"
let rec v_mDetachedExpr = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (let nd_uscrut4 = ((v_mResumeSplit r) e) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match e with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__429, dtb__430, dtb__431, dtb__432) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__429, dtb__430, dtb__431, ((((v_mDetList (fuel - 1)) r) kd) dtb__432)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__433, dtb__434, dtb__435, dtb__436) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__433), dtb__434, dtb__435, dtb__436))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__437, dtb__438, dtb__439, dtb__440) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__437), dtb__438, ((((v_mDetFields (fuel - 1)) r) kd) dtb__439), dtb__440))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__441, dtb__442) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__441, ((((v_mDetList (fuel - 1)) r) kd) dtb__442)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__443, dtb__444, dtb__445) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__443, dtb__444, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__445)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__446, dtb__447, dtb__448) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__446, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__447), ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__448)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__449, dtb__450, dtb__451) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__449, dtb__450, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__451)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__452, dtb__453, dtb__454) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__452, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__453), ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__454)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__455) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__455)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__456, dtb__457, dtb__458) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__456), ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__457), ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__458)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__459, dtb__460, dtb__461, dtb__462) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__459, dtb__460, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__461), ((((v_mDetAlts (fuel - 1)) r) kd) dtb__462)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__463, dtb__464, dtb__465, dtb__466, dtb__467) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__463), dtb__464, ((((v_mDetAltM (fuel - 1)) r) kd) dtb__465), ((((v_mDetAltM (fuel - 1)) r) kd) dtb__466), ((((v_mDetAltM (fuel - 1)) r) kd) dtb__467)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__468) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((((v_mDetList (fuel - 1)) r) kd) dtb__468)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__469, dtb__470, dtb__471, dtb__472, dtb__473) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__469, dtb__470, dtb__471, dtb__472, ((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__473)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__474) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__475) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__476) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__477) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__478) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__479) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__480) -> e
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__481) -> (match dtb__481 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__482; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__483 } -> (match dtb__483 with
  | Core.C_List_Nil -> e
  | _ -> (let rv = (v_mFreshV fuel) in (let answerCont = (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (rv, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), kd, ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrVar (rv))) dtb__483))))) in (let rest = (Vuna_dIr_dModel.C_Ir_IrCtor ("Base.Effect.Core.Rest", "Base.Effect.Core.Rest.MkRestCont", B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ (answerCont, Core.C_List_Nil)))) in (let resumed = (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), dtb__482, rest)) in (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrGlobal (v_runDetachedName)), resumed))))))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 994 "Vuna/Ir/Cps.vuna"
and v_mDetList = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__484, dtb__485) -> (Core.C_List__x58__x58_ (((((v_mDetachedExpr (fuel - 1)) r) kd) dtb__484), ((((v_mDetList (fuel - 1)) r) kd) dtb__485)))
  | _ -> failwith "DT: impossible branch"
)))
# 1003 "Vuna/Ir/Cps.vuna"
and v_mDetFields = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__486, dtb__487) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__486); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_mDetachedExpr (fuel - 1)) r) kd) (B_dData_dTuple_dOps.v_secondOf dtb__486)) }, ((((v_mDetFields (fuel - 1)) r) kd) dtb__487)))
  | _ -> failwith "DT: impossible branch"
)))
# 1012 "Vuna/Ir/Cps.vuna"
and v_mDetAlts = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__488, dtb__489) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__488).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__488).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_mDetachedExpr (fuel - 1)) r) kd) (dtb__488).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((((v_mDetAlts (fuel - 1)) r) kd) dtb__489)))
  | _ -> failwith "DT: impossible branch"
)))
# 1021 "Vuna/Ir/Cps.vuna"
and v_mDetAltM = (fun (fuel : int) (r : Vuna_dIr_dModel.t_IrBinder) (kd : Vuna_dIr_dModel.t_Ir) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__490) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__490).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__490).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_mDetachedExpr (fuel - 1)) r) kd) (dtb__490).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1094 "Vuna/Ir/Cps.vuna"
let v_mSym = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__491) -> (match dtb__491 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsSelf -> v_irMSelfName
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsHandle -> v_irMHandleName
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsPerform -> v_irMPerformName
  | _ -> mc0
)
  | _ -> mc0
))

# 1100 "Vuna/Ir/Cps.vuna"
let rec v_mSyms = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__492) -> (Vuna_dIr_dModel.C_Ir_IrRt ((v_mSym dtb__492)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__493, dtb__494) -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((v_mSym dtb__493), ((v_mListS (fuel - 1)) dtb__494)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__495, dtb__496, dtb__497, dtb__498) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__495, dtb__496, B_dData_dMaybe.C_Maybe_Nothing, ((v_mListS (fuel - 1)) dtb__498)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__499, dtb__500, dtb__501, dtb__502) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mSyms (fuel - 1)) dtb__499), dtb__500, dtb__501, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__503, dtb__504, dtb__505, dtb__506) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mSyms (fuel - 1)) dtb__503), dtb__504, ((v_mFieldsS (fuel - 1)) dtb__505), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__507, dtb__508, dtb__509) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__507, dtb__508, ((v_mSyms (fuel - 1)) dtb__509)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__510, dtb__511, dtb__512) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__510, ((v_mSyms (fuel - 1)) dtb__511), ((v_mSyms (fuel - 1)) dtb__512)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__513, dtb__514, dtb__515) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__513, dtb__514, ((v_mSyms (fuel - 1)) dtb__515)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__516, dtb__517, dtb__518) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mSyms (fuel - 1)) dtb__517), ((v_mSyms (fuel - 1)) dtb__518)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__519, dtb__520, dtb__521) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mSyms (fuel - 1)) dtb__519), ((v_mSyms (fuel - 1)) dtb__520), ((v_mSyms (fuel - 1)) dtb__521)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__522, dtb__523, dtb__524, dtb__525) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__522, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mSyms (fuel - 1)) dtb__524), ((v_mSymsAltsM (fuel - 1)) dtb__525)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__526, dtb__527, dtb__528, dtb__529, dtb__530) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mSyms (fuel - 1)) dtb__526), dtb__527, ((v_mSymsAltMM (fuel - 1)) dtb__528), ((v_mSymsAltMM (fuel - 1)) dtb__529), ((v_mSymsAltMM (fuel - 1)) dtb__530)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__531) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mListS (fuel - 1)) dtb__531)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__532, dtb__533, dtb__534, dtb__535, dtb__536) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__532, dtb__533, dtb__534, dtb__535, ((v_mSyms (fuel - 1)) dtb__536)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__537) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__538) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__539) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__540) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__541) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__542) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__543) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1128 "Vuna/Ir/Cps.vuna"
and v_mListS = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__544, dtb__545) -> (Core.C_List__x58__x58_ (((v_mSyms (fuel - 1)) dtb__544), ((v_mListS (fuel - 1)) dtb__545)))
  | _ -> failwith "DT: impossible branch"
)))
# 1137 "Vuna/Ir/Cps.vuna"
and v_mFieldsS = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__546, dtb__547) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__546); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mSyms (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__546)) }, ((v_mFieldsS (fuel - 1)) dtb__547)))
  | _ -> failwith "DT: impossible branch"
)))
# 1146 "Vuna/Ir/Cps.vuna"
and v_mSymsAltsM = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__548, dtb__549) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__548).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__548).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mSyms (fuel - 1)) (dtb__548).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mSymsAltsM (fuel - 1)) dtb__549)))
  | _ -> failwith "DT: impossible branch"
)))
# 1155 "Vuna/Ir/Cps.vuna"
and v_mSymsAltMM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__550) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__550).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__550).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mSyms (fuel - 1)) (dtb__550).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1164 "Vuna/Ir/Cps.vuna"
let v_mDoneCont = (let v = ((v_mkBinderAt (v_cpsFixedId 5)) "__mDoneV") in (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (v, Core.C_List_Nil)), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (v_irMDoneName)), (Vuna_dIr_dModel.C_Ir_IrVar (v)))))))

# 1173 "Vuna/Ir/Cps.vuna"
let rec v_mTrampolineBody = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__551, dtb__552, dtb__553) -> (match dtb__552 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__554, dtb__555, dtb__556) -> (match dtb__555 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__557, dtb__558, dtb__559) -> (match dtb__558 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__560) -> (if (dtb__560 = v_runThunkName) then (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (v_irMRunName)), ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__560))) (Core.C_List__x58__x58_ (dtb__559, (Core.C_List__x58__x58_ (dtb__556, (Core.C_List__x58__x58_ (v_mDoneCont, Core.C_List_Nil))))))))))) else (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0))))
  | _ -> (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0)))
)
  | _ -> (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0)))
)
  | _ -> (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0)))
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__561, dtb__562, dtb__563) -> (match ((v_mTrampolineBody mc0) dtb__563) with
  | B_dData_dResult.C_Result_Err (dtb__564) -> (B_dData_dResult.C_Result_Err (dtb__564))
  | B_dData_dResult.C_Result_Ok (dtb__565) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrCast (dtb__561, dtb__562, dtb__565))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__566, dtb__567, dtb__568) -> (match ((v_mTrampolineBody mc0) dtb__568) with
  | B_dData_dResult.C_Result_Err (dtb__569) -> (B_dData_dResult.C_Result_Err (dtb__569))
  | B_dData_dResult.C_Result_Ok (dtb__570) -> (B_dData_dResult.C_Result_Ok ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__566, dtb__567, dtb__570))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (B_dData_dResult.C_Result_Err (("machine CPS: unexpected trampoline shape: " ^ mc0)))
))

# 1196 "Vuna/Ir/Cps.vuna"
let v_mBodyOf = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__571) -> dtb__571
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrInt (0))
  | _ -> failwith "DT: impossible branch"
))

# 1206 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_defArities = (fun (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match ds with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__572, dtb__573) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName dtb__572); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dIr_dModel.v_irDefArity dtb__572) }, ((v_defArities (fuel - 1)) dtb__573)))
  | _ -> failwith "DT: impossible branch"
)))

# 1215 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_defSigs = (fun (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match ds with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__574, dtb__575) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName dtb__574); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dIr_dModel.v_irDefTy dtb__574) }, ((v_defSigs (fuel - 1)) dtb__575)))
  | _ -> failwith "DT: impossible branch"
)))

# 1224 "Vuna/Ir/Cps.vuna"
let v_handlerTables = (fun (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> { f_HandlerTables_htArities = ((v_defArities fuel) ds); f_HandlerTables_htSigs = ((v_defSigs fuel) ds) })

# 1227 "Vuna/Ir/Cps.vuna"
let rec v_arityOf = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__576, dtb__577) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__576) = mc1) then (B_dData_dTuple_dOps.v_secondOf dtb__576) else ((v_arityOf dtb__577) mc1))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1231 "Vuna/Ir/Cps.vuna"
let rec v_sigOf = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__578, dtb__579) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__578) = mc1) then (B_dData_dTuple_dOps.v_secondOf dtb__578) else ((v_sigOf dtb__579) mc1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1235 "Vuna/Ir/Cps.vuna"
let rec v_funArity = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__580, dtb__581) -> (1 + (v_funArity dtb__581))
  | _ -> 0
))

# 1239 "Vuna/Ir/Cps.vuna"
let rec v_funResult = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__582, dtb__583) -> (v_funResult dtb__583)
  | _ -> mc0
))

# 1243 "Vuna/Ir/Cps.vuna"
let v_isFunTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__584, dtb__585) -> true
  | _ -> false
))

# 1261 "Vuna/Ir/Cps.vuna"
let rec v_sameIrTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) (mc1 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__586, dtb__587) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__588, dtb__589) -> (if ((v_sameIrTy dtb__586) dtb__588) then ((v_sameIrTy dtb__587) dtb__589) else false)
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__590, dtb__591) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__592, dtb__593) -> (if (dtb__590 = dtb__592) then ((v_sameIrTyList dtb__591) dtb__593) else false)
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__594) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__595) -> ((v_sameIrTy dtb__594) dtb__595)
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__596) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__597) -> ((v_sameIrTy dtb__596) dtb__597)
  | _ -> false
)
  | Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__598) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__599) -> (dtb__598 = dtb__599)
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
# 1275 "Vuna/Ir/Cps.vuna"
and v_sameIrTyList = (fun (mc0 : Vuna_dIr_dModel.t_IrTy Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrTy Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__600, dtb__601) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__602, dtb__603) -> (if ((v_sameIrTy dtb__600) dtb__602) then ((v_sameIrTyList dtb__601) dtb__603) else false)
  | _ -> false
)
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 888 "Vuna/Ir/Cps.vuna"
let rec v_contIndexGo = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrTy) (mc2 : Vuna_dIr_dModel.t_IrTy) -> (match mc2 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__604, dtb__605) -> (if (if (v_isFunTy dtb__604) then ((v_sameIrTy (v_funResult dtb__604)) mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else (((v_contIndexGo (mc0 + 1)) mc1) dtb__605))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 884 "Vuna/Ir/Cps.vuna"
let v_contIndexInSig = (fun (ty : Vuna_dIr_dModel.t_IrTy) -> (((v_contIndexGo 0) (v_funResult ty)) ty))

# 1255 "Vuna/Ir/Cps.vuna"
let rec v_clauseTySearch = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) (mc1 : Vuna_dIr_dModel.t_IrTy) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__606, dtb__607) -> (if (if (v_isFunTy dtb__606) then ((v_sameIrTy (v_funResult dtb__606)) mc0) else false) then true else ((v_clauseTySearch mc0) dtb__607))
  | _ -> false
))

# 1251 "Vuna/Ir/Cps.vuna"
let v_isClauseTy = (fun (ty : Vuna_dIr_dModel.t_IrTy) -> ((v_clauseTySearch (v_funResult ty)) ty))

# 1285 "Vuna/Ir/Cps.vuna"
let rec v_hasClauseParam = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__608, dtb__609) -> (if (v_isClauseTy dtb__608) then true else (v_hasClauseParam dtb__609))
  | _ -> false
))

# 1281 "Vuna/Ir/Cps.vuna"
let v_isHandlerCombinatorTy = (fun (ty : Vuna_dIr_dModel.t_IrTy) -> (if (if ((v_funArity ty) >= 2) then (v_isEffResultTy (B_dData_dMaybe.C_Maybe_Just ((v_funResult ty)))) else false) then (v_hasClauseParam ty) else false))

# 1291 "Vuna/Ir/Cps.vuna"
let v_isCoreHandleCombinator = (fun (n : string) -> (if (if (if (if (if (if (if (if (if (n = "Base.Effect.Core.handleCore") then true else (n = "Base.Effect.Core.handleCoreAt")) then true else (n = "Base.Effect.Core.handleCoreLin")) then true else (n = "Base.Effect.Core.handleWith")) then true else (n = "Base.Effect.Core.handleWithAt")) then true else (n = "Core.handleCoreId")) then true else (n = "Core.handleCoreAtId")) then true else (n = "Base.Effect.Core.handleCoreLinId")) then true else (n = "Base.Effect.Core.handleWithId")) then true else (n = "Base.Effect.Core.handleWithAtId")))

# 1311 "Vuna/Ir/Cps.vuna"
let v_isHandleCombinator = (fun (t : t_HandlerTables) (n : string) -> (match ((v_sigOf (t).f_HandlerTables_htSigs) n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__610) -> (if ((v_funArity dtb__610) = 0) then (v_isCoreHandleCombinator n) else (if (v_isHandlerCombinatorTy dtb__610) then true else (v_isCoreHandleCombinator n)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_isCoreHandleCombinator n)
  | _ -> failwith "DT: impossible branch"
))

# 1321 "Vuna/Ir/Cps.vuna"
let v_clauseArityOf = (fun (t : t_HandlerTables) (n : string) -> (match ((v_sigOf (t).f_HandlerTables_htSigs) n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__611) -> (if ((v_funArity dtb__611) > 0) then (v_funArity dtb__611) else ((v_arityOf (t).f_HandlerTables_htArities) n))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_arityOf (t).f_HandlerTables_htArities) n)
  | _ -> failwith "DT: impossible branch"
))

# 1327 "Vuna/Ir/Cps.vuna"
let v_isClauseGlobal = (fun (t : t_HandlerTables) (n : string) -> (match ((v_sigOf (t).f_HandlerTables_htSigs) n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__612) -> (if ((v_funArity dtb__612) > 0) then (v_isClauseTy dtb__612) else (((v_arityOf (t).f_HandlerTables_htArities) n) >= 2))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_arityOf (t).f_HandlerTables_htArities) n) >= 2)
  | _ -> failwith "DT: impossible branch"
))

# 1350 "Vuna/Ir/Cps.vuna"
let rec v_lenOf = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__613, dtb__614) -> (1 + (v_lenOf dtb__614))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 894 "Vuna/Ir/Cps.vuna"
let v_lastTwoSplit = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (let rt = (v_runtimeBinders bs) in (match rt with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (match ((((v_findRuntimeBinderIdx 0) 0) ((v_lenOf rt) - 1)) bs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__615) -> ((v_splitAtBinder dtb__615) bs)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
)))

# 870 "Vuna/Ir/Cps.vuna"
let v_clauseSplit = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_lastTwoSplit mc1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__616) -> (match (v_contIndexInSig dtb__616) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__617) -> (if (dtb__617 < (v_lenOf (v_runtimeBinders mc1))) then (match ((((v_findRuntimeBinderIdx 0) 0) dtb__617) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__618) -> ((v_splitAtBinder dtb__618) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_lastTwoSplit mc1)
  | _ -> failwith "DT: impossible branch"
) else (v_lastTwoSplit mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_lastTwoSplit mc1)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 843 "Vuna/Ir/Cps.vuna"
let v_splitClauseParams = (fun (sigTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match ((v_clauseSplit sigTy) bs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__619) -> (B_dData_dMaybe.C_Maybe_Just (dtb__619))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_splitClauseParamsLegacy 0) Core.C_List_Nil) bs)
  | _ -> failwith "DT: impossible branch"
))

# 1354 "Vuna/Ir/Cps.vuna"
let v_fuelOf = (fun (_u : Vuna_dIr_dModel.t_Ir Core.t_List) -> 1)

# 1333 "Vuna/Ir/Cps.vuna"
let rec v_clauseGlobals = (fun (t : t_HandlerTables) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if ((v_fuelOf args) <= 0) then Core.C_List_Nil else (match args with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__620, dtb__621) -> (match dtb__620 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__622) -> (if (if ((v_isClauseGlobal t) dtb__622) then (((v_clauseArityOf t) dtb__622) >= 2) else false) then (Core.C_List__x58__x58_ (dtb__622, ((v_clauseGlobals t) dtb__621))) else ((v_clauseGlobals t) dtb__621))
  | _ -> (let nd_uscrut5 = (v_flattenApp dtb__620) in (match nd_uscrut5 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__623; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__624 } -> (match dtb__623 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__625) -> (if (if ((v_isClauseGlobal t) dtb__625) then ((((v_clauseArityOf t) dtb__625) - (v_lenOf dtb__624)) >= 2) else false) then (Core.C_List__x58__x58_ (dtb__625, ((v_clauseGlobals t) dtb__621))) else ((v_clauseGlobals t) dtb__621))
  | _ -> ((v_clauseGlobals t) dtb__621)
)
  | _ -> failwith "DT: impossible branch"
))
)
  | _ -> failwith "DT: impossible branch"
)))

# 1357 "Vuna/Ir/Cps.vuna"
let rec v_collectHandlerGlobals = (fun (t : t_HandlerTables) (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then Core.C_List_Nil else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__626, dtb__627, dtb__628) -> (let p = (v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let here = (match head with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__629) -> (if ((v_isHandleCombinator t) dtb__629) then ((v_clauseGlobals t) args) else Core.C_List_Nil)
  | _ -> Core.C_List_Nil
) in ((B_dData_dList.v_append here) ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) head)) (((v_collectHandlerGlobalsList t) (fuel - 1)) args)))))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__630, dtb__631, dtb__632, dtb__633) -> (((v_collectHandlerGlobalsList t) (fuel - 1)) dtb__633)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__634, dtb__635, dtb__636, dtb__637) -> (((v_collectHandlerGlobals t) (fuel - 1)) dtb__634)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__638, dtb__639, dtb__640, dtb__641) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__638)) (((v_collectHandlerGlobalsFields t) (fuel - 1)) dtb__640))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__642, dtb__643) -> (((v_collectHandlerGlobalsList t) (fuel - 1)) dtb__643)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__644, dtb__645, dtb__646) -> (((v_collectHandlerGlobals t) (fuel - 1)) dtb__646)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__647, dtb__648, dtb__649) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__648)) (((v_collectHandlerGlobals t) (fuel - 1)) dtb__649))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__650, dtb__651, dtb__652) -> (((v_collectHandlerGlobals t) (fuel - 1)) dtb__652)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__653, dtb__654, dtb__655) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__653)) ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__654)) (((v_collectHandlerGlobals t) (fuel - 1)) dtb__655)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__656, dtb__657, dtb__658, dtb__659) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__658)) (((v_collectHandlerGlobalsAlts t) (fuel - 1)) dtb__659))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__660, dtb__661, dtb__662, dtb__663, dtb__664) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__660)) ((B_dData_dList.v_append (((v_collectHandlerGlobalsAltM t) (fuel - 1)) dtb__662)) ((B_dData_dList.v_append (((v_collectHandlerGlobalsAltM t) (fuel - 1)) dtb__663)) (((v_collectHandlerGlobalsAltM t) (fuel - 1)) dtb__664))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__665) -> (((v_collectHandlerGlobalsList t) (fuel - 1)) dtb__665)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__666, dtb__667, dtb__668, dtb__669, dtb__670) -> (((v_collectHandlerGlobals t) (fuel - 1)) dtb__670)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__671) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__672) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__673) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__674) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__675) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__676) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__677) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__678) -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
# 1394 "Vuna/Ir/Cps.vuna"
and v_collectHandlerGlobalsList = (fun (t : t_HandlerTables) (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__679, dtb__680) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) dtb__679)) (((v_collectHandlerGlobalsList t) (fuel - 1)) dtb__680))
  | _ -> failwith "DT: impossible branch"
)))
# 1403 "Vuna/Ir/Cps.vuna"
and v_collectHandlerGlobalsFields = (fun (t : t_HandlerTables) (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__681, dtb__682) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__681))) (((v_collectHandlerGlobalsFields t) (fuel - 1)) dtb__682))
  | _ -> failwith "DT: impossible branch"
)))
# 1412 "Vuna/Ir/Cps.vuna"
and v_collectHandlerGlobalsAlts = (fun (t : t_HandlerTables) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__683, dtb__684) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) (dtb__683).Vuna_dIr_dModel.f_IrAlt_irAltBody)) (((v_collectHandlerGlobalsAlts t) (fuel - 1)) dtb__684))
  | _ -> failwith "DT: impossible branch"
)))
# 1421 "Vuna/Ir/Cps.vuna"
and v_collectHandlerGlobalsAltM = (fun (t : t_HandlerTables) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then Core.C_List_Nil else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__685) -> (((v_collectHandlerGlobals t) (fuel - 1)) (dtb__685).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | _ -> failwith "DT: impossible branch"
)))

# 1436 "Vuna/Ir/Cps.vuna"
let rec v_collectHandleOpsDefsGo = (fun (fuel : int) (t : t_HandlerTables) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match ds with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__686, dtb__687) -> ((B_dData_dList.v_append (((v_collectHandlerGlobals t) (fuel - 1)) (v_mBodyOf dtb__686))) (((v_collectHandleOpsDefsGo (fuel - 1)) t) dtb__687))
  | _ -> failwith "DT: impossible branch"
)))

# 1430 "Vuna/Ir/Cps.vuna"
let v_collectHandleOpsDefs = (fun (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let tables = ((v_handlerTables 100000) ds) in (((v_collectHandleOpsDefsGo fuel) tables) ds)))

# 1445 "Vuna/Ir/Cps.vuna"
let rec v_memName = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__688, dtb__689) -> (if (mc0 = dtb__688) then true else ((v_memName mc0) dtb__689))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1451 "Vuna/Ir/Cps.vuna"
let v_scopedName = "Base.Effect.Core.handleScoped"

# 1456 "Vuna/Ir/Cps.vuna"
let v_scopedDirectName = "Base.Effect.Core.handleScopedDirect"

# 1459 "Vuna/Ir/Cps.vuna"
let v_selfName = "Base.Effect.Core.handleSelf"

# 1462 "Vuna/Ir/Cps.vuna"
let v_scopeName = "Base.Effect.Core.scope"

# 1465 "Vuna/Ir/Cps.vuna"
let v_cleanupPushName = "Base.Effect.Core.pushCleanup"

# 1468 "Vuna/Ir/Cps.vuna"
let v_cleanupPopName = "Base.Effect.Core.popCleanup"

# 1471 "Vuna/Ir/Cps.vuna"
let rec v_mScopedCalls = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__690, dtb__691, dtb__692) -> (let f1 = (((v_mScopedCalls (fuel - 1)) rs) dtb__691) in (let a1 = (((v_mScopedCalls (fuel - 1)) rs) dtb__692) in (match f1 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__693) -> (if (if (dtb__693 = v_scopedName) then true else (dtb__693 = v_scopedDirectName)) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrVar (rs)), a1)) else (if (dtb__693 = v_selfName) then (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrVar (rs)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrGlobal (v_scopeName)), a1)))) else (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), f1, a1))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), f1, a1))
)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__694, dtb__695) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__694, (((v_mScopedList (fuel - 1)) rs) dtb__695)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__696, dtb__697, dtb__698, dtb__699) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__696, dtb__697, B_dData_dMaybe.C_Maybe_Nothing, (((v_mScopedList (fuel - 1)) rs) dtb__699)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__700, dtb__701, dtb__702, dtb__703) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_mScopedCalls (fuel - 1)) rs) dtb__700), dtb__701, dtb__702, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__704, dtb__705, dtb__706, dtb__707) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_mScopedCalls (fuel - 1)) rs) dtb__704), dtb__705, (((v_mScopedFields (fuel - 1)) rs) dtb__706), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__708, dtb__709, dtb__710) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__708, dtb__709, (((v_mScopedCalls (fuel - 1)) rs) dtb__710)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__711, dtb__712, dtb__713) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__711, (((v_mScopedCalls (fuel - 1)) rs) dtb__712), (((v_mScopedCalls (fuel - 1)) rs) dtb__713)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__714, dtb__715, dtb__716) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__714, dtb__715, (((v_mScopedCalls (fuel - 1)) rs) dtb__716)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__717, dtb__718, dtb__719) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_mScopedCalls (fuel - 1)) rs) dtb__717), (((v_mScopedCalls (fuel - 1)) rs) dtb__718), (((v_mScopedCalls (fuel - 1)) rs) dtb__719)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__720, dtb__721, dtb__722, dtb__723) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__720, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (((v_mScopedCalls (fuel - 1)) rs) dtb__722), (((v_mScopedAlts (fuel - 1)) rs) dtb__723)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__724, dtb__725, dtb__726, dtb__727, dtb__728) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_mScopedCalls (fuel - 1)) rs) dtb__724), dtb__725, (((v_mScopedAltM (fuel - 1)) rs) dtb__726), (((v_mScopedAltM (fuel - 1)) rs) dtb__727), (((v_mScopedAltM (fuel - 1)) rs) dtb__728)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__729) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany ((((v_mScopedList (fuel - 1)) rs) dtb__729)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__730, dtb__731, dtb__732, dtb__733, dtb__734) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__730, dtb__731, dtb__732, dtb__733, (((v_mScopedCalls (fuel - 1)) rs) dtb__734)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__735) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__736) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__737) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__738) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__739) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__740) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__741) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__742) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1505 "Vuna/Ir/Cps.vuna"
and v_mScopedList = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__743, dtb__744) -> (Core.C_List__x58__x58_ ((((v_mScopedCalls (fuel - 1)) rs) dtb__743), (((v_mScopedList (fuel - 1)) rs) dtb__744)))
  | _ -> failwith "DT: impossible branch"
)))
# 1514 "Vuna/Ir/Cps.vuna"
and v_mScopedFields = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__745, dtb__746) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__745); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_mScopedCalls (fuel - 1)) rs) (B_dData_dTuple_dOps.v_secondOf dtb__745)) }, (((v_mScopedFields (fuel - 1)) rs) dtb__746)))
  | _ -> failwith "DT: impossible branch"
)))
# 1523 "Vuna/Ir/Cps.vuna"
and v_mScopedAlts = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__747, dtb__748) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__747).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__747).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_mScopedCalls (fuel - 1)) rs) (dtb__747).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, (((v_mScopedAlts (fuel - 1)) rs) dtb__748)))
  | _ -> failwith "DT: impossible branch"
)))
# 1532 "Vuna/Ir/Cps.vuna"
and v_mScopedAltM = (fun (fuel : int) (rs : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__749) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__749).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__749).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_mScopedCalls (fuel - 1)) rs) (dtb__749).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 826 "Vuna/Ir/Cps.vuna"
let rec v_mHandlerLam = (fun (fuel : int) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (match (v_mResumption bs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrLam (bs, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mHandlers (fuel - 1)) body)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__750) -> (let kd = (v_mFreshTailK fuel) in (let rs = (v_mFreshR fuel) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append bs) (Core.C_List__x58__x58_ (kd, (Core.C_List__x58__x58_ (rs, Core.C_List_Nil))))), B_dData_dMaybe.C_Maybe_Nothing, (((v_mScopedCalls (fuel - 1)) rs) ((((v_mCps (fuel - 1)) dtb__750) (Vuna_dIr_dModel.C_Ir_IrVar (kd))) body))))))
  | _ -> failwith "DT: impossible branch"
))
# 1030 "Vuna/Ir/Cps.vuna"
and v_mListH = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__751, dtb__752) -> (Core.C_List__x58__x58_ (((v_mHandlers (fuel - 1)) dtb__751), ((v_mListH (fuel - 1)) dtb__752)))
  | _ -> failwith "DT: impossible branch"
)))
# 1039 "Vuna/Ir/Cps.vuna"
and v_mFieldsH = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__753, dtb__754) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__753); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mHandlers (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__753)) }, ((v_mFieldsH (fuel - 1)) dtb__754)))
  | _ -> failwith "DT: impossible branch"
)))
# 1048 "Vuna/Ir/Cps.vuna"
and v_mHandlers = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__755, dtb__756, dtb__757) -> (((v_mHandlerLam (fuel - 1)) dtb__755) dtb__757)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__758, dtb__759, dtb__760, dtb__761) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__758, dtb__759, B_dData_dMaybe.C_Maybe_Nothing, ((v_mListH (fuel - 1)) dtb__761)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__762, dtb__763, dtb__764, dtb__765) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mHandlers (fuel - 1)) dtb__762), dtb__763, dtb__764, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__766, dtb__767, dtb__768, dtb__769) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mHandlers (fuel - 1)) dtb__766), dtb__767, ((v_mFieldsH (fuel - 1)) dtb__768), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__770, dtb__771) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__770, ((v_mListH (fuel - 1)) dtb__771)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__772, dtb__773, dtb__774) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__772, dtb__773, ((v_mHandlers (fuel - 1)) dtb__774)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__775, dtb__776, dtb__777) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__775, ((v_mHandlers (fuel - 1)) dtb__776), ((v_mHandlers (fuel - 1)) dtb__777)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__778, dtb__779, dtb__780) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mHandlers (fuel - 1)) dtb__779), ((v_mHandlers (fuel - 1)) dtb__780)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__781, dtb__782, dtb__783) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mHandlers (fuel - 1)) dtb__781), ((v_mHandlers (fuel - 1)) dtb__782), ((v_mHandlers (fuel - 1)) dtb__783)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__784, dtb__785, dtb__786, dtb__787) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__784, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mHandlers (fuel - 1)) dtb__786), ((v_mHandlersAlts (fuel - 1)) dtb__787)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__788, dtb__789, dtb__790, dtb__791, dtb__792) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mHandlers (fuel - 1)) dtb__788), dtb__789, ((v_mHandlersAltM (fuel - 1)) dtb__790), ((v_mHandlersAltM (fuel - 1)) dtb__791), ((v_mHandlersAltM (fuel - 1)) dtb__792)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__793) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mListH (fuel - 1)) dtb__793)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__794, dtb__795, dtb__796, dtb__797, dtb__798) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__794, dtb__795, dtb__796, dtb__797, ((v_mHandlers (fuel - 1)) dtb__798)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__799) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__800) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__801) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__802) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__803) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__804) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__805) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__806) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1076 "Vuna/Ir/Cps.vuna"
and v_mHandlersAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__807, dtb__808) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__807).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__807).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mHandlers (fuel - 1)) (dtb__807).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mHandlersAlts (fuel - 1)) dtb__808)))
  | _ -> failwith "DT: impossible branch"
)))
# 1085 "Vuna/Ir/Cps.vuna"
and v_mHandlersAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__809) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__809).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__809).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mHandlers (fuel - 1)) (dtb__809).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1541 "Vuna/Ir/Cps.vuna"
let rec v_lastBinderOf = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__810, dtb__811) -> (match dtb__811 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__810))
  | _ -> (v_lastBinderOf dtb__811)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1566 "Vuna/Ir/Cps.vuna"
let v_mHandlerFun = (fun (sigTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (fuel : int) (body : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then body else (match body with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__812, dtb__813, dtb__814) -> (let nd_uscrut6 = ((v_splitClauseParams sigTy) dtb__812) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__815) -> (match dtb__815 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__816; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__817; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__818 } -> (let kd = (v_mFreshTailK fuel) in (let rs = (v_mFreshR fuel) in (match dtb__817 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__816) (Core.C_List__x58__x58_ (kd, (Core.C_List__x58__x58_ (rs, Core.C_List_Nil))))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (((v_mScopedCalls (fuel - 1)) rs) ((((v_mCps (fuel - 1)) dtb__818) (Vuna_dIr_dModel.C_Ir_IrVar (kd))) dtb__814))))
  | _ -> (let answer = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__817, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (((v_mScopedCalls (fuel - 1)) rs) ((((v_mDetachedExpr (fuel - 1)) dtb__818) (Vuna_dIr_dModel.C_Ir_IrVar (kd))) dtb__814)))) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__816) (Core.C_List__x58__x58_ (kd, (Core.C_List__x58__x58_ (rs, Core.C_List_Nil))))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrVar (kd)), answer)))))
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> body
  | _ -> failwith "DT: impossible branch"
))
  | _ -> body
)))

# 1595 "Vuna/Ir/Cps.vuna"
let v_lamRuntimeArity = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__819, dtb__820, dtb__821) -> (v_lenOf (v_runtimeBinders dtb__819))
  | _ -> mc0
))

# 1638 "Vuna/Ir/Cps.vuna"
let v_isContBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (let n = (v_mBNameText (b).Vuna_dIr_dModel.f_IrBinder_irBinderName) in (if (if ((B_dData_dString.v_startsWith "__cpsK") n) then true else ((B_dData_dString.v_startsWith "__mchTK") n)) then true else ((B_dData_dString.v_startsWith "__mchK") n))))

# 1644 "Vuna/Ir/Cps.vuna"
let rec v_mApplys = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__822, dtb__823, dtb__824) -> (match dtb__823 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__825) -> (if (v_isContBinder dtb__825) then (Vuna_dIr_dModel.C_Ir_IrRtApp (v_irMApplyName, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (dtb__825)), (Core.C_List__x58__x58_ (((v_mApplys (fuel - 1)) dtb__824), Core.C_List_Nil)))))) else (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mApplys (fuel - 1)) dtb__823), ((v_mApplys (fuel - 1)) dtb__824))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mApplys (fuel - 1)) dtb__823), ((v_mApplys (fuel - 1)) dtb__824)))
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__826, dtb__827) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__826, ((v_mApplysList (fuel - 1)) dtb__827)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__828, dtb__829, dtb__830, dtb__831) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__828, dtb__829, B_dData_dMaybe.C_Maybe_Nothing, ((v_mApplysList (fuel - 1)) dtb__831)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__832, dtb__833, dtb__834, dtb__835) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mApplys (fuel - 1)) dtb__832), dtb__833, dtb__834, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__836, dtb__837, dtb__838, dtb__839) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mApplys (fuel - 1)) dtb__836), dtb__837, ((v_mApplysFields (fuel - 1)) dtb__838), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__840, dtb__841, dtb__842) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__840, dtb__841, ((v_mApplys (fuel - 1)) dtb__842)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__843, dtb__844, dtb__845) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__843, ((v_mApplys (fuel - 1)) dtb__844), ((v_mApplys (fuel - 1)) dtb__845)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__846, dtb__847, dtb__848) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__846, dtb__847, ((v_mApplys (fuel - 1)) dtb__848)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__849, dtb__850, dtb__851) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mApplys (fuel - 1)) dtb__849), ((v_mApplys (fuel - 1)) dtb__850), ((v_mApplys (fuel - 1)) dtb__851)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__852, dtb__853, dtb__854, dtb__855) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__852, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mApplys (fuel - 1)) dtb__854), ((v_mApplysAlts (fuel - 1)) dtb__855)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__856, dtb__857, dtb__858, dtb__859, dtb__860) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mApplys (fuel - 1)) dtb__856), dtb__857, ((v_mApplysAltM (fuel - 1)) dtb__858), ((v_mApplysAltM (fuel - 1)) dtb__859), ((v_mApplysAltM (fuel - 1)) dtb__860)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__861) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mApplysList (fuel - 1)) dtb__861)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__862, dtb__863, dtb__864, dtb__865, dtb__866) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__862, dtb__863, dtb__864, dtb__865, ((v_mApplys (fuel - 1)) dtb__866)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__867) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__868) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__869) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__870) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__871) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__872) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__873) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__874) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1675 "Vuna/Ir/Cps.vuna"
and v_mApplysList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__875, dtb__876) -> (Core.C_List__x58__x58_ (((v_mApplys (fuel - 1)) dtb__875), ((v_mApplysList (fuel - 1)) dtb__876)))
  | _ -> failwith "DT: impossible branch"
)))
# 1684 "Vuna/Ir/Cps.vuna"
and v_mApplysFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__877, dtb__878) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__877); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mApplys (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__877)) }, ((v_mApplysFields (fuel - 1)) dtb__878)))
  | _ -> failwith "DT: impossible branch"
)))
# 1693 "Vuna/Ir/Cps.vuna"
and v_mApplysAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__879, dtb__880) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__879).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__879).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mApplys (fuel - 1)) (dtb__879).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mApplysAlts (fuel - 1)) dtb__880)))
  | _ -> failwith "DT: impossible branch"
)))
# 1702 "Vuna/Ir/Cps.vuna"
and v_mApplysAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__881) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__881).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__881).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mApplys (fuel - 1)) (dtb__881).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1717 "Vuna/Ir/Cps.vuna"
let rec v_mMarked = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (let nd_uscrut2 = e in (match nd_uscrut2 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__882) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__883) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__884) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__885) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__886) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__887) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__888) -> e
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__889) -> e
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__890, dtb__891, dtb__892, dtb__893, dtb__894) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__890, dtb__891, dtb__892, dtb__893, ((v_mMarked (fuel - 1)) dtb__894)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__895) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mMarkedList (fuel - 1)) dtb__895)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__896, dtb__897, dtb__898, dtb__899, dtb__900) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mMarked (fuel - 1)) dtb__896), dtb__897, ((v_mMarkedAltM (fuel - 1)) dtb__898), ((v_mMarkedAltM (fuel - 1)) dtb__899), ((v_mMarkedAltM (fuel - 1)) dtb__900)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__901, dtb__902, dtb__903, dtb__904) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__901, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mMarked (fuel - 1)) dtb__903), ((v_mMarkedAlts (fuel - 1)) dtb__904)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__905, dtb__906, dtb__907) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mMarked (fuel - 1)) dtb__905), ((v_mMarked (fuel - 1)) dtb__906), ((v_mMarked (fuel - 1)) dtb__907)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__908, dtb__909, dtb__910) -> (match dtb__909 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__911, dtb__912, dtb__913) -> (match dtb__912 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__914) -> (match dtb__914 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__915) -> (match dtb__915 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf -> (match dtb__910 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__916, dtb__917, dtb__918) -> (match dtb__916 with
  | Core.C_List__x58__x58_ (dtb__919, dtb__920) -> (match dtb__920 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (v_irMRunName)), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf)))), ((v_mMarked (fuel - 1)) dtb__913))), v_mDoneCont))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__909), ((v_mMarked (fuel - 1)) dtb__910)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__909), ((v_mMarked (fuel - 1)) dtb__910)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__909), ((v_mMarked (fuel - 1)) dtb__910)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__909), ((v_mMarked (fuel - 1)) dtb__910)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__909), ((v_mMarked (fuel - 1)) dtb__910)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__909), ((v_mMarked (fuel - 1)) dtb__910)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_mMarked (fuel - 1)) dtb__909), ((v_mMarked (fuel - 1)) dtb__910)))
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__921, dtb__922, dtb__923) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__921, ((v_mMarked (fuel - 1)) dtb__922), ((v_mMarked (fuel - 1)) dtb__923)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__924, dtb__925, dtb__926) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__924, dtb__925, ((v_mMarked (fuel - 1)) dtb__926)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__927, dtb__928, dtb__929, dtb__930) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mMarked (fuel - 1)) dtb__927), dtb__928, ((v_mMarkedFields (fuel - 1)) dtb__929), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__931, dtb__932, dtb__933, dtb__934) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mMarked (fuel - 1)) dtb__931), dtb__932, dtb__933, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__935, dtb__936, dtb__937, dtb__938) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__935, dtb__936, B_dData_dMaybe.C_Maybe_Nothing, ((v_mMarkedList (fuel - 1)) dtb__938)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__939, dtb__940) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__939, ((v_mMarkedList (fuel - 1)) dtb__940)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__941, dtb__942, dtb__943) -> (if (if (v_isEffContLambda dtb__942) then (Core.v_not (v_isEffThunkBody dtb__943)) else false) then (((((v_mEffContLambda (fuel - 1)) v_mNoResumption) dtb__941) dtb__942) dtb__943) else (Vuna_dIr_dModel.C_Ir_IrLam (dtb__941, dtb__942, ((v_mMarked (fuel - 1)) dtb__943))))
  | _ -> failwith "DT: impossible branch"
))))
# 1747 "Vuna/Ir/Cps.vuna"
and v_mMarkedList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__944, dtb__945) -> (Core.C_List__x58__x58_ (((v_mMarked (fuel - 1)) dtb__944), ((v_mMarkedList (fuel - 1)) dtb__945)))
  | _ -> failwith "DT: impossible branch"
)))
# 1756 "Vuna/Ir/Cps.vuna"
and v_mMarkedFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__946, dtb__947) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__946); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mMarked (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__946)) }, ((v_mMarkedFields (fuel - 1)) dtb__947)))
  | _ -> failwith "DT: impossible branch"
)))
# 1765 "Vuna/Ir/Cps.vuna"
and v_mMarkedAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__948, dtb__949) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__948).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__948).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mMarked (fuel - 1)) (dtb__948).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mMarkedAlts (fuel - 1)) dtb__949)))
  | _ -> failwith "DT: impossible branch"
)))
# 1774 "Vuna/Ir/Cps.vuna"
and v_mMarkedAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__950) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__950).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__950).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mMarked (fuel - 1)) (dtb__950).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1783 "Vuna/Ir/Cps.vuna"
let v_mMarkedDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__951, dtb__952, dtb__953, dtb__954, dtb__955, dtb__956, dtb__957, dtb__958) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__951, dtb__952, dtb__953, dtb__954, ((v_mMarked (v_cpsFuelOfBody dtb__955)) dtb__955), dtb__956, dtb__957, dtb__958))
  | _ -> failwith "DT: impossible branch"
))

# 1788 "Vuna/Ir/Cps.vuna"
let v_mApplysDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__959, dtb__960, dtb__961, dtb__962, dtb__963, dtb__964, dtb__965, dtb__966) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__959, dtb__960, dtb__961, dtb__962, ((v_mApplys (v_cpsFuelOfBody dtb__963)) dtb__963), dtb__964, dtb__965, dtb__966))
  | _ -> failwith "DT: impossible branch"
))

# 1798 "Vuna/Ir/Cps.vuna"
let v_machineCtl = "Base.Effect.Core.Control"

# 1550 "Vuna/Ir/Cps.vuna"
let v_mCleanupDef = (fun (n : string) (body : Vuna_dIr_dModel.t_Ir) -> (if (n = v_cleanupPushName) then (match body with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__967, dtb__968, dtb__969) -> (match (v_lastBinderOf dtb__967) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__970) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__967, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (((v_mkBinderAt (v_cpsFixedId 6)) "__mCleanU"), (Core.C_List__x58__x58_ (((v_mkBinderAt (v_cpsFixedId 7)) "__mCleanK"), Core.C_List_Nil)))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCtor (v_machineCtl, (v_machineCtl ^ ".MkPushCleanup"), B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrCtor ("Base.Effect.Core.Cleanup", "Base.Effect.Core.Cleanup.MkCleanup", B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (dtb__970)), Core.C_List_Nil)))), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (((v_mkBinderAt (v_cpsFixedId 7)) "__mCleanK"))), Core.C_List_Nil)))))))), Core.C_List_Nil))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (n = v_cleanupPopName) then (match body with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__971, dtb__972, dtb__973) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__971, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (((v_mkBinderAt (v_cpsFixedId 6)) "__mCleanU"), (Core.C_List__x58__x58_ (((v_mkBinderAt (v_cpsFixedId 7)) "__mCleanK"), Core.C_List_Nil)))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), (Vuna_dIr_dModel.C_Ir_IrCtor (v_machineCtl, (v_machineCtl ^ ".MkPopCleanup"), B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (((v_mkBinderAt (v_cpsFixedId 7)) "__mCleanK"))), Core.C_List_Nil)))))), Core.C_List_Nil))))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)))

# 1801 "Vuna/Ir/Cps.vuna"
let v_machineCtorOf = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__974) -> (match dtb__974 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf -> (B_dData_dMaybe.C_Maybe_Just ("MkSelf"))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMHandle -> (B_dData_dMaybe.C_Maybe_Just ("MkHandle"))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMPerform -> (B_dData_dMaybe.C_Maybe_Just ("MkPerform"))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMApply -> (B_dData_dMaybe.C_Maybe_Just ("MkApply"))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMDone -> (B_dData_dMaybe.C_Maybe_Just ("MkDone"))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1814 "Vuna/Ir/Cps.vuna"
let v_machineArgsOf = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__975) -> (match dtb__975 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMPerform -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__976, dtb__977) -> (match dtb__977 with
  | Core.C_List__x58__x58_ (dtb__978, dtb__979) -> (match dtb__979 with
  | Core.C_List__x58__x58_ (dtb__980, dtb__981) -> (match dtb__981 with
  | Core.C_List__x58__x58_ (dtb__982, dtb__983) -> (match dtb__983 with
  | Core.C_List__x58__x58_ (dtb__984, dtb__985) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (dtb__980, (Core.C_List__x58__x58_ (dtb__982, (Core.C_List__x58__x58_ (dtb__984, Core.C_List_Nil))))))) dtb__985)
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
  | Core.C_List__x58__x58_ (dtb__986, dtb__987) -> (match dtb__987 with
  | Core.C_List__x58__x58_ (dtb__988, dtb__989) -> (match dtb__989 with
  | Core.C_List__x58__x58_ (dtb__990, dtb__991) -> (match dtb__991 with
  | Core.C_List__x58__x58_ (dtb__992, dtb__993) -> (match dtb__993 with
  | Core.C_List__x58__x58_ (dtb__994, dtb__995) -> (match dtb__995 with
  | Core.C_List__x58__x58_ (dtb__996, dtb__997) -> (match dtb__997 with
  | Core.C_List__x58__x58_ (dtb__998, dtb__999) -> (match dtb__999 with
  | Core.C_List__x58__x58_ (dtb__1000, dtb__1001) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (dtb__990, (Core.C_List__x58__x58_ (dtb__992, (Core.C_List__x58__x58_ (dtb__994, (Core.C_List__x58__x58_ (dtb__996, (Core.C_List__x58__x58_ (dtb__998, Core.C_List_Nil))))))))))) dtb__1001)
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

# 1822 "Vuna/Ir/Cps.vuna"
let rec v_mSteps = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1002, dtb__1003) -> (match (v_machineCtorOf dtb__1002) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1004) -> (Vuna_dIr_dModel.C_Ir_IrCtor (v_machineCtl, (String.concat "" [v_machineCtl; "."; dtb__1004]), B_dData_dMaybe.C_Maybe_Nothing, ((v_mStepsList (fuel - 1)) ((v_machineArgsOf dtb__1002) dtb__1003))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut5 = dtb__1002 in (match nd_uscrut5 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__1005) -> (match dtb__1005 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRun -> (let nd_uscrut7 = dtb__1003 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__1006, dtb__1007) -> (match dtb__1007 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrGlobal ("Base.Effect.Core.machineRun")), ((v_mSteps (fuel - 1)) dtb__1006)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1002, ((v_mStepsList (fuel - 1)) dtb__1003)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1002, ((v_mStepsList (fuel - 1)) dtb__1003)))
))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1002, ((v_mStepsList (fuel - 1)) dtb__1003)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1002, ((v_mStepsList (fuel - 1)) dtb__1003)))
))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1008, dtb__1009, dtb__1010) -> (let p = (v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1011) -> (match (v_machineCtorOf dtb__1011) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1012) -> (Vuna_dIr_dModel.C_Ir_IrCtor (v_machineCtl, (String.concat "" [v_machineCtl; "."; dtb__1012]), B_dData_dMaybe.C_Maybe_Nothing, ((v_mStepsList (fuel - 1)) ((v_machineArgsOf dtb__1011) args))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut10 = dtb__1011 in (match nd_uscrut10 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__1013) -> (match dtb__1013 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRun -> (let nd_uscrut12 = args in (match nd_uscrut12 with
  | Core.C_List__x58__x58_ (dtb__1014, dtb__1015) -> (match dtb__1015 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrGlobal ("Base.Effect.Core.machineRun")), ((v_mSteps (fuel - 1)) dtb__1014)))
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
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1016, dtb__1017, dtb__1018, dtb__1019) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1016, dtb__1017, B_dData_dMaybe.C_Maybe_Nothing, ((v_mStepsList (fuel - 1)) dtb__1019)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1020, dtb__1021, dtb__1022, dtb__1023) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_mSteps (fuel - 1)) dtb__1020), dtb__1021, dtb__1022, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1024, dtb__1025, dtb__1026, dtb__1027) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_mSteps (fuel - 1)) dtb__1024), dtb__1025, ((v_mStepsFields (fuel - 1)) dtb__1026), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1028, dtb__1029, dtb__1030) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__1028, dtb__1029, ((v_mSteps (fuel - 1)) dtb__1030)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1031, dtb__1032, dtb__1033) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1031, ((v_mSteps (fuel - 1)) dtb__1032), ((v_mSteps (fuel - 1)) dtb__1033)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1034, dtb__1035, dtb__1036) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__1034, dtb__1035, ((v_mSteps (fuel - 1)) dtb__1036)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1037, dtb__1038, dtb__1039) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_mSteps (fuel - 1)) dtb__1037), ((v_mSteps (fuel - 1)) dtb__1038), ((v_mSteps (fuel - 1)) dtb__1039)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1040, dtb__1041, dtb__1042, dtb__1043) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__1040, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), ((v_mSteps (fuel - 1)) dtb__1042), ((v_mStepsAlts (fuel - 1)) dtb__1043)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1044, dtb__1045, dtb__1046, dtb__1047, dtb__1048) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_mSteps (fuel - 1)) dtb__1044), dtb__1045, ((v_mStepsAltM (fuel - 1)) dtb__1046), ((v_mStepsAltM (fuel - 1)) dtb__1047), ((v_mStepsAltM (fuel - 1)) dtb__1048)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1049) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_mStepsList (fuel - 1)) dtb__1049)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1050, dtb__1051, dtb__1052, dtb__1053, dtb__1054) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1050, dtb__1051, dtb__1052, dtb__1053, ((v_mSteps (fuel - 1)) dtb__1054)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1055) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1056) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1057) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1058) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1059) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1060) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1061) -> e
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1062) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1875 "Vuna/Ir/Cps.vuna"
and v_mStepsList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__1063, dtb__1064) -> (Core.C_List__x58__x58_ (((v_mSteps (fuel - 1)) dtb__1063), ((v_mStepsList (fuel - 1)) dtb__1064)))
  | _ -> failwith "DT: impossible branch"
)))
# 1884 "Vuna/Ir/Cps.vuna"
and v_mStepsFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__1065, dtb__1066) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1065); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mSteps (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__1065)) }, ((v_mStepsFields (fuel - 1)) dtb__1066)))
  | _ -> failwith "DT: impossible branch"
)))
# 1893 "Vuna/Ir/Cps.vuna"
and v_mStepsAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__1067, dtb__1068) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__1067).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__1067).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mSteps (fuel - 1)) (dtb__1067).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_mStepsAlts (fuel - 1)) dtb__1068)))
  | _ -> failwith "DT: impossible branch"
)))
# 1902 "Vuna/Ir/Cps.vuna"
and v_mStepsAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1069) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__1069).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__1069).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_mSteps (fuel - 1)) (dtb__1069).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))
# 1912 "Vuna/Ir/Cps.vuna"
and v_foldAppMap = (fun (fuel : int) (acc : Vuna_dIr_dModel.t_Ir) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then acc else (match xs with
  | Core.C_List_Nil -> acc
  | Core.C_List__x58__x58_ (dtb__1070, dtb__1071) -> (((v_foldAppMap (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), acc, ((v_mSteps (fuel - 1)) dtb__1070)))) dtb__1071)
  | _ -> failwith "DT: impossible branch"
)))

# 1922 "Vuna/Ir/Cps.vuna"
let v_machineRunGlobal = "Base.Effect.Core.machineRun"

# 1927 "Vuna/Ir/Cps.vuna"
let v_machineSeedRoots = (Core.C_List__x58__x58_ (v_machineRunGlobal, (Core.C_List__x58__x58_ (v_runDetachedName, Core.C_List_Nil))))

# 1930 "Vuna/Ir/Cps.vuna"
let v_addDepOnce = (fun (d : string) (ds : string Core.t_List) -> (if ((v_memName d) ds) then ds else ((B_dData_dList.v_append ds) (Core.C_List__x58__x58_ (d, Core.C_List_Nil)))))

# 1599 "Vuna/Ir/Cps.vuna"
let v_mDef = (fun (handlers : string Core.t_List) (fuel : int) (d : Vuna_dIr_dModel.t_IrDef) -> (if (fuel <= 0) then d else (match d with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1072, dtb__1073, dtb__1074, dtb__1075, dtb__1076, dtb__1077, dtb__1078, dtb__1079) -> (let marked = ((v_memName dtb__1072) handlers) in (let h = (match ((v_mCleanupDef dtb__1072) dtb__1076) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1082) -> dtb__1082
  | B_dData_dMaybe.C_Maybe_Nothing -> (if marked then (((v_mHandlerFun dtb__1075) (fuel - 1)) dtb__1076) else dtb__1076)
  | _ -> failwith "DT: impossible branch"
) in (let ar2 = (if marked then ((v_lamRuntimeArity (dtb__1073 + 2)) h) else dtb__1073) in (let sigTy1 = (if (ar2 = dtb__1073) then dtb__1075 else B_dData_dMaybe.C_Maybe_Nothing) in (let b = ((v_mSyms (fuel - 1)) ((v_mHandlers (fuel - 1)) h)) in (let deps1 = (if ((Vuna_dIr_dAnalysis.v_irMentionsGlobal v_runDetachedName) b) then ((v_addDepOnce v_runDetachedName) dtb__1074) else dtb__1074) in (if (if (if (dtb__1072 = v_runPureName) then true else (dtb__1072 = v_runEffName)) then true else (dtb__1072 = v_runMainName)) then (match ((v_mTrampolineBody dtb__1072) b) with
  | B_dData_dResult.C_Result_Ok (dtb__1080) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1072, ar2, deps1, sigTy1, dtb__1080, dtb__1077, dtb__1078, dtb__1079))
  | B_dData_dResult.C_Result_Err (dtb__1081) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1072, ar2, deps1, sigTy1, b, dtb__1077, dtb__1078, dtb__1079))
  | _ -> failwith "DT: impossible branch"
) else (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1072, ar2, deps1, sigTy1, b, dtb__1077, dtb__1078, dtb__1079)))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 1625 "Vuna/Ir/Cps.vuna"
let[@tail_mod_cons] rec v_mDefs = (fun (handlers : string Core.t_List) (fuel : int) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then ds else (match ds with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__1083, dtb__1084) -> (Core.C_List__x58__x58_ ((((v_mDef handlers) (fuel - 1)) dtb__1083), (((v_mDefs handlers) (fuel - 1)) dtb__1084)))
  | _ -> failwith "DT: impossible branch"
)))

# 1973 "Vuna/Ir/Cps.vuna"
let v_isMachineProtocolName = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1085) -> false
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__1086) -> true
  | _ -> failwith "DT: impossible branch"
))

# 1953 "Vuna/Ir/Cps.vuna"
let rec v_mentionsMachine = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1087, dtb__1088, dtb__1089, dtb__1090, dtb__1091) -> (v_mentionsMachine dtb__1091)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1092) -> (v_anyMachine dtb__1092)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1093, dtb__1094, dtb__1095, dtb__1096, dtb__1097) -> (if (v_mentionsMachine dtb__1093) then true else (if (v_anyMachineAltM dtb__1095) then true else (if (v_anyMachineAltM dtb__1096) then true else (v_anyMachineAltM dtb__1097))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1098, dtb__1099, dtb__1100, dtb__1101) -> (if (v_mentionsMachine dtb__1100) then true else (v_anyMachineAlts dtb__1101))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1102, dtb__1103, dtb__1104) -> (if (v_mentionsMachine dtb__1102) then true else (if (v_mentionsMachine dtb__1103) then true else (v_mentionsMachine dtb__1104)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1105, dtb__1106, dtb__1107) -> (if (v_mentionsMachine dtb__1106) then true else (v_mentionsMachine dtb__1107))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1108, dtb__1109, dtb__1110) -> (v_mentionsMachine dtb__1110)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1111, dtb__1112, dtb__1113) -> (if (v_mentionsMachine dtb__1112) then true else (v_mentionsMachine dtb__1113))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1114, dtb__1115, dtb__1116) -> (v_mentionsMachine dtb__1116)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1117, dtb__1118, dtb__1119, dtb__1120) -> (if (v_mentionsMachine dtb__1117) then true else (v_anyMachineFields dtb__1119))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1121, dtb__1122, dtb__1123, dtb__1124) -> (v_mentionsMachine dtb__1121)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1125, dtb__1126, dtb__1127, dtb__1128) -> (if (dtb__1125 = v_machineCtl) then true else (v_anyMachine dtb__1128))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1129, dtb__1130) -> (if (v_isMachineProtocolName dtb__1129) then true else (v_anyMachine dtb__1130))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1131) -> (v_isMachineProtocolName dtb__1131)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1132) -> (if (v_isCoreHandleCombinator dtb__1132) then true else (dtb__1132 = v_runThunkName))
  | _ -> false
))
# 1977 "Vuna/Ir/Cps.vuna"
and v_anyMachine = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1133, dtb__1134) -> (if (v_mentionsMachine dtb__1133) then true else (v_anyMachine dtb__1134))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1981 "Vuna/Ir/Cps.vuna"
and v_anyMachineFields = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1135, dtb__1136) -> (match dtb__1135 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1137; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1138 } -> (if (v_mentionsMachine dtb__1138) then true else (v_anyMachineFields dtb__1136))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1985 "Vuna/Ir/Cps.vuna"
and v_anyMachineAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1139, dtb__1140) -> (if (v_mentionsMachine (Vuna_dIr_dModel.v_irAltBodyOf dtb__1139)) then true else (v_anyMachineAlts dtb__1140))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1989 "Vuna/Ir/Cps.vuna"
and v_anyMachineAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1141) -> (v_mentionsMachine (Vuna_dIr_dModel.v_irAltBodyOf dtb__1141))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1946 "Vuna/Ir/Cps.vuna"
let rec v_usesMachineLoop = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1142, dtb__1143) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__1142) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_usesMachineLoop dtb__1143)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1144) -> (if (v_mentionsMachine dtb__1144) then true else (v_usesMachineLoop dtb__1143))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1993 "Vuna/Ir/Cps.vuna"
let v_mStepsDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1145, dtb__1146, dtb__1147, dtb__1148, dtb__1149, dtb__1150, dtb__1151, dtb__1152) -> (let body2 = ((v_mSteps (v_cpsFuelOfBody dtb__1149)) dtb__1149) in (let deps2 = (if ((Vuna_dIr_dAnalysis.v_irMentionsGlobal v_machineRunGlobal) body2) then ((v_addDepOnce v_machineRunGlobal) dtb__1147) else dtb__1147) in (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1145, dtb__1146, deps2, dtb__1148, body2, dtb__1150, dtb__1151, dtb__1152))))
  | _ -> failwith "DT: impossible branch"
))

# 2018 "Vuna/Ir/Cps.vuna"
let rec v_runMachineStages = (fun (mc0 : string B_dData_dMaybe.t_Maybe) mc1 (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1153, dtb__1154) -> (match dtb__1153 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1155; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1156 } -> (match ((Vuna_dIr_dPassTable.v_checkPassBefore dtb__1155) mc2) with
  | B_dData_dResult.C_Result_Err (dtb__1157) -> (B_dData_dResult.C_Result_Err (dtb__1157))
  | B_dData_dResult.C_Result_Ok (dtb__1158) -> (match ((Vuna_dIr_dPassTable.v_passSpan dtb__1155) (fun (_u : int) -> (dtb__1156 mc2))) with
  | B_dData_dResult.C_Result_Err (dtb__1159) -> (B_dData_dResult.C_Result_Err (dtb__1159))
  | B_dData_dResult.C_Result_Ok (dtb__1160) -> (match ((Vuna_dIr_dPassTable.v_checkPassAfter dtb__1155) dtb__1160) with
  | B_dData_dResult.C_Result_Err (dtb__1161) -> (B_dData_dResult.C_Result_Err (dtb__1161))
  | B_dData_dResult.C_Result_Ok (dtb__1162) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1163) -> (if (dtb__1163 = (dtb__1155).Vuna_dIr_dPassTable.f_PassSpec_psName) then (B_dData_dResult.C_Result_Ok (dtb__1160)) else (((v_runMachineStages mc0) dtb__1154) dtb__1160))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_runMachineStages mc0) dtb__1154) dtb__1160)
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

# 2038 "Vuna/Ir/Cps.vuna"
let v_passNameOf = (fun (spec : Vuna_dIr_dPassTable.t_PassSpec) -> (spec).Vuna_dIr_dPassTable.f_PassSpec_psName)

# 2052 "Vuna/Ir/Cps.vuna"
let v_effCaseToLetGroup = (fun (g : Vuna_dIr_dModel.t_IrGroup) -> { Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = (g).Vuna_dIr_dModel.f_IrGroup_irGroupIsRec; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = ((B_dData_dList.v_map Vuna_dIr_dSynthetic.v_effCaseToLetDef) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) })

# 2056 "Vuna/Ir/Cps.vuna"
let v_cpsUnit = (fun (u : Vuna_dIr_dModel.t_IrUnit) -> (match ((v_transformGroups (v_cpsFuelOfDefs ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups))) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) with
  | B_dData_dResult.C_Result_Err (dtb__1164) -> (B_dData_dResult.C_Result_Err (dtb__1164))
  | B_dData_dResult.C_Result_Ok (dtb__1165) -> (let groups2 = ((B_dData_dList.v_map v_effCaseToLetGroup) dtb__1165) in (B_dData_dResult.C_Result_Ok ({ Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = groups2; Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = (u).Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs; Vuna_dIr_dModel.f_IrUnit_irUnitEntry = (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry })))
  | _ -> failwith "DT: impossible branch"
))

# 2066 "Vuna/Ir/Cps.vuna"
let v_cpsDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((v_transformDefs (v_cpsFuelOfDefs defs)) defs))

# 2002 "Vuna/Ir/Cps.vuna"
let v_cpsMachineStages = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let handlerNames = ((v_collectHandleOpsDefs 100000) defs) in (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irCps; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (_u : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (v_cpsDefs defs)) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irMachineHandlers; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dResult.C_Result_Ok ((((v_mDefs handlerNames) (v_cpsFuelOfDefs ds)) ds)))) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irMachineMark; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dResult.C_Result_Ok (((B_dData_dList.v_map v_mMarkedDef) ds)))) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irMachineApply; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dResult.C_Result_Ok (((B_dData_dList.v_map v_mApplysDef) ds)))) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irMachineSteps; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dResult.C_Result_Ok (((B_dData_dList.v_map v_mStepsDef) ds)))) }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_irTailAnnotate; B_dData_dTuple.f_Tuple2_t2_u1 = (fun (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (Vuna_dIr_dTailMark.v_annotateDefs ((B_dData_dList.v_map Vuna_dIr_dSynthetic.v_effCaseToLetDef) ds))) }, Core.C_List_Nil))))))))))))))

# 2035 "Vuna/Ir/Cps.vuna"
let v_cpsDefsMachine = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_runMachineStages B_dData_dMaybe.C_Maybe_Nothing) (v_cpsMachineStages defs)) defs))

# 2042 "Vuna/Ir/Cps.vuna"
let v_cpsMachineAfter = (fun (name : string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let stages = (v_cpsMachineStages defs) in (let names = ((B_dData_dList.v_map (fun (p : (Vuna_dIr_dPassTable.t_PassSpec, (Vuna_dIr_dModel.t_IrDef Core.t_List) -> Vuna_dIr_dModel.t_IrDef Core.t_List B_dData_dResult.t_Result) B_dData_dTuple.t_Tuple2) -> (v_passNameOf (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))))) stages) in (if ((v_memName name) names) then (((v_runMachineStages (B_dData_dMaybe.C_Maybe_Just (name))) stages) defs) else (B_dData_dResult.C_Result_Err (("unknown pass: " ^ name)))))))

# 1202 "Vuna/Ir/Cps.vuna"
let v_htArities = (fun (p : t_HandlerTables) -> (match p with
  | { f_HandlerTables_htArities = dtb__1166; f_HandlerTables_htSigs = dtb__1167 } -> dtb__1166
  | _ -> failwith "DT: impossible branch"
))

# 1203 "Vuna/Ir/Cps.vuna"
let v_htSigs = (fun (p : t_HandlerTables) -> (match p with
  | { f_HandlerTables_htArities = dtb__1168; f_HandlerTables_htSigs = dtb__1169 } -> dtb__1169
  | _ -> failwith "DT: impossible branch"
))
