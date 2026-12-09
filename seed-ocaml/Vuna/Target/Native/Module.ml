open Vuna_runtime
type 'a0 t_NRes = C_NRes_NOk of ('a0) | C_NRes_NFail of (Vuna_dTarget_dNative_dModel.t_NativeErr)
and t_AliasTarget = C_AliasTarget_AliasRt of (Vuna_dIr_dSym.t_IrRtSym) | C_AliasTarget_AliasGlobal of (string)
and t_KnownCallee = C_KnownCallee_KDirect of (string) * (int) | C_KnownCallee_KClosure of (int)
and t_FGen = { f_FGen_fgDefs : Vuna_dIr_dModel.t_IrDef Core.t_List; f_FGen_fgPool : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgFloats : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgSlots : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgSlotCls : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgFams : Vuna_dIr_dModel.t_IrTyDecl Core.t_List; f_FGen_fgNextSlot : int; f_FGen_fgNextLabel : int; f_FGen_fgLams : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List; f_FGen_fgTailRoom : int; f_FGen_fgModule : string Core.t_List; f_FGen_fgOwner : string; f_FGen_fgSelfLabel : string; f_FGen_fgSelfLoop : string; f_FGen_fgSelfParams : int Core.t_List; f_FGen_fgSelfBinds : Vuna_dIr_dModel.t_IrBinder Core.t_List; f_FGen_fgRanges : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List; f_FGen_fgStatics : Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List; f_FGen_fgKnown : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgReenter : bool; f_FGen_fgDirtySlots : int Core.t_List; f_FGen_fgFloatBinds : int Core.t_List; f_FGen_fgFloatRegs : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgFloatSlotRegs : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgAllowDirty : bool; f_FGen_fgThreaded : bool; f_FGen_fgReads : int Core.t_List; f_FGen_fgObsSites : bool; f_FGen_fgOwnerIdx : int }
and t_SelfArgs = { f_SelfArgs_saInstrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List; f_SelfArgs_saState : t_FGen; f_SelfArgs_saPending : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_BoolSelect = C_BoolSelect_BoolAsIs | C_BoolSelect_BoolInvert | C_BoolSelect_BoolStep of (int)
and t_SwitchPlan = { f_SwitchPlan_swScrut : Vuna_dIr_dModel.t_IrBinder; f_SwitchPlan_swAlts : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List; f_SwitchPlan_swFallback : Vuna_dIr_dModel.t_Ir }
and t_LoopRot = { f_LoopRot_lrCond : Vuna_dIr_dModel.t_Ir; f_LoopRot_lrBody : Vuna_dIr_dModel.t_Ir; f_LoopRot_lrExit : Vuna_dIr_dModel.t_Ir; f_LoopRot_lrBodyIsElse : bool }
and t_InitNeeds = { f_InitNeeds_inHeap : bool; f_InitNeeds_inStack : bool; f_InitNeeds_inCpus : bool; f_InitNeeds_inThreads : bool; f_InitNeeds_inScratch : bool; f_InitNeeds_inClock : bool }
and t_NListDesc = { f_NListDesc_nlNilTag : int; f_NListDesc_nlConsTag : int; f_NListDesc_nlConsFields : int; f_NListDesc_nlMaxArity : int }
and t_NativeBuildResult = C_NativeBuildResult_NativeBuildOutcome of (Vuna_dTarget_dNative_dModel.t_NativeOutcome) | C_NativeBuildResult_NativeBuildDump of (Vuna_dIr_dModel.t_IrDef Core.t_List)
and t_NativePass = C_NativePass_NpIrSimplify | C_NativePass_NpSpecialize | C_NativePass_NpLsr | C_NativePass_NpInline | C_NativePass_NpDevirt | C_NativePass_NpInlineAgain | C_NativePass_NpLetFloat | C_NativePass_NpCse | C_NativePass_NpInlineTail | C_NativePass_NpSimplify | C_NativePass_NpIrSimplifyAgain | C_NativePass_NpMergeTailIf | C_NativePass_NpAlias | C_NativePass_NpFoldNatSums | C_NativePass_NpFoldAffine | C_NativePass_NpPrune | C_NativePass_NpAliasAgain | C_NativePass_NpFloatLets
and t_NativeState = { f_NativeState_nsDefs : Vuna_dIr_dModel.t_IrDef Core.t_List; f_NativeState_nsRecNames : string Core.t_List; f_NativeState_nsChanged : bool; f_NativeState_nsAccNames : string Core.t_List; f_NativeState_nsPruned : Vuna_dIr_dModel.t_IrDef Core.t_List; f_NativeState_nsAliased : Vuna_dIr_dModel.t_IrDef Core.t_List }

# 83 "app/Vuna/Target/Native/Module.vuna"
let v_calleeArity = (fun (mc0 : t_KnownCallee) -> (match mc0 with
  | C_KnownCallee_KClosure (dtb__0) -> dtb__0
  | C_KnownCallee_KDirect (dtb__1, dtb__2) -> dtb__2
  | _ -> failwith "DT: impossible branch"
))

# 87 "app/Vuna/Target/Native/Module.vuna"
let v_nbind = (fun mc0 mc1 -> (match mc0 with
  | C_NRes_NFail (dtb__3) -> (C_NRes_NFail (dtb__3))
  | C_NRes_NOk (dtb__4) -> (mc1 dtb__4)
  | _ -> failwith "DT: impossible branch"
))

# 91 "app/Vuna/Target/Native/Module.vuna"
let v_unsupported = (fun (msg : string) -> (C_NRes_NFail ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported (msg)))))

# 94 "app/Vuna/Target/Native/Module.vuna"
let v_internal = (fun (msg : string) -> (C_NRes_NFail ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeInternal (msg)))))

# 109 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_dropLast = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__5, dtb__6) -> (match dtb__6 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> (Core.C_List__x58__x58_ (dtb__5, (v_dropLast dtb__6)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 101 "app/Vuna/Target/Native/Module.vuna"
let v_modulePathOf = (fun (name : string) -> (let parts = ((B_dData_dString.v_split ".") name) in (match (v_dropLast parts) with
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ("Main", Core.C_List_Nil))
  | dtb__7 -> dtb__7
)))

# 117 "app/Vuna/Target/Native/Module.vuna"
let v_allocNameLabel = (fun (i : int) -> ("rt_alloc_name_" ^ (string_of_int i)))

# 123 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_mapIdxGo = (fun (mc0 : int) mc1 mc2 -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__8, dtb__9) -> (Core.C_List__x58__x58_ (((mc1 mc0) dtb__8), (((v_mapIdxGo (mc0 + 1)) mc1) dtb__9)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 120 "app/Vuna/Target/Native/Module.vuna"
let v_mapIdx = (fun f xs -> (((v_mapIdxGo 0) f) xs))

# 187 "app/Vuna/Target/Native/Module.vuna"
let v_freshSlot = (fun (st : t_FGen) -> (let slot = (st).f_FGen_fgNextSlot in (let st1 = { st with f_FGen_fgNextSlot = ((st).f_FGen_fgNextSlot + 1) } in { B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))

# 200 "app/Vuna/Target/Native/Module.vuna"
let v_freshLabel = (fun (st : t_FGen) -> (let label = (Vuna_dTarget_dNative_dAbi.v_nativeJumpLabel (st).f_FGen_fgNextLabel) in (let st1 = { st with f_FGen_fgNextLabel = ((st).f_FGen_fgNextLabel + 1) } in { B_dData_dTuple.f_Tuple2_t2_u0 = label; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))

# 207 "app/Vuna/Target/Native/Module.vuna"
let v_storeSlot = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))

# 210 "app/Vuna/Target/Native/Module.vuna"
let v_loadSlot = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), Core.C_List_Nil)))

# 213 "app/Vuna/Target/Native/Module.vuna"
let v_loadReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (r)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), Core.C_List_Nil)))

# 219 "app/Vuna/Target/Native/Module.vuna"
let v_binderEq = (fun (a : Vuna_dIr_dModel.t_IrBinder) (b : Vuna_dIr_dModel.t_IrBinder) -> ((Vuna_dIr_dModel.v_sameBinderId a) b))

# 222 "app/Vuna/Target/Native/Module.vuna"
let rec v_lookupBinder = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> (if ((v_binderEq mc0) (B_dData_dTuple_dOps.v_firstOf dtb__10)) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__10))) else ((v_lookupBinder mc0) dtb__11))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 227 "app/Vuna/Target/Native/Module.vuna"
let v_pushBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) (slot : int) (st : t_FGen) -> { st with f_FGen_fgSlots = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = b; B_dData_dTuple.f_Tuple2_t2_u1 = slot }, (st).f_FGen_fgSlots)) })

# 236 "app/Vuna/Target/Native/Module.vuna"
let v_setSlotCls = (fun (slot : int) (cls : Vuna_dTarget_dNative_dRepr.t_NCls) (st : t_FGen) -> { st with f_FGen_fgSlotCls = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = cls }, (st).f_FGen_fgSlotCls)) })

# 194 "app/Vuna/Target/Native/Module.vuna"
let v_freshSlotCls = (fun (cls : Vuna_dTarget_dNative_dRepr.t_NCls) (st : t_FGen) -> (let p = (v_freshSlot st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_setSlotCls (B_dData_dTuple_dOps.v_firstOf p)) cls) (B_dData_dTuple_dOps.v_secondOf p)) }))

# 239 "app/Vuna/Target/Native/Module.vuna"
let v_pushBinderCls = (fun (b : Vuna_dIr_dModel.t_IrBinder) (slot : int) (cls : Vuna_dTarget_dNative_dRepr.t_NCls) (st : t_FGen) -> (((v_setSlotCls slot) cls) (((v_pushBinder b) slot) st)))

# 242 "app/Vuna/Target/Native/Module.vuna"
let rec v_slotClsAt = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__12) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__12) else ((v_slotClsAt mc0) dtb__13))
  | Core.C_List_Nil -> Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing
  | _ -> failwith "DT: impossible branch"
))

# 246 "app/Vuna/Target/Native/Module.vuna"
let v_isScalarCls = (fun (mc0 : Vuna_dTarget_dNative_dRepr.t_NCls) -> (match mc0 with
  | Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar -> true
  | _ -> false
))

# 251 "app/Vuna/Target/Native/Module.vuna"
let v_isFloatTy = (fun (st : t_FGen) (mty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match ((Vuna_dIr_dKinds.v_irKindOfTy (st).f_FGen_fgFams) mty) with
  | Vuna_dIr_dKinds.C_IrKind_KFloat -> true
  | _ -> false
))

# 269 "app/Vuna/Target/Native/Module.vuna"
let rec v_lookupIntPair = (fun (mc0 : int) (mc1 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__14) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__14))) else ((v_lookupIntPair mc0) dtb__15))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 266 "app/Vuna/Target/Native/Module.vuna"
let v_floatSlotRegOf = (fun (st : t_FGen) (slot : int) -> ((v_lookupIntPair slot) (st).f_FGen_fgFloatSlotRegs))

# 284 "app/Vuna/Target/Native/Module.vuna"
let v_isFloatParamBinder = (fun (st : t_FGen) (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_isFloatTy st) (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy))

# 287 "app/Vuna/Target/Native/Module.vuna"
let v_clsOfTy = (fun (st : t_FGen) (mty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> ((Vuna_dTarget_dNative_dRepr.v_nKindOfTy (st).f_FGen_fgFams) mty))

# 291 "app/Vuna/Target/Native/Module.vuna"
let v_binderCls = (fun (st : t_FGen) (fallback : Vuna_dTarget_dNative_dRepr.t_NCls B_dData_dMaybe.t_Maybe) (b : Vuna_dIr_dModel.t_IrBinder) -> (match ((Vuna_dTarget_dNative_dRepr.v_nKindOfTy (st).f_FGen_fgFams) (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy) with
  | Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing -> (match fallback with
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> dtb__16
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing
  | _ -> failwith "DT: impossible branch"
)
  | dtb__17 -> dtb__17
))

# 302 "app/Vuna/Target/Native/Module.vuna"
let v_valueCls = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__18, dtb__19, dtb__20) -> (if (if (v_isScalarCls ((v_clsOfTy mc0) dtb__18)) then (v_isScalarCls ((v_clsOfTy mc0) dtb__19)) else false) then Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar else Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__21) -> (((v_binderCls mc0) B_dData_dMaybe.C_Maybe_Nothing) dtb__21)
  | _ -> (match ((((Vuna_dTarget_dNative_dRepr.v_nValueCls (mc0).f_FGen_fgFams) (mc0).f_FGen_fgDefs) Core.C_List_Nil) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> dtb__22
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing
  | _ -> failwith "DT: impossible branch"
)
))

# 311 "app/Vuna/Target/Native/Module.vuna"
let v_isErasedBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased)

# 315 "app/Vuna/Target/Native/Module.vuna"
let v_restoreBinderScope = (fun (st : t_FGen) (slots : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> { st with f_FGen_fgSlots = slots })

# 318 "app/Vuna/Target/Native/Module.vuna"
let v_runtimeBinders = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Core.v_not (v_isErasedBinder b)))) bs))

# 324 "app/Vuna/Target/Native/Module.vuna"
let rec v_findDef = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (if ((Vuna_dIr_dModel.v_irDefName dtb__23) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__23)) else ((v_findDef mc0) dtb__24))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 328 "app/Vuna/Target/Native/Module.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__25, dtb__26) -> (if (mc0 = dtb__25) then true else ((v_memStr mc0) dtb__26))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 332 "app/Vuna/Target/Native/Module.vuna"
let rec v_memInt = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__27, dtb__28) -> (if (mc0 = dtb__27) then true else ((v_memInt mc0) dtb__28))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 336 "app/Vuna/Target/Native/Module.vuna"
let v_binderIdOf = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (b).Vuna_dIr_dModel.f_IrBinder_irBinderId)

# 258 "app/Vuna/Target/Native/Module.vuna"
let v_isFloatBindBinder = (fun (st : t_FGen) (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_memInt (v_binderIdOf b)) (st).f_FGen_fgFloatBinds))

# 262 "app/Vuna/Target/Native/Module.vuna"
let v_floatRegOf = (fun (st : t_FGen) (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_lookupIntPair (v_binderIdOf b)) (st).f_FGen_fgFloatRegs))

# 278 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_assignFloatRegs = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__29, dtb__30) -> (if (mc0 > 15) then Core.C_List_Nil else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_binderIdOf dtb__29); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }, ((v_assignFloatRegs (mc0 + 1)) dtb__30))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 275 "app/Vuna/Target/Native/Module.vuna"
let v_floatParamRegs = (fun (st : t_FGen) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((v_assignFloatRegs 8) ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_isFloatParamBinder st) b))) bs)))

# 342 "app/Vuna/Target/Native/Module.vuna"
let v_addLit = (fun (pool : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (labelOf : (int) -> string) (s : string) -> (if ((v_memStr s) ((B_dData_dList.v_map (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) pool)) then pool else ((B_dData_dList.v_append pool) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = s; B_dData_dTuple.f_Tuple2_t2_u1 = (labelOf (B_dData_dList.v_length pool)) }, Core.C_List_Nil)))))

# 347 "app/Vuna/Target/Native/Module.vuna"
let v_moduleKeyOf = (fun (name : string) -> ((B_dData_dString.v_join ".") (v_modulePathOf name)))

# 368 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_putPool = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__31, dtb__32) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__31) = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__32)) else (Core.C_List__x58__x58_ (dtb__31, (((v_putPool mc0) mc1) dtb__32))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 373 "app/Vuna/Target/Native/Module.vuna"
let rec v_modulePoolOf = (fun (mc0 : string) (mc1 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__33, dtb__34) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__33) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__33) else ((v_modulePoolOf mc0) dtb__34))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 361 "app/Vuna/Target/Native/Module.vuna"
let v_addDefToPools = (fun (litsOf : (Vuna_dIr_dModel.t_IrDef) -> string Core.t_List) (labelOf : (int) -> string) (pools : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (d : Vuna_dIr_dModel.t_IrDef) -> (let k = (v_moduleKeyOf (Vuna_dIr_dModel.v_irDefName d)) in (let pool = (((B_dData_dList.v_foldl (fun (p0 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (s : string) -> (((v_addLit p0) labelOf) s))) ((v_modulePoolOf k) pools)) (litsOf d)) in (((v_putPool k) pool) pools))))

# 358 "app/Vuna/Target/Native/Module.vuna"
let v_modulePoolsOf = (fun (litsOf : (Vuna_dIr_dModel.t_IrDef) -> string Core.t_List) (labelOf : (int) -> string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((B_dData_dList.v_foldl ((v_addDefToPools litsOf) labelOf)) Core.C_List_Nil) defs))

# 352 "app/Vuna/Target/Native/Module.vuna"
let v_modulePools = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_modulePoolsOf Vuna_dIr_dAnalysis.v_irStringsOfDef) Vuna_dTarget_dNative_dAbi.v_nativeStrLitLabel) defs))

# 355 "app/Vuna/Target/Native/Module.vuna"
let v_moduleFloatPools = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_modulePoolsOf Vuna_dIr_dAnalysis.v_irFloatLitsOfDef) Vuna_dTarget_dNative_dAbi.v_nativeFloatLitLabel) defs))

# 377 "app/Vuna/Target/Native/Module.vuna"
let rec v_poolLabelOf = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__35, dtb__36) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__35) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__35))) else ((v_poolLabelOf mc0) dtb__36))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 381 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_poolItems = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__37, dtb__38) -> (match dtb__37 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__39; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 } -> (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeStrLit_nsLabel = dtb__40; Vuna_dTarget_dNative_dModel.f_NativeStrLit_nsText = dtb__39 }, (v_poolItems dtb__38)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 385 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_floatPoolItems = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__41, dtb__42) -> (match dtb__41 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__43; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 } -> (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeFloatLit_nflLabel = dtb__44; Vuna_dTarget_dNative_dModel.f_NativeFloatLit_nflText = (Vuna_dIr_dFloatLiteral.v_irFloatLitText dtb__43) }, (v_floatPoolItems dtb__42)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 393 "app/Vuna/Target/Native/Module.vuna"
let rec v_loadArgRegs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__45, dtb__46) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__47, dtb__48) -> ((B_dData_dList.v_append ((v_loadReg dtb__45) dtb__47)) ((v_loadArgRegs dtb__46) dtb__48))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 401 "app/Vuna/Target/Native/Module.vuna"
let rec v_argRegAtIn = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__49, dtb__50) -> (if (mc0 = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__49)) else ((v_argRegAtIn (mc0 - 1)) dtb__50))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 398 "app/Vuna/Target/Native/Module.vuna"
let v_argRegAt = (fun (i : int) -> ((v_argRegAtIn i) Vuna_dTarget_dNative_dAbi.v_nativeArgRegs))

# 523 "app/Vuna/Target/Native/Module.vuna"
let v_pushOne = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPush (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil)))))

# 515 "app/Vuna/Target/Native/Module.vuna"
let v_pushStackArgs = (fun (slots : int Core.t_List) -> (let k = (B_dData_dList.v_length slots) in (let pad = (if ((Vuna_dTarget_dNative_dAbi.v_nativeStackPadBytes k) = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), Core.C_List_Nil))) in (let pushes = ((B_dData_dList.v_concatMap v_pushOne) (B_dData_dList.v_reverse slots)) in ((B_dData_dList.v_append pad) pushes)))))

# 501 "app/Vuna/Target/Native/Module.vuna"
let v_callSlotsInstrs = (fun (label : string) (slots : int Core.t_List) -> (let regSlots = ((B_dData_dList.v_take Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) slots) in (let stackSlots = ((B_dData_dList.v_drop Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) slots) in (let k = (B_dData_dList.v_length stackSlots) in (let pad = (Vuna_dTarget_dNative_dAbi.v_nativeStackPadBytes k) in (let popped = ((bi_natMul 8 k) + pad) in ((B_dData_dList.v_append (v_pushStackArgs stackSlots)) ((B_dData_dList.v_append ((v_loadArgRegs Vuna_dTarget_dNative_dAbi.v_nativeArgRegs) regSlots)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall (label)), Core.C_List_Nil))) (if (popped = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (popped)))), Core.C_List_Nil))))))))))))

# 531 "app/Vuna/Target/Native/Module.vuna"
let v_tailCallFits = (fun (st : t_FGen) (kOut : int) -> ((8 * kOut) <= (st).f_FGen_fgTailRoom))

# 536 "app/Vuna/Target/Native/Module.vuna"
let rec v_tailStackArgMoves = (fun (mc0 : int) (mc1 : int) (mc2 : int Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__51, dtb__52) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__51))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (16 + (8 * (mc1 - mc0))))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) (((v_tailStackArgMoves mc0) (mc1 + 1)) dtb__52))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 546 "app/Vuna/Target/Native/Module.vuna"
let v_tailCallSlotsInstrs = (fun (label : string) (slots : int Core.t_List) -> (let regSlots = ((B_dData_dList.v_take Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) slots) in (let stackSlots = ((B_dData_dList.v_drop Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) slots) in ((B_dData_dList.v_append (((v_tailStackArgMoves Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) stackSlots)) ((B_dData_dList.v_append ((v_loadArgRegs Vuna_dTarget_dNative_dAbi.v_nativeArgRegs) regSlots)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (label)), Core.C_List_Nil)))))))))))

# 558 "app/Vuna/Target/Native/Module.vuna"
let v_nativeFuncLabelOf = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel)

# 561 "app/Vuna/Target/Native/Module.vuna"
let v_hasFuncLabel = (fun (label : string) (fs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if ((v_nativeFuncLabelOf f) = label) then true else acc))) false) fs))

# 566 "app/Vuna/Target/Native/Module.vuna"
let v_closureArgLoad = (fun (i : int) -> (match (v_argRegAt (i + 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__53) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__53)))), Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeStackArgOff (i + 1)))))), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 590 "app/Vuna/Target/Native/Module.vuna"
let v_wrapperShifts = (fun (arity : int) -> ((B_dData_dList.v_concatMap (fun (i : int) -> (let nd_uscrut2 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_argRegAt i); B_dData_dTuple.f_Tuple2_t2_u1 = (v_argRegAt (i + 1)) } in (match nd_uscrut2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__54; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__55 } -> (match dtb__54 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> (match dtb__55 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__57) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__56)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__57)))), Core.C_List_Nil))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> failwith "DT: impossible branch"
)))) ((B_dData_dList.v_range 0) arity)))

# 599 "app/Vuna/Target/Native/Module.vuna"
let v_nativeStaticClosureLabel = (fun (label : string) (arity : int) -> (String.concat "" ["vuna_static_"; (Vuna_dTarget_dNative_dAbi.v_nativeName label); "_"; (string_of_int arity)]))

# 602 "app/Vuna/Target/Native/Module.vuna"
let rec v_hasNativeClosure = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__58, dtb__59) -> (if ((dtb__58).Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel = mc0) then true else ((v_hasNativeClosure mc0) dtb__59))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 619 "app/Vuna/Target/Native/Module.vuna"
let v_isCafDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> ((Vuna_dIr_dModel.v_irDefArity d) = 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 435 "app/Vuna/Target/Native/Module.vuna"
let rec v_directArgOperand = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__61) -> (match ((v_findDef dtb__61) (mc0).f_FGen_fgDefs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> (if (v_isCafDef dtb__62) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip ((Vuna_dTarget_dNative_dAbi.v_nativeCafCellLabel dtb__61))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__63) -> (if ((v_isFloatBindBinder mc0) dtb__63) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__63) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> (if ((v_memInt dtb__64) (mc0).f_FGen_fgDirtySlots) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__64))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__65, dtb__66, dtb__67) -> ((v_directArgOperand mc0) dtb__67)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__68) -> (if (if (dtb__68 < ((0 - 4611686018427387903) - 1)) then true else (dtb__68 > 4611686018427387903)) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__68)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 452 "app/Vuna/Target/Native/Module.vuna"
let rec v_directArgLoads = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__69, dtb__70) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__71, dtb__72) -> (match ((v_directArgOperand mc0) dtb__71) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (match (((v_directArgLoads mc0) dtb__70) dtb__72) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__69)), dtb__73)), dtb__74))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__75, dtb__76) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 615 "app/Vuna/Target/Native/Module.vuna"
let v_cafCellOf = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (if (v_isCafDef d) then (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel = (Vuna_dTarget_dNative_dAbi.v_nativeCafCellLabel (Vuna_dIr_dModel.v_irDefName d)); Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize = 8; Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign = 8 }, Core.C_List_Nil)) else Core.C_List_Nil))

# 609 "app/Vuna/Target/Native/Module.vuna"
let v_cafBssOf = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel = Vuna_dTarget_dNative_dAbi.v_nativeCafBeginLabel; Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize = 0; Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign = 8 }, Core.C_List_Nil))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_cafCellOf) defs)) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel = Vuna_dTarget_dNative_dAbi.v_nativeCafEndLabel; Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize = 0; Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign = 8 }, Core.C_List_Nil)))))

# 626 "app/Vuna/Target/Native/Module.vuna"
let v_cafNamesOf = (fun (mainName : string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_concatMap (fun (d : Vuna_dIr_dModel.t_IrDef) -> (if (if (v_isCafDef d) then ((Vuna_dIr_dModel.v_irDefName d) <> mainName) else false) then (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.v_irDefName d), Core.C_List_Nil)) else Core.C_List_Nil))) defs))

# 649 "app/Vuna/Target/Native/Module.vuna"
let rec v_cafCount = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (1 + (v_cafCount dtb__78))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 677 "app/Vuna/Target/Native/Module.vuna"
let v_refsOfBody = (fun (mc0 : Vuna_dIr_dModel.t_Ir B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> (Vuna_dIr_dAnalysis.v_irGlobalsOf dtb__79)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 645 "app/Vuna/Target/Native/Module.vuna"
let v_cafBudget = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((8 + (v_cafCount defs)) + (((B_dData_dList.v_foldl (fun (acc : int) (d : Vuna_dIr_dModel.t_IrDef) -> (acc + (v_cafCount (v_refsOfBody (Vuna_dIr_dModel.v_irDefBody d)))))) 0) defs)))

# 660 "app/Vuna/Target/Native/Module.vuna"
let rec v_cafReach = (fun (fuel : int) (tbl : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (work : string Core.t_List) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (if (fuel <= 0) then seen else (match work with
  | Core.C_List_Nil -> seen
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__80) seen) then ((((v_cafReach (fuel - 1)) tbl) dtb__81) seen) else (let seen1 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__80) true) seen) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__80) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_cafReach (fuel - 1)) tbl) dtb__81) seen1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> ((((v_cafReach (fuel - 1)) tbl) ((B_dData_dList.v_append (v_refsOfBody (Vuna_dIr_dModel.v_irDefBody dtb__82))) dtb__81)) seen1)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 654 "app/Vuna/Target/Native/Module.vuna"
let v_cafDepsOf = (fun (fuel : int) (tbl : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (nameSet : (string, bool) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((B_dData_dList.v_filter (fun (m : string) -> (if (m <> name) then ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) m) nameSet) else false))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (B_dContainer_dHashMap.v_toList ((((v_cafReach fuel) tbl) (Core.C_List__x58__x58_ (name, Core.C_List_Nil))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil))))))

# 702 "app/Vuna/Target/Native/Module.vuna"
let rec v_depsPlaced = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__83, dtb__84) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__83) mc0) then ((v_depsPlaced mc0) dtb__84) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 683 "app/Vuna/Target/Native/Module.vuna"
let rec v_cafOrderRounds = (fun (fuel : int) (deps : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (placed : string Core.t_List) (placedSet : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (if (fuel <= 0) then ((B_dData_dList.v_append placed) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) deps)) else (match deps with
  | Core.C_List_Nil -> placed
  | _ -> (let ready = ((B_dData_dList.v_filter (fun (p : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> ((v_depsPlaced placedSet) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) deps) in (let rest = ((B_dData_dList.v_filter (fun (p : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((v_depsPlaced placedSet) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))))) deps) in (match ready with
  | Core.C_List_Nil -> ((B_dData_dList.v_append placed) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) deps))
  | _ -> (let readyNames = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) ready) in (let placedSet1 = (((B_dData_dList.v_foldl (fun (s : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Obj.magic n)) true) (Obj.magic s)))) placedSet) readyNames) in ((((v_cafOrderRounds (fuel - 1)) rest) ((B_dData_dList.v_append placed) readyNames)) placedSet1)))
)))
)))

# 633 "app/Vuna/Target/Native/Module.vuna"
let v_cafOrderOf = (fun (mainName : string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let names = ((v_cafNamesOf mainName) defs) in (let nameSet = (B_dContainer_dHashMap.v_ofNames names) in (let tbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (d : Vuna_dIr_dModel.t_IrDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })) defs)) in (let budget = (v_cafBudget defs) in (let deps = ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_cafDepsOf budget) tbl) nameSet) n) })) names) in ((((v_cafOrderRounds (1 + (v_cafCount deps))) deps) Core.C_List_Nil) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil))))))))

# 726 "app/Vuna/Target/Native/Module.vuna"
let v_rtValueArityOf = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (if ((Vuna_dTarget_dNative_dRuntime.v_nativeRtValueArity sym) > 0) then (Vuna_dTarget_dNative_dRuntime.v_nativeRtValueArity sym) else (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText sym))))

# 798 "app/Vuna/Target/Native/Module.vuna"
let rec v_selfSlotMoves = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__87, dtb__88) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__85))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__87))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) ((v_selfSlotMoves dtb__86) dtb__88))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 826 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_floatParamSlots = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : t_FGen) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__89, dtb__90) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__91, dtb__92) -> (if ((v_isFloatBindBinder mc2) dtb__91) then (Core.C_List__x58__x58_ (dtb__89, (((v_floatParamSlots dtb__90) dtb__92) mc2))) else (((v_floatParamSlots dtb__90) dtb__92) mc2))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 859 "app/Vuna/Target/Native/Module.vuna"
let v_dirtyArgState = (fun (st : t_FGen) (dst : int) (a : Vuna_dIr_dModel.t_Ir) -> (if (if ((v_memInt dst) (st).f_FGen_fgDirtySlots) then (Vuna_dTarget_dNative_dDirty.v_dirtySafeArg a) else false) then { st with f_FGen_fgAllowDirty = true } else st))

# 863 "app/Vuna/Target/Native/Module.vuna"
let v_restoreDirty = (fun (st : t_FGen) (base : t_FGen) -> { st with f_FGen_fgAllowDirty = (base).f_FGen_fgAllowDirty })

# 901 "app/Vuna/Target/Native/Module.vuna"
let v_irFindDefLocal = Vuna_dIr_dAlias.v_irFindDef

# 887 "app/Vuna/Target/Native/Module.vuna"
let v_aliasTargetOf = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (name : string) -> (match ((v_irFindDefLocal name) defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> (if ((Vuna_dIr_dModel.v_irDefArity dtb__93) <> 0) then (B_dData_dMaybe.C_Maybe_Just ((C_AliasTarget_AliasGlobal (name)))) else (let nd_uscrut5 = (((Vuna_dIr_dAlias.v_irAliasTargetOf fuel) defs) name) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__94) -> (match dtb__94 with
  | Vuna_dIr_dAlias.C_IrRtAlias_IrAliasGlobal (dtb__95) -> (B_dData_dMaybe.C_Maybe_Just ((C_AliasTarget_AliasGlobal (dtb__95))))
  | Vuna_dIr_dAlias.C_IrRtAlias_IrAliasRt (dtb__96) -> (B_dData_dMaybe.C_Maybe_Just ((C_AliasTarget_AliasRt (dtb__96))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 946 "app/Vuna/Target/Native/Module.vuna"
let rec v_lookupKnown = (fun (mc0 : int) (mc1 : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__97, dtb__98) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__97) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__97))) else ((v_lookupKnown mc0) dtb__98))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 950 "app/Vuna/Target/Native/Module.vuna"
let v_rtLeafCallee = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> (let a = (v_rtValueArityOf sym) in (if (a > 0) then (B_dData_dMaybe.C_Maybe_Just ((C_KnownCallee_KDirect (dtb__99, a)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 1004 "app/Vuna/Target/Native/Module.vuna"
let v_partialCallee = (fun (mc0 : t_KnownCallee B_dData_dMaybe.t_Maybe) (mc1 : int) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__100) -> (let a = (v_calleeArity dtb__100) in (if (mc1 < a) then (B_dData_dMaybe.C_Maybe_Just ((C_KnownCallee_KClosure ((a - mc1))))) else B_dData_dMaybe.C_Maybe_Nothing))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 913 "app/Vuna/Target/Native/Module.vuna"
let rec v_knownCalleeFuel = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (known : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__101) -> (((v_globalCallee (fuel - 1)) defs) dtb__101)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__102) -> (v_rtLeafCallee dtb__102)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__103, dtb__104, dtb__105) -> (let n = (B_dData_dList.v_length (v_runtimeBinders dtb__103)) in (if (n > 0) then (B_dData_dMaybe.C_Maybe_Just ((C_KnownCallee_KClosure (n)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__106) -> ((v_lookupKnown (dtb__106).Vuna_dIr_dModel.f_IrBinder_irBinderId) known)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__107, dtb__108, dtb__109) -> ((((v_knownCalleeFuel (fuel - 1)) defs) known) dtb__109)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__110) -> ((((v_knownCalleeFuel (fuel - 1)) defs) known) dtb__110)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__111, dtb__112, dtb__113) -> (match (Vuna_dIr_dAnalysis.v_flattenApp ir) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__114; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__115 } -> ((v_partialCallee ((((v_knownCalleeFuel (fuel - 1)) defs) known) dtb__114)) (B_dData_dList.v_length dtb__115))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__116, dtb__117, dtb__118, dtb__119) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__120, dtb__121, dtb__122, dtb__123) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__124, dtb__125, dtb__126, dtb__127) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__128, dtb__129) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__130) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__131) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__132) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__133) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__134, dtb__135, dtb__136) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__137, dtb__138, dtb__139) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__140, dtb__141, dtb__142, dtb__143) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__144, dtb__145, dtb__146, dtb__147, dtb__148) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__149) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__150, dtb__151, dtb__152, dtb__153, dtb__154) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
# 959 "app/Vuna/Target/Native/Module.vuna"
and v_globalCallee = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (name : string) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findDef name) defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> (let arity = (Vuna_dIr_dModel.v_irDefArity dtb__155) in (if (arity > 0) then (B_dData_dMaybe.C_Maybe_Just ((C_KnownCallee_KDirect ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name), arity)))) else (match (Vuna_dIr_dModel.v_irDefBody dtb__155) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__156) -> (match (Vuna_dIr_dTailMark.v_stripTail dtb__156) with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__157) -> (v_rtLeafCallee dtb__157)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__158) -> (if (dtb__158 = name) then B_dData_dMaybe.C_Maybe_Nothing else (((v_globalCallee (fuel - 1)) defs) dtb__158))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__159, dtb__160, dtb__161) -> (let n = (B_dData_dList.v_length (v_runtimeBinders dtb__159)) in (if (n > 0) then (B_dData_dMaybe.C_Maybe_Just ((C_KnownCallee_KClosure (n)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__162, dtb__163, dtb__164) -> (match (Vuna_dIr_dAnalysis.v_flattenApp (Vuna_dIr_dTailMark.v_stripTail dtb__156)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__165; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__166 } -> ((v_partialCallee ((((v_knownCalleeFuel (fuel - 1)) defs) Core.C_List_Nil) dtb__165)) (B_dData_dList.v_length dtb__166))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__167) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__168, dtb__169, dtb__170, dtb__171) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__172, dtb__173, dtb__174, dtb__175) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__176, dtb__177, dtb__178, dtb__179) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__180, dtb__181) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__182, dtb__183, dtb__184) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__185) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__186) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__187) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__188) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__189, dtb__190, dtb__191) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__192) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__193, dtb__194, dtb__195) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__196, dtb__197, dtb__198, dtb__199) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__200, dtb__201, dtb__202, dtb__203, dtb__204) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__205) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__206, dtb__207, dtb__208, dtb__209, dtb__210) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 910 "app/Vuna/Target/Native/Module.vuna"
let v_knownCalleeOf = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (known : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_knownCalleeFuel 256) defs) known) ir))

# 1018 "app/Vuna/Target/Native/Module.vuna"
let rec v_anyCap = (fun (mc0 : int) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__211, dtb__212) -> (match dtb__211 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__213; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__214 } -> (if ((dtb__213).Vuna_dIr_dModel.f_IrBinder_irBinderId = mc0) then true else ((v_anyCap mc0) dtb__212))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1015 "app/Vuna/Target/Native/Module.vuna"
let v_knownKept = (fun (mc0 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__215; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__216 } -> ((v_anyCap dtb__215) mc0)
  | _ -> failwith "DT: impossible branch"
))

# 1012 "app/Vuna/Target/Native/Module.vuna"
let v_filterKnown = (fun (caps : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (known : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dList.v_filter (v_knownKept caps)) known))

# 1111 "app/Vuna/Target/Native/Module.vuna"
let rec v_staticImmValue = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__217, dtb__218, dtb__219) -> (v_staticImmValue dtb__219)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__220) -> (B_dData_dMaybe.C_Maybe_Just ((if dtb__220 then 1 else 0)))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__221) -> (B_dData_dMaybe.C_Maybe_Just (dtb__221))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1100 "app/Vuna/Target/Native/Module.vuna"
let rec v_staticImmArgs = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__222, dtb__223) -> (match (v_staticImmValue dtb__222) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__224) -> (match (v_staticImmArgs dtb__223) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__225) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__224, dtb__225))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1118 "app/Vuna/Target/Native/Module.vuna"
let rec v_immKey = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__226, dtb__227) -> (String.concat "" [(string_of_int dtb__226); "_"; (v_immKey dtb__227)])
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1128 "app/Vuna/Target/Native/Module.vuna"
let v_receivedMove = (fun (k : int) (i : int) -> (match (v_argRegAt (k + i)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> (match (v_argRegAt (i + 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__229) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__228) dtb__229) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__228)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__229)))), Core.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1124 "app/Vuna/Target/Native/Module.vuna"
let v_receivedMoves = (fun (k : int) (r : int) -> ((B_dData_dList.v_concatMap (v_receivedMove k)) (B_dData_dList.v_reverse ((B_dData_dList.v_range 0) r))))

# 1138 "app/Vuna/Target/Native/Module.vuna"
let rec v_capturedMoves = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__230, dtb__231) -> (match (v_argRegAt mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__232)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__230)))), Core.C_List_Nil))) ((v_capturedMoves (mc0 + 1)) dtb__231))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1082 "app/Vuna/Target/Native/Module.vuna"
let v_staticPartialApply = (fun (st : t_FGen) (keyBase : string) (target : string) (arity : int) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (if (if ((B_dData_dList.v_length args) > 0) then ((B_dData_dList.v_length args) < arity) else false) then (arity <= Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) else false) then (match (v_staticImmArgs args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> (let key = (Vuna_dTarget_dNative_dAbi.v_nativeName (String.concat "" [keyBase; "_"; (string_of_int arity); "_"; (string_of_int (B_dData_dList.v_length args)); "_"; (v_immKey dtb__233)])) in (let codeLabel = ("vuna_partial_shim_" ^ key) in (let cloLabel = ("vuna_static_partial_" ^ key) in (let body = ((B_dData_dList.v_append ((v_receivedMoves (B_dData_dList.v_length args)) (arity - (B_dData_dList.v_length args)))) ((B_dData_dList.v_append ((v_capturedMoves 0) dtb__233)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (target)), Core.C_List_Nil)))) in (let st1 = (if ((v_hasFuncLabel codeLabel) (st).f_FGen_fgLams) then st else { st with f_FGen_fgLams = ((B_dData_dList.v_append (st).f_FGen_fgLams) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = codeLabel; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = 0; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = body; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = (st).f_FGen_fgModule }, Core.C_List_Nil))) }) in (let st2 = (if ((v_hasNativeClosure cloLabel) (st1).f_FGen_fgStatics) then st1 else { st1 with f_FGen_fgStatics = ((B_dData_dList.v_append (st1).f_FGen_fgStatics) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel = cloLabel; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncCode = codeLabel; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncArity = (arity - (B_dData_dList.v_length args)) }, Core.C_List_Nil))) }) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, cloLabel)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))

# 1159 "app/Vuna/Target/Native/Module.vuna"
let rec v_memReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__234, dtb__235) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__234) then true else ((v_memReg mc0) dtb__235))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1163 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_dropReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__236, dtb__237) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__236) then dtb__237 else (Core.C_List__x58__x58_ (dtb__236, ((v_dropReg mc0) dtb__237))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1169 "app/Vuna/Target/Native/Module.vuna"
let v_scalarRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, Core.C_List_Nil))))))))))

# 1183 "app/Vuna/Target/Native/Module.vuna"
let rec v_nonRaxIn = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__238, dtb__239) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__238) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_nonRaxIn dtb__239) else (B_dData_dMaybe.C_Maybe_Just (dtb__238)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1174 "app/Vuna/Target/Native/Module.vuna"
let v_pickFirst = (fun (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (avoidRax : bool) -> (if (Core.v_not avoidRax) then pool else (match (v_nonRaxIn pool) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> (Core.C_List__x58__x58_ (dtb__240, ((v_dropReg dtb__240) pool)))
  | B_dData_dMaybe.C_Maybe_Nothing -> pool
  | _ -> failwith "DT: impossible branch"
)))

# 1188 "app/Vuna/Target/Native/Module.vuna"
let rec v_needsRax = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__241) -> (v_needsRax dtb__241)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__242, dtb__243, dtb__244) -> (v_needsRax dtb__244)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__245, dtb__246) -> (if ((Vuna_dIr_dSym.v_irRtSymText dtb__245) = "/") then (let nd_uscrut3 = dtb__246 in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__247, dtb__248) -> (match dtb__248 with
  | Core.C_List__x58__x58_ (dtb__249, dtb__250) -> (match dtb__249 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__251) -> (match dtb__250 with
  | Core.C_List_Nil -> (let nd_uscrut12 = (Vuna_dTarget_dNative_dSelect.v_divPlanOf dtb__251) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__252) -> (match dtb__252 with
  | Vuna_dTarget_dNative_dSelect.C_DivPlan_DivMagic (dtb__253, dtb__254, dtb__255) -> true
  | Vuna_dTarget_dNative_dSelect.C_DivPlan_DivIdiv (dtb__256) -> true
  | _ -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__246)
)
  | _ -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__246)
))
  | _ -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__246)
)
  | _ -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__246)
)
  | _ -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__246)
)
  | _ -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__246)
)) else (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__246))
  | _ -> false
))

# 1205 "app/Vuna/Target/Native/Module.vuna"
let v_atomToReg = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__257) -> (match ((v_poolLabelOf dtb__257) (mc0).f_FGen_fgPool) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__258) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (mc1, dtb__258)), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__259) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__259)))), Core.C_List_Nil))))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__260) -> (if ((v_isFloatBindBinder mc0) dtb__260) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__260) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__261) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__261))))), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1224 "app/Vuna/Target/Native/Module.vuna"
let v_strInline = (fun (st : t_FGen) (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (sym = "strLength") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__262, dtb__263) -> (match dtb__263 with
  | Core.C_List_Nil -> (match (((v_atomToReg st) Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__262) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__264) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__264) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (sym = "strAt") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__265, dtb__266) -> (match dtb__266 with
  | Core.C_List__x58__x58_ (dtb__267, dtb__268) -> (match dtb__268 with
  | Core.C_List_Nil -> (let nd_uscrut11 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_atomToReg st) Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__265); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_atomToReg st) Vuna_dTarget_dNative_dModel.C_Reg_R11) dtb__267) } in (match nd_uscrut11 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__269; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__270 } -> (match dtb__269 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__271) -> (match dtb__270 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__272) -> (let slowP = (v_freshLabel st) in (let slow = (B_dData_dTuple_dOps.v_firstOf slowP) in (let doneP = (v_freshLabel (B_dData_dTuple_dOps.v_secondOf slowP)) in (let done_ = (B_dData_dTuple_dOps.v_firstOf doneP) in (let body = ((B_dData_dList.v_append dtb__271) ((B_dData_dList.v_append dtb__272) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", slow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", slow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_R11, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (done_)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (slow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((0 - 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (done_)), Core.C_List_Nil)))))))))))))))))))))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf doneP) })))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 1274 "app/Vuna/Target/Native/Module.vuna"
let v_floatBinOf = (fun (mc0 : string) -> (if (mc0 = "bi_add_float") then "add" else (if (mc0 = "bi_sub_float") then "sub" else (if (mc0 = "bi_mul_float") then "mul" else "div"))))

# 1341 "app/Vuna/Target/Native/Module.vuna"
let rec v_floatLitLabel = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__273) -> ((v_poolLabelOf dtb__273) (mc0).f_FGen_fgFloats)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__274, dtb__275, dtb__276) -> ((v_floatLitLabel mc0) dtb__276)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1355 "app/Vuna/Target/Native/Module.vuna"
let v_floatLeafSymOf = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__277) -> (let nd_uscrut3 = (((v_aliasTargetOf 8) (mc0).f_FGen_fgDefs) dtb__277) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (match dtb__278 with
  | C_AliasTarget_AliasRt (dtb__279) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dSym.v_irRtSymText dtb__279)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__280) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dSym.v_irRtSymText dtb__280)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1411 "app/Vuna/Target/Native/Module.vuna"
let v_allocLeafToR11 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc_leaf"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))))

# 1417 "app/Vuna/Target/Native/Module.vuna"
let v_floatSlotRead = (fun (st : t_FGen) (x : int) (slot : int) -> (match ((v_floatSlotRegOf st) slot) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (x, dtb__281)), Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (x, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1425 "app/Vuna/Target/Native/Module.vuna"
let v_boxFloatSlot = (fun (st : t_FGen) (slot : int) -> (match ((v_floatSlotRegOf st) slot) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> ((B_dData_dList.v_append v_allocLeafToR11) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R11, 0)), dtb__282)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)))), Core.C_List_Nil)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append v_allocLeafToR11) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (0, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R11, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)))), Core.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
))

# 1435 "app/Vuna/Target/Native/Module.vuna"
let v_storeFloatSlot = (fun (st : t_FGen) (slot : int) -> (match ((v_floatSlotRegOf st) slot) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__283) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (dtb__283, 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), 0)), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), 0)), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1442 "app/Vuna/Target/Native/Module.vuna"
let v_storeFloatSlotFromRax = (fun (st : t_FGen) (slot : int) -> (match ((v_floatSlotRegOf st) slot) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__284) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__284, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), dtb__284)), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (0, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), 0)), Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
))

# 869 "app/Vuna/Target/Native/Module.vuna"
let rec v_copyBacks = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__285, dtb__286) -> (let from = (B_dData_dTuple_dOps.v_firstOf dtb__285) in (let to_ = (B_dData_dTuple_dOps.v_secondOf dtb__285) in (let moves = (if ((v_memInt to_) mc1) then ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff from))))), Core.C_List_Nil))) ((v_storeFloatSlotFromRax mc0) to_)) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff from))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff to_))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) in ((B_dData_dList.v_append moves) (((v_copyBacks mc0) mc1) dtb__286)))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1463 "app/Vuna/Target/Native/Module.vuna"
let v_isCallInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__287) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__288) -> true
  | _ -> false
))

# 1454 "app/Vuna/Target/Native/Module.vuna"
let v_spillReloadOne = (fun (pairs : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if (v_isCallInstr i) then ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (p : (int, int) B_dData_dTuple.t_Tuple2) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff (B_dData_dTuple_dOps.v_firstOf p)))), (B_dData_dTuple_dOps.v_secondOf p))))) pairs)) (Core.C_List__x58__x58_ (i, ((B_dData_dList.v_map (fun (p : (int, int) B_dData_dTuple.t_Tuple2) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad ((B_dData_dTuple_dOps.v_secondOf p), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff (B_dData_dTuple_dOps.v_firstOf p)))))))) pairs)))) else (Core.C_List__x58__x58_ (i, Core.C_List_Nil))))

# 1451 "app/Vuna/Target/Native/Module.vuna"
let v_spillReloadFloatRegs = (fun (pairs : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((B_dData_dList.v_concatMap (v_spillReloadOne pairs)) instrs))

# 1483 "app/Vuna/Target/Native/Module.vuna"
let v_isFloatBin = (fun (sym : string) -> (if (if (if (sym = "bi_add_float") then true else (sym = "bi_sub_float")) then true else (sym = "bi_mul_float")) then true else (sym = "bi_div_float")))

# 1531 "app/Vuna/Target/Native/Module.vuna"
let v_catInstrs = (fun (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> ((B_dData_dList.v_concatMap (fun (x : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (Obj.magic x))) xs))

# 1534 "app/Vuna/Target/Native/Module.vuna"
let v_allocLeafToR10 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc_leaf"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))))

# 1546 "app/Vuna/Target/Native/Module.vuna"
let rec v_normOf = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__289, dtb__290) -> (if (if (if ((Vuna_dIr_dSym.v_irRtSymText dtb__289) = "+") then true else ((Vuna_dIr_dSym.v_irRtSymText dtb__289) = "-")) then true else ((Vuna_dIr_dSym.v_irRtSymText dtb__289) = "*")) then (let nd_uscrut4 = dtb__290 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__291, dtb__292) -> (match dtb__292 with
  | Core.C_List__x58__x58_ (dtb__293, dtb__294) -> (match dtb__294 with
  | Core.C_List_Nil -> (if (if (((Vuna_dTarget_dNative_dRange.v_overflowFree (Vuna_dIr_dSym.v_irRtSymText dtb__289)) ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) dtb__291)) ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) dtb__293)) then ((v_normOf mc0) dtb__291) else false) then ((v_normOf mc0) dtb__293) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)) else (if ((Vuna_dIr_dSym.v_irRtSymText dtb__289) = "/") then true else (if ((Vuna_dIr_dSym.v_irRtSymText dtb__289) = "bitAnd") then (let nd_uscrut4 = dtb__290 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__295, dtb__296) -> (match dtb__296 with
  | Core.C_List__x58__x58_ (dtb__297, dtb__298) -> (match dtb__297 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__299) -> (match dtb__298 with
  | Core.C_List_Nil -> (if (dtb__299 >= 0) then (dtb__299 <= Vuna_dTarget_dNative_dAbi.v_nativeMaxInt) else false)
  | _ -> false
)
  | _ -> (match dtb__298 with
  | Core.C_List_Nil -> (if ((v_normOf mc0) dtb__295) then ((v_normOf mc0) dtb__297) else false)
  | _ -> false
)
)
  | _ -> false
)
  | _ -> false
)) else (if (if ((Vuna_dIr_dSym.v_irRtSymText dtb__289) = "bitOr") then true else ((Vuna_dIr_dSym.v_irRtSymText dtb__289) = "bitXor")) then (let nd_uscrut4 = dtb__290 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__300, dtb__301) -> (match dtb__301 with
  | Core.C_List__x58__x58_ (dtb__302, dtb__303) -> (match dtb__303 with
  | Core.C_List_Nil -> (if ((v_normOf mc0) dtb__300) then ((v_normOf mc0) dtb__302) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)) else (if ((Vuna_dIr_dSym.v_irRtSymText dtb__289) = "bitNot") then (let nd_uscrut4 = dtb__290 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__304, dtb__305) -> (match dtb__305 with
  | Core.C_List_Nil -> ((v_normOf mc0) dtb__304)
  | _ -> false
)
  | _ -> false
)) else false)))))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__306) -> (match ((v_lookupBinder dtb__306) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__307) -> (Core.v_not ((v_memInt dtb__307) (mc0).f_FGen_fgDirtySlots))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__308, dtb__309, dtb__310) -> (if ((v_normOf mc0) dtb__309) then ((v_normOf mc0) dtb__310) else false)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__311) -> ((v_normOf mc0) dtb__311)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__312, dtb__313, dtb__314) -> ((v_normOf mc0) dtb__314)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__315) -> true
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__316) -> true
  | _ -> false
))

# 1390 "app/Vuna/Target/Native/Module.vuna"
let v_floatNonNegLeaf = (fun (st : t_FGen) (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (sym = "floatFromInt") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__317, dtb__318) -> (match dtb__318 with
  | Core.C_List_Nil -> (if (Vuna_dTarget_dNative_dRange.v_nonNegative ((Vuna_dTarget_dNative_dRange.v_rangeOf (st).f_FGen_fgRanges) dtb__317)) then ((v_normOf st) dtb__317) else false)
  | _ -> false
)
  | _ -> false
)) else false))

# 1380 "app/Vuna/Target/Native/Module.vuna"
let rec v_floatNonNegative = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__319, dtb__320, dtb__321) -> (match ((v_floatLeafSymOf mc0) dtb__320) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__322) -> (((v_floatNonNegLeaf mc0) dtb__322) (Core.C_List__x58__x58_ (dtb__321, Core.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__323, dtb__324) -> (((v_floatNonNegLeaf mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__323)) dtb__324)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__325) -> ((v_floatNonNegative mc0) dtb__325)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__326, dtb__327, dtb__328) -> ((v_floatNonNegative mc0) dtb__328)
  | _ -> false
))

# 1580 "app/Vuna/Target/Native/Module.vuna"
let rec v_lastInstrOf = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__329, dtb__330) -> (match dtb__330 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__329))
  | _ -> (v_lastInstrOf dtb__330)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1585 "app/Vuna/Target/Native/Module.vuna"
let v_flagSetterOp = (fun (op : string) -> (if (if (if (if (if (if (if (if (if (if (op = "add") then true else (op = "sub")) then true else (op = "imul")) then true else (op = "and")) then true else (op = "or")) then true else (op = "xor")) then true else (op = "shl")) then true else (op = "shr")) then true else (op = "sar")) then true else (op = "inc")) then true else (op = "dec")))

# 1600 "app/Vuna/Target/Native/Module.vuna"
let v_setsSignOf = (fun (ins : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (let nd_uscrut2 = (v_lastInstrOf ins) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> (match dtb__331 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__332, dtb__333) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__332) r)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__334, dtb__335) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_flagSetterOp dtb__334) else false)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__336, dtb__337, dtb__338) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__337) r) then (v_flagSetterOp dtb__336) else false)
  | _ -> false
)
  | _ -> false
)))

# 1683 "app/Vuna/Target/Native/Module.vuna"
let rec v_ipow2 = (fun (k : int) -> (if (k <= 0) then 1 else (2 * (v_ipow2 (k - 1)))))

# 1610 "app/Vuna/Target/Native/Module.vuna"
let v_normSignInstrs = (fun (ins : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (s : Vuna_dTarget_dNative_dModel.t_Reg) (r : Vuna_dTarget_dNative_dModel.t_Reg) (k : int) -> (let fix = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (s, r, ((v_ipow2 k) - 1))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovns", s, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (r)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", s, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (k)))), Core.C_List_Nil)))))) in (if ((v_setsSignOf ins) r) then fix else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (r, r)), fix)))))

# 1688 "app/Vuna/Target/Native/Module.vuna"
let v_scalarRetryDepth = 5

# 1693 "app/Vuna/Target/Native/Module.vuna"
let v_scalarDepthBudget = 24

# 1838 "app/Vuna/Target/Native/Module.vuna"
let v_natConstOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__339, dtb__340) -> (match dtb__339 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__341) -> (match dtb__341 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatFromInt -> (match dtb__340 with
  | Core.C_List__x58__x58_ (dtb__342, dtb__343) -> (match dtb__342 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__344) -> (match dtb__343 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((if (dtb__344 < 0) then 0 else dtb__344)))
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
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__345) -> (B_dData_dMaybe.C_Maybe_Just (dtb__345))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1945 "app/Vuna/Target/Native/Module.vuna"
let rec v_firstNotSame = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__346, dtb__347) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__346) then ((v_firstNotSame mc0) dtb__347) else (B_dData_dMaybe.C_Maybe_Just (dtb__346)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1952 "app/Vuna/Target/Native/Module.vuna"
let v_childWrap = (fun (mc0 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) -> (match mc0 with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitNot -> false
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitOp (dtb__348) -> false
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarWrap (dtb__349) -> false
  | _ -> true
))

# 1958 "app/Vuna/Target/Native/Module.vuna"
let v_resOf = (fun (mc0 : bool) (mc1 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc2 : Vuna_dTarget_dNative_dModel.t_Reg) (mc3 : Vuna_dTarget_dNative_dModel.t_Reg) -> (if mc0 then (((Vuna_dTarget_dNative_dSelect.v_scalarInstrsNormalized mc1) mc2) mc3) else (((Vuna_dTarget_dNative_dSelect.v_scalarInstrsNoWrap mc1) mc2) mc3)))

# 1978 "app/Vuna/Target/Native/Module.vuna"
let v_unarySkips = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitNot -> ((v_normOf mc0) mc2)
  | _ -> false
))

# 1982 "app/Vuna/Target/Native/Module.vuna"
let v_wrapSym = (fun (mc0 : string) -> (if (mc0 = "add") then (B_dData_dMaybe.C_Maybe_Just ("+")) else (if (mc0 = "sub") then (B_dData_dMaybe.C_Maybe_Just ("-")) else (if (mc0 = "imul") then (B_dData_dMaybe.C_Maybe_Just ("*")) else B_dData_dMaybe.C_Maybe_Nothing))))

# 1968 "app/Vuna/Target/Native/Module.vuna"
let v_rangeSkips = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitOp (dtb__350) -> (if ((v_normOf mc0) mc2) then ((v_normOf mc0) mc3) else false)
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarWrap (dtb__351) -> (match (v_wrapSym dtb__351) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> (if (if (((Vuna_dTarget_dNative_dRange.v_overflowFree dtb__352) ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) mc2)) ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) mc3)) then ((v_normOf mc0) mc2) else false) then ((v_normOf mc0) mc3) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))

# 1989 "app/Vuna/Target/Native/Module.vuna"
let v_withThen = (fun (st : t_FGen) (c : Vuna_dIr_dModel.t_Ir) -> { st with f_FGen_fgRanges = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsThen (st).f_FGen_fgRanges) c)) (st).f_FGen_fgRanges) })

# 1993 "app/Vuna/Target/Native/Module.vuna"
let v_withElse = (fun (stAfter : t_FGen) (outer : t_FGen) (c : Vuna_dIr_dModel.t_Ir) -> { stAfter with f_FGen_fgRanges = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsElse (outer).f_FGen_fgRanges) c)) (outer).f_FGen_fgRanges) })

# 1998 "app/Vuna/Target/Native/Module.vuna"
let v_withNatZero = (fun (st : t_FGen) (scrut : Vuna_dIr_dModel.t_Ir) -> { st with f_FGen_fgRanges = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsNatZero (st).f_FGen_fgRanges) scrut)) (st).f_FGen_fgRanges) })

# 2002 "app/Vuna/Target/Native/Module.vuna"
let v_withNatSucc = (fun (st : t_FGen) (scrut : Vuna_dIr_dModel.t_Ir) -> { st with f_FGen_fgRanges = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsNatSucc (st).f_FGen_fgRanges) scrut)) (st).f_FGen_fgRanges) })

# 2006 "app/Vuna/Target/Native/Module.vuna"
let v_withLetFacts = (fun (st : t_FGen) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (scrut : Vuna_dIr_dModel.t_Ir) -> { st with f_FGen_fgRanges = ((B_dData_dList.v_append (((Vuna_dTarget_dNative_dRange.v_factsLet (st).f_FGen_fgRanges) bs) scrut)) (st).f_FGen_fgRanges) })

# 2077 "app/Vuna/Target/Native/Module.vuna"
let v_isEraseSym = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__353) -> (match dtb__353 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimFromObj -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimToObj -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> true
  | _ -> false
)
  | _ -> false
))

# 2084 "app/Vuna/Target/Native/Module.vuna"
let v_scalarConstOf = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (match (Vuna_dTarget_dNative_dSelect.v_scalarPlanOf sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__354) -> (match (B_dData_dTuple_dOps.v_firstOf dtb__354) with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarConst (dtb__355) -> (B_dData_dMaybe.C_Maybe_Just (dtb__355))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 2195 "app/Vuna/Target/Native/Module.vuna"
let rec v_listHasStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__356, dtb__357) -> (if (mc0 = dtb__356) then true else ((v_listHasStr mc0) dtb__357))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2200 "app/Vuna/Target/Native/Module.vuna"
let v_floatRenderName = "Base.Data.Float.floatRender"

# 2214 "app/Vuna/Target/Native/Module.vuna"
let v_genFloatLit = (fun (st : t_FGen) (raw : string) -> (match ((v_poolLabelOf raw) (st).f_FGen_fgFloats) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__358) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, dtb__358)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("float literal missing from native pool: " ^ raw))
  | _ -> failwith "DT: impossible branch"
))

# 2225 "app/Vuna/Target/Native/Module.vuna"
let v_nativeArityOf = (fun (st : t_FGen) (name : string) -> (match ((v_findDef name) (st).f_FGen_fgDefs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__359) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.v_irDefArity dtb__359)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2240 "app/Vuna/Target/Native/Module.vuna"
let v_nativeFuelOfBody = (fun (body : Vuna_dIr_dModel.t_Ir) -> (64 + (16 * (Vuna_dIr_dModel.v_irSize body))))

# 2258 "app/Vuna/Target/Native/Module.vuna"
let v_boolSelectModeOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__360) -> (if (dtb__360 = 1) then (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__361) -> (if (dtb__361 = 0) then (B_dData_dMaybe.C_Maybe_Just (C_BoolSelect_BoolAsIs)) else (if (dtb__361 = (dtb__360 + 1)) then (B_dData_dMaybe.C_Maybe_Just ((C_BoolSelect_BoolStep (dtb__360)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (dtb__360 = 0) then (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__362) -> (if (dtb__362 = 1) then (B_dData_dMaybe.C_Maybe_Just (C_BoolSelect_BoolInvert)) else (if (dtb__362 = (dtb__360 + 1)) then (B_dData_dMaybe.C_Maybe_Just ((C_BoolSelect_BoolStep (dtb__360)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__363) -> (if (dtb__363 = (dtb__360 + 1)) then (B_dData_dMaybe.C_Maybe_Just ((C_BoolSelect_BoolStep (dtb__360)))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__364) -> (if dtb__364 then (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__365) -> (if dtb__365 then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (C_BoolSelect_BoolAsIs)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__366) -> (if dtb__366 then (B_dData_dMaybe.C_Maybe_Just (C_BoolSelect_BoolInvert)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2266 "app/Vuna/Target/Native/Module.vuna"
let v_boolSelectInstrs = (fun (mc0 : t_BoolSelect) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) -> (match mc0 with
  | C_BoolSelect_BoolStep (dtb__367) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__367)))), Core.C_List_Nil))))
  | C_BoolSelect_BoolInvert -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil))
  | C_BoolSelect_BoolAsIs -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1618 "app/Vuna/Target/Native/Module.vuna"
let rec v_genDivInto = (fun (mc0 : int) (mc1 : t_FGen) (mc2 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc3 : Vuna_dIr_dModel.t_Ir) (mc4 : Vuna_dTarget_dNative_dSelect.t_DivPlan) -> (match mc4 with
  | Vuna_dTarget_dNative_dSelect.C_DivPlan_DivIdiv (dtb__368) -> (if ((v_memReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc2) then (let nd_uscrut6 = (((((v_genScalarIntoW (mc0 - 1)) true) mc1) ((v_dropReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc2)) mc3) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__369) -> (match dtb__369 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__370; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__371; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__372 } -> (match dtb__372 with
  | Core.C_List__x58__x58_ (dtb__373, dtb__374) -> (let toRax = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__370) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__370)))), Core.C_List_Nil))) in (let instrs = ((B_dData_dList.v_append dtb__371) ((B_dData_dList.v_append toRax) (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_ICqo, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__373)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__368)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__373)), Core.C_List_Nil)))))))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = Vuna_dTarget_dNative_dModel.C_Reg_Rax; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__370, (Core.C_List__x58__x58_ (dtb__373, dtb__374)))) }))))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dTarget_dNative_dSelect.C_DivPlan_DivMagic (dtb__375, dtb__376, dtb__377) -> (let nd_uscrut8 = (((((v_genScalarIntoW (mc0 - 1)) true) mc1) mc2) mc3) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__378) -> (match dtb__378 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__379; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__380; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__381 } -> (let frees = ((B_dData_dList.v_filter (fun (x : Vuna_dTarget_dNative_dModel.t_Reg) -> (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg x) Vuna_dTarget_dNative_dModel.C_Reg_Rax)))) dtb__381) in (let nd_uscrut18 = frees in (match nd_uscrut18 with
  | Core.C_List__x58__x58_ (dtb__382, dtb__383) -> (match dtb__383 with
  | Core.C_List__x58__x58_ (dtb__384, dtb__385) -> (match dtb__385 with
  | Core.C_List__x58__x58_ (dtb__386, dtb__387) -> (let shiftIns = (if (dtb__377 = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__382, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__377)))), Core.C_List_Nil))) in (let instrs = ((B_dData_dList.v_append dtb__380) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__382)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__379)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__384)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__382)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__384, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (63)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__382)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__386)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__376)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__386)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__382)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), Core.C_List_Nil))))))))))))))) ((B_dData_dList.v_append shiftIns) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", dtb__382, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__384)))), Core.C_List_Nil))))) in (let outPool = (Core.C_List__x58__x58_ (dtb__384, (Core.C_List__x58__x58_ (dtb__386, ((v_dropReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__381))))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__382; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = outPool })))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dTarget_dNative_dSelect.C_DivPlan_DivShift (dtb__388) -> (let nonNeg = (if (dtb__388 = 0) then true else (if (Vuna_dTarget_dNative_dRange.v_nonNegative ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc1).f_FGen_fgRanges) mc3)) then ((v_normOf mc1) mc3) else false)) in (let fused = (if (dtb__388 >= 1) then (dtb__388 <= 29) else false) in (let wrapOperand = (if nonNeg then true else (Core.v_not fused)) in (let nd_uscrut9 = (((((v_genScalarIntoW (mc0 - 1)) wrapOperand) mc1) mc2) mc3) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__389) -> (match dtb__389 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__390; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__391; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__392 } -> (match dtb__392 with
  | Core.C_List__x58__x58_ (dtb__393, dtb__394) -> (if nonNeg then (let instrs = (if (dtb__388 = 0) then dtb__391 else ((B_dData_dList.v_append dtb__391) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shr", dtb__390, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__388)))), Core.C_List_Nil)))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__390; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__393, dtb__394)) }))) else (if fused then (let instrs = (if ((v_normOf mc1) mc3) then ((B_dData_dList.v_append dtb__391) ((((v_normSignInstrs dtb__391) dtb__393) dtb__390) dtb__388)) else ((B_dData_dList.v_append dtb__391) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__393, dtb__390, 1, ((v_ipow2 (dtb__388 + 1)) - 2))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", dtb__390, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovns", dtb__393, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__390)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__393, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((dtb__388 + 1))))), Core.C_List_Nil)))))))))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__393; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__390, dtb__394)) }))) else (let instrs = ((B_dData_dList.v_append dtb__391) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__390, dtb__390)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__393, dtb__390, ((v_ipow2 dtb__388) - 1))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovns", dtb__393, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__390)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__393, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__388)))), Core.C_List_Nil))))))))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__393; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__390, dtb__394)) })))))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
# 1705 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarIntoW = (fun (fuel : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (((((v_genScalarIntoCore fuel) wrap) st) pool) ir)))
# 1709 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarIntoCore = (fun (mc0 : int) (mc1 : bool) (mc2 : t_FGen) (mc3 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc4 : Vuna_dIr_dModel.t_Ir) -> (match mc4 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__395, dtb__396, dtb__397) -> (match ((v_boolSelectModeOf dtb__396) dtb__397) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__398) -> (let nd_uscrut10 = (((((v_genScalarIntoCore mc0) mc1) mc2) mc3) dtb__395) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__399) -> (match dtb__399 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__400; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__401; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__402 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__400; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__401) ((v_boolSelectInstrs dtb__398) dtb__400)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__402 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__403, dtb__404) -> (if ((B_dData_dList.v_length mc3) < (B_dData_dList.v_length dtb__404)) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut7 = dtb__403 in (match nd_uscrut7 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__405) -> (match dtb__405 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtDiv -> (let nd_uscrut9 = dtb__404 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__406, dtb__407) -> (match dtb__407 with
  | Core.C_List__x58__x58_ (dtb__408, dtb__409) -> (match dtb__408 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__410) -> (match dtb__409 with
  | Core.C_List_Nil -> (match (Vuna_dTarget_dNative_dSelect.v_divPlanOf dtb__410) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__411) -> (((((v_genDivInto mc0) mc2) mc3) dtb__406) dtb__411)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_scalarPlanOf dtb__403) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__412) -> (if ((B_dData_dList.v_length dtb__404) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText dtb__403))) then B_dData_dMaybe.C_Maybe_Nothing else ((((((v_genScalarOpW mc0) mc1) mc2) mc3) (B_dData_dTuple_dOps.v_firstOf dtb__412)) dtb__404))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_scalarPlanOf dtb__403) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__413) -> (if ((B_dData_dList.v_length dtb__404) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText dtb__403))) then B_dData_dMaybe.C_Maybe_Nothing else ((((((v_genScalarOpW mc0) mc1) mc2) mc3) (B_dData_dTuple_dOps.v_firstOf dtb__413)) dtb__404))
  | _ -> failwith "DT: impossible branch"
)
)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__414, dtb__415, dtb__416) -> (if (if (v_isScalarCls ((v_clsOfTy mc2) dtb__414)) then (v_isScalarCls ((v_clsOfTy mc2) dtb__415)) else false) then (((((v_genScalarIntoCore mc0) mc1) mc2) mc3) dtb__416) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__417) -> (match ((v_lookupBinder dtb__417) (mc2).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__418) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__419, dtb__420) -> (let base = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__419)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__418))))), Core.C_List_Nil)) in (let instrs = (if (if mc1 then ((v_memInt dtb__418) (mc2).f_FGen_fgDirtySlots) else false) then ((B_dData_dList.v_append base) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", dtb__419, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__419, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil))))) else base) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__419; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__420 }))))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__421) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__422, dtb__423) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__422; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__422)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__421)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__423 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 1764 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarOpW = (fun (mc0 : int) (mc1 : bool) (mc2 : t_FGen) (mc3 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc4 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc5 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc4 with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitOp (dtb__424) -> (if (dtb__424 = "and") then (match mc5 with
  | Core.C_List__x58__x58_ (dtb__425, dtb__426) -> (match dtb__426 with
  | Core.C_List__x58__x58_ (dtb__427, dtb__428) -> (match dtb__427 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__429) -> (match dtb__428 with
  | Core.C_List_Nil -> (if (if (dtb__429 >= 0) then (dtb__429 <= Vuna_dTarget_dNative_dAbi.v_nativeMaxInt) else false) then ((((((((v_genScalarBinInto mc0) false) true) mc2) mc3) dtb__425) (Vuna_dIr_dModel.C_Ir_IrInt (dtb__429))) (fun (rA : Vuna_dTarget_dNative_dModel.t_Reg) (rB : Vuna_dTarget_dNative_dModel.t_Reg) -> { B_dData_dTuple.f_Tuple2_t2_u0 = rA; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("and", rA, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (rB)))), Core.C_List_Nil)) })) else ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) (Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitOp ("and"))) (Core.C_List__x58__x58_ (dtb__425, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt (dtb__429)), Core.C_List_Nil))))))
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
) else ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5))
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatMul -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__430, dtb__431) -> (match dtb__431 with
  | Core.C_List__x58__x58_ (dtb__432, dtb__433) -> (match dtb__433 with
  | Core.C_List_Nil -> (match (v_natConstOf dtb__430) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__434) -> (match (((((v_natMulSmall mc0) mc2) mc3) dtb__434) dtb__432) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__435) -> (B_dData_dMaybe.C_Maybe_Just (dtb__435))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatMul) (Core.C_List__x58__x58_ (dtb__430, (Core.C_List__x58__x58_ (dtb__432, Core.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_natConstOf dtb__432) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__436) -> (match (((((v_natMulSmall mc0) mc2) mc3) dtb__436) dtb__430) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__437) -> (B_dData_dMaybe.C_Maybe_Just (dtb__437))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatMul) (Core.C_List__x58__x58_ (dtb__430, (Core.C_List__x58__x58_ (dtb__432, Core.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatMul) (Core.C_List__x58__x58_ (dtb__430, (Core.C_List__x58__x58_ (dtb__432, Core.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
)
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatFromInt -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__438, dtb__439) -> (match dtb__438 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__440) -> (match dtb__439 with
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__441, dtb__442) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__441; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__441)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((if (dtb__440 < 0) then 0 else dtb__440))))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__442 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (let nd_uscrut10 = mc5 in (match nd_uscrut10 with
  | Core.C_List__x58__x58_ (dtb__443, dtb__444) -> (match dtb__444 with
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__445, dtb__446) -> (let nd_uscrut18 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) (Core.C_List__x58__x58_ (dtb__445, dtb__446))) dtb__443) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__447) -> (match dtb__447 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__448; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__449; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__450 } -> (match dtb__450 with
  | Core.C_List__x58__x58_ (dtb__451, dtb__452) -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatFromInt) dtb__448) dtb__451) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__449) (B_dData_dTuple_dOps.v_secondOf res)); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__451, dtb__452)) })))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut9 = mc5 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__453, dtb__454) -> (match dtb__454 with
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__455, dtb__456) -> (let nd_uscrut17 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) (Core.C_List__x58__x58_ (dtb__455, dtb__456))) dtb__453) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__457) -> (match dtb__457 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__458; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__459; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__460 } -> (match dtb__460 with
  | Core.C_List__x58__x58_ (dtb__461, dtb__462) -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatFromInt) dtb__458) dtb__461) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__459) (B_dData_dTuple_dOps.v_secondOf res)); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__461, dtb__462)) })))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut6 = mc5 in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__463, dtb__464) -> (match dtb__464 with
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__465, dtb__466) -> (let nd_uscrut14 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) (Core.C_List__x58__x58_ (dtb__465, dtb__466))) dtb__463) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__467) -> (match dtb__467 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__468; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__469; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__470 } -> (match dtb__470 with
  | Core.C_List__x58__x58_ (dtb__471, dtb__472) -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatFromInt) dtb__468) dtb__471) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__469) (B_dData_dTuple_dOps.v_secondOf res)); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__471, dtb__472)) })))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarCmp (dtb__473) -> (if (Core.v_not ((v_memReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc3)) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut7 = mc5 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__474, dtb__475) -> (match dtb__475 with
  | Core.C_List__x58__x58_ (dtb__476, dtb__477) -> (match dtb__477 with
  | Core.C_List_Nil -> (let nd_uscrut15 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) ((v_dropReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc3)) dtb__474) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> (match dtb__478 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__479; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__480; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__481 } -> (let nd_uscrut24 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) dtb__481) dtb__476) in (match nd_uscrut24 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__482) -> (match dtb__482 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__483; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__484; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__485 } -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs (Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarCmp (dtb__473))) dtb__479) dtb__483) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))) ((B_dData_dList.v_append dtb__480) ((B_dData_dList.v_append dtb__484) (B_dData_dTuple_dOps.v_secondOf res)))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__479, (Core.C_List__x58__x58_ (dtb__483, dtb__485)))) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarConst (dtb__486) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__487, dtb__488) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__487; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__487)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__486)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__488 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
))
# 1843 "app/Vuna/Target/Native/Module.vuna"
and v_natMulSmall = (fun (bud : int) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (c : int) (a : Vuna_dIr_dModel.t_Ir) -> (if (if (c < 0) then true else (c > 4)) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = (((((v_genScalarIntoW (bud - 1)) true) st) pool) a) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__489) -> (match dtb__489 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__490; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__491; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__492 } -> (if (c = 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__490; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__491) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__490)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__492 })) else (if (c = 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__490; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__491; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__492 })) else (match dtb__492 with
  | Core.C_List__x58__x58_ (dtb__493, dtb__494) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__490; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__491) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("imul", dtb__490, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (c)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__493)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__490)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__493)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmova", dtb__490, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__493)))), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__493, dtb__494)) }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 1860 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarOpGeneric = (fun (mc0 : int) (mc1 : bool) (mc2 : t_FGen) (mc3 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc4 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc5 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__495, dtb__496) -> (match dtb__496 with
  | Core.C_List__x58__x58_ (dtb__497, dtb__498) -> (match dtb__498 with
  | Core.C_List_Nil -> (match (((((((v_genScalarBinOrdered mc0) mc1) mc2) mc3) mc4) dtb__495) dtb__497) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__499) -> (B_dData_dMaybe.C_Maybe_Just (dtb__499))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__500, dtb__501) -> (let nd_uscrut13 = (((((v_genScalarIntoW (mc0 - 1)) (v_childWrap mc4)) mc2) (Core.C_List__x58__x58_ (dtb__500, dtb__501))) dtb__495) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__502) -> (match dtb__502 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__503; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__504; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__505 } -> (let res = ((((v_resOf (if mc1 then (Core.v_not (((v_unarySkips mc2) mc4) dtb__495)) else false)) mc4) dtb__503) dtb__503) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__504) (B_dData_dTuple_dOps.v_secondOf res)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__505 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__506, dtb__507) -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs mc4) dtb__506) dtb__506) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_secondOf res); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__506, dtb__507)) })))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 1887 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarBinOrdered = (fun (bud : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (op : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (match (((((((v_genScalarBinLeftFirst bud) wrap) st) pool) op) a) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__508) -> (B_dData_dMaybe.C_Maybe_Just (dtb__508))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if (if (bud <= 0) then true else ((v_scalarDepthBudget - bud) >= v_scalarRetryDepth)) then true else (Core.v_not (v_needsRax b))) then B_dData_dMaybe.C_Maybe_Nothing else (match (((((((v_genScalarBinRightFirst bud) wrap) st) pool) op) a) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__509) -> (B_dData_dMaybe.C_Maybe_Just (dtb__509))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_genScalarBinSpill bud) wrap) st) pool) op) a) b)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 1900 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarBinLeftFirst = (fun (bud : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (op : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut7 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) ((v_pickFirst pool) (v_needsRax b))) a) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__510) -> (match dtb__510 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__511; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__512; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__513 } -> (let nd_uscrut16 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) dtb__513) b) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__514) -> (match dtb__514 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__515; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__516; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__517 } -> (let res = ((((v_resOf (if wrap then (Core.v_not ((((v_rangeSkips st) op) a) b)) else false)) op) dtb__511) dtb__515) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__512) ((B_dData_dList.v_append dtb__516) (B_dData_dTuple_dOps.v_secondOf res))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__515, dtb__517)) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1912 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarBinRightFirst = (fun (bud : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (op : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut7 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) ((v_pickFirst pool) (v_needsRax a))) b) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__518) -> (match dtb__518 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__519; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__520; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__521 } -> (let nd_uscrut16 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) dtb__521) a) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__522) -> (match dtb__522 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__523; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__524; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__525 } -> (let res = ((((v_resOf (if wrap then (Core.v_not ((((v_rangeSkips st) op) a) b)) else false)) op) dtb__523) dtb__519) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__520) ((B_dData_dList.v_append dtb__524) (B_dData_dTuple_dOps.v_secondOf res))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__519, dtb__525)) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1927 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarBinSpill = (fun (bud : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (op : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut7 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) ((v_pickFirst pool) (v_needsRax b))) a) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__526) -> (match dtb__526 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__527; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__528; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__529 } -> (let poolRight = ((v_pickFirst (Core.C_List__x58__x58_ (dtb__527, dtb__529))) (v_needsRax a)) in (let nd_uscrut17 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) poolRight) b) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__530) -> (match dtb__530 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__531; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__532; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__533 } -> (match ((v_firstNotSame dtb__531) dtb__533) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__534) -> (let res = ((((v_resOf (if wrap then (Core.v_not ((((v_rangeSkips st) op) a) b)) else false)) op) dtb__534) dtb__531) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__528) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPush (dtb__527)), Core.C_List_Nil))) ((B_dData_dList.v_append dtb__532) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__534)), Core.C_List_Nil))) (B_dData_dTuple_dOps.v_secondOf res))))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__531, dtb__533)) })))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 2010 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarBinInto = (fun (bud : int) (wrapA : bool) (wrapB : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) (mk : (Vuna_dTarget_dNative_dModel.t_Reg) -> (Vuna_dTarget_dNative_dModel.t_Reg) -> (Vuna_dTarget_dNative_dModel.t_Reg, Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) B_dData_dTuple.t_Tuple2) -> (let nd_uscrut8 = (((((v_genScalarIntoW (bud - 1)) wrapA) st) ((v_pickFirst pool) (v_needsRax b))) a) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__535) -> (match dtb__535 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__536; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__537; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__538 } -> (let nd_uscrut17 = (((((v_genScalarIntoW (bud - 1)) wrapB) st) dtb__538) b) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__539) -> (match dtb__539 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__540; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__541; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__542 } -> (let res = ((mk dtb__536) dtb__540) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__537) ((B_dData_dList.v_append dtb__541) (B_dData_dTuple_dOps.v_secondOf res))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__540, dtb__542)) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1701 "app/Vuna/Target/Native/Module.vuna"
let v_genScalarInto = (fun (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (((((v_genScalarIntoW v_scalarDepthBudget) true) st) pool) ir))

# 2051 "app/Vuna/Target/Native/Module.vuna"
let v_natAddBranch = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__543, dtb__544) -> (match dtb__544 with
  | Core.C_List__x58__x58_ (dtb__545, dtb__546) -> (match dtb__546 with
  | Core.C_List_Nil -> (let nd_uscrut9 = (((((v_genScalarIntoW v_scalarDepthBudget) true) mc0) ((v_pickFirst v_scalarRegs) (v_needsRax dtb__545))) dtb__543) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__547) -> (match dtb__547 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__548; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__549; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__550 } -> (let nd_uscrut18 = (((((v_genScalarIntoW v_scalarDepthBudget) true) mc0) dtb__550) dtb__545) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__551) -> (match dtb__551 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__552; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__553; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__554 } -> (let lP = (v_freshLabel mc0) in (let l = (B_dData_dTuple_dOps.v_firstOf lP) in (let hot = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", dtb__548, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__552)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__552)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__548)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__552)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", l)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__548)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (l)), Core.C_List_Nil)))))))))))) in (let tail = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__548) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__548)))), Core.C_List_Nil))) in (let instrs = ((B_dData_dList.v_append dtb__549) ((B_dData_dList.v_append dtb__553) ((B_dData_dList.v_append hot) tail))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = instrs; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf lP) })))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2023 "app/Vuna/Target/Native/Module.vuna"
let v_genInlineRt = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dSym.t_IrRtSym) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__555) -> (match dtb__555 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtDiv -> (let nd_uscrut4 = mc2 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__556, dtb__557) -> (match dtb__557 with
  | Core.C_List__x58__x58_ (dtb__558, dtb__559) -> (match dtb__558 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__560) -> (match dtb__559 with
  | Core.C_List_Nil -> (match (Vuna_dTarget_dNative_dSelect.v_divPlanOf dtb__560) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__561) -> (let nd_uscrut15 = (((((v_genDivInto v_scalarDepthBudget) mc0) v_scalarRegs) dtb__556) dtb__561) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__562) -> (match dtb__562 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__563; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__564; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__565 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__563) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then dtb__564 else ((B_dData_dList.v_append dtb__564) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__563)))), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatAdd -> ((v_natAddBranch mc0) mc2)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_scalarPlanOf mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__566) -> (if ((B_dData_dList.v_length mc2) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText mc1))) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut6 = ((((((v_genScalarOpW v_scalarDepthBudget) (Core.v_not (mc0).f_FGen_fgAllowDirty)) mc0) v_scalarRegs) (B_dData_dTuple_dOps.v_firstOf dtb__566)) mc2) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__567) -> (match dtb__567 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__568; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__569; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__570 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__568) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then dtb__569 else ((B_dData_dList.v_append dtb__569) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__568)))), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_scalarPlanOf mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__571) -> (if ((B_dData_dList.v_length mc2) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText mc1))) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = ((((((v_genScalarOpW v_scalarDepthBudget) (Core.v_not (mc0).f_FGen_fgAllowDirty)) mc0) v_scalarRegs) (B_dData_dTuple_dOps.v_firstOf dtb__571)) mc2) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__572) -> (match dtb__572 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__573; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__574; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__575 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__573) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then dtb__574 else ((B_dData_dList.v_append dtb__574) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__573)))), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
))

# 2306 "app/Vuna/Target/Native/Module.vuna"
let v_fitsImm32 = (fun (n : int) -> (if (n >= (-2147483648)) then (n <= 2147483647) else false))

# 2311 "app/Vuna/Target/Native/Module.vuna"
let v_atomOperand = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__576) -> (if ((v_isFloatBindBinder mc0) dtb__576) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__576) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__577) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__577)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__578) -> (if (v_fitsImm32 dtb__578) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__578)))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2323 "app/Vuna/Target/Native/Module.vuna"
let rec v_floatAtomToXmm = (fun (mc0 : t_FGen) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__579) -> (match ((v_poolLabelOf dtb__579) (mc0).f_FGen_fgFloats) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__580) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__580)))), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__581) -> (match ((v_lookupBinder dtb__581) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__582) -> (if ((v_isFloatBindBinder mc0) dtb__581) then (B_dData_dMaybe.C_Maybe_Just ((((v_floatSlotRead mc0) mc1) dtb__582))) else (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__582))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), Core.C_List_Nil)))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__583, dtb__584, dtb__585) -> (((v_floatAtomToXmm mc0) mc1) dtb__585)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1522 "app/Vuna/Target/Native/Module.vuna"
let v_floatBinInline = (fun (mc0 : t_FGen) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__586, dtb__587) -> (match dtb__587 with
  | Core.C_List__x58__x58_ (dtb__588, dtb__589) -> (match dtb__589 with
  | Core.C_List_Nil -> (let nd_uscrut10 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatAtomToXmm mc0) 0) dtb__586); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_floatAtomToXmm mc0) 1) dtb__588) } in (match nd_uscrut10 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__590; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__591 } -> (match dtb__590 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__592) -> (match dtb__591 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__593) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR10, (Core.C_List__x58__x58_ (dtb__592, (Core.C_List__x58__x58_ (dtb__593, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmBin ((v_floatBinOf mc1), 0, 1)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), Core.C_List_Nil)))))), Core.C_List_Nil)))))))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1487 "app/Vuna/Target/Native/Module.vuna"
let v_floatInline = (fun (st : t_FGen) (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (v_isFloatBin sym) then (((v_floatBinInline st) sym) args) else (if (sym = "floatSqrt") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__594, dtb__595) -> (match dtb__595 with
  | Core.C_List_Nil -> (match (((v_floatAtomToXmm st) 0) dtb__594) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__596) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR10, (Core.C_List__x58__x58_ (dtb__596, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmUnop ("sqrt", 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), Core.C_List_Nil)))))), Core.C_List_Nil)))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (sym = "floatAbs") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__597, dtb__598) -> (match dtb__598 with
  | Core.C_List_Nil -> (match (((v_floatAtomToXmm st) 0) dtb__597) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__599) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR10, (Core.C_List__x58__x58_ (dtb__599, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shr", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (0, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), Core.C_List_Nil)))))))))))), Core.C_List_Nil)))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (sym = "floatFromInt") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__600, dtb__601) -> (match dtb__601 with
  | Core.C_List_Nil -> (match (((v_atomToReg st) Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__600) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__602) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR10, (Core.C_List__x58__x58_ (dtb__602, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (0, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), Core.C_List_Nil)))))), Core.C_List_Nil)))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (sym = "intFromFloat") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__603, dtb__604) -> (match dtb__604 with
  | Core.C_List_Nil -> (match (((v_floatAtomToXmm st) 0) dtb__603) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__605) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (dtb__605, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), Core.C_List_Nil)), Core.C_List_Nil)))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 2356 "app/Vuna/Target/Native/Module.vuna"
let rec v_floatAtomToPtr = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__606) -> (match ((v_poolLabelOf dtb__606) (mc0).f_FGen_fgFloats) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__607) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (mc1, dtb__607)), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__608) -> (if ((v_isFloatBindBinder mc0) dtb__608) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__608) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__609) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__609))))), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__610, dtb__611, dtb__612) -> (((v_floatAtomToPtr mc0) mc1) dtb__612)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2438 "app/Vuna/Target/Native/Module.vuna"
let v_cmpMaskOp = (fun (mc0 : string) -> (if (mc0 = "bi_lt_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpltsd")) else (if (mc0 = "bi_le_float") then (B_dData_dMaybe.C_Maybe_Just ("cmplesd")) else (if (mc0 = "bi_gt_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpgtsd")) else (if (mc0 = "bi_ge_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpgesd")) else (if (mc0 = "bi_eq_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpeqsd")) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 2448 "app/Vuna/Target/Native/Module.vuna"
let v_cmpFalseMaskOp = (fun (mc0 : string) -> (if (mc0 = "bi_lt_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpnltsd")) else (if (mc0 = "bi_le_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpnlesd")) else (if (mc0 = "bi_gt_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpngtsd")) else (if (mc0 = "bi_ge_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpngesd")) else (if (mc0 = "bi_eq_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpneqsd")) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 2457 "app/Vuna/Target/Native/Module.vuna"
let v_maskInstrs = (fun (st : t_FGen) (x : int) (op : string) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (match (((v_floatAtomToXmm st) x) a) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__613) -> (match ((v_floatLitLabel st) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__614) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__613) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMaskMem (op, x, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__614)))), Core.C_List_Nil)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatAtomToXmm st) 5) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__615) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__613) ((B_dData_dList.v_append dtb__615) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMask (op, x, 5)), Core.C_List_Nil))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2431 "app/Vuna/Target/Native/Module.vuna"
let v_maskAnd = (fun (st : t_FGen) (x : int) (op : string) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) (lit : string) -> (match (((((v_maskInstrs st) x) op) a) b) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__616) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__616) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (6, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (lit)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin ("andpd", x, 6)), Core.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
))

# 2477 "app/Vuna/Target/Native/Module.vuna"
let rec v_onlyZeroDigits = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__617, dtb__618) -> (if (if (dtb__617 = 48) then true else (dtb__617 = 46)) then (v_onlyZeroDigits dtb__618) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 2471 "app/Vuna/Target/Native/Module.vuna"
let rec v_floatLitIsPlusZero = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__619) -> (if (Vuna_dIr_dFloatLiteral.v_irFloatLitNegative dtb__619) then false else (v_onlyZeroDigits (Core.dtp_unpack dtb__619)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__620, dtb__621, dtb__622) -> (v_floatLitIsPlusZero dtb__622)
  | _ -> false
))

# 2406 "app/Vuna/Target/Native/Module.vuna"
let v_floatCondMasked = (fun (mc0 : t_FGen) (mc1 : int) (mc2 : string) (mc3 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc4 : Vuna_dIr_dModel.t_Ir) (mc5 : Vuna_dIr_dModel.t_Ir) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__623, dtb__624) -> (match dtb__624 with
  | Core.C_List__x58__x58_ (dtb__625, dtb__626) -> (match dtb__626 with
  | Core.C_List_Nil -> (let nd_uscrut13 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_floatLitLabel mc0) mc4); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_floatLitLabel mc0) mc5) } in (match nd_uscrut13 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__627; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__628 } -> (match dtb__627 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__629) -> (match dtb__628 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__630) -> (if (if (v_floatLitIsPlusZero mc4) then (v_floatLitIsPlusZero mc5) else false) then (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__629)))), Core.C_List_Nil)))) else (if (v_floatLitIsPlusZero mc5) then (match (v_cmpMaskOp mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__631) -> ((((((v_maskAnd mc0) mc1) dtb__631) dtb__623) dtb__625) dtb__629)
  | _ -> failwith "DT: impossible branch"
) else (if (v_floatLitIsPlusZero mc4) then (match (v_cmpFalseMaskOp mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__632) -> ((((((v_maskAnd mc0) mc1) dtb__632) dtb__623) dtb__625) dtb__630)
  | _ -> failwith "DT: impossible branch"
) else (match (v_cmpMaskOp mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__633) -> (match (((((v_maskInstrs mc0) mc1) dtb__633) dtb__623) dtb__625) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__634) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__634) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (6, mc1)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (7, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__629)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin ("andpd", mc1, 7)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (7, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__630)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin ("andnpd", 6, 7)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin ("orpd", mc1, 6)), Core.C_List_Nil)))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2663 "app/Vuna/Target/Native/Module.vuna"
let v_rememberCallee = (fun (b : Vuna_dIr_dModel.t_IrBinder) (value : Vuna_dIr_dModel.t_Ir) (st : t_FGen) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) value) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__635) -> { st with f_FGen_fgKnown = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (b).Vuna_dIr_dModel.f_IrBinder_irBinderId; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__635 }, (st).f_FGen_fgKnown)) }
  | B_dData_dMaybe.C_Maybe_Nothing -> st
  | _ -> failwith "DT: impossible branch"
))

# 2652 "app/Vuna/Target/Native/Module.vuna"
let rec v_bindLamArgs = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc3 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__636, dtb__637) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__638, dtb__639) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__640, dtb__641) -> (let st1 = ((((v_pushBinderCls dtb__636) dtb__640) (((v_binderCls mc0) (B_dData_dMaybe.C_Maybe_Just (((v_valueCls mc0) dtb__638)))) dtb__636)) mc0) in (let st2 = (((v_rememberCallee dtb__636) dtb__638) st1) in ((((v_bindLamArgs st2) dtb__637) dtb__639) dtb__641)))
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 2777 "app/Vuna/Target/Native/Module.vuna"
let v_closureArgRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, Core.C_List_Nil))))))))))

# 574 "app/Vuna/Target/Native/Module.vuna"
let v_valueWrapperFunc = (fun (modPath : string Core.t_List) (label : string) (arity : int) (target : string) -> (if (arity <= (B_dData_dList.v_length v_closureArgRegs)) then { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = label; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = 0; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append (v_wrapperShifts arity)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (target)), Core.C_List_Nil))); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = modPath } else (let slots = ((B_dData_dList.v_range 0) arity) in (let loads = ((B_dData_dList.v_concatMap (fun (i : int) -> ((B_dData_dList.v_append (v_closureArgLoad i)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff i))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) slots) in (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes arity) in (let body = ((B_dData_dList.v_append loads) ((v_tailCallSlotsInstrs target) slots)) in { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = label; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = frame; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) body))) body); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = modPath }))))))

# 708 "app/Vuna/Target/Native/Module.vuna"
let v_genValueClosure = (fun (st : t_FGen) (modPath : string Core.t_List) (label : string) (arity : int) (target : string) -> (let staticLabel = ((v_nativeStaticClosureLabel label) arity) in (let st1 = (if ((v_hasFuncLabel label) (st).f_FGen_fgLams) then st else { st with f_FGen_fgLams = ((B_dData_dList.v_append (st).f_FGen_fgLams) (Core.C_List__x58__x58_ (((((v_valueWrapperFunc modPath) label) arity) target), Core.C_List_Nil))) }) in (let st2 = (if ((v_hasNativeClosure staticLabel) (st1).f_FGen_fgStatics) then st1 else { st1 with f_FGen_fgStatics = ((B_dData_dList.v_append (st1).f_FGen_fgStatics) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel = staticLabel; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncCode = label; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncArity = arity }, Core.C_List_Nil))) }) in (let body = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, staticLabel)), Core.C_List_Nil)) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))

# 731 "app/Vuna/Target/Native/Module.vuna"
let v_closureCallSlotsInstrs = (fun (clo : int) (slots : int Core.t_List) -> (let regSlots = ((B_dData_dList.v_take (B_dData_dList.v_length v_closureArgRegs)) slots) in (let stackSlots = ((B_dData_dList.v_drop (B_dData_dList.v_length v_closureArgRegs)) slots) in (let k = (B_dData_dList.v_length stackSlots) in (let pad = (Vuna_dTarget_dNative_dAbi.v_nativeStackPadBytes k) in (let popped = ((bi_natMul 8 k) + pad) in ((B_dData_dList.v_append (v_pushStackArgs stackSlots)) ((B_dData_dList.v_append ((v_loadArgRegs v_closureArgRegs) regSlots)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff clo))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), Core.C_List_Nil))))) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), Core.C_List_Nil))) (if (popped = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (popped)))), Core.C_List_Nil)))))))))))))

# 744 "app/Vuna/Target/Native/Module.vuna"
let v_closureTailCallSlotsInstrs = (fun (clo : int) (slots : int Core.t_List) -> (let regSlots = ((B_dData_dList.v_take (B_dData_dList.v_length v_closureArgRegs)) slots) in (let stackSlots = ((B_dData_dList.v_drop (B_dData_dList.v_length v_closureArgRegs)) slots) in ((B_dData_dList.v_append (((v_tailStackArgMoves (B_dData_dList.v_length v_closureArgRegs)) (B_dData_dList.v_length v_closureArgRegs)) stackSlots)) ((B_dData_dList.v_append ((v_loadArgRegs v_closureArgRegs) regSlots)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff clo))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), Core.C_List_Nil)))))))))))))))

# 755 "app/Vuna/Target/Native/Module.vuna"
let v_genApplyCall = (fun (st : t_FGen) (isTail : bool) (clo : int) (args : int Core.t_List) -> (let k = (B_dData_dList.v_length args) in (let idx = (st).f_FGen_fgNextLabel in (let lSlow = (Vuna_dTarget_dNative_dAbi.v_nativeJumpLabel idx) in (let lEnd = (Vuna_dTarget_dNative_dAbi.v_nativeJumpLabel (idx + 1)) in (let st1 = { st with f_FGen_fgNextLabel = (idx + 2) } in (let pad = (Vuna_dTarget_dNative_dAbi.v_nativeStackPadBytes k) in (let pushes = ((B_dData_dList.v_concatMap v_pushOne) (B_dData_dList.v_reverse args)) in (let head = (if (pad = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), Core.C_List_Nil))) in (let slowPart = ((B_dData_dList.v_append head) ((B_dData_dList.v_append pushes) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff clo))))), Core.C_List_Nil))))))) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "apply"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (((8 * k) + pad))))), Core.C_List_Nil))))))) in (let tailFits = (if isTail then ((v_tailCallFits st) ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount k) (B_dData_dList.v_length v_closureArgRegs))) else false) in (let fastPart = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff clo))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", lSlow)), Core.C_List_Nil))))))))) (if tailFits then ((v_closureTailCallSlotsInstrs clo) args) else ((B_dData_dList.v_append ((v_closureCallSlotsInstrs clo) args)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lEnd)), Core.C_List_Nil))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append fastPart) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lSlow)), Core.C_List_Nil))) ((B_dData_dList.v_append slowPart) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))))))))))

# 2782 "app/Vuna/Target/Native/Module.vuna"
let rec v_binderRefsOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__642) -> (v_binderRefsOf dtb__642)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__643) -> (Core.C_List__x58__x58_ ((dtb__643).Vuna_dIr_dModel.f_IrBinder_irBinderId, Core.C_List_Nil))
  | _ -> (v_binderRefsChildren mc0)
))
# 2924 "app/Vuna/Target/Native/Module.vuna"
and v_binderRefsChildren = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__644, dtb__645, dtb__646, dtb__647, dtb__648) -> (v_binderRefsOf dtb__648)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__649) -> (v_binderRefsList dtb__649)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__650, dtb__651, dtb__652, dtb__653, dtb__654) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__650)) ((B_dData_dList.v_append (v_binderRefsAlt dtb__652)) ((B_dData_dList.v_append (v_binderRefsAlt dtb__653)) (v_binderRefsAlt dtb__654))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__655, dtb__656, dtb__657, dtb__658) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__657)) (v_binderRefsAlts dtb__658))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__659, dtb__660, dtb__661) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__659)) ((B_dData_dList.v_append (v_binderRefsOf dtb__660)) (v_binderRefsOf dtb__661)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__662, dtb__663, dtb__664) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__663)) (v_binderRefsOf dtb__664))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__665, dtb__666, dtb__667) -> (v_binderRefsOf dtb__667)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__668, dtb__669, dtb__670) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__669)) (v_binderRefsOf dtb__670))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__671, dtb__672, dtb__673) -> (v_binderRefsOf dtb__673)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__674, dtb__675) -> (v_binderRefsList dtb__675)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__676, dtb__677, dtb__678, dtb__679) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__676)) (v_binderRefsFields dtb__678))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__680, dtb__681, dtb__682, dtb__683) -> (v_binderRefsOf dtb__680)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__684, dtb__685, dtb__686, dtb__687) -> (v_binderRefsList dtb__687)
  | _ -> Core.C_List_Nil
))
# 2943 "app/Vuna/Target/Native/Module.vuna"
and v_binderRefsList = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__688, dtb__689) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__688)) (v_binderRefsList dtb__689))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 2947 "app/Vuna/Target/Native/Module.vuna"
and v_binderRefsFields = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__690, dtb__691) -> ((B_dData_dList.v_append (v_binderRefsOf (B_dData_dTuple_dOps.v_secondOf dtb__690))) (v_binderRefsFields dtb__691))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 2951 "app/Vuna/Target/Native/Module.vuna"
and v_binderRefsAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__692, dtb__693) -> ((B_dData_dList.v_append (v_binderRefsOf (Vuna_dIr_dModel.v_irAltBodyOf dtb__692))) (v_binderRefsAlts dtb__693))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 2955 "app/Vuna/Target/Native/Module.vuna"
and v_binderRefsAlt = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__694) -> (v_binderRefsOf (Vuna_dIr_dModel.v_irAltBodyOf dtb__694))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2803 "app/Vuna/Target/Native/Module.vuna"
let v_eqTag = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__695, dtb__696) -> (match dtb__695 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__697) -> (match dtb__697 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEqInt -> (match dtb__696 with
  | Core.C_List__x58__x58_ (dtb__698, dtb__699) -> (match dtb__698 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__700) -> (match dtb__699 with
  | Core.C_List__x58__x58_ (dtb__701, dtb__702) -> (match dtb__701 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__703) -> (match dtb__702 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__703; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__700 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__704) -> (match dtb__699 with
  | Core.C_List__x58__x58_ (dtb__705, dtb__706) -> (match dtb__705 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__707) -> (match dtb__706 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__704; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__707 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2808 "app/Vuna/Target/Native/Module.vuna"
let rec v_switchCollect = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__708, dtb__709, dtb__710) -> (let nd_uscrut6 = (v_eqTag dtb__708) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | B_dData_dMaybe.C_Maybe_Just (dtb__711) -> (match dtb__711 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__712; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__713 } -> (if (if ((Vuna_dIr_dModel.v_sameBinderId mc0) dtb__712) then (Core.v_not ((v_memInt dtb__713) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) mc1))) else false) then (((v_switchCollect mc0) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__713; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__709 }, mc1))) dtb__710) else { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
))

# 2893 "app/Vuna/Target/Native/Module.vuna"
let rec v_lookupTagLabel = (fun (mc0 : int) (mc1 : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__714, dtb__715) -> (match dtb__714 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__716; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__717 } -> (if (mc0 = dtb__716) then (B_dData_dMaybe.C_Maybe_Just (dtb__717)) else ((v_lookupTagLabel mc0) dtb__715))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2883 "app/Vuna/Target/Native/Module.vuna"
let rec v_tableEntriesList = (fun (mc0 : int Core.t_List) (mc1 : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : string) (mc3 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__718, dtb__719) -> (let l = (match ((v_lookupTagLabel dtb__718) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__720) -> dtb__720
  | B_dData_dMaybe.C_Maybe_Nothing -> mc2
  | _ -> failwith "DT: impossible branch"
) in (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (l)), ((((v_tableEntriesList dtb__719) mc1) mc2) mc3))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2880 "app/Vuna/Target/Native/Module.vuna"
let v_tableEntries = (fun (span : int) (tagLabels : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (fbL : string) (tableL : string) -> ((((v_tableEntriesList ((B_dData_dList.v_range 0) (span + 1))) tagLabels) fbL) tableL))

# 2897 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_zipTags = (fun (mc0 : int Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__721, dtb__722) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__723, dtb__724) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__721; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__723 }, ((v_zipTags dtb__722) dtb__724)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2905 "app/Vuna/Target/Native/Module.vuna"
let rec v_allocLabelsGo = (fun (n : int) (st : t_FGen) (acc : string Core.t_List) -> (if (n <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st } else (let p = (v_freshLabel st) in (((v_allocLabelsGo (n - 1)) (B_dData_dTuple_dOps.v_secondOf p)) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), acc))))))

# 2902 "app/Vuna/Target/Native/Module.vuna"
let v_allocLabels = (fun (n : int) (st : t_FGen) -> (((v_allocLabelsGo n) st) Core.C_List_Nil))

# 2914 "app/Vuna/Target/Native/Module.vuna"
let rec v_nth = (fun (mc0 : int) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__725, dtb__726) -> (if (mc0 = 0) then dtb__725 else ((v_nth (mc0 - 1)) dtb__726))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 2918 "app/Vuna/Target/Native/Module.vuna"
let v_minInt2 = (fun (a : int) (b : int) -> (if (a <= b) then a else b))

# 2829 "app/Vuna/Target/Native/Module.vuna"
let rec v_minList = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__727, dtb__728) -> ((v_minInt2 dtb__727) (v_minList dtb__728))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 2921 "app/Vuna/Target/Native/Module.vuna"
let v_maxInt2 = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 2833 "app/Vuna/Target/Native/Module.vuna"
let rec v_maxList = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__729, dtb__730) -> ((v_maxInt2 dtb__729) (v_maxList dtb__730))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 2819 "app/Vuna/Target/Native/Module.vuna"
let v_switchDense = (fun (alts : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let ks = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) alts) in (if ((B_dData_dList.v_length alts) < 4) then false else (if (Core.v_not ((v_memInt 0) ks)) then false else (if ((v_minList ks) < 0) then false else ((v_maxList ks) <= (bi_natAdd (bi_natMul 2 (B_dData_dList.v_length alts)) 2)))))))

# 2792 "app/Vuna/Target/Native/Module.vuna"
let v_switchOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__731, dtb__732, dtb__733) -> (let nd_uscrut4 = (v_eqTag dtb__731) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__734) -> (match dtb__734 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__735; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__736 } -> (let p = (((v_switchCollect dtb__735) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__736; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__732 }, Core.C_List_Nil))) dtb__733) in (let alts = (B_dData_dTuple_dOps.v_firstOf p) in (if (v_switchDense alts) then (B_dData_dMaybe.C_Maybe_Just ({ f_SwitchPlan_swScrut = dtb__735; f_SwitchPlan_swAlts = (B_dData_dList.v_reverse alts); f_SwitchPlan_swFallback = (B_dData_dTuple_dOps.v_secondOf p) })) else B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2970 "app/Vuna/Target/Native/Module.vuna"
let rec v_memBinderId = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__737, dtb__738) -> (if (mc0 = dtb__737) then true else ((v_memBinderId mc0) dtb__738))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 866 "app/Vuna/Target/Native/Module.vuna"
let v_anyArgRefs = (fun (b : Vuna_dIr_dModel.t_IrBinder) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else ((v_memBinderId (b).Vuna_dIr_dModel.f_IrBinder_irBinderId) (v_binderRefsOf a))))) false) args))

# 2967 "app/Vuna/Target/Native/Module.vuna"
let v_capUsed = (fun (mc0 : int Core.t_List) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__739; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__740 } -> ((v_memBinderId (dtb__739).Vuna_dIr_dModel.f_IrBinder_irBinderId) mc0)
  | _ -> failwith "DT: impossible branch"
))

# 2961 "app/Vuna/Target/Native/Module.vuna"
let v_captureList = (fun (caps : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (let refs = (v_binderRefsOf body) in ((B_dData_dList.v_filter (v_capUsed refs)) caps)))

# 2976 "app/Vuna/Target/Native/Module.vuna"
let rec v_bindCaptures = (fun (mc0 : t_FGen) (mc1 : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__741, dtb__742) -> (match dtb__741 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__743; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__744 } -> (let slotP = (v_freshSlot mc0) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = ((((v_pushBinderCls dtb__743) slot) ((v_slotClsAt dtb__744) mc1)) (B_dData_dTuple_dOps.v_secondOf slotP)) in (let ins = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (16 + (8 * mc3)))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) in ((v_nbind ((((v_bindCaptures st1) mc1) dtb__742) (mc3 + 1))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ins) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 2989 "app/Vuna/Target/Native/Module.vuna"
let v_storeCloCode = (fun (obj : int) (label : string) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, label)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))))))

# 2993 "app/Vuna/Target/Native/Module.vuna"
let v_storeCloArity = (fun (obj : int) (n : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (n)))), Core.C_List_Nil)))))

# 3065 "app/Vuna/Target/Native/Module.vuna"
let v_cat = (fun (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> ((B_dData_dList.v_concatMap (fun (x : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (Obj.magic x))) xs))

# 2341 "app/Vuna/Target/Native/Module.vuna"
let v_floatCmpInline = (fun (st : t_FGen) (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match (Vuna_dTarget_dNative_dSelect.v_floatCompareInstrs sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__745) -> (let nd_uscrut5 = args in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__746, dtb__747) -> (match dtb__747 with
  | Core.C_List__x58__x58_ (dtb__748, dtb__749) -> (match dtb__749 with
  | Core.C_List_Nil -> (let nd_uscrut13 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatAtomToXmm st) 0) dtb__746); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_floatAtomToXmm st) 1) dtb__748) } in (match nd_uscrut13 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__750; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__751 } -> (match dtb__750 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__752) -> (match dtb__751 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__753) -> (B_dData_dMaybe.C_Maybe_Just ((v_cat (Core.C_List__x58__x58_ (dtb__752, (Core.C_List__x58__x58_ (dtb__753, (Core.C_List__x58__x58_ (dtb__745, Core.C_List_Nil)))))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> failwith "DT: impossible branch"
))

# 2274 "app/Vuna/Target/Native/Module.vuna"
let v_condBranch = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__754, dtb__755) -> (match dtb__755 with
  | Core.C_List__x58__x58_ (dtb__756, dtb__757) -> (match dtb__756 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__758, dtb__759) -> (match dtb__758 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__760) -> (match dtb__760 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtSub -> (match dtb__759 with
  | Core.C_List__x58__x58_ (dtb__761, dtb__762) -> (match dtb__762 with
  | Core.C_List__x58__x58_ (dtb__763, dtb__764) -> (match dtb__763 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__765) -> (match dtb__764 with
  | Core.C_List_Nil -> (match dtb__757 with
  | Core.C_List__x58__x58_ (dtb__766, dtb__767) -> (match dtb__766 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__768) -> (if (dtb__768 = 0) then (match dtb__767 with
  | Core.C_List_Nil -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__769) -> (if (if (if (dtb__765 >= 0) then (v_fitsImm32 dtb__765) else false) then ((B_dData_dTuple_dOps.v_firstOf ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) dtb__761)) >= dtb__765) else false) then (match ((v_atomOperand mc0) dtb__761) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__770) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__770, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__765)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__769 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__771) -> (let nd_uscrut24 = dtb__755 in (match nd_uscrut24 with
  | Core.C_List__x58__x58_ (dtb__772, dtb__773) -> (match dtb__773 with
  | Core.C_List__x58__x58_ (dtb__774, dtb__775) -> (match dtb__775 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__774) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__776) -> (let nd_uscrut34 = (((v_genScalarInto mc0) v_scalarRegs) dtb__772) in (match nd_uscrut34 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__777) -> (match dtb__777 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__778; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__779; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__780 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__779) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__778)), dtb__776)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__771 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__754)) dtb__755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__781) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__781) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
) else (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__782) -> (let nd_uscrut24 = dtb__755 in (match nd_uscrut24 with
  | Core.C_List__x58__x58_ (dtb__783, dtb__784) -> (match dtb__784 with
  | Core.C_List__x58__x58_ (dtb__785, dtb__786) -> (match dtb__786 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__785) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__787) -> (let nd_uscrut34 = (((v_genScalarInto mc0) v_scalarRegs) dtb__783) in (match nd_uscrut34 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__788) -> (match dtb__788 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__789; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__790; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__791 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__790) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__789)), dtb__787)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__782 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__754)) dtb__755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__792) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__792) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__793) -> (let nd_uscrut23 = dtb__755 in (match nd_uscrut23 with
  | Core.C_List__x58__x58_ (dtb__794, dtb__795) -> (match dtb__795 with
  | Core.C_List__x58__x58_ (dtb__796, dtb__797) -> (match dtb__797 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__796) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__798) -> (let nd_uscrut33 = (((v_genScalarInto mc0) v_scalarRegs) dtb__794) in (match nd_uscrut33 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__799) -> (match dtb__799 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__800; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__801; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__802 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__801) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__800)), dtb__798)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__793 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__754)) dtb__755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__803) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__803) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__804) -> (let nd_uscrut20 = dtb__755 in (match nd_uscrut20 with
  | Core.C_List__x58__x58_ (dtb__805, dtb__806) -> (match dtb__806 with
  | Core.C_List__x58__x58_ (dtb__807, dtb__808) -> (match dtb__808 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__807) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__809) -> (let nd_uscrut30 = (((v_genScalarInto mc0) v_scalarRegs) dtb__805) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__810) -> (match dtb__810 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__811; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__812; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__813 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__812) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__811)), dtb__809)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__804 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__754)) dtb__755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__814) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__814) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__815) -> (let nd_uscrut19 = dtb__755 in (match nd_uscrut19 with
  | Core.C_List__x58__x58_ (dtb__816, dtb__817) -> (match dtb__817 with
  | Core.C_List__x58__x58_ (dtb__818, dtb__819) -> (match dtb__819 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__818) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__820) -> (let nd_uscrut29 = (((v_genScalarInto mc0) v_scalarRegs) dtb__816) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__821) -> (match dtb__821 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__822; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__823; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__824 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__823) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__822)), dtb__820)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__815 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__754)) dtb__755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__825) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__825) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__826) -> (let nd_uscrut18 = dtb__755 in (match nd_uscrut18 with
  | Core.C_List__x58__x58_ (dtb__827, dtb__828) -> (match dtb__828 with
  | Core.C_List__x58__x58_ (dtb__829, dtb__830) -> (match dtb__830 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__829) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__831) -> (let nd_uscrut28 = (((v_genScalarInto mc0) v_scalarRegs) dtb__827) in (match nd_uscrut28 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__832) -> (match dtb__832 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__833; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__834; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__835 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__834) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__833)), dtb__831)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__826 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__754)) dtb__755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__836) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__836) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__837) -> (let nd_uscrut15 = dtb__755 in (match nd_uscrut15 with
  | Core.C_List__x58__x58_ (dtb__838, dtb__839) -> (match dtb__839 with
  | Core.C_List__x58__x58_ (dtb__840, dtb__841) -> (match dtb__841 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__840) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__842) -> (let nd_uscrut25 = (((v_genScalarInto mc0) v_scalarRegs) dtb__838) in (match nd_uscrut25 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__843) -> (match dtb__843 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__844; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__845; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__846 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__845) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__844)), dtb__842)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__837 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__754)) dtb__755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__847) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__847) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__848) -> (let nd_uscrut12 = dtb__755 in (match nd_uscrut12 with
  | Core.C_List__x58__x58_ (dtb__849, dtb__850) -> (match dtb__850 with
  | Core.C_List__x58__x58_ (dtb__851, dtb__852) -> (match dtb__852 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__851) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__853) -> (let nd_uscrut22 = (((v_genScalarInto mc0) v_scalarRegs) dtb__849) in (match nd_uscrut22 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__854) -> (match dtb__854 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__855; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__856; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__857 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__856) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__855)), dtb__853)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__848 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__754)) dtb__755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__858) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__858) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__859) -> (let nd_uscrut12 = dtb__755 in (match nd_uscrut12 with
  | Core.C_List__x58__x58_ (dtb__860, dtb__861) -> (match dtb__861 with
  | Core.C_List__x58__x58_ (dtb__862, dtb__863) -> (match dtb__863 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__862) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__864) -> (let nd_uscrut22 = (((v_genScalarInto mc0) v_scalarRegs) dtb__860) in (match nd_uscrut22 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__865) -> (match dtb__865 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__866; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__867; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__868 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__867) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__866)), dtb__864)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__859 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__754)) dtb__755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__869) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__869) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__870) -> (let nd_uscrut11 = dtb__755 in (match nd_uscrut11 with
  | Core.C_List__x58__x58_ (dtb__871, dtb__872) -> (match dtb__872 with
  | Core.C_List__x58__x58_ (dtb__873, dtb__874) -> (match dtb__874 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__873) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__875) -> (let nd_uscrut21 = (((v_genScalarInto mc0) v_scalarRegs) dtb__871) in (match nd_uscrut21 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__876) -> (match dtb__876 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__877; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__878; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__879 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__878) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__877)), dtb__875)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__870 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__754)) dtb__755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__880) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__880) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__881) -> (let nd_uscrut9 = dtb__755 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__882, dtb__883) -> (match dtb__883 with
  | Core.C_List__x58__x58_ (dtb__884, dtb__885) -> (match dtb__885 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__884) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__886) -> (let nd_uscrut19 = (((v_genScalarInto mc0) v_scalarRegs) dtb__882) in (match nd_uscrut19 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__887) -> (match dtb__887 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__888; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__889; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__890 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__889) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__888)), dtb__886)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__881 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__754)) dtb__755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__891) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__891) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__754)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__892) -> (let nd_uscrut6 = dtb__755 in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__893, dtb__894) -> (match dtb__894 with
  | Core.C_List__x58__x58_ (dtb__895, dtb__896) -> (match dtb__896 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__895) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__897) -> (let nd_uscrut16 = (((v_genScalarInto mc0) v_scalarRegs) dtb__893) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__898) -> (match dtb__898 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__899; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__900; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__901 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__900) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__899)), dtb__897)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__892 }))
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__754)) dtb__755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__902) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__902) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2378 "app/Vuna/Target/Native/Module.vuna"
let v_floatTreeCond = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : Vuna_dIr_dModel.t_Ir) (mc4 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__903, dtb__904) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__905, dtb__906) -> (match ((((((v_floatCondMasked mc0) dtb__903) (Vuna_dIr_dSym.v_irRtSymText dtb__905)) dtb__906) mc3) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__907) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__903; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__907; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__904 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Vuna_dTarget_dNative_dSelect.v_floatCompareInstrsAt 4) 5) (Vuna_dIr_dSym.v_irRtSymText dtb__905)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__908) -> (let nd_uscrut13 = dtb__906 in (match nd_uscrut13 with
  | Core.C_List__x58__x58_ (dtb__909, dtb__910) -> (match dtb__910 with
  | Core.C_List__x58__x58_ (dtb__911, dtb__912) -> (match dtb__912 with
  | Core.C_List_Nil -> (let nd_uscrut21 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatAtomToXmm mc0) 4) dtb__909); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_floatAtomToXmm mc0) 5) dtb__911) } in (match nd_uscrut21 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__913; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__914 } -> (match dtb__913 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__915) -> (match dtb__914 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__916) -> (let nd_uscrut30 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatAtomToPtr mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rcx) mc3); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_floatAtomToPtr mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdx) mc4) } in (match nd_uscrut30 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__917; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__918 } -> (match dtb__917 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__919) -> (match dtb__918 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__920) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__903; B_dData_dTuple.f_Tuple3_t3_u1 = (v_cat (Core.C_List__x58__x58_ (dtb__915, (Core.C_List__x58__x58_ (dtb__916, (Core.C_List__x58__x58_ (dtb__908, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil)), (Core.C_List__x58__x58_ (dtb__919, (Core.C_List__x58__x58_ (dtb__920, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovz", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__903, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), Core.C_List_Nil)))), Core.C_List_Nil))))))))))))))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__904 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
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
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1280 "app/Vuna/Target/Native/Module.vuna"
let rec v_floatTree = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__921, dtb__922) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__923, dtb__924, dtb__925) -> (((v_floatTree mc0) (Core.C_List__x58__x58_ (dtb__921, dtb__922))) dtb__925)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__926) -> (match ((v_lookupBinder dtb__926) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__927) -> (if ((v_isFloatBindBinder mc0) dtb__926) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__921; B_dData_dTuple.f_Tuple3_t3_u1 = (((v_floatSlotRead mc0) dtb__921) dtb__927); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__922 })) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__921; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__927))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__921, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__922 })))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__928) -> (match ((v_poolLabelOf dtb__928) (mc0).f_FGen_fgFloats) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__929) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__921; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__921, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__929)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__922 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__930, dtb__931) -> (if (v_isFloatBin (Vuna_dIr_dSym.v_irRtSymText dtb__930)) then ((((v_floatTreeBin mc0) (Core.C_List__x58__x58_ (dtb__921, dtb__922))) (Vuna_dIr_dSym.v_irRtSymText dtb__930)) dtb__931) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__932, dtb__933, dtb__934) -> ((((v_floatTreeApp mc0) (Core.C_List__x58__x58_ (dtb__921, dtb__922))) dtb__933) dtb__934)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__935, dtb__936, dtb__937) -> (((((v_floatTreeCond mc0) (Core.C_List__x58__x58_ (dtb__921, dtb__922))) dtb__935) dtb__936) dtb__937)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__938) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__939, dtb__940, dtb__941, dtb__942) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__943, dtb__944, dtb__945, dtb__946) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__947, dtb__948, dtb__949, dtb__950) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__951) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__952) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__953) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__954) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__955, dtb__956, dtb__957) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__958, dtb__959, dtb__960) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__961) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__962, dtb__963, dtb__964, dtb__965) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__966, dtb__967, dtb__968, dtb__969, dtb__970) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__971) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__972, dtb__973, dtb__974, dtb__975, dtb__976) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1321 "app/Vuna/Target/Native/Module.vuna"
and v_floatTreeBin = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : string) (mc3 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__977, dtb__978) -> (match dtb__978 with
  | Core.C_List__x58__x58_ (dtb__979, dtb__980) -> (match dtb__980 with
  | Core.C_List_Nil -> (match (((v_floatTree mc0) mc1) dtb__977) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__981) -> (match dtb__981 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__982; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__983; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__984 } -> (match ((v_floatLitLabel mc0) dtb__979) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__985) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__982; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__983) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmBinMem ((v_floatBinOf mc2), dtb__982, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__985)))), Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__984 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatTree mc0) dtb__984) dtb__979) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__986) -> (match dtb__986 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__987; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__988; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__989 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__982; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__983) ((B_dData_dList.v_append dtb__988) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmBin ((v_floatBinOf mc2), dtb__982, dtb__987)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__987, dtb__989)) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 1346 "app/Vuna/Target/Native/Module.vuna"
and v_floatTreeApp = (fun (st : t_FGen) (pool : int Core.t_List) (f : Vuna_dIr_dModel.t_Ir) (a : Vuna_dIr_dModel.t_Ir) -> (match ((v_floatLeafSymOf st) f) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__990) -> ((((v_floatTreeLeafApp st) pool) dtb__990) a)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1363 "app/Vuna/Target/Native/Module.vuna"
and v_floatTreeLeafApp = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : string) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__991, dtb__992) -> (if (mc2 = "floatSqrt") then ((((v_floatTreeUn mc0) (Core.C_List__x58__x58_ (dtb__991, dtb__992))) "sqrt") mc3) else (if (mc2 = "floatAbs") then (if ((v_floatNonNegative mc0) mc3) then (((v_floatTree mc0) (Core.C_List__x58__x58_ (dtb__991, dtb__992))) mc3) else ((((v_floatTreeUn mc0) (Core.C_List__x58__x58_ (dtb__991, dtb__992))) "abs") mc3)) else (if (mc2 = "floatFromInt") then (match (((v_atomToReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__993) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__991; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__993) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (dtb__991, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__992 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> failwith "DT: impossible branch"
))
# 1400 "app/Vuna/Target/Native/Module.vuna"
and v_floatTreeUn = (fun (st : t_FGen) (pool : int Core.t_List) (mode : string) (a : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut4 = (((v_floatTree st) pool) a) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__994) -> (match dtb__994 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__995; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__996; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__997 } -> (if (mode = "sqrt") then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__995; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__996) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmUnop ("sqrt", dtb__995)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__997 })) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__995; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__996) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax, dtb__995)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shr", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (dtb__995, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__997 })))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 1469 "app/Vuna/Target/Native/Module.vuna"
let v_floatTreeIntoXmm0 = (fun (st : t_FGen) (ir : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut2 = (((v_floatTree st) (Core.C_List__x58__x58_ (0, (Core.C_List__x58__x58_ (1, (Core.C_List__x58__x58_ (2, (Core.C_List__x58__x58_ (3, Core.C_List_Nil))))))))) ir) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__998) -> (match dtb__998 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__999; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1000; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1001 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__1000))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1475 "app/Vuna/Target/Native/Module.vuna"
let v_floatTreeInline = (fun (st : t_FGen) (ir : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut2 = (((v_floatTree st) (Core.C_List__x58__x58_ (0, (Core.C_List__x58__x58_ (1, (Core.C_List__x58__x58_ (2, (Core.C_List__x58__x58_ (3, Core.C_List_Nil))))))))) ir) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1002) -> (match dtb__1002 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1003; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1004; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1005 } -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR11, (Core.C_List__x58__x58_ (dtb__1004, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R11, 0)), dtb__1003)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)))), Core.C_List_Nil)))), Core.C_List_Nil)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1254 "app/Vuna/Target/Native/Module.vuna"
let v_floatTreeOf = (fun (st : t_FGen) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (v_isFloatBin (Vuna_dIr_dSym.v_irRtSymText sym)) then ((v_floatTreeInline st) (Vuna_dIr_dModel.C_Ir_IrRtApp (sym, args))) else (if (if (if ((Vuna_dIr_dSym.v_irRtSymText sym) = "floatSqrt") then true else ((Vuna_dIr_dSym.v_irRtSymText sym) = "floatAbs")) then true else ((Vuna_dIr_dSym.v_irRtSymText sym) = "floatFromInt")) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__1006, dtb__1007) -> (match dtb__1007 with
  | Core.C_List_Nil -> ((v_floatTreeInline st) (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrRt (sym)), dtb__1006)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 3068 "app/Vuna/Target/Native/Module.vuna"
let rec v_listLengthI = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1008, dtb__1009) -> (1 + (v_listLengthI dtb__1009))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 3073 "app/Vuna/Target/Native/Module.vuna"
let rec v_lastIsTerminal = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1010, dtb__1011) -> (match dtb__1010 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__1012) -> ((v_listLengthI dtb__1011) = 0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__1013) -> ((v_listLengthI dtb__1011) = 0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> ((v_listLengthI dtb__1011) = 0)
  | _ -> (v_lastIsTerminal dtb__1011)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 3081 "app/Vuna/Target/Native/Module.vuna"
let rec v_hasCallInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1014, dtb__1015) -> (match dtb__1014 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__1016) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__1017) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IPush (dtb__1018) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__1019) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__1020) -> true
  | _ -> (v_hasCallInstr dtb__1015)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 3091 "app/Vuna/Target/Native/Module.vuna"
let v_setLocal = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))

# 3094 "app/Vuna/Target/Native/Module.vuna"
let v_getLocal = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), Core.C_List_Nil)))

# 3099 "app/Vuna/Target/Native/Module.vuna"
let v_setObjFromSlot = (fun (obj : int) (off : int) (fromSlot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff fromSlot))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, off)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "write_barrier"))), Core.C_List_Nil)))))))))))

# 3111 "app/Vuna/Target/Native/Module.vuna"
let v_setObjFromSlotFresh = (fun (obj : int) (off : int) (fromSlot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff fromSlot))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, off)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))))))

# 2997 "app/Vuna/Target/Native/Module.vuna"
let rec v_storeCapsAt = (fun (mc0 : int) (mc1 : int) (mc2 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1021, dtb__1022) -> ((B_dData_dList.v_append (((v_setObjFromSlotFresh mc0) (16 + (8 * mc1))) (B_dData_dTuple_dOps.v_secondOf dtb__1021))) (((v_storeCapsAt mc0) (mc1 + 1)) dtb__1022))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3119 "app/Vuna/Target/Native/Module.vuna"
let v_setObjImm = (fun (obj : int) (off : int) (imm : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, off)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (imm)))), Core.C_List_Nil)))))

# 3123 "app/Vuna/Target/Native/Module.vuna"
let v_getObjField = (fun (obj : int) (off : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, off)))), Core.C_List_Nil)))))

# 3128 "app/Vuna/Target/Native/Module.vuna"
let v_inlineAllocClass = (fun (payload : int) -> (if (payload <= 8) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = 16; B_dData_dTuple.f_Tuple2_t2_u1 = 0 })) else (if (payload <= 24) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = 32; B_dData_dTuple.f_Tuple2_t2_u1 = 1 })) else B_dData_dMaybe.C_Maybe_Nothing)))

# 3136 "app/Vuna/Target/Native/Module.vuna"
let rec v_classAtLeast = (fun (need : int) (cls : int) (n : int) -> (if (if (n <= 1) then true else (cls >= need)) then cls else (((v_classAtLeast need) (cls * 2)) (n - 1))))

# 3132 "app/Vuna/Target/Native/Module.vuna"
let v_classOfPayload = (fun (payload : int) -> (((v_classAtLeast (payload + Vuna_dTarget_dNative_dAbi.v_nativeBlockHeaderBytes)) Vuna_dTarget_dNative_dAbi.v_nativeMinBlockBytes) Vuna_dTarget_dNative_dAbi.v_nativeClassCount))

# 3143 "app/Vuna/Target/Native/Module.vuna"
let v_tailZero = (fun (slots : int) (payload : int) -> ((B_dData_dList.v_map (fun (i : int) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (8 * i))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))))) ((B_dData_dList.v_range slots) ((if 8 = 0 then failwith "division by zero" else (v_classOfPayload payload) / 8) - 1))))

# 3150 "app/Vuna/Target/Native/Module.vuna"
let v_genAlloc = (fun (st : t_FGen) (slots : int) -> (let slotP = (v_freshSlot st) in (let obj = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf slotP) in (let payload = (8 * slots) in (let nd_uscrut6 = (v_inlineAllocClass payload) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1023) -> (match dtb__1023 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1024; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1025 } -> (let instrs = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeAllocClassLabel dtb__1024))), Core.C_List_Nil))) ((B_dData_dList.v_append ((v_tailZero slots) payload)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple3_t3_u0 = instrs; B_dData_dTuple.f_Tuple3_t3_u1 = obj; B_dData_dTuple.f_Tuple3_t3_u2 = st1 })
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let instrs = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (payload)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc_fast"))), Core.C_List_Nil))))) ((B_dData_dList.v_append ((v_tailZero slots) payload)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple3_t3_u0 = instrs; B_dData_dTuple.f_Tuple3_t3_u1 = obj; B_dData_dTuple.f_Tuple3_t3_u2 = st1 })
  | _ -> failwith "DT: impossible branch"
)))))))

# 3173 "app/Vuna/Target/Native/Module.vuna"
let rec v_storeSlotFields = (fun (mc0 : int) (mc1 : int) (mc2 : int Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1026, dtb__1027) -> ((B_dData_dList.v_append (((v_setObjFromSlotFresh mc0) (8 * mc1)) dtb__1026)) (((v_storeSlotFields mc0) (mc1 + 1)) dtb__1027))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3179 "app/Vuna/Target/Native/Module.vuna"
let v_zeroFieldTagZero = (fun (st : t_FGen) (family : string) (ctor : string) -> (let nd_uscrut3 = ((Vuna_dIr_dFamilyShape.v_irDeclOf family) (st).f_FGen_fgFams) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1028) -> (match dtb__1028 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__1029, dtb__1030, dtb__1031) -> (let nd_uscrut9 = ((Vuna_dIr_dFamilyShape.v_irCtorTagIn dtb__1031) ctor) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1032) -> (if (dtb__1032 = 0) then (let nd_uscrut12 = ((Vuna_dIr_dFamilyShape.v_irCtorArityIn dtb__1031) ctor) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1033) -> (if (dtb__1033 = 0) then true else false)
  | _ -> false
)) else false)
  | _ -> false
))
  | _ -> false
)
  | _ -> false
)))

# 3227 "app/Vuna/Target/Native/Module.vuna"
let v_genCtorFinish = (fun (n : int) (tag : int) (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1034; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1035; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1036 } -> (match ((v_genAlloc dtb__1036) (1 + n)) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1037; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1038; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1039 } -> (let body = (v_cat (Core.C_List__x58__x58_ (dtb__1034, (Core.C_List__x58__x58_ (dtb__1037, (Core.C_List__x58__x58_ ((((v_setObjImm dtb__1038) 0) tag), (Core.C_List__x58__x58_ ((((v_storeSlotFields dtb__1038) 1) dtb__1035), (Core.C_List__x58__x58_ ((v_getLocal dtb__1038), Core.C_List_Nil))))))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1039 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 3245 "app/Vuna/Target/Native/Module.vuna"
let v_genRecordFinish = (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) (flds : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1040; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1041; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1042 } -> (match ((v_genAlloc dtb__1042) (v_listLengthI flds)) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1043; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1044; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1045 } -> (let body = (v_cat (Core.C_List__x58__x58_ (dtb__1040, (Core.C_List__x58__x58_ (dtb__1043, (Core.C_List__x58__x58_ ((((v_storeSlotFields dtb__1044) 0) dtb__1041), (Core.C_List__x58__x58_ ((v_getLocal dtb__1044), Core.C_List_Nil))))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1045 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 3266 "app/Vuna/Target/Native/Module.vuna"
let v_genProjFinish = (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) (idx : int) -> (let slotP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let body = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_setLocal slot), (Core.C_List__x58__x58_ (((v_getObjField slot) (8 * idx)), Core.C_List_Nil))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf slotP) }))))))

# 3319 "app/Vuna/Target/Native/Module.vuna"
let rec v_lookupFieldIr = (fun (mc0 : string) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1046, dtb__1047) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__1046) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__1046))) else ((v_lookupFieldIr mc0) dtb__1047))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3359 "app/Vuna/Target/Native/Module.vuna"
let rec v_caseFamilyOfAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1048, dtb__1049) -> (match (Vuna_dIr_dModel.v_irAltCtorOf dtb__1048) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_caseFamilyOfAlts dtb__1049)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1050) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__1050)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3355 "app/Vuna/Target/Native/Module.vuna"
let v_caseFamilyOf = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1051) -> (match dtb__1051 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__1052, dtb__1053) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1052))
  | _ -> (v_caseFamilyOfAlts mc1)
)
  | _ -> (v_caseFamilyOfAlts mc1)
))

# 3366 "app/Vuna/Target/Native/Module.vuna"
let rec v_findCatchAll = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1054, dtb__1055) -> (match (Vuna_dIr_dModel.v_irAltCtorOf dtb__1054) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__1054))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1056) -> (v_findCatchAll dtb__1055)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3373 "app/Vuna/Target/Native/Module.vuna"
let v_trapImpossible = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_impossible"))), Core.C_List_Nil))

# 3448 "app/Vuna/Target/Native/Module.vuna"
let rec v_bindFields = (fun (mc0 : t_FGen) (mc1 : int) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__1057, dtb__1058) -> (let slotP = (v_freshSlot mc0) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in ((v_nbind ((((v_bindFields ((((v_pushBinderCls dtb__1057) slot) (((v_binderCls mc0) B_dData_dMaybe.C_Maybe_Nothing) dtb__1057)) (B_dData_dTuple_dOps.v_secondOf slotP))) mc1) (mc2 + 1)) dtb__1058)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ (((v_getObjField mc1) (8 * mc2)), (Core.C_List__x58__x58_ ((v_setLocal slot), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 3496 "app/Vuna/Target/Native/Module.vuna"
let v_hasNatBranch = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1059) -> true
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1060) -> true
  | _ -> failwith "DT: impossible branch"
))

# 3502 "app/Vuna/Target/Native/Module.vuna"
let v_normalizedSlot = (fun (st : t_FGen) (slot : int) -> (Core.v_not (if ((v_memInt slot) (st).f_FGen_fgDirtySlots) then (Core.v_not (st).f_FGen_fgAllowDirty) else false)))

# 3506 "app/Vuna/Target/Native/Module.vuna"
let v_natScrutSlot = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1061) -> (if (Core.v_not (v_isScalarCls (((v_binderCls mc0) B_dData_dMaybe.C_Maybe_Nothing) dtb__1061))) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__1061) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1062) -> (if ((v_normalizedSlot mc0) dtb__1062) then (B_dData_dMaybe.C_Maybe_Just (dtb__1062)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3528 "app/Vuna/Target/Native/Module.vuna"
let rec v_binderReadCount = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1063, dtb__1064) -> ((if (mc0 = dtb__1063) then 1 else 0) + ((v_binderReadCount mc0) dtb__1064))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 3518 "app/Vuna/Target/Native/Module.vuna"
let v_natPredSlot = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1065) -> (if (((v_binderReadCount (v_binderIdOf dtb__1065)) (mc0).f_FGen_fgReads) = 1) then (match ((v_lookupBinder dtb__1065) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1066) -> (if ((v_normalizedSlot mc0) dtb__1066) then (B_dData_dMaybe.C_Maybe_Just (dtb__1066)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3602 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_slotsOfBinders = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1067, dtb__1068) -> (match ((v_lookupBinder dtb__1067) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1069) -> (Core.C_List__x58__x58_ (dtb__1069, ((v_slotsOfBinders dtb__1068) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_slotsOfBinders dtb__1068) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3610 "app/Vuna/Target/Native/Module.vuna"
let rec v_bindArgsGo = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : int) (mc2 : t_FGen) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1070, dtb__1071) -> (let src = (match (v_argRegAt mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1075) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__1075)))), Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeStackArgOff mc1))))), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
) in (let slotP = (v_freshSlot mc2) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf slotP) in (match (match ((v_floatRegOf mc2) dtb__1070) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1072) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append src) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__1072, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), dtb__1072)), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = { st1 with f_FGen_fgFloatSlotRegs = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1072 }, (st1).f_FGen_fgFloatSlotRegs)) } }
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((v_isFloatBindBinder mc2) dtb__1070) then { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append src) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (0, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), 0)), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append src) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })
  | _ -> failwith "DT: impossible branch"
) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1073; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1074 } -> ((v_nbind (((v_bindArgsGo dtb__1071) (mc1 + 1)) ((((v_pushBinderCls dtb__1070) slot) (((v_binderCls mc2) B_dData_dMaybe.C_Maybe_Nothing) dtb__1070)) dtb__1074))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1073) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))
  | _ -> failwith "DT: impossible branch"
)))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 410 "app/Vuna/Target/Native/Module.vuna"
let rec v_genArgs = (fun (mc0 : int) (mc1 : t_FGen) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1076, dtb__1077) -> (if (mc0 <= 0) then (v_internal "native codegen fuel exhausted") else (let st0 = { mc1 with f_FGen_fgAllowDirty = false } in ((v_nbind (((v_genExpr (mc0 - 1)) st0) dtb__1076)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in (let slotP = ((v_freshSlotCls ((v_valueCls st1) dtb__1076)) st1) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf slotP) in ((v_nbind (((v_genArgs (mc0 - 1)) st2) dtb__1077)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1078; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1079; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1080 } -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (v_storeSlot slot)) dtb__1078)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ (slot, dtb__1079)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1080 }))
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
# 467 "app/Vuna/Target/Native/Module.vuna"
and v_genSaturatedCall = (fun (fuel : int) (st : t_FGen) (label : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match (((v_directArgLoads st) Vuna_dTarget_dNative_dAbi.v_nativeArgRegs) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1081) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1081) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall (label)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1082; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1083; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1084 } -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1082) ((v_callSlotsInstrs label) dtb__1083)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1084 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 483 "app/Vuna/Target/Native/Module.vuna"
and v_genTailCall = (fun (fuel : int) (st : t_FGen) (label : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match (((v_directArgLoads st) Vuna_dTarget_dNative_dAbi.v_nativeArgRegs) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1085) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1085) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (label)), Core.C_List_Nil))))))); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1086; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1087; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1088 } -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1086) ((v_tailCallSlotsInstrs label) dtb__1087)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1088 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 778 "app/Vuna/Target/Native/Module.vuna"
and v_genApplyHead = (fun (fuel : int) (st : t_FGen) (isTail : bool) (head : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind (((v_genExpr (fuel - 1)) st) head)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let cloP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let clo = (B_dData_dTuple_dOps.v_firstOf cloP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf cloP) in ((v_nbind (((v_genArgs (fuel - 1)) st1) args)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1089; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1090; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1091 } -> ((v_nbind ((((v_genApplyCall dtb__1091) isTail) clo) dtb__1090)) (fun (r : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_storeSlot clo), (Core.C_List__x58__x58_ (dtb__1089, (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf r), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf r) }))))
  | _ -> failwith "DT: impossible branch"
))))))))))
# 814 "app/Vuna/Target/Native/Module.vuna"
and v_genSelfTailCall = (fun (fuel : int) (st : t_FGen) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if ((B_dData_dList.v_length args) <> (B_dData_dList.v_length (st).f_FGen_fgSelfParams)) then (v_internal "self tail call arity mismatch") else ((v_nbind (((((v_genSelfArgs (fuel - 1)) { f_SelfArgs_saInstrs = Core.C_List_Nil; f_SelfArgs_saState = st; f_SelfArgs_saPending = Core.C_List_Nil }) args) (st).f_FGen_fgSelfParams) (st).f_FGen_fgSelfBinds)) (fun (q : t_SelfArgs) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (q).f_SelfArgs_saInstrs) ((B_dData_dList.v_append (((v_copyBacks st) (((v_floatParamSlots (st).f_FGen_fgSelfParams) (st).f_FGen_fgSelfBinds) st)) (q).f_SelfArgs_saPending)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((st).f_FGen_fgSelfLoop)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (q).f_SelfArgs_saState })))))))
# 833 "app/Vuna/Target/Native/Module.vuna"
and v_genSelfFloatArg = (fun (fuel : int) (st : t_FGen) (dst : int) (a : Vuna_dIr_dModel.t_Ir) -> (match ((v_floatTreeIntoXmm0 st) a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1092) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1092) ((v_storeFloatSlot st) dst)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genExpr fuel) st) a)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf q)) ((v_storeFloatSlotFromRax st) dst)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))
  | _ -> failwith "DT: impossible branch"
))
# 842 "app/Vuna/Target/Native/Module.vuna"
and v_genSelfArgs = (fun (mc0 : int) (mc1 : t_SelfArgs) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc3 : int Core.t_List) (mc4 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1093, dtb__1094) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__1095, dtb__1096) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__1097, dtb__1098) -> (if (mc0 <= 0) then (v_internal "native codegen fuel exhausted") else (if ((v_anyArgRefs dtb__1097) dtb__1094) then (let p = (v_freshSlot (mc1).f_SelfArgs_saState) in (let tmp = (B_dData_dTuple_dOps.v_firstOf p) in (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in ((v_nbind (((v_genExpr (mc0 - 1)) (((v_dirtyArgState st1) dtb__1095) dtb__1093)) dtb__1093)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (((((v_genSelfArgs (mc0 - 1)) { f_SelfArgs_saInstrs = ((B_dData_dList.v_append (mc1).f_SelfArgs_saInstrs) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf q)) (v_storeSlot tmp))); f_SelfArgs_saState = ((v_restoreDirty (B_dData_dTuple_dOps.v_secondOf q)) (mc1).f_SelfArgs_saState); f_SelfArgs_saPending = ((B_dData_dList.v_append (mc1).f_SelfArgs_saPending) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = tmp; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1095 }, Core.C_List_Nil))) }) dtb__1094) dtb__1096) dtb__1098)))))) else (if ((v_isFloatBindBinder (mc1).f_SelfArgs_saState) dtb__1097) then ((v_nbind ((((v_genSelfFloatArg (mc0 - 1)) (((v_dirtyArgState (mc1).f_SelfArgs_saState) dtb__1095) dtb__1093)) dtb__1095) dtb__1093)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (((((v_genSelfArgs (mc0 - 1)) { f_SelfArgs_saInstrs = ((B_dData_dList.v_append (mc1).f_SelfArgs_saInstrs) (B_dData_dTuple_dOps.v_firstOf q)); f_SelfArgs_saState = ((v_restoreDirty (B_dData_dTuple_dOps.v_secondOf q)) (mc1).f_SelfArgs_saState); f_SelfArgs_saPending = (mc1).f_SelfArgs_saPending }) dtb__1094) dtb__1096) dtb__1098))) else ((v_nbind (((v_genExpr (mc0 - 1)) (((v_dirtyArgState (mc1).f_SelfArgs_saState) dtb__1095) dtb__1093)) dtb__1093)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (((((v_genSelfArgs (mc0 - 1)) { f_SelfArgs_saInstrs = ((B_dData_dList.v_append (mc1).f_SelfArgs_saInstrs) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf q)) (v_storeSlot dtb__1095))); f_SelfArgs_saState = ((v_restoreDirty (B_dData_dTuple_dOps.v_secondOf q)) (mc1).f_SelfArgs_saState); f_SelfArgs_saPending = (mc1).f_SelfArgs_saPending }) dtb__1094) dtb__1096) dtb__1098))))))
  | Core.C_List_Nil -> (v_internal "self tail call arity mismatch")
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (v_internal "self tail call arity mismatch")
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (C_NRes_NOk (mc1))
  | _ -> failwith "DT: impossible branch"
))
# 1024 "app/Vuna/Target/Native/Module.vuna"
and v_genKnownApply = (fun (fuel : int) (st : t_FGen) (isTail : bool) (head : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (kc : t_KnownCallee) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match kc with
  | C_KnownCallee_KDirect (dtb__1099, dtb__1100) -> (if (if isTail then ((v_tailCallFits st) ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount dtb__1100) Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs)) else false) then ((((v_genTailCall (fuel - 1)) st) dtb__1099) args) else ((((v_genSaturatedCall (fuel - 1)) st) dtb__1099) args))
  | C_KnownCallee_KClosure (dtb__1101) -> ((v_nbind (((v_genExpr (fuel - 1)) st) head)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let cloP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let clo = (B_dData_dTuple_dOps.v_firstOf cloP) in ((v_nbind (((v_genArgs (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf cloP)) args)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1102; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1103; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1104 } -> (let callIns = (if (if isTail then ((v_tailCallFits st) ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount dtb__1101) (B_dData_dList.v_length v_closureArgRegs))) else false) then ((v_closureTailCallSlotsInstrs clo) dtb__1103) else ((v_closureCallSlotsInstrs clo) dtb__1103)) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_storeSlot clo), (Core.C_List__x58__x58_ (dtb__1102, (Core.C_List__x58__x58_ (callIns, Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1104 })))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 1049 "app/Vuna/Target/Native/Module.vuna"
and v_genGlobalCall = (fun (fuel : int) (st : t_FGen) (isTail : bool) (name : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ((v_findDef name) (st).f_FGen_fgDefs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("undefined global in native codegen: " ^ name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1105) -> (let arity = (Vuna_dIr_dModel.v_irDefArity dtb__1105) in (if (if (if (if isTail then ((st).f_FGen_fgSelfLoop <> "") else false) then ((st).f_FGen_fgSelfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name)) else false) then (arity = (B_dData_dList.v_length args)) else false) then (((v_genSelfTailCall (fuel - 1)) st) args) else (if (arity = (B_dData_dList.v_length args)) then (if (if isTail then ((v_tailCallFits st) ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount arity) Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs)) else false) then ((((v_genTailCall (fuel - 1)) st) (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name)) args) else ((((v_genSaturatedCall (fuel - 1)) st) (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name)) args)) else (if (arity = 0) then (let nd_uscrut8 = (((v_aliasTargetOf (B_dData_dList.v_length (st).f_FGen_fgDefs)) (st).f_FGen_fgDefs) name) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1106) -> (if ((B_dData_dList.v_length args) = (v_calleeArity dtb__1106)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args) dtb__1106) else (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1107) -> (match dtb__1107 with
  | C_AliasTarget_AliasGlobal (dtb__1108) -> (if (dtb__1108 = name) then (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args) else (((((v_genGlobalCall (fuel - 1)) st) isTail) dtb__1108) args))
  | C_AliasTarget_AliasRt (dtb__1109) -> (((((v_genRtValueCall (fuel - 1)) st) isTail) dtb__1109) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (match (((((v_staticPartialApply st) name) (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name)) arity) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1110) -> (C_NRes_NOk (dtb__1110))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 1145 "app/Vuna/Target/Native/Module.vuna"
and v_genNatSuccCall = (fun (fuel : int) (st : t_FGen) (isTail : bool) (arg : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if isTail then ((((v_genTailCall (fuel - 1)) st) (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_succ")) (Core.C_List__x58__x58_ (arg, Core.C_List_Nil))) else ((v_nbind (((v_genExpr (fuel - 1)) st) arg)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_succ"))), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })))))))
# 2093 "app/Vuna/Target/Native/Module.vuna"
and v_genRtApp = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut5 = sym in (match nd_uscrut5 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1111) -> (match dtb__1111 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtOrElse -> ((((v_genBoolChain (fuel - 1)) st) args) false)
  | Base_dRuntimeSym.C_IrRtContractSym_RtAndThen -> ((((v_genBoolChain (fuel - 1)) st) args) true)
  | _ -> (match (((v_floatTreeOf st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1112) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1112; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1113) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1113; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1114) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1114; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_strInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1115) -> (C_NRes_NOk (dtb__1115))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_genInlineRt st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1116) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1116); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__1116) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_unsupported (String.concat "" ["native target: runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText sym); "` is not supported yet"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1117) -> (if ((B_dData_dList.v_length args) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText sym))) then (v_internal ("runtime symbol arity mismatch: " ^ (Vuna_dIr_dSym.v_irRtSymText sym))) else (if isTail then ((((v_genTailCall (fuel - 1)) st) dtb__1117) args) else ((((v_genSaturatedCall (fuel - 1)) st) dtb__1117) args)))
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
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_floatTreeOf st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1118) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1118; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1119) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1119; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1120) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1120; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_strInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1121) -> (C_NRes_NOk (dtb__1121))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_genInlineRt st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1122) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1122); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__1122) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_unsupported (String.concat "" ["native target: runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText sym); "` is not supported yet"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1123) -> (if ((B_dData_dList.v_length args) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText sym))) then (v_internal ("runtime symbol arity mismatch: " ^ (Vuna_dIr_dSym.v_irRtSymText sym))) else (if isTail then ((((v_genTailCall (fuel - 1)) st) dtb__1123) args) else ((((v_genSaturatedCall (fuel - 1)) st) dtb__1123) args)))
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
  | _ -> failwith "DT: impossible branch"
)
))))
# 2123 "app/Vuna/Target/Native/Module.vuna"
and v_genRtValueCall = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if ((B_dData_dList.v_length args) <> (v_rtValueArityOf sym)) then (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrRt (sym))) args) else (match (((v_floatTreeOf st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1124) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1124; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1125) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1125; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1126) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1126; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_strInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1127) -> (C_NRes_NOk (dtb__1127))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genRtValueCallFallback (fuel - 1)) st) isTail) sym) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 2145 "app/Vuna/Target/Native/Module.vuna"
and v_genRtValueCallFallback = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match (((v_floatCmpInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1128) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1128; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_genInlineRt st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1129) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1129); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__1129) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let arity = (v_rtValueArityOf sym) in (if (arity <= 0) then (v_unsupported "native target: runtime function values are not supported yet") else (if ((B_dData_dList.v_length args) = arity) then (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_unsupported (String.concat "" ["native target: runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText sym); "` is not supported yet"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1130) -> (if isTail then ((((v_genTailCall fuel) st) dtb__1130) args) else ((((v_genSaturatedCall fuel) st) dtb__1130) args))
  | _ -> failwith "DT: impossible branch"
) else (((((v_genApplyHead fuel) st) isTail) (Vuna_dIr_dModel.C_Ir_IrRt (sym))) args))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 2166 "app/Vuna/Target/Native/Module.vuna"
and v_genConcatMany = (fun (fuel : int) (st : t_FGen) (parts : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut3 = parts in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__1131, dtb__1132) -> (match dtb__1132 with
  | Core.C_List_Nil -> (((v_genExpr (fuel - 1)) st) dtb__1131)
  | _ -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1131)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let slotP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf slotP) in ((v_nbind ((((v_genConcatRest (fuel - 1)) st1) slot) dtb__1132)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (v_storeSlot slot)) (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })))))))))
)
  | Core.C_List_Nil -> (v_internal "empty string concatenation in native codegen")
  | _ -> failwith "DT: impossible branch"
))))
# 2185 "app/Vuna/Target/Native/Module.vuna"
and v_genConcatRest = (fun (mc0 : int) (mc1 : t_FGen) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__1133, dtb__1134) -> (if (mc0 <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind (((v_genExpr (mc0 - 1)) mc1) dtb__1133)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genConcatRest (mc0 - 1)) (B_dData_dTuple_dOps.v_secondOf p)) mc2) dtb__1134)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))) ((B_dData_dList.v_append ((v_loadReg Vuna_dTarget_dNative_dModel.C_Reg_Rdi) mc2)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_concat"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff mc2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) (B_dData_dTuple_dOps.v_firstOf q))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })))))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_loadSlot mc2); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
# 2231 "app/Vuna/Target/Native/Module.vuna"
and v_genEffThunk = (fun (fuel : int) (st : t_FGen) (arity : int) (prim : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (((v_genExpr (fuel - 1)) st) ((Vuna_dIr_dTailMark.v_annotateBody (v_nativeArityOf st)) ((Vuna_dIr_dSynthetic.v_effThunkIr arity) prim)))))
# 2244 "app/Vuna/Target/Native/Module.vuna"
and v_genExpr = (fun (fuel : int) (st : t_FGen) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_genExprAt fuel) st) false) ir))
# 2484 "app/Vuna/Target/Native/Module.vuna"
and v_genExprAt = (fun (fuel : int) (st : t_FGen) (isTail : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1135) -> (match ((v_lookupBinder dtb__1135) (st).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1136) -> (if ((v_isFloatBindBinder st) dtb__1135) then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_boxFloatSlot st) dtb__1136); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (let instrs = (v_loadSlot dtb__1136) in (if (if ((v_memInt dtb__1136) (st).f_FGen_fgDirtySlots) then (Core.v_not (st).f_FGen_fgAllowDirty) else false) then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append instrs) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = instrs; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal "unbound runtime binder in native codegen")
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1137) -> (match ((v_findDef dtb__1137) (st).f_FGen_fgDefs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("undefined global in native codegen: " ^ dtb__1137))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1138) -> (if (v_isCafDef dtb__1138) then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpRip ((Vuna_dTarget_dNative_dAbi.v_nativeCafCellLabel dtb__1137))))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (if ((Vuna_dIr_dModel.v_irDefArity dtb__1138) = 0) then (if isTail then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_tailCallSlotsInstrs (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1137)) Core.C_List_Nil); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1137))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))) else (((((v_genValueClosure st) (v_modulePathOf dtb__1137)) (Vuna_dTarget_dNative_dAbi.v_nativeGlobalValueLabel dtb__1137)) (Vuna_dIr_dModel.v_irDefArity dtb__1138)) (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1137))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1139) -> (if (if (dtb__1139 < ((0 - 4611686018427387903) - 1)) then true else (dtb__1139 > 4611686018427387903)) then (v_unsupported "native target: integer literal outside the 63-bit range") else (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__1139)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1140) -> (match ((v_poolLabelOf dtb__1140) (st).f_FGen_fgPool) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal "string literal missing from native pool")
  | B_dData_dMaybe.C_Maybe_Just (dtb__1141) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, dtb__1141)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1142) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((if dtb__1142 then 1 else 0))))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1143, dtb__1144, dtb__1145) -> ((((v_genExprAt (fuel - 1)) st) isTail) dtb__1145)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1146, dtb__1147, dtb__1148) -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1147)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let rbs = (v_runtimeBinders dtb__1146) in (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut10 = rbs in (match nd_uscrut10 with
  | Core.C_List__x58__x58_ (dtb__1149, dtb__1150) -> (match dtb__1150 with
  | Core.C_List_Nil -> (let slotP = (v_freshSlot st1) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf slotP) in (let st3 = (((v_rememberCallee dtb__1149) dtb__1147) st2) in (let st4 = (((v_withLetFacts ((((v_pushBinderCls dtb__1149) slot) (((v_binderCls st1) (B_dData_dMaybe.C_Maybe_Just (((v_valueCls st1) dtb__1147)))) dtb__1149)) st3)) dtb__1146) dtb__1147) in ((v_nbind ((((v_genExprAt (fuel - 1)) st4) isTail) dtb__1148)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let outSt = { (B_dData_dTuple_dOps.v_secondOf q) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (v_storeSlot slot)) (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope outSt) (st1).f_FGen_fgSlots) }))))))))))
  | _ -> (v_unsupported "native target: let with more than one runtime binder is not supported yet")
)
  | Core.C_List_Nil -> ((v_nbind ((((v_genExprAt (fuel - 1)) st1) isTail) dtb__1148)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let outSt = { (B_dData_dTuple_dOps.v_secondOf q) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = outSt })))))
  | _ -> failwith "DT: impossible branch"
))))))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1151, dtb__1152, dtb__1153) -> (match (v_switchOf (Vuna_dIr_dModel.C_Ir_IrIf (dtb__1151, dtb__1152, dtb__1153))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1154) -> ((((v_genSwitch (fuel - 1)) st) isTail) dtb__1154)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_boolSelectModeOf dtb__1152) dtb__1153) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1155) -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1151)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((v_boolSelectInstrs dtb__1155) Vuna_dTarget_dNative_dModel.C_Reg_Rax)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_condBranch st) dtb__1151) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1156) -> (let lElseP = (v_freshLabel st) in (let lElse = (B_dData_dTuple_dOps.v_firstOf lElseP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lElseP) in (let lEndP = (v_freshLabel st1) in (let lEnd = (B_dData_dTuple_dOps.v_firstOf lEndP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf lEndP) in (let thenSt = ((v_withThen st2) dtb__1151) in ((v_nbind ((((v_genExprAt (fuel - 1)) thenSt) isTail) dtb__1152)) (fun (pt : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (((v_withElse (B_dData_dTuple_dOps.v_secondOf pt)) st) dtb__1151)) isTail) dtb__1153)) (fun (pe : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf dtb__1156)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((B_dData_dTuple_dOps.v_secondOf dtb__1156), lElse)), Core.C_List_Nil))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pt)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lEnd)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lElse)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pe)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil))))))) in (let outSt = { (B_dData_dTuple_dOps.v_secondOf pe) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = outSt })))))))))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1151)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let lElseP = (v_freshLabel (B_dData_dTuple_dOps.v_secondOf p)) in (let lElse = (B_dData_dTuple_dOps.v_firstOf lElseP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lElseP) in (let lEndP = (v_freshLabel st1) in (let lEnd = (B_dData_dTuple_dOps.v_firstOf lEndP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf lEndP) in ((v_nbind ((((v_genExprAt (fuel - 1)) st2) isTail) dtb__1152)) (fun (pt : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf pt)) isTail) dtb__1153)) (fun (pe : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", lElse)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pt)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lEnd)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lElse)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pe)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pe) })))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1157, dtb__1158, dtb__1159, dtb__1160) -> (((((v_genCtor (fuel - 1)) st) dtb__1157) dtb__1158) dtb__1160)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1161, dtb__1162, dtb__1163, dtb__1164) -> (((((v_genProj (fuel - 1)) st) dtb__1161) dtb__1162) dtb__1163)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1165, dtb__1166, dtb__1167, dtb__1168) -> (((((v_genRecUpd (fuel - 1)) st) dtb__1165) dtb__1166) dtb__1167)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1169, dtb__1170, dtb__1171, dtb__1172) -> ((((((v_genCase (fuel - 1)) st) isTail) dtb__1169) dtb__1171) dtb__1172)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1173, dtb__1174, dtb__1175) -> ((((v_genApp (fuel - 1)) st) isTail) ir)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1176, dtb__1177) -> (((((v_genRtApp (fuel - 1)) st) isTail) dtb__1176) dtb__1177)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1178) -> (((v_genConcatMany (fuel - 1)) st) dtb__1178)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1179, dtb__1180, dtb__1181, dtb__1182, dtb__1183) -> (((((((v_genNatCase (fuel - 1)) st) isTail) dtb__1179) dtb__1181) dtb__1182) dtb__1183)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1184, dtb__1185, dtb__1186) -> ((((v_genLamValue (fuel - 1)) st) dtb__1184) dtb__1186)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1187) -> (let arity = (v_rtValueArityOf dtb__1187) in (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget dtb__1187) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_unsupported (String.concat "" ["native target: runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText dtb__1187); "` is not supported yet"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1188) -> (if (arity <= 0) then (match (v_scalarConstOf dtb__1187) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1189) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__1189)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if isTail then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_tailCallSlotsInstrs dtb__1188) Core.C_List_Nil); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__1188)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
) else (((((v_genValueClosure st) Vuna_dTarget_dNative_dAbi.v_nativeRuntimeModule) (Vuna_dTarget_dNative_dAbi.v_nativeRtValueLabel (Vuna_dIr_dSym.v_irRtSymText dtb__1187))) arity) dtb__1188))
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1190) -> ((v_genFloatLit st) dtb__1190)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1191, dtb__1192, dtb__1193, dtb__1194, dtb__1195) -> ((((v_genEffThunk (fuel - 1)) st) dtb__1194) dtb__1195)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1196) -> ((((v_genExprAt (fuel - 1)) st) true) dtb__1196)
  | _ -> failwith "DT: impossible branch"
)))
# 2615 "app/Vuna/Target/Native/Module.vuna"
and v_genBoolChain = (fun (fuel : int) (st : t_FGen) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (isAnd : bool) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut4 = args in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__1197, dtb__1198) -> (match dtb__1198 with
  | Core.C_List__x58__x58_ (dtb__1199, dtb__1200) -> (match dtb__1200 with
  | Core.C_List_Nil -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1197)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let lEndP = (v_freshLabel (B_dData_dTuple_dOps.v_secondOf p)) in (let lEnd = (B_dData_dTuple_dOps.v_firstOf lEndP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lEndP) in (let cond = (if isAnd then "je" else "jne") in ((v_nbind (((v_genExpr (fuel - 1)) st1) dtb__1199)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (cond, lEnd)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf q)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))))
  | _ -> (v_internal "`&&`/`||` must have exactly two arguments")
)
  | _ -> (v_internal "`&&`/`||` must have exactly two arguments")
)
  | _ -> (v_internal "`&&`/`||` must have exactly two arguments")
))))
# 2638 "app/Vuna/Target/Native/Module.vuna"
and v_genLamApp = (fun (fuel : int) (st : t_FGen) (isTail : bool) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1201; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1202; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1203 } -> (let st1 = ((((v_bindLamArgs dtb__1203) bs) args) dtb__1202) in ((v_nbind ((((v_genExprAt (fuel - 1)) st1) isTail) (Vuna_dIr_dTailMark.v_stripTail body))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1201) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (st).f_FGen_fgSlots) })))))
  | _ -> failwith "DT: impossible branch"
)))))
# 2669 "app/Vuna/Target/Native/Module.vuna"
and v_genApp = (fun (fuel : int) (st : t_FGen) (isTail : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match (Vuna_dIr_dAnalysis.v_flattenApp ir) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1204; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1205 } -> (match dtb__1204 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1206) -> (((((v_genGlobalCall (fuel - 1)) st) isTail) dtb__1206) dtb__1205)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1207, dtb__1208, dtb__1209) -> (let rbs = (v_runtimeBinders dtb__1207) in (if (if ((B_dData_dList.v_length dtb__1205) > 0) then ((B_dData_dList.v_length rbs) = (B_dData_dList.v_length dtb__1205)) else false) then ((((((v_genLamApp (fuel - 1)) st) isTail) rbs) dtb__1205) dtb__1209) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1210) -> (let nd_uscrut9 = dtb__1210 in (match nd_uscrut9 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1211) -> (match dtb__1211 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrNatSucc -> (let nd_uscrut11 = dtb__1205 in (match nd_uscrut11 with
  | Core.C_List__x58__x58_ (dtb__1212, dtb__1213) -> (match dtb__1213 with
  | Core.C_List_Nil -> ((((v_genNatSuccCall (fuel - 1)) st) isTail) dtb__1212)
  | _ -> (v_internal "Nat Succ must have exactly one argument")
)
  | _ -> (v_internal "Nat Succ must have exactly one argument")
))
  | _ -> (if (v_isEraseSym dtb__1210) then (match dtb__1205 with
  | Core.C_List_Nil -> (v_internal "prim_erase needs an argument")
  | Core.C_List__x58__x58_ (dtb__1214, dtb__1215) -> ((((v_genExprAt (fuel - 1)) st) isTail) ((Vuna_dIr_dSynthetic.v_applyAllIr dtb__1214) dtb__1215))
  | _ -> failwith "DT: impossible branch"
) else (((((v_genRtValueCall (fuel - 1)) st) isTail) dtb__1210) dtb__1205))
)
  | _ -> (if (v_isEraseSym dtb__1210) then (match dtb__1205 with
  | Core.C_List_Nil -> (v_internal "prim_erase needs an argument")
  | Core.C_List__x58__x58_ (dtb__1216, dtb__1217) -> ((((v_genExprAt (fuel - 1)) st) isTail) ((Vuna_dIr_dSynthetic.v_applyAllIr dtb__1216) dtb__1217))
  | _ -> failwith "DT: impossible branch"
) else (((((v_genRtValueCall (fuel - 1)) st) isTail) dtb__1210) dtb__1205))
))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1218) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1219) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1219)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1219) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1220, dtb__1221, dtb__1222, dtb__1223) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1224) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1224)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1224) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1225, dtb__1226, dtb__1227, dtb__1228) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1229) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1229)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1229) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1230, dtb__1231, dtb__1232, dtb__1233) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1234) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1234)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1234) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1235, dtb__1236) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1237) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1237)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1237) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1238, dtb__1239, dtb__1240) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1241) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1241)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1241) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1242) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1243) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1243)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1243) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1244) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1245) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1245)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1245) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1246) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1247) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1247)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1247) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1248) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1249) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1249)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1249) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1250, dtb__1251, dtb__1252) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1253) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1253)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1253) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1254, dtb__1255, dtb__1256) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1257) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1257)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1257) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1258) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1259) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1259)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1259) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1260, dtb__1261, dtb__1262) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1263) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1263)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1263) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1264, dtb__1265, dtb__1266, dtb__1267) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1268) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1268)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1268) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1269, dtb__1270, dtb__1271, dtb__1272, dtb__1273) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1274) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1274)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1274) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1275) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1276) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1276)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1276) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1277, dtb__1278, dtb__1279, dtb__1280, dtb__1281) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1282) -> (if ((B_dData_dList.v_length dtb__1205) = (v_calleeArity dtb__1282)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1204) dtb__1205) dtb__1282) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1204) dtb__1205)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 2837 "app/Vuna/Target/Native/Module.vuna"
and v_genSwitch = (fun (fuel : int) (st : t_FGen) (isTail : bool) (plan : t_SwitchPlan) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let span = (v_maxList ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (plan).f_SwitchPlan_swAlts)) in (let count = (B_dData_dList.v_length (plan).f_SwitchPlan_swAlts) in (let lp = ((v_allocLabels (count + 3)) st) in (let labels = (B_dData_dTuple_dOps.v_firstOf lp) in (let tagLabels = ((v_zipTags ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (plan).f_SwitchPlan_swAlts)) ((B_dData_dList.v_take count) labels)) in (let tableL = ((v_nth count) labels) in (let fbL = ((v_nth (count + 1)) labels) in (let endL = ((v_nth (count + 2)) labels) in ((v_nbind (((v_genExpr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf lp)) (Vuna_dIr_dModel.C_Ir_IrVar ((plan).f_SwitchPlan_swScrut)))) (fun (sp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let scrutInstrs = (B_dData_dTuple_dOps.v_firstOf sp) in (let dispatch = ((B_dData_dList.v_append scrutInstrs) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (span)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("ja", fbL)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_R11, tableL)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (Vuna_dTarget_dNative_dModel.C_Reg_R11, Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IAlign (3)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (tableL)), Core.C_List_Nil))))))))))))) in (let table = ((((v_tableEntries span) tagLabels) fbL) tableL) in ((v_nbind ((((((v_genSwitchArms (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf sp)) isTail) endL) (plan).f_SwitchPlan_swAlts) tagLabels)) (fun (ap : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf ap)) isTail) (plan).f_SwitchPlan_swFallback)) (fun (fp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append dispatch) ((B_dData_dList.v_append table) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf ap)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (fbL)), Core.C_List_Nil))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf fp)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (endL)), Core.C_List_Nil))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf fp) }))))))))))))))))))))))
# 2868 "app/Vuna/Target/Native/Module.vuna"
and v_genSwitchArms = (fun (fuel : int) (st : t_FGen) (isTail : bool) (endL : string) (arms : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (tagLabels : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut6 = arms in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__1283, dtb__1284) -> (match dtb__1283 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1285; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1286 } -> (match ((v_lookupTagLabel dtb__1285) tagLabels) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal "switch arm label missing")
  | B_dData_dMaybe.C_Maybe_Just (dtb__1287) -> ((v_nbind ((((v_genExprAt (fuel - 1)) st) isTail) dtb__1286)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((((v_genSwitchArms (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p)) isTail) endL) dtb__1284) tagLabels)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__1287)), Core.C_List_Nil))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (endL)), Core.C_List_Nil))) (B_dData_dTuple_dOps.v_firstOf q)))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> failwith "DT: impossible branch"
))))
# 3004 "app/Vuna/Target/Native/Module.vuna"
and v_genLamValue = (fun (fuel : int) (st : t_FGen) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if ((B_dData_dList.v_length (v_runtimeBinders bs)) = 0) then (((v_genExpr (fuel - 1)) st) body) else (let rbs = (v_runtimeBinders bs) in (let caps = ((v_captureList (B_dData_dList.v_reverse (st).f_FGen_fgSlots)) body) in (let ncap = (B_dData_dList.v_length caps) in (let arity = (B_dData_dList.v_length rbs) in (let idx = (st).f_FGen_fgNextLabel in (let lamName = (String.concat "" ["vuna_"; (Vuna_dTarget_dNative_dAbi.v_nativeName (st).f_FGen_fgOwner); "_lam"; (string_of_int idx)]) in (let st1 = { st with f_FGen_fgNextLabel = (idx + 1) } in (let lamRoom = (Vuna_dTarget_dNative_dAbi.v_nativeTailRoomBytes ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount arity) (B_dData_dList.v_length v_closureArgRegs))) in (let stBody = { f_FGen_fgDefs = (st1).f_FGen_fgDefs; f_FGen_fgPool = (st1).f_FGen_fgPool; f_FGen_fgFloats = (st1).f_FGen_fgFloats; f_FGen_fgSlots = Core.C_List_Nil; f_FGen_fgSlotCls = Core.C_List_Nil; f_FGen_fgFams = (st1).f_FGen_fgFams; f_FGen_fgNextSlot = 0; f_FGen_fgNextLabel = (st1).f_FGen_fgNextLabel; f_FGen_fgLams = Core.C_List_Nil; f_FGen_fgTailRoom = lamRoom; f_FGen_fgModule = (st1).f_FGen_fgModule; f_FGen_fgOwner = (st1).f_FGen_fgOwner; f_FGen_fgSelfLabel = ""; f_FGen_fgSelfLoop = ""; f_FGen_fgSelfParams = Core.C_List_Nil; f_FGen_fgSelfBinds = Core.C_List_Nil; f_FGen_fgRanges = Core.C_List_Nil; f_FGen_fgStatics = Core.C_List_Nil; f_FGen_fgKnown = ((v_filterKnown caps) (st).f_FGen_fgKnown); f_FGen_fgReenter = (st1).f_FGen_fgReenter; f_FGen_fgDirtySlots = Core.C_List_Nil; f_FGen_fgFloatBinds = Core.C_List_Nil; f_FGen_fgFloatRegs = Core.C_List_Nil; f_FGen_fgFloatSlotRegs = Core.C_List_Nil; f_FGen_fgAllowDirty = false; f_FGen_fgThreaded = (st1).f_FGen_fgThreaded; f_FGen_fgReads = (v_binderRefsOf body); f_FGen_fgObsSites = (st1).f_FGen_fgObsSites; f_FGen_fgOwnerIdx = (st1).f_FGen_fgOwnerIdx } in ((v_nbind ((((v_bindCaptures stBody) (st).f_FGen_fgSlotCls) caps) 0)) (fun (cp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind (((v_bindArgsGo rbs) 1) (B_dData_dTuple_dOps.v_secondOf cp))) (fun (bp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind (((v_genExpr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf bp)) body)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let stF = (B_dData_dTuple_dOps.v_secondOf q) in (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes (stF).f_FGen_fgNextSlot) in (let lamBody = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf cp)) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf bp)) (B_dData_dTuple_dOps.v_firstOf q))) in (let lamPromo = ((Vuna_dTarget_dNative_dRegs.v_promoteLoops (stF).f_FGen_fgSlotCls) (((Vuna_dTarget_dNative_dLive.v_clearDeadSlots (stF).f_FGen_fgReenter) (stF).f_FGen_fgSlotCls) (Vuna_dTarget_dNative_dSelect.v_peephole lamBody))) in (let lamInstrs = ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_cacheSlotLoads (Vuna_dTarget_dNative_dRegs.v_retargetSetccPass (Vuna_dTarget_dNative_dSelect.v_cleanup (lamPromo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpBody)))) (Vuna_dTarget_dNative_dRegs.v_epilogueOf (lamPromo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)) in (let lamFunc = { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = lamName; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = frame; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_prologueOf (lamPromo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)) ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) lamInstrs))) lamInstrs)); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = (st).f_FGen_fgModule } in (let lams = ((B_dData_dList.v_append (st1).f_FGen_fgLams) ((B_dData_dList.v_append (stF).f_FGen_fgLams) (Core.C_List__x58__x58_ (lamFunc, Core.C_List_Nil)))) in (if (ncap = 0) then (let staticLabel = ((v_nativeStaticClosureLabel lamName) arity) in (let st2 = { st1 with f_FGen_fgLams = lams; f_FGen_fgStatics = ((B_dData_dList.v_append (st1).f_FGen_fgStatics) ((B_dData_dList.v_append (stF).f_FGen_fgStatics) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel = staticLabel; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncCode = lamName; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncArity = arity }, Core.C_List_Nil)))) } in (let st3 = { st2 with f_FGen_fgNextLabel = (if ((st2).f_FGen_fgNextLabel > (stF).f_FGen_fgNextLabel) then (st2).f_FGen_fgNextLabel else (stF).f_FGen_fgNextLabel) } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, staticLabel)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))) else (let stAlloc = { st1 with f_FGen_fgNextLabel = (if ((st1).f_FGen_fgNextLabel > (stF).f_FGen_fgNextLabel) then (st1).f_FGen_fgNextLabel else (stF).f_FGen_fgNextLabel) } in (match ((v_genAlloc stAlloc) (2 + ncap)) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1288; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1289; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1290 } -> (let bodyIns = ((B_dData_dList.v_append dtb__1288) ((B_dData_dList.v_append ((v_storeCloCode dtb__1289) lamName)) ((B_dData_dList.v_append ((v_storeCloArity dtb__1289) arity)) ((B_dData_dList.v_append (((v_storeCapsAt dtb__1289) 0) caps)) (v_getLocal dtb__1289))))) in (let st3 = { dtb__1290 with f_FGen_fgLams = lams; f_FGen_fgStatics = ((B_dData_dList.v_append (dtb__1290).f_FGen_fgStatics) (stF).f_FGen_fgStatics) } in (let st4 = { st3 with f_FGen_fgNextLabel = (if ((st3).f_FGen_fgNextLabel > (stF).f_FGen_fgNextLabel) then (st3).f_FGen_fgNextLabel else (stF).f_FGen_fgNextLabel) } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = bodyIns; B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))))))))))))))
# 3192 "app/Vuna/Target/Native/Module.vuna"
and v_genCtor = (fun (fuel : int) (st : t_FGen) (family : string) (ctor : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if (if (family = Vuna_dIr_dModel.v_irEffTypeName) then (ctor = Vuna_dIr_dModel.v_irEffMkCtor) else false) then (let nd_uscrut5 = args in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__1291, dtb__1292) -> (match dtb__1292 with
  | Core.C_List_Nil -> (((v_genExpr (fuel - 1)) st) dtb__1291)
  | _ -> (v_internal "Eff thunk must have exactly one argument")
)
  | _ -> (v_internal "Eff thunk must have exactly one argument")
)) else (if (((v_zeroFieldTagZero st) family) ctor) then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dRuntime.v_zeroCtorLabel)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (let nd_uscrut5 = ((Vuna_dIr_dFamilyShape.v_irDeclOf family) (st).f_FGen_fgFams) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1293) -> (match dtb__1293 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__1294, dtb__1295, dtb__1296, dtb__1297) -> (((((v_genRecord fuel) st) family) dtb__1296) args)
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__1298, dtb__1299, dtb__1300) -> (((((v_genCtorGo fuel) st) dtb__1300) ctor) args)
  | _ -> (v_internal (String.concat "" ["constructor `"; ctor; "` has no runtime family: "; family]))
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown data family in native codegen: " ^ family))
  | _ -> failwith "DT: impossible branch"
))))))
# 3211 "app/Vuna/Target/Native/Module.vuna"
and v_genCtorGo = (fun (fuel : int) (st : t_FGen) (ctors : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (ctor : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ((Vuna_dIr_dFamilyShape.v_irCtorTagIn ctors) ctor) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown constructor in native codegen: " ^ ctor))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1301) -> (match ((Vuna_dIr_dFamilyShape.v_irCtorArityIn ctors) ctor) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown constructor in native codegen: " ^ ctor))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1302) -> (if ((v_listLengthI args) <> dtb__1302) then (v_internal (String.concat "" ["constructor `"; ctor; "` applied to the wrong number of arguments"])) else ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (((v_genCtorFinish dtb__1302) dtb__1301) p))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 3236 "app/Vuna/Target/Native/Module.vuna"
and v_genRecord = (fun (fuel : int) (st : t_FGen) (family : string) (flds : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if ((v_listLengthI args) <> (v_listLengthI flds)) then (v_internal (String.concat "" ["record `"; family; "` constructed with the wrong number of fields"])) else ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> ((v_genRecordFinish p) flds))))))
# 3253 "app/Vuna/Target/Native/Module.vuna"
and v_genProj = (fun (fuel : int) (st : t_FGen) (base : Vuna_dIr_dModel.t_Ir) (family : string) (field : string) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut5 = ((Vuna_dIr_dFamilyShape.v_irDeclOf family) (st).f_FGen_fgFams) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1303) -> (match dtb__1303 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__1304, dtb__1305, dtb__1306, dtb__1307) -> (match ((Vuna_dIr_dFamilyShape.v_irRecordPosOf dtb__1306) field) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal (String.concat "" ["unknown record field in native codegen: `"; family; "."; field; "`"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1308) -> ((v_nbind (((v_genExpr (fuel - 1)) st) base)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_genProjFinish p) dtb__1308)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (v_internal (String.concat "" ["family `"; family; "` is not a record"]))
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown record family in native codegen: " ^ family))
  | _ -> failwith "DT: impossible branch"
))))
# 3275 "app/Vuna/Target/Native/Module.vuna"
and v_genRecUpd = (fun (fuel : int) (st : t_FGen) (base : Vuna_dIr_dModel.t_Ir) (family : string) (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut5 = ((Vuna_dIr_dFamilyShape.v_irDeclOf family) (st).f_FGen_fgFams) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1309) -> (match dtb__1309 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__1310, dtb__1311, dtb__1312, dtb__1313) -> ((v_nbind (((v_genExpr (fuel - 1)) st) base)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (((((v_genRecUpdStart fuel) (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_secondOf p)) dtb__1312) fields)))
  | _ -> (v_internal (String.concat "" ["family `"; family; "` is not a record"]))
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown record family in native codegen: " ^ family))
  | _ -> failwith "DT: impossible branch"
))))
# 3285 "app/Vuna/Target/Native/Module.vuna"
and v_genRecUpdStart = (fun (fuel : int) (baseInstrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (st : t_FGen) (flds : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let baseP = (v_freshSlot st) in (let baseSlot = (B_dData_dTuple_dOps.v_firstOf baseP) in (match ((v_genAlloc (B_dData_dTuple_dOps.v_secondOf baseP)) (v_listLengthI flds)) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1314; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1315; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1316 } -> ((v_nbind (((((((v_genUpdFields (fuel - 1)) dtb__1316) baseSlot) dtb__1315) 0) flds) fields)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ (baseInstrs, (Core.C_List__x58__x58_ ((v_setLocal baseSlot), (Core.C_List__x58__x58_ (dtb__1314, (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), (Core.C_List__x58__x58_ ((v_getLocal dtb__1315), Core.C_List_Nil))))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3296 "app/Vuna/Target/Native/Module.vuna"
and v_genUpdFields = (fun (fuel : int) (st : t_FGen) (baseSlot : int) (obj : int) (idx : int) (flds : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut7 = flds in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__1317, dtb__1318) -> (match dtb__1317 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1319; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1320 } -> (match ((v_lookupFieldIr dtb__1320) fields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1321) -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1321)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let valP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let val_ = (B_dData_dTuple_dOps.v_firstOf valP) in ((v_nbind (((((((v_genUpdFields (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf valP)) baseSlot) obj) (idx + 1)) dtb__1318) fields)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_setLocal val_), (Core.C_List__x58__x58_ ((((v_setObjFromSlot obj) (8 * idx)) val_), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let srcP = (v_freshSlot st) in (let src = (B_dData_dTuple_dOps.v_firstOf srcP) in ((v_nbind (((((((v_genUpdFields (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf srcP)) baseSlot) obj) (idx + 1)) dtb__1318) fields)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ (((v_getObjField baseSlot) (8 * idx)), (Core.C_List__x58__x58_ ((v_setLocal src), (Core.C_List__x58__x58_ ((((v_setObjFromSlot obj) (8 * idx)) src), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> failwith "DT: impossible branch"
))))
# 3328 "app/Vuna/Target/Native/Module.vuna"
and v_genCase = (fun (fuel : int) (st : t_FGen) (isTail : bool) (caseTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (scrut : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind (((v_genExpr (fuel - 1)) st) scrut)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let scP = ((v_freshSlotCls ((v_clsOfTy st) caseTy)) (B_dData_dTuple_dOps.v_secondOf p)) in (let sc = (B_dData_dTuple_dOps.v_firstOf scP) in ((v_nbind ((((((v_genCaseAlts (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf scP)) isTail) caseTy) sc) alts)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_setLocal sc), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))))
# 3341 "app/Vuna/Target/Native/Module.vuna"
and v_genCaseAlts = (fun (fuel : int) (st : t_FGen) (isTail : bool) (caseTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (sc : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ((v_caseFamilyOf caseTy) alts) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genDefault fuel) st) isTail) sc) alts)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1322) -> (let nd_uscrut8 = ((Vuna_dIr_dFamilyShape.v_irDeclOf dtb__1322) (st).f_FGen_fgFams) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1323) -> (match dtb__1323 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__1324, dtb__1325, dtb__1326, dtb__1327) -> (((((v_genRecordAlts fuel) st) isTail) sc) alts)
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__1328, dtb__1329, dtb__1330) -> ((((((v_genVariantAlts fuel) st) isTail) sc) dtb__1330) alts)
  | _ -> (v_internal "case on an unboxed family is not supported yet")
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown data family in native codegen: " ^ dtb__1322))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 3376 "app/Vuna/Target/Native/Module.vuna"
and v_genDefault = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match (v_findCatchAll alts) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_trapImpossible; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1331) -> (((((v_genArm fuel) st) isTail) sc) dtb__1331)
  | _ -> failwith "DT: impossible branch"
)))
# 3385 "app/Vuna/Target/Native/Module.vuna"
and v_genArm = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut5 = (v_runtimeBinders (Vuna_dIr_dModel.v_irAltBindersOf alt)) in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__1332, dtb__1333) -> (match dtb__1333 with
  | Core.C_List_Nil -> (let slotP = (v_freshSlot st) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in ((v_nbind ((((v_genExprAt (fuel - 1)) ((((v_pushBinderCls dtb__1332) slot) ((v_slotClsAt sc) (st).f_FGen_fgSlotCls)) (B_dData_dTuple_dOps.v_secondOf slotP))) isTail) (Vuna_dIr_dModel.v_irAltBodyOf alt))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((v_getLocal sc), (Core.C_List__x58__x58_ ((v_setLocal slot), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (st).f_FGen_fgSlots) }))))))
  | _ -> (v_internal "case arm has more than one runtime binder")
)
  | Core.C_List_Nil -> ((((v_genExprAt (fuel - 1)) st) isTail) (Vuna_dIr_dModel.v_irAltBodyOf alt))
  | _ -> failwith "DT: impossible branch"
))))
# 3402 "app/Vuna/Target/Native/Module.vuna"
and v_genVariantAlts = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (ctors : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (let tagP = ((v_freshSlotCls Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar) st) in (let tagSlot = (B_dData_dTuple_dOps.v_firstOf tagP) in (let setup = ((B_dData_dList.v_append (v_getLocal sc)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), Core.C_List_Nil))))) (v_storeSlot tagSlot))) in ((v_nbind ((((((((v_genVariantAltsGo fuel) (B_dData_dTuple_dOps.v_secondOf tagP)) isTail) sc) tagSlot) ctors) alts) alts)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append setup) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))
# 3417 "app/Vuna/Target/Native/Module.vuna"
and v_genVariantAltsGo = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (tagSlot : int) (ctors : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) (all : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match alts with
  | Core.C_List_Nil -> (((((v_genDefault (fuel - 1)) st) isTail) sc) all)
  | Core.C_List__x58__x58_ (dtb__1334, dtb__1335) -> (let nd_uscrut11 = (Vuna_dIr_dModel.v_irAltCtorOf dtb__1334) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1336) -> (match dtb__1336 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1337; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1338 } -> (match ((Vuna_dIr_dFamilyShape.v_irCtorTagIn ctors) dtb__1338) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown constructor in native codegen: " ^ dtb__1338))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1339) -> (let lNextP = (v_freshLabel st) in (let lNext = (B_dData_dTuple_dOps.v_firstOf lNextP) in (let lEndP = (v_freshLabel (B_dData_dTuple_dOps.v_secondOf lNextP)) in (let lEnd = (B_dData_dTuple_dOps.v_firstOf lEndP) in ((v_nbind (((((v_genVariantArm (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf lEndP)) isTail) sc) dtb__1334)) (fun (a : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((((((v_genVariantAltsGo (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf a)) isTail) sc) tagSlot) ctors) dtb__1335) all)) (fun (r : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff tagSlot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__1339)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", lNext)), Core.C_List_Nil)))), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf a), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lEnd)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lNext)), Core.C_List_Nil)))), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf r), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil)), Core.C_List_Nil))))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf r) }))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_genVariantAltsGo (fuel - 1)) st) isTail) sc) tagSlot) ctors) dtb__1335) all)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 3439 "app/Vuna/Target/Native/Module.vuna"
and v_genVariantArm = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind ((((v_bindFields st) sc) 1) (v_runtimeBinders (Vuna_dIr_dModel.v_irAltBindersOf alt)))) (fun (bp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf bp)) isTail) (Vuna_dIr_dModel.v_irAltBodyOf alt))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf bp)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (st).f_FGen_fgSlots) }))))))))
# 3459 "app/Vuna/Target/Native/Module.vuna"
and v_genRecordAlts = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match alts with
  | Core.C_List_Nil -> (((((v_genDefault (fuel - 1)) st) isTail) sc) Core.C_List_Nil)
  | Core.C_List__x58__x58_ (dtb__1340, dtb__1341) -> (match (Vuna_dIr_dModel.v_irAltCtorOf dtb__1340) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genDefault (fuel - 1)) st) isTail) sc) alts)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1342) -> ((v_nbind ((((v_bindFields st) sc) 0) (v_runtimeBinders (Vuna_dIr_dModel.v_irAltBindersOf dtb__1340)))) (fun (bp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf bp)) isTail) (Vuna_dIr_dModel.v_irAltBodyOf dtb__1340))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf bp)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (st).f_FGen_fgSlots) }))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 3471 "app/Vuna/Target/Native/Module.vuna"
and v_genNatArm = (fun (mc0 : int) (mc1 : t_FGen) (mc2 : bool) (mc3 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (mc4 : string) (mc5 : int) (mc6 : int B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1343) -> (if (mc0 <= 0) then (v_internal "native codegen fuel exhausted") else (let bs = (v_runtimeBinders (Vuna_dIr_dModel.v_irAltBindersOf dtb__1343)) in (let nd_uscrut10 = bs in (match nd_uscrut10 with
  | Core.C_List__x58__x58_ (dtb__1344, dtb__1345) -> (match dtb__1345 with
  | Core.C_List_Nil -> (if (mc4 = "none") then (v_internal "Nat case arm has a binder but no runtime binding") else (let slotP = (match mc6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1346) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1346; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_freshSlot mc1)
  | _ -> failwith "DT: impossible branch"
) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf slotP) in (let bindInstrs = (if (mc4 = "pred") then ((B_dData_dList.v_append (v_loadSlot mc5)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBin ("sub", (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil))) else (v_loadSlot mc5)) in ((v_nbind ((((v_genExprAt (mc0 - 1)) ((((v_pushBinderCls dtb__1344) slot) Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar) st1)) mc2) (Vuna_dIr_dModel.v_irAltBodyOf dtb__1343))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append bindInstrs) ((B_dData_dList.v_append (v_storeSlot slot)) (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (mc1).f_FGen_fgSlots) })))))))))
  | _ -> (v_internal "Nat case arm has more than one runtime binder")
)
  | Core.C_List_Nil -> ((((v_genExprAt (mc0 - 1)) mc1) mc2) (Vuna_dIr_dModel.v_irAltBodyOf dtb__1343))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
# 3532 "app/Vuna/Target/Native/Module.vuna"
and v_genNatCase = (fun (fuel : int) (st : t_FGen) (isTail : bool) (scrut : Vuna_dIr_dModel.t_Ir) (zero : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (succ : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (catch : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ((v_natScrutSlot st) scrut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1347) -> ((((((((((v_genNatCaseAt (fuel - 1)) st) isTail) Core.C_List_Nil) dtb__1347) ((v_natPredSlot st) scrut)) scrut) zero) succ) catch)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genExpr (fuel - 1)) st) scrut)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let slotP = ((v_freshSlotCls Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar) (B_dData_dTuple_dOps.v_secondOf p)) in (let slotSc = (B_dData_dTuple_dOps.v_firstOf slotP) in ((((((((((v_genNatCaseAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf slotP)) isTail) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (v_storeSlot slotSc))) slotSc) B_dData_dMaybe.C_Maybe_Nothing) scrut) zero) succ) catch)))))
  | _ -> failwith "DT: impossible branch"
)))
# 3548 "app/Vuna/Target/Native/Module.vuna"
and v_genNatCaseAt = (fun (fuel : int) (st : t_FGen) (isTail : bool) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (slotSc : int) (reuseSucc : int B_dData_dMaybe.t_Maybe) (scrut : Vuna_dIr_dModel.t_Ir) (zero : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (succ : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (catch : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let lzP = (v_freshLabel st) in (let lz = (B_dData_dTuple_dOps.v_firstOf lzP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lzP) in (let lendP = (v_freshLabel st1) in (let lend = (B_dData_dTuple_dOps.v_firstOf lendP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf lendP) in (let zeroAlt = (match zero with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1351) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1351))
  | B_dData_dMaybe.C_Maybe_Nothing -> catch
  | _ -> failwith "DT: impossible branch"
) in (let zeroMode = (match zero with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1350) -> "none"
  | B_dData_dMaybe.C_Maybe_Nothing -> "sc"
  | _ -> failwith "DT: impossible branch"
) in (let succAlt = (match succ with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1349) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1349))
  | B_dData_dMaybe.C_Maybe_Nothing -> catch
  | _ -> failwith "DT: impossible branch"
) in (let succMode = (match succ with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1348) -> "pred"
  | B_dData_dMaybe.C_Maybe_Nothing -> "sc"
  | _ -> failwith "DT: impossible branch"
) in (let zeroSt = ((v_withNatZero st2) scrut) in (let succSt = ((v_withNatSucc st2) scrut) in (if (Core.v_not ((v_hasNatBranch zero) catch)) then (v_internal "Nat case has no zero/catch branch") else (if (Core.v_not ((v_hasNatBranch succ) catch)) then (v_internal "Nat case has no succ/catch branch") else ((v_nbind (((((((v_genNatArm (fuel - 1)) zeroSt) isTail) zeroAlt) zeroMode) slotSc) B_dData_dMaybe.C_Maybe_Nothing)) (fun (z : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let succBase = { (B_dData_dTuple_dOps.v_secondOf z) with f_FGen_fgRanges = (succSt).f_FGen_fgRanges } in ((v_nbind (((((((v_genNatArm (fuel - 1)) succBase) isTail) succAlt) succMode) slotSc) reuseSucc)) (fun (s : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append pre) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slotSc))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", lz)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf s)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lend)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lz)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf z)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lend)), Core.C_List_Nil))))))) in (let outSt = { (B_dData_dTuple_dOps.v_secondOf s) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = outSt })))))))))))))))))))))))))

# 3599 "app/Vuna/Target/Native/Module.vuna"
let v_bindArgs = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (st : t_FGen) -> (((v_bindArgsGo bs) 0) st))

# 3651 "app/Vuna/Target/Native/Module.vuna"
let rec v_resolveAliasIn = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (((v_resolveAliasStep (fuel - 1)) defs) ir)))
# 3654 "app/Vuna/Target/Native/Module.vuna"
and v_resolveAliasStep = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1352, dtb__1353, dtb__1354, dtb__1355, dtb__1356) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1352, dtb__1353, dtb__1354, dtb__1355, (((v_resolveAliasIn mc0) mc1) dtb__1356)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1357) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map ((v_resolveAliasIn mc0) mc1)) dtb__1357)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1358, dtb__1359, dtb__1360, dtb__1361, dtb__1362) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_resolveAliasIn mc0) mc1) dtb__1358), dtb__1359, (((v_resolveAltM mc0) mc1) dtb__1360), (((v_resolveAltM mc0) mc1) dtb__1361), (((v_resolveAltM mc0) mc1) dtb__1362)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1363, dtb__1364, dtb__1365, dtb__1366) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__1363, dtb__1364, (((v_resolveAliasIn mc0) mc1) dtb__1365), ((B_dData_dList.v_map ((v_resolveAlt mc0) mc1)) dtb__1366)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1367, dtb__1368, dtb__1369) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_resolveAliasIn mc0) mc1) dtb__1367), (((v_resolveAliasIn mc0) mc1) dtb__1368), (((v_resolveAliasIn mc0) mc1) dtb__1369)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1370) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_resolveAliasIn mc0) mc1) dtb__1370)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1371, dtb__1372, dtb__1373) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__1371, dtb__1372, (((v_resolveAliasIn mc0) mc1) dtb__1373)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1374, dtb__1375, dtb__1376) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1374, (((v_resolveAliasIn mc0) mc1) dtb__1375), (((v_resolveAliasIn mc0) mc1) dtb__1376)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1377, dtb__1378, dtb__1379) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__1377, dtb__1378, (((v_resolveAliasIn mc0) mc1) dtb__1379)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1380, dtb__1381) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1380, ((B_dData_dList.v_map ((v_resolveAliasIn mc0) mc1)) dtb__1381)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1382, dtb__1383, dtb__1384, dtb__1385) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_resolveAliasIn mc0) mc1) dtb__1382), dtb__1383, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_resolveAliasIn mc0) mc1) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__1384), dtb__1385))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1386, dtb__1387, dtb__1388, dtb__1389) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_resolveAliasIn mc0) mc1) dtb__1386), dtb__1387, dtb__1388, dtb__1389))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1390, dtb__1391, dtb__1392, dtb__1393) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1390, dtb__1391, dtb__1392, ((B_dData_dList.v_map ((v_resolveAliasIn mc0) mc1)) dtb__1393)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1394, dtb__1395, dtb__1396) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp mc2) in (let head = (((v_resolveAliasIn mc0) mc1) (B_dData_dTuple_dOps.v_firstOf p)) in (let args = ((B_dData_dList.v_map ((v_resolveAliasIn mc0) mc1)) (B_dData_dTuple_dOps.v_secondOf p)) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1397) -> (let nd_uscrut10 = (((Vuna_dIr_dAlias.v_irAliasTargetOf 8) mc1) dtb__1397) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1398) -> (match dtb__1398 with
  | Vuna_dIr_dAlias.C_IrRtAlias_IrAliasRt (dtb__1399) -> (if ((B_dData_dList.v_length args) = (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText dtb__1399))) then (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1399, args)) else ((Vuna_dIr_dSynthetic.v_applyAllIr head) args))
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr head) args)
)
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr head) args)
))
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr head) args)
))))
  | _ -> mc2
))
# 3702 "app/Vuna/Target/Native/Module.vuna"
and v_resolveAlt = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_resolveAliasIn (fuel - 1)) defs) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 3706 "app/Vuna/Target/Native/Module.vuna"
and v_resolveAltM = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1400) -> (B_dData_dMaybe.C_Maybe_Just ((((v_resolveAlt mc0) mc1) dtb__1400)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3647 "app/Vuna/Target/Native/Module.vuna"
let v_resolveDefAliases = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1401, dtb__1402, dtb__1403, dtb__1404, dtb__1405, dtb__1406, dtb__1407, dtb__1408) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1401, dtb__1402, dtb__1403, dtb__1404, (((v_resolveAliasIn (64 + (4 * (Vuna_dIr_dModel.v_irSize dtb__1405)))) mc0) dtb__1405), dtb__1406, dtb__1407, dtb__1408))
  | _ -> failwith "DT: impossible branch"
))

# 3643 "app/Vuna/Target/Native/Module.vuna"
let v_resolveAliasDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_map (v_resolveDefAliases defs)) defs))

# 3725 "app/Vuna/Target/Native/Module.vuna"
let rec v_selfTailFuel = (fun (fuel : int) (name : string) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (match (Vuna_dIr_dTailMark.v_stripTail ir) with
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1409, dtb__1410, dtb__1411) -> (((v_selfTailFuel (fuel - 1)) name) dtb__1411)
  | dtb__1412 -> (let nd_uscrut4 = (Vuna_dIr_dAnalysis.v_flattenApp dtb__1412) in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1413; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1414 } -> (match dtb__1413 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1415) -> (dtb__1415 = name)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
)))

# 3722 "app/Vuna/Target/Native/Module.vuna"
let v_selfTailOf = (fun (name : string) (ir : Vuna_dIr_dModel.t_Ir) -> (((v_selfTailFuel ((Vuna_dIr_dModel.v_irSize ir) + 1)) name) ir))

# 3737 "app/Vuna/Target/Native/Module.vuna"
let v_loopRotateOf = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1416, dtb__1417, dtb__1418) -> (if (if ((v_selfTailOf mc0) dtb__1418) then (Core.v_not ((v_selfTailOf mc0) dtb__1417)) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_LoopRot_lrCond = dtb__1416; f_LoopRot_lrBody = dtb__1418; f_LoopRot_lrExit = dtb__1417; f_LoopRot_lrBodyIsElse = true })) else (if (if ((v_selfTailOf mc0) dtb__1417) then (Core.v_not ((v_selfTailOf mc0) dtb__1418)) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_LoopRot_lrCond = dtb__1416; f_LoopRot_lrBody = dtb__1417; f_LoopRot_lrExit = dtb__1418; f_LoopRot_lrBodyIsElse = false })) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3744 "app/Vuna/Target/Native/Module.vuna"
let rec v_dropLastSelfJump = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1419, dtb__1420) -> (match dtb__1420 with
  | Core.C_List_Nil -> (match dtb__1419 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__1421) -> (if (dtb__1421 = mc0) then (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> (match ((v_dropLastSelfJump mc0) dtb__1420) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1422) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__1419, dtb__1422))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3759 "app/Vuna/Target/Native/Module.vuna"
let v_loopAlignLimit = 16

# 3762 "app/Vuna/Target/Native/Module.vuna"
let v_alignSmallLoop = (fun (body : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if ((B_dData_dList.v_length body) <= v_loopAlignLimit) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IAlign (4)), Core.C_List_Nil)) else Core.C_List_Nil))

# 3765 "app/Vuna/Target/Native/Module.vuna"
let v_genLoopBody = (fun (fuel : int) (st : t_FGen) (inner : Vuna_dIr_dModel.t_Ir) (name : string) (loopLabel : string) -> (match ((v_loopRotateOf name) inner) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_genExpr fuel) st) inner)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1423) -> (match ((v_condBranch st) (dtb__1423).f_LoopRot_lrCond) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_genExpr fuel) st) inner)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1424) -> (let lbP = (v_freshLabel st) in (let lb = (B_dData_dTuple_dOps.v_firstOf lbP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lbP) in (let lcP = (v_freshLabel st1) in (let lc = (B_dData_dTuple_dOps.v_firstOf lcP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf lcP) in (let bodySt = (if (dtb__1423).f_LoopRot_lrBodyIsElse then (((v_withElse st2) st) (dtb__1423).f_LoopRot_lrCond) else ((v_withThen st2) (dtb__1423).f_LoopRot_lrCond)) in ((v_nbind ((((v_genExprAt (fuel - 1)) bodySt) true) (dtb__1423).f_LoopRot_lrBody)) (fun (pb : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let bodyInstrs = (match ((v_dropLastSelfJump loopLabel) (B_dData_dTuple_dOps.v_firstOf pb)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1425) -> dtb__1425
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dTuple_dOps.v_firstOf pb)
  | _ -> failwith "DT: impossible branch"
) in (let exitBase = { (B_dData_dTuple_dOps.v_secondOf pb) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (let exitSt = (if (dtb__1423).f_LoopRot_lrBodyIsElse then ((v_withThen exitBase) (dtb__1423).f_LoopRot_lrCond) else (((v_withElse exitBase) st) (dtb__1423).f_LoopRot_lrCond)) in ((v_nbind ((((v_genExprAt (fuel - 1)) exitSt) true) (dtb__1423).f_LoopRot_lrExit)) (fun (pe : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lc)), Core.C_List_Nil))) ((B_dData_dList.v_append (v_alignSmallLoop bodyInstrs)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lb)), Core.C_List_Nil))) ((B_dData_dList.v_append bodyInstrs) ((B_dData_dList.v_append (if (st).f_FGen_fgThreaded then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lc)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "safepoint"))), Core.C_List_Nil)))) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lc)), Core.C_List_Nil)))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf dtb__1424)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((B_dData_dTuple_dOps.v_secondOf dtb__1424), lb)), Core.C_List_Nil))) (B_dData_dTuple_dOps.v_firstOf pe)))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = { (B_dData_dTuple_dOps.v_secondOf pe) with f_FGen_fgRanges = (st).f_FGen_fgRanges } })))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 3800 "app/Vuna/Target/Native/Module.vuna"
let v_defUsesThread = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1426) -> (((B_dData_dList.v_foldl (fun (a : bool) (p : (Vuna_dIr_dSym.t_IrRtSym, int B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (if a then true else ((B_dData_dList.v_memName (Vuna_dIr_dSym.v_irRtSymText (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) Vuna_dIr_dRuntimeContract.v_irRtThreadNames)))) false) (Vuna_dIr_dRuntimeContract.v_irSymbolsOf dtb__1426))
  | _ -> failwith "DT: impossible branch"
))

# 3807 "app/Vuna/Target/Native/Module.vuna"
let v_defsUseThread = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((B_dData_dList.v_foldl (fun (a : bool) (d : Vuna_dIr_dModel.t_IrDef) -> (if a then true else (v_defUsesThread d)))) false) defs))

# 3810 "app/Vuna/Target/Native/Module.vuna"
let rec v_idxOfName = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1427, dtb__1428) -> (if (mc0 = dtb__1427) then 0 else (1 + ((v_idxOfName mc0) dtb__1428)))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 3816 "app/Vuna/Target/Native/Module.vuna"
let v_genDefFunc = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : string Core.t_List) (mc4 : string Core.t_List) (mc5 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc6 : int) (mc7 : bool) (mc8 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mc9 : bool) (mc10 : Vuna_dIr_dModel.t_IrDef) -> (match mc10 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1429, dtb__1430, dtb__1431, dtb__1432, dtb__1433, dtb__1434, dtb__1435, dtb__1436) -> (let ownerIdx = ((v_idxOfName dtb__1429) ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) mc0)) in (let room = (Vuna_dTarget_dNative_dAbi.v_nativeTailRoomBytes ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount dtb__1430) Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs)) in (let modPath = (v_modulePathOf dtb__1429) in (let pool = ((v_modulePoolOf (v_moduleKeyOf dtb__1429)) mc1) in (let fpool = ((v_modulePoolOf (v_moduleKeyOf dtb__1429)) mc2) in (let st0 = { f_FGen_fgDefs = mc0; f_FGen_fgPool = pool; f_FGen_fgFloats = fpool; f_FGen_fgSlots = Core.C_List_Nil; f_FGen_fgSlotCls = Core.C_List_Nil; f_FGen_fgFams = mc5; f_FGen_fgNextSlot = 0; f_FGen_fgNextLabel = mc6; f_FGen_fgLams = Core.C_List_Nil; f_FGen_fgTailRoom = room; f_FGen_fgModule = modPath; f_FGen_fgOwner = dtb__1429; f_FGen_fgSelfLabel = ""; f_FGen_fgSelfLoop = ""; f_FGen_fgSelfParams = Core.C_List_Nil; f_FGen_fgSelfBinds = Core.C_List_Nil; f_FGen_fgRanges = mc8; f_FGen_fgStatics = Core.C_List_Nil; f_FGen_fgKnown = Core.C_List_Nil; f_FGen_fgReenter = ((v_memStr dtb__1429) mc3); f_FGen_fgDirtySlots = Core.C_List_Nil; f_FGen_fgFloatBinds = Core.C_List_Nil; f_FGen_fgFloatRegs = Core.C_List_Nil; f_FGen_fgFloatSlotRegs = Core.C_List_Nil; f_FGen_fgAllowDirty = false; f_FGen_fgThreaded = mc7; f_FGen_fgReads = (v_binderRefsOf dtb__1433); f_FGen_fgObsSites = mc9; f_FGen_fgOwnerIdx = ownerIdx } in (if (dtb__1430 = 0) then ((v_nbind (((v_genExpr (v_nativeFuelOfBody dtb__1433)) st0) dtb__1433)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes (st1).f_FGen_fgNextSlot) in (let promo = ((Vuna_dTarget_dNative_dRegs.v_promoteLoops (st1).f_FGen_fgSlotCls) (((Vuna_dTarget_dNative_dLive.v_clearDeadSlots (st1).f_FGen_fgReenter) (st1).f_FGen_fgSlotCls) (Vuna_dTarget_dNative_dSelect.v_peephole (B_dData_dTuple_dOps.v_firstOf p)))) in (let raw = (Vuna_dTarget_dNative_dRegs.v_cacheSlotLoads (Vuna_dTarget_dNative_dRegs.v_retargetSetccPass (Vuna_dTarget_dNative_dRegs.v_foldSlotRoundTrips (Vuna_dTarget_dNative_dRegs.v_hoistLoopConsts (Vuna_dTarget_dNative_dSelect.v_cleanup (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpBody))))) in (let instrs = (Vuna_dTarget_dNative_dRegs.v_optimizeDispatch (Vuna_dTarget_dNative_dSelect.v_cleanup ((B_dData_dList.v_append raw) (Vuna_dTarget_dNative_dRegs.v_epilogueOf (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)))) in (let frameless = (if (if ((st1).f_FGen_fgNextSlot = 0) then ((v_listLengthI (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved) = 0) else false) then (Core.v_not (v_hasCallInstr (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpBody)) else false) in (let cleanBody = (Vuna_dTarget_dNative_dRegs.v_optimizeDispatch (Vuna_dTarget_dNative_dSelect.v_cleanup raw)) in (let holes = (if (if ((v_memStr dtb__1429) mc4) then ((Vuna_dTarget_dNative_dLive.v_frameReused (st1).f_FGen_fgReenter) instrs) else false) then ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) instrs) else Core.C_List_Nil) in (let ownerSet = (if mc9 then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (ownerIdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_allocOwnerLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) else Core.C_List_Nil) in (let mainBody = (if frameless then ((B_dData_dList.v_append ownerSet) (if (v_lastIsTerminal cleanBody) then cleanBody else ((B_dData_dList.v_append cleanBody) (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, Core.C_List_Nil))))) else ((B_dData_dList.v_append ownerSet) ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_prologueOf (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)) ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) holes)) instrs)))) in (let mainF = { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1429); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = (if frameless then 0 else frame); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = mainBody; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = modPath } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append (st1).f_FGen_fgLams) (Core.C_List__x58__x58_ (mainF, Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u1 = (st1).f_FGen_fgNextLabel; B_dData_dTuple.f_Tuple3_t3_u2 = (st1).f_FGen_fgStatics }))))))))))))))) else (match dtb__1433 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1437, dtb__1438, dtb__1439) -> (let rbs = (v_runtimeBinders dtb__1437) in (let stB0 = { st0 with f_FGen_fgFloatBinds = ((B_dData_dList.v_concatMap (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if ((v_isFloatParamBinder st0) b) then (Core.C_List__x58__x58_ ((v_binderIdOf b), Core.C_List_Nil)) else Core.C_List_Nil))) rbs); f_FGen_fgFloatRegs = ((v_floatParamRegs st0) rbs) } in (if ((B_dData_dList.v_length rbs) <> dtb__1430) then (v_internal ("function body lambda arity mismatch: " ^ dtb__1429)) else ((v_nbind ((v_bindArgs rbs) stB0)) (fun (bp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let stB = (B_dData_dTuple_dOps.v_secondOf bp) in (let loopP = (v_freshLabel stB) in (let loopLabel = (B_dData_dTuple_dOps.v_firstOf loopP) in (let stLoop = { (B_dData_dTuple_dOps.v_secondOf loopP) with f_FGen_fgSelfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1429); f_FGen_fgSelfLoop = loopLabel; f_FGen_fgSelfParams = ((v_slotsOfBinders rbs) (stB).f_FGen_fgSlots); f_FGen_fgSelfBinds = rbs; f_FGen_fgDirtySlots = ((v_slotsOfBinders ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if ((v_memInt (v_binderIdOf b)) (((Vuna_dTarget_dNative_dDirty.v_dirtyParamIds dtb__1429) rbs) dtb__1439)) then (Core.v_not ((v_isFloatBindBinder stB) b)) else false))) rbs)) (stB).f_FGen_fgSlots) } in ((v_nbind (((((v_genLoopBody (v_nativeFuelOfBody dtb__1439)) stLoop) dtb__1439) dtb__1429) loopLabel)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let st1 = (B_dData_dTuple_dOps.v_secondOf q) in (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes (st1).f_FGen_fgNextSlot) in (let body0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf bp)) ((B_dData_dList.v_append (v_alignSmallLoop (B_dData_dTuple_dOps.v_firstOf q))) ((B_dData_dList.v_append (if mc7 then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (loopLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "safepoint"))), Core.C_List_Nil)))) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (loopLabel)), Core.C_List_Nil)))) (B_dData_dTuple_dOps.v_firstOf q)))) in (let bodySpill = ((v_spillReloadFloatRegs (st1).f_FGen_fgFloatSlotRegs) body0) in (let promo = ((Vuna_dTarget_dNative_dRegs.v_promoteLoops (st1).f_FGen_fgSlotCls) (((Vuna_dTarget_dNative_dLive.v_clearDeadSlots (st1).f_FGen_fgReenter) (st1).f_FGen_fgSlotCls) (Vuna_dTarget_dNative_dSelect.v_peephole bodySpill))) in (let instrs = (Vuna_dTarget_dNative_dRegs.v_optimizeDispatch (Vuna_dTarget_dNative_dSelect.v_cleanup ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_cacheSlotLoads (Vuna_dTarget_dNative_dRegs.v_retargetSetccPass (Vuna_dTarget_dNative_dRegs.v_foldSlotRoundTrips (Vuna_dTarget_dNative_dRegs.v_hoistLoopConsts (Vuna_dTarget_dNative_dSelect.v_cleanup (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpBody)))))) (Vuna_dTarget_dNative_dRegs.v_epilogueOf (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)))) in (let holes = (if (if ((v_memStr dtb__1429) mc4) then ((Vuna_dTarget_dNative_dLive.v_frameReused (st1).f_FGen_fgReenter) instrs) else false) then ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) instrs) else Core.C_List_Nil) in (let ownerSet = (if mc9 then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (ownerIdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_allocOwnerLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) else Core.C_List_Nil) in (let mainF = { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1429); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = frame; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append ownerSet) ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_prologueOf (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)) ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) holes)) instrs))); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = modPath } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append (st1).f_FGen_fgLams) (Core.C_List__x58__x58_ (mainF, Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u1 = (st1).f_FGen_fgNextLabel; B_dData_dTuple.f_Tuple3_t3_u2 = (st1).f_FGen_fgStatics }))))))))))))))))))))))
  | _ -> (v_internal ("function body is not a lambda: " ^ dtb__1429))
))))))))
  | _ -> failwith "DT: impossible branch"
))

# 3913 "app/Vuna/Target/Native/Module.vuna"
let rec v_labelCountOf = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1440, dtb__1441) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__1440) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__1440) else ((v_labelCountOf mc0) dtb__1441))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 3917 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_putLabelCount = (fun (mc0 : string) (mc1 : int) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1442, dtb__1443) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__1442) = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__1443)) else (Core.C_List__x58__x58_ (dtb__1442, (((v_putLabelCount mc0) mc1) dtb__1443))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 3922 "app/Vuna/Target/Native/Module.vuna"
let rec v_genDefs = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : string Core.t_List) (mc4 : string Core.t_List) (mc5 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc6 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc7 : bool) (mc8 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) (mc9 : bool) (mc10 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc11 : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List Core.t_List) (mc12 : Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List) -> (match mc10 with
  | Core.C_List__x58__x58_ (dtb__1444, dtb__1445) -> (let key = (v_moduleKeyOf (Vuna_dIr_dModel.v_irDefName dtb__1444)) in (let start = ((v_labelCountOf key) mc6) in (let defFacts = (match mc8 with
  | Core.C_List__x58__x58_ (dtb__1451, dtb__1452) -> dtb__1451
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in ((v_nbind (((((((((((v_genDefFunc mc0) mc1) mc2) mc3) mc4) mc5) start) mc7) defFacts) mc9) dtb__1444)) (fun (p : (Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List, int, Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1446; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1447; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1448 } -> (let restFacts = (match mc8 with
  | Core.C_List__x58__x58_ (dtb__1449, dtb__1450) -> dtb__1450
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((((((((((((v_genDefs mc0) mc1) mc2) mc3) mc4) mc5) (((v_putLabelCount key) dtb__1447) mc6)) mc7) restFacts) mc9) dtb__1445) (Core.C_List__x58__x58_ (dtb__1446, mc11))) ((B_dData_dList.v_append dtb__1448) mc12)))
  | _ -> failwith "DT: impossible branch"
))))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_concatMap (fun (x : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (Obj.magic x))) (B_dData_dList.v_reverse mc11)); B_dData_dTuple.f_Tuple3_t3_u1 = 0; B_dData_dTuple.f_Tuple3_t3_u2 = mc12 }))
  | _ -> failwith "DT: impossible branch"
))

# 3947 "app/Vuna/Target/Native/Module.vuna"
let v_pureRtLabels = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "add"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "sub"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "mul"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "div"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_and"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_or"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_xor"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_not"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_shl"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_shr"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "eq_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "neq_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "lt_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "le_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gt_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "ge_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_add"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_sub"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_mul"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_div"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_from_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_length"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_at"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_hash"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_eq"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_neq"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_lt"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_le"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_gt"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_ge"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_level"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_counter"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_mark"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_span_begin"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_span_end"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_sample_start"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_sample_stop"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "log_on"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "log_emit"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "effect_id"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_bool"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_str"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "assert"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "prim_fail"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "todo"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_msg"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_assert"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_todo"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_divzero"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_array_oob"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_impossible"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_oom"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_mem_limit"), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4006 "app/Vuna/Target/Native/Module.vuna"
let v_rtMayAllocate = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1453) -> (Core.v_not ((v_memStr dtb__1453) v_pureRtLabels))
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 4032 "app/Vuna/Target/Native/Module.vuna"
let v_appMayAllocate = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1454) -> (v_rtMayAllocate dtb__1454)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1455) -> false
  | _ -> true
))

# 4013 "app/Vuna/Target/Native/Module.vuna"
let rec v_irMayAllocate = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1456) -> (v_irMayAllocate dtb__1456)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1457, dtb__1458, dtb__1459) -> (v_irMayAllocate dtb__1459)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1460, dtb__1461, dtb__1462, dtb__1463) -> (v_irMayAllocate dtb__1460)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1464, dtb__1465, dtb__1466, dtb__1467, dtb__1468) -> (if (if (if (v_irMayAllocate dtb__1464) then true else (v_mayAllocateAltM dtb__1466)) then true else (v_mayAllocateAltM dtb__1467)) then true else (v_mayAllocateAltM dtb__1468))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1469, dtb__1470, dtb__1471, dtb__1472) -> (if (v_irMayAllocate dtb__1471) then true else (v_anyMayAllocateAlts dtb__1472))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1473, dtb__1474, dtb__1475) -> (if (if (v_irMayAllocate dtb__1473) then true else (v_irMayAllocate dtb__1474)) then true else (v_irMayAllocate dtb__1475))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1476, dtb__1477, dtb__1478) -> (if (v_irMayAllocate dtb__1477) then true else (v_irMayAllocate dtb__1478))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1479, dtb__1480, dtb__1481) -> (if (v_appMayAllocate dtb__1480) then true else (v_irMayAllocate dtb__1481))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1482, dtb__1483) -> (if (v_rtMayAllocate dtb__1482) then true else (v_anyMayAllocate dtb__1483))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1484) -> (v_rtMayAllocate dtb__1484)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1485, dtb__1486, dtb__1487) -> true
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1488, dtb__1489, dtb__1490, dtb__1491, dtb__1492) -> true
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1493) -> true
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1494, dtb__1495, dtb__1496, dtb__1497) -> true
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1498, dtb__1499, dtb__1500, dtb__1501) -> true
  | _ -> false
))
# 4037 "app/Vuna/Target/Native/Module.vuna"
and v_anyMayAllocate = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1502, dtb__1503) -> (if (v_irMayAllocate dtb__1502) then true else (v_anyMayAllocate dtb__1503))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 4041 "app/Vuna/Target/Native/Module.vuna"
and v_anyMayAllocateAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1504, dtb__1505) -> (if (v_irMayAllocate (dtb__1504).Vuna_dIr_dModel.f_IrAlt_irAltBody) then true else (v_anyMayAllocateAlts dtb__1505))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 4045 "app/Vuna/Target/Native/Module.vuna"
and v_mayAllocateAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1506) -> (v_irMayAllocate (dtb__1506).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 4049 "app/Vuna/Target/Native/Module.vuna"
let v_defMayAllocateDirectly = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (let nd_uscrut1 = (Vuna_dIr_dModel.v_irDefBody d) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1507) -> (match dtb__1507 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1508, dtb__1509, dtb__1510) -> (v_irMayAllocate dtb__1510)
  | _ -> (v_irMayAllocate dtb__1507)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))

# 4058 "app/Vuna/Target/Native/Module.vuna"
let v_allocatingDefNames = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) ((((Vuna_dIr_dAnalysis.v_reachableDefsByRefs (fun (_u : string) -> true)) 0) ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) ((B_dData_dList.v_filter v_defMayAllocateDirectly) defs))) defs)))

# 4066 "app/Vuna/Target/Native/Module.vuna"
let v_recursiveDefNames = (fun (unit : Vuna_dIr_dModel.t_IrUnit) -> ((B_dData_dList.v_concatMap (fun (g : Vuna_dIr_dModel.t_IrGroup) -> (if (Vuna_dIr_dModel.v_irGroupIsRec g) then ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) (Vuna_dIr_dModel.v_irGroupDefs g)) else Core.C_List_Nil))) (unit).Vuna_dIr_dModel.f_IrUnit_irUnitGroups))

# 4071 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_dedupeFuncs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1511, dtb__1512) -> (if ((v_hasFuncLabel (v_nativeFuncLabelOf dtb__1511)) dtb__1512) then (v_dedupeFuncs dtb__1512) else (Core.C_List__x58__x58_ (dtb__1511, (v_dedupeFuncs dtb__1512))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 4076 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_dedupeClosures = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1513, dtb__1514) -> (if ((v_hasNativeClosure (dtb__1513).Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel) dtb__1514) then (v_dedupeClosures dtb__1514) else (Core.C_List__x58__x58_ (dtb__1513, (v_dedupeClosures dtb__1514))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 4109 "app/Vuna/Target/Native/Module.vuna"
let v_operandLabelRefs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__1515) -> (Core.C_List__x58__x58_ (dtb__1515, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))

# 4114 "app/Vuna/Target/Native/Module.vuna"
let v_instrLabelRefs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_INop -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__1516) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__1517) -> (v_operandLabelRefs dtb__1517)
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__1518) -> (Core.C_List__x58__x58_ (dtb__1518, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__1519) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IPush (dtb__1520) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (dtb__1521, dtb__1522) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (dtb__1523, dtb__1524) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (dtb__1525, dtb__1526) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin (dtb__1527, dtb__1528, dtb__1529) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMask (dtb__1530, dtb__1531, dtb__1532) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMaskMem (dtb__1533, dtb__1534, dtb__1535) -> (v_operandLabelRefs dtb__1535)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmp (dtb__1536, dtb__1537) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmUnop (dtb__1538, dtb__1539) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmBin (dtb__1540, dtb__1541, dtb__1542) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt (dtb__1543, dtb__1544) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (dtb__1545, dtb__1546) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__1547, dtb__1548) -> (v_operandLabelRefs dtb__1547)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmBinMem (dtb__1549, dtb__1550, dtb__1551) -> (v_operandLabelRefs dtb__1551)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__1552, dtb__1553) -> (v_operandLabelRefs dtb__1553)
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__1554) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__1555) -> (Core.C_List__x58__x58_ (dtb__1555, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__1556, dtb__1557) -> (Core.C_List__x58__x58_ (dtb__1557, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__1558) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__1559) -> (Core.C_List__x58__x58_ (dtb__1559, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__1560) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepeCmpsb -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__1561) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned (dtb__1562) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__1563) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ICqo -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_INeg (dtb__1564) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__1565, dtb__1566) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__1567, dtb__1568) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__1569, dtb__1570, dtb__1571) -> (v_operandLabelRefs dtb__1571)
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__1572, dtb__1573) -> ((B_dData_dList.v_append (v_operandLabelRefs dtb__1572)) (v_operandLabelRefs dtb__1573))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__1574, dtb__1575, dtb__1576) -> (v_operandLabelRefs dtb__1576)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__1577, dtb__1578) -> (v_operandLabelRefs dtb__1578)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__1579) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__1580, dtb__1581, dtb__1582, dtb__1583) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__1584, dtb__1585, dtb__1586) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__1587, dtb__1588) -> (Core.C_List__x58__x58_ (dtb__1588, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzxAl -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__1589, dtb__1590) -> (v_operandLabelRefs dtb__1590)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (dtb__1591, dtb__1592) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (dtb__1593, dtb__1594) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockDec64 (dtb__1595) -> (v_operandLabelRefs dtb__1595)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc64 (dtb__1596) -> (v_operandLabelRefs dtb__1596)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc32 (dtb__1597) -> (v_operandLabelRefs dtb__1597)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockBts (dtb__1598, dtb__1599) -> (v_operandLabelRefs dtb__1598)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__1600, dtb__1601) -> (v_operandLabelRefs dtb__1600)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__1602, dtb__1603) -> (v_operandLabelRefs dtb__1602)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 (dtb__1604, dtb__1605) -> (v_operandLabelRefs dtb__1604)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__1606, dtb__1607) -> (v_operandLabelRefs dtb__1606)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__1608, dtb__1609) -> (v_operandLabelRefs dtb__1608)
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp32 (dtb__1610, dtb__1611) -> (v_operandLabelRefs dtb__1610)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem (dtb__1612, dtb__1613) -> (v_operandLabelRefs dtb__1612)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__1614, dtb__1615) -> (v_operandLabelRefs dtb__1615)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp (dtb__1616, dtb__1617) -> (v_operandLabelRefs dtb__1616)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp (dtb__1618, dtb__1619) -> (v_operandLabelRefs dtb__1618)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__1620, dtb__1621) -> ((B_dData_dList.v_append (v_operandLabelRefs dtb__1620)) (v_operandLabelRefs dtb__1621))
  | _ -> failwith "DT: impossible branch"
))

# 4181 "app/Vuna/Target/Native/Module.vuna"
let v_instrCallRefs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__1622) -> (Core.C_List__x58__x58_ (dtb__1622, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))

# 4186 "app/Vuna/Target/Native/Module.vuna"
let v_instrIndirect = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__1623) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__1624) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__1625) -> true
  | _ -> false
))

# 4192 "app/Vuna/Target/Native/Module.vuna"
let v_funcLabelRefs = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_concatMap v_instrLabelRefs) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody))

# 4195 "app/Vuna/Target/Native/Module.vuna"
let v_funcCallRefs = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_concatMap v_instrCallRefs) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody))

# 4198 "app/Vuna/Target/Native/Module.vuna"
let v_funcHasIndirect = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_instrIndirect i)))) false) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody))

# 4204 "app/Vuna/Target/Native/Module.vuna"
let v_instrScratchAccess = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (dtb__1626, dtb__1627) -> (dtb__1626 = Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (dtb__1628, dtb__1629) -> (dtb__1629 = Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)
  | _ -> false
))

# 4209 "app/Vuna/Target/Native/Module.vuna"
let v_funcScratchAccess = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_instrScratchAccess i)))) false) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody))

# 4212 "app/Vuna/Target/Native/Module.vuna"
let v_funcsScratchAccess = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if acc then true else (v_funcScratchAccess f)))) false) funcs))

# 4215 "app/Vuna/Target/Native/Module.vuna"
let v_funcsWithLabelIn = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (known : string Core.t_List) -> ((B_dData_dList.v_filter (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_memName (v_nativeFuncLabelOf f)) known))) funcs))

# 4219 "app/Vuna/Target/Native/Module.vuna"
let v_labelTblOf = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_nativeFuncLabelOf f); B_dData_dTuple.f_Tuple2_t2_u1 = f })) funcs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 4232 "app/Vuna/Target/Native/Module.vuna"
let v_refEdgeCount = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (acc + (B_dData_dList.v_length (v_funcLabelRefs f))))) 0) funcs))

# 4235 "app/Vuna/Target/Native/Module.vuna"
let rec v_closeLabels = (fun (fuel : int) (tbl : (string, Vuna_dTarget_dNative_dModel.t_NativeFunc) B_dContainer_dHashMap.t_HashMap) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : string Core.t_List) (work : string Core.t_List) -> (if (fuel <= 0) then acc else (match work with
  | Core.C_List_Nil -> acc
  | Core.C_List__x58__x58_ (dtb__1630, dtb__1631) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1630) seen) then (((((v_closeLabels (fuel - 1)) tbl) seen) acc) dtb__1631) else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1630) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_closeLabels (fuel - 1)) tbl) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1630) true) seen)) (Core.C_List__x58__x58_ (dtb__1630, acc))) dtb__1631)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1632) -> (((((v_closeLabels (fuel - 1)) tbl) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1630) true) seen)) (Core.C_List__x58__x58_ (dtb__1630, acc))) ((B_dData_dList.v_append (v_funcLabelRefs dtb__1632)) dtb__1631))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 4225 "app/Vuna/Target/Native/Module.vuna"
let v_reachFuncLabels = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (seeds : string Core.t_List) -> (let tbl = (v_labelTblOf funcs) in (let budget = ((bi_natAdd 8 (B_dData_dList.v_length seeds)) + (v_refEdgeCount funcs)) in (B_dData_dList.v_reverse (((((v_closeLabels budget) tbl) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil) seeds)))))

# 4273 "app/Vuna/Target/Native/Module.vuna"
let rec v_insertGroupMembers = (fun (mc0 : string Core.t_List) (mc1 : int) (mc2 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1633, dtb__1634) -> (((v_insertGroupMembers dtb__1634) mc1) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1633) mc1) mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 4269 "app/Vuna/Target/Native/Module.vuna"
let rec v_groupIndexTbl = (fun (mc0 : string Core.t_List Core.t_List) (mc1 : int) (mc2 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1635, dtb__1636) -> (((v_groupIndexTbl dtb__1636) (mc1 + 1)) (((v_insertGroupMembers dtb__1635) mc1) mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 4292 "app/Vuna/Target/Native/Module.vuna"
let rec v_memGroup = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1637, dtb__1638) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1637) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1639) -> (if (dtb__1639 = mc0) then true else (((v_memGroup mc0) dtb__1638) mc2))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_memGroup mc0) dtb__1638) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 4286 "app/Vuna/Target/Native/Module.vuna"
let v_callEdgeInGroup = (fun (from : string) (grpTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (targets : string Core.t_List) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) from) grpTbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1640) -> (((v_memGroup dtb__1640) targets) grpTbl)
  | _ -> failwith "DT: impossible branch"
))

# 4281 "app/Vuna/Target/Native/Module.vuna"
let v_liveCallCycle = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) (grpTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (liveSet : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (v_nativeFuncLabelOf f)) liveSet) then (((v_callEdgeInGroup (v_nativeFuncLabelOf f)) grpTbl) (v_funcCallRefs f)) else false))

# 4277 "app/Vuna/Target/Native/Module.vuna"
let v_callCycleIn = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (grpTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (liveSet : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if acc then true else (((v_liveCallCycle f) grpTbl) liveSet)))) false) funcs))

# 4253 "app/Vuna/Target/Native/Module.vuna"
let v_hasCallCycle = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (labels : string Core.t_List) -> (let names = ((B_dData_dList.v_map v_nativeFuncLabelOf) funcs) in (let groups = (match ((Vuna_dIr_dAnalysis.v_groupNames ((B_dData_dList.v_map (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_nativeFuncLabelOf f); B_dData_dTuple.f_Tuple2_t2_u1 = (v_funcLabelRefs f) })) funcs)) names) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__1641) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb__1642) -> dtb__1642
  | _ -> failwith "DT: impossible branch"
) in (match groups with
  | Core.C_List_Nil -> false
  | _ -> (let grpTbl = (((v_groupIndexTbl groups) 0) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) in (let liveSet = (B_dContainer_dHashMap.v_ofNames labels) in (((v_callCycleIn funcs) grpTbl) liveSet)))
))))

# 4300 "app/Vuna/Target/Native/Module.vuna"
let v_touchesHeapPtr = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_heap_ptr", (Core.C_List__x58__x58_ ("rt_arena_end", Core.C_List_Nil))))) (v_funcLabelRefs f)))

# 4303 "app/Vuna/Target/Native/Module.vuna"
let v_anyFuncIndirect = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if acc then true else (v_funcHasIndirect f)))) false) funcs))

# 4310 "app/Vuna/Target/Native/Module.vuna"
let v_initNeeds = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (live : string Core.t_List) -> (let liveFuncs = ((v_funcsWithLabelIn funcs) live) in { f_InitNeeds_inHeap = (if ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_alloc", (Core.C_List__x58__x58_ ("rt_alloc_leaf", Core.C_List_Nil))))) live) then true else (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if acc then true else (v_touchesHeapPtr f)))) false) liveFuncs)); f_InitNeeds_inStack = (if ((v_hasCallCycle funcs) live) then true else (v_anyFuncIndirect liveFuncs)); f_InitNeeds_inCpus = ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_spawn_exec", (Core.C_List__x58__x58_ ("rt_cmd_run_sh", (Core.C_List__x58__x58_ ("rt_wait_pid", (Core.C_List__x58__x58_ ("rt_child_push", (Core.C_List__x58__x58_ ("rt_child_drop", (Core.C_List__x58__x58_ ("rt_env_filter", Core.C_List_Nil))))))))))))) live); f_InitNeeds_inThreads = ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_thread_spawn", (Core.C_List__x58__x58_ ("rt_thread_join", (Core.C_List__x58__x58_ ("rt_mutex_lock", (Core.C_List__x58__x58_ ("rt_condvar_wait", Core.C_List_Nil))))))))) live); f_InitNeeds_inScratch = (v_funcsScratchAccess liveFuncs); f_InitNeeds_inClock = ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_now_us", Core.C_List_Nil))) live) }))

# 4325 "app/Vuna/Target/Native/Module.vuna"
let v_entryShowKind = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1643) -> (match dtb__1643 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1644) -> (match dtb__1644 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowFloat -> (B_dData_dMaybe.C_Maybe_Just ("float"))
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowStr -> (B_dData_dMaybe.C_Maybe_Just ("str"))
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowBool -> (B_dData_dMaybe.C_Maybe_Just ("bool"))
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowNat -> (B_dData_dMaybe.C_Maybe_Just ("int"))
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowInt -> (B_dData_dMaybe.C_Maybe_Just ("int"))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 4333 "app/Vuna/Target/Native/Module.vuna"
let v_startFunc = (fun (printResult : bool) (kind : string) (mainName : string) (runMainM : string B_dData_dMaybe.t_Maybe) (handlers : string Core.t_List) (cafs : string Core.t_List) (needs : t_InitNeeds) (obsSites : bool) (siteCount : int) -> (let captureArgs = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsp, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_argcLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rsp, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_argvLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_envpLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), Core.C_List_Nil)))))))))))))))) in (let initHeap = (if (Core.v_not (needs).f_InitNeeds_inHeap) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeHeapSegLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeHeapLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 24)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dAbi.v_nativeHeapCardsLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 32)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeSegsLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeCurSegLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeHeapBytes)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeArenaEndLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeHeapPtrLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "seg_index_init"))), Core.C_List_Nil))))))))))))))))))))))))))))))))) in (let initStackInstrs = (if (Core.v_not (needs).f_InitNeeds_inStack) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("and", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((0 - 16))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_stack"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jz", ".Lstart_keep_stack")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lstart_keep_stack")), Core.C_List_Nil))))))))))))) in (let initMemGc = (if (Core.v_not (needs).f_InitNeeds_inHeap) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_mem"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_gc"))), Core.C_List_Nil))))) in (let initCpusInstrs = (if (Core.v_not (needs).f_InitNeeds_inCpus) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_cpus"))), Core.C_List_Nil))) in (let initVdsoInstrs = (if (needs).f_InitNeeds_inClock then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_vdso"))), Core.C_List_Nil)) else Core.C_List_Nil) in (let initLimits = ((B_dData_dList.v_append initVdsoInstrs) ((B_dData_dList.v_append initStackInstrs) ((B_dData_dList.v_append initMemGc) ((B_dData_dList.v_append initCpusInstrs) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_timeout"))), Core.C_List_Nil)))))) in (let runPart = (match runMainM with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1645) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1645))), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (let markHost = (fun (mc0 : string) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel mc0))), Core.C_List_Nil))))) in (let handlerPart = ((B_dData_dList.v_concatMap markHost) handlers) in (let cafInit = ((B_dData_dList.v_concatMap (fun (n : string) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel n))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip ((Vuna_dTarget_dNative_dAbi.v_nativeCafCellLabel n))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))))) cafs) in (let tcbInit = (if (needs).f_InitNeeds_inScratch then "init_tcb_scratch" else "init_tcb") in (let selftest = (if (needs).f_InitNeeds_inHeap then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "fiber_selftest"))), Core.C_List_Nil)) else Core.C_List_Nil) in (let gcProbeStartInstrs = (if (needs).f_InitNeeds_inHeap then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gc_probe_start"))), Core.C_List_Nil)) else Core.C_List_Nil) in (let gcProbeEndInstrs = (if (needs).f_InitNeeds_inHeap then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gc_probe_end"))), Core.C_List_Nil)) else Core.C_List_Nil) in (let allocSitesSetup = (if obsSites then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_allocCountsLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_allocSitePtrLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_allocOwnerLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))))))) else Core.C_List_Nil) in (let dumpSites = (if (if obsSites then (siteCount > 0) else false) then ((B_dData_dList.v_concatMap (fun (i : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_allocCountsLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (8 * i))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dAbi.v_nativeDataLabel (v_allocNameLabel i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gc_diag_count"))), Core.C_List_Nil)))))))))) ((B_dData_dList.v_range 0) (siteCount - 1))) else Core.C_List_Nil) in (let callMain = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("and", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((0 - 16))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeStackTopLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel tcbInit))), Core.C_List_Nil))))))) ((B_dData_dList.v_append (if (needs).f_InitNeeds_inThreads then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_threads"))), Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_append selftest) ((B_dData_dList.v_append cafInit) ((B_dData_dList.v_append gcProbeStartInstrs) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel mainName))), Core.C_List_Nil))) ((B_dData_dList.v_append handlerPart) ((B_dData_dList.v_append runPart) dumpSites)))))))) in (let printer = (if printResult then (if (kind = "bool") then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_bool"))), Core.C_List_Nil)))) else (if (kind = "str") then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "show_str"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_str"))), Core.C_List_Nil)))))))) else (if (kind = "float") then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel v_floatRenderName))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_str"))), Core.C_List_Nil)))))))) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_int"))), Core.C_List_Nil))))))) else Core.C_List_Nil) in (let exitInstrs = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (231)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_ISyscall, Core.C_List_Nil)))))) in { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = Vuna_dTarget_dNative_dAbi.v_nativeEntryLabel; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = 0; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), Core.C_List_Nil))) ((B_dData_dList.v_append captureArgs) ((B_dData_dList.v_append allocSitesSetup) ((B_dData_dList.v_append initHeap) ((B_dData_dList.v_append initLimits) ((B_dData_dList.v_append callMain) ((B_dData_dList.v_append printer) ((B_dData_dList.v_append gcProbeEndInstrs) exitInstrs)))))))); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = (v_modulePathOf mainName) })))))))))))))))))))))

# 4481 "app/Vuna/Target/Native/Module.vuna"
let v_nlistMaxArityOf = (fun (mc0 : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1646) -> (match ((Vuna_dIr_dFamilyShape.v_irDeclOf (Vuna_dIr_dModel.v_irListFamilyOf dtb__1646)) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1647) -> (Vuna_dIr_dFamilyShape.v_irMaxArityIn (Vuna_dIr_dFamilyShape.v_irDeclCtorsOf dtb__1647))
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 4472 "app/Vuna/Target/Native/Module.vuna"
let v_nlistDescOf = (fun (lfM : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (fams : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> (match ((Vuna_dIr_dFamilyShape.v_irListShapeOf lfM) fams) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1648) -> (B_dData_dMaybe.C_Maybe_Just ({ f_NListDesc_nlNilTag = (dtb__1648).Vuna_dIr_dFamilyShape.f_IrListShape_irListShapeNilTag; f_NListDesc_nlConsTag = (dtb__1648).Vuna_dIr_dFamilyShape.f_IrListShape_irListShapeConsTag; f_NListDesc_nlConsFields = (dtb__1648).Vuna_dIr_dFamilyShape.f_IrListShape_irListShapeConsFields; f_NListDesc_nlMaxArity = ((v_nlistMaxArityOf lfM) fams) }))
  | _ -> failwith "DT: impossible branch"
))

# 4496 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_mapRetToLocal = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1649, dtb__1650) -> (match dtb__1649 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (mc0)), ((v_mapRetToLocal mc0) dtb__1650)))
  | _ -> (Core.C_List__x58__x58_ (dtb__1649, ((v_mapRetToLocal mc0) dtb__1650)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 4501 "app/Vuna/Target/Native/Module.vuna"
let v_bridgeFn = (fun (name : string) (slots : int) (body : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes slots) in (let instrs = ((B_dData_dList.v_append body) Vuna_dTarget_dNative_dAbi.v_nativeEpilogue) in { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel name); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = frame; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) instrs))) instrs); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = Vuna_dTarget_dNative_dAbi.v_nativeRuntimeModule })))

# 4490 "app/Vuna/Target/Native/Module.vuna"
let v_bridgeFnExits = (fun (name : string) (slots : int) (body : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let endLabel = ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel name) ^ "_end") in (((v_bridgeFn name) slots) ((B_dData_dList.v_append ((v_mapRetToLocal endLabel) body)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (endLabel)), Core.C_List_Nil))))))

# 4512 "app/Vuna/Target/Native/Module.vuna"
let v_nlistCellBytes = (fun (d : t_NListDesc) -> (8 * (1 + (d).f_NListDesc_nlMaxArity)))

# 4516 "app/Vuna/Target/Native/Module.vuna"
let v_getArgsFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (let acc = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let idx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let s = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (((v_bridgeFnExits "getArgs") 3) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_argcLabel)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_getargs_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_getargs_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_argvLabel)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_from_c"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlConsTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_getargs_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_getargs_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4531 "app/Vuna/Target/Native/Module.vuna"
let v_insertSortedFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "insert_sorted") 3) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_is_before")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_compare"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_is_before")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_is_walk")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_is_append")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_compare"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_is_splice")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_is_walk")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_is_splice")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "write_barrier"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_is_append")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "write_barrier"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_is_before")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4539 "app/Vuna/Target/Native/Module.vuna"
let v_sortListFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (((v_bridgeFnExits "sort_list") 4) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_sl_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_sl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "write_barrier"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "insert_sorted"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_sl_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_sl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4550 "app/Vuna/Target/Native/Module.vuna"
let v_buildCmdFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "build_cmd") 3) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchCmdOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bc_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bc_nosep")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 32)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_nosep")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R9)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_R10, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R11, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_chars")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R9)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bc_chars_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R11, Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (39)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bc_quote")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bc_next")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_quote")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 1)), 92)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 2)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 3)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (4)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_next")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_R10, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bc_chars")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_chars_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bc_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchCmdOff)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4558 "app/Vuna/Target/Native/Module.vuna"
let v_tryRunInFn = (fun (_ud : t_NListDesc) -> (((v_bridgeFnExits "tryRunIn") 4) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "build_cmd"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_to_c"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchCmdOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "cmd_run_sh"))), Core.C_List_Nil))))))))))))))))))))))

# 4567 "app/Vuna/Target/Native/Module.vuna"
let v_spawnSelfFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "spawn_self") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dAbi.v_nativeDataLabel "proc_self_exe"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnBufOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spw_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_spw_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_copy_into"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_spw_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spw_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "spawn_exec"))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4577 "app/Vuna/Target/Native/Module.vuna"
let v_spawnPipedFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "spawn_piped") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnBufOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spp_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_spp_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_copy_into"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_spp_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spp_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "spawn_piped_exec"))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4585 "app/Vuna/Target/Native/Module.vuna"
let v_spawnPtyFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "spawn_pty") 6) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnBufOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spt_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_spt_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_copy_into"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_spt_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spt_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "spawn_pty_exec"))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4593 "app/Vuna/Target/Native/Module.vuna"
let v_tryReadDirFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (((v_bridgeFnExits "tryReadDir") 6) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (Vuna_dTarget_dNative_dAbi.v_nativeTcbHostStatusOff, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_to_c"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "dir_open"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_rd_fail")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "dir_names"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "dir_close"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_rd_fail")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_rd_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_rd_built")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchDirNamesOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_from_c"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlConsTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_rd_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_rd_built")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "sort_list"))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_rd_fail")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "fs_fail"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4603 "app/Vuna/Target/Native/Module.vuna"
let v_strUnpackFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (let s = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let acc = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let i = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let b = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (((v_bridgeFn "strUnpack") 4) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_unpack_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jz", ".Lrt_bridge_unpack_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dModel.C_Reg_Rsi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, b)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlConsTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, b)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_unpack_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_unpack_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4617 "app/Vuna/Target/Native/Module.vuna"
let v_strPackFn = (fun (d : t_NListDesc) -> (let lst = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let cur = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let n = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let out = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let idx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (((v_bridgeFn "strPack") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_pack_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_pack_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_pack_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_pack_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_pack_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_pack_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_pack_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_pack_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4631 "app/Vuna/Target/Native/Module.vuna"
let v_strConcatManyFn = (fun (d : t_NListDesc) -> (let lst = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let cur = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let total = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let out = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let idx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (let src = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5) in (let len = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 6) in (((v_bridgeFn "strConcatMany") 7) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_cm_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_cm_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_cm_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_cm_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_cm_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_cm_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, src)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, src)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dModel.C_Reg_Rsi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_cm_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_cm_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4647 "app/Vuna/Target/Native/Module.vuna"
let v_arrayFromListFn = (fun (d : t_NListDesc) -> (let _ucell = (v_nlistCellBytes d) in (let lst = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let cur = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let n = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let arr = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let idx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (((v_bridgeFn "arrayFromList") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_afl_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_afl_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_afl_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_afl_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_afl_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_afl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_afl_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_afl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4662 "app/Vuna/Target/Native/Module.vuna"
let v_arrayToListFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (let arr = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let n = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let i = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let acc = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let elem = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (((v_bridgeFn "arrayToList") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_atl_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jz", ".Lrt_bridge_atl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, elem)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlConsTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, elem)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_atl_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_atl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4677 "app/Vuna/Target/Native/Module.vuna"
let v_strArgAtFn = (((v_bridgeFn "strArgAt") 0) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_argat_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_bridge_argat_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_argat_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_argat_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)))), Core.C_List_Nil)))))))))))))))))))

# 4690 "app/Vuna/Target/Native/Module.vuna"
let v_strSubstTemplateFn = (fun (d : t_NListDesc) -> (let tmpl = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let args = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let n = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let na = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let total = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (let i = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5) in (let j = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 6) in (let k = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 7) in (let out = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 8) in (let oidx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 9) in (let arg = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 10) in (let len = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 11) in (((v_bridgeFn "strSubstTemplate") 12) (v_cat (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, args)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_na_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_st_na_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_na_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_na_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, na)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_c_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (60)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", ".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_digits")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_c_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (48)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_bridge_st_c_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (57)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", ".Lrt_bridge_st_c_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("imul", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (10)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (48)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_digits")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (62)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", ".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, na)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_c_literal")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, args)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "strArgAt"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_literal")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_done")), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), Core.C_List_Nil)))))))))))))), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_f_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (60)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", ".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_digits")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_f_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (48)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_bridge_st_f_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (57)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", ".Lrt_bridge_st_f_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("imul", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (10)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (48)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_digits")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (62)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", ".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, na)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_f_literal")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, args)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "strArgAt"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arg)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arg)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dModel.C_Reg_Rsi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_literal")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_lit_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", ".Lrt_bridge_st_f_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_lit_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))), Core.C_List_Nil)))))))))))))))))))))))

# 4711 "app/Vuna/Target/Native/Module.vuna"
let v_nativeBridgeFuncs = (fun (lfM : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (fams : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> (match ((v_nlistDescOf lfM) fams) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__1651) -> (Core.C_List__x58__x58_ ((v_strUnpackFn dtb__1651), (Core.C_List__x58__x58_ ((v_strPackFn dtb__1651), (Core.C_List__x58__x58_ ((v_getArgsFn dtb__1651), (Core.C_List__x58__x58_ ((v_buildCmdFn dtb__1651), (Core.C_List__x58__x58_ ((v_tryRunInFn dtb__1651), (Core.C_List__x58__x58_ ((v_spawnSelfFn dtb__1651), (Core.C_List__x58__x58_ ((v_spawnPipedFn dtb__1651), (Core.C_List__x58__x58_ ((v_spawnPtyFn dtb__1651), (Core.C_List__x58__x58_ ((v_sortListFn dtb__1651), (Core.C_List__x58__x58_ ((v_insertSortedFn dtb__1651), (Core.C_List__x58__x58_ ((v_tryReadDirFn dtb__1651), (Core.C_List__x58__x58_ ((v_strConcatManyFn dtb__1651), (Core.C_List__x58__x58_ (v_strArgAtFn, (Core.C_List__x58__x58_ ((v_strSubstTemplateFn dtb__1651), (Core.C_List__x58__x58_ ((v_arrayFromListFn dtb__1651), (Core.C_List__x58__x58_ ((v_arrayToListFn dtb__1651), Core.C_List_Nil))))))))))))))))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 4753 "app/Vuna/Target/Native/Module.vuna"
let v_chainChecks = (fun (full : bool) (stages : (Vuna_dIr_dPassTable.t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (head0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match ((Vuna_dIr_dPassTable.v_checkHeadBefore stages) head0) with
  | B_dData_dResult.C_Result_Err (dtb__1652) -> (B_dData_dResult.C_Result_Err (dtb__1652))
  | B_dData_dResult.C_Result_Ok (dtb__1653) -> (Vuna_dIr_dPassTable.v_checkAfterAll ((Vuna_dIr_dPassTable.v_selectStages full) stages))
  | _ -> failwith "DT: impossible branch"
))

# 4745 "app/Vuna/Target/Native/Module.vuna"
let v_withStageChecks = (fun (fullChecks : bool) (stages : (Vuna_dIr_dPassTable.t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (head0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (k : (int) -> t_NativeBuildResult) -> (match ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeValidate) (fun (_u : int) -> (((v_chainChecks fullChecks) stages) head0))) with
  | B_dData_dResult.C_Result_Err (dtb__1654) -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported (dtb__1654))))))
  | B_dData_dResult.C_Result_Ok (dtb__1655) -> (k 0)
  | _ -> failwith "DT: impossible branch"
))

# 4783 "app/Vuna/Target/Native/Module.vuna"
let rec v_stageDefs = (fun (mc0 : string) (mc1 : (Vuna_dIr_dPassTable.t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1656, dtb__1657) -> (match dtb__1656 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1658; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1659 } -> (if ((dtb__1658).Vuna_dIr_dPassTable.f_PassSpec_psName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__1659)) else ((v_stageDefs mc0) dtb__1657))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 4796 "app/Vuna/Target/Native/Module.vuna"
let v_isEffectOpSym = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1660) -> (match dtb__1660 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> true
  | _ -> false
)
  | _ -> false
))

# 4803 "app/Vuna/Target/Native/Module.vuna"
let v_isEffectOpApp = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1661, dtb__1662) -> (v_isEffectOpSym dtb__1661)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1663) -> (v_isEffectOpSym dtb__1663)
  | _ -> false
))

# 4809 "app/Vuna/Target/Native/Module.vuna"
let rec v_hasEffectOpThunk = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1664, dtb__1665, dtb__1666, dtb__1667, dtb__1668) -> (if (v_isEffectOpApp dtb__1668) then true else ((v_hasEffectOpThunk (fuel - 1)) dtb__1668))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1669, dtb__1670, dtb__1671, dtb__1672) -> ((v_anyEffectOpThunk (fuel - 1)) dtb__1672)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1673, dtb__1674, dtb__1675, dtb__1676) -> ((v_hasEffectOpThunk (fuel - 1)) dtb__1673)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1677, dtb__1678, dtb__1679, dtb__1680) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1677) then true else ((v_anyEffectOpField (fuel - 1)) dtb__1679))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1681, dtb__1682) -> (if (v_isEffectOpSym dtb__1681) then true else ((v_anyEffectOpThunk (fuel - 1)) dtb__1682))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1683, dtb__1684, dtb__1685) -> ((v_hasEffectOpThunk (fuel - 1)) dtb__1685)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1686, dtb__1687, dtb__1688) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1687) then true else ((v_hasEffectOpThunk (fuel - 1)) dtb__1688))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1689, dtb__1690, dtb__1691) -> ((v_hasEffectOpThunk (fuel - 1)) dtb__1691)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1692, dtb__1693, dtb__1694) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1693) then true else ((v_hasEffectOpThunk (fuel - 1)) dtb__1694))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1695) -> ((v_hasEffectOpThunk (fuel - 1)) dtb__1695)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1696, dtb__1697, dtb__1698) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1696) then true else (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1697) then true else ((v_hasEffectOpThunk (fuel - 1)) dtb__1698)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1699, dtb__1700, dtb__1701, dtb__1702) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1701) then true else ((v_anyEffectOpAlt (fuel - 1)) dtb__1702))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1703, dtb__1704, dtb__1705, dtb__1706, dtb__1707) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1703) then true else (if ((v_anyEffectOpAltM (fuel - 1)) dtb__1705) then true else (if ((v_anyEffectOpAltM (fuel - 1)) dtb__1706) then true else ((v_anyEffectOpAltM (fuel - 1)) dtb__1707))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1708) -> ((v_anyEffectOpThunk (fuel - 1)) dtb__1708)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1709) -> false
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1710) -> false
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1711) -> (v_isEffectOpSym dtb__1711)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1712) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1713) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1714) -> false
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1715) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 4838 "app/Vuna/Target/Native/Module.vuna"
and v_anyEffectOpThunk = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then false else (match xs with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__1716, dtb__1717) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1716) then true else ((v_anyEffectOpThunk (fuel - 1)) dtb__1717))
  | _ -> failwith "DT: impossible branch"
)))
# 4848 "app/Vuna/Target/Native/Module.vuna"
and v_anyEffectOpField = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then false else (match fs with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__1718, dtb__1719) -> (if ((v_hasEffectOpThunk (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__1718)) then true else ((v_anyEffectOpField (fuel - 1)) dtb__1719))
  | _ -> failwith "DT: impossible branch"
)))
# 4858 "app/Vuna/Target/Native/Module.vuna"
and v_anyEffectOpAlt = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then false else (match alts with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__1720, dtb__1721) -> (if ((v_hasEffectOpThunk (fuel - 1)) (dtb__1720).Vuna_dIr_dModel.f_IrAlt_irAltBody) then true else ((v_anyEffectOpAlt (fuel - 1)) dtb__1721))
  | _ -> failwith "DT: impossible branch"
)))
# 4868 "app/Vuna/Target/Native/Module.vuna"
and v_anyEffectOpAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then false else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1722) -> ((v_hasEffectOpThunk (fuel - 1)) (dtb__1722).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | _ -> failwith "DT: impossible branch"
)))

# 4878 "app/Vuna/Target/Native/Module.vuna"
let v_defHasEffectOp = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1723, dtb__1724, dtb__1725, dtb__1726, dtb__1727, dtb__1728, dtb__1729, dtb__1730) -> ((v_hasEffectOpThunk (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__1727)))) dtb__1727)
  | _ -> failwith "DT: impossible branch"
))

# 4882 "app/Vuna/Target/Native/Module.vuna"
let rec v_anyDefHasEffectOp = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1731, dtb__1732) -> (if (v_defHasEffectOp dtb__1731) then true else (v_anyDefHasEffectOp dtb__1732))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 4917 "app/Vuna/Target/Native/Module.vuna"
let v_nativePassSpec = (fun (mc0 : t_NativePass) -> (match mc0 with
  | C_NativePass_NpFloatLets -> Vuna_dIr_dPassTable.v_nativeFloatLets
  | C_NativePass_NpAliasAgain -> Vuna_dIr_dPassTable.v_nativeAliasAgain
  | C_NativePass_NpPrune -> Vuna_dIr_dPassTable.v_nativePrune
  | C_NativePass_NpFoldAffine -> Vuna_dIr_dPassTable.v_nativeFoldAffine
  | C_NativePass_NpFoldNatSums -> Vuna_dIr_dPassTable.v_nativeFoldNatSums
  | C_NativePass_NpAlias -> Vuna_dIr_dPassTable.v_nativeAlias
  | C_NativePass_NpMergeTailIf -> Vuna_dIr_dPassTable.v_nativeMergeTailIf
  | C_NativePass_NpIrSimplifyAgain -> Vuna_dIr_dPassTable.v_nativeIrSimplifyAgain
  | C_NativePass_NpSimplify -> Vuna_dIr_dPassTable.v_nativeSimplify
  | C_NativePass_NpInlineTail -> Vuna_dIr_dPassTable.v_nativeInlineTail
  | C_NativePass_NpCse -> Vuna_dIr_dPassTable.v_nativeCse
  | C_NativePass_NpLetFloat -> Vuna_dIr_dPassTable.v_nativeLetFloat
  | C_NativePass_NpInlineAgain -> Vuna_dIr_dPassTable.v_nativeInlineAgain
  | C_NativePass_NpDevirt -> Vuna_dIr_dPassTable.v_nativeDevirt
  | C_NativePass_NpInline -> Vuna_dIr_dPassTable.v_nativeInline
  | C_NativePass_NpLsr -> Vuna_dIr_dPassTable.v_nativeLsr
  | C_NativePass_NpSpecialize -> Vuna_dIr_dPassTable.v_nativeSpecialize
  | C_NativePass_NpIrSimplify -> Vuna_dIr_dPassTable.v_nativeIrSimplify
  | _ -> failwith "DT: impossible branch"
))

# 4945 "app/Vuna/Target/Native/Module.vuna"
let v_nativePipelineFull = (Core.C_List__x58__x58_ (C_NativePass_NpIrSimplify, (Core.C_List__x58__x58_ (C_NativePass_NpSpecialize, (Core.C_List__x58__x58_ (C_NativePass_NpLsr, (Core.C_List__x58__x58_ (C_NativePass_NpInline, (Core.C_List__x58__x58_ (C_NativePass_NpDevirt, (Core.C_List__x58__x58_ (C_NativePass_NpInlineAgain, (Core.C_List__x58__x58_ (C_NativePass_NpDevirt, (Core.C_List__x58__x58_ (C_NativePass_NpLetFloat, (Core.C_List__x58__x58_ (C_NativePass_NpCse, (Core.C_List__x58__x58_ (C_NativePass_NpInlineTail, (Core.C_List__x58__x58_ (C_NativePass_NpSimplify, (Core.C_List__x58__x58_ (C_NativePass_NpIrSimplifyAgain, (Core.C_List__x58__x58_ (C_NativePass_NpMergeTailIf, (Core.C_List__x58__x58_ (C_NativePass_NpAlias, (Core.C_List__x58__x58_ (C_NativePass_NpFoldNatSums, (Core.C_List__x58__x58_ (C_NativePass_NpFoldAffine, (Core.C_List__x58__x58_ (C_NativePass_NpPrune, (Core.C_List__x58__x58_ (C_NativePass_NpAliasAgain, (Core.C_List__x58__x58_ (C_NativePass_NpFloatLets, Core.C_List_Nil))))))))))))))))))))))))))))))))))))))

# 4939 "app/Vuna/Target/Native/Module.vuna"
let v_nativePipeline = (fun (mc0 : Vuna_dIr_dPassTable.t_OptLevel) -> (match mc0 with
  | Vuna_dIr_dPassTable.C_OptLevel_Opt3 -> v_nativePipelineFull
  | Vuna_dIr_dPassTable.C_OptLevel_Opt2 -> v_nativePipelineFull
  | Vuna_dIr_dPassTable.C_OptLevel_Opt1 -> (Core.C_List__x58__x58_ (C_NativePass_NpIrSimplify, (Core.C_List__x58__x58_ (C_NativePass_NpSimplify, (Core.C_List__x58__x58_ (C_NativePass_NpFloatLets, Core.C_List_Nil))))))
  | Vuna_dIr_dPassTable.C_OptLevel_Opt0 -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 4977 "app/Vuna/Target/Native/Module.vuna"
let v_runNativePass = (fun (mc0 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrUnit) (mc2 : string Core.t_List) (mc3 : t_NativePass) (mc4 : t_NativeState) -> (match mc3 with
  | C_NativePass_NpFloatLets -> { mc4 with f_NativeState_nsDefs = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeFloatLets) (fun (_u : int) -> (Vuna_dTarget_dNative_dInline.v_inlineFloatLetsDefs (mc4).f_NativeState_nsDefs))) }
  | C_NativePass_NpAliasAgain -> (let ds = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeAliasAgain) (fun (_u : int) -> (v_resolveAliasDefs (mc4).f_NativeState_nsDefs))) in { mc4 with f_NativeState_nsDefs = ds; f_NativeState_nsAliased = ds })
  | C_NativePass_NpPrune -> (let ds = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativePrune) (fun (_u : int) -> (if (if (mc4).f_NativeState_nsChanged then true else ((B_dData_dList.v_length (mc4).f_NativeState_nsAccNames) > 0)) then ((((Vuna_dIr_dAnalysis.v_reachableDefsByRefs (fun (_u : string) -> false)) 0) ((B_dData_dList.v_append (mc4).f_NativeState_nsAccNames) mc2)) (mc4).f_NativeState_nsDefs) else (mc4).f_NativeState_nsDefs))) in { mc4 with f_NativeState_nsDefs = ds; f_NativeState_nsPruned = ds })
  | C_NativePass_NpFoldAffine -> (let r = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeFoldAffine) (fun (_u : int) -> (Vuna_dTarget_dNative_dAffine.v_foldAffineDefs (mc4).f_NativeState_nsDefs))) in { mc4 with f_NativeState_nsDefs = (B_dData_dTuple_dOps.v_firstOf r); f_NativeState_nsAccNames = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf r)) (mc4).f_NativeState_nsAccNames) })
  | C_NativePass_NpFoldNatSums -> (let r = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeFoldNatSums) (fun (_u : int) -> (Vuna_dTarget_dNative_dAffine.v_foldNatSums (mc4).f_NativeState_nsDefs))) in { mc4 with f_NativeState_nsDefs = (B_dData_dTuple_dOps.v_firstOf r); f_NativeState_nsAccNames = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf r)) (mc4).f_NativeState_nsAccNames) })
  | C_NativePass_NpAlias -> { mc4 with f_NativeState_nsDefs = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeAlias) (fun (_u : int) -> (v_resolveAliasDefs (mc4).f_NativeState_nsDefs))) }
  | C_NativePass_NpMergeTailIf -> { mc4 with f_NativeState_nsDefs = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeMergeTailIf) (fun (_u : int) -> (Vuna_dTarget_dNative_dInline.v_mergeTailIfs (mc4).f_NativeState_nsDefs))) }
  | C_NativePass_NpIrSimplifyAgain -> { mc4 with f_NativeState_nsDefs = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeIrSimplifyAgain) (fun (_u : int) -> ((Vuna_dIr_dSimplify.v_simplifyDefs mc0) (mc4).f_NativeState_nsDefs))) }
  | C_NativePass_NpSimplify -> { mc4 with f_NativeState_nsDefs = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeSimplify) (fun (_u : int) -> (Vuna_dTarget_dNative_dInline.v_simplifyDefs (mc4).f_NativeState_nsDefs))) }
  | C_NativePass_NpInlineTail -> (let r = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeInlineTail) (fun (_u : int) -> ((Vuna_dTarget_dNative_dInline.v_inlineTailDefs (mc4).f_NativeState_nsRecNames) (mc4).f_NativeState_nsDefs))) in { mc4 with f_NativeState_nsDefs = (B_dData_dTuple_dOps.v_firstOf r); f_NativeState_nsChanged = (if (mc4).f_NativeState_nsChanged then true else (B_dData_dTuple_dOps.v_secondOf r)) })
  | C_NativePass_NpCse -> { mc4 with f_NativeState_nsDefs = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeCse) (fun (_u : int) -> (Vuna_dTarget_dNative_dInline.v_cseDefs (mc4).f_NativeState_nsDefs))) }
  | C_NativePass_NpLetFloat -> { mc4 with f_NativeState_nsDefs = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeLetFloat) (fun (_u : int) -> (Vuna_dTarget_dNative_dInline.v_floatDefs (mc4).f_NativeState_nsDefs))) }
  | C_NativePass_NpInlineAgain -> (let r = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeInlineAgain) (fun (_u : int) -> ((Vuna_dTarget_dNative_dInline.v_inlineDefs (mc4).f_NativeState_nsRecNames) (mc4).f_NativeState_nsDefs))) in { mc4 with f_NativeState_nsDefs = (B_dData_dTuple_dOps.v_firstOf r); f_NativeState_nsChanged = (B_dData_dTuple_dOps.v_secondOf r) })
  | C_NativePass_NpDevirt -> (let r = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeDevirt) (fun (_u : int) -> ((Vuna_dTarget_dNative_dDevirt.v_devirtualizeDefs mc0) (mc4).f_NativeState_nsDefs))) in { mc4 with f_NativeState_nsDefs = (B_dData_dTuple_dOps.v_firstOf r); f_NativeState_nsChanged = (if (mc4).f_NativeState_nsChanged then true else (B_dData_dTuple_dOps.v_secondOf r)) })
  | C_NativePass_NpInline -> (let r = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeInline) (fun (_u : int) -> ((Vuna_dTarget_dNative_dInline.v_inlineDefs (mc4).f_NativeState_nsRecNames) (mc4).f_NativeState_nsDefs))) in { mc4 with f_NativeState_nsDefs = (B_dData_dTuple_dOps.v_firstOf r) })
  | C_NativePass_NpLsr -> (let ds = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeLsr) (fun (_u : int) -> (Vuna_dTarget_dNative_dInline.v_lsrDefs (mc4).f_NativeState_nsDefs))) in { mc4 with f_NativeState_nsDefs = ds; f_NativeState_nsRecNames = ((Vuna_dTarget_dNative_dSpecialize.v_recursiveNamesWithClones (v_recursiveDefNames mc1)) ds) })
  | C_NativePass_NpSpecialize -> { mc4 with f_NativeState_nsDefs = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeSpecialize) (fun (_u : int) -> (Vuna_dTarget_dNative_dSpecialize.v_specializeDefs (mc4).f_NativeState_nsDefs))) }
  | C_NativePass_NpIrSimplify -> { mc4 with f_NativeState_nsDefs = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeIrSimplify) (fun (_u : int) -> ((Vuna_dIr_dSimplify.v_simplifyDefs mc0) (mc4).f_NativeState_nsDefs))) }
  | _ -> failwith "DT: impossible branch"
))

# 5045 "app/Vuna/Target/Native/Module.vuna"
let rec v_runNativePipeline = (fun (mc0 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrUnit) (mc2 : string Core.t_List) (mc3 : t_NativePass Core.t_List) (mc4 : t_NativeState) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__1733, dtb__1734) -> (let st1 = (((((v_runNativePass mc0) mc1) mc2) dtb__1733) mc4) in (let tailP = (((((v_runNativePipeline mc0) mc1) mc2) dtb__1734) st1) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf tailP); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_nativePassSpec dtb__1733); B_dData_dTuple.f_Tuple2_t2_u1 = (st1).f_NativeState_nsDefs }, (B_dData_dTuple_dOps.v_secondOf tailP))) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 5053 "app/Vuna/Target/Native/Module.vuna"
let v_buildWithDump = (fun (level : Vuna_dIr_dPassTable.t_OptLevel) (fullChecks : bool) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (dump : string B_dData_dMaybe.t_Maybe) -> (let program0 = (Vuna_dIr_dSynthetic.v_stripRtLocsProgram program) in (let unit0 = (Vuna_dIr_dModel.v_irProgUnitOf program0) in (let defs0 = ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (unit0).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (match (unit0).Vuna_dIr_dModel.f_IrUnit_irUnitEntry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: no main definition"))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1735) -> (let mainName = (Vuna_dIr_dModel.v_irEntryMainOf dtb__1735) in (let runMainM = (if (Vuna_dIr_dModel.v_irEntryIsActionOf dtb__1735) then (Vuna_dIr_dModel.v_irEntryRunMainOf dtb__1735) else B_dData_dMaybe.C_Maybe_Nothing) in (match ((v_findDef mainName) defs0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: main definition not found"))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1736) -> (if ((Vuna_dIr_dModel.v_irDefArity dtb__1736) <> 0) then (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: main must be a zero-argument value")))))) else (let kindM = (if printResult then (v_entryShowKind (Vuna_dIr_dModel.v_irEntryShowOf dtb__1735)) else (B_dData_dMaybe.C_Maybe_Just ("none"))) in (match kindM with
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: custom Show entry is not supported yet"))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1737) -> (let baseSeeds = (match runMainM with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1750) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (mainName, (Core.C_List__x58__x58_ (dtb__1750, Core.C_List_Nil))))) (Vuna_dIr_dModel.v_irEntryHandlersOf dtb__1735))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (mainName, Core.C_List_Nil))) (Vuna_dIr_dModel.v_irEntryHandlersOf dtb__1735))
  | _ -> failwith "DT: impossible branch"
) in (let seeds0 = (if (dtb__1737 = "float") then (Core.C_List__x58__x58_ (v_floatRenderName, baseSeeds)) else baseSeeds) in (let reachPre = ((Vuna_dIr_dAnalysis.v_reachableDefs seeds0) defs0) in (let directOn = (Core.v_not (v_anyDefHasEffectOp reachPre)) in (let probeLowered = (if directOn then B_dData_dMaybe.C_Maybe_Nothing else ((Vuna_dTarget_dNative_dDirectEffect.v_lowerFromSeeds seeds0) reachPre)) in (let fuseEffects = (B_dData_dMaybe.v_isJust probeLowered) in (let fuseDirect = (if directOn then true else fuseEffects) in (let unit = (if fuseDirect then ((Vuna_dIr_dDirect.v_directUnit (fun (_u : string) -> B_dData_dMaybe.C_Maybe_Nothing)) unit0) else unit0) in (let defs = ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (unit).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (let reachFused = (if fuseDirect then ((((Vuna_dIr_dAnalysis.v_reachableDefsByRefs (fun (_u : string) -> false)) 0) seeds0) defs) else reachPre) in (let reLowered = (if fuseEffects then ((Vuna_dTarget_dNative_dDirectEffect.v_lowerFromSeeds seeds0) reachFused) else B_dData_dMaybe.C_Maybe_Nothing) in (let directLowered = (match reLowered with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1749) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1749))
  | B_dData_dMaybe.C_Maybe_Nothing -> probeLowered
  | _ -> failwith "DT: impossible branch"
) in (let directEffectOn = (B_dData_dMaybe.v_isJust directLowered) in (let machineOn = (if (if (Core.v_not directOn) then (Core.v_not directEffectOn) else false) then (Vuna_dIr_dCps.v_usesMachineLoop reachPre) else false) in (let seeds = (if machineOn then ((B_dData_dList.v_append Vuna_dIr_dCps.v_machineSeedRoots) seeds0) else seeds0) in (let ordered = (match directLowered with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1748) -> dtb__1748
  | B_dData_dMaybe.C_Maybe_Nothing -> (if machineOn then ((Vuna_dIr_dAnalysis.v_reachableDefs seeds) defs) else (if directOn then reachFused else reachPre))
  | _ -> failwith "DT: impossible branch"
) in (let cpsIn = (if directOn then (Vuna_dIr_dTailMark.v_annotateDefs ((B_dData_dList.v_map Vuna_dIr_dSynthetic.v_effCaseToLetDef) ordered)) else (match directLowered with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1747) -> (Vuna_dIr_dTailMark.v_annotateDefs ((B_dData_dList.v_map Vuna_dIr_dSynthetic.v_effCaseToLetDef) ordered))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeCps) (fun (_u : int) -> (Vuna_dIr_dCps.v_cpsDefsMachine ordered)))
  | _ -> failwith "DT: impossible branch"
)) in (match cpsIn with
  | B_dData_dResult.C_Result_Err (dtb__1738) -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported (dtb__1738))))))
  | B_dData_dResult.C_Result_Ok (dtb__1739) -> (let shared = ((Vuna_dIr_dModel.v_irProgSharedOf program)).Vuna_dIr_dModel.f_IrShared_irSharedRecordFields in (let st0 = { f_NativeState_nsDefs = dtb__1739; f_NativeState_nsRecNames = (v_recursiveDefNames unit); f_NativeState_nsChanged = false; f_NativeState_nsAccNames = Core.C_List_Nil; f_NativeState_nsPruned = dtb__1739; f_NativeState_nsAliased = dtb__1739 } in (let pipeline = (((((v_runNativePipeline shared) unit) seeds) (v_nativePipeline level)) st0) in (let endSt = (B_dData_dTuple_dOps.v_firstOf pipeline) in (let cpsFloatLets = (endSt).f_NativeState_nsDefs in (let cpsOrdered = (endSt).f_NativeState_nsPruned in (let cpsAliased = (endSt).f_NativeState_nsAliased in (let recNamesAll = ((B_dData_dList.v_append (endSt).f_NativeState_nsAccNames) (endSt).f_NativeState_nsRecNames) in (let stages = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_nativeCps; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1739 }, (B_dData_dTuple_dOps.v_secondOf pipeline))) in (let pools = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeReach) (fun (_u : int) -> (v_modulePools cpsOrdered))) in (let fpools = (v_moduleFloatPools cpsOrdered) in (let allocs = (v_allocatingDefNames cpsAliased) in (let threaded = (v_defsUseThread cpsFloatLets) in (let pfacts = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeParams) (fun (_u : int) -> (Vuna_dTarget_dNative_dParams.v_paramFactsOf cpsFloatLets))) in (let obsSites = ((Vuna_dIr_dModel.v_irProgSharedOf program)).Vuna_dIr_dModel.f_IrShared_irSharedUsesObs in (let siteCount = (B_dData_dList.v_length cpsFloatLets) in (let obsSiteRodata = (if obsSites then ((v_mapIdx (fun (i : int) (d : Vuna_dIr_dModel.t_IrDef) -> { Vuna_dTarget_dNative_dModel.f_NativeRodata_nrLabel = (Vuna_dTarget_dNative_dAbi.v_nativeDataLabel (v_allocNameLabel i)); Vuna_dTarget_dNative_dModel.f_NativeRodata_nrText = ((Vuna_dIr_dModel.v_irDefName d) ^ (Core.dtp_pack (Core.C_List__x58__x58_ (0, Core.C_List_Nil)))) })) cpsFloatLets) else Core.C_List_Nil) in (let obsSiteBss = (if obsSites then (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel = Vuna_dTarget_dNative_dAbi.v_allocCountsLabel; Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize = (8 * siteCount); Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign = 8 }, Core.C_List_Nil)) else Core.C_List_Nil) in ((((v_withStageChecks fullChecks) stages) ordered) (fun (_u : int) -> (match dump with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1740) -> (match ((v_stageDefs dtb__1740) stages) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1741) -> (C_NativeBuildResult_NativeBuildDump (dtb__1741))
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported (("unknown pass: " ^ dtb__1740)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((match ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeEmit) (fun (_u : int) -> (((((((((((((v_genDefs cpsFloatLets) pools) fpools) recNamesAll) allocs) (unit).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls) Core.C_List_Nil) threaded) pfacts) obsSites) cpsFloatLets) Core.C_List_Nil) Core.C_List_Nil))) with
  | C_NRes_NFail (dtb__1742) -> (Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (((Vuna_dTarget_dNative_dAudit.v_nativeAuditEnrich dtb__1742) cpsOrdered)))
  | C_NRes_NOk (dtb__1743) -> (match dtb__1743 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1744; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1745; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1746 } -> (let statics = (v_dedupeClosures dtb__1746) in (let bridgeFuncs = ((v_nativeBridgeFuncs ((Vuna_dIr_dModel.v_irProgSharedOf program)).Vuna_dIr_dModel.f_IrShared_irSharedListFam) (unit).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls) in (let baseFuncs = (v_dedupeFuncs ((B_dData_dList.v_append bridgeFuncs) ((B_dData_dList.v_append Vuna_dTarget_dNative_dRuntime.v_nativeRtFuncs) dtb__1744))) in (let printerSeeds = (if (dtb__1737 = "bool") then (Core.C_List__x58__x58_ ("rt_print_bool", Core.C_List_Nil)) else (if (dtb__1737 = "str") then (Core.C_List__x58__x58_ ("rt_show_str", (Core.C_List__x58__x58_ ("rt_print_str", Core.C_List_Nil)))) else (if (dtb__1737 = "float") then (Core.C_List__x58__x58_ ("rt_print_str", Core.C_List_Nil)) else (Core.C_List__x58__x58_ ("rt_print_int", Core.C_List_Nil))))) in (let renderSeeds = ((B_dData_dList.v_append ((B_dData_dList.v_map v_nativeFuncLabelOf) dtb__1744)) printerSeeds) in (let needs = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeInit) (fun (_u : int) -> ((v_initNeeds baseFuncs) ((v_reachFuncLabels baseFuncs) renderSeeds)))) in (let start = (((((((((v_startFunc printResult) dtb__1737) mainName) runMainM) (Vuna_dIr_dModel.v_irEntryHandlersOf dtb__1735)) ((v_cafOrderOf mainName) cpsOrdered)) needs) obsSites) siteCount) in (let liveFinal = ((v_reachFuncLabels baseFuncs) ((B_dData_dList.v_append renderSeeds) (v_funcLabelRefs start))) in (let keptFuncs = ((B_dData_dList.v_filter (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_memName (v_nativeFuncLabelOf f)) liveFinal))) baseFuncs) in (let moduleLits = ((B_dData_dList.v_map (fun (p : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dString.v_split ".") (B_dData_dTuple_dOps.v_firstOf p)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_poolItems (B_dData_dTuple_dOps.v_secondOf p)) })) pools) in (let moduleFloats = ((B_dData_dList.v_map (fun (p : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dString.v_split ".") (B_dData_dTuple_dOps.v_firstOf p)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_floatPoolItems (B_dData_dTuple_dOps.v_secondOf p)) })) fpools) in (let drift = (((Core.v__x47__x61_ B_dClass_dEq.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Bool) (v_funcsScratchAccess keptFuncs)) (needs).f_InitNeeds_inScratch) in (let usesObs = ((B_dData_dList.v_anyMem ((B_dData_dList.v_map v_nativeFuncLabelOf) keptFuncs)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_level"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_mem_tick"), Core.C_List_Nil))))) in (let obsBssAll = (if usesObs then Vuna_dTarget_dNative_dObsRuntime.v_obsBss else Core.C_List_Nil) in (let obsRodataAll = (if usesObs then Vuna_dTarget_dNative_dObsRuntime.v_obsRodata else Core.C_List_Nil) in (if drift then (Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: internal: scratch gating drifted")))) else (Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk ({ Vuna_dTarget_dNative_dModel.f_NativeProgram_npRodata = ((B_dData_dList.v_append Vuna_dTarget_dNative_dRuntime.v_nativeRodata) ((B_dData_dList.v_append obsRodataAll) obsSiteRodata)); Vuna_dTarget_dNative_dModel.f_NativeProgram_npBss = ((B_dData_dList.v_append Vuna_dTarget_dNative_dRuntime.v_nativeBss) ((B_dData_dList.v_append obsBssAll) ((B_dData_dList.v_append obsSiteBss) (v_cafBssOf cpsOrdered)))); Vuna_dTarget_dNative_dModel.f_NativeProgram_npClosures = statics; Vuna_dTarget_dNative_dModel.f_NativeProgram_npFuncs = ((B_dData_dList.v_append keptFuncs) (Core.C_List__x58__x58_ (start, Core.C_List_Nil))); Vuna_dTarget_dNative_dModel.f_NativeProgram_npModuleLits = moduleLits; Vuna_dTarget_dNative_dModel.f_NativeProgram_npModuleFloats = moduleFloats }))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))

# 4766 "app/Vuna/Target/Native/Module.vuna"
let v_buildWithLevel = (fun (level : Vuna_dIr_dPassTable.t_OptLevel) (fullChecks : bool) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) -> (match (((((v_buildWithDump level) fullChecks) program) printResult) B_dData_dMaybe.C_Maybe_Nothing) with
  | C_NativeBuildResult_NativeBuildOutcome (dtb__1751) -> dtb__1751
  | C_NativeBuildResult_NativeBuildDump (dtb__1752) -> (Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: internal: dump result leaked into build"))))
  | _ -> failwith "DT: impossible branch"
))

# 4763 "app/Vuna/Target/Native/Module.vuna"
let v_buildWith = (fun (fullChecks : bool) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) -> ((((v_buildWithLevel Vuna_dIr_dPassTable.C_OptLevel_Opt2) fullChecks) program) printResult))

# 4759 "app/Vuna/Target/Native/Module.vuna"
let v_build = (fun (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) -> (((v_buildWith false) program) printResult))

# 4777 "app/Vuna/Target/Native/Module.vuna"
let v_buildDumpLevel = (fun (level : Vuna_dIr_dPassTable.t_OptLevel) (program : Vuna_dIr_dModel.t_IrProgram) (name : string) -> (match (((((v_buildWithDump level) false) program) false) (B_dData_dMaybe.C_Maybe_Just (name))) with
  | C_NativeBuildResult_NativeBuildDump (dtb__1753) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1753))
  | C_NativeBuildResult_NativeBuildOutcome (dtb__1754) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 4774 "app/Vuna/Target/Native/Module.vuna"
let v_buildDump = (fun (program : Vuna_dIr_dModel.t_IrProgram) (name : string) -> (((v_buildDumpLevel Vuna_dIr_dPassTable.C_OptLevel_Opt2) program) name))

# 127 "app/Vuna/Target/Native/Module.vuna"
let v_fgDefs = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1755; f_FGen_fgPool = dtb__1756; f_FGen_fgFloats = dtb__1757; f_FGen_fgSlots = dtb__1758; f_FGen_fgSlotCls = dtb__1759; f_FGen_fgFams = dtb__1760; f_FGen_fgNextSlot = dtb__1761; f_FGen_fgNextLabel = dtb__1762; f_FGen_fgLams = dtb__1763; f_FGen_fgTailRoom = dtb__1764; f_FGen_fgModule = dtb__1765; f_FGen_fgOwner = dtb__1766; f_FGen_fgSelfLabel = dtb__1767; f_FGen_fgSelfLoop = dtb__1768; f_FGen_fgSelfParams = dtb__1769; f_FGen_fgSelfBinds = dtb__1770; f_FGen_fgRanges = dtb__1771; f_FGen_fgStatics = dtb__1772; f_FGen_fgKnown = dtb__1773; f_FGen_fgReenter = dtb__1774; f_FGen_fgDirtySlots = dtb__1775; f_FGen_fgFloatBinds = dtb__1776; f_FGen_fgFloatRegs = dtb__1777; f_FGen_fgFloatSlotRegs = dtb__1778; f_FGen_fgAllowDirty = dtb__1779; f_FGen_fgThreaded = dtb__1780; f_FGen_fgReads = dtb__1781; f_FGen_fgObsSites = dtb__1782; f_FGen_fgOwnerIdx = dtb__1783 } -> dtb__1755
  | _ -> failwith "DT: impossible branch"
))

# 128 "app/Vuna/Target/Native/Module.vuna"
let v_fgPool = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1784; f_FGen_fgPool = dtb__1785; f_FGen_fgFloats = dtb__1786; f_FGen_fgSlots = dtb__1787; f_FGen_fgSlotCls = dtb__1788; f_FGen_fgFams = dtb__1789; f_FGen_fgNextSlot = dtb__1790; f_FGen_fgNextLabel = dtb__1791; f_FGen_fgLams = dtb__1792; f_FGen_fgTailRoom = dtb__1793; f_FGen_fgModule = dtb__1794; f_FGen_fgOwner = dtb__1795; f_FGen_fgSelfLabel = dtb__1796; f_FGen_fgSelfLoop = dtb__1797; f_FGen_fgSelfParams = dtb__1798; f_FGen_fgSelfBinds = dtb__1799; f_FGen_fgRanges = dtb__1800; f_FGen_fgStatics = dtb__1801; f_FGen_fgKnown = dtb__1802; f_FGen_fgReenter = dtb__1803; f_FGen_fgDirtySlots = dtb__1804; f_FGen_fgFloatBinds = dtb__1805; f_FGen_fgFloatRegs = dtb__1806; f_FGen_fgFloatSlotRegs = dtb__1807; f_FGen_fgAllowDirty = dtb__1808; f_FGen_fgThreaded = dtb__1809; f_FGen_fgReads = dtb__1810; f_FGen_fgObsSites = dtb__1811; f_FGen_fgOwnerIdx = dtb__1812 } -> dtb__1785
  | _ -> failwith "DT: impossible branch"
))

# 130 "app/Vuna/Target/Native/Module.vuna"
let v_fgFloats = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1813; f_FGen_fgPool = dtb__1814; f_FGen_fgFloats = dtb__1815; f_FGen_fgSlots = dtb__1816; f_FGen_fgSlotCls = dtb__1817; f_FGen_fgFams = dtb__1818; f_FGen_fgNextSlot = dtb__1819; f_FGen_fgNextLabel = dtb__1820; f_FGen_fgLams = dtb__1821; f_FGen_fgTailRoom = dtb__1822; f_FGen_fgModule = dtb__1823; f_FGen_fgOwner = dtb__1824; f_FGen_fgSelfLabel = dtb__1825; f_FGen_fgSelfLoop = dtb__1826; f_FGen_fgSelfParams = dtb__1827; f_FGen_fgSelfBinds = dtb__1828; f_FGen_fgRanges = dtb__1829; f_FGen_fgStatics = dtb__1830; f_FGen_fgKnown = dtb__1831; f_FGen_fgReenter = dtb__1832; f_FGen_fgDirtySlots = dtb__1833; f_FGen_fgFloatBinds = dtb__1834; f_FGen_fgFloatRegs = dtb__1835; f_FGen_fgFloatSlotRegs = dtb__1836; f_FGen_fgAllowDirty = dtb__1837; f_FGen_fgThreaded = dtb__1838; f_FGen_fgReads = dtb__1839; f_FGen_fgObsSites = dtb__1840; f_FGen_fgOwnerIdx = dtb__1841 } -> dtb__1815
  | _ -> failwith "DT: impossible branch"
))

# 131 "app/Vuna/Target/Native/Module.vuna"
let v_fgSlots = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1842; f_FGen_fgPool = dtb__1843; f_FGen_fgFloats = dtb__1844; f_FGen_fgSlots = dtb__1845; f_FGen_fgSlotCls = dtb__1846; f_FGen_fgFams = dtb__1847; f_FGen_fgNextSlot = dtb__1848; f_FGen_fgNextLabel = dtb__1849; f_FGen_fgLams = dtb__1850; f_FGen_fgTailRoom = dtb__1851; f_FGen_fgModule = dtb__1852; f_FGen_fgOwner = dtb__1853; f_FGen_fgSelfLabel = dtb__1854; f_FGen_fgSelfLoop = dtb__1855; f_FGen_fgSelfParams = dtb__1856; f_FGen_fgSelfBinds = dtb__1857; f_FGen_fgRanges = dtb__1858; f_FGen_fgStatics = dtb__1859; f_FGen_fgKnown = dtb__1860; f_FGen_fgReenter = dtb__1861; f_FGen_fgDirtySlots = dtb__1862; f_FGen_fgFloatBinds = dtb__1863; f_FGen_fgFloatRegs = dtb__1864; f_FGen_fgFloatSlotRegs = dtb__1865; f_FGen_fgAllowDirty = dtb__1866; f_FGen_fgThreaded = dtb__1867; f_FGen_fgReads = dtb__1868; f_FGen_fgObsSites = dtb__1869; f_FGen_fgOwnerIdx = dtb__1870 } -> dtb__1845
  | _ -> failwith "DT: impossible branch"
))

# 134 "app/Vuna/Target/Native/Module.vuna"
let v_fgSlotCls = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1871; f_FGen_fgPool = dtb__1872; f_FGen_fgFloats = dtb__1873; f_FGen_fgSlots = dtb__1874; f_FGen_fgSlotCls = dtb__1875; f_FGen_fgFams = dtb__1876; f_FGen_fgNextSlot = dtb__1877; f_FGen_fgNextLabel = dtb__1878; f_FGen_fgLams = dtb__1879; f_FGen_fgTailRoom = dtb__1880; f_FGen_fgModule = dtb__1881; f_FGen_fgOwner = dtb__1882; f_FGen_fgSelfLabel = dtb__1883; f_FGen_fgSelfLoop = dtb__1884; f_FGen_fgSelfParams = dtb__1885; f_FGen_fgSelfBinds = dtb__1886; f_FGen_fgRanges = dtb__1887; f_FGen_fgStatics = dtb__1888; f_FGen_fgKnown = dtb__1889; f_FGen_fgReenter = dtb__1890; f_FGen_fgDirtySlots = dtb__1891; f_FGen_fgFloatBinds = dtb__1892; f_FGen_fgFloatRegs = dtb__1893; f_FGen_fgFloatSlotRegs = dtb__1894; f_FGen_fgAllowDirty = dtb__1895; f_FGen_fgThreaded = dtb__1896; f_FGen_fgReads = dtb__1897; f_FGen_fgObsSites = dtb__1898; f_FGen_fgOwnerIdx = dtb__1899 } -> dtb__1875
  | _ -> failwith "DT: impossible branch"
))

# 135 "app/Vuna/Target/Native/Module.vuna"
let v_fgFams = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1900; f_FGen_fgPool = dtb__1901; f_FGen_fgFloats = dtb__1902; f_FGen_fgSlots = dtb__1903; f_FGen_fgSlotCls = dtb__1904; f_FGen_fgFams = dtb__1905; f_FGen_fgNextSlot = dtb__1906; f_FGen_fgNextLabel = dtb__1907; f_FGen_fgLams = dtb__1908; f_FGen_fgTailRoom = dtb__1909; f_FGen_fgModule = dtb__1910; f_FGen_fgOwner = dtb__1911; f_FGen_fgSelfLabel = dtb__1912; f_FGen_fgSelfLoop = dtb__1913; f_FGen_fgSelfParams = dtb__1914; f_FGen_fgSelfBinds = dtb__1915; f_FGen_fgRanges = dtb__1916; f_FGen_fgStatics = dtb__1917; f_FGen_fgKnown = dtb__1918; f_FGen_fgReenter = dtb__1919; f_FGen_fgDirtySlots = dtb__1920; f_FGen_fgFloatBinds = dtb__1921; f_FGen_fgFloatRegs = dtb__1922; f_FGen_fgFloatSlotRegs = dtb__1923; f_FGen_fgAllowDirty = dtb__1924; f_FGen_fgThreaded = dtb__1925; f_FGen_fgReads = dtb__1926; f_FGen_fgObsSites = dtb__1927; f_FGen_fgOwnerIdx = dtb__1928 } -> dtb__1905
  | _ -> failwith "DT: impossible branch"
))

# 136 "app/Vuna/Target/Native/Module.vuna"
let v_fgNextSlot = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1929; f_FGen_fgPool = dtb__1930; f_FGen_fgFloats = dtb__1931; f_FGen_fgSlots = dtb__1932; f_FGen_fgSlotCls = dtb__1933; f_FGen_fgFams = dtb__1934; f_FGen_fgNextSlot = dtb__1935; f_FGen_fgNextLabel = dtb__1936; f_FGen_fgLams = dtb__1937; f_FGen_fgTailRoom = dtb__1938; f_FGen_fgModule = dtb__1939; f_FGen_fgOwner = dtb__1940; f_FGen_fgSelfLabel = dtb__1941; f_FGen_fgSelfLoop = dtb__1942; f_FGen_fgSelfParams = dtb__1943; f_FGen_fgSelfBinds = dtb__1944; f_FGen_fgRanges = dtb__1945; f_FGen_fgStatics = dtb__1946; f_FGen_fgKnown = dtb__1947; f_FGen_fgReenter = dtb__1948; f_FGen_fgDirtySlots = dtb__1949; f_FGen_fgFloatBinds = dtb__1950; f_FGen_fgFloatRegs = dtb__1951; f_FGen_fgFloatSlotRegs = dtb__1952; f_FGen_fgAllowDirty = dtb__1953; f_FGen_fgThreaded = dtb__1954; f_FGen_fgReads = dtb__1955; f_FGen_fgObsSites = dtb__1956; f_FGen_fgOwnerIdx = dtb__1957 } -> dtb__1935
  | _ -> failwith "DT: impossible branch"
))

# 137 "app/Vuna/Target/Native/Module.vuna"
let v_fgNextLabel = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1958; f_FGen_fgPool = dtb__1959; f_FGen_fgFloats = dtb__1960; f_FGen_fgSlots = dtb__1961; f_FGen_fgSlotCls = dtb__1962; f_FGen_fgFams = dtb__1963; f_FGen_fgNextSlot = dtb__1964; f_FGen_fgNextLabel = dtb__1965; f_FGen_fgLams = dtb__1966; f_FGen_fgTailRoom = dtb__1967; f_FGen_fgModule = dtb__1968; f_FGen_fgOwner = dtb__1969; f_FGen_fgSelfLabel = dtb__1970; f_FGen_fgSelfLoop = dtb__1971; f_FGen_fgSelfParams = dtb__1972; f_FGen_fgSelfBinds = dtb__1973; f_FGen_fgRanges = dtb__1974; f_FGen_fgStatics = dtb__1975; f_FGen_fgKnown = dtb__1976; f_FGen_fgReenter = dtb__1977; f_FGen_fgDirtySlots = dtb__1978; f_FGen_fgFloatBinds = dtb__1979; f_FGen_fgFloatRegs = dtb__1980; f_FGen_fgFloatSlotRegs = dtb__1981; f_FGen_fgAllowDirty = dtb__1982; f_FGen_fgThreaded = dtb__1983; f_FGen_fgReads = dtb__1984; f_FGen_fgObsSites = dtb__1985; f_FGen_fgOwnerIdx = dtb__1986 } -> dtb__1965
  | _ -> failwith "DT: impossible branch"
))

# 139 "app/Vuna/Target/Native/Module.vuna"
let v_fgLams = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1987; f_FGen_fgPool = dtb__1988; f_FGen_fgFloats = dtb__1989; f_FGen_fgSlots = dtb__1990; f_FGen_fgSlotCls = dtb__1991; f_FGen_fgFams = dtb__1992; f_FGen_fgNextSlot = dtb__1993; f_FGen_fgNextLabel = dtb__1994; f_FGen_fgLams = dtb__1995; f_FGen_fgTailRoom = dtb__1996; f_FGen_fgModule = dtb__1997; f_FGen_fgOwner = dtb__1998; f_FGen_fgSelfLabel = dtb__1999; f_FGen_fgSelfLoop = dtb__2000; f_FGen_fgSelfParams = dtb__2001; f_FGen_fgSelfBinds = dtb__2002; f_FGen_fgRanges = dtb__2003; f_FGen_fgStatics = dtb__2004; f_FGen_fgKnown = dtb__2005; f_FGen_fgReenter = dtb__2006; f_FGen_fgDirtySlots = dtb__2007; f_FGen_fgFloatBinds = dtb__2008; f_FGen_fgFloatRegs = dtb__2009; f_FGen_fgFloatSlotRegs = dtb__2010; f_FGen_fgAllowDirty = dtb__2011; f_FGen_fgThreaded = dtb__2012; f_FGen_fgReads = dtb__2013; f_FGen_fgObsSites = dtb__2014; f_FGen_fgOwnerIdx = dtb__2015 } -> dtb__1995
  | _ -> failwith "DT: impossible branch"
))

# 142 "app/Vuna/Target/Native/Module.vuna"
let v_fgTailRoom = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2016; f_FGen_fgPool = dtb__2017; f_FGen_fgFloats = dtb__2018; f_FGen_fgSlots = dtb__2019; f_FGen_fgSlotCls = dtb__2020; f_FGen_fgFams = dtb__2021; f_FGen_fgNextSlot = dtb__2022; f_FGen_fgNextLabel = dtb__2023; f_FGen_fgLams = dtb__2024; f_FGen_fgTailRoom = dtb__2025; f_FGen_fgModule = dtb__2026; f_FGen_fgOwner = dtb__2027; f_FGen_fgSelfLabel = dtb__2028; f_FGen_fgSelfLoop = dtb__2029; f_FGen_fgSelfParams = dtb__2030; f_FGen_fgSelfBinds = dtb__2031; f_FGen_fgRanges = dtb__2032; f_FGen_fgStatics = dtb__2033; f_FGen_fgKnown = dtb__2034; f_FGen_fgReenter = dtb__2035; f_FGen_fgDirtySlots = dtb__2036; f_FGen_fgFloatBinds = dtb__2037; f_FGen_fgFloatRegs = dtb__2038; f_FGen_fgFloatSlotRegs = dtb__2039; f_FGen_fgAllowDirty = dtb__2040; f_FGen_fgThreaded = dtb__2041; f_FGen_fgReads = dtb__2042; f_FGen_fgObsSites = dtb__2043; f_FGen_fgOwnerIdx = dtb__2044 } -> dtb__2025
  | _ -> failwith "DT: impossible branch"
))

# 144 "app/Vuna/Target/Native/Module.vuna"
let v_fgModule = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2045; f_FGen_fgPool = dtb__2046; f_FGen_fgFloats = dtb__2047; f_FGen_fgSlots = dtb__2048; f_FGen_fgSlotCls = dtb__2049; f_FGen_fgFams = dtb__2050; f_FGen_fgNextSlot = dtb__2051; f_FGen_fgNextLabel = dtb__2052; f_FGen_fgLams = dtb__2053; f_FGen_fgTailRoom = dtb__2054; f_FGen_fgModule = dtb__2055; f_FGen_fgOwner = dtb__2056; f_FGen_fgSelfLabel = dtb__2057; f_FGen_fgSelfLoop = dtb__2058; f_FGen_fgSelfParams = dtb__2059; f_FGen_fgSelfBinds = dtb__2060; f_FGen_fgRanges = dtb__2061; f_FGen_fgStatics = dtb__2062; f_FGen_fgKnown = dtb__2063; f_FGen_fgReenter = dtb__2064; f_FGen_fgDirtySlots = dtb__2065; f_FGen_fgFloatBinds = dtb__2066; f_FGen_fgFloatRegs = dtb__2067; f_FGen_fgFloatSlotRegs = dtb__2068; f_FGen_fgAllowDirty = dtb__2069; f_FGen_fgThreaded = dtb__2070; f_FGen_fgReads = dtb__2071; f_FGen_fgObsSites = dtb__2072; f_FGen_fgOwnerIdx = dtb__2073 } -> dtb__2055
  | _ -> failwith "DT: impossible branch"
))

# 146 "app/Vuna/Target/Native/Module.vuna"
let v_fgOwner = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2074; f_FGen_fgPool = dtb__2075; f_FGen_fgFloats = dtb__2076; f_FGen_fgSlots = dtb__2077; f_FGen_fgSlotCls = dtb__2078; f_FGen_fgFams = dtb__2079; f_FGen_fgNextSlot = dtb__2080; f_FGen_fgNextLabel = dtb__2081; f_FGen_fgLams = dtb__2082; f_FGen_fgTailRoom = dtb__2083; f_FGen_fgModule = dtb__2084; f_FGen_fgOwner = dtb__2085; f_FGen_fgSelfLabel = dtb__2086; f_FGen_fgSelfLoop = dtb__2087; f_FGen_fgSelfParams = dtb__2088; f_FGen_fgSelfBinds = dtb__2089; f_FGen_fgRanges = dtb__2090; f_FGen_fgStatics = dtb__2091; f_FGen_fgKnown = dtb__2092; f_FGen_fgReenter = dtb__2093; f_FGen_fgDirtySlots = dtb__2094; f_FGen_fgFloatBinds = dtb__2095; f_FGen_fgFloatRegs = dtb__2096; f_FGen_fgFloatSlotRegs = dtb__2097; f_FGen_fgAllowDirty = dtb__2098; f_FGen_fgThreaded = dtb__2099; f_FGen_fgReads = dtb__2100; f_FGen_fgObsSites = dtb__2101; f_FGen_fgOwnerIdx = dtb__2102 } -> dtb__2085
  | _ -> failwith "DT: impossible branch"
))

# 148 "app/Vuna/Target/Native/Module.vuna"
let v_fgSelfLabel = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2103; f_FGen_fgPool = dtb__2104; f_FGen_fgFloats = dtb__2105; f_FGen_fgSlots = dtb__2106; f_FGen_fgSlotCls = dtb__2107; f_FGen_fgFams = dtb__2108; f_FGen_fgNextSlot = dtb__2109; f_FGen_fgNextLabel = dtb__2110; f_FGen_fgLams = dtb__2111; f_FGen_fgTailRoom = dtb__2112; f_FGen_fgModule = dtb__2113; f_FGen_fgOwner = dtb__2114; f_FGen_fgSelfLabel = dtb__2115; f_FGen_fgSelfLoop = dtb__2116; f_FGen_fgSelfParams = dtb__2117; f_FGen_fgSelfBinds = dtb__2118; f_FGen_fgRanges = dtb__2119; f_FGen_fgStatics = dtb__2120; f_FGen_fgKnown = dtb__2121; f_FGen_fgReenter = dtb__2122; f_FGen_fgDirtySlots = dtb__2123; f_FGen_fgFloatBinds = dtb__2124; f_FGen_fgFloatRegs = dtb__2125; f_FGen_fgFloatSlotRegs = dtb__2126; f_FGen_fgAllowDirty = dtb__2127; f_FGen_fgThreaded = dtb__2128; f_FGen_fgReads = dtb__2129; f_FGen_fgObsSites = dtb__2130; f_FGen_fgOwnerIdx = dtb__2131 } -> dtb__2115
  | _ -> failwith "DT: impossible branch"
))

# 150 "app/Vuna/Target/Native/Module.vuna"
let v_fgSelfLoop = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2132; f_FGen_fgPool = dtb__2133; f_FGen_fgFloats = dtb__2134; f_FGen_fgSlots = dtb__2135; f_FGen_fgSlotCls = dtb__2136; f_FGen_fgFams = dtb__2137; f_FGen_fgNextSlot = dtb__2138; f_FGen_fgNextLabel = dtb__2139; f_FGen_fgLams = dtb__2140; f_FGen_fgTailRoom = dtb__2141; f_FGen_fgModule = dtb__2142; f_FGen_fgOwner = dtb__2143; f_FGen_fgSelfLabel = dtb__2144; f_FGen_fgSelfLoop = dtb__2145; f_FGen_fgSelfParams = dtb__2146; f_FGen_fgSelfBinds = dtb__2147; f_FGen_fgRanges = dtb__2148; f_FGen_fgStatics = dtb__2149; f_FGen_fgKnown = dtb__2150; f_FGen_fgReenter = dtb__2151; f_FGen_fgDirtySlots = dtb__2152; f_FGen_fgFloatBinds = dtb__2153; f_FGen_fgFloatRegs = dtb__2154; f_FGen_fgFloatSlotRegs = dtb__2155; f_FGen_fgAllowDirty = dtb__2156; f_FGen_fgThreaded = dtb__2157; f_FGen_fgReads = dtb__2158; f_FGen_fgObsSites = dtb__2159; f_FGen_fgOwnerIdx = dtb__2160 } -> dtb__2145
  | _ -> failwith "DT: impossible branch"
))

# 152 "app/Vuna/Target/Native/Module.vuna"
let v_fgSelfParams = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2161; f_FGen_fgPool = dtb__2162; f_FGen_fgFloats = dtb__2163; f_FGen_fgSlots = dtb__2164; f_FGen_fgSlotCls = dtb__2165; f_FGen_fgFams = dtb__2166; f_FGen_fgNextSlot = dtb__2167; f_FGen_fgNextLabel = dtb__2168; f_FGen_fgLams = dtb__2169; f_FGen_fgTailRoom = dtb__2170; f_FGen_fgModule = dtb__2171; f_FGen_fgOwner = dtb__2172; f_FGen_fgSelfLabel = dtb__2173; f_FGen_fgSelfLoop = dtb__2174; f_FGen_fgSelfParams = dtb__2175; f_FGen_fgSelfBinds = dtb__2176; f_FGen_fgRanges = dtb__2177; f_FGen_fgStatics = dtb__2178; f_FGen_fgKnown = dtb__2179; f_FGen_fgReenter = dtb__2180; f_FGen_fgDirtySlots = dtb__2181; f_FGen_fgFloatBinds = dtb__2182; f_FGen_fgFloatRegs = dtb__2183; f_FGen_fgFloatSlotRegs = dtb__2184; f_FGen_fgAllowDirty = dtb__2185; f_FGen_fgThreaded = dtb__2186; f_FGen_fgReads = dtb__2187; f_FGen_fgObsSites = dtb__2188; f_FGen_fgOwnerIdx = dtb__2189 } -> dtb__2175
  | _ -> failwith "DT: impossible branch"
))

# 154 "app/Vuna/Target/Native/Module.vuna"
let v_fgSelfBinds = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2190; f_FGen_fgPool = dtb__2191; f_FGen_fgFloats = dtb__2192; f_FGen_fgSlots = dtb__2193; f_FGen_fgSlotCls = dtb__2194; f_FGen_fgFams = dtb__2195; f_FGen_fgNextSlot = dtb__2196; f_FGen_fgNextLabel = dtb__2197; f_FGen_fgLams = dtb__2198; f_FGen_fgTailRoom = dtb__2199; f_FGen_fgModule = dtb__2200; f_FGen_fgOwner = dtb__2201; f_FGen_fgSelfLabel = dtb__2202; f_FGen_fgSelfLoop = dtb__2203; f_FGen_fgSelfParams = dtb__2204; f_FGen_fgSelfBinds = dtb__2205; f_FGen_fgRanges = dtb__2206; f_FGen_fgStatics = dtb__2207; f_FGen_fgKnown = dtb__2208; f_FGen_fgReenter = dtb__2209; f_FGen_fgDirtySlots = dtb__2210; f_FGen_fgFloatBinds = dtb__2211; f_FGen_fgFloatRegs = dtb__2212; f_FGen_fgFloatSlotRegs = dtb__2213; f_FGen_fgAllowDirty = dtb__2214; f_FGen_fgThreaded = dtb__2215; f_FGen_fgReads = dtb__2216; f_FGen_fgObsSites = dtb__2217; f_FGen_fgOwnerIdx = dtb__2218 } -> dtb__2205
  | _ -> failwith "DT: impossible branch"
))

# 156 "app/Vuna/Target/Native/Module.vuna"
let v_fgRanges = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2219; f_FGen_fgPool = dtb__2220; f_FGen_fgFloats = dtb__2221; f_FGen_fgSlots = dtb__2222; f_FGen_fgSlotCls = dtb__2223; f_FGen_fgFams = dtb__2224; f_FGen_fgNextSlot = dtb__2225; f_FGen_fgNextLabel = dtb__2226; f_FGen_fgLams = dtb__2227; f_FGen_fgTailRoom = dtb__2228; f_FGen_fgModule = dtb__2229; f_FGen_fgOwner = dtb__2230; f_FGen_fgSelfLabel = dtb__2231; f_FGen_fgSelfLoop = dtb__2232; f_FGen_fgSelfParams = dtb__2233; f_FGen_fgSelfBinds = dtb__2234; f_FGen_fgRanges = dtb__2235; f_FGen_fgStatics = dtb__2236; f_FGen_fgKnown = dtb__2237; f_FGen_fgReenter = dtb__2238; f_FGen_fgDirtySlots = dtb__2239; f_FGen_fgFloatBinds = dtb__2240; f_FGen_fgFloatRegs = dtb__2241; f_FGen_fgFloatSlotRegs = dtb__2242; f_FGen_fgAllowDirty = dtb__2243; f_FGen_fgThreaded = dtb__2244; f_FGen_fgReads = dtb__2245; f_FGen_fgObsSites = dtb__2246; f_FGen_fgOwnerIdx = dtb__2247 } -> dtb__2235
  | _ -> failwith "DT: impossible branch"
))

# 158 "app/Vuna/Target/Native/Module.vuna"
let v_fgStatics = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2248; f_FGen_fgPool = dtb__2249; f_FGen_fgFloats = dtb__2250; f_FGen_fgSlots = dtb__2251; f_FGen_fgSlotCls = dtb__2252; f_FGen_fgFams = dtb__2253; f_FGen_fgNextSlot = dtb__2254; f_FGen_fgNextLabel = dtb__2255; f_FGen_fgLams = dtb__2256; f_FGen_fgTailRoom = dtb__2257; f_FGen_fgModule = dtb__2258; f_FGen_fgOwner = dtb__2259; f_FGen_fgSelfLabel = dtb__2260; f_FGen_fgSelfLoop = dtb__2261; f_FGen_fgSelfParams = dtb__2262; f_FGen_fgSelfBinds = dtb__2263; f_FGen_fgRanges = dtb__2264; f_FGen_fgStatics = dtb__2265; f_FGen_fgKnown = dtb__2266; f_FGen_fgReenter = dtb__2267; f_FGen_fgDirtySlots = dtb__2268; f_FGen_fgFloatBinds = dtb__2269; f_FGen_fgFloatRegs = dtb__2270; f_FGen_fgFloatSlotRegs = dtb__2271; f_FGen_fgAllowDirty = dtb__2272; f_FGen_fgThreaded = dtb__2273; f_FGen_fgReads = dtb__2274; f_FGen_fgObsSites = dtb__2275; f_FGen_fgOwnerIdx = dtb__2276 } -> dtb__2265
  | _ -> failwith "DT: impossible branch"
))

# 161 "app/Vuna/Target/Native/Module.vuna"
let v_fgKnown = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2277; f_FGen_fgPool = dtb__2278; f_FGen_fgFloats = dtb__2279; f_FGen_fgSlots = dtb__2280; f_FGen_fgSlotCls = dtb__2281; f_FGen_fgFams = dtb__2282; f_FGen_fgNextSlot = dtb__2283; f_FGen_fgNextLabel = dtb__2284; f_FGen_fgLams = dtb__2285; f_FGen_fgTailRoom = dtb__2286; f_FGen_fgModule = dtb__2287; f_FGen_fgOwner = dtb__2288; f_FGen_fgSelfLabel = dtb__2289; f_FGen_fgSelfLoop = dtb__2290; f_FGen_fgSelfParams = dtb__2291; f_FGen_fgSelfBinds = dtb__2292; f_FGen_fgRanges = dtb__2293; f_FGen_fgStatics = dtb__2294; f_FGen_fgKnown = dtb__2295; f_FGen_fgReenter = dtb__2296; f_FGen_fgDirtySlots = dtb__2297; f_FGen_fgFloatBinds = dtb__2298; f_FGen_fgFloatRegs = dtb__2299; f_FGen_fgFloatSlotRegs = dtb__2300; f_FGen_fgAllowDirty = dtb__2301; f_FGen_fgThreaded = dtb__2302; f_FGen_fgReads = dtb__2303; f_FGen_fgObsSites = dtb__2304; f_FGen_fgOwnerIdx = dtb__2305 } -> dtb__2295
  | _ -> failwith "DT: impossible branch"
))

# 163 "app/Vuna/Target/Native/Module.vuna"
let v_fgReenter = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2306; f_FGen_fgPool = dtb__2307; f_FGen_fgFloats = dtb__2308; f_FGen_fgSlots = dtb__2309; f_FGen_fgSlotCls = dtb__2310; f_FGen_fgFams = dtb__2311; f_FGen_fgNextSlot = dtb__2312; f_FGen_fgNextLabel = dtb__2313; f_FGen_fgLams = dtb__2314; f_FGen_fgTailRoom = dtb__2315; f_FGen_fgModule = dtb__2316; f_FGen_fgOwner = dtb__2317; f_FGen_fgSelfLabel = dtb__2318; f_FGen_fgSelfLoop = dtb__2319; f_FGen_fgSelfParams = dtb__2320; f_FGen_fgSelfBinds = dtb__2321; f_FGen_fgRanges = dtb__2322; f_FGen_fgStatics = dtb__2323; f_FGen_fgKnown = dtb__2324; f_FGen_fgReenter = dtb__2325; f_FGen_fgDirtySlots = dtb__2326; f_FGen_fgFloatBinds = dtb__2327; f_FGen_fgFloatRegs = dtb__2328; f_FGen_fgFloatSlotRegs = dtb__2329; f_FGen_fgAllowDirty = dtb__2330; f_FGen_fgThreaded = dtb__2331; f_FGen_fgReads = dtb__2332; f_FGen_fgObsSites = dtb__2333; f_FGen_fgOwnerIdx = dtb__2334 } -> dtb__2325
  | _ -> failwith "DT: impossible branch"
))

# 165 "app/Vuna/Target/Native/Module.vuna"
let v_fgDirtySlots = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2335; f_FGen_fgPool = dtb__2336; f_FGen_fgFloats = dtb__2337; f_FGen_fgSlots = dtb__2338; f_FGen_fgSlotCls = dtb__2339; f_FGen_fgFams = dtb__2340; f_FGen_fgNextSlot = dtb__2341; f_FGen_fgNextLabel = dtb__2342; f_FGen_fgLams = dtb__2343; f_FGen_fgTailRoom = dtb__2344; f_FGen_fgModule = dtb__2345; f_FGen_fgOwner = dtb__2346; f_FGen_fgSelfLabel = dtb__2347; f_FGen_fgSelfLoop = dtb__2348; f_FGen_fgSelfParams = dtb__2349; f_FGen_fgSelfBinds = dtb__2350; f_FGen_fgRanges = dtb__2351; f_FGen_fgStatics = dtb__2352; f_FGen_fgKnown = dtb__2353; f_FGen_fgReenter = dtb__2354; f_FGen_fgDirtySlots = dtb__2355; f_FGen_fgFloatBinds = dtb__2356; f_FGen_fgFloatRegs = dtb__2357; f_FGen_fgFloatSlotRegs = dtb__2358; f_FGen_fgAllowDirty = dtb__2359; f_FGen_fgThreaded = dtb__2360; f_FGen_fgReads = dtb__2361; f_FGen_fgObsSites = dtb__2362; f_FGen_fgOwnerIdx = dtb__2363 } -> dtb__2355
  | _ -> failwith "DT: impossible branch"
))

# 168 "app/Vuna/Target/Native/Module.vuna"
let v_fgFloatBinds = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2364; f_FGen_fgPool = dtb__2365; f_FGen_fgFloats = dtb__2366; f_FGen_fgSlots = dtb__2367; f_FGen_fgSlotCls = dtb__2368; f_FGen_fgFams = dtb__2369; f_FGen_fgNextSlot = dtb__2370; f_FGen_fgNextLabel = dtb__2371; f_FGen_fgLams = dtb__2372; f_FGen_fgTailRoom = dtb__2373; f_FGen_fgModule = dtb__2374; f_FGen_fgOwner = dtb__2375; f_FGen_fgSelfLabel = dtb__2376; f_FGen_fgSelfLoop = dtb__2377; f_FGen_fgSelfParams = dtb__2378; f_FGen_fgSelfBinds = dtb__2379; f_FGen_fgRanges = dtb__2380; f_FGen_fgStatics = dtb__2381; f_FGen_fgKnown = dtb__2382; f_FGen_fgReenter = dtb__2383; f_FGen_fgDirtySlots = dtb__2384; f_FGen_fgFloatBinds = dtb__2385; f_FGen_fgFloatRegs = dtb__2386; f_FGen_fgFloatSlotRegs = dtb__2387; f_FGen_fgAllowDirty = dtb__2388; f_FGen_fgThreaded = dtb__2389; f_FGen_fgReads = dtb__2390; f_FGen_fgObsSites = dtb__2391; f_FGen_fgOwnerIdx = dtb__2392 } -> dtb__2385
  | _ -> failwith "DT: impossible branch"
))

# 171 "app/Vuna/Target/Native/Module.vuna"
let v_fgFloatRegs = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2393; f_FGen_fgPool = dtb__2394; f_FGen_fgFloats = dtb__2395; f_FGen_fgSlots = dtb__2396; f_FGen_fgSlotCls = dtb__2397; f_FGen_fgFams = dtb__2398; f_FGen_fgNextSlot = dtb__2399; f_FGen_fgNextLabel = dtb__2400; f_FGen_fgLams = dtb__2401; f_FGen_fgTailRoom = dtb__2402; f_FGen_fgModule = dtb__2403; f_FGen_fgOwner = dtb__2404; f_FGen_fgSelfLabel = dtb__2405; f_FGen_fgSelfLoop = dtb__2406; f_FGen_fgSelfParams = dtb__2407; f_FGen_fgSelfBinds = dtb__2408; f_FGen_fgRanges = dtb__2409; f_FGen_fgStatics = dtb__2410; f_FGen_fgKnown = dtb__2411; f_FGen_fgReenter = dtb__2412; f_FGen_fgDirtySlots = dtb__2413; f_FGen_fgFloatBinds = dtb__2414; f_FGen_fgFloatRegs = dtb__2415; f_FGen_fgFloatSlotRegs = dtb__2416; f_FGen_fgAllowDirty = dtb__2417; f_FGen_fgThreaded = dtb__2418; f_FGen_fgReads = dtb__2419; f_FGen_fgObsSites = dtb__2420; f_FGen_fgOwnerIdx = dtb__2421 } -> dtb__2415
  | _ -> failwith "DT: impossible branch"
))

# 173 "app/Vuna/Target/Native/Module.vuna"
let v_fgFloatSlotRegs = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2422; f_FGen_fgPool = dtb__2423; f_FGen_fgFloats = dtb__2424; f_FGen_fgSlots = dtb__2425; f_FGen_fgSlotCls = dtb__2426; f_FGen_fgFams = dtb__2427; f_FGen_fgNextSlot = dtb__2428; f_FGen_fgNextLabel = dtb__2429; f_FGen_fgLams = dtb__2430; f_FGen_fgTailRoom = dtb__2431; f_FGen_fgModule = dtb__2432; f_FGen_fgOwner = dtb__2433; f_FGen_fgSelfLabel = dtb__2434; f_FGen_fgSelfLoop = dtb__2435; f_FGen_fgSelfParams = dtb__2436; f_FGen_fgSelfBinds = dtb__2437; f_FGen_fgRanges = dtb__2438; f_FGen_fgStatics = dtb__2439; f_FGen_fgKnown = dtb__2440; f_FGen_fgReenter = dtb__2441; f_FGen_fgDirtySlots = dtb__2442; f_FGen_fgFloatBinds = dtb__2443; f_FGen_fgFloatRegs = dtb__2444; f_FGen_fgFloatSlotRegs = dtb__2445; f_FGen_fgAllowDirty = dtb__2446; f_FGen_fgThreaded = dtb__2447; f_FGen_fgReads = dtb__2448; f_FGen_fgObsSites = dtb__2449; f_FGen_fgOwnerIdx = dtb__2450 } -> dtb__2445
  | _ -> failwith "DT: impossible branch"
))

# 175 "app/Vuna/Target/Native/Module.vuna"
let v_fgAllowDirty = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2451; f_FGen_fgPool = dtb__2452; f_FGen_fgFloats = dtb__2453; f_FGen_fgSlots = dtb__2454; f_FGen_fgSlotCls = dtb__2455; f_FGen_fgFams = dtb__2456; f_FGen_fgNextSlot = dtb__2457; f_FGen_fgNextLabel = dtb__2458; f_FGen_fgLams = dtb__2459; f_FGen_fgTailRoom = dtb__2460; f_FGen_fgModule = dtb__2461; f_FGen_fgOwner = dtb__2462; f_FGen_fgSelfLabel = dtb__2463; f_FGen_fgSelfLoop = dtb__2464; f_FGen_fgSelfParams = dtb__2465; f_FGen_fgSelfBinds = dtb__2466; f_FGen_fgRanges = dtb__2467; f_FGen_fgStatics = dtb__2468; f_FGen_fgKnown = dtb__2469; f_FGen_fgReenter = dtb__2470; f_FGen_fgDirtySlots = dtb__2471; f_FGen_fgFloatBinds = dtb__2472; f_FGen_fgFloatRegs = dtb__2473; f_FGen_fgFloatSlotRegs = dtb__2474; f_FGen_fgAllowDirty = dtb__2475; f_FGen_fgThreaded = dtb__2476; f_FGen_fgReads = dtb__2477; f_FGen_fgObsSites = dtb__2478; f_FGen_fgOwnerIdx = dtb__2479 } -> dtb__2475
  | _ -> failwith "DT: impossible branch"
))

# 177 "app/Vuna/Target/Native/Module.vuna"
let v_fgThreaded = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2480; f_FGen_fgPool = dtb__2481; f_FGen_fgFloats = dtb__2482; f_FGen_fgSlots = dtb__2483; f_FGen_fgSlotCls = dtb__2484; f_FGen_fgFams = dtb__2485; f_FGen_fgNextSlot = dtb__2486; f_FGen_fgNextLabel = dtb__2487; f_FGen_fgLams = dtb__2488; f_FGen_fgTailRoom = dtb__2489; f_FGen_fgModule = dtb__2490; f_FGen_fgOwner = dtb__2491; f_FGen_fgSelfLabel = dtb__2492; f_FGen_fgSelfLoop = dtb__2493; f_FGen_fgSelfParams = dtb__2494; f_FGen_fgSelfBinds = dtb__2495; f_FGen_fgRanges = dtb__2496; f_FGen_fgStatics = dtb__2497; f_FGen_fgKnown = dtb__2498; f_FGen_fgReenter = dtb__2499; f_FGen_fgDirtySlots = dtb__2500; f_FGen_fgFloatBinds = dtb__2501; f_FGen_fgFloatRegs = dtb__2502; f_FGen_fgFloatSlotRegs = dtb__2503; f_FGen_fgAllowDirty = dtb__2504; f_FGen_fgThreaded = dtb__2505; f_FGen_fgReads = dtb__2506; f_FGen_fgObsSites = dtb__2507; f_FGen_fgOwnerIdx = dtb__2508 } -> dtb__2505
  | _ -> failwith "DT: impossible branch"
))

# 180 "app/Vuna/Target/Native/Module.vuna"
let v_fgReads = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2509; f_FGen_fgPool = dtb__2510; f_FGen_fgFloats = dtb__2511; f_FGen_fgSlots = dtb__2512; f_FGen_fgSlotCls = dtb__2513; f_FGen_fgFams = dtb__2514; f_FGen_fgNextSlot = dtb__2515; f_FGen_fgNextLabel = dtb__2516; f_FGen_fgLams = dtb__2517; f_FGen_fgTailRoom = dtb__2518; f_FGen_fgModule = dtb__2519; f_FGen_fgOwner = dtb__2520; f_FGen_fgSelfLabel = dtb__2521; f_FGen_fgSelfLoop = dtb__2522; f_FGen_fgSelfParams = dtb__2523; f_FGen_fgSelfBinds = dtb__2524; f_FGen_fgRanges = dtb__2525; f_FGen_fgStatics = dtb__2526; f_FGen_fgKnown = dtb__2527; f_FGen_fgReenter = dtb__2528; f_FGen_fgDirtySlots = dtb__2529; f_FGen_fgFloatBinds = dtb__2530; f_FGen_fgFloatRegs = dtb__2531; f_FGen_fgFloatSlotRegs = dtb__2532; f_FGen_fgAllowDirty = dtb__2533; f_FGen_fgThreaded = dtb__2534; f_FGen_fgReads = dtb__2535; f_FGen_fgObsSites = dtb__2536; f_FGen_fgOwnerIdx = dtb__2537 } -> dtb__2535
  | _ -> failwith "DT: impossible branch"
))

# 182 "app/Vuna/Target/Native/Module.vuna"
let v_fgObsSites = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2538; f_FGen_fgPool = dtb__2539; f_FGen_fgFloats = dtb__2540; f_FGen_fgSlots = dtb__2541; f_FGen_fgSlotCls = dtb__2542; f_FGen_fgFams = dtb__2543; f_FGen_fgNextSlot = dtb__2544; f_FGen_fgNextLabel = dtb__2545; f_FGen_fgLams = dtb__2546; f_FGen_fgTailRoom = dtb__2547; f_FGen_fgModule = dtb__2548; f_FGen_fgOwner = dtb__2549; f_FGen_fgSelfLabel = dtb__2550; f_FGen_fgSelfLoop = dtb__2551; f_FGen_fgSelfParams = dtb__2552; f_FGen_fgSelfBinds = dtb__2553; f_FGen_fgRanges = dtb__2554; f_FGen_fgStatics = dtb__2555; f_FGen_fgKnown = dtb__2556; f_FGen_fgReenter = dtb__2557; f_FGen_fgDirtySlots = dtb__2558; f_FGen_fgFloatBinds = dtb__2559; f_FGen_fgFloatRegs = dtb__2560; f_FGen_fgFloatSlotRegs = dtb__2561; f_FGen_fgAllowDirty = dtb__2562; f_FGen_fgThreaded = dtb__2563; f_FGen_fgReads = dtb__2564; f_FGen_fgObsSites = dtb__2565; f_FGen_fgOwnerIdx = dtb__2566 } -> dtb__2565
  | _ -> failwith "DT: impossible branch"
))

# 184 "app/Vuna/Target/Native/Module.vuna"
let v_fgOwnerIdx = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2567; f_FGen_fgPool = dtb__2568; f_FGen_fgFloats = dtb__2569; f_FGen_fgSlots = dtb__2570; f_FGen_fgSlotCls = dtb__2571; f_FGen_fgFams = dtb__2572; f_FGen_fgNextSlot = dtb__2573; f_FGen_fgNextLabel = dtb__2574; f_FGen_fgLams = dtb__2575; f_FGen_fgTailRoom = dtb__2576; f_FGen_fgModule = dtb__2577; f_FGen_fgOwner = dtb__2578; f_FGen_fgSelfLabel = dtb__2579; f_FGen_fgSelfLoop = dtb__2580; f_FGen_fgSelfParams = dtb__2581; f_FGen_fgSelfBinds = dtb__2582; f_FGen_fgRanges = dtb__2583; f_FGen_fgStatics = dtb__2584; f_FGen_fgKnown = dtb__2585; f_FGen_fgReenter = dtb__2586; f_FGen_fgDirtySlots = dtb__2587; f_FGen_fgFloatBinds = dtb__2588; f_FGen_fgFloatRegs = dtb__2589; f_FGen_fgFloatSlotRegs = dtb__2590; f_FGen_fgAllowDirty = dtb__2591; f_FGen_fgThreaded = dtb__2592; f_FGen_fgReads = dtb__2593; f_FGen_fgObsSites = dtb__2594; f_FGen_fgOwnerIdx = dtb__2595 } -> dtb__2595
  | _ -> failwith "DT: impossible branch"
))

# 809 "app/Vuna/Target/Native/Module.vuna"
let v_saInstrs = (fun (p : t_SelfArgs) -> (match p with
  | { f_SelfArgs_saInstrs = dtb__2596; f_SelfArgs_saState = dtb__2597; f_SelfArgs_saPending = dtb__2598 } -> dtb__2596
  | _ -> failwith "DT: impossible branch"
))

# 810 "app/Vuna/Target/Native/Module.vuna"
let v_saState = (fun (p : t_SelfArgs) -> (match p with
  | { f_SelfArgs_saInstrs = dtb__2599; f_SelfArgs_saState = dtb__2600; f_SelfArgs_saPending = dtb__2601 } -> dtb__2600
  | _ -> failwith "DT: impossible branch"
))

# 811 "app/Vuna/Target/Native/Module.vuna"
let v_saPending = (fun (p : t_SelfArgs) -> (match p with
  | { f_SelfArgs_saInstrs = dtb__2602; f_SelfArgs_saState = dtb__2603; f_SelfArgs_saPending = dtb__2604 } -> dtb__2604
  | _ -> failwith "DT: impossible branch"
))

# 2787 "app/Vuna/Target/Native/Module.vuna"
let v_swScrut = (fun (p : t_SwitchPlan) -> (match p with
  | { f_SwitchPlan_swScrut = dtb__2605; f_SwitchPlan_swAlts = dtb__2606; f_SwitchPlan_swFallback = dtb__2607 } -> dtb__2605
  | _ -> failwith "DT: impossible branch"
))

# 2788 "app/Vuna/Target/Native/Module.vuna"
let v_swAlts = (fun (p : t_SwitchPlan) -> (match p with
  | { f_SwitchPlan_swScrut = dtb__2608; f_SwitchPlan_swAlts = dtb__2609; f_SwitchPlan_swFallback = dtb__2610 } -> dtb__2609
  | _ -> failwith "DT: impossible branch"
))

# 2789 "app/Vuna/Target/Native/Module.vuna"
let v_swFallback = (fun (p : t_SwitchPlan) -> (match p with
  | { f_SwitchPlan_swScrut = dtb__2611; f_SwitchPlan_swAlts = dtb__2612; f_SwitchPlan_swFallback = dtb__2613 } -> dtb__2613
  | _ -> failwith "DT: impossible branch"
))

# 3716 "app/Vuna/Target/Native/Module.vuna"
let v_lrCond = (fun (p : t_LoopRot) -> (match p with
  | { f_LoopRot_lrCond = dtb__2614; f_LoopRot_lrBody = dtb__2615; f_LoopRot_lrExit = dtb__2616; f_LoopRot_lrBodyIsElse = dtb__2617 } -> dtb__2614
  | _ -> failwith "DT: impossible branch"
))

# 3717 "app/Vuna/Target/Native/Module.vuna"
let v_lrBody = (fun (p : t_LoopRot) -> (match p with
  | { f_LoopRot_lrCond = dtb__2618; f_LoopRot_lrBody = dtb__2619; f_LoopRot_lrExit = dtb__2620; f_LoopRot_lrBodyIsElse = dtb__2621 } -> dtb__2619
  | _ -> failwith "DT: impossible branch"
))

# 3718 "app/Vuna/Target/Native/Module.vuna"
let v_lrExit = (fun (p : t_LoopRot) -> (match p with
  | { f_LoopRot_lrCond = dtb__2622; f_LoopRot_lrBody = dtb__2623; f_LoopRot_lrExit = dtb__2624; f_LoopRot_lrBodyIsElse = dtb__2625 } -> dtb__2624
  | _ -> failwith "DT: impossible branch"
))

# 3719 "app/Vuna/Target/Native/Module.vuna"
let v_lrBodyIsElse = (fun (p : t_LoopRot) -> (match p with
  | { f_LoopRot_lrCond = dtb__2626; f_LoopRot_lrBody = dtb__2627; f_LoopRot_lrExit = dtb__2628; f_LoopRot_lrBodyIsElse = dtb__2629 } -> dtb__2629
  | _ -> failwith "DT: impossible branch"
))

# 4100 "app/Vuna/Target/Native/Module.vuna"
let v_inHeap = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2630; f_InitNeeds_inStack = dtb__2631; f_InitNeeds_inCpus = dtb__2632; f_InitNeeds_inThreads = dtb__2633; f_InitNeeds_inScratch = dtb__2634; f_InitNeeds_inClock = dtb__2635 } -> dtb__2630
  | _ -> failwith "DT: impossible branch"
))

# 4101 "app/Vuna/Target/Native/Module.vuna"
let v_inStack = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2636; f_InitNeeds_inStack = dtb__2637; f_InitNeeds_inCpus = dtb__2638; f_InitNeeds_inThreads = dtb__2639; f_InitNeeds_inScratch = dtb__2640; f_InitNeeds_inClock = dtb__2641 } -> dtb__2637
  | _ -> failwith "DT: impossible branch"
))

# 4102 "app/Vuna/Target/Native/Module.vuna"
let v_inCpus = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2642; f_InitNeeds_inStack = dtb__2643; f_InitNeeds_inCpus = dtb__2644; f_InitNeeds_inThreads = dtb__2645; f_InitNeeds_inScratch = dtb__2646; f_InitNeeds_inClock = dtb__2647 } -> dtb__2644
  | _ -> failwith "DT: impossible branch"
))

# 4103 "app/Vuna/Target/Native/Module.vuna"
let v_inThreads = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2648; f_InitNeeds_inStack = dtb__2649; f_InitNeeds_inCpus = dtb__2650; f_InitNeeds_inThreads = dtb__2651; f_InitNeeds_inScratch = dtb__2652; f_InitNeeds_inClock = dtb__2653 } -> dtb__2651
  | _ -> failwith "DT: impossible branch"
))

# 4104 "app/Vuna/Target/Native/Module.vuna"
let v_inScratch = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2654; f_InitNeeds_inStack = dtb__2655; f_InitNeeds_inCpus = dtb__2656; f_InitNeeds_inThreads = dtb__2657; f_InitNeeds_inScratch = dtb__2658; f_InitNeeds_inClock = dtb__2659 } -> dtb__2658
  | _ -> failwith "DT: impossible branch"
))

# 4105 "app/Vuna/Target/Native/Module.vuna"
let v_inClock = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2660; f_InitNeeds_inStack = dtb__2661; f_InitNeeds_inCpus = dtb__2662; f_InitNeeds_inThreads = dtb__2663; f_InitNeeds_inScratch = dtb__2664; f_InitNeeds_inClock = dtb__2665 } -> dtb__2665
  | _ -> failwith "DT: impossible branch"
))

# 4466 "app/Vuna/Target/Native/Module.vuna"
let v_nlNilTag = (fun (p : t_NListDesc) -> (match p with
  | { f_NListDesc_nlNilTag = dtb__2666; f_NListDesc_nlConsTag = dtb__2667; f_NListDesc_nlConsFields = dtb__2668; f_NListDesc_nlMaxArity = dtb__2669 } -> dtb__2666
  | _ -> failwith "DT: impossible branch"
))

# 4467 "app/Vuna/Target/Native/Module.vuna"
let v_nlConsTag = (fun (p : t_NListDesc) -> (match p with
  | { f_NListDesc_nlNilTag = dtb__2670; f_NListDesc_nlConsTag = dtb__2671; f_NListDesc_nlConsFields = dtb__2672; f_NListDesc_nlMaxArity = dtb__2673 } -> dtb__2671
  | _ -> failwith "DT: impossible branch"
))

# 4468 "app/Vuna/Target/Native/Module.vuna"
let v_nlConsFields = (fun (p : t_NListDesc) -> (match p with
  | { f_NListDesc_nlNilTag = dtb__2674; f_NListDesc_nlConsTag = dtb__2675; f_NListDesc_nlConsFields = dtb__2676; f_NListDesc_nlMaxArity = dtb__2677 } -> dtb__2676
  | _ -> failwith "DT: impossible branch"
))

# 4469 "app/Vuna/Target/Native/Module.vuna"
let v_nlMaxArity = (fun (p : t_NListDesc) -> (match p with
  | { f_NListDesc_nlNilTag = dtb__2678; f_NListDesc_nlConsTag = dtb__2679; f_NListDesc_nlConsFields = dtb__2680; f_NListDesc_nlMaxArity = dtb__2681 } -> dtb__2681
  | _ -> failwith "DT: impossible branch"
))

# 4969 "app/Vuna/Target/Native/Module.vuna"
let v_nsDefs = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2682; f_NativeState_nsRecNames = dtb__2683; f_NativeState_nsChanged = dtb__2684; f_NativeState_nsAccNames = dtb__2685; f_NativeState_nsPruned = dtb__2686; f_NativeState_nsAliased = dtb__2687 } -> dtb__2682
  | _ -> failwith "DT: impossible branch"
))

# 4970 "app/Vuna/Target/Native/Module.vuna"
let v_nsRecNames = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2688; f_NativeState_nsRecNames = dtb__2689; f_NativeState_nsChanged = dtb__2690; f_NativeState_nsAccNames = dtb__2691; f_NativeState_nsPruned = dtb__2692; f_NativeState_nsAliased = dtb__2693 } -> dtb__2689
  | _ -> failwith "DT: impossible branch"
))

# 4971 "app/Vuna/Target/Native/Module.vuna"
let v_nsChanged = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2694; f_NativeState_nsRecNames = dtb__2695; f_NativeState_nsChanged = dtb__2696; f_NativeState_nsAccNames = dtb__2697; f_NativeState_nsPruned = dtb__2698; f_NativeState_nsAliased = dtb__2699 } -> dtb__2696
  | _ -> failwith "DT: impossible branch"
))

# 4972 "app/Vuna/Target/Native/Module.vuna"
let v_nsAccNames = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2700; f_NativeState_nsRecNames = dtb__2701; f_NativeState_nsChanged = dtb__2702; f_NativeState_nsAccNames = dtb__2703; f_NativeState_nsPruned = dtb__2704; f_NativeState_nsAliased = dtb__2705 } -> dtb__2703
  | _ -> failwith "DT: impossible branch"
))

# 4973 "app/Vuna/Target/Native/Module.vuna"
let v_nsPruned = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2706; f_NativeState_nsRecNames = dtb__2707; f_NativeState_nsChanged = dtb__2708; f_NativeState_nsAccNames = dtb__2709; f_NativeState_nsPruned = dtb__2710; f_NativeState_nsAliased = dtb__2711 } -> dtb__2710
  | _ -> failwith "DT: impossible branch"
))

# 4974 "app/Vuna/Target/Native/Module.vuna"
let v_nsAliased = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2712; f_NativeState_nsRecNames = dtb__2713; f_NativeState_nsChanged = dtb__2714; f_NativeState_nsAccNames = dtb__2715; f_NativeState_nsPruned = dtb__2716; f_NativeState_nsAliased = dtb__2717 } -> dtb__2717
  | _ -> failwith "DT: impossible branch"
))
