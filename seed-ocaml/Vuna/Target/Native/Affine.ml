open Vuna_runtime
type t_Aff = { f_Aff_afTerms : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List; f_Aff_afConst : int }
and t_LoopF = { f_LoopF_lfCond : Vuna_dIr_dModel.t_Ir; f_LoopF_lfExit : Vuna_dIr_dModel.t_Ir; f_LoopF_lfArgs : Vuna_dIr_dModel.t_Ir Core.t_List }
and t_Fold = { f_Fold_fdRetained : Vuna_dIr_dModel.t_IrBinder Core.t_List; f_Fold_fdDelta : t_Aff; f_Fold_fdInitExtra : t_Aff; f_Fold_fdExitExtra : t_Aff; f_Fold_fdUpdates : t_Aff Core.t_List }
and t_NatSum = { f_NatSum_nsScrut : Vuna_dIr_dModel.t_Ir; f_NatSum_nsFresh : int; f_NatSum_nsZero : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe; f_NatSum_nsSucc : Vuna_dIr_dModel.t_IrAlt; f_NatSum_nsCont : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe; f_NatSum_nsAccIdx : int; f_NatSum_nsCountIdx : int; f_NatSum_nsPred : Vuna_dIr_dModel.t_IrBinder; f_NatSum_nsAccB : Vuna_dIr_dModel.t_IrBinder }

# 37 "app/Vuna/Target/Native/Affine.vuna"
let v_bidOf = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (b).Vuna_dIr_dModel.f_IrBinder_irBinderId)

# 40 "app/Vuna/Target/Native/Affine.vuna"
let rec v_memInt = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (mc0 = dtb__0) then true else ((v_memInt mc0) dtb__1))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 44 "app/Vuna/Target/Native/Affine.vuna"
let rec v_memBinder = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (if ((v_bidOf mc0) = (v_bidOf dtb__2)) then true else ((v_memBinder mc0) dtb__3))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 48 "app/Vuna/Target/Native/Affine.vuna"
let v_sameBinder = (fun (a : Vuna_dIr_dModel.t_IrBinder) (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_bidOf a) = (v_bidOf b)))

# 51 "app/Vuna/Target/Native/Affine.vuna"
let[@tail_mod_cons] rec v_addTerm = (fun (mc0 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__4; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__5 } -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__6, dtb__7) -> (match dtb__6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__8; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__9 } -> (if ((v_sameBinder dtb__4) dtb__8) then (let s = (dtb__9 + dtb__5) in (if (s = 0) then dtb__7 else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__8; B_dData_dTuple.f_Tuple2_t2_u1 = s }, dtb__7)))) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__8; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__9 }, ((v_addTerm { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__4; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__5 }) dtb__7))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (if (dtb__5 = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__4; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__5 }, Core.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 61 "app/Vuna/Target/Native/Affine.vuna"
let v_mergeTerms = (fun (xs : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (ys : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let kept = ((B_dData_dList.v_filter (fun (t : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((B_dData_dTuple_dOps.v_secondOf (Obj.magic t)) = 0)))) xs) in (((B_dData_dList.v_foldl (fun (acc : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (t : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2) -> ((v_addTerm t) acc))) kept) ys)))

# 67 "app/Vuna/Target/Native/Affine.vuna"
let v_affZero = { f_Aff_afTerms = Core.C_List_Nil; f_Aff_afConst = 0 }

# 70 "app/Vuna/Target/Native/Affine.vuna"
let v_affConstant = (fun (k : int) -> { f_Aff_afTerms = Core.C_List_Nil; f_Aff_afConst = k })

# 73 "app/Vuna/Target/Native/Affine.vuna"
let v_affVar = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> { f_Aff_afTerms = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = b; B_dData_dTuple.f_Tuple2_t2_u1 = 1 }, Core.C_List_Nil)); f_Aff_afConst = 0 })

# 76 "app/Vuna/Target/Native/Affine.vuna"
let v_affAdd = (fun (a : t_Aff) (b : t_Aff) -> { f_Aff_afTerms = ((v_mergeTerms (a).f_Aff_afTerms) (b).f_Aff_afTerms); f_Aff_afConst = ((a).f_Aff_afConst + (b).f_Aff_afConst) })

# 79 "app/Vuna/Target/Native/Affine.vuna"
let v_affScale = (fun (k : int) (a : t_Aff) -> { f_Aff_afTerms = (((B_dData_dList.v_foldl (fun (acc : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (t : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2) -> ((v_addTerm { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf t); B_dData_dTuple.f_Tuple2_t2_u1 = (k * (B_dData_dTuple_dOps.v_secondOf t)) }) acc))) Core.C_List_Nil) (a).f_Aff_afTerms); f_Aff_afConst = (k * (a).f_Aff_afConst) })

# 83 "app/Vuna/Target/Native/Affine.vuna"
let v_affSub = (fun (a : t_Aff) (b : t_Aff) -> ((v_affAdd a) ((v_affScale (0 - 1)) b)))

# 86 "app/Vuna/Target/Native/Affine.vuna"
let v_affIsZero = (fun (a : t_Aff) -> (if ((B_dData_dList.v_length (a).f_Aff_afTerms) = 0) then ((a).f_Aff_afConst = 0) else false))

# 89 "app/Vuna/Target/Native/Affine.vuna"
let v_affTermsSubset = (fun (keep : Vuna_dIr_dModel.t_IrBinder Core.t_List) (a : t_Aff) -> (((B_dData_dList.v_foldl (fun (acc : bool) (t : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2) -> (if acc then ((v_memBinder (B_dData_dTuple_dOps.v_firstOf (Obj.magic t))) keep) else false))) true) (a).f_Aff_afTerms))

# 95 "app/Vuna/Target/Native/Affine.vuna"
let rec v_affOf = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__10) -> ((v_affOf mc0) dtb__10)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__11, dtb__12, dtb__13) -> ((v_affOf mc0) dtb__13)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__14, dtb__15) -> (match dtb__14 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__16) -> (match dtb__16 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtMul -> (let nd_uscrut5 = dtb__15 in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__17, dtb__18) -> (match dtb__17 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__19) -> (match dtb__18 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__20 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__22) -> (match dtb__21 with
  | Core.C_List_Nil -> (((Core.v_fmap B_dData_dMaybe.v_Functor_u1585bd5821564ec3_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (v_affScale dtb__19)) ((v_affOf mc0) dtb__20))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> (match dtb__21 with
  | Core.C_List_Nil -> (((Core.v_fmap B_dData_dMaybe.v_Functor_u1585bd5821564ec3_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (v_affScale dtb__19)) ((v_affOf mc0) dtb__20))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> (match dtb__18 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (match dtb__23 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__25) -> (match dtb__24 with
  | Core.C_List_Nil -> (((Core.v_fmap B_dData_dMaybe.v_Functor_u1585bd5821564ec3_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (v_affScale dtb__25)) ((v_affOf mc0) dtb__17))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Base_dRuntimeSym.C_IrRtContractSym_RtSub -> (let nd_uscrut5 = dtb__15 in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__26, dtb__27) -> (match dtb__27 with
  | Core.C_List__x58__x58_ (dtb__28, dtb__29) -> (match dtb__29 with
  | Core.C_List_Nil -> ((((v_affBin v_affSub) mc0) dtb__26) dtb__28)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Base_dRuntimeSym.C_IrRtContractSym_RtAdd -> (let nd_uscrut5 = dtb__15 in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__30, dtb__31) -> (match dtb__31 with
  | Core.C_List__x58__x58_ (dtb__32, dtb__33) -> (match dtb__33 with
  | Core.C_List_Nil -> ((((v_affBin v_affAdd) mc0) dtb__30) dtb__32)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__34) -> (if ((v_memBinder dtb__34) mc0) then (B_dData_dMaybe.C_Maybe_Just ({ f_Aff_afTerms = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__34; B_dData_dTuple.f_Tuple2_t2_u1 = 1 }, Core.C_List_Nil)); f_Aff_afConst = 0 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__35) -> (B_dData_dMaybe.C_Maybe_Just ((v_affConstant dtb__35)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 115 "app/Vuna/Target/Native/Affine.vuna"
and v_affBin = (fun (op : (t_Aff) -> (t_Aff) -> t_Aff) (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (x : Vuna_dIr_dModel.t_Ir) (y : Vuna_dIr_dModel.t_Ir) -> (match ((v_affOf params) x) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (match ((v_affOf params) y) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (B_dData_dMaybe.C_Maybe_Just (((op dtb__36) dtb__37)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 137 "app/Vuna/Target/Native/Affine.vuna"
let v_termOf = (fun (p : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2) -> (let b = (B_dData_dTuple_dOps.v_firstOf p) in (let c = (B_dData_dTuple_dOps.v_secondOf p) in (if (c = 1) then (Vuna_dIr_dModel.C_Ir_IrVar (b)) else (if (c = (0 - 1)) then (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt (0)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (b)), Core.C_List_Nil)))))) else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (b)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt (c)), Core.C_List_Nil)))))))))))

# 149 "app/Vuna/Target/Native/Affine.vuna"
let v_foldAdd = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__38, dtb__39) -> (match dtb__39 with
  | Core.C_List_Nil -> dtb__38
  | _ -> (((B_dData_dList.v_foldl (fun (acc : Vuna_dIr_dModel.t_Ir) (y : Vuna_dIr_dModel.t_Ir) -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ (acc, (Core.C_List__x58__x58_ (y, Core.C_List_Nil)))))))) dtb__38) dtb__39)
)
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrInt (0))
  | _ -> failwith "DT: impossible branch"
))

# 127 "app/Vuna/Target/Native/Affine.vuna"
let v_affToIr = (fun (a : t_Aff) -> (match (a).f_Aff_afTerms with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrInt ((a).f_Aff_afConst))
  | _ -> (let termIr = ((B_dData_dList.v_map v_termOf) (a).f_Aff_afTerms) in (let allParts = (if ((a).f_Aff_afConst = 0) then termIr else ((B_dData_dList.v_append termIr) (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt ((a).f_Aff_afConst)), Core.C_List_Nil)))) in (v_foldAdd allParts)))
))

# 159 "app/Vuna/Target/Native/Affine.vuna"
let[@tail_mod_cons] rec v_intArrowTy = (fun (n : int) -> (if (n <= 1) then Vuna_dIr_dModel.C_IrTy_IrTyInt else (Vuna_dIr_dModel.C_IrTy_IrTyFun (Vuna_dIr_dModel.C_IrTy_IrTyInt, (v_intArrowTy (n - 1))))))

# 165 "app/Vuna/Target/Native/Affine.vuna"
let rec v_indexGo = (fun (mc0 : int) (mc1 : int) (mc2 : int Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__40, dtb__41) -> (if (dtb__40 = mc1) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else (((v_indexGo (mc0 + 1)) mc1) dtb__41))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 162 "app/Vuna/Target/Native/Affine.vuna"
let v_indexOfBid = (fun (i : int) (ids : int Core.t_List) -> (((v_indexGo 0) i) ids))

# 169 "app/Vuna/Target/Native/Affine.vuna"
let rec v_nthAff = (fun (n : int) (xs : t_Aff Core.t_List) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__42, dtb__43) -> (if (n = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__42)) else ((v_nthAff (n - 1)) dtb__43))
  | _ -> failwith "DT: impossible branch"
)))

# 181 "app/Vuna/Target/Native/Affine.vuna"
let rec v_condBinders = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__44) -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__45) -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__46) -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__47) -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__48) -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__49) -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__50, dtb__51, dtb__52) -> (match (v_condBinders dtb__51) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__53) -> (match (v_condBinders dtb__52) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__53) dtb__54)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__55) -> (v_condBinders dtb__55)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__56, dtb__57, dtb__58) -> (v_condBinders dtb__58)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__59, dtb__60) -> (v_condBindersList dtb__60)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__61) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__61, Core.C_List_Nil))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 201 "app/Vuna/Target/Native/Affine.vuna"
and v_condBindersList = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__62, dtb__63) -> (match (v_condBinders dtb__62) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> (match (v_condBindersList dtb__63) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__64) dtb__65)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 214 "app/Vuna/Target/Native/Affine.vuna"
let v_selfArgsOf = (fun (name : string) (arity : int) (ir : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut3 = (Vuna_dIr_dAnalysis.v_flattenApp (Vuna_dIr_dTailMark.v_stripTail ir)) in (match nd_uscrut3 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__66; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__67 } -> (match dtb__66 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__68) -> (if (if (dtb__68 = name) then ((B_dData_dList.v_length dtb__67) = arity) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__67)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 237 "app/Vuna/Target/Native/Affine.vuna"
let v_isSelfCall = (fun (name : string) (arity : int) (ir : Vuna_dIr_dModel.t_Ir) -> (match (((v_selfArgsOf name) arity) ir) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 225 "app/Vuna/Target/Native/Affine.vuna"
let v_loopOf = (fun (name : string) (arity : int) (inner : Vuna_dIr_dModel.t_Ir) -> (match (Vuna_dIr_dTailMark.v_stripTail inner) with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__70, dtb__71, dtb__72) -> (match (((v_selfArgsOf name) arity) dtb__71) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (if (((v_isSelfCall name) arity) dtb__72) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ f_LoopF_lfCond = dtb__70; f_LoopF_lfExit = dtb__72; f_LoopF_lfArgs = dtb__73 })))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_selfArgsOf name) arity) dtb__72) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (if (((v_isSelfCall name) arity) dtb__71) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ f_LoopF_lfCond = dtb__70; f_LoopF_lfExit = dtb__71; f_LoopF_lfArgs = dtb__74 })))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 307 "app/Vuna/Target/Native/Affine.vuna"
let v_allParamBinders = (fun (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (b : Vuna_dIr_dModel.t_IrBinder) -> (if acc then ((v_memBinder b) params) else false))) true) bs))

# 310 "app/Vuna/Target/Native/Affine.vuna"
let v_updatesSubset = (fun (retained : Vuna_dIr_dModel.t_IrBinder Core.t_List) (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (updates : t_Aff Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (b : Vuna_dIr_dModel.t_IrBinder) -> (match ((v_indexOfBid (v_bidOf b)) ((B_dData_dList.v_map v_bidOf) params)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__75) -> (match ((v_nthAff dtb__75) updates) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__76) -> (if acc then ((v_affTermsSubset retained) dtb__76) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))) true) retained))

# 325 "app/Vuna/Target/Native/Affine.vuna"
let rec v_mapMaybeAff = (fun (mc0 : t_Aff B_dData_dMaybe.t_Maybe Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (match dtb__77 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> (match (v_mapMaybeAff dtb__78) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__79, dtb__80))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 322 "app/Vuna/Target/Native/Affine.vuna"
let v_updatesOf = (fun (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (v_mapMaybeAff ((B_dData_dList.v_map (v_affOf params)) args)))

# 339 "app/Vuna/Target/Native/Affine.vuna"
let rec v_composeGo = (fun (mc0 : t_Aff) (mc1 : int Core.t_List) (mc2 : t_Aff Core.t_List) (mc3 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__81, dtb__82) -> (match ((v_indexOfBid (v_bidOf (B_dData_dTuple_dOps.v_firstOf dtb__81))) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> (match ((v_nthAff dtb__83) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__84) -> ((((v_composeGo ((v_affAdd mc0) ((v_affScale (B_dData_dTuple_dOps.v_secondOf dtb__81)) dtb__84))) mc1) mc2) dtb__82)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (mc0))
  | _ -> failwith "DT: impossible branch"
))

# 335 "app/Vuna/Target/Native/Affine.vuna"
let v_composeAff = (fun (eAff : t_Aff) (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (updates : t_Aff Core.t_List) -> ((((v_composeGo (v_affConstant (eAff).f_Aff_afConst)) ((B_dData_dList.v_map v_bidOf) params)) updates) (eAff).f_Aff_afTerms))

# 368 "app/Vuna/Target/Native/Affine.vuna"
let[@tail_mod_cons] rec v_dedupeBinders = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> (if ((v_memBinder dtb__85) dtb__86) then (v_dedupeBinders dtb__86) else (Core.C_List__x58__x58_ (dtb__85, (v_dedupeBinders dtb__86))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 349 "app/Vuna/Target/Native/Affine.vuna"
let rec v_closeRetained = (fun (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (updates : t_Aff Core.t_List) (fuel : int) (cur : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (if (fuel <= 0) then cur else (let extra = ((B_dData_dList.v_concatMap (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (match ((v_indexOfBid (v_bidOf b)) ((B_dData_dList.v_map v_bidOf) params)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic Core.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__87) -> (match ((v_nthAff dtb__87) updates) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic Core.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (dtb__88).f_Aff_afTerms)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))) cur) in (let nxt = (v_dedupeBinders ((B_dData_dList.v_append cur) extra)) in (if ((B_dData_dList.v_length nxt) = (B_dData_dList.v_length cur)) then cur else ((((v_closeRetained params) updates) (fuel - 1)) nxt))))))

# 397 "app/Vuna/Target/Native/Affine.vuna"
let[@tail_mod_cons] rec v_runtimeBindersOf = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__89, dtb__90) -> (if (dtb__89).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (v_runtimeBindersOf dtb__90) else (Core.C_List__x58__x58_ (dtb__89, (v_runtimeBindersOf dtb__90))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 402 "app/Vuna/Target/Native/Affine.vuna"
let rec v_allIntParams = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__91, dtb__92) -> (let nd_uscrut4 = (dtb__91).Vuna_dIr_dModel.f_IrBinder_irBinderTy in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> (match dtb__93 with
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> (v_allIntParams dtb__92)
  | _ -> false
)
  | _ -> false
))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 409 "app/Vuna/Target/Native/Affine.vuna"
let rec v_hasDefNamed = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__94, dtb__95) -> (if ((Vuna_dIr_dModel.v_irDefName dtb__94) = mc1) then true else ((v_hasDefNamed dtb__95) mc1))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 446 "app/Vuna/Target/Native/Affine.vuna"
let v_entryAff = (fun (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (e : Vuna_dIr_dModel.t_Ir) -> (match ((v_affOf params) e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__96) -> dtb__96
  | B_dData_dMaybe.C_Maybe_Nothing -> v_affZero
  | _ -> failwith "DT: impossible branch"
))

# 452 "app/Vuna/Target/Native/Affine.vuna"
let v_updateFor = (fun (b : Vuna_dIr_dModel.t_IrBinder) (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (updates : t_Aff Core.t_List) -> (match ((v_indexOfBid (v_bidOf b)) ((B_dData_dList.v_map v_bidOf) params)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__97) -> (match ((v_nthAff dtb__97) updates) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__98) -> dtb__98
  | B_dData_dMaybe.C_Maybe_Nothing -> v_affZero
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> v_affZero
  | _ -> failwith "DT: impossible branch"
))

# 292 "app/Vuna/Target/Native/Affine.vuna"
let rec v_eligibleShift = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : t_Aff Core.t_List) (mc3 : t_Aff) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__99, dtb__100) -> (match (((v_updateFor dtb__99) mc1) mc2) with
  | dtb__101 -> (let nd_uscrut8 = (dtb__101).f_Aff_afTerms in (match nd_uscrut8 with
  | Core.C_List__x58__x58_ (dtb__102, dtb__103) -> (match dtb__103 with
  | Core.C_List_Nil -> (if (if (if ((v_sameBinder (B_dData_dTuple_dOps.v_firstOf dtb__102)) dtb__99) then ((B_dData_dTuple_dOps.v_secondOf dtb__102) = 1) else false) then (Core.v_not ((dtb__101).f_Aff_afConst = 0)) else false) then (let k = (
# 300 "app/Vuna/Target/Native/Affine.vuna"
try (if (dtb__101).f_Aff_afConst = 0 then failwith "division by zero" else (0 - (mc3).f_Aff_afConst) / (dtb__101).f_Aff_afConst) with dt_at_exn -> dt_at_reraise "app/Vuna/Target/Native/Affine.vuna:300:35" dt_at_exn) in (if ((k * (dtb__101).f_Aff_afConst) = (0 - (mc3).f_Aff_afConst)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = k; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__99 })) else ((((v_eligibleShift dtb__100) mc1) mc2) mc3))) else ((((v_eligibleShift dtb__100) mc1) mc2) mc3))
  | _ -> ((((v_eligibleShift dtb__100) mc1) mc2) mc3)
)
  | _ -> ((((v_eligibleShift dtb__100) mc1) mc2) mc3)
))
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 277 "app/Vuna/Target/Native/Affine.vuna"
let v_applyShift = (fun (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (retained : Vuna_dIr_dModel.t_IrBinder Core.t_List) (updates : t_Aff Core.t_List) (dAff : t_Aff) -> (if ((dAff).f_Aff_afConst = 0) then { f_Fold_fdRetained = retained; f_Fold_fdDelta = dAff; f_Fold_fdInitExtra = v_affZero; f_Fold_fdExitExtra = v_affZero; f_Fold_fdUpdates = updates } else (match ((((v_eligibleShift retained) params) updates) dAff) with
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_Fold_fdRetained = retained; f_Fold_fdDelta = dAff; f_Fold_fdInitExtra = v_affZero; f_Fold_fdExitExtra = v_affZero; f_Fold_fdUpdates = updates }
  | B_dData_dMaybe.C_Maybe_Just (dtb__104) -> (let k = (B_dData_dTuple_dOps.v_firstOf dtb__104) in (let q = (B_dData_dTuple_dOps.v_secondOf dtb__104) in (let step = ((((v_updateFor q) params) updates)).f_Aff_afConst in (let delta = ((v_affAdd dAff) (v_affConstant (k * step))) in { f_Fold_fdRetained = retained; f_Fold_fdDelta = delta; f_Fold_fdInitExtra = ((v_affScale k) (v_affVar q)); f_Fold_fdExitExtra = ((v_affScale (0 - k)) (v_affVar q)); f_Fold_fdUpdates = updates }))))
  | _ -> failwith "DT: impossible branch"
)))

# 250 "app/Vuna/Target/Native/Affine.vuna"
let v_foldOfLoop = (fun (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (loop : t_LoopF) -> (match ((v_affOf params) (loop).f_LoopF_lfExit) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__105) -> (match ((v_updatesOf params) (loop).f_LoopF_lfArgs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__106) -> (match (((v_composeAff dtb__105) params) dtb__106) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__107) -> (match (v_condBinders (loop).f_LoopF_lfCond) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__108) -> (if (Core.v_not ((v_allParamBinders params) dtb__108)) then B_dData_dMaybe.C_Maybe_Nothing else (let dAff = ((v_affSub dtb__107) dtb__105) in (let seed = (v_dedupeBinders ((B_dData_dList.v_append dtb__108) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (dAff).f_Aff_afTerms))) in (let retained0 = ((((v_closeRetained params) dtb__106) ((B_dData_dList.v_length params) + 1)) seed) in (let retained = ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_memBinder b) retained0))) params) in (if (if (if ((bi_natAdd (B_dData_dList.v_length retained) 1) < (B_dData_dList.v_length params)) then (((v_updatesSubset retained) params) dtb__106) else false) then ((v_affTermsSubset retained) dAff) else false) then (B_dData_dMaybe.C_Maybe_Just (((((v_applyShift params) retained) dtb__106) dAff))) else B_dData_dMaybe.C_Maybe_Nothing))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 413 "app/Vuna/Target/Native/Affine.vuna"
let v_buildFold = (fun (mc0 : string) (mc1 : string) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_IrDef) (mc4 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc5 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc6 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc7 : t_LoopF) (mc8 : t_Fold) -> (match mc3 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__109, dtb__110, dtb__111, dtb__112, dtb__113, dtb__114, dtb__115, dtb__116) -> (let sBinder = { Vuna_dIr_dModel.f_IrBinder_irBinderId = (Vuna_dIr_dSynthetic.v_backendBinderId (300 + mc2)); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("acc")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyInt)) } in (let retained = (mc8).f_Fold_fdRetained in (let dRet = (mc8).f_Fold_fdDelta in (let sNext = (if (v_affIsZero dRet) then (Vuna_dIr_dModel.C_Ir_IrVar (sBinder)) else (v_affToIr ((v_affAdd { f_Aff_afTerms = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = sBinder; B_dData_dTuple.f_Tuple2_t2_u1 = 1 }, Core.C_List_Nil)); f_Aff_afConst = 0 }) dRet))) in (let retainedArgs = ((B_dData_dList.v_map (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (v_affToIr (((v_updateFor b) mc6) (mc8).f_Fold_fdUpdates)))) retained) in (let call = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (mc1))) (Core.C_List__x58__x58_ (sNext, retainedArgs))) in (let loopExit = (if (v_affIsZero (mc8).f_Fold_fdExitExtra) then (Vuna_dIr_dModel.C_Ir_IrVar (sBinder)) else (v_affToIr ((v_affAdd { f_Aff_afTerms = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = sBinder; B_dData_dTuple.f_Tuple2_t2_u1 = 1 }, Core.C_List_Nil)); f_Aff_afConst = 0 }) (mc8).f_Fold_fdExitExtra))) in (let loopBody = (Vuna_dIr_dModel.C_Ir_IrIf ((mc7).f_LoopF_lfCond, (Vuna_dIr_dModel.C_Ir_IrTail (loopExit)), (Vuna_dIr_dModel.C_Ir_IrTail (call)))) in (let newArity = (bi_natAdd 1 (B_dData_dList.v_length retained)) in (let newDef = (Vuna_dIr_dModel.C_IrDef_IrDef (mc1, newArity, Core.C_List_Nil, (B_dData_dMaybe.C_Maybe_Just ((v_intArrowTy newArity))), (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (sBinder, retained)), B_dData_dMaybe.C_Maybe_Nothing, loopBody)), true, false, dtb__116)) in (let initArgs = (Core.C_List__x58__x58_ ((v_affToIr ((v_affAdd ((v_entryAff mc6) (mc7).f_LoopF_lfExit)) (mc8).f_Fold_fdInitExtra)), ((B_dData_dList.v_map (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Vuna_dIr_dModel.C_Ir_IrVar (b)))) retained))) in (let wrapperBody = (Vuna_dIr_dModel.C_Ir_IrTail (((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (mc1))) initArgs))) in (let wrapper = (Vuna_dIr_dModel.C_IrDef_IrDef (mc0, dtb__110, dtb__111, dtb__112, (Vuna_dIr_dModel.C_Ir_IrLam (mc5, mc4, wrapperBody)), dtb__114, dtb__115, dtb__116)) in (Core.C_List__x58__x58_ (newDef, (Core.C_List__x58__x58_ (wrapper, Core.C_List_Nil)))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 378 "app/Vuna/Target/Native/Affine.vuna"
let rec v_foldAffineGo = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc4 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__117, dtb__118) -> (match dtb__117 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__119, dtb__120, dtb__121, dtb__122, dtb__123, dtb__124, dtb__125, dtb__126) -> (match dtb__123 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__127, dtb__128, dtb__129) -> (let params = (v_runtimeBindersOf dtb__127) in (let newName = (dtb__119 ^ "$acc") in (if (if (if ((v_hasDefNamed mc0) newName) then true else ((B_dData_dList.v_length params) <> dtb__120)) then true else (Core.v_not (v_allIntParams params))) then (if (dtb__119 = "loop$sumfast") then (((((v_foldAffineGo mc0) dtb__118) mc2) (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_IrDef_IrDef (dtb__119, dtb__120, dtb__121, dtb__122, (Vuna_dIr_dModel.C_Ir_IrLam (dtb__127, dtb__128, (Vuna_dIr_dModel.C_Ir_IrInt (((((B_dData_dList.v_length params) * 10000) + (dtb__120 * 100)) + (if (v_allIntParams params) then 1 else 0)))))), dtb__124, dtb__125, dtb__126)), mc3))) mc4) else (((((v_foldAffineGo mc0) dtb__118) mc2) (Core.C_List__x58__x58_ (dtb__117, mc3))) mc4)) else (match (((v_loopOf dtb__119) dtb__120) dtb__129) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_foldAffineGo mc0) dtb__118) mc2) (Core.C_List__x58__x58_ (dtb__117, mc3))) mc4)
  | B_dData_dMaybe.C_Maybe_Just (dtb__130) -> (match ((v_foldOfLoop params) dtb__130) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_foldAffineGo mc0) dtb__118) mc2) (Core.C_List__x58__x58_ (dtb__117, mc3))) mc4)
  | B_dData_dMaybe.C_Maybe_Just (dtb__131) -> (((((v_foldAffineGo mc0) dtb__118) (mc2 + 1)) ((B_dData_dList.v_append (((((((((v_buildFold dtb__119) newName) mc2) dtb__117) dtb__128) dtb__127) params) dtb__130) dtb__131)) mc3)) (Core.C_List__x58__x58_ (newName, mc4)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> (((((v_foldAffineGo mc0) dtb__118) mc2) (Core.C_List__x58__x58_ (dtb__117, mc3))) mc4)
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc3); B_dData_dTuple.f_Tuple2_t2_u1 = mc4 }
  | _ -> failwith "DT: impossible branch"
))

# 375 "app/Vuna/Target/Native/Affine.vuna"
let v_foldAffineDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((((v_foldAffineGo defs) defs) 0) Core.C_List_Nil) Core.C_List_Nil))

# 470 "app/Vuna/Target/Native/Affine.vuna"
let v_natSumLimit = 2000000000

# 544 "app/Vuna/Target/Native/Affine.vuna"
let rec v_nthIr = (fun (n : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__132, dtb__133) -> (if (n = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__132)) else ((v_nthIr (n - 1)) dtb__133))
  | _ -> failwith "DT: impossible branch"
)))

# 534 "app/Vuna/Target/Native/Affine.vuna"
let rec v_restOk = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc4 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__134, dtb__135) -> (if (if (mc2 = mc0) then true else (mc2 = mc1)) then (((((v_restOk mc0) mc1) (mc2 + 1)) dtb__135) mc4) else (let nd_uscrut8 = ((v_nthIr mc2) mc4) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> (match dtb__136 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__137) -> (if ((v_sameBinder dtb__137) dtb__134) then (((((v_restOk mc0) mc1) (mc2 + 1)) dtb__135) mc4) else false)
  | _ -> false
)
  | _ -> false
)))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 522 "app/Vuna/Target/Native/Affine.vuna"
let v_sumArgsOk = (fun (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (accIdx : int) (countIdx : int) (pred : Vuna_dIr_dModel.t_IrBinder) (accB : Vuna_dIr_dModel.t_IrBinder) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (let nd_uscrut6 = ((v_nthIr accIdx) args) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (match dtb__138 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__139, dtb__140) -> (match dtb__139 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__141) -> (match dtb__141 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatAdd -> (match dtb__140 with
  | Core.C_List__x58__x58_ (dtb__142, dtb__143) -> (match dtb__142 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__144) -> (match dtb__143 with
  | Core.C_List__x58__x58_ (dtb__145, dtb__146) -> (match dtb__145 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__147) -> (match dtb__146 with
  | Core.C_List_Nil -> (if (if ((v_sameBinder dtb__144) accB) then ((v_sameBinder dtb__147) pred) else false) then (let nd_uscrut21 = ((v_nthIr countIdx) args) in (match nd_uscrut21 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__148) -> (match dtb__148 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__149) -> (if ((v_sameBinder dtb__149) pred) then (((((v_restOk accIdx) countIdx) 0) params) args) else false)
  | _ -> false
)
  | _ -> false
)) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 553 "app/Vuna/Target/Native/Affine.vuna"
let rec v_nthBinder = (fun (n : int) (xs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__150, dtb__151) -> (if (n = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__150)) else ((v_nthBinder (n - 1)) dtb__151))
  | _ -> failwith "DT: impossible branch"
)))

# 633 "app/Vuna/Target/Native/Affine.vuna"
let v_fastLoopBody = (fun (target : string) (sB : Vuna_dIr_dModel.t_IrBinder) (nB : Vuna_dIr_dModel.t_IrBinder) -> (let sNext = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (sB)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (nB)), Core.C_List_Nil)))))) in (let nNext = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (nB)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt (1)), Core.C_List_Nil)))))) in (Vuna_dIr_dModel.C_Ir_IrIf ((Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtLeInt)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (nB)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt (0)), Core.C_List_Nil)))))), (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (sB)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (nB)), Core.C_List_Nil)))))))), (Vuna_dIr_dModel.C_Ir_IrTail (((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (target))) (Core.C_List__x58__x58_ (sNext, (Core.C_List__x58__x58_ (nNext, Core.C_List_Nil))))))))))))

# 671 "app/Vuna/Target/Native/Affine.vuna"
let[@tail_mod_cons] rec v_rewriteArgs = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : t_NatSum) (mc3 : bool) (mc4 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__152, dtb__153) -> (Core.C_List__x58__x58_ ((if (if mc3 then (mc0 = (mc2).f_NatSum_nsAccIdx) else false) then (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar ((mc2).f_NatSum_nsAccB)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar ((mc2).f_NatSum_nsPred)), Core.C_List_Nil)))))) else dtb__152), (((((v_rewriteArgs (mc0 + 1)) mc1) mc2) mc3) dtb__153)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 677 "app/Vuna/Target/Native/Affine.vuna"
let v_nthBinderDflt = (fun (n : int) (xs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match ((v_nthBinder n) xs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__154) -> dtb__154
  | B_dData_dMaybe.C_Maybe_Nothing -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = 0; Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("missing")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing }
  | _ -> failwith "DT: impossible branch"
))

# 683 "app/Vuna/Target/Native/Affine.vuna"
let v_stripTailIr = (fun (ir : Vuna_dIr_dModel.t_Ir) -> (Vuna_dIr_dTailMark.v_stripTail ir))

# 686 "app/Vuna/Target/Native/Affine.vuna"
let v_flattenApp = (fun (ir : Vuna_dIr_dModel.t_Ir) -> (Vuna_dIr_dAnalysis.v_flattenApp ir))

# 516 "app/Vuna/Target/Native/Affine.vuna"
let v_selfCallArgsOf = (fun (name : string) (arity : int) (ir : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut3 = (v_flattenApp ir) in (match nd_uscrut3 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__155; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__156 } -> (match dtb__155 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__157) -> (if (if (dtb__157 = name) then ((B_dData_dList.v_length dtb__156) = arity) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__156)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 484 "app/Vuna/Target/Native/Affine.vuna"
let v_natSumOf = (fun (name : string) (arity : int) (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (inner : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut4 = (v_stripTailIr inner) in (match nd_uscrut4 with
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__158, dtb__159, dtb__160, dtb__161, dtb__162) -> (match dtb__158 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__163) -> (match ((v_indexOfBid (v_bidOf dtb__163)) ((B_dData_dList.v_map v_bidOf) params)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> (match dtb__160 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> (match (v_stripTailIr (dtb__165).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__166) -> (match ((v_indexOfBid (v_bidOf dtb__166)) ((B_dData_dList.v_map v_bidOf) params)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__167) -> (match dtb__161 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> (let nd_uscrut20 = (dtb__168).Vuna_dIr_dModel.f_IrAlt_irAltBinders in (match nd_uscrut20 with
  | Core.C_List__x58__x58_ (dtb__169, dtb__170) -> (match dtb__170 with
  | Core.C_List_Nil -> (match (((v_selfCallArgsOf name) arity) (v_stripTailIr (dtb__168).Vuna_dIr_dModel.f_IrAlt_irAltBody)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> (if ((((((v_sumArgsOk params) dtb__167) dtb__164) dtb__169) dtb__166) dtb__171) then (B_dData_dMaybe.C_Maybe_Just ({ f_NatSum_nsScrut = (Vuna_dIr_dModel.C_Ir_IrVar (dtb__163)); f_NatSum_nsFresh = dtb__159; f_NatSum_nsZero = dtb__160; f_NatSum_nsSucc = dtb__168; f_NatSum_nsCont = dtb__162; f_NatSum_nsAccIdx = dtb__167; f_NatSum_nsCountIdx = dtb__164; f_NatSum_nsPred = dtb__169; f_NatSum_nsAccB = dtb__166 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 661 "app/Vuna/Target/Native/Affine.vuna"
let v_rewriteCall = (fun (name : string) (target : string) (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (ns : t_NatSum) (fast : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut6 = (v_flattenApp ir) in (match nd_uscrut6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__172; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__173 } -> (match dtb__172 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__174) -> (if (dtb__174 = name) then ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (target))) (((((v_rewriteArgs 0) params) ns) fast) dtb__173)) else ir)
  | _ -> ir
)
  | _ -> failwith "DT: impossible branch"
)))

# 655 "app/Vuna/Target/Native/Affine.vuna"
let v_rewriteVariant = (fun (mc0 : string) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc3 : t_NatSum) (mc4 : bool) (mc5 : Vuna_dIr_dModel.t_Ir) -> (match mc5 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__175) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((((v_rewriteCall mc0) mc1) mc2) mc3) mc4) dtb__175)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrTail (((((((v_rewriteCall mc0) mc1) mc2) mc3) mc4) mc5)))
))

# 643 "app/Vuna/Target/Native/Affine.vuna"
let v_variantInner = (fun (name : string) (target : string) (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (ns : t_NatSum) (fast : bool) -> (let succ = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = ((ns).f_NatSum_nsSucc).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = ((ns).f_NatSum_nsSucc).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((((v_rewriteVariant name) target) params) ns) fast) ((ns).f_NatSum_nsSucc).Vuna_dIr_dModel.f_IrAlt_irAltBody) } in (Vuna_dIr_dModel.C_Ir_IrNatCase ((ns).f_NatSum_nsScrut, (ns).f_NatSum_nsFresh, (ns).f_NatSum_nsZero, (B_dData_dMaybe.C_Maybe_Just (succ)), (ns).f_NatSum_nsCont))))

# 694 "app/Vuna/Target/Native/Affine.vuna"
let v_intifyBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased then b else { b with Vuna_dIr_dModel.f_IrBinder_irBinderTy = (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyInt)) }))

# 691 "app/Vuna/Target/Native/Affine.vuna"
let v_intifyBinders = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((B_dData_dList.v_map v_intifyBinder) bs))

# 587 "app/Vuna/Target/Native/Affine.vuna"
let v_buildNat = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Vuna_dIr_dModel.t_IrDef) (mc4 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc5 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc6 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc7 : t_NatSum) -> (match mc3 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__176, dtb__177, dtb__178, dtb__179, dtb__180, dtb__181, dtb__182, dtb__183) -> (let countB = ((v_nthBinderDflt (mc7).f_NatSum_nsCountIdx) mc6) in (let sBinder = { Vuna_dIr_dModel.f_IrBinder_irBinderId = (Vuna_dIr_dSynthetic.v_backendBinderId (400 + (mc7).f_NatSum_nsAccIdx)); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("acc")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyInt)) } in (let countInt = (v_intifyBinder countB) in (let fastLoopName = (mc1 ^ "$loop") in (let fastLoop = (Vuna_dIr_dModel.C_IrDef_IrDef (fastLoopName, 2, Core.C_List_Nil, (B_dData_dMaybe.C_Maybe_Just ((v_intArrowTy 2))), (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (sBinder, (Core.C_List__x58__x58_ (countInt, Core.C_List_Nil)))), B_dData_dMaybe.C_Maybe_Nothing, (((v_fastLoopBody fastLoopName) sBinder) countInt))), true, false, dtb__183)) in (let fastWrapper = (Vuna_dIr_dModel.C_IrDef_IrDef (mc1, dtb__177, dtb__178, dtb__179, (Vuna_dIr_dModel.C_Ir_IrLam ((v_intifyBinders mc4), mc5, (Vuna_dIr_dModel.C_Ir_IrTail (((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (fastLoopName))) (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar ((mc7).f_NatSum_nsAccB)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (countB)), Core.C_List_Nil)))))), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (countB)), Core.C_List_Nil))))))))), dtb__181, false, dtb__183)) in (let slowInner = (((((v_variantInner mc0) mc2) mc6) mc7) false) in (let slowDef = (Vuna_dIr_dModel.C_IrDef_IrDef (mc2, dtb__177, dtb__178, dtb__179, (Vuna_dIr_dModel.C_Ir_IrLam (mc4, mc5, slowInner)), dtb__181, false, dtb__183)) in (let cond = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtLeInt)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (countB)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt (v_natSumLimit)), Core.C_List_Nil)))))) in (let fastCall = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (mc1))) ((B_dData_dList.v_map (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Vuna_dIr_dModel.C_Ir_IrVar (b)))) mc6)) in (let slowCall = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (mc2))) ((B_dData_dList.v_map (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Vuna_dIr_dModel.C_Ir_IrVar (b)))) mc6)) in (let wrapper = (Vuna_dIr_dModel.C_IrDef_IrDef (mc0, dtb__177, dtb__178, dtb__179, (Vuna_dIr_dModel.C_Ir_IrLam (mc4, mc5, (Vuna_dIr_dModel.C_Ir_IrIf (cond, (Vuna_dIr_dModel.C_Ir_IrTail (fastCall)), (Vuna_dIr_dModel.C_Ir_IrTail (slowCall)))))), dtb__181, dtb__182, dtb__183)) in (Core.C_List__x58__x58_ (fastLoop, (Core.C_List__x58__x58_ (fastWrapper, (Core.C_List__x58__x58_ (slowDef, (Core.C_List__x58__x58_ (wrapper, Core.C_List_Nil))))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 565 "app/Vuna/Target/Native/Affine.vuna"
let rec v_natGo = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc3 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__184, dtb__185) -> (match dtb__184 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__186, dtb__187, dtb__188, dtb__189, dtb__190, dtb__191, dtb__192, dtb__193) -> (match dtb__190 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__194, dtb__195, dtb__196) -> (let params = (v_runtimeBindersOf dtb__194) in (let fastName = (dtb__186 ^ "$sumfast") in (let slowName = (dtb__186 ^ "$sumslow") in (if (if (if (if ((v_hasDefNamed mc0) fastName) then true else ((v_hasDefNamed mc0) slowName)) then true else ((B_dData_dList.v_length params) <> dtb__187)) then true else (Core.v_not ((B_dData_dList.v_length dtb__194) = (B_dData_dList.v_length params)))) then ((((v_natGo mc0) dtb__185) (Core.C_List__x58__x58_ (dtb__184, mc2))) mc3) else (match ((((v_natSumOf dtb__186) dtb__187) params) dtb__196) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_natGo mc0) dtb__185) (Core.C_List__x58__x58_ (dtb__184, mc2))) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__197) -> ((((v_natGo mc0) dtb__185) ((B_dData_dList.v_append ((((((((v_buildNat dtb__186) fastName) slowName) dtb__184) dtb__194) dtb__195) params) dtb__197)) mc2)) (Core.C_List__x58__x58_ (slowName, (Core.C_List__x58__x58_ ((fastName ^ "$loop"), (Core.C_List__x58__x58_ (fastName, mc3)))))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> ((((v_natGo mc0) dtb__185) (Core.C_List__x58__x58_ (dtb__184, mc2))) mc3)
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc2); B_dData_dTuple.f_Tuple2_t2_u1 = mc3 }
  | _ -> failwith "DT: impossible branch"
))

# 562 "app/Vuna/Target/Native/Affine.vuna"
let v_foldNatSums = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((((v_natGo defs) defs) Core.C_List_Nil) Core.C_List_Nil))

# 33 "app/Vuna/Target/Native/Affine.vuna"
let v_afTerms = (fun (p : t_Aff) -> (match p with
  | { f_Aff_afTerms = dtb__198; f_Aff_afConst = dtb__199 } -> dtb__198
  | _ -> failwith "DT: impossible branch"
))

# 34 "app/Vuna/Target/Native/Affine.vuna"
let v_afConst = (fun (p : t_Aff) -> (match p with
  | { f_Aff_afTerms = dtb__200; f_Aff_afConst = dtb__201 } -> dtb__201
  | _ -> failwith "DT: impossible branch"
))

# 220 "app/Vuna/Target/Native/Affine.vuna"
let v_lfCond = (fun (p : t_LoopF) -> (match p with
  | { f_LoopF_lfCond = dtb__202; f_LoopF_lfExit = dtb__203; f_LoopF_lfArgs = dtb__204 } -> dtb__202
  | _ -> failwith "DT: impossible branch"
))

# 221 "app/Vuna/Target/Native/Affine.vuna"
let v_lfExit = (fun (p : t_LoopF) -> (match p with
  | { f_LoopF_lfCond = dtb__205; f_LoopF_lfExit = dtb__206; f_LoopF_lfArgs = dtb__207 } -> dtb__206
  | _ -> failwith "DT: impossible branch"
))

# 222 "app/Vuna/Target/Native/Affine.vuna"
let v_lfArgs = (fun (p : t_LoopF) -> (match p with
  | { f_LoopF_lfCond = dtb__208; f_LoopF_lfExit = dtb__209; f_LoopF_lfArgs = dtb__210 } -> dtb__210
  | _ -> failwith "DT: impossible branch"
))

# 243 "app/Vuna/Target/Native/Affine.vuna"
let v_fdRetained = (fun (p : t_Fold) -> (match p with
  | { f_Fold_fdRetained = dtb__211; f_Fold_fdDelta = dtb__212; f_Fold_fdInitExtra = dtb__213; f_Fold_fdExitExtra = dtb__214; f_Fold_fdUpdates = dtb__215 } -> dtb__211
  | _ -> failwith "DT: impossible branch"
))

# 244 "app/Vuna/Target/Native/Affine.vuna"
let v_fdDelta = (fun (p : t_Fold) -> (match p with
  | { f_Fold_fdRetained = dtb__216; f_Fold_fdDelta = dtb__217; f_Fold_fdInitExtra = dtb__218; f_Fold_fdExitExtra = dtb__219; f_Fold_fdUpdates = dtb__220 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
))

# 245 "app/Vuna/Target/Native/Affine.vuna"
let v_fdInitExtra = (fun (p : t_Fold) -> (match p with
  | { f_Fold_fdRetained = dtb__221; f_Fold_fdDelta = dtb__222; f_Fold_fdInitExtra = dtb__223; f_Fold_fdExitExtra = dtb__224; f_Fold_fdUpdates = dtb__225 } -> dtb__223
  | _ -> failwith "DT: impossible branch"
))

# 246 "app/Vuna/Target/Native/Affine.vuna"
let v_fdExitExtra = (fun (p : t_Fold) -> (match p with
  | { f_Fold_fdRetained = dtb__226; f_Fold_fdDelta = dtb__227; f_Fold_fdInitExtra = dtb__228; f_Fold_fdExitExtra = dtb__229; f_Fold_fdUpdates = dtb__230 } -> dtb__229
  | _ -> failwith "DT: impossible branch"
))

# 247 "app/Vuna/Target/Native/Affine.vuna"
let v_fdUpdates = (fun (p : t_Fold) -> (match p with
  | { f_Fold_fdRetained = dtb__231; f_Fold_fdDelta = dtb__232; f_Fold_fdInitExtra = dtb__233; f_Fold_fdExitExtra = dtb__234; f_Fold_fdUpdates = dtb__235 } -> dtb__235
  | _ -> failwith "DT: impossible branch"
))

# 473 "app/Vuna/Target/Native/Affine.vuna"
let v_nsScrut = (fun (p : t_NatSum) -> (match p with
  | { f_NatSum_nsScrut = dtb__236; f_NatSum_nsFresh = dtb__237; f_NatSum_nsZero = dtb__238; f_NatSum_nsSucc = dtb__239; f_NatSum_nsCont = dtb__240; f_NatSum_nsAccIdx = dtb__241; f_NatSum_nsCountIdx = dtb__242; f_NatSum_nsPred = dtb__243; f_NatSum_nsAccB = dtb__244 } -> dtb__236
  | _ -> failwith "DT: impossible branch"
))

# 474 "app/Vuna/Target/Native/Affine.vuna"
let v_nsFresh = (fun (p : t_NatSum) -> (match p with
  | { f_NatSum_nsScrut = dtb__245; f_NatSum_nsFresh = dtb__246; f_NatSum_nsZero = dtb__247; f_NatSum_nsSucc = dtb__248; f_NatSum_nsCont = dtb__249; f_NatSum_nsAccIdx = dtb__250; f_NatSum_nsCountIdx = dtb__251; f_NatSum_nsPred = dtb__252; f_NatSum_nsAccB = dtb__253 } -> dtb__246
  | _ -> failwith "DT: impossible branch"
))

# 475 "app/Vuna/Target/Native/Affine.vuna"
let v_nsZero = (fun (p : t_NatSum) -> (match p with
  | { f_NatSum_nsScrut = dtb__254; f_NatSum_nsFresh = dtb__255; f_NatSum_nsZero = dtb__256; f_NatSum_nsSucc = dtb__257; f_NatSum_nsCont = dtb__258; f_NatSum_nsAccIdx = dtb__259; f_NatSum_nsCountIdx = dtb__260; f_NatSum_nsPred = dtb__261; f_NatSum_nsAccB = dtb__262 } -> dtb__256
  | _ -> failwith "DT: impossible branch"
))

# 476 "app/Vuna/Target/Native/Affine.vuna"
let v_nsSucc = (fun (p : t_NatSum) -> (match p with
  | { f_NatSum_nsScrut = dtb__263; f_NatSum_nsFresh = dtb__264; f_NatSum_nsZero = dtb__265; f_NatSum_nsSucc = dtb__266; f_NatSum_nsCont = dtb__267; f_NatSum_nsAccIdx = dtb__268; f_NatSum_nsCountIdx = dtb__269; f_NatSum_nsPred = dtb__270; f_NatSum_nsAccB = dtb__271 } -> dtb__266
  | _ -> failwith "DT: impossible branch"
))

# 477 "app/Vuna/Target/Native/Affine.vuna"
let v_nsCont = (fun (p : t_NatSum) -> (match p with
  | { f_NatSum_nsScrut = dtb__272; f_NatSum_nsFresh = dtb__273; f_NatSum_nsZero = dtb__274; f_NatSum_nsSucc = dtb__275; f_NatSum_nsCont = dtb__276; f_NatSum_nsAccIdx = dtb__277; f_NatSum_nsCountIdx = dtb__278; f_NatSum_nsPred = dtb__279; f_NatSum_nsAccB = dtb__280 } -> dtb__276
  | _ -> failwith "DT: impossible branch"
))

# 478 "app/Vuna/Target/Native/Affine.vuna"
let v_nsAccIdx = (fun (p : t_NatSum) -> (match p with
  | { f_NatSum_nsScrut = dtb__281; f_NatSum_nsFresh = dtb__282; f_NatSum_nsZero = dtb__283; f_NatSum_nsSucc = dtb__284; f_NatSum_nsCont = dtb__285; f_NatSum_nsAccIdx = dtb__286; f_NatSum_nsCountIdx = dtb__287; f_NatSum_nsPred = dtb__288; f_NatSum_nsAccB = dtb__289 } -> dtb__286
  | _ -> failwith "DT: impossible branch"
))

# 479 "app/Vuna/Target/Native/Affine.vuna"
let v_nsCountIdx = (fun (p : t_NatSum) -> (match p with
  | { f_NatSum_nsScrut = dtb__290; f_NatSum_nsFresh = dtb__291; f_NatSum_nsZero = dtb__292; f_NatSum_nsSucc = dtb__293; f_NatSum_nsCont = dtb__294; f_NatSum_nsAccIdx = dtb__295; f_NatSum_nsCountIdx = dtb__296; f_NatSum_nsPred = dtb__297; f_NatSum_nsAccB = dtb__298 } -> dtb__296
  | _ -> failwith "DT: impossible branch"
))

# 480 "app/Vuna/Target/Native/Affine.vuna"
let v_nsPred = (fun (p : t_NatSum) -> (match p with
  | { f_NatSum_nsScrut = dtb__299; f_NatSum_nsFresh = dtb__300; f_NatSum_nsZero = dtb__301; f_NatSum_nsSucc = dtb__302; f_NatSum_nsCont = dtb__303; f_NatSum_nsAccIdx = dtb__304; f_NatSum_nsCountIdx = dtb__305; f_NatSum_nsPred = dtb__306; f_NatSum_nsAccB = dtb__307 } -> dtb__306
  | _ -> failwith "DT: impossible branch"
))

# 481 "app/Vuna/Target/Native/Affine.vuna"
let v_nsAccB = (fun (p : t_NatSum) -> (match p with
  | { f_NatSum_nsScrut = dtb__308; f_NatSum_nsFresh = dtb__309; f_NatSum_nsZero = dtb__310; f_NatSum_nsSucc = dtb__311; f_NatSum_nsCont = dtb__312; f_NatSum_nsAccIdx = dtb__313; f_NatSum_nsCountIdx = dtb__314; f_NatSum_nsPred = dtb__315; f_NatSum_nsAccB = dtb__316 } -> dtb__316
  | _ -> failwith "DT: impossible branch"
))
