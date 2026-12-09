open Vuna_runtime
type 'a0 t_NRes = C_NRes_NOk of ('a0) | C_NRes_NFail of (Vuna_dTarget_dNative_dModel.t_NativeErr)
and t_AliasTarget = C_AliasTarget_AliasRt of (Vuna_dIr_dSym.t_IrRtSym) | C_AliasTarget_AliasGlobal of (string)
and t_KnownCallee = C_KnownCallee_KDirect of (string) * (int) | C_KnownCallee_KClosure of (int)
and t_FGen = { f_FGen_fgDefs : Vuna_dIr_dModel.t_IrDef Core.t_List; f_FGen_fgPool : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgFloats : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgSlots : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgSlotCls : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgFams : Vuna_dIr_dModel.t_IrTyDecl Core.t_List; f_FGen_fgNextSlot : int; f_FGen_fgNextLabel : int; f_FGen_fgLams : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List; f_FGen_fgTailRoom : int; f_FGen_fgModule : string Core.t_List; f_FGen_fgOwner : string; f_FGen_fgSelfLabel : string; f_FGen_fgSelfLoop : string; f_FGen_fgSelfParams : int Core.t_List; f_FGen_fgSelfBinds : Vuna_dIr_dModel.t_IrBinder Core.t_List; f_FGen_fgRanges : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List; f_FGen_fgStatics : Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List; f_FGen_fgKnown : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgReenter : bool; f_FGen_fgDirtySlots : int Core.t_List; f_FGen_fgFloatBinds : int Core.t_List; f_FGen_fgFloatRegs : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgFloatSlotRegs : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List; f_FGen_fgAllowDirty : bool; f_FGen_fgThreaded : bool; f_FGen_fgReads : int Core.t_List }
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

# 173 "app/Vuna/Target/Native/Module.vuna"
let v_freshSlot = (fun (st : t_FGen) -> (let slot = (st).f_FGen_fgNextSlot in (let st1 = { st with f_FGen_fgNextSlot = ((st).f_FGen_fgNextSlot + 1) } in { B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))

# 186 "app/Vuna/Target/Native/Module.vuna"
let v_freshLabel = (fun (st : t_FGen) -> (let label = (Vuna_dTarget_dNative_dAbi.v_nativeJumpLabel (st).f_FGen_fgNextLabel) in (let st1 = { st with f_FGen_fgNextLabel = ((st).f_FGen_fgNextLabel + 1) } in { B_dData_dTuple.f_Tuple2_t2_u0 = label; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))

# 193 "app/Vuna/Target/Native/Module.vuna"
let v_storeSlot = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))

# 196 "app/Vuna/Target/Native/Module.vuna"
let v_loadSlot = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), Core.C_List_Nil)))

# 199 "app/Vuna/Target/Native/Module.vuna"
let v_loadReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (r)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), Core.C_List_Nil)))

# 205 "app/Vuna/Target/Native/Module.vuna"
let v_binderEq = (fun (a : Vuna_dIr_dModel.t_IrBinder) (b : Vuna_dIr_dModel.t_IrBinder) -> ((Vuna_dIr_dModel.v_sameBinderId a) b))

# 208 "app/Vuna/Target/Native/Module.vuna"
let rec v_lookupBinder = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__8, dtb__9) -> (if ((v_binderEq mc0) (B_dData_dTuple_dOps.v_firstOf dtb__8)) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__8))) else ((v_lookupBinder mc0) dtb__9))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 213 "app/Vuna/Target/Native/Module.vuna"
let v_pushBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) (slot : int) (st : t_FGen) -> { st with f_FGen_fgSlots = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = b; B_dData_dTuple.f_Tuple2_t2_u1 = slot }, (st).f_FGen_fgSlots)) })

# 222 "app/Vuna/Target/Native/Module.vuna"
let v_setSlotCls = (fun (slot : int) (cls : Vuna_dTarget_dNative_dRepr.t_NCls) (st : t_FGen) -> { st with f_FGen_fgSlotCls = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = cls }, (st).f_FGen_fgSlotCls)) })

# 180 "app/Vuna/Target/Native/Module.vuna"
let v_freshSlotCls = (fun (cls : Vuna_dTarget_dNative_dRepr.t_NCls) (st : t_FGen) -> (let p = (v_freshSlot st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_setSlotCls (B_dData_dTuple_dOps.v_firstOf p)) cls) (B_dData_dTuple_dOps.v_secondOf p)) }))

# 225 "app/Vuna/Target/Native/Module.vuna"
let v_pushBinderCls = (fun (b : Vuna_dIr_dModel.t_IrBinder) (slot : int) (cls : Vuna_dTarget_dNative_dRepr.t_NCls) (st : t_FGen) -> (((v_setSlotCls slot) cls) (((v_pushBinder b) slot) st)))

# 228 "app/Vuna/Target/Native/Module.vuna"
let rec v_slotClsAt = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__10) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__10) else ((v_slotClsAt mc0) dtb__11))
  | Core.C_List_Nil -> Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing
  | _ -> failwith "DT: impossible branch"
))

# 232 "app/Vuna/Target/Native/Module.vuna"
let v_isScalarCls = (fun (mc0 : Vuna_dTarget_dNative_dRepr.t_NCls) -> (match mc0 with
  | Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar -> true
  | _ -> false
))

# 237 "app/Vuna/Target/Native/Module.vuna"
let v_isFloatTy = (fun (st : t_FGen) (mty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match ((Vuna_dIr_dKinds.v_irKindOfTy (st).f_FGen_fgFams) mty) with
  | Vuna_dIr_dKinds.C_IrKind_KFloat -> true
  | _ -> false
))

# 255 "app/Vuna/Target/Native/Module.vuna"
let rec v_lookupIntPair = (fun (mc0 : int) (mc1 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__12) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__12))) else ((v_lookupIntPair mc0) dtb__13))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 252 "app/Vuna/Target/Native/Module.vuna"
let v_floatSlotRegOf = (fun (st : t_FGen) (slot : int) -> ((v_lookupIntPair slot) (st).f_FGen_fgFloatSlotRegs))

# 270 "app/Vuna/Target/Native/Module.vuna"
let v_isFloatParamBinder = (fun (st : t_FGen) (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_isFloatTy st) (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy))

# 273 "app/Vuna/Target/Native/Module.vuna"
let v_clsOfTy = (fun (st : t_FGen) (mty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> ((Vuna_dTarget_dNative_dRepr.v_nKindOfTy (st).f_FGen_fgFams) mty))

# 277 "app/Vuna/Target/Native/Module.vuna"
let v_binderCls = (fun (st : t_FGen) (fallback : Vuna_dTarget_dNative_dRepr.t_NCls B_dData_dMaybe.t_Maybe) (b : Vuna_dIr_dModel.t_IrBinder) -> (match ((Vuna_dTarget_dNative_dRepr.v_nKindOfTy (st).f_FGen_fgFams) (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy) with
  | Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing -> (match fallback with
  | B_dData_dMaybe.C_Maybe_Just (dtb__14) -> dtb__14
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing
  | _ -> failwith "DT: impossible branch"
)
  | dtb__15 -> dtb__15
))

# 288 "app/Vuna/Target/Native/Module.vuna"
let v_valueCls = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__16, dtb__17, dtb__18) -> (if (if (v_isScalarCls ((v_clsOfTy mc0) dtb__16)) then (v_isScalarCls ((v_clsOfTy mc0) dtb__17)) else false) then Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar else Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__19) -> (((v_binderCls mc0) B_dData_dMaybe.C_Maybe_Nothing) dtb__19)
  | _ -> (match ((((Vuna_dTarget_dNative_dRepr.v_nValueCls (mc0).f_FGen_fgFams) (mc0).f_FGen_fgDefs) Core.C_List_Nil) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__20) -> dtb__20
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing
  | _ -> failwith "DT: impossible branch"
)
))

# 297 "app/Vuna/Target/Native/Module.vuna"
let v_isErasedBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased)

# 301 "app/Vuna/Target/Native/Module.vuna"
let v_restoreBinderScope = (fun (st : t_FGen) (slots : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> { st with f_FGen_fgSlots = slots })

# 304 "app/Vuna/Target/Native/Module.vuna"
let v_runtimeBinders = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Core.v_not (v_isErasedBinder b)))) bs))

# 310 "app/Vuna/Target/Native/Module.vuna"
let rec v_findDef = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__21, dtb__22) -> (if ((Vuna_dIr_dModel.v_irDefName dtb__21) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__21)) else ((v_findDef mc0) dtb__22))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 314 "app/Vuna/Target/Native/Module.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (if (mc0 = dtb__23) then true else ((v_memStr mc0) dtb__24))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 318 "app/Vuna/Target/Native/Module.vuna"
let rec v_memInt = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__25, dtb__26) -> (if (mc0 = dtb__25) then true else ((v_memInt mc0) dtb__26))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 322 "app/Vuna/Target/Native/Module.vuna"
let v_binderIdOf = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (b).Vuna_dIr_dModel.f_IrBinder_irBinderId)

# 244 "app/Vuna/Target/Native/Module.vuna"
let v_isFloatBindBinder = (fun (st : t_FGen) (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_memInt (v_binderIdOf b)) (st).f_FGen_fgFloatBinds))

# 248 "app/Vuna/Target/Native/Module.vuna"
let v_floatRegOf = (fun (st : t_FGen) (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_lookupIntPair (v_binderIdOf b)) (st).f_FGen_fgFloatRegs))

# 264 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_assignFloatRegs = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__27, dtb__28) -> (if (mc0 > 15) then Core.C_List_Nil else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_binderIdOf dtb__27); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }, ((v_assignFloatRegs (mc0 + 1)) dtb__28))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 261 "app/Vuna/Target/Native/Module.vuna"
let v_floatParamRegs = (fun (st : t_FGen) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((v_assignFloatRegs 8) ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_isFloatParamBinder st) b))) bs)))

# 328 "app/Vuna/Target/Native/Module.vuna"
let v_addLit = (fun (pool : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (labelOf : (int) -> string) (s : string) -> (if ((v_memStr s) ((B_dData_dList.v_map (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) pool)) then pool else ((B_dData_dList.v_append pool) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = s; B_dData_dTuple.f_Tuple2_t2_u1 = (labelOf (B_dData_dList.v_length pool)) }, Core.C_List_Nil)))))

# 333 "app/Vuna/Target/Native/Module.vuna"
let v_moduleKeyOf = (fun (name : string) -> ((B_dData_dString.v_join ".") (v_modulePathOf name)))

# 354 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_putPool = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__29, dtb__30) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__29) = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__30)) else (Core.C_List__x58__x58_ (dtb__29, (((v_putPool mc0) mc1) dtb__30))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 359 "app/Vuna/Target/Native/Module.vuna"
let rec v_modulePoolOf = (fun (mc0 : string) (mc1 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__31, dtb__32) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__31) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__31) else ((v_modulePoolOf mc0) dtb__32))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 347 "app/Vuna/Target/Native/Module.vuna"
let v_addDefToPools = (fun (litsOf : (Vuna_dIr_dModel.t_IrDef) -> string Core.t_List) (labelOf : (int) -> string) (pools : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (d : Vuna_dIr_dModel.t_IrDef) -> (let k = (v_moduleKeyOf (Vuna_dIr_dModel.v_irDefName d)) in (let pool = (((B_dData_dList.v_foldl (fun (p0 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (s : string) -> (((v_addLit p0) labelOf) s))) ((v_modulePoolOf k) pools)) (litsOf d)) in (((v_putPool k) pool) pools))))

# 344 "app/Vuna/Target/Native/Module.vuna"
let v_modulePoolsOf = (fun (litsOf : (Vuna_dIr_dModel.t_IrDef) -> string Core.t_List) (labelOf : (int) -> string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((B_dData_dList.v_foldl ((v_addDefToPools litsOf) labelOf)) Core.C_List_Nil) defs))

# 338 "app/Vuna/Target/Native/Module.vuna"
let v_modulePools = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_modulePoolsOf Vuna_dIr_dAnalysis.v_irStringsOfDef) Vuna_dTarget_dNative_dAbi.v_nativeStrLitLabel) defs))

# 341 "app/Vuna/Target/Native/Module.vuna"
let v_moduleFloatPools = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_modulePoolsOf Vuna_dIr_dAnalysis.v_irFloatLitsOfDef) Vuna_dTarget_dNative_dAbi.v_nativeFloatLitLabel) defs))

# 363 "app/Vuna/Target/Native/Module.vuna"
let rec v_poolLabelOf = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__33, dtb__34) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__33) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__33))) else ((v_poolLabelOf mc0) dtb__34))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 367 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_poolItems = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__35, dtb__36) -> (match dtb__35 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__37; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__38 } -> (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeStrLit_nsLabel = dtb__38; Vuna_dTarget_dNative_dModel.f_NativeStrLit_nsText = dtb__37 }, (v_poolItems dtb__36)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 371 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_floatPoolItems = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__39, dtb__40) -> (match dtb__39 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__41; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__42 } -> (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeFloatLit_nflLabel = dtb__42; Vuna_dTarget_dNative_dModel.f_NativeFloatLit_nflText = (Vuna_dIr_dFloatLiteral.v_irFloatLitText dtb__41) }, (v_floatPoolItems dtb__40)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 379 "app/Vuna/Target/Native/Module.vuna"
let rec v_loadArgRegs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__43, dtb__44) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__45, dtb__46) -> ((B_dData_dList.v_append ((v_loadReg dtb__43) dtb__45)) ((v_loadArgRegs dtb__44) dtb__46))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 387 "app/Vuna/Target/Native/Module.vuna"
let rec v_argRegAtIn = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__47, dtb__48) -> (if (mc0 = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__47)) else ((v_argRegAtIn (mc0 - 1)) dtb__48))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 384 "app/Vuna/Target/Native/Module.vuna"
let v_argRegAt = (fun (i : int) -> ((v_argRegAtIn i) Vuna_dTarget_dNative_dAbi.v_nativeArgRegs))

# 509 "app/Vuna/Target/Native/Module.vuna"
let v_pushOne = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPush (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil)))))

# 501 "app/Vuna/Target/Native/Module.vuna"
let v_pushStackArgs = (fun (slots : int Core.t_List) -> (let k = (B_dData_dList.v_length slots) in (let pad = (if ((Vuna_dTarget_dNative_dAbi.v_nativeStackPadBytes k) = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), Core.C_List_Nil))) in (let pushes = ((B_dData_dList.v_concatMap v_pushOne) (B_dData_dList.v_reverse slots)) in ((B_dData_dList.v_append pad) pushes)))))

# 487 "app/Vuna/Target/Native/Module.vuna"
let v_callSlotsInstrs = (fun (label : string) (slots : int Core.t_List) -> (let regSlots = ((B_dData_dList.v_take Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) slots) in (let stackSlots = ((B_dData_dList.v_drop Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) slots) in (let k = (B_dData_dList.v_length stackSlots) in (let pad = (Vuna_dTarget_dNative_dAbi.v_nativeStackPadBytes k) in (let popped = ((bi_natMul 8 k) + pad) in ((B_dData_dList.v_append (v_pushStackArgs stackSlots)) ((B_dData_dList.v_append ((v_loadArgRegs Vuna_dTarget_dNative_dAbi.v_nativeArgRegs) regSlots)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall (label)), Core.C_List_Nil))) (if (popped = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (popped)))), Core.C_List_Nil))))))))))))

# 517 "app/Vuna/Target/Native/Module.vuna"
let v_tailCallFits = (fun (st : t_FGen) (kOut : int) -> ((8 * kOut) <= (st).f_FGen_fgTailRoom))

# 522 "app/Vuna/Target/Native/Module.vuna"
let rec v_tailStackArgMoves = (fun (mc0 : int) (mc1 : int) (mc2 : int Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__49, dtb__50) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__49))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (16 + (8 * (mc1 - mc0))))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) (((v_tailStackArgMoves mc0) (mc1 + 1)) dtb__50))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 532 "app/Vuna/Target/Native/Module.vuna"
let v_tailCallSlotsInstrs = (fun (label : string) (slots : int Core.t_List) -> (let regSlots = ((B_dData_dList.v_take Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) slots) in (let stackSlots = ((B_dData_dList.v_drop Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) slots) in ((B_dData_dList.v_append (((v_tailStackArgMoves Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) stackSlots)) ((B_dData_dList.v_append ((v_loadArgRegs Vuna_dTarget_dNative_dAbi.v_nativeArgRegs) regSlots)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (label)), Core.C_List_Nil)))))))))))

# 544 "app/Vuna/Target/Native/Module.vuna"
let v_nativeFuncLabelOf = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel)

# 547 "app/Vuna/Target/Native/Module.vuna"
let v_hasFuncLabel = (fun (label : string) (fs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if ((v_nativeFuncLabelOf f) = label) then true else acc))) false) fs))

# 552 "app/Vuna/Target/Native/Module.vuna"
let v_closureArgLoad = (fun (i : int) -> (match (v_argRegAt (i + 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__51)))), Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeStackArgOff (i + 1)))))), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 576 "app/Vuna/Target/Native/Module.vuna"
let v_wrapperShifts = (fun (arity : int) -> ((B_dData_dList.v_concatMap (fun (i : int) -> (let nd_uscrut2 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_argRegAt i); B_dData_dTuple.f_Tuple2_t2_u1 = (v_argRegAt (i + 1)) } in (match nd_uscrut2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__52; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__53 } -> (match dtb__52 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> (match dtb__53 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__54)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__55)))), Core.C_List_Nil))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> failwith "DT: impossible branch"
)))) ((B_dData_dList.v_range 0) arity)))

# 585 "app/Vuna/Target/Native/Module.vuna"
let v_nativeStaticClosureLabel = (fun (label : string) (arity : int) -> (String.concat "" ["vuna_static_"; (Vuna_dTarget_dNative_dAbi.v_nativeName label); "_"; (string_of_int arity)]))

# 588 "app/Vuna/Target/Native/Module.vuna"
let rec v_hasNativeClosure = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__56, dtb__57) -> (if ((dtb__56).Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel = mc0) then true else ((v_hasNativeClosure mc0) dtb__57))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 605 "app/Vuna/Target/Native/Module.vuna"
let v_isCafDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__58) -> ((Vuna_dIr_dModel.v_irDefArity d) = 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 421 "app/Vuna/Target/Native/Module.vuna"
let rec v_directArgOperand = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__59) -> (match ((v_findDef dtb__59) (mc0).f_FGen_fgDefs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (if (v_isCafDef dtb__60) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip ((Vuna_dTarget_dNative_dAbi.v_nativeCafCellLabel dtb__59))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__61) -> (if ((v_isFloatBindBinder mc0) dtb__61) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__61) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> (if ((v_memInt dtb__62) (mc0).f_FGen_fgDirtySlots) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__62))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__63, dtb__64, dtb__65) -> ((v_directArgOperand mc0) dtb__65)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__66) -> (if (if (dtb__66 < ((0 - 4611686018427387903) - 1)) then true else (dtb__66 > 4611686018427387903)) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__66)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 438 "app/Vuna/Target/Native/Module.vuna"
let rec v_directArgLoads = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__67, dtb__68) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__69, dtb__70) -> (match ((v_directArgOperand mc0) dtb__69) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> (match (((v_directArgLoads mc0) dtb__68) dtb__70) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__67)), dtb__71)), dtb__72))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__73, dtb__74) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 601 "app/Vuna/Target/Native/Module.vuna"
let v_cafCellOf = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (if (v_isCafDef d) then (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel = (Vuna_dTarget_dNative_dAbi.v_nativeCafCellLabel (Vuna_dIr_dModel.v_irDefName d)); Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize = 8; Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign = 8 }, Core.C_List_Nil)) else Core.C_List_Nil))

# 595 "app/Vuna/Target/Native/Module.vuna"
let v_cafBssOf = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel = Vuna_dTarget_dNative_dAbi.v_nativeCafBeginLabel; Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize = 0; Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign = 8 }, Core.C_List_Nil))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_cafCellOf) defs)) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel = Vuna_dTarget_dNative_dAbi.v_nativeCafEndLabel; Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize = 0; Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign = 8 }, Core.C_List_Nil)))))

# 612 "app/Vuna/Target/Native/Module.vuna"
let v_cafNamesOf = (fun (mainName : string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_concatMap (fun (d : Vuna_dIr_dModel.t_IrDef) -> (if (if (v_isCafDef d) then ((Vuna_dIr_dModel.v_irDefName d) <> mainName) else false) then (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.v_irDefName d), Core.C_List_Nil)) else Core.C_List_Nil))) defs))

# 635 "app/Vuna/Target/Native/Module.vuna"
let rec v_cafCount = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__75, dtb__76) -> (1 + (v_cafCount dtb__76))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 663 "app/Vuna/Target/Native/Module.vuna"
let v_refsOfBody = (fun (mc0 : Vuna_dIr_dModel.t_Ir B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__77) -> (Vuna_dIr_dAnalysis.v_irGlobalsOf dtb__77)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 631 "app/Vuna/Target/Native/Module.vuna"
let v_cafBudget = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((8 + (v_cafCount defs)) + (((B_dData_dList.v_foldl (fun (acc : int) (d : Vuna_dIr_dModel.t_IrDef) -> (acc + (v_cafCount (v_refsOfBody (Vuna_dIr_dModel.v_irDefBody d)))))) 0) defs)))

# 646 "app/Vuna/Target/Native/Module.vuna"
let rec v_cafReach = (fun (fuel : int) (tbl : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (work : string Core.t_List) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (if (fuel <= 0) then seen else (match work with
  | Core.C_List_Nil -> seen
  | Core.C_List__x58__x58_ (dtb__78, dtb__79) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__78) seen) then ((((v_cafReach (fuel - 1)) tbl) dtb__79) seen) else (let seen1 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__78) true) seen) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__78) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_cafReach (fuel - 1)) tbl) dtb__79) seen1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> ((((v_cafReach (fuel - 1)) tbl) ((B_dData_dList.v_append (v_refsOfBody (Vuna_dIr_dModel.v_irDefBody dtb__80))) dtb__79)) seen1)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 640 "app/Vuna/Target/Native/Module.vuna"
let v_cafDepsOf = (fun (fuel : int) (tbl : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (nameSet : (string, bool) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((B_dData_dList.v_filter (fun (m : string) -> (if (m <> name) then ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) m) nameSet) else false))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (B_dContainer_dHashMap.v_toList ((((v_cafReach fuel) tbl) (Core.C_List__x58__x58_ (name, Core.C_List_Nil))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil))))))

# 688 "app/Vuna/Target/Native/Module.vuna"
let rec v_depsPlaced = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__81, dtb__82) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__81) mc0) then ((v_depsPlaced mc0) dtb__82) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 669 "app/Vuna/Target/Native/Module.vuna"
let rec v_cafOrderRounds = (fun (fuel : int) (deps : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (placed : string Core.t_List) (placedSet : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (if (fuel <= 0) then ((B_dData_dList.v_append placed) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) deps)) else (match deps with
  | Core.C_List_Nil -> placed
  | _ -> (let ready = ((B_dData_dList.v_filter (fun (p : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> ((v_depsPlaced placedSet) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) deps) in (let rest = ((B_dData_dList.v_filter (fun (p : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((v_depsPlaced placedSet) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))))) deps) in (match ready with
  | Core.C_List_Nil -> ((B_dData_dList.v_append placed) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) deps))
  | _ -> (let readyNames = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) ready) in (let placedSet1 = (((B_dData_dList.v_foldl (fun (s : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Obj.magic n)) true) (Obj.magic s)))) placedSet) readyNames) in ((((v_cafOrderRounds (fuel - 1)) rest) ((B_dData_dList.v_append placed) readyNames)) placedSet1)))
)))
)))

# 619 "app/Vuna/Target/Native/Module.vuna"
let v_cafOrderOf = (fun (mainName : string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let names = ((v_cafNamesOf mainName) defs) in (let nameSet = (B_dContainer_dHashMap.v_ofNames names) in (let tbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (d : Vuna_dIr_dModel.t_IrDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })) defs)) in (let budget = (v_cafBudget defs) in (let deps = ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_cafDepsOf budget) tbl) nameSet) n) })) names) in ((((v_cafOrderRounds (1 + (v_cafCount deps))) deps) Core.C_List_Nil) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil))))))))

# 712 "app/Vuna/Target/Native/Module.vuna"
let v_rtValueArityOf = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (if ((Vuna_dTarget_dNative_dRuntime.v_nativeRtValueArity sym) > 0) then (Vuna_dTarget_dNative_dRuntime.v_nativeRtValueArity sym) else (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText sym))))

# 784 "app/Vuna/Target/Native/Module.vuna"
let rec v_selfSlotMoves = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__83, dtb__84) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__83))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__85))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) ((v_selfSlotMoves dtb__84) dtb__86))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 812 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_floatParamSlots = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : t_FGen) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__87, dtb__88) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__89, dtb__90) -> (if ((v_isFloatBindBinder mc2) dtb__89) then (Core.C_List__x58__x58_ (dtb__87, (((v_floatParamSlots dtb__88) dtb__90) mc2))) else (((v_floatParamSlots dtb__88) dtb__90) mc2))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 845 "app/Vuna/Target/Native/Module.vuna"
let v_dirtyArgState = (fun (st : t_FGen) (dst : int) (a : Vuna_dIr_dModel.t_Ir) -> (if (if ((v_memInt dst) (st).f_FGen_fgDirtySlots) then (Vuna_dTarget_dNative_dDirty.v_dirtySafeArg a) else false) then { st with f_FGen_fgAllowDirty = true } else st))

# 849 "app/Vuna/Target/Native/Module.vuna"
let v_restoreDirty = (fun (st : t_FGen) (base : t_FGen) -> { st with f_FGen_fgAllowDirty = (base).f_FGen_fgAllowDirty })

# 887 "app/Vuna/Target/Native/Module.vuna"
let v_irFindDefLocal = Vuna_dIr_dAlias.v_irFindDef

# 873 "app/Vuna/Target/Native/Module.vuna"
let v_aliasTargetOf = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (name : string) -> (match ((v_irFindDefLocal name) defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__91) -> (if ((Vuna_dIr_dModel.v_irDefArity dtb__91) <> 0) then (B_dData_dMaybe.C_Maybe_Just ((C_AliasTarget_AliasGlobal (name)))) else (let nd_uscrut5 = (((Vuna_dIr_dAlias.v_irAliasTargetOf fuel) defs) name) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> (match dtb__92 with
  | Vuna_dIr_dAlias.C_IrRtAlias_IrAliasGlobal (dtb__93) -> (B_dData_dMaybe.C_Maybe_Just ((C_AliasTarget_AliasGlobal (dtb__93))))
  | Vuna_dIr_dAlias.C_IrRtAlias_IrAliasRt (dtb__94) -> (B_dData_dMaybe.C_Maybe_Just ((C_AliasTarget_AliasRt (dtb__94))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 932 "app/Vuna/Target/Native/Module.vuna"
let rec v_lookupKnown = (fun (mc0 : int) (mc1 : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__95, dtb__96) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__95) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__95))) else ((v_lookupKnown mc0) dtb__96))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 936 "app/Vuna/Target/Native/Module.vuna"
let v_rtLeafCallee = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__97) -> (let a = (v_rtValueArityOf sym) in (if (a > 0) then (B_dData_dMaybe.C_Maybe_Just ((C_KnownCallee_KDirect (dtb__97, a)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 990 "app/Vuna/Target/Native/Module.vuna"
let v_partialCallee = (fun (mc0 : t_KnownCallee B_dData_dMaybe.t_Maybe) (mc1 : int) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__98) -> (let a = (v_calleeArity dtb__98) in (if (mc1 < a) then (B_dData_dMaybe.C_Maybe_Just ((C_KnownCallee_KClosure ((a - mc1))))) else B_dData_dMaybe.C_Maybe_Nothing))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 899 "app/Vuna/Target/Native/Module.vuna"
let rec v_knownCalleeFuel = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (known : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__99) -> (((v_globalCallee (fuel - 1)) defs) dtb__99)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__100) -> (v_rtLeafCallee dtb__100)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__101, dtb__102, dtb__103) -> (let n = (B_dData_dList.v_length (v_runtimeBinders dtb__101)) in (if (n > 0) then (B_dData_dMaybe.C_Maybe_Just ((C_KnownCallee_KClosure (n)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__104) -> ((v_lookupKnown (dtb__104).Vuna_dIr_dModel.f_IrBinder_irBinderId) known)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__105, dtb__106, dtb__107) -> ((((v_knownCalleeFuel (fuel - 1)) defs) known) dtb__107)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__108) -> ((((v_knownCalleeFuel (fuel - 1)) defs) known) dtb__108)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__109, dtb__110, dtb__111) -> (match (Vuna_dIr_dAnalysis.v_flattenApp ir) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__112; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__113 } -> ((v_partialCallee ((((v_knownCalleeFuel (fuel - 1)) defs) known) dtb__112)) (B_dData_dList.v_length dtb__113))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__114, dtb__115, dtb__116, dtb__117) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__118, dtb__119, dtb__120, dtb__121) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__122, dtb__123, dtb__124, dtb__125) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__126, dtb__127) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__128) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__129) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__130) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__131) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__132, dtb__133, dtb__134) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__135, dtb__136, dtb__137) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__138, dtb__139, dtb__140, dtb__141) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__142, dtb__143, dtb__144, dtb__145, dtb__146) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__147) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__148, dtb__149, dtb__150, dtb__151, dtb__152) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
# 945 "app/Vuna/Target/Native/Module.vuna"
and v_globalCallee = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (name : string) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_findDef name) defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__153) -> (let arity = (Vuna_dIr_dModel.v_irDefArity dtb__153) in (if (arity > 0) then (B_dData_dMaybe.C_Maybe_Just ((C_KnownCallee_KDirect ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name), arity)))) else (match (Vuna_dIr_dModel.v_irDefBody dtb__153) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__154) -> (match (Vuna_dIr_dTailMark.v_stripTail dtb__154) with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__155) -> (v_rtLeafCallee dtb__155)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__156) -> (if (dtb__156 = name) then B_dData_dMaybe.C_Maybe_Nothing else (((v_globalCallee (fuel - 1)) defs) dtb__156))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__157, dtb__158, dtb__159) -> (let n = (B_dData_dList.v_length (v_runtimeBinders dtb__157)) in (if (n > 0) then (B_dData_dMaybe.C_Maybe_Just ((C_KnownCallee_KClosure (n)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__160, dtb__161, dtb__162) -> (match (Vuna_dIr_dAnalysis.v_flattenApp (Vuna_dIr_dTailMark.v_stripTail dtb__154)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__163; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__164 } -> ((v_partialCallee ((((v_knownCalleeFuel (fuel - 1)) defs) Core.C_List_Nil) dtb__163)) (B_dData_dList.v_length dtb__164))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__165) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__166, dtb__167, dtb__168, dtb__169) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__170, dtb__171, dtb__172, dtb__173) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__174, dtb__175, dtb__176, dtb__177) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__178, dtb__179) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__180, dtb__181, dtb__182) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__183) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__184) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__185) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__186) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__187, dtb__188, dtb__189) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__190) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__191, dtb__192, dtb__193) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__194, dtb__195, dtb__196, dtb__197) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__198, dtb__199, dtb__200, dtb__201, dtb__202) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__203) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__204, dtb__205, dtb__206, dtb__207, dtb__208) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 896 "app/Vuna/Target/Native/Module.vuna"
let v_knownCalleeOf = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (known : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_knownCalleeFuel 256) defs) known) ir))

# 1004 "app/Vuna/Target/Native/Module.vuna"
let rec v_anyCap = (fun (mc0 : int) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__209, dtb__210) -> (match dtb__209 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__211; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__212 } -> (if ((dtb__211).Vuna_dIr_dModel.f_IrBinder_irBinderId = mc0) then true else ((v_anyCap mc0) dtb__210))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1001 "app/Vuna/Target/Native/Module.vuna"
let v_knownKept = (fun (mc0 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__213; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__214 } -> ((v_anyCap dtb__213) mc0)
  | _ -> failwith "DT: impossible branch"
))

# 998 "app/Vuna/Target/Native/Module.vuna"
let v_filterKnown = (fun (caps : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (known : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dList.v_filter (v_knownKept caps)) known))

# 1097 "app/Vuna/Target/Native/Module.vuna"
let rec v_staticImmValue = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__215, dtb__216, dtb__217) -> (v_staticImmValue dtb__217)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__218) -> (B_dData_dMaybe.C_Maybe_Just ((if dtb__218 then 1 else 0)))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__219) -> (B_dData_dMaybe.C_Maybe_Just (dtb__219))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1086 "app/Vuna/Target/Native/Module.vuna"
let rec v_staticImmArgs = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__220, dtb__221) -> (match (v_staticImmValue dtb__220) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__222) -> (match (v_staticImmArgs dtb__221) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__223) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__222, dtb__223))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1104 "app/Vuna/Target/Native/Module.vuna"
let rec v_immKey = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__224, dtb__225) -> (String.concat "" [(string_of_int dtb__224); "_"; (v_immKey dtb__225)])
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1114 "app/Vuna/Target/Native/Module.vuna"
let v_receivedMove = (fun (k : int) (i : int) -> (match (v_argRegAt (k + i)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__226) -> (match (v_argRegAt (i + 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__227) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__226) dtb__227) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__226)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__227)))), Core.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1110 "app/Vuna/Target/Native/Module.vuna"
let v_receivedMoves = (fun (k : int) (r : int) -> ((B_dData_dList.v_concatMap (v_receivedMove k)) (B_dData_dList.v_reverse ((B_dData_dList.v_range 0) r))))

# 1124 "app/Vuna/Target/Native/Module.vuna"
let rec v_capturedMoves = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__228, dtb__229) -> (match (v_argRegAt mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__230) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__230)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__228)))), Core.C_List_Nil))) ((v_capturedMoves (mc0 + 1)) dtb__229))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1068 "app/Vuna/Target/Native/Module.vuna"
let v_staticPartialApply = (fun (st : t_FGen) (keyBase : string) (target : string) (arity : int) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (if (if ((B_dData_dList.v_length args) > 0) then ((B_dData_dList.v_length args) < arity) else false) then (arity <= Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) else false) then (match (v_staticImmArgs args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__231) -> (let key = (Vuna_dTarget_dNative_dAbi.v_nativeName (String.concat "" [keyBase; "_"; (string_of_int arity); "_"; (string_of_int (B_dData_dList.v_length args)); "_"; (v_immKey dtb__231)])) in (let codeLabel = ("vuna_partial_shim_" ^ key) in (let cloLabel = ("vuna_static_partial_" ^ key) in (let body = ((B_dData_dList.v_append ((v_receivedMoves (B_dData_dList.v_length args)) (arity - (B_dData_dList.v_length args)))) ((B_dData_dList.v_append ((v_capturedMoves 0) dtb__231)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (target)), Core.C_List_Nil)))) in (let st1 = (if ((v_hasFuncLabel codeLabel) (st).f_FGen_fgLams) then st else { st with f_FGen_fgLams = ((B_dData_dList.v_append (st).f_FGen_fgLams) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = codeLabel; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = 0; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = body; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = (st).f_FGen_fgModule }, Core.C_List_Nil))) }) in (let st2 = (if ((v_hasNativeClosure cloLabel) (st1).f_FGen_fgStatics) then st1 else { st1 with f_FGen_fgStatics = ((B_dData_dList.v_append (st1).f_FGen_fgStatics) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel = cloLabel; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncCode = codeLabel; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncArity = (arity - (B_dData_dList.v_length args)) }, Core.C_List_Nil))) }) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, cloLabel)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))

# 1145 "app/Vuna/Target/Native/Module.vuna"
let rec v_memReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__232, dtb__233) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__232) then true else ((v_memReg mc0) dtb__233))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1149 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_dropReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__234, dtb__235) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__234) then dtb__235 else (Core.C_List__x58__x58_ (dtb__234, ((v_dropReg mc0) dtb__235))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1155 "app/Vuna/Target/Native/Module.vuna"
let v_scalarRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, Core.C_List_Nil))))))))))

# 1169 "app/Vuna/Target/Native/Module.vuna"
let rec v_nonRaxIn = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__236, dtb__237) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__236) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_nonRaxIn dtb__237) else (B_dData_dMaybe.C_Maybe_Just (dtb__236)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1160 "app/Vuna/Target/Native/Module.vuna"
let v_pickFirst = (fun (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (avoidRax : bool) -> (if (Core.v_not avoidRax) then pool else (match (v_nonRaxIn pool) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> (Core.C_List__x58__x58_ (dtb__238, ((v_dropReg dtb__238) pool)))
  | B_dData_dMaybe.C_Maybe_Nothing -> pool
  | _ -> failwith "DT: impossible branch"
)))

# 1174 "app/Vuna/Target/Native/Module.vuna"
let rec v_needsRax = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__239) -> (v_needsRax dtb__239)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__240, dtb__241, dtb__242) -> (v_needsRax dtb__242)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__243, dtb__244) -> (if ((Vuna_dIr_dSym.v_irRtSymText dtb__243) = "/") then (let nd_uscrut3 = dtb__244 in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__245, dtb__246) -> (match dtb__246 with
  | Core.C_List__x58__x58_ (dtb__247, dtb__248) -> (match dtb__247 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__249) -> (match dtb__248 with
  | Core.C_List_Nil -> (let nd_uscrut12 = (Vuna_dTarget_dNative_dSelect.v_divPlanOf dtb__249) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__250) -> (match dtb__250 with
  | Vuna_dTarget_dNative_dSelect.C_DivPlan_DivMagic (dtb__251, dtb__252, dtb__253) -> true
  | Vuna_dTarget_dNative_dSelect.C_DivPlan_DivIdiv (dtb__254) -> true
  | _ -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__244)
)
  | _ -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__244)
))
  | _ -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__244)
)
  | _ -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__244)
)
  | _ -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__244)
)
  | _ -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__244)
)) else (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (v_needsRax a)))) false) dtb__244))
  | _ -> false
))

# 1191 "app/Vuna/Target/Native/Module.vuna"
let v_atomToReg = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__255) -> (match ((v_poolLabelOf dtb__255) (mc0).f_FGen_fgPool) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__256) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (mc1, dtb__256)), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__257) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__257)))), Core.C_List_Nil))))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__258) -> (if ((v_isFloatBindBinder mc0) dtb__258) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__258) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__259) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__259))))), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1210 "app/Vuna/Target/Native/Module.vuna"
let v_strInline = (fun (st : t_FGen) (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (sym = "strLength") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__260, dtb__261) -> (match dtb__261 with
  | Core.C_List_Nil -> (match (((v_atomToReg st) Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__260) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__262) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (sym = "strAt") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__263, dtb__264) -> (match dtb__264 with
  | Core.C_List__x58__x58_ (dtb__265, dtb__266) -> (match dtb__266 with
  | Core.C_List_Nil -> (let nd_uscrut11 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_atomToReg st) Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__263); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_atomToReg st) Vuna_dTarget_dNative_dModel.C_Reg_R11) dtb__265) } in (match nd_uscrut11 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__267; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__268 } -> (match dtb__267 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__269) -> (match dtb__268 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__270) -> (let slowP = (v_freshLabel st) in (let slow = (B_dData_dTuple_dOps.v_firstOf slowP) in (let doneP = (v_freshLabel (B_dData_dTuple_dOps.v_secondOf slowP)) in (let done_ = (B_dData_dTuple_dOps.v_firstOf doneP) in (let body = ((B_dData_dList.v_append dtb__269) ((B_dData_dList.v_append dtb__270) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", slow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", slow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_R11, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (done_)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (slow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((0 - 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (done_)), Core.C_List_Nil)))))))))))))))))))))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf doneP) })))))))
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

# 1260 "app/Vuna/Target/Native/Module.vuna"
let v_floatBinOf = (fun (mc0 : string) -> (if (mc0 = "bi_add_float") then "add" else (if (mc0 = "bi_sub_float") then "sub" else (if (mc0 = "bi_mul_float") then "mul" else "div"))))

# 1327 "app/Vuna/Target/Native/Module.vuna"
let rec v_floatLitLabel = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__271) -> ((v_poolLabelOf dtb__271) (mc0).f_FGen_fgFloats)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__272, dtb__273, dtb__274) -> ((v_floatLitLabel mc0) dtb__274)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1341 "app/Vuna/Target/Native/Module.vuna"
let v_floatLeafSymOf = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__275) -> (let nd_uscrut3 = (((v_aliasTargetOf 8) (mc0).f_FGen_fgDefs) dtb__275) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__276) -> (match dtb__276 with
  | C_AliasTarget_AliasRt (dtb__277) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dSym.v_irRtSymText dtb__277)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__278) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dSym.v_irRtSymText dtb__278)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1397 "app/Vuna/Target/Native/Module.vuna"
let v_allocLeafToR11 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc_leaf"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))))

# 1403 "app/Vuna/Target/Native/Module.vuna"
let v_floatSlotRead = (fun (st : t_FGen) (x : int) (slot : int) -> (match ((v_floatSlotRegOf st) slot) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (x, dtb__279)), Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (x, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1411 "app/Vuna/Target/Native/Module.vuna"
let v_boxFloatSlot = (fun (st : t_FGen) (slot : int) -> (match ((v_floatSlotRegOf st) slot) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> ((B_dData_dList.v_append v_allocLeafToR11) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R11, 0)), dtb__280)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)))), Core.C_List_Nil)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append v_allocLeafToR11) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (0, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R11, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)))), Core.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
))

# 1421 "app/Vuna/Target/Native/Module.vuna"
let v_storeFloatSlot = (fun (st : t_FGen) (slot : int) -> (match ((v_floatSlotRegOf st) slot) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (dtb__281, 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), 0)), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), 0)), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1428 "app/Vuna/Target/Native/Module.vuna"
let v_storeFloatSlotFromRax = (fun (st : t_FGen) (slot : int) -> (match ((v_floatSlotRegOf st) slot) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__282, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), dtb__282)), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (0, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), 0)), Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
))

# 855 "app/Vuna/Target/Native/Module.vuna"
let rec v_copyBacks = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__283, dtb__284) -> (let from = (B_dData_dTuple_dOps.v_firstOf dtb__283) in (let to_ = (B_dData_dTuple_dOps.v_secondOf dtb__283) in (let moves = (if ((v_memInt to_) mc1) then ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff from))))), Core.C_List_Nil))) ((v_storeFloatSlotFromRax mc0) to_)) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff from))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff to_))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) in ((B_dData_dList.v_append moves) (((v_copyBacks mc0) mc1) dtb__284)))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1449 "app/Vuna/Target/Native/Module.vuna"
let v_isCallInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__285) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__286) -> true
  | _ -> false
))

# 1440 "app/Vuna/Target/Native/Module.vuna"
let v_spillReloadOne = (fun (pairs : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if (v_isCallInstr i) then ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (p : (int, int) B_dData_dTuple.t_Tuple2) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff (B_dData_dTuple_dOps.v_firstOf p)))), (B_dData_dTuple_dOps.v_secondOf p))))) pairs)) (Core.C_List__x58__x58_ (i, ((B_dData_dList.v_map (fun (p : (int, int) B_dData_dTuple.t_Tuple2) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad ((B_dData_dTuple_dOps.v_secondOf p), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff (B_dData_dTuple_dOps.v_firstOf p)))))))) pairs)))) else (Core.C_List__x58__x58_ (i, Core.C_List_Nil))))

# 1437 "app/Vuna/Target/Native/Module.vuna"
let v_spillReloadFloatRegs = (fun (pairs : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((B_dData_dList.v_concatMap (v_spillReloadOne pairs)) instrs))

# 1469 "app/Vuna/Target/Native/Module.vuna"
let v_isFloatBin = (fun (sym : string) -> (if (if (if (sym = "bi_add_float") then true else (sym = "bi_sub_float")) then true else (sym = "bi_mul_float")) then true else (sym = "bi_div_float")))

# 1517 "app/Vuna/Target/Native/Module.vuna"
let v_catInstrs = (fun (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> ((B_dData_dList.v_concatMap (fun (x : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (Obj.magic x))) xs))

# 1520 "app/Vuna/Target/Native/Module.vuna"
let v_allocLeafToR10 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc_leaf"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))))

# 1532 "app/Vuna/Target/Native/Module.vuna"
let rec v_normOf = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__287, dtb__288) -> (if (if (if ((Vuna_dIr_dSym.v_irRtSymText dtb__287) = "+") then true else ((Vuna_dIr_dSym.v_irRtSymText dtb__287) = "-")) then true else ((Vuna_dIr_dSym.v_irRtSymText dtb__287) = "*")) then (let nd_uscrut4 = dtb__288 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__289, dtb__290) -> (match dtb__290 with
  | Core.C_List__x58__x58_ (dtb__291, dtb__292) -> (match dtb__292 with
  | Core.C_List_Nil -> (if (if (((Vuna_dTarget_dNative_dRange.v_overflowFree (Vuna_dIr_dSym.v_irRtSymText dtb__287)) ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) dtb__289)) ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) dtb__291)) then ((v_normOf mc0) dtb__289) else false) then ((v_normOf mc0) dtb__291) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)) else (if ((Vuna_dIr_dSym.v_irRtSymText dtb__287) = "/") then true else (if ((Vuna_dIr_dSym.v_irRtSymText dtb__287) = "bitAnd") then (let nd_uscrut4 = dtb__288 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__293, dtb__294) -> (match dtb__294 with
  | Core.C_List__x58__x58_ (dtb__295, dtb__296) -> (match dtb__295 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__297) -> (match dtb__296 with
  | Core.C_List_Nil -> (if (dtb__297 >= 0) then (dtb__297 <= Vuna_dTarget_dNative_dAbi.v_nativeMaxInt) else false)
  | _ -> false
)
  | _ -> (match dtb__296 with
  | Core.C_List_Nil -> (if ((v_normOf mc0) dtb__293) then ((v_normOf mc0) dtb__295) else false)
  | _ -> false
)
)
  | _ -> false
)
  | _ -> false
)) else (if (if ((Vuna_dIr_dSym.v_irRtSymText dtb__287) = "bitOr") then true else ((Vuna_dIr_dSym.v_irRtSymText dtb__287) = "bitXor")) then (let nd_uscrut4 = dtb__288 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__298, dtb__299) -> (match dtb__299 with
  | Core.C_List__x58__x58_ (dtb__300, dtb__301) -> (match dtb__301 with
  | Core.C_List_Nil -> (if ((v_normOf mc0) dtb__298) then ((v_normOf mc0) dtb__300) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)) else (if ((Vuna_dIr_dSym.v_irRtSymText dtb__287) = "bitNot") then (let nd_uscrut4 = dtb__288 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__302, dtb__303) -> (match dtb__303 with
  | Core.C_List_Nil -> ((v_normOf mc0) dtb__302)
  | _ -> false
)
  | _ -> false
)) else false)))))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__304) -> (match ((v_lookupBinder dtb__304) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__305) -> (Core.v_not ((v_memInt dtb__305) (mc0).f_FGen_fgDirtySlots))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__306, dtb__307, dtb__308) -> (if ((v_normOf mc0) dtb__307) then ((v_normOf mc0) dtb__308) else false)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__309) -> ((v_normOf mc0) dtb__309)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__310, dtb__311, dtb__312) -> ((v_normOf mc0) dtb__312)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__313) -> true
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__314) -> true
  | _ -> false
))

# 1376 "app/Vuna/Target/Native/Module.vuna"
let v_floatNonNegLeaf = (fun (st : t_FGen) (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (sym = "floatFromInt") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__315, dtb__316) -> (match dtb__316 with
  | Core.C_List_Nil -> (if (Vuna_dTarget_dNative_dRange.v_nonNegative ((Vuna_dTarget_dNative_dRange.v_rangeOf (st).f_FGen_fgRanges) dtb__315)) then ((v_normOf st) dtb__315) else false)
  | _ -> false
)
  | _ -> false
)) else false))

# 1366 "app/Vuna/Target/Native/Module.vuna"
let rec v_floatNonNegative = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__317, dtb__318, dtb__319) -> (match ((v_floatLeafSymOf mc0) dtb__318) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__320) -> (((v_floatNonNegLeaf mc0) dtb__320) (Core.C_List__x58__x58_ (dtb__319, Core.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__321, dtb__322) -> (((v_floatNonNegLeaf mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__321)) dtb__322)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__323) -> ((v_floatNonNegative mc0) dtb__323)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__324, dtb__325, dtb__326) -> ((v_floatNonNegative mc0) dtb__326)
  | _ -> false
))

# 1566 "app/Vuna/Target/Native/Module.vuna"
let rec v_lastInstrOf = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__327, dtb__328) -> (match dtb__328 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__327))
  | _ -> (v_lastInstrOf dtb__328)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1571 "app/Vuna/Target/Native/Module.vuna"
let v_flagSetterOp = (fun (op : string) -> (if (if (if (if (if (if (if (if (if (if (op = "add") then true else (op = "sub")) then true else (op = "imul")) then true else (op = "and")) then true else (op = "or")) then true else (op = "xor")) then true else (op = "shl")) then true else (op = "shr")) then true else (op = "sar")) then true else (op = "inc")) then true else (op = "dec")))

# 1586 "app/Vuna/Target/Native/Module.vuna"
let v_setsSignOf = (fun (ins : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (let nd_uscrut2 = (v_lastInstrOf ins) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__329) -> (match dtb__329 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__330, dtb__331) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__330) r)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__332, dtb__333) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_flagSetterOp dtb__332) else false)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__334, dtb__335, dtb__336) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__335) r) then (v_flagSetterOp dtb__334) else false)
  | _ -> false
)
  | _ -> false
)))

# 1669 "app/Vuna/Target/Native/Module.vuna"
let rec v_ipow2 = (fun (k : int) -> (if (k <= 0) then 1 else (2 * (v_ipow2 (k - 1)))))

# 1596 "app/Vuna/Target/Native/Module.vuna"
let v_normSignInstrs = (fun (ins : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (s : Vuna_dTarget_dNative_dModel.t_Reg) (r : Vuna_dTarget_dNative_dModel.t_Reg) (k : int) -> (let fix = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (s, r, ((v_ipow2 k) - 1))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovns", s, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (r)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", s, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (k)))), Core.C_List_Nil)))))) in (if ((v_setsSignOf ins) r) then fix else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (r, r)), fix)))))

# 1674 "app/Vuna/Target/Native/Module.vuna"
let v_scalarRetryDepth = 5

# 1679 "app/Vuna/Target/Native/Module.vuna"
let v_scalarDepthBudget = 24

# 1824 "app/Vuna/Target/Native/Module.vuna"
let v_natConstOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__337, dtb__338) -> (match dtb__337 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__339) -> (match dtb__339 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatFromInt -> (match dtb__338 with
  | Core.C_List__x58__x58_ (dtb__340, dtb__341) -> (match dtb__340 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__342) -> (match dtb__341 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((if (dtb__342 < 0) then 0 else dtb__342)))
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
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__343) -> (B_dData_dMaybe.C_Maybe_Just (dtb__343))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1931 "app/Vuna/Target/Native/Module.vuna"
let rec v_firstNotSame = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__344, dtb__345) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__344) then ((v_firstNotSame mc0) dtb__345) else (B_dData_dMaybe.C_Maybe_Just (dtb__344)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1938 "app/Vuna/Target/Native/Module.vuna"
let v_childWrap = (fun (mc0 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) -> (match mc0 with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitNot -> false
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitOp (dtb__346) -> false
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarWrap (dtb__347) -> false
  | _ -> true
))

# 1944 "app/Vuna/Target/Native/Module.vuna"
let v_resOf = (fun (mc0 : bool) (mc1 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc2 : Vuna_dTarget_dNative_dModel.t_Reg) (mc3 : Vuna_dTarget_dNative_dModel.t_Reg) -> (if mc0 then (((Vuna_dTarget_dNative_dSelect.v_scalarInstrsNormalized mc1) mc2) mc3) else (((Vuna_dTarget_dNative_dSelect.v_scalarInstrsNoWrap mc1) mc2) mc3)))

# 1964 "app/Vuna/Target/Native/Module.vuna"
let v_unarySkips = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitNot -> ((v_normOf mc0) mc2)
  | _ -> false
))

# 1968 "app/Vuna/Target/Native/Module.vuna"
let v_wrapSym = (fun (mc0 : string) -> (if (mc0 = "add") then (B_dData_dMaybe.C_Maybe_Just ("+")) else (if (mc0 = "sub") then (B_dData_dMaybe.C_Maybe_Just ("-")) else (if (mc0 = "imul") then (B_dData_dMaybe.C_Maybe_Just ("*")) else B_dData_dMaybe.C_Maybe_Nothing))))

# 1954 "app/Vuna/Target/Native/Module.vuna"
let v_rangeSkips = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitOp (dtb__348) -> (if ((v_normOf mc0) mc2) then ((v_normOf mc0) mc3) else false)
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarWrap (dtb__349) -> (match (v_wrapSym dtb__349) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__350) -> (if (if (((Vuna_dTarget_dNative_dRange.v_overflowFree dtb__350) ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) mc2)) ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) mc3)) then ((v_normOf mc0) mc2) else false) then ((v_normOf mc0) mc3) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))

# 1975 "app/Vuna/Target/Native/Module.vuna"
let v_withThen = (fun (st : t_FGen) (c : Vuna_dIr_dModel.t_Ir) -> { st with f_FGen_fgRanges = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsThen (st).f_FGen_fgRanges) c)) (st).f_FGen_fgRanges) })

# 1979 "app/Vuna/Target/Native/Module.vuna"
let v_withElse = (fun (stAfter : t_FGen) (outer : t_FGen) (c : Vuna_dIr_dModel.t_Ir) -> { stAfter with f_FGen_fgRanges = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsElse (outer).f_FGen_fgRanges) c)) (outer).f_FGen_fgRanges) })

# 1984 "app/Vuna/Target/Native/Module.vuna"
let v_withNatZero = (fun (st : t_FGen) (scrut : Vuna_dIr_dModel.t_Ir) -> { st with f_FGen_fgRanges = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsNatZero (st).f_FGen_fgRanges) scrut)) (st).f_FGen_fgRanges) })

# 1988 "app/Vuna/Target/Native/Module.vuna"
let v_withNatSucc = (fun (st : t_FGen) (scrut : Vuna_dIr_dModel.t_Ir) -> { st with f_FGen_fgRanges = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsNatSucc (st).f_FGen_fgRanges) scrut)) (st).f_FGen_fgRanges) })

# 1992 "app/Vuna/Target/Native/Module.vuna"
let v_withLetFacts = (fun (st : t_FGen) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (scrut : Vuna_dIr_dModel.t_Ir) -> { st with f_FGen_fgRanges = ((B_dData_dList.v_append (((Vuna_dTarget_dNative_dRange.v_factsLet (st).f_FGen_fgRanges) bs) scrut)) (st).f_FGen_fgRanges) })

# 2063 "app/Vuna/Target/Native/Module.vuna"
let v_isEraseSym = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__351) -> (match dtb__351 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimFromObj -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimToObj -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> true
  | _ -> false
)
  | _ -> false
))

# 2070 "app/Vuna/Target/Native/Module.vuna"
let v_scalarConstOf = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (match (Vuna_dTarget_dNative_dSelect.v_scalarPlanOf sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> (match (B_dData_dTuple_dOps.v_firstOf dtb__352) with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarConst (dtb__353) -> (B_dData_dMaybe.C_Maybe_Just (dtb__353))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 2181 "app/Vuna/Target/Native/Module.vuna"
let rec v_listHasStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__354, dtb__355) -> (if (mc0 = dtb__354) then true else ((v_listHasStr mc0) dtb__355))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2186 "app/Vuna/Target/Native/Module.vuna"
let v_floatRenderName = "Base.Data.Float.floatRender"

# 2200 "app/Vuna/Target/Native/Module.vuna"
let v_genFloatLit = (fun (st : t_FGen) (raw : string) -> (match ((v_poolLabelOf raw) (st).f_FGen_fgFloats) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__356) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, dtb__356)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("float literal missing from native pool: " ^ raw))
  | _ -> failwith "DT: impossible branch"
))

# 2211 "app/Vuna/Target/Native/Module.vuna"
let v_nativeArityOf = (fun (st : t_FGen) (name : string) -> (match ((v_findDef name) (st).f_FGen_fgDefs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__357) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.v_irDefArity dtb__357)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2226 "app/Vuna/Target/Native/Module.vuna"
let v_nativeFuelOfBody = (fun (body : Vuna_dIr_dModel.t_Ir) -> (64 + (16 * (Vuna_dIr_dModel.v_irSize body))))

# 2244 "app/Vuna/Target/Native/Module.vuna"
let v_boolSelectModeOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__358) -> (if (dtb__358 = 1) then (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__359) -> (if (dtb__359 = 0) then (B_dData_dMaybe.C_Maybe_Just (C_BoolSelect_BoolAsIs)) else (if (dtb__359 = (dtb__358 + 1)) then (B_dData_dMaybe.C_Maybe_Just ((C_BoolSelect_BoolStep (dtb__358)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (dtb__358 = 0) then (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__360) -> (if (dtb__360 = 1) then (B_dData_dMaybe.C_Maybe_Just (C_BoolSelect_BoolInvert)) else (if (dtb__360 = (dtb__358 + 1)) then (B_dData_dMaybe.C_Maybe_Just ((C_BoolSelect_BoolStep (dtb__358)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__361) -> (if (dtb__361 = (dtb__358 + 1)) then (B_dData_dMaybe.C_Maybe_Just ((C_BoolSelect_BoolStep (dtb__358)))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__362) -> (if dtb__362 then (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__363) -> (if dtb__363 then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (C_BoolSelect_BoolAsIs)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__364) -> (if dtb__364 then (B_dData_dMaybe.C_Maybe_Just (C_BoolSelect_BoolInvert)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2252 "app/Vuna/Target/Native/Module.vuna"
let v_boolSelectInstrs = (fun (mc0 : t_BoolSelect) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) -> (match mc0 with
  | C_BoolSelect_BoolStep (dtb__365) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__365)))), Core.C_List_Nil))))
  | C_BoolSelect_BoolInvert -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil))
  | C_BoolSelect_BoolAsIs -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1604 "app/Vuna/Target/Native/Module.vuna"
let rec v_genDivInto = (fun (mc0 : int) (mc1 : t_FGen) (mc2 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc3 : Vuna_dIr_dModel.t_Ir) (mc4 : Vuna_dTarget_dNative_dSelect.t_DivPlan) -> (match mc4 with
  | Vuna_dTarget_dNative_dSelect.C_DivPlan_DivIdiv (dtb__366) -> (if ((v_memReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc2) then (let nd_uscrut6 = (((((v_genScalarIntoW (mc0 - 1)) true) mc1) ((v_dropReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc2)) mc3) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__367) -> (match dtb__367 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__368; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__369; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__370 } -> (match dtb__370 with
  | Core.C_List__x58__x58_ (dtb__371, dtb__372) -> (let toRax = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__368) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__368)))), Core.C_List_Nil))) in (let instrs = ((B_dData_dList.v_append dtb__369) ((B_dData_dList.v_append toRax) (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_ICqo, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__371)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__366)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__371)), Core.C_List_Nil)))))))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = Vuna_dTarget_dNative_dModel.C_Reg_Rax; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__368, (Core.C_List__x58__x58_ (dtb__371, dtb__372)))) }))))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dTarget_dNative_dSelect.C_DivPlan_DivMagic (dtb__373, dtb__374, dtb__375) -> (let nd_uscrut8 = (((((v_genScalarIntoW (mc0 - 1)) true) mc1) mc2) mc3) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__376) -> (match dtb__376 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__377; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__378; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__379 } -> (let frees = ((B_dData_dList.v_filter (fun (x : Vuna_dTarget_dNative_dModel.t_Reg) -> (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg x) Vuna_dTarget_dNative_dModel.C_Reg_Rax)))) dtb__379) in (let nd_uscrut18 = frees in (match nd_uscrut18 with
  | Core.C_List__x58__x58_ (dtb__380, dtb__381) -> (match dtb__381 with
  | Core.C_List__x58__x58_ (dtb__382, dtb__383) -> (match dtb__383 with
  | Core.C_List__x58__x58_ (dtb__384, dtb__385) -> (let shiftIns = (if (dtb__375 = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__380, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__375)))), Core.C_List_Nil))) in (let instrs = ((B_dData_dList.v_append dtb__378) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__380)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__377)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__382)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__380)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__382, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (63)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__380)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__384)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__374)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__384)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__380)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), Core.C_List_Nil))))))))))))))) ((B_dData_dList.v_append shiftIns) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", dtb__380, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__382)))), Core.C_List_Nil))))) in (let outPool = (Core.C_List__x58__x58_ (dtb__382, (Core.C_List__x58__x58_ (dtb__384, ((v_dropReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__379))))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__380; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = outPool })))))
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
  | Vuna_dTarget_dNative_dSelect.C_DivPlan_DivShift (dtb__386) -> (let nonNeg = (if (dtb__386 = 0) then true else (if (Vuna_dTarget_dNative_dRange.v_nonNegative ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc1).f_FGen_fgRanges) mc3)) then ((v_normOf mc1) mc3) else false)) in (let fused = (if (dtb__386 >= 1) then (dtb__386 <= 29) else false) in (let wrapOperand = (if nonNeg then true else (Core.v_not fused)) in (let nd_uscrut9 = (((((v_genScalarIntoW (mc0 - 1)) wrapOperand) mc1) mc2) mc3) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__387) -> (match dtb__387 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__388; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__389; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__390 } -> (match dtb__390 with
  | Core.C_List__x58__x58_ (dtb__391, dtb__392) -> (if nonNeg then (let instrs = (if (dtb__386 = 0) then dtb__389 else ((B_dData_dList.v_append dtb__389) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shr", dtb__388, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__386)))), Core.C_List_Nil)))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__388; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__391, dtb__392)) }))) else (if fused then (let instrs = (if ((v_normOf mc1) mc3) then ((B_dData_dList.v_append dtb__389) ((((v_normSignInstrs dtb__389) dtb__391) dtb__388) dtb__386)) else ((B_dData_dList.v_append dtb__389) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__391, dtb__388, 1, ((v_ipow2 (dtb__386 + 1)) - 2))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", dtb__388, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovns", dtb__391, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__388)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__391, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((dtb__386 + 1))))), Core.C_List_Nil)))))))))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__391; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__388, dtb__392)) }))) else (let instrs = ((B_dData_dList.v_append dtb__389) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__388, dtb__388)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__391, dtb__388, ((v_ipow2 dtb__386) - 1))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovns", dtb__391, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__388)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__391, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__386)))), Core.C_List_Nil))))))))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__391; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__388, dtb__392)) })))))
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
# 1691 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarIntoW = (fun (fuel : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (((((v_genScalarIntoCore fuel) wrap) st) pool) ir)))
# 1695 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarIntoCore = (fun (mc0 : int) (mc1 : bool) (mc2 : t_FGen) (mc3 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc4 : Vuna_dIr_dModel.t_Ir) -> (match mc4 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__393, dtb__394, dtb__395) -> (match ((v_boolSelectModeOf dtb__394) dtb__395) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__396) -> (let nd_uscrut10 = (((((v_genScalarIntoCore mc0) mc1) mc2) mc3) dtb__393) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__397) -> (match dtb__397 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__398; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__399; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__400 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__398; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__399) ((v_boolSelectInstrs dtb__396) dtb__398)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__400 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__401, dtb__402) -> (if ((B_dData_dList.v_length mc3) < (B_dData_dList.v_length dtb__402)) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut7 = dtb__401 in (match nd_uscrut7 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__403) -> (match dtb__403 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtDiv -> (let nd_uscrut9 = dtb__402 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__404, dtb__405) -> (match dtb__405 with
  | Core.C_List__x58__x58_ (dtb__406, dtb__407) -> (match dtb__406 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__408) -> (match dtb__407 with
  | Core.C_List_Nil -> (match (Vuna_dTarget_dNative_dSelect.v_divPlanOf dtb__408) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__409) -> (((((v_genDivInto mc0) mc2) mc3) dtb__404) dtb__409)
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
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_scalarPlanOf dtb__401) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__410) -> (if ((B_dData_dList.v_length dtb__402) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText dtb__401))) then B_dData_dMaybe.C_Maybe_Nothing else ((((((v_genScalarOpW mc0) mc1) mc2) mc3) (B_dData_dTuple_dOps.v_firstOf dtb__410)) dtb__402))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_scalarPlanOf dtb__401) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__411) -> (if ((B_dData_dList.v_length dtb__402) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText dtb__401))) then B_dData_dMaybe.C_Maybe_Nothing else ((((((v_genScalarOpW mc0) mc1) mc2) mc3) (B_dData_dTuple_dOps.v_firstOf dtb__411)) dtb__402))
  | _ -> failwith "DT: impossible branch"
)
)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__412, dtb__413, dtb__414) -> (if (if (v_isScalarCls ((v_clsOfTy mc2) dtb__412)) then (v_isScalarCls ((v_clsOfTy mc2) dtb__413)) else false) then (((((v_genScalarIntoCore mc0) mc1) mc2) mc3) dtb__414) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__415) -> (match ((v_lookupBinder dtb__415) (mc2).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__416) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__417, dtb__418) -> (let base = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__417)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__416))))), Core.C_List_Nil)) in (let instrs = (if (if mc1 then ((v_memInt dtb__416) (mc2).f_FGen_fgDirtySlots) else false) then ((B_dData_dList.v_append base) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", dtb__417, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__417, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil))))) else base) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__417; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__418 }))))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__419) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__420, dtb__421) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__420; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__420)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__419)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__421 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 1750 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarOpW = (fun (mc0 : int) (mc1 : bool) (mc2 : t_FGen) (mc3 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc4 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc5 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc4 with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitOp (dtb__422) -> (if (dtb__422 = "and") then (match mc5 with
  | Core.C_List__x58__x58_ (dtb__423, dtb__424) -> (match dtb__424 with
  | Core.C_List__x58__x58_ (dtb__425, dtb__426) -> (match dtb__425 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__427) -> (match dtb__426 with
  | Core.C_List_Nil -> (if (if (dtb__427 >= 0) then (dtb__427 <= Vuna_dTarget_dNative_dAbi.v_nativeMaxInt) else false) then ((((((((v_genScalarBinInto mc0) false) true) mc2) mc3) dtb__423) (Vuna_dIr_dModel.C_Ir_IrInt (dtb__427))) (fun (rA : Vuna_dTarget_dNative_dModel.t_Reg) (rB : Vuna_dTarget_dNative_dModel.t_Reg) -> { B_dData_dTuple.f_Tuple2_t2_u0 = rA; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("and", rA, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (rB)))), Core.C_List_Nil)) })) else ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) (Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitOp ("and"))) (Core.C_List__x58__x58_ (dtb__423, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt (dtb__427)), Core.C_List_Nil))))))
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
) else ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5))
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatMul -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__428, dtb__429) -> (match dtb__429 with
  | Core.C_List__x58__x58_ (dtb__430, dtb__431) -> (match dtb__431 with
  | Core.C_List_Nil -> (match (v_natConstOf dtb__428) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__432) -> (match (((((v_natMulSmall mc0) mc2) mc3) dtb__432) dtb__430) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__433) -> (B_dData_dMaybe.C_Maybe_Just (dtb__433))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatMul) (Core.C_List__x58__x58_ (dtb__428, (Core.C_List__x58__x58_ (dtb__430, Core.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_natConstOf dtb__430) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__434) -> (match (((((v_natMulSmall mc0) mc2) mc3) dtb__434) dtb__428) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__435) -> (B_dData_dMaybe.C_Maybe_Just (dtb__435))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatMul) (Core.C_List__x58__x58_ (dtb__428, (Core.C_List__x58__x58_ (dtb__430, Core.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatMul) (Core.C_List__x58__x58_ (dtb__428, (Core.C_List__x58__x58_ (dtb__430, Core.C_List_Nil)))))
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
  | Core.C_List__x58__x58_ (dtb__436, dtb__437) -> (match dtb__436 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__438) -> (match dtb__437 with
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__439, dtb__440) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__439; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__439)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((if (dtb__438 < 0) then 0 else dtb__438))))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__440 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (let nd_uscrut10 = mc5 in (match nd_uscrut10 with
  | Core.C_List__x58__x58_ (dtb__441, dtb__442) -> (match dtb__442 with
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__443, dtb__444) -> (let nd_uscrut18 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) (Core.C_List__x58__x58_ (dtb__443, dtb__444))) dtb__441) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__445) -> (match dtb__445 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__446; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__447; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__448 } -> (match dtb__448 with
  | Core.C_List__x58__x58_ (dtb__449, dtb__450) -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatFromInt) dtb__446) dtb__449) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__447) (B_dData_dTuple_dOps.v_secondOf res)); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__449, dtb__450)) })))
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
  | Core.C_List__x58__x58_ (dtb__451, dtb__452) -> (match dtb__452 with
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__453, dtb__454) -> (let nd_uscrut17 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) (Core.C_List__x58__x58_ (dtb__453, dtb__454))) dtb__451) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__455) -> (match dtb__455 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__456; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__457; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__458 } -> (match dtb__458 with
  | Core.C_List__x58__x58_ (dtb__459, dtb__460) -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatFromInt) dtb__456) dtb__459) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__457) (B_dData_dTuple_dOps.v_secondOf res)); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__459, dtb__460)) })))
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
  | Core.C_List__x58__x58_ (dtb__461, dtb__462) -> (match dtb__462 with
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__463, dtb__464) -> (let nd_uscrut14 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) (Core.C_List__x58__x58_ (dtb__463, dtb__464))) dtb__461) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__465) -> (match dtb__465 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__466; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__467; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__468 } -> (match dtb__468 with
  | Core.C_List__x58__x58_ (dtb__469, dtb__470) -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatFromInt) dtb__466) dtb__469) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__467) (B_dData_dTuple_dOps.v_secondOf res)); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__469, dtb__470)) })))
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
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarCmp (dtb__471) -> (if (Core.v_not ((v_memReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc3)) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut7 = mc5 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__472, dtb__473) -> (match dtb__473 with
  | Core.C_List__x58__x58_ (dtb__474, dtb__475) -> (match dtb__475 with
  | Core.C_List_Nil -> (let nd_uscrut15 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) ((v_dropReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc3)) dtb__472) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__476) -> (match dtb__476 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__477; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__478; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__479 } -> (let nd_uscrut24 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) dtb__479) dtb__474) in (match nd_uscrut24 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__480) -> (match dtb__480 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__481; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__482; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__483 } -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs (Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarCmp (dtb__471))) dtb__477) dtb__481) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))) ((B_dData_dList.v_append dtb__478) ((B_dData_dList.v_append dtb__482) (B_dData_dTuple_dOps.v_secondOf res)))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__477, (Core.C_List__x58__x58_ (dtb__481, dtb__483)))) })))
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
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarConst (dtb__484) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__485, dtb__486) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__485; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__485)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__484)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__486 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
))
# 1829 "app/Vuna/Target/Native/Module.vuna"
and v_natMulSmall = (fun (bud : int) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (c : int) (a : Vuna_dIr_dModel.t_Ir) -> (if (if (c < 0) then true else (c > 4)) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = (((((v_genScalarIntoW (bud - 1)) true) st) pool) a) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__487) -> (match dtb__487 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__488; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__489; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__490 } -> (if (c = 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__488; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__489) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__488)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__490 })) else (if (c = 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__488; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__489; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__490 })) else (match dtb__490 with
  | Core.C_List__x58__x58_ (dtb__491, dtb__492) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__488; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__489) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("imul", dtb__488, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (c)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__491)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__488)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__491)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmova", dtb__488, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__491)))), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__491, dtb__492)) }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 1846 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarOpGeneric = (fun (mc0 : int) (mc1 : bool) (mc2 : t_FGen) (mc3 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc4 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc5 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__493, dtb__494) -> (match dtb__494 with
  | Core.C_List__x58__x58_ (dtb__495, dtb__496) -> (match dtb__496 with
  | Core.C_List_Nil -> (match (((((((v_genScalarBinOrdered mc0) mc1) mc2) mc3) mc4) dtb__493) dtb__495) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__497) -> (B_dData_dMaybe.C_Maybe_Just (dtb__497))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__498, dtb__499) -> (let nd_uscrut13 = (((((v_genScalarIntoW (mc0 - 1)) (v_childWrap mc4)) mc2) (Core.C_List__x58__x58_ (dtb__498, dtb__499))) dtb__493) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__500) -> (match dtb__500 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__501; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__502; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__503 } -> (let res = ((((v_resOf (if mc1 then (Core.v_not (((v_unarySkips mc2) mc4) dtb__493)) else false)) mc4) dtb__501) dtb__501) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__502) (B_dData_dTuple_dOps.v_secondOf res)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__503 })))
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
  | Core.C_List__x58__x58_ (dtb__504, dtb__505) -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs mc4) dtb__504) dtb__504) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_secondOf res); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__504, dtb__505)) })))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 1873 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarBinOrdered = (fun (bud : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (op : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (match (((((((v_genScalarBinLeftFirst bud) wrap) st) pool) op) a) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__506) -> (B_dData_dMaybe.C_Maybe_Just (dtb__506))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if (if (bud <= 0) then true else ((v_scalarDepthBudget - bud) >= v_scalarRetryDepth)) then true else (Core.v_not (v_needsRax b))) then B_dData_dMaybe.C_Maybe_Nothing else (match (((((((v_genScalarBinRightFirst bud) wrap) st) pool) op) a) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__507) -> (B_dData_dMaybe.C_Maybe_Just (dtb__507))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_genScalarBinSpill bud) wrap) st) pool) op) a) b)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 1886 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarBinLeftFirst = (fun (bud : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (op : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut7 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) ((v_pickFirst pool) (v_needsRax b))) a) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__508) -> (match dtb__508 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__509; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__510; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__511 } -> (let nd_uscrut16 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) dtb__511) b) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__512) -> (match dtb__512 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__513; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__514; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__515 } -> (let res = ((((v_resOf (if wrap then (Core.v_not ((((v_rangeSkips st) op) a) b)) else false)) op) dtb__509) dtb__513) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__510) ((B_dData_dList.v_append dtb__514) (B_dData_dTuple_dOps.v_secondOf res))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__513, dtb__515)) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1898 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarBinRightFirst = (fun (bud : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (op : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut7 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) ((v_pickFirst pool) (v_needsRax a))) b) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__516) -> (match dtb__516 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__517; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__518; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__519 } -> (let nd_uscrut16 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) dtb__519) a) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__520) -> (match dtb__520 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__521; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__522; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__523 } -> (let res = ((((v_resOf (if wrap then (Core.v_not ((((v_rangeSkips st) op) a) b)) else false)) op) dtb__521) dtb__517) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__518) ((B_dData_dList.v_append dtb__522) (B_dData_dTuple_dOps.v_secondOf res))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__517, dtb__523)) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1913 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarBinSpill = (fun (bud : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (op : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut7 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) ((v_pickFirst pool) (v_needsRax b))) a) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__524) -> (match dtb__524 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__525; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__526; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__527 } -> (let poolRight = ((v_pickFirst (Core.C_List__x58__x58_ (dtb__525, dtb__527))) (v_needsRax a)) in (let nd_uscrut17 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) poolRight) b) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__528) -> (match dtb__528 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__529; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__530; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__531 } -> (match ((v_firstNotSame dtb__529) dtb__531) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__532) -> (let res = ((((v_resOf (if wrap then (Core.v_not ((((v_rangeSkips st) op) a) b)) else false)) op) dtb__532) dtb__529) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__526) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPush (dtb__525)), Core.C_List_Nil))) ((B_dData_dList.v_append dtb__530) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__532)), Core.C_List_Nil))) (B_dData_dTuple_dOps.v_secondOf res))))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__529, dtb__531)) })))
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
# 1996 "app/Vuna/Target/Native/Module.vuna"
and v_genScalarBinInto = (fun (bud : int) (wrapA : bool) (wrapB : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) (mk : (Vuna_dTarget_dNative_dModel.t_Reg) -> (Vuna_dTarget_dNative_dModel.t_Reg) -> (Vuna_dTarget_dNative_dModel.t_Reg, Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) B_dData_dTuple.t_Tuple2) -> (let nd_uscrut8 = (((((v_genScalarIntoW (bud - 1)) wrapA) st) ((v_pickFirst pool) (v_needsRax b))) a) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__533) -> (match dtb__533 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__534; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__535; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__536 } -> (let nd_uscrut17 = (((((v_genScalarIntoW (bud - 1)) wrapB) st) dtb__536) b) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__537) -> (match dtb__537 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__538; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__539; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__540 } -> (let res = ((mk dtb__534) dtb__538) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__535) ((B_dData_dList.v_append dtb__539) (B_dData_dTuple_dOps.v_secondOf res))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__538, dtb__540)) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1687 "app/Vuna/Target/Native/Module.vuna"
let v_genScalarInto = (fun (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (((((v_genScalarIntoW v_scalarDepthBudget) true) st) pool) ir))

# 2037 "app/Vuna/Target/Native/Module.vuna"
let v_natAddBranch = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__541, dtb__542) -> (match dtb__542 with
  | Core.C_List__x58__x58_ (dtb__543, dtb__544) -> (match dtb__544 with
  | Core.C_List_Nil -> (let nd_uscrut9 = (((((v_genScalarIntoW v_scalarDepthBudget) true) mc0) ((v_pickFirst v_scalarRegs) (v_needsRax dtb__543))) dtb__541) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__545) -> (match dtb__545 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__546; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__547; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__548 } -> (let nd_uscrut18 = (((((v_genScalarIntoW v_scalarDepthBudget) true) mc0) dtb__548) dtb__543) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__549) -> (match dtb__549 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__550; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__551; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__552 } -> (let lP = (v_freshLabel mc0) in (let l = (B_dData_dTuple_dOps.v_firstOf lP) in (let hot = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", dtb__546, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__550)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__550)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__546)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__550)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", l)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__546)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (l)), Core.C_List_Nil)))))))))))) in (let tail = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__546) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__546)))), Core.C_List_Nil))) in (let instrs = ((B_dData_dList.v_append dtb__547) ((B_dData_dList.v_append dtb__551) ((B_dData_dList.v_append hot) tail))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = instrs; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf lP) })))))))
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

# 2009 "app/Vuna/Target/Native/Module.vuna"
let v_genInlineRt = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dSym.t_IrRtSym) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__553) -> (match dtb__553 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtDiv -> (let nd_uscrut4 = mc2 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__554, dtb__555) -> (match dtb__555 with
  | Core.C_List__x58__x58_ (dtb__556, dtb__557) -> (match dtb__556 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__558) -> (match dtb__557 with
  | Core.C_List_Nil -> (match (Vuna_dTarget_dNative_dSelect.v_divPlanOf dtb__558) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__559) -> (let nd_uscrut15 = (((((v_genDivInto v_scalarDepthBudget) mc0) v_scalarRegs) dtb__554) dtb__559) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__560) -> (match dtb__560 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__561; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__562; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__563 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__561) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then dtb__562 else ((B_dData_dList.v_append dtb__562) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__561)))), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__564) -> (if ((B_dData_dList.v_length mc2) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText mc1))) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut6 = ((((((v_genScalarOpW v_scalarDepthBudget) (Core.v_not (mc0).f_FGen_fgAllowDirty)) mc0) v_scalarRegs) (B_dData_dTuple_dOps.v_firstOf dtb__564)) mc2) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__565) -> (match dtb__565 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__566; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__567; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__568 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__566) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then dtb__567 else ((B_dData_dList.v_append dtb__567) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__566)))), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__569) -> (if ((B_dData_dList.v_length mc2) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText mc1))) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = ((((((v_genScalarOpW v_scalarDepthBudget) (Core.v_not (mc0).f_FGen_fgAllowDirty)) mc0) v_scalarRegs) (B_dData_dTuple_dOps.v_firstOf dtb__569)) mc2) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__570) -> (match dtb__570 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__571; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__572; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__573 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__571) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then dtb__572 else ((B_dData_dList.v_append dtb__572) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__571)))), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
))

# 2292 "app/Vuna/Target/Native/Module.vuna"
let v_fitsImm32 = (fun (n : int) -> (if (n >= (-2147483648)) then (n <= 2147483647) else false))

# 2297 "app/Vuna/Target/Native/Module.vuna"
let v_atomOperand = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__574) -> (if ((v_isFloatBindBinder mc0) dtb__574) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__574) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__575) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__575)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__576) -> (if (v_fitsImm32 dtb__576) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__576)))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2309 "app/Vuna/Target/Native/Module.vuna"
let rec v_floatAtomToXmm = (fun (mc0 : t_FGen) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__577) -> (match ((v_poolLabelOf dtb__577) (mc0).f_FGen_fgFloats) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__578) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__578)))), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__579) -> (match ((v_lookupBinder dtb__579) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__580) -> (if ((v_isFloatBindBinder mc0) dtb__579) then (B_dData_dMaybe.C_Maybe_Just ((((v_floatSlotRead mc0) mc1) dtb__580))) else (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__580))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), Core.C_List_Nil)))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__581, dtb__582, dtb__583) -> (((v_floatAtomToXmm mc0) mc1) dtb__583)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1508 "app/Vuna/Target/Native/Module.vuna"
let v_floatBinInline = (fun (mc0 : t_FGen) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__584, dtb__585) -> (match dtb__585 with
  | Core.C_List__x58__x58_ (dtb__586, dtb__587) -> (match dtb__587 with
  | Core.C_List_Nil -> (let nd_uscrut10 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatAtomToXmm mc0) 0) dtb__584); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_floatAtomToXmm mc0) 1) dtb__586) } in (match nd_uscrut10 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__588; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__589 } -> (match dtb__588 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__590) -> (match dtb__589 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__591) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR10, (Core.C_List__x58__x58_ (dtb__590, (Core.C_List__x58__x58_ (dtb__591, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmBin ((v_floatBinOf mc1), 0, 1)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), Core.C_List_Nil)))))), Core.C_List_Nil)))))))))))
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

# 1473 "app/Vuna/Target/Native/Module.vuna"
let v_floatInline = (fun (st : t_FGen) (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (v_isFloatBin sym) then (((v_floatBinInline st) sym) args) else (if (sym = "floatSqrt") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__592, dtb__593) -> (match dtb__593 with
  | Core.C_List_Nil -> (match (((v_floatAtomToXmm st) 0) dtb__592) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__594) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR10, (Core.C_List__x58__x58_ (dtb__594, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmUnop ("sqrt", 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), Core.C_List_Nil)))))), Core.C_List_Nil)))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (sym = "floatAbs") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__595, dtb__596) -> (match dtb__596 with
  | Core.C_List_Nil -> (match (((v_floatAtomToXmm st) 0) dtb__595) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__597) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR10, (Core.C_List__x58__x58_ (dtb__597, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shr", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (0, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), Core.C_List_Nil)))))))))))), Core.C_List_Nil)))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (sym = "floatFromInt") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__598, dtb__599) -> (match dtb__599 with
  | Core.C_List_Nil -> (match (((v_atomToReg st) Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__598) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__600) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR10, (Core.C_List__x58__x58_ (dtb__600, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (0, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), Core.C_List_Nil)))))), Core.C_List_Nil)))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (sym = "intFromFloat") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__601, dtb__602) -> (match dtb__602 with
  | Core.C_List_Nil -> (match (((v_floatAtomToXmm st) 0) dtb__601) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__603) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (dtb__603, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), Core.C_List_Nil)), Core.C_List_Nil)))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 2342 "app/Vuna/Target/Native/Module.vuna"
let rec v_floatAtomToPtr = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__604) -> (match ((v_poolLabelOf dtb__604) (mc0).f_FGen_fgFloats) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__605) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (mc1, dtb__605)), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__606) -> (if ((v_isFloatBindBinder mc0) dtb__606) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__606) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__607) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__607))))), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__608, dtb__609, dtb__610) -> (((v_floatAtomToPtr mc0) mc1) dtb__610)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2424 "app/Vuna/Target/Native/Module.vuna"
let v_cmpMaskOp = (fun (mc0 : string) -> (if (mc0 = "bi_lt_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpltsd")) else (if (mc0 = "bi_le_float") then (B_dData_dMaybe.C_Maybe_Just ("cmplesd")) else (if (mc0 = "bi_gt_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpgtsd")) else (if (mc0 = "bi_ge_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpgesd")) else (if (mc0 = "bi_eq_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpeqsd")) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 2434 "app/Vuna/Target/Native/Module.vuna"
let v_cmpFalseMaskOp = (fun (mc0 : string) -> (if (mc0 = "bi_lt_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpnltsd")) else (if (mc0 = "bi_le_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpnlesd")) else (if (mc0 = "bi_gt_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpngtsd")) else (if (mc0 = "bi_ge_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpngesd")) else (if (mc0 = "bi_eq_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpneqsd")) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 2443 "app/Vuna/Target/Native/Module.vuna"
let v_maskInstrs = (fun (st : t_FGen) (x : int) (op : string) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (match (((v_floatAtomToXmm st) x) a) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__611) -> (match ((v_floatLitLabel st) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__612) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__611) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMaskMem (op, x, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__612)))), Core.C_List_Nil)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatAtomToXmm st) 5) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__613) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__611) ((B_dData_dList.v_append dtb__613) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMask (op, x, 5)), Core.C_List_Nil))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2417 "app/Vuna/Target/Native/Module.vuna"
let v_maskAnd = (fun (st : t_FGen) (x : int) (op : string) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) (lit : string) -> (match (((((v_maskInstrs st) x) op) a) b) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__614) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__614) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (6, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (lit)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin ("andpd", x, 6)), Core.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
))

# 2463 "app/Vuna/Target/Native/Module.vuna"
let rec v_onlyZeroDigits = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__615, dtb__616) -> (if (if (dtb__615 = 48) then true else (dtb__615 = 46)) then (v_onlyZeroDigits dtb__616) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 2457 "app/Vuna/Target/Native/Module.vuna"
let rec v_floatLitIsPlusZero = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__617) -> (if (Vuna_dIr_dFloatLiteral.v_irFloatLitNegative dtb__617) then false else (v_onlyZeroDigits (Core.dtp_unpack dtb__617)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__618, dtb__619, dtb__620) -> (v_floatLitIsPlusZero dtb__620)
  | _ -> false
))

# 2392 "app/Vuna/Target/Native/Module.vuna"
let v_floatCondMasked = (fun (mc0 : t_FGen) (mc1 : int) (mc2 : string) (mc3 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc4 : Vuna_dIr_dModel.t_Ir) (mc5 : Vuna_dIr_dModel.t_Ir) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__621, dtb__622) -> (match dtb__622 with
  | Core.C_List__x58__x58_ (dtb__623, dtb__624) -> (match dtb__624 with
  | Core.C_List_Nil -> (let nd_uscrut13 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_floatLitLabel mc0) mc4); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_floatLitLabel mc0) mc5) } in (match nd_uscrut13 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__625; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__626 } -> (match dtb__625 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__627) -> (match dtb__626 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__628) -> (if (if (v_floatLitIsPlusZero mc4) then (v_floatLitIsPlusZero mc5) else false) then (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__627)))), Core.C_List_Nil)))) else (if (v_floatLitIsPlusZero mc5) then (match (v_cmpMaskOp mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__629) -> ((((((v_maskAnd mc0) mc1) dtb__629) dtb__621) dtb__623) dtb__627)
  | _ -> failwith "DT: impossible branch"
) else (if (v_floatLitIsPlusZero mc4) then (match (v_cmpFalseMaskOp mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__630) -> ((((((v_maskAnd mc0) mc1) dtb__630) dtb__621) dtb__623) dtb__628)
  | _ -> failwith "DT: impossible branch"
) else (match (v_cmpMaskOp mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__631) -> (match (((((v_maskInstrs mc0) mc1) dtb__631) dtb__621) dtb__623) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__632) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__632) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (6, mc1)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (7, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__627)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin ("andpd", mc1, 7)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (7, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__628)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin ("andnpd", 6, 7)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin ("orpd", mc1, 6)), Core.C_List_Nil)))))))))))))))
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

# 2649 "app/Vuna/Target/Native/Module.vuna"
let v_rememberCallee = (fun (b : Vuna_dIr_dModel.t_IrBinder) (value : Vuna_dIr_dModel.t_Ir) (st : t_FGen) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) value) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__633) -> { st with f_FGen_fgKnown = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (b).Vuna_dIr_dModel.f_IrBinder_irBinderId; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__633 }, (st).f_FGen_fgKnown)) }
  | B_dData_dMaybe.C_Maybe_Nothing -> st
  | _ -> failwith "DT: impossible branch"
))

# 2638 "app/Vuna/Target/Native/Module.vuna"
let rec v_bindLamArgs = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc3 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__634, dtb__635) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__636, dtb__637) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__638, dtb__639) -> (let st1 = ((((v_pushBinderCls dtb__634) dtb__638) (((v_binderCls mc0) (B_dData_dMaybe.C_Maybe_Just (((v_valueCls mc0) dtb__636)))) dtb__634)) mc0) in (let st2 = (((v_rememberCallee dtb__634) dtb__636) st1) in ((((v_bindLamArgs st2) dtb__635) dtb__637) dtb__639)))
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 2763 "app/Vuna/Target/Native/Module.vuna"
let v_closureArgRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, Core.C_List_Nil))))))))))

# 560 "app/Vuna/Target/Native/Module.vuna"
let v_valueWrapperFunc = (fun (modPath : string Core.t_List) (label : string) (arity : int) (target : string) -> (if (arity <= (B_dData_dList.v_length v_closureArgRegs)) then { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = label; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = 0; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append (v_wrapperShifts arity)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (target)), Core.C_List_Nil))); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = modPath } else (let slots = ((B_dData_dList.v_range 0) arity) in (let loads = ((B_dData_dList.v_concatMap (fun (i : int) -> ((B_dData_dList.v_append (v_closureArgLoad i)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff i))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) slots) in (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes arity) in (let body = ((B_dData_dList.v_append loads) ((v_tailCallSlotsInstrs target) slots)) in { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = label; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = frame; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) body))) body); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = modPath }))))))

# 694 "app/Vuna/Target/Native/Module.vuna"
let v_genValueClosure = (fun (st : t_FGen) (modPath : string Core.t_List) (label : string) (arity : int) (target : string) -> (let staticLabel = ((v_nativeStaticClosureLabel label) arity) in (let st1 = (if ((v_hasFuncLabel label) (st).f_FGen_fgLams) then st else { st with f_FGen_fgLams = ((B_dData_dList.v_append (st).f_FGen_fgLams) (Core.C_List__x58__x58_ (((((v_valueWrapperFunc modPath) label) arity) target), Core.C_List_Nil))) }) in (let st2 = (if ((v_hasNativeClosure staticLabel) (st1).f_FGen_fgStatics) then st1 else { st1 with f_FGen_fgStatics = ((B_dData_dList.v_append (st1).f_FGen_fgStatics) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel = staticLabel; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncCode = label; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncArity = arity }, Core.C_List_Nil))) }) in (let body = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, staticLabel)), Core.C_List_Nil)) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))

# 717 "app/Vuna/Target/Native/Module.vuna"
let v_closureCallSlotsInstrs = (fun (clo : int) (slots : int Core.t_List) -> (let regSlots = ((B_dData_dList.v_take (B_dData_dList.v_length v_closureArgRegs)) slots) in (let stackSlots = ((B_dData_dList.v_drop (B_dData_dList.v_length v_closureArgRegs)) slots) in (let k = (B_dData_dList.v_length stackSlots) in (let pad = (Vuna_dTarget_dNative_dAbi.v_nativeStackPadBytes k) in (let popped = ((bi_natMul 8 k) + pad) in ((B_dData_dList.v_append (v_pushStackArgs stackSlots)) ((B_dData_dList.v_append ((v_loadArgRegs v_closureArgRegs) regSlots)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff clo))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), Core.C_List_Nil))))) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), Core.C_List_Nil))) (if (popped = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (popped)))), Core.C_List_Nil)))))))))))))

# 730 "app/Vuna/Target/Native/Module.vuna"
let v_closureTailCallSlotsInstrs = (fun (clo : int) (slots : int Core.t_List) -> (let regSlots = ((B_dData_dList.v_take (B_dData_dList.v_length v_closureArgRegs)) slots) in (let stackSlots = ((B_dData_dList.v_drop (B_dData_dList.v_length v_closureArgRegs)) slots) in ((B_dData_dList.v_append (((v_tailStackArgMoves (B_dData_dList.v_length v_closureArgRegs)) (B_dData_dList.v_length v_closureArgRegs)) stackSlots)) ((B_dData_dList.v_append ((v_loadArgRegs v_closureArgRegs) regSlots)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff clo))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), Core.C_List_Nil)))))))))))))))

# 741 "app/Vuna/Target/Native/Module.vuna"
let v_genApplyCall = (fun (st : t_FGen) (isTail : bool) (clo : int) (args : int Core.t_List) -> (let k = (B_dData_dList.v_length args) in (let idx = (st).f_FGen_fgNextLabel in (let lSlow = (Vuna_dTarget_dNative_dAbi.v_nativeJumpLabel idx) in (let lEnd = (Vuna_dTarget_dNative_dAbi.v_nativeJumpLabel (idx + 1)) in (let st1 = { st with f_FGen_fgNextLabel = (idx + 2) } in (let pad = (Vuna_dTarget_dNative_dAbi.v_nativeStackPadBytes k) in (let pushes = ((B_dData_dList.v_concatMap v_pushOne) (B_dData_dList.v_reverse args)) in (let head = (if (pad = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), Core.C_List_Nil))) in (let slowPart = ((B_dData_dList.v_append head) ((B_dData_dList.v_append pushes) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff clo))))), Core.C_List_Nil))))))) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "apply"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (((8 * k) + pad))))), Core.C_List_Nil))))))) in (let tailFits = (if isTail then ((v_tailCallFits st) ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount k) (B_dData_dList.v_length v_closureArgRegs))) else false) in (let fastPart = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff clo))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", lSlow)), Core.C_List_Nil))))))))) (if tailFits then ((v_closureTailCallSlotsInstrs clo) args) else ((B_dData_dList.v_append ((v_closureCallSlotsInstrs clo) args)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lEnd)), Core.C_List_Nil))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append fastPart) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lSlow)), Core.C_List_Nil))) ((B_dData_dList.v_append slowPart) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))))))))))

# 2768 "app/Vuna/Target/Native/Module.vuna"
let rec v_binderRefsOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__640) -> (v_binderRefsOf dtb__640)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__641) -> (Core.C_List__x58__x58_ ((dtb__641).Vuna_dIr_dModel.f_IrBinder_irBinderId, Core.C_List_Nil))
  | _ -> (v_binderRefsChildren mc0)
))
# 2910 "app/Vuna/Target/Native/Module.vuna"
and v_binderRefsChildren = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__642, dtb__643, dtb__644, dtb__645, dtb__646) -> (v_binderRefsOf dtb__646)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__647) -> (v_binderRefsList dtb__647)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__648, dtb__649, dtb__650, dtb__651, dtb__652) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__648)) ((B_dData_dList.v_append (v_binderRefsAlt dtb__650)) ((B_dData_dList.v_append (v_binderRefsAlt dtb__651)) (v_binderRefsAlt dtb__652))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__653, dtb__654, dtb__655, dtb__656) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__655)) (v_binderRefsAlts dtb__656))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__657, dtb__658, dtb__659) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__657)) ((B_dData_dList.v_append (v_binderRefsOf dtb__658)) (v_binderRefsOf dtb__659)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__660, dtb__661, dtb__662) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__661)) (v_binderRefsOf dtb__662))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__663, dtb__664, dtb__665) -> (v_binderRefsOf dtb__665)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__666, dtb__667, dtb__668) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__667)) (v_binderRefsOf dtb__668))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__669, dtb__670, dtb__671) -> (v_binderRefsOf dtb__671)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__672, dtb__673) -> (v_binderRefsList dtb__673)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__674, dtb__675, dtb__676, dtb__677) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__674)) (v_binderRefsFields dtb__676))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__678, dtb__679, dtb__680, dtb__681) -> (v_binderRefsOf dtb__678)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__682, dtb__683, dtb__684, dtb__685) -> (v_binderRefsList dtb__685)
  | _ -> Core.C_List_Nil
))
# 2929 "app/Vuna/Target/Native/Module.vuna"
and v_binderRefsList = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__686, dtb__687) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__686)) (v_binderRefsList dtb__687))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 2933 "app/Vuna/Target/Native/Module.vuna"
and v_binderRefsFields = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__688, dtb__689) -> ((B_dData_dList.v_append (v_binderRefsOf (B_dData_dTuple_dOps.v_secondOf dtb__688))) (v_binderRefsFields dtb__689))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 2937 "app/Vuna/Target/Native/Module.vuna"
and v_binderRefsAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__690, dtb__691) -> ((B_dData_dList.v_append (v_binderRefsOf (Vuna_dIr_dModel.v_irAltBodyOf dtb__690))) (v_binderRefsAlts dtb__691))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 2941 "app/Vuna/Target/Native/Module.vuna"
and v_binderRefsAlt = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__692) -> (v_binderRefsOf (Vuna_dIr_dModel.v_irAltBodyOf dtb__692))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2789 "app/Vuna/Target/Native/Module.vuna"
let v_eqTag = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__693, dtb__694) -> (match dtb__693 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__695) -> (match dtb__695 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEqInt -> (match dtb__694 with
  | Core.C_List__x58__x58_ (dtb__696, dtb__697) -> (match dtb__696 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__698) -> (match dtb__697 with
  | Core.C_List__x58__x58_ (dtb__699, dtb__700) -> (match dtb__699 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__701) -> (match dtb__700 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__701; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__698 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__702) -> (match dtb__697 with
  | Core.C_List__x58__x58_ (dtb__703, dtb__704) -> (match dtb__703 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__705) -> (match dtb__704 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__702; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__705 }))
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

# 2794 "app/Vuna/Target/Native/Module.vuna"
let rec v_switchCollect = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__706, dtb__707, dtb__708) -> (let nd_uscrut6 = (v_eqTag dtb__706) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | B_dData_dMaybe.C_Maybe_Just (dtb__709) -> (match dtb__709 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__710; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__711 } -> (if (if ((Vuna_dIr_dModel.v_sameBinderId mc0) dtb__710) then (Core.v_not ((v_memInt dtb__711) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) mc1))) else false) then (((v_switchCollect mc0) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__711; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__707 }, mc1))) dtb__708) else { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
))

# 2879 "app/Vuna/Target/Native/Module.vuna"
let rec v_lookupTagLabel = (fun (mc0 : int) (mc1 : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__712, dtb__713) -> (match dtb__712 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__714; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__715 } -> (if (mc0 = dtb__714) then (B_dData_dMaybe.C_Maybe_Just (dtb__715)) else ((v_lookupTagLabel mc0) dtb__713))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2869 "app/Vuna/Target/Native/Module.vuna"
let rec v_tableEntriesList = (fun (mc0 : int Core.t_List) (mc1 : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : string) (mc3 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__716, dtb__717) -> (let l = (match ((v_lookupTagLabel dtb__716) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__718) -> dtb__718
  | B_dData_dMaybe.C_Maybe_Nothing -> mc2
  | _ -> failwith "DT: impossible branch"
) in (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (l)), ((((v_tableEntriesList dtb__717) mc1) mc2) mc3))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2866 "app/Vuna/Target/Native/Module.vuna"
let v_tableEntries = (fun (span : int) (tagLabels : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (fbL : string) (tableL : string) -> ((((v_tableEntriesList ((B_dData_dList.v_range 0) (span + 1))) tagLabels) fbL) tableL))

# 2883 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_zipTags = (fun (mc0 : int Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__719, dtb__720) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__721, dtb__722) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__719; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__721 }, ((v_zipTags dtb__720) dtb__722)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2891 "app/Vuna/Target/Native/Module.vuna"
let rec v_allocLabelsGo = (fun (n : int) (st : t_FGen) (acc : string Core.t_List) -> (if (n <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st } else (let p = (v_freshLabel st) in (((v_allocLabelsGo (n - 1)) (B_dData_dTuple_dOps.v_secondOf p)) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), acc))))))

# 2888 "app/Vuna/Target/Native/Module.vuna"
let v_allocLabels = (fun (n : int) (st : t_FGen) -> (((v_allocLabelsGo n) st) Core.C_List_Nil))

# 2900 "app/Vuna/Target/Native/Module.vuna"
let rec v_nth = (fun (mc0 : int) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__723, dtb__724) -> (if (mc0 = 0) then dtb__723 else ((v_nth (mc0 - 1)) dtb__724))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 2904 "app/Vuna/Target/Native/Module.vuna"
let v_minInt2 = (fun (a : int) (b : int) -> (if (a <= b) then a else b))

# 2815 "app/Vuna/Target/Native/Module.vuna"
let rec v_minList = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__725, dtb__726) -> ((v_minInt2 dtb__725) (v_minList dtb__726))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 2907 "app/Vuna/Target/Native/Module.vuna"
let v_maxInt2 = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 2819 "app/Vuna/Target/Native/Module.vuna"
let rec v_maxList = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__727, dtb__728) -> ((v_maxInt2 dtb__727) (v_maxList dtb__728))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 2805 "app/Vuna/Target/Native/Module.vuna"
let v_switchDense = (fun (alts : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let ks = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) alts) in (if ((B_dData_dList.v_length alts) < 4) then false else (if (Core.v_not ((v_memInt 0) ks)) then false else (if ((v_minList ks) < 0) then false else ((v_maxList ks) <= (bi_natAdd (bi_natMul 2 (B_dData_dList.v_length alts)) 2)))))))

# 2778 "app/Vuna/Target/Native/Module.vuna"
let v_switchOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__729, dtb__730, dtb__731) -> (let nd_uscrut4 = (v_eqTag dtb__729) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__732) -> (match dtb__732 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__733; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__734 } -> (let p = (((v_switchCollect dtb__733) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__734; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__730 }, Core.C_List_Nil))) dtb__731) in (let alts = (B_dData_dTuple_dOps.v_firstOf p) in (if (v_switchDense alts) then (B_dData_dMaybe.C_Maybe_Just ({ f_SwitchPlan_swScrut = dtb__733; f_SwitchPlan_swAlts = (B_dData_dList.v_reverse alts); f_SwitchPlan_swFallback = (B_dData_dTuple_dOps.v_secondOf p) })) else B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2956 "app/Vuna/Target/Native/Module.vuna"
let rec v_memBinderId = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__735, dtb__736) -> (if (mc0 = dtb__735) then true else ((v_memBinderId mc0) dtb__736))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 852 "app/Vuna/Target/Native/Module.vuna"
let v_anyArgRefs = (fun (b : Vuna_dIr_dModel.t_IrBinder) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else ((v_memBinderId (b).Vuna_dIr_dModel.f_IrBinder_irBinderId) (v_binderRefsOf a))))) false) args))

# 2953 "app/Vuna/Target/Native/Module.vuna"
let v_capUsed = (fun (mc0 : int Core.t_List) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__737; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__738 } -> ((v_memBinderId (dtb__737).Vuna_dIr_dModel.f_IrBinder_irBinderId) mc0)
  | _ -> failwith "DT: impossible branch"
))

# 2947 "app/Vuna/Target/Native/Module.vuna"
let v_captureList = (fun (caps : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (let refs = (v_binderRefsOf body) in ((B_dData_dList.v_filter (v_capUsed refs)) caps)))

# 2962 "app/Vuna/Target/Native/Module.vuna"
let rec v_bindCaptures = (fun (mc0 : t_FGen) (mc1 : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__739, dtb__740) -> (match dtb__739 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__741; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__742 } -> (let slotP = (v_freshSlot mc0) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = ((((v_pushBinderCls dtb__741) slot) ((v_slotClsAt dtb__742) mc1)) (B_dData_dTuple_dOps.v_secondOf slotP)) in (let ins = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (16 + (8 * mc3)))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) in ((v_nbind ((((v_bindCaptures st1) mc1) dtb__740) (mc3 + 1))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ins) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 2975 "app/Vuna/Target/Native/Module.vuna"
let v_storeCloCode = (fun (obj : int) (label : string) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, label)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))))))

# 2979 "app/Vuna/Target/Native/Module.vuna"
let v_storeCloArity = (fun (obj : int) (n : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (n)))), Core.C_List_Nil)))))

# 3051 "app/Vuna/Target/Native/Module.vuna"
let v_cat = (fun (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> ((B_dData_dList.v_concatMap (fun (x : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (Obj.magic x))) xs))

# 2327 "app/Vuna/Target/Native/Module.vuna"
let v_floatCmpInline = (fun (st : t_FGen) (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match (Vuna_dTarget_dNative_dSelect.v_floatCompareInstrs sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__743) -> (let nd_uscrut5 = args in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__744, dtb__745) -> (match dtb__745 with
  | Core.C_List__x58__x58_ (dtb__746, dtb__747) -> (match dtb__747 with
  | Core.C_List_Nil -> (let nd_uscrut13 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatAtomToXmm st) 0) dtb__744); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_floatAtomToXmm st) 1) dtb__746) } in (match nd_uscrut13 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__748; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__749 } -> (match dtb__748 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__750) -> (match dtb__749 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__751) -> (B_dData_dMaybe.C_Maybe_Just ((v_cat (Core.C_List__x58__x58_ (dtb__750, (Core.C_List__x58__x58_ (dtb__751, (Core.C_List__x58__x58_ (dtb__743, Core.C_List_Nil)))))))))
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

# 2260 "app/Vuna/Target/Native/Module.vuna"
let v_condBranch = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__752, dtb__753) -> (match dtb__753 with
  | Core.C_List__x58__x58_ (dtb__754, dtb__755) -> (match dtb__754 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__756, dtb__757) -> (match dtb__756 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__758) -> (match dtb__758 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtSub -> (match dtb__757 with
  | Core.C_List__x58__x58_ (dtb__759, dtb__760) -> (match dtb__760 with
  | Core.C_List__x58__x58_ (dtb__761, dtb__762) -> (match dtb__761 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__763) -> (match dtb__762 with
  | Core.C_List_Nil -> (match dtb__755 with
  | Core.C_List__x58__x58_ (dtb__764, dtb__765) -> (match dtb__764 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__766) -> (if (dtb__766 = 0) then (match dtb__765 with
  | Core.C_List_Nil -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__767) -> (if (if (if (dtb__763 >= 0) then (v_fitsImm32 dtb__763) else false) then ((B_dData_dTuple_dOps.v_firstOf ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) dtb__759)) >= dtb__763) else false) then (match ((v_atomOperand mc0) dtb__759) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__768) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__768, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__763)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__767 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__769) -> (let nd_uscrut24 = dtb__753 in (match nd_uscrut24 with
  | Core.C_List__x58__x58_ (dtb__770, dtb__771) -> (match dtb__771 with
  | Core.C_List__x58__x58_ (dtb__772, dtb__773) -> (match dtb__773 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__772) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__774) -> (let nd_uscrut34 = (((v_genScalarInto mc0) v_scalarRegs) dtb__770) in (match nd_uscrut34 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__775) -> (match dtb__775 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__776; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__777; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__778 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__777) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__776)), dtb__774)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__769 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__752)) dtb__753) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__779) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__779) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
) else (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__780) -> (let nd_uscrut24 = dtb__753 in (match nd_uscrut24 with
  | Core.C_List__x58__x58_ (dtb__781, dtb__782) -> (match dtb__782 with
  | Core.C_List__x58__x58_ (dtb__783, dtb__784) -> (match dtb__784 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__783) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__785) -> (let nd_uscrut34 = (((v_genScalarInto mc0) v_scalarRegs) dtb__781) in (match nd_uscrut34 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__786) -> (match dtb__786 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__787; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__788; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__789 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__788) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__787)), dtb__785)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__780 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__752)) dtb__753) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__790) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__790) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__791) -> (let nd_uscrut23 = dtb__753 in (match nd_uscrut23 with
  | Core.C_List__x58__x58_ (dtb__792, dtb__793) -> (match dtb__793 with
  | Core.C_List__x58__x58_ (dtb__794, dtb__795) -> (match dtb__795 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__794) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__796) -> (let nd_uscrut33 = (((v_genScalarInto mc0) v_scalarRegs) dtb__792) in (match nd_uscrut33 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__797) -> (match dtb__797 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__798; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__799; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__800 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__799) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__798)), dtb__796)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__791 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__752)) dtb__753) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__801) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__801) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__802) -> (let nd_uscrut20 = dtb__753 in (match nd_uscrut20 with
  | Core.C_List__x58__x58_ (dtb__803, dtb__804) -> (match dtb__804 with
  | Core.C_List__x58__x58_ (dtb__805, dtb__806) -> (match dtb__806 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__805) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__807) -> (let nd_uscrut30 = (((v_genScalarInto mc0) v_scalarRegs) dtb__803) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__808) -> (match dtb__808 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__809; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__810; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__811 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__810) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__809)), dtb__807)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__802 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__752)) dtb__753) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__812) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__812) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__813) -> (let nd_uscrut19 = dtb__753 in (match nd_uscrut19 with
  | Core.C_List__x58__x58_ (dtb__814, dtb__815) -> (match dtb__815 with
  | Core.C_List__x58__x58_ (dtb__816, dtb__817) -> (match dtb__817 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__816) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__818) -> (let nd_uscrut29 = (((v_genScalarInto mc0) v_scalarRegs) dtb__814) in (match nd_uscrut29 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__819) -> (match dtb__819 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__820; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__821; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__822 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__821) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__820)), dtb__818)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__813 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__752)) dtb__753) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__823) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__823) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__824) -> (let nd_uscrut18 = dtb__753 in (match nd_uscrut18 with
  | Core.C_List__x58__x58_ (dtb__825, dtb__826) -> (match dtb__826 with
  | Core.C_List__x58__x58_ (dtb__827, dtb__828) -> (match dtb__828 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__827) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__829) -> (let nd_uscrut28 = (((v_genScalarInto mc0) v_scalarRegs) dtb__825) in (match nd_uscrut28 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__830) -> (match dtb__830 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__831; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__832; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__833 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__832) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__831)), dtb__829)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__824 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__752)) dtb__753) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__834) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__834) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__835) -> (let nd_uscrut15 = dtb__753 in (match nd_uscrut15 with
  | Core.C_List__x58__x58_ (dtb__836, dtb__837) -> (match dtb__837 with
  | Core.C_List__x58__x58_ (dtb__838, dtb__839) -> (match dtb__839 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__838) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__840) -> (let nd_uscrut25 = (((v_genScalarInto mc0) v_scalarRegs) dtb__836) in (match nd_uscrut25 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__841) -> (match dtb__841 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__842; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__843; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__844 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__843) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__842)), dtb__840)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__835 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__752)) dtb__753) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__845) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__845) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__846) -> (let nd_uscrut12 = dtb__753 in (match nd_uscrut12 with
  | Core.C_List__x58__x58_ (dtb__847, dtb__848) -> (match dtb__848 with
  | Core.C_List__x58__x58_ (dtb__849, dtb__850) -> (match dtb__850 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__849) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__851) -> (let nd_uscrut22 = (((v_genScalarInto mc0) v_scalarRegs) dtb__847) in (match nd_uscrut22 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__852) -> (match dtb__852 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__853; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__854; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__855 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__854) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__853)), dtb__851)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__846 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__752)) dtb__753) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__856) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__856) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__857) -> (let nd_uscrut12 = dtb__753 in (match nd_uscrut12 with
  | Core.C_List__x58__x58_ (dtb__858, dtb__859) -> (match dtb__859 with
  | Core.C_List__x58__x58_ (dtb__860, dtb__861) -> (match dtb__861 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__860) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__862) -> (let nd_uscrut22 = (((v_genScalarInto mc0) v_scalarRegs) dtb__858) in (match nd_uscrut22 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__863) -> (match dtb__863 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__864; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__865; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__866 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__865) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__864)), dtb__862)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__857 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__752)) dtb__753) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__867) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__867) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__868) -> (let nd_uscrut11 = dtb__753 in (match nd_uscrut11 with
  | Core.C_List__x58__x58_ (dtb__869, dtb__870) -> (match dtb__870 with
  | Core.C_List__x58__x58_ (dtb__871, dtb__872) -> (match dtb__872 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__871) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__873) -> (let nd_uscrut21 = (((v_genScalarInto mc0) v_scalarRegs) dtb__869) in (match nd_uscrut21 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__874) -> (match dtb__874 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__875; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__876; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__877 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__876) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__875)), dtb__873)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__868 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__752)) dtb__753) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__878) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__878) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__879) -> (let nd_uscrut9 = dtb__753 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__880, dtb__881) -> (match dtb__881 with
  | Core.C_List__x58__x58_ (dtb__882, dtb__883) -> (match dtb__883 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__882) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__884) -> (let nd_uscrut19 = (((v_genScalarInto mc0) v_scalarRegs) dtb__880) in (match nd_uscrut19 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__885) -> (match dtb__885 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__886; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__887; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__888 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__887) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__886)), dtb__884)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__879 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__752)) dtb__753) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__889) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__889) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__752)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__890) -> (let nd_uscrut6 = dtb__753 in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__891, dtb__892) -> (match dtb__892 with
  | Core.C_List__x58__x58_ (dtb__893, dtb__894) -> (match dtb__894 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__893) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__895) -> (let nd_uscrut16 = (((v_genScalarInto mc0) v_scalarRegs) dtb__891) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__896) -> (match dtb__896 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__897; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__898; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__899 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__898) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__897)), dtb__895)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__890 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__752)) dtb__753) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__900) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__900) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2364 "app/Vuna/Target/Native/Module.vuna"
let v_floatTreeCond = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : Vuna_dIr_dModel.t_Ir) (mc4 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__901, dtb__902) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__903, dtb__904) -> (match ((((((v_floatCondMasked mc0) dtb__901) (Vuna_dIr_dSym.v_irRtSymText dtb__903)) dtb__904) mc3) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__905) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__901; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__905; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__902 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Vuna_dTarget_dNative_dSelect.v_floatCompareInstrsAt 4) 5) (Vuna_dIr_dSym.v_irRtSymText dtb__903)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__906) -> (let nd_uscrut13 = dtb__904 in (match nd_uscrut13 with
  | Core.C_List__x58__x58_ (dtb__907, dtb__908) -> (match dtb__908 with
  | Core.C_List__x58__x58_ (dtb__909, dtb__910) -> (match dtb__910 with
  | Core.C_List_Nil -> (let nd_uscrut21 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatAtomToXmm mc0) 4) dtb__907); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_floatAtomToXmm mc0) 5) dtb__909) } in (match nd_uscrut21 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__911; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__912 } -> (match dtb__911 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__913) -> (match dtb__912 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__914) -> (let nd_uscrut30 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatAtomToPtr mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rcx) mc3); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_floatAtomToPtr mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdx) mc4) } in (match nd_uscrut30 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__915; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__916 } -> (match dtb__915 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__917) -> (match dtb__916 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__918) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__901; B_dData_dTuple.f_Tuple3_t3_u1 = (v_cat (Core.C_List__x58__x58_ (dtb__913, (Core.C_List__x58__x58_ (dtb__914, (Core.C_List__x58__x58_ (dtb__906, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil)), (Core.C_List__x58__x58_ (dtb__917, (Core.C_List__x58__x58_ (dtb__918, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovz", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__901, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), Core.C_List_Nil)))), Core.C_List_Nil))))))))))))))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__902 }))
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

# 1266 "app/Vuna/Target/Native/Module.vuna"
let rec v_floatTree = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__919, dtb__920) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__921, dtb__922, dtb__923) -> (((v_floatTree mc0) (Core.C_List__x58__x58_ (dtb__919, dtb__920))) dtb__923)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__924) -> (match ((v_lookupBinder dtb__924) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__925) -> (if ((v_isFloatBindBinder mc0) dtb__924) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__919; B_dData_dTuple.f_Tuple3_t3_u1 = (((v_floatSlotRead mc0) dtb__919) dtb__925); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__920 })) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__919; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__925))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__919, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__920 })))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__926) -> (match ((v_poolLabelOf dtb__926) (mc0).f_FGen_fgFloats) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__927) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__919; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__919, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__927)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__920 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__928, dtb__929) -> (if (v_isFloatBin (Vuna_dIr_dSym.v_irRtSymText dtb__928)) then ((((v_floatTreeBin mc0) (Core.C_List__x58__x58_ (dtb__919, dtb__920))) (Vuna_dIr_dSym.v_irRtSymText dtb__928)) dtb__929) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__930, dtb__931, dtb__932) -> ((((v_floatTreeApp mc0) (Core.C_List__x58__x58_ (dtb__919, dtb__920))) dtb__931) dtb__932)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__933, dtb__934, dtb__935) -> (((((v_floatTreeCond mc0) (Core.C_List__x58__x58_ (dtb__919, dtb__920))) dtb__933) dtb__934) dtb__935)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__936) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__937, dtb__938, dtb__939, dtb__940) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__941, dtb__942, dtb__943, dtb__944) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__945, dtb__946, dtb__947, dtb__948) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__949) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__950) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__951) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__952) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__953, dtb__954, dtb__955) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__956, dtb__957, dtb__958) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__959) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__960, dtb__961, dtb__962, dtb__963) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__964, dtb__965, dtb__966, dtb__967, dtb__968) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__969) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__970, dtb__971, dtb__972, dtb__973, dtb__974) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1307 "app/Vuna/Target/Native/Module.vuna"
and v_floatTreeBin = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : string) (mc3 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__975, dtb__976) -> (match dtb__976 with
  | Core.C_List__x58__x58_ (dtb__977, dtb__978) -> (match dtb__978 with
  | Core.C_List_Nil -> (match (((v_floatTree mc0) mc1) dtb__975) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__979) -> (match dtb__979 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__980; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__981; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__982 } -> (match ((v_floatLitLabel mc0) dtb__977) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__983) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__980; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__981) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmBinMem ((v_floatBinOf mc2), dtb__980, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__983)))), Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__982 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatTree mc0) dtb__982) dtb__977) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__984) -> (match dtb__984 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__985; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__986; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__987 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__980; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__981) ((B_dData_dList.v_append dtb__986) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmBin ((v_floatBinOf mc2), dtb__980, dtb__985)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__985, dtb__987)) }))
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
# 1332 "app/Vuna/Target/Native/Module.vuna"
and v_floatTreeApp = (fun (st : t_FGen) (pool : int Core.t_List) (f : Vuna_dIr_dModel.t_Ir) (a : Vuna_dIr_dModel.t_Ir) -> (match ((v_floatLeafSymOf st) f) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__988) -> ((((v_floatTreeLeafApp st) pool) dtb__988) a)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1349 "app/Vuna/Target/Native/Module.vuna"
and v_floatTreeLeafApp = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : string) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__989, dtb__990) -> (if (mc2 = "floatSqrt") then ((((v_floatTreeUn mc0) (Core.C_List__x58__x58_ (dtb__989, dtb__990))) "sqrt") mc3) else (if (mc2 = "floatAbs") then (if ((v_floatNonNegative mc0) mc3) then (((v_floatTree mc0) (Core.C_List__x58__x58_ (dtb__989, dtb__990))) mc3) else ((((v_floatTreeUn mc0) (Core.C_List__x58__x58_ (dtb__989, dtb__990))) "abs") mc3)) else (if (mc2 = "floatFromInt") then (match (((v_atomToReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__991) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__989; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__991) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (dtb__989, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__990 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> failwith "DT: impossible branch"
))
# 1386 "app/Vuna/Target/Native/Module.vuna"
and v_floatTreeUn = (fun (st : t_FGen) (pool : int Core.t_List) (mode : string) (a : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut4 = (((v_floatTree st) pool) a) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__992) -> (match dtb__992 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__993; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__994; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__995 } -> (if (mode = "sqrt") then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__993; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__994) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmUnop ("sqrt", dtb__993)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__995 })) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__993; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__994) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax, dtb__993)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shr", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (dtb__993, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__995 })))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 1455 "app/Vuna/Target/Native/Module.vuna"
let v_floatTreeIntoXmm0 = (fun (st : t_FGen) (ir : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut2 = (((v_floatTree st) (Core.C_List__x58__x58_ (0, (Core.C_List__x58__x58_ (1, (Core.C_List__x58__x58_ (2, (Core.C_List__x58__x58_ (3, Core.C_List_Nil))))))))) ir) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__996) -> (match dtb__996 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__997; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__998; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__999 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__998))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1461 "app/Vuna/Target/Native/Module.vuna"
let v_floatTreeInline = (fun (st : t_FGen) (ir : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut2 = (((v_floatTree st) (Core.C_List__x58__x58_ (0, (Core.C_List__x58__x58_ (1, (Core.C_List__x58__x58_ (2, (Core.C_List__x58__x58_ (3, Core.C_List_Nil))))))))) ir) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1000) -> (match dtb__1000 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1001; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1002; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1003 } -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR11, (Core.C_List__x58__x58_ (dtb__1002, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R11, 0)), dtb__1001)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)))), Core.C_List_Nil)))), Core.C_List_Nil)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1240 "app/Vuna/Target/Native/Module.vuna"
let v_floatTreeOf = (fun (st : t_FGen) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (v_isFloatBin (Vuna_dIr_dSym.v_irRtSymText sym)) then ((v_floatTreeInline st) (Vuna_dIr_dModel.C_Ir_IrRtApp (sym, args))) else (if (if (if ((Vuna_dIr_dSym.v_irRtSymText sym) = "floatSqrt") then true else ((Vuna_dIr_dSym.v_irRtSymText sym) = "floatAbs")) then true else ((Vuna_dIr_dSym.v_irRtSymText sym) = "floatFromInt")) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__1004, dtb__1005) -> (match dtb__1005 with
  | Core.C_List_Nil -> ((v_floatTreeInline st) (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrRt (sym)), dtb__1004)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 3054 "app/Vuna/Target/Native/Module.vuna"
let rec v_listLengthI = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1006, dtb__1007) -> (1 + (v_listLengthI dtb__1007))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 3059 "app/Vuna/Target/Native/Module.vuna"
let rec v_lastIsTerminal = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1008, dtb__1009) -> (match dtb__1008 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__1010) -> ((v_listLengthI dtb__1009) = 0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__1011) -> ((v_listLengthI dtb__1009) = 0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> ((v_listLengthI dtb__1009) = 0)
  | _ -> (v_lastIsTerminal dtb__1009)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 3067 "app/Vuna/Target/Native/Module.vuna"
let rec v_hasCallInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1012, dtb__1013) -> (match dtb__1012 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__1014) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__1015) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IPush (dtb__1016) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__1017) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__1018) -> true
  | _ -> (v_hasCallInstr dtb__1013)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 3077 "app/Vuna/Target/Native/Module.vuna"
let v_setLocal = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))

# 3080 "app/Vuna/Target/Native/Module.vuna"
let v_getLocal = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), Core.C_List_Nil)))

# 3085 "app/Vuna/Target/Native/Module.vuna"
let v_setObjFromSlot = (fun (obj : int) (off : int) (fromSlot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff fromSlot))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, off)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "write_barrier"))), Core.C_List_Nil)))))))))))

# 3097 "app/Vuna/Target/Native/Module.vuna"
let v_setObjFromSlotFresh = (fun (obj : int) (off : int) (fromSlot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff fromSlot))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, off)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))))))

# 2983 "app/Vuna/Target/Native/Module.vuna"
let rec v_storeCapsAt = (fun (mc0 : int) (mc1 : int) (mc2 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1019, dtb__1020) -> ((B_dData_dList.v_append (((v_setObjFromSlotFresh mc0) (16 + (8 * mc1))) (B_dData_dTuple_dOps.v_secondOf dtb__1019))) (((v_storeCapsAt mc0) (mc1 + 1)) dtb__1020))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3105 "app/Vuna/Target/Native/Module.vuna"
let v_setObjImm = (fun (obj : int) (off : int) (imm : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, off)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (imm)))), Core.C_List_Nil)))))

# 3109 "app/Vuna/Target/Native/Module.vuna"
let v_getObjField = (fun (obj : int) (off : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, off)))), Core.C_List_Nil)))))

# 3114 "app/Vuna/Target/Native/Module.vuna"
let v_inlineAllocClass = (fun (payload : int) -> (if (payload <= 8) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = 16; B_dData_dTuple.f_Tuple2_t2_u1 = 0 })) else (if (payload <= 24) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = 32; B_dData_dTuple.f_Tuple2_t2_u1 = 1 })) else B_dData_dMaybe.C_Maybe_Nothing)))

# 3122 "app/Vuna/Target/Native/Module.vuna"
let rec v_classAtLeast = (fun (need : int) (cls : int) (n : int) -> (if (if (n <= 1) then true else (cls >= need)) then cls else (((v_classAtLeast need) (cls * 2)) (n - 1))))

# 3118 "app/Vuna/Target/Native/Module.vuna"
let v_classOfPayload = (fun (payload : int) -> (((v_classAtLeast (payload + Vuna_dTarget_dNative_dAbi.v_nativeBlockHeaderBytes)) Vuna_dTarget_dNative_dAbi.v_nativeMinBlockBytes) Vuna_dTarget_dNative_dAbi.v_nativeClassCount))

# 3129 "app/Vuna/Target/Native/Module.vuna"
let v_tailZero = (fun (slots : int) (payload : int) -> ((B_dData_dList.v_map (fun (i : int) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (8 * i))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))))) ((B_dData_dList.v_range slots) ((if 8 = 0 then failwith "division by zero" else (v_classOfPayload payload) / 8) - 1))))

# 3136 "app/Vuna/Target/Native/Module.vuna"
let v_genAlloc = (fun (st : t_FGen) (slots : int) -> (let slotP = (v_freshSlot st) in (let obj = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf slotP) in (let payload = (8 * slots) in (let nd_uscrut6 = (v_inlineAllocClass payload) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1021) -> (match dtb__1021 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1022; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1023 } -> (let instrs = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeAllocClassLabel dtb__1022))), Core.C_List_Nil))) ((B_dData_dList.v_append ((v_tailZero slots) payload)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple3_t3_u0 = instrs; B_dData_dTuple.f_Tuple3_t3_u1 = obj; B_dData_dTuple.f_Tuple3_t3_u2 = st1 })
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let instrs = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (payload)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc_fast"))), Core.C_List_Nil))))) ((B_dData_dList.v_append ((v_tailZero slots) payload)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple3_t3_u0 = instrs; B_dData_dTuple.f_Tuple3_t3_u1 = obj; B_dData_dTuple.f_Tuple3_t3_u2 = st1 })
  | _ -> failwith "DT: impossible branch"
)))))))

# 3159 "app/Vuna/Target/Native/Module.vuna"
let rec v_storeSlotFields = (fun (mc0 : int) (mc1 : int) (mc2 : int Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1024, dtb__1025) -> ((B_dData_dList.v_append (((v_setObjFromSlotFresh mc0) (8 * mc1)) dtb__1024)) (((v_storeSlotFields mc0) (mc1 + 1)) dtb__1025))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3165 "app/Vuna/Target/Native/Module.vuna"
let v_zeroFieldTagZero = (fun (st : t_FGen) (family : string) (ctor : string) -> (let nd_uscrut3 = ((Vuna_dIr_dFamilyShape.v_irDeclOf family) (st).f_FGen_fgFams) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1026) -> (match dtb__1026 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__1027, dtb__1028, dtb__1029) -> (let nd_uscrut9 = ((Vuna_dIr_dFamilyShape.v_irCtorTagIn dtb__1029) ctor) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1030) -> (if (dtb__1030 = 0) then (let nd_uscrut12 = ((Vuna_dIr_dFamilyShape.v_irCtorArityIn dtb__1029) ctor) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1031) -> (if (dtb__1031 = 0) then true else false)
  | _ -> false
)) else false)
  | _ -> false
))
  | _ -> false
)
  | _ -> false
)))

# 3213 "app/Vuna/Target/Native/Module.vuna"
let v_genCtorFinish = (fun (n : int) (tag : int) (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1032; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1033; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1034 } -> (match ((v_genAlloc dtb__1034) (1 + n)) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1035; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1036; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1037 } -> (let body = (v_cat (Core.C_List__x58__x58_ (dtb__1032, (Core.C_List__x58__x58_ (dtb__1035, (Core.C_List__x58__x58_ ((((v_setObjImm dtb__1036) 0) tag), (Core.C_List__x58__x58_ ((((v_storeSlotFields dtb__1036) 1) dtb__1033), (Core.C_List__x58__x58_ ((v_getLocal dtb__1036), Core.C_List_Nil))))))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1037 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 3231 "app/Vuna/Target/Native/Module.vuna"
let v_genRecordFinish = (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) (flds : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1038; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1039; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1040 } -> (match ((v_genAlloc dtb__1040) (v_listLengthI flds)) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1041; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1042; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1043 } -> (let body = (v_cat (Core.C_List__x58__x58_ (dtb__1038, (Core.C_List__x58__x58_ (dtb__1041, (Core.C_List__x58__x58_ ((((v_storeSlotFields dtb__1042) 0) dtb__1039), (Core.C_List__x58__x58_ ((v_getLocal dtb__1042), Core.C_List_Nil))))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1043 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 3252 "app/Vuna/Target/Native/Module.vuna"
let v_genProjFinish = (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) (idx : int) -> (let slotP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let body = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_setLocal slot), (Core.C_List__x58__x58_ (((v_getObjField slot) (8 * idx)), Core.C_List_Nil))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf slotP) }))))))

# 3305 "app/Vuna/Target/Native/Module.vuna"
let rec v_lookupFieldIr = (fun (mc0 : string) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1044, dtb__1045) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__1044) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__1044))) else ((v_lookupFieldIr mc0) dtb__1045))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3345 "app/Vuna/Target/Native/Module.vuna"
let rec v_caseFamilyOfAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1046, dtb__1047) -> (match (Vuna_dIr_dModel.v_irAltCtorOf dtb__1046) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_caseFamilyOfAlts dtb__1047)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1048) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__1048)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3341 "app/Vuna/Target/Native/Module.vuna"
let v_caseFamilyOf = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1049) -> (match dtb__1049 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__1050, dtb__1051) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1050))
  | _ -> (v_caseFamilyOfAlts mc1)
)
  | _ -> (v_caseFamilyOfAlts mc1)
))

# 3352 "app/Vuna/Target/Native/Module.vuna"
let rec v_findCatchAll = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1052, dtb__1053) -> (match (Vuna_dIr_dModel.v_irAltCtorOf dtb__1052) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__1052))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1054) -> (v_findCatchAll dtb__1053)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3359 "app/Vuna/Target/Native/Module.vuna"
let v_trapImpossible = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_impossible"))), Core.C_List_Nil))

# 3434 "app/Vuna/Target/Native/Module.vuna"
let rec v_bindFields = (fun (mc0 : t_FGen) (mc1 : int) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__1055, dtb__1056) -> (let slotP = (v_freshSlot mc0) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in ((v_nbind ((((v_bindFields ((((v_pushBinderCls dtb__1055) slot) (((v_binderCls mc0) B_dData_dMaybe.C_Maybe_Nothing) dtb__1055)) (B_dData_dTuple_dOps.v_secondOf slotP))) mc1) (mc2 + 1)) dtb__1056)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ (((v_getObjField mc1) (8 * mc2)), (Core.C_List__x58__x58_ ((v_setLocal slot), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 3482 "app/Vuna/Target/Native/Module.vuna"
let v_hasNatBranch = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1057) -> true
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1058) -> true
  | _ -> failwith "DT: impossible branch"
))

# 3488 "app/Vuna/Target/Native/Module.vuna"
let v_normalizedSlot = (fun (st : t_FGen) (slot : int) -> (Core.v_not (if ((v_memInt slot) (st).f_FGen_fgDirtySlots) then (Core.v_not (st).f_FGen_fgAllowDirty) else false)))

# 3492 "app/Vuna/Target/Native/Module.vuna"
let v_natScrutSlot = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1059) -> (if (Core.v_not (v_isScalarCls (((v_binderCls mc0) B_dData_dMaybe.C_Maybe_Nothing) dtb__1059))) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__1059) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1060) -> (if ((v_normalizedSlot mc0) dtb__1060) then (B_dData_dMaybe.C_Maybe_Just (dtb__1060)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3514 "app/Vuna/Target/Native/Module.vuna"
let rec v_binderReadCount = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1061, dtb__1062) -> ((if (mc0 = dtb__1061) then 1 else 0) + ((v_binderReadCount mc0) dtb__1062))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 3504 "app/Vuna/Target/Native/Module.vuna"
let v_natPredSlot = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1063) -> (if (((v_binderReadCount (v_binderIdOf dtb__1063)) (mc0).f_FGen_fgReads) = 1) then (match ((v_lookupBinder dtb__1063) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1064) -> (if ((v_normalizedSlot mc0) dtb__1064) then (B_dData_dMaybe.C_Maybe_Just (dtb__1064)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3588 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_slotsOfBinders = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1065, dtb__1066) -> (match ((v_lookupBinder dtb__1065) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1067) -> (Core.C_List__x58__x58_ (dtb__1067, ((v_slotsOfBinders dtb__1066) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_slotsOfBinders dtb__1066) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3596 "app/Vuna/Target/Native/Module.vuna"
let rec v_bindArgsGo = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : int) (mc2 : t_FGen) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1068, dtb__1069) -> (let src = (match (v_argRegAt mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1073) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__1073)))), Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeStackArgOff mc1))))), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
) in (let slotP = (v_freshSlot mc2) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf slotP) in (match (match ((v_floatRegOf mc2) dtb__1068) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1070) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append src) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__1070, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), dtb__1070)), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = { st1 with f_FGen_fgFloatSlotRegs = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1070 }, (st1).f_FGen_fgFloatSlotRegs)) } }
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((v_isFloatBindBinder mc2) dtb__1068) then { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append src) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (0, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), 0)), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append src) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })
  | _ -> failwith "DT: impossible branch"
) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1071; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1072 } -> ((v_nbind (((v_bindArgsGo dtb__1069) (mc1 + 1)) ((((v_pushBinderCls dtb__1068) slot) (((v_binderCls mc2) B_dData_dMaybe.C_Maybe_Nothing) dtb__1068)) dtb__1072))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1071) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))
  | _ -> failwith "DT: impossible branch"
)))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 396 "app/Vuna/Target/Native/Module.vuna"
let rec v_genArgs = (fun (mc0 : int) (mc1 : t_FGen) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1074, dtb__1075) -> (if (mc0 <= 0) then (v_internal "native codegen fuel exhausted") else (let st0 = { mc1 with f_FGen_fgAllowDirty = false } in ((v_nbind (((v_genExpr (mc0 - 1)) st0) dtb__1074)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in (let slotP = ((v_freshSlotCls ((v_valueCls st1) dtb__1074)) st1) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf slotP) in ((v_nbind (((v_genArgs (mc0 - 1)) st2) dtb__1075)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1076; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1077; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1078 } -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (v_storeSlot slot)) dtb__1076)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ (slot, dtb__1077)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1078 }))
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
# 453 "app/Vuna/Target/Native/Module.vuna"
and v_genSaturatedCall = (fun (fuel : int) (st : t_FGen) (label : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match (((v_directArgLoads st) Vuna_dTarget_dNative_dAbi.v_nativeArgRegs) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1079) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1079) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall (label)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1080; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1081; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1082 } -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1080) ((v_callSlotsInstrs label) dtb__1081)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1082 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 469 "app/Vuna/Target/Native/Module.vuna"
and v_genTailCall = (fun (fuel : int) (st : t_FGen) (label : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match (((v_directArgLoads st) Vuna_dTarget_dNative_dAbi.v_nativeArgRegs) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1083) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1083) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (label)), Core.C_List_Nil))))))); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1084; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1085; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1086 } -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1084) ((v_tailCallSlotsInstrs label) dtb__1085)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1086 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 764 "app/Vuna/Target/Native/Module.vuna"
and v_genApplyHead = (fun (fuel : int) (st : t_FGen) (isTail : bool) (head : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind (((v_genExpr (fuel - 1)) st) head)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let cloP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let clo = (B_dData_dTuple_dOps.v_firstOf cloP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf cloP) in ((v_nbind (((v_genArgs (fuel - 1)) st1) args)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1087; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1088; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1089 } -> ((v_nbind ((((v_genApplyCall dtb__1089) isTail) clo) dtb__1088)) (fun (r : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_storeSlot clo), (Core.C_List__x58__x58_ (dtb__1087, (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf r), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf r) }))))
  | _ -> failwith "DT: impossible branch"
))))))))))
# 800 "app/Vuna/Target/Native/Module.vuna"
and v_genSelfTailCall = (fun (fuel : int) (st : t_FGen) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if ((B_dData_dList.v_length args) <> (B_dData_dList.v_length (st).f_FGen_fgSelfParams)) then (v_internal "self tail call arity mismatch") else ((v_nbind (((((v_genSelfArgs (fuel - 1)) { f_SelfArgs_saInstrs = Core.C_List_Nil; f_SelfArgs_saState = st; f_SelfArgs_saPending = Core.C_List_Nil }) args) (st).f_FGen_fgSelfParams) (st).f_FGen_fgSelfBinds)) (fun (q : t_SelfArgs) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (q).f_SelfArgs_saInstrs) ((B_dData_dList.v_append (((v_copyBacks st) (((v_floatParamSlots (st).f_FGen_fgSelfParams) (st).f_FGen_fgSelfBinds) st)) (q).f_SelfArgs_saPending)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((st).f_FGen_fgSelfLoop)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (q).f_SelfArgs_saState })))))))
# 819 "app/Vuna/Target/Native/Module.vuna"
and v_genSelfFloatArg = (fun (fuel : int) (st : t_FGen) (dst : int) (a : Vuna_dIr_dModel.t_Ir) -> (match ((v_floatTreeIntoXmm0 st) a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1090) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1090) ((v_storeFloatSlot st) dst)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genExpr fuel) st) a)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf q)) ((v_storeFloatSlotFromRax st) dst)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))
  | _ -> failwith "DT: impossible branch"
))
# 828 "app/Vuna/Target/Native/Module.vuna"
and v_genSelfArgs = (fun (mc0 : int) (mc1 : t_SelfArgs) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc3 : int Core.t_List) (mc4 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1091, dtb__1092) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__1093, dtb__1094) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__1095, dtb__1096) -> (if (mc0 <= 0) then (v_internal "native codegen fuel exhausted") else (if ((v_anyArgRefs dtb__1095) dtb__1092) then (let p = (v_freshSlot (mc1).f_SelfArgs_saState) in (let tmp = (B_dData_dTuple_dOps.v_firstOf p) in (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in ((v_nbind (((v_genExpr (mc0 - 1)) (((v_dirtyArgState st1) dtb__1093) dtb__1091)) dtb__1091)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (((((v_genSelfArgs (mc0 - 1)) { f_SelfArgs_saInstrs = ((B_dData_dList.v_append (mc1).f_SelfArgs_saInstrs) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf q)) (v_storeSlot tmp))); f_SelfArgs_saState = ((v_restoreDirty (B_dData_dTuple_dOps.v_secondOf q)) (mc1).f_SelfArgs_saState); f_SelfArgs_saPending = ((B_dData_dList.v_append (mc1).f_SelfArgs_saPending) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = tmp; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1093 }, Core.C_List_Nil))) }) dtb__1092) dtb__1094) dtb__1096)))))) else (if ((v_isFloatBindBinder (mc1).f_SelfArgs_saState) dtb__1095) then ((v_nbind ((((v_genSelfFloatArg (mc0 - 1)) (((v_dirtyArgState (mc1).f_SelfArgs_saState) dtb__1093) dtb__1091)) dtb__1093) dtb__1091)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (((((v_genSelfArgs (mc0 - 1)) { f_SelfArgs_saInstrs = ((B_dData_dList.v_append (mc1).f_SelfArgs_saInstrs) (B_dData_dTuple_dOps.v_firstOf q)); f_SelfArgs_saState = ((v_restoreDirty (B_dData_dTuple_dOps.v_secondOf q)) (mc1).f_SelfArgs_saState); f_SelfArgs_saPending = (mc1).f_SelfArgs_saPending }) dtb__1092) dtb__1094) dtb__1096))) else ((v_nbind (((v_genExpr (mc0 - 1)) (((v_dirtyArgState (mc1).f_SelfArgs_saState) dtb__1093) dtb__1091)) dtb__1091)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (((((v_genSelfArgs (mc0 - 1)) { f_SelfArgs_saInstrs = ((B_dData_dList.v_append (mc1).f_SelfArgs_saInstrs) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf q)) (v_storeSlot dtb__1093))); f_SelfArgs_saState = ((v_restoreDirty (B_dData_dTuple_dOps.v_secondOf q)) (mc1).f_SelfArgs_saState); f_SelfArgs_saPending = (mc1).f_SelfArgs_saPending }) dtb__1092) dtb__1094) dtb__1096))))))
  | Core.C_List_Nil -> (v_internal "self tail call arity mismatch")
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (v_internal "self tail call arity mismatch")
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (C_NRes_NOk (mc1))
  | _ -> failwith "DT: impossible branch"
))
# 1010 "app/Vuna/Target/Native/Module.vuna"
and v_genKnownApply = (fun (fuel : int) (st : t_FGen) (isTail : bool) (head : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (kc : t_KnownCallee) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match kc with
  | C_KnownCallee_KDirect (dtb__1097, dtb__1098) -> (if (if isTail then ((v_tailCallFits st) ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount dtb__1098) Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs)) else false) then ((((v_genTailCall (fuel - 1)) st) dtb__1097) args) else ((((v_genSaturatedCall (fuel - 1)) st) dtb__1097) args))
  | C_KnownCallee_KClosure (dtb__1099) -> ((v_nbind (((v_genExpr (fuel - 1)) st) head)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let cloP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let clo = (B_dData_dTuple_dOps.v_firstOf cloP) in ((v_nbind (((v_genArgs (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf cloP)) args)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1100; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1101; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1102 } -> (let callIns = (if (if isTail then ((v_tailCallFits st) ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount dtb__1099) (B_dData_dList.v_length v_closureArgRegs))) else false) then ((v_closureTailCallSlotsInstrs clo) dtb__1101) else ((v_closureCallSlotsInstrs clo) dtb__1101)) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_storeSlot clo), (Core.C_List__x58__x58_ (dtb__1100, (Core.C_List__x58__x58_ (callIns, Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1102 })))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 1035 "app/Vuna/Target/Native/Module.vuna"
and v_genGlobalCall = (fun (fuel : int) (st : t_FGen) (isTail : bool) (name : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ((v_findDef name) (st).f_FGen_fgDefs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("undefined global in native codegen: " ^ name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1103) -> (let arity = (Vuna_dIr_dModel.v_irDefArity dtb__1103) in (if (if (if (if isTail then ((st).f_FGen_fgSelfLoop <> "") else false) then ((st).f_FGen_fgSelfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name)) else false) then (arity = (B_dData_dList.v_length args)) else false) then (((v_genSelfTailCall (fuel - 1)) st) args) else (if (arity = (B_dData_dList.v_length args)) then (if (if isTail then ((v_tailCallFits st) ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount arity) Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs)) else false) then ((((v_genTailCall (fuel - 1)) st) (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name)) args) else ((((v_genSaturatedCall (fuel - 1)) st) (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name)) args)) else (if (arity = 0) then (let nd_uscrut8 = (((v_aliasTargetOf (B_dData_dList.v_length (st).f_FGen_fgDefs)) (st).f_FGen_fgDefs) name) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1104) -> (if ((B_dData_dList.v_length args) = (v_calleeArity dtb__1104)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args) dtb__1104) else (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1105) -> (match dtb__1105 with
  | C_AliasTarget_AliasGlobal (dtb__1106) -> (if (dtb__1106 = name) then (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args) else (((((v_genGlobalCall (fuel - 1)) st) isTail) dtb__1106) args))
  | C_AliasTarget_AliasRt (dtb__1107) -> (((((v_genRtValueCall (fuel - 1)) st) isTail) dtb__1107) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (match (((((v_staticPartialApply st) name) (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name)) arity) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1108) -> (C_NRes_NOk (dtb__1108))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 1131 "app/Vuna/Target/Native/Module.vuna"
and v_genNatSuccCall = (fun (fuel : int) (st : t_FGen) (isTail : bool) (arg : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if isTail then ((((v_genTailCall (fuel - 1)) st) (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_succ")) (Core.C_List__x58__x58_ (arg, Core.C_List_Nil))) else ((v_nbind (((v_genExpr (fuel - 1)) st) arg)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_succ"))), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })))))))
# 2079 "app/Vuna/Target/Native/Module.vuna"
and v_genRtApp = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut5 = sym in (match nd_uscrut5 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1109) -> (match dtb__1109 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtOrElse -> ((((v_genBoolChain (fuel - 1)) st) args) false)
  | Base_dRuntimeSym.C_IrRtContractSym_RtAndThen -> ((((v_genBoolChain (fuel - 1)) st) args) true)
  | _ -> (match (((v_floatTreeOf st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1110) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1110; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1111) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1111; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1112) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1112; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_strInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1113) -> (C_NRes_NOk (dtb__1113))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_genInlineRt st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1114) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1114); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__1114) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_unsupported (String.concat "" ["native target: runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText sym); "` is not supported yet"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1115) -> (if ((B_dData_dList.v_length args) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText sym))) then (v_internal ("runtime symbol arity mismatch: " ^ (Vuna_dIr_dSym.v_irRtSymText sym))) else (if isTail then ((((v_genTailCall (fuel - 1)) st) dtb__1115) args) else ((((v_genSaturatedCall (fuel - 1)) st) dtb__1115) args)))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__1116) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1116; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1117) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1117; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1118) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1118; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_strInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1119) -> (C_NRes_NOk (dtb__1119))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_genInlineRt st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1120) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1120); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__1120) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_unsupported (String.concat "" ["native target: runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText sym); "` is not supported yet"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1121) -> (if ((B_dData_dList.v_length args) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText sym))) then (v_internal ("runtime symbol arity mismatch: " ^ (Vuna_dIr_dSym.v_irRtSymText sym))) else (if isTail then ((((v_genTailCall (fuel - 1)) st) dtb__1121) args) else ((((v_genSaturatedCall (fuel - 1)) st) dtb__1121) args)))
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
# 2109 "app/Vuna/Target/Native/Module.vuna"
and v_genRtValueCall = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if ((B_dData_dList.v_length args) <> (v_rtValueArityOf sym)) then (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrRt (sym))) args) else (match (((v_floatTreeOf st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1122) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1122; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1123) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1123; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1124) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1124; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_strInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1125) -> (C_NRes_NOk (dtb__1125))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genRtValueCallFallback (fuel - 1)) st) isTail) sym) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 2131 "app/Vuna/Target/Native/Module.vuna"
and v_genRtValueCallFallback = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match (((v_floatCmpInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1126) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1126; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_genInlineRt st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1127) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1127); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__1127) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let arity = (v_rtValueArityOf sym) in (if (arity <= 0) then (v_unsupported "native target: runtime function values are not supported yet") else (if ((B_dData_dList.v_length args) = arity) then (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_unsupported (String.concat "" ["native target: runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText sym); "` is not supported yet"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1128) -> (if isTail then ((((v_genTailCall fuel) st) dtb__1128) args) else ((((v_genSaturatedCall fuel) st) dtb__1128) args))
  | _ -> failwith "DT: impossible branch"
) else (((((v_genApplyHead fuel) st) isTail) (Vuna_dIr_dModel.C_Ir_IrRt (sym))) args))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 2152 "app/Vuna/Target/Native/Module.vuna"
and v_genConcatMany = (fun (fuel : int) (st : t_FGen) (parts : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut3 = parts in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__1129, dtb__1130) -> (match dtb__1130 with
  | Core.C_List_Nil -> (((v_genExpr (fuel - 1)) st) dtb__1129)
  | _ -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1129)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let slotP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf slotP) in ((v_nbind ((((v_genConcatRest (fuel - 1)) st1) slot) dtb__1130)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (v_storeSlot slot)) (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })))))))))
)
  | Core.C_List_Nil -> (v_internal "empty string concatenation in native codegen")
  | _ -> failwith "DT: impossible branch"
))))
# 2171 "app/Vuna/Target/Native/Module.vuna"
and v_genConcatRest = (fun (mc0 : int) (mc1 : t_FGen) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__1131, dtb__1132) -> (if (mc0 <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind (((v_genExpr (mc0 - 1)) mc1) dtb__1131)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genConcatRest (mc0 - 1)) (B_dData_dTuple_dOps.v_secondOf p)) mc2) dtb__1132)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))) ((B_dData_dList.v_append ((v_loadReg Vuna_dTarget_dNative_dModel.C_Reg_Rdi) mc2)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_concat"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff mc2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) (B_dData_dTuple_dOps.v_firstOf q))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })))))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_loadSlot mc2); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
# 2217 "app/Vuna/Target/Native/Module.vuna"
and v_genEffThunk = (fun (fuel : int) (st : t_FGen) (arity : int) (prim : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (((v_genExpr (fuel - 1)) st) ((Vuna_dIr_dTailMark.v_annotateBody (v_nativeArityOf st)) ((Vuna_dIr_dSynthetic.v_effThunkIr arity) prim)))))
# 2230 "app/Vuna/Target/Native/Module.vuna"
and v_genExpr = (fun (fuel : int) (st : t_FGen) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_genExprAt fuel) st) false) ir))
# 2470 "app/Vuna/Target/Native/Module.vuna"
and v_genExprAt = (fun (fuel : int) (st : t_FGen) (isTail : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1133) -> (match ((v_lookupBinder dtb__1133) (st).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1134) -> (if ((v_isFloatBindBinder st) dtb__1133) then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_boxFloatSlot st) dtb__1134); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (let instrs = (v_loadSlot dtb__1134) in (if (if ((v_memInt dtb__1134) (st).f_FGen_fgDirtySlots) then (Core.v_not (st).f_FGen_fgAllowDirty) else false) then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append instrs) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = instrs; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal "unbound runtime binder in native codegen")
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1135) -> (match ((v_findDef dtb__1135) (st).f_FGen_fgDefs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("undefined global in native codegen: " ^ dtb__1135))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1136) -> (if (v_isCafDef dtb__1136) then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpRip ((Vuna_dTarget_dNative_dAbi.v_nativeCafCellLabel dtb__1135))))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (if ((Vuna_dIr_dModel.v_irDefArity dtb__1136) = 0) then (if isTail then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_tailCallSlotsInstrs (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1135)) Core.C_List_Nil); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1135))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))) else (((((v_genValueClosure st) (v_modulePathOf dtb__1135)) (Vuna_dTarget_dNative_dAbi.v_nativeGlobalValueLabel dtb__1135)) (Vuna_dIr_dModel.v_irDefArity dtb__1136)) (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1135))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1137) -> (if (if (dtb__1137 < ((0 - 4611686018427387903) - 1)) then true else (dtb__1137 > 4611686018427387903)) then (v_unsupported "native target: integer literal outside the 63-bit range") else (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__1137)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1138) -> (match ((v_poolLabelOf dtb__1138) (st).f_FGen_fgPool) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal "string literal missing from native pool")
  | B_dData_dMaybe.C_Maybe_Just (dtb__1139) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, dtb__1139)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1140) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((if dtb__1140 then 1 else 0))))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1141, dtb__1142, dtb__1143) -> ((((v_genExprAt (fuel - 1)) st) isTail) dtb__1143)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1144, dtb__1145, dtb__1146) -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1145)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let rbs = (v_runtimeBinders dtb__1144) in (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut10 = rbs in (match nd_uscrut10 with
  | Core.C_List__x58__x58_ (dtb__1147, dtb__1148) -> (match dtb__1148 with
  | Core.C_List_Nil -> (let slotP = (v_freshSlot st1) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf slotP) in (let st3 = (((v_rememberCallee dtb__1147) dtb__1145) st2) in (let st4 = (((v_withLetFacts ((((v_pushBinderCls dtb__1147) slot) (((v_binderCls st1) (B_dData_dMaybe.C_Maybe_Just (((v_valueCls st1) dtb__1145)))) dtb__1147)) st3)) dtb__1144) dtb__1145) in ((v_nbind ((((v_genExprAt (fuel - 1)) st4) isTail) dtb__1146)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let outSt = { (B_dData_dTuple_dOps.v_secondOf q) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (v_storeSlot slot)) (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope outSt) (st1).f_FGen_fgSlots) }))))))))))
  | _ -> (v_unsupported "native target: let with more than one runtime binder is not supported yet")
)
  | Core.C_List_Nil -> ((v_nbind ((((v_genExprAt (fuel - 1)) st1) isTail) dtb__1146)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let outSt = { (B_dData_dTuple_dOps.v_secondOf q) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = outSt })))))
  | _ -> failwith "DT: impossible branch"
))))))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1149, dtb__1150, dtb__1151) -> (match (v_switchOf (Vuna_dIr_dModel.C_Ir_IrIf (dtb__1149, dtb__1150, dtb__1151))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1152) -> ((((v_genSwitch (fuel - 1)) st) isTail) dtb__1152)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_boolSelectModeOf dtb__1150) dtb__1151) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1153) -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1149)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((v_boolSelectInstrs dtb__1153) Vuna_dTarget_dNative_dModel.C_Reg_Rax)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_condBranch st) dtb__1149) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1154) -> (let lElseP = (v_freshLabel st) in (let lElse = (B_dData_dTuple_dOps.v_firstOf lElseP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lElseP) in (let lEndP = (v_freshLabel st1) in (let lEnd = (B_dData_dTuple_dOps.v_firstOf lEndP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf lEndP) in (let thenSt = ((v_withThen st2) dtb__1149) in ((v_nbind ((((v_genExprAt (fuel - 1)) thenSt) isTail) dtb__1150)) (fun (pt : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (((v_withElse (B_dData_dTuple_dOps.v_secondOf pt)) st) dtb__1149)) isTail) dtb__1151)) (fun (pe : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf dtb__1154)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((B_dData_dTuple_dOps.v_secondOf dtb__1154), lElse)), Core.C_List_Nil))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pt)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lEnd)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lElse)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pe)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil))))))) in (let outSt = { (B_dData_dTuple_dOps.v_secondOf pe) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = outSt })))))))))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1149)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let lElseP = (v_freshLabel (B_dData_dTuple_dOps.v_secondOf p)) in (let lElse = (B_dData_dTuple_dOps.v_firstOf lElseP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lElseP) in (let lEndP = (v_freshLabel st1) in (let lEnd = (B_dData_dTuple_dOps.v_firstOf lEndP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf lEndP) in ((v_nbind ((((v_genExprAt (fuel - 1)) st2) isTail) dtb__1150)) (fun (pt : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf pt)) isTail) dtb__1151)) (fun (pe : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", lElse)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pt)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lEnd)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lElse)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pe)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pe) })))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1155, dtb__1156, dtb__1157, dtb__1158) -> (((((v_genCtor (fuel - 1)) st) dtb__1155) dtb__1156) dtb__1158)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1159, dtb__1160, dtb__1161, dtb__1162) -> (((((v_genProj (fuel - 1)) st) dtb__1159) dtb__1160) dtb__1161)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1163, dtb__1164, dtb__1165, dtb__1166) -> (((((v_genRecUpd (fuel - 1)) st) dtb__1163) dtb__1164) dtb__1165)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1167, dtb__1168, dtb__1169, dtb__1170) -> ((((((v_genCase (fuel - 1)) st) isTail) dtb__1167) dtb__1169) dtb__1170)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1171, dtb__1172, dtb__1173) -> ((((v_genApp (fuel - 1)) st) isTail) ir)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1174, dtb__1175) -> (((((v_genRtApp (fuel - 1)) st) isTail) dtb__1174) dtb__1175)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1176) -> (((v_genConcatMany (fuel - 1)) st) dtb__1176)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1177, dtb__1178, dtb__1179, dtb__1180, dtb__1181) -> (((((((v_genNatCase (fuel - 1)) st) isTail) dtb__1177) dtb__1179) dtb__1180) dtb__1181)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1182, dtb__1183, dtb__1184) -> ((((v_genLamValue (fuel - 1)) st) dtb__1182) dtb__1184)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1185) -> (let arity = (v_rtValueArityOf dtb__1185) in (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget dtb__1185) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_unsupported (String.concat "" ["native target: runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText dtb__1185); "` is not supported yet"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1186) -> (if (arity <= 0) then (match (v_scalarConstOf dtb__1185) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1187) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__1187)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if isTail then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_tailCallSlotsInstrs dtb__1186) Core.C_List_Nil); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__1186)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
) else (((((v_genValueClosure st) Vuna_dTarget_dNative_dAbi.v_nativeRuntimeModule) (Vuna_dTarget_dNative_dAbi.v_nativeRtValueLabel (Vuna_dIr_dSym.v_irRtSymText dtb__1185))) arity) dtb__1186))
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1188) -> ((v_genFloatLit st) dtb__1188)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1189, dtb__1190, dtb__1191, dtb__1192, dtb__1193) -> ((((v_genEffThunk (fuel - 1)) st) dtb__1192) dtb__1193)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1194) -> ((((v_genExprAt (fuel - 1)) st) true) dtb__1194)
  | _ -> failwith "DT: impossible branch"
)))
# 2601 "app/Vuna/Target/Native/Module.vuna"
and v_genBoolChain = (fun (fuel : int) (st : t_FGen) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (isAnd : bool) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut4 = args in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__1195, dtb__1196) -> (match dtb__1196 with
  | Core.C_List__x58__x58_ (dtb__1197, dtb__1198) -> (match dtb__1198 with
  | Core.C_List_Nil -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1195)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let lEndP = (v_freshLabel (B_dData_dTuple_dOps.v_secondOf p)) in (let lEnd = (B_dData_dTuple_dOps.v_firstOf lEndP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lEndP) in (let cond = (if isAnd then "je" else "jne") in ((v_nbind (((v_genExpr (fuel - 1)) st1) dtb__1197)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (cond, lEnd)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf q)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))))
  | _ -> (v_internal "`&&`/`||` must have exactly two arguments")
)
  | _ -> (v_internal "`&&`/`||` must have exactly two arguments")
)
  | _ -> (v_internal "`&&`/`||` must have exactly two arguments")
))))
# 2624 "app/Vuna/Target/Native/Module.vuna"
and v_genLamApp = (fun (fuel : int) (st : t_FGen) (isTail : bool) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1199; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1200; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1201 } -> (let st1 = ((((v_bindLamArgs dtb__1201) bs) args) dtb__1200) in ((v_nbind ((((v_genExprAt (fuel - 1)) st1) isTail) (Vuna_dIr_dTailMark.v_stripTail body))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1199) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (st).f_FGen_fgSlots) })))))
  | _ -> failwith "DT: impossible branch"
)))))
# 2655 "app/Vuna/Target/Native/Module.vuna"
and v_genApp = (fun (fuel : int) (st : t_FGen) (isTail : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match (Vuna_dIr_dAnalysis.v_flattenApp ir) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1202; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1203 } -> (match dtb__1202 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1204) -> (((((v_genGlobalCall (fuel - 1)) st) isTail) dtb__1204) dtb__1203)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1205, dtb__1206, dtb__1207) -> (let rbs = (v_runtimeBinders dtb__1205) in (if (if ((B_dData_dList.v_length dtb__1203) > 0) then ((B_dData_dList.v_length rbs) = (B_dData_dList.v_length dtb__1203)) else false) then ((((((v_genLamApp (fuel - 1)) st) isTail) rbs) dtb__1203) dtb__1207) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1208) -> (let nd_uscrut9 = dtb__1208 in (match nd_uscrut9 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1209) -> (match dtb__1209 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrNatSucc -> (let nd_uscrut11 = dtb__1203 in (match nd_uscrut11 with
  | Core.C_List__x58__x58_ (dtb__1210, dtb__1211) -> (match dtb__1211 with
  | Core.C_List_Nil -> ((((v_genNatSuccCall (fuel - 1)) st) isTail) dtb__1210)
  | _ -> (v_internal "Nat Succ must have exactly one argument")
)
  | _ -> (v_internal "Nat Succ must have exactly one argument")
))
  | _ -> (if (v_isEraseSym dtb__1208) then (match dtb__1203 with
  | Core.C_List_Nil -> (v_internal "prim_erase needs an argument")
  | Core.C_List__x58__x58_ (dtb__1212, dtb__1213) -> ((((v_genExprAt (fuel - 1)) st) isTail) ((Vuna_dIr_dSynthetic.v_applyAllIr dtb__1212) dtb__1213))
  | _ -> failwith "DT: impossible branch"
) else (((((v_genRtValueCall (fuel - 1)) st) isTail) dtb__1208) dtb__1203))
)
  | _ -> (if (v_isEraseSym dtb__1208) then (match dtb__1203 with
  | Core.C_List_Nil -> (v_internal "prim_erase needs an argument")
  | Core.C_List__x58__x58_ (dtb__1214, dtb__1215) -> ((((v_genExprAt (fuel - 1)) st) isTail) ((Vuna_dIr_dSynthetic.v_applyAllIr dtb__1214) dtb__1215))
  | _ -> failwith "DT: impossible branch"
) else (((((v_genRtValueCall (fuel - 1)) st) isTail) dtb__1208) dtb__1203))
))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1216) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1217) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1217)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1217) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1218, dtb__1219, dtb__1220, dtb__1221) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1222) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1222)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1222) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1223, dtb__1224, dtb__1225, dtb__1226) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1227) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1227)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1227) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1228, dtb__1229, dtb__1230, dtb__1231) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1232) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1232)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1232) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1233, dtb__1234) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1235) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1235)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1235) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1236, dtb__1237, dtb__1238) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1239) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1239)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1239) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1240) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1241) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1241)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1241) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1242) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1243) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1243)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1243) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1244) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1245) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1245)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1245) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1246) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1247) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1247)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1247) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1248, dtb__1249, dtb__1250) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1251) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1251)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1251) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1252, dtb__1253, dtb__1254) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1255) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1255)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1255) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1256) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1257) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1257)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1257) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1258, dtb__1259, dtb__1260) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1261) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1261)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1261) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1262, dtb__1263, dtb__1264, dtb__1265) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1266) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1266)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1266) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1267, dtb__1268, dtb__1269, dtb__1270, dtb__1271) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1272) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1272)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1272) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1273) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1274) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1274)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1274) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1275, dtb__1276, dtb__1277, dtb__1278, dtb__1279) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1280) -> (if ((B_dData_dList.v_length dtb__1203) = (v_calleeArity dtb__1280)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1202) dtb__1203) dtb__1280) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1202) dtb__1203)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 2823 "app/Vuna/Target/Native/Module.vuna"
and v_genSwitch = (fun (fuel : int) (st : t_FGen) (isTail : bool) (plan : t_SwitchPlan) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let span = (v_maxList ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (plan).f_SwitchPlan_swAlts)) in (let count = (B_dData_dList.v_length (plan).f_SwitchPlan_swAlts) in (let lp = ((v_allocLabels (count + 3)) st) in (let labels = (B_dData_dTuple_dOps.v_firstOf lp) in (let tagLabels = ((v_zipTags ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (plan).f_SwitchPlan_swAlts)) ((B_dData_dList.v_take count) labels)) in (let tableL = ((v_nth count) labels) in (let fbL = ((v_nth (count + 1)) labels) in (let endL = ((v_nth (count + 2)) labels) in ((v_nbind (((v_genExpr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf lp)) (Vuna_dIr_dModel.C_Ir_IrVar ((plan).f_SwitchPlan_swScrut)))) (fun (sp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let scrutInstrs = (B_dData_dTuple_dOps.v_firstOf sp) in (let dispatch = ((B_dData_dList.v_append scrutInstrs) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (span)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("ja", fbL)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_R11, tableL)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (Vuna_dTarget_dNative_dModel.C_Reg_R11, Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IAlign (3)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (tableL)), Core.C_List_Nil))))))))))))) in (let table = ((((v_tableEntries span) tagLabels) fbL) tableL) in ((v_nbind ((((((v_genSwitchArms (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf sp)) isTail) endL) (plan).f_SwitchPlan_swAlts) tagLabels)) (fun (ap : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf ap)) isTail) (plan).f_SwitchPlan_swFallback)) (fun (fp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append dispatch) ((B_dData_dList.v_append table) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf ap)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (fbL)), Core.C_List_Nil))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf fp)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (endL)), Core.C_List_Nil))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf fp) }))))))))))))))))))))))
# 2854 "app/Vuna/Target/Native/Module.vuna"
and v_genSwitchArms = (fun (fuel : int) (st : t_FGen) (isTail : bool) (endL : string) (arms : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (tagLabels : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut6 = arms in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__1281, dtb__1282) -> (match dtb__1281 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1283; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1284 } -> (match ((v_lookupTagLabel dtb__1283) tagLabels) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal "switch arm label missing")
  | B_dData_dMaybe.C_Maybe_Just (dtb__1285) -> ((v_nbind ((((v_genExprAt (fuel - 1)) st) isTail) dtb__1284)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((((v_genSwitchArms (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p)) isTail) endL) dtb__1282) tagLabels)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__1285)), Core.C_List_Nil))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (endL)), Core.C_List_Nil))) (B_dData_dTuple_dOps.v_firstOf q)))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> failwith "DT: impossible branch"
))))
# 2990 "app/Vuna/Target/Native/Module.vuna"
and v_genLamValue = (fun (fuel : int) (st : t_FGen) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if ((B_dData_dList.v_length (v_runtimeBinders bs)) = 0) then (((v_genExpr (fuel - 1)) st) body) else (let rbs = (v_runtimeBinders bs) in (let caps = ((v_captureList (B_dData_dList.v_reverse (st).f_FGen_fgSlots)) body) in (let ncap = (B_dData_dList.v_length caps) in (let arity = (B_dData_dList.v_length rbs) in (let idx = (st).f_FGen_fgNextLabel in (let lamName = (String.concat "" ["vuna_"; (Vuna_dTarget_dNative_dAbi.v_nativeName (st).f_FGen_fgOwner); "_lam"; (string_of_int idx)]) in (let st1 = { st with f_FGen_fgNextLabel = (idx + 1) } in (let lamRoom = (Vuna_dTarget_dNative_dAbi.v_nativeTailRoomBytes ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount arity) (B_dData_dList.v_length v_closureArgRegs))) in (let stBody = { f_FGen_fgDefs = (st1).f_FGen_fgDefs; f_FGen_fgPool = (st1).f_FGen_fgPool; f_FGen_fgFloats = (st1).f_FGen_fgFloats; f_FGen_fgSlots = Core.C_List_Nil; f_FGen_fgSlotCls = Core.C_List_Nil; f_FGen_fgFams = (st1).f_FGen_fgFams; f_FGen_fgNextSlot = 0; f_FGen_fgNextLabel = (st1).f_FGen_fgNextLabel; f_FGen_fgLams = Core.C_List_Nil; f_FGen_fgTailRoom = lamRoom; f_FGen_fgModule = (st1).f_FGen_fgModule; f_FGen_fgOwner = (st1).f_FGen_fgOwner; f_FGen_fgSelfLabel = ""; f_FGen_fgSelfLoop = ""; f_FGen_fgSelfParams = Core.C_List_Nil; f_FGen_fgSelfBinds = Core.C_List_Nil; f_FGen_fgRanges = Core.C_List_Nil; f_FGen_fgStatics = Core.C_List_Nil; f_FGen_fgKnown = ((v_filterKnown caps) (st).f_FGen_fgKnown); f_FGen_fgReenter = (st1).f_FGen_fgReenter; f_FGen_fgDirtySlots = Core.C_List_Nil; f_FGen_fgFloatBinds = Core.C_List_Nil; f_FGen_fgFloatRegs = Core.C_List_Nil; f_FGen_fgFloatSlotRegs = Core.C_List_Nil; f_FGen_fgAllowDirty = false; f_FGen_fgThreaded = (st1).f_FGen_fgThreaded; f_FGen_fgReads = (v_binderRefsOf body) } in ((v_nbind ((((v_bindCaptures stBody) (st).f_FGen_fgSlotCls) caps) 0)) (fun (cp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind (((v_bindArgsGo rbs) 1) (B_dData_dTuple_dOps.v_secondOf cp))) (fun (bp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind (((v_genExpr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf bp)) body)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let stF = (B_dData_dTuple_dOps.v_secondOf q) in (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes (stF).f_FGen_fgNextSlot) in (let lamBody = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf cp)) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf bp)) (B_dData_dTuple_dOps.v_firstOf q))) in (let lamPromo = ((Vuna_dTarget_dNative_dRegs.v_promoteLoops (stF).f_FGen_fgSlotCls) (((Vuna_dTarget_dNative_dLive.v_clearDeadSlots (stF).f_FGen_fgReenter) (stF).f_FGen_fgSlotCls) (Vuna_dTarget_dNative_dSelect.v_peephole lamBody))) in (let lamInstrs = ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_cacheSlotLoads (Vuna_dTarget_dNative_dRegs.v_retargetSetccPass (Vuna_dTarget_dNative_dSelect.v_cleanup (lamPromo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpBody)))) (Vuna_dTarget_dNative_dRegs.v_epilogueOf (lamPromo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)) in (let lamFunc = { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = lamName; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = frame; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_prologueOf (lamPromo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)) ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) lamInstrs))) lamInstrs)); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = (st).f_FGen_fgModule } in (let lams = ((B_dData_dList.v_append (st1).f_FGen_fgLams) ((B_dData_dList.v_append (stF).f_FGen_fgLams) (Core.C_List__x58__x58_ (lamFunc, Core.C_List_Nil)))) in (if (ncap = 0) then (let staticLabel = ((v_nativeStaticClosureLabel lamName) arity) in (let st2 = { st1 with f_FGen_fgLams = lams; f_FGen_fgStatics = ((B_dData_dList.v_append (st1).f_FGen_fgStatics) ((B_dData_dList.v_append (stF).f_FGen_fgStatics) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel = staticLabel; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncCode = lamName; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncArity = arity }, Core.C_List_Nil)))) } in (let st3 = { st2 with f_FGen_fgNextLabel = (if ((st2).f_FGen_fgNextLabel > (stF).f_FGen_fgNextLabel) then (st2).f_FGen_fgNextLabel else (stF).f_FGen_fgNextLabel) } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, staticLabel)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))) else (let stAlloc = { st1 with f_FGen_fgNextLabel = (if ((st1).f_FGen_fgNextLabel > (stF).f_FGen_fgNextLabel) then (st1).f_FGen_fgNextLabel else (stF).f_FGen_fgNextLabel) } in (match ((v_genAlloc stAlloc) (2 + ncap)) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1286; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1287; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1288 } -> (let bodyIns = ((B_dData_dList.v_append dtb__1286) ((B_dData_dList.v_append ((v_storeCloCode dtb__1287) lamName)) ((B_dData_dList.v_append ((v_storeCloArity dtb__1287) arity)) ((B_dData_dList.v_append (((v_storeCapsAt dtb__1287) 0) caps)) (v_getLocal dtb__1287))))) in (let st3 = { dtb__1288 with f_FGen_fgLams = lams; f_FGen_fgStatics = ((B_dData_dList.v_append (dtb__1288).f_FGen_fgStatics) (stF).f_FGen_fgStatics) } in (let st4 = { st3 with f_FGen_fgNextLabel = (if ((st3).f_FGen_fgNextLabel > (stF).f_FGen_fgNextLabel) then (st3).f_FGen_fgNextLabel else (stF).f_FGen_fgNextLabel) } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = bodyIns; B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))))))))))))))
# 3178 "app/Vuna/Target/Native/Module.vuna"
and v_genCtor = (fun (fuel : int) (st : t_FGen) (family : string) (ctor : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if (if (family = Vuna_dIr_dModel.v_irEffTypeName) then (ctor = Vuna_dIr_dModel.v_irEffMkCtor) else false) then (let nd_uscrut5 = args in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__1289, dtb__1290) -> (match dtb__1290 with
  | Core.C_List_Nil -> (((v_genExpr (fuel - 1)) st) dtb__1289)
  | _ -> (v_internal "Eff thunk must have exactly one argument")
)
  | _ -> (v_internal "Eff thunk must have exactly one argument")
)) else (if (((v_zeroFieldTagZero st) family) ctor) then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dRuntime.v_zeroCtorLabel)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (let nd_uscrut5 = ((Vuna_dIr_dFamilyShape.v_irDeclOf family) (st).f_FGen_fgFams) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1291) -> (match dtb__1291 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__1292, dtb__1293, dtb__1294, dtb__1295) -> (((((v_genRecord fuel) st) family) dtb__1294) args)
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__1296, dtb__1297, dtb__1298) -> (((((v_genCtorGo fuel) st) dtb__1298) ctor) args)
  | _ -> (v_internal (String.concat "" ["constructor `"; ctor; "` has no runtime family: "; family]))
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown data family in native codegen: " ^ family))
  | _ -> failwith "DT: impossible branch"
))))))
# 3197 "app/Vuna/Target/Native/Module.vuna"
and v_genCtorGo = (fun (fuel : int) (st : t_FGen) (ctors : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (ctor : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ((Vuna_dIr_dFamilyShape.v_irCtorTagIn ctors) ctor) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown constructor in native codegen: " ^ ctor))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1299) -> (match ((Vuna_dIr_dFamilyShape.v_irCtorArityIn ctors) ctor) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown constructor in native codegen: " ^ ctor))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1300) -> (if ((v_listLengthI args) <> dtb__1300) then (v_internal (String.concat "" ["constructor `"; ctor; "` applied to the wrong number of arguments"])) else ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (((v_genCtorFinish dtb__1300) dtb__1299) p))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 3222 "app/Vuna/Target/Native/Module.vuna"
and v_genRecord = (fun (fuel : int) (st : t_FGen) (family : string) (flds : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if ((v_listLengthI args) <> (v_listLengthI flds)) then (v_internal (String.concat "" ["record `"; family; "` constructed with the wrong number of fields"])) else ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> ((v_genRecordFinish p) flds))))))
# 3239 "app/Vuna/Target/Native/Module.vuna"
and v_genProj = (fun (fuel : int) (st : t_FGen) (base : Vuna_dIr_dModel.t_Ir) (family : string) (field : string) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut5 = ((Vuna_dIr_dFamilyShape.v_irDeclOf family) (st).f_FGen_fgFams) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1301) -> (match dtb__1301 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__1302, dtb__1303, dtb__1304, dtb__1305) -> (match ((Vuna_dIr_dFamilyShape.v_irRecordPosOf dtb__1304) field) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal (String.concat "" ["unknown record field in native codegen: `"; family; "."; field; "`"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1306) -> ((v_nbind (((v_genExpr (fuel - 1)) st) base)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_genProjFinish p) dtb__1306)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (v_internal (String.concat "" ["family `"; family; "` is not a record"]))
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown record family in native codegen: " ^ family))
  | _ -> failwith "DT: impossible branch"
))))
# 3261 "app/Vuna/Target/Native/Module.vuna"
and v_genRecUpd = (fun (fuel : int) (st : t_FGen) (base : Vuna_dIr_dModel.t_Ir) (family : string) (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut5 = ((Vuna_dIr_dFamilyShape.v_irDeclOf family) (st).f_FGen_fgFams) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1307) -> (match dtb__1307 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__1308, dtb__1309, dtb__1310, dtb__1311) -> ((v_nbind (((v_genExpr (fuel - 1)) st) base)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (((((v_genRecUpdStart fuel) (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_secondOf p)) dtb__1310) fields)))
  | _ -> (v_internal (String.concat "" ["family `"; family; "` is not a record"]))
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown record family in native codegen: " ^ family))
  | _ -> failwith "DT: impossible branch"
))))
# 3271 "app/Vuna/Target/Native/Module.vuna"
and v_genRecUpdStart = (fun (fuel : int) (baseInstrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (st : t_FGen) (flds : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let baseP = (v_freshSlot st) in (let baseSlot = (B_dData_dTuple_dOps.v_firstOf baseP) in (match ((v_genAlloc (B_dData_dTuple_dOps.v_secondOf baseP)) (v_listLengthI flds)) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1312; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1313; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1314 } -> ((v_nbind (((((((v_genUpdFields (fuel - 1)) dtb__1314) baseSlot) dtb__1313) 0) flds) fields)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ (baseInstrs, (Core.C_List__x58__x58_ ((v_setLocal baseSlot), (Core.C_List__x58__x58_ (dtb__1312, (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), (Core.C_List__x58__x58_ ((v_getLocal dtb__1313), Core.C_List_Nil))))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3282 "app/Vuna/Target/Native/Module.vuna"
and v_genUpdFields = (fun (fuel : int) (st : t_FGen) (baseSlot : int) (obj : int) (idx : int) (flds : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut7 = flds in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__1315, dtb__1316) -> (match dtb__1315 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1317; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1318 } -> (match ((v_lookupFieldIr dtb__1318) fields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1319) -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1319)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let valP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let val_ = (B_dData_dTuple_dOps.v_firstOf valP) in ((v_nbind (((((((v_genUpdFields (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf valP)) baseSlot) obj) (idx + 1)) dtb__1316) fields)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_setLocal val_), (Core.C_List__x58__x58_ ((((v_setObjFromSlot obj) (8 * idx)) val_), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let srcP = (v_freshSlot st) in (let src = (B_dData_dTuple_dOps.v_firstOf srcP) in ((v_nbind (((((((v_genUpdFields (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf srcP)) baseSlot) obj) (idx + 1)) dtb__1316) fields)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ (((v_getObjField baseSlot) (8 * idx)), (Core.C_List__x58__x58_ ((v_setLocal src), (Core.C_List__x58__x58_ ((((v_setObjFromSlot obj) (8 * idx)) src), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> failwith "DT: impossible branch"
))))
# 3314 "app/Vuna/Target/Native/Module.vuna"
and v_genCase = (fun (fuel : int) (st : t_FGen) (isTail : bool) (caseTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (scrut : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind (((v_genExpr (fuel - 1)) st) scrut)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let scP = ((v_freshSlotCls ((v_clsOfTy st) caseTy)) (B_dData_dTuple_dOps.v_secondOf p)) in (let sc = (B_dData_dTuple_dOps.v_firstOf scP) in ((v_nbind ((((((v_genCaseAlts (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf scP)) isTail) caseTy) sc) alts)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_setLocal sc), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))))
# 3327 "app/Vuna/Target/Native/Module.vuna"
and v_genCaseAlts = (fun (fuel : int) (st : t_FGen) (isTail : bool) (caseTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (sc : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ((v_caseFamilyOf caseTy) alts) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genDefault fuel) st) isTail) sc) alts)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1320) -> (let nd_uscrut8 = ((Vuna_dIr_dFamilyShape.v_irDeclOf dtb__1320) (st).f_FGen_fgFams) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1321) -> (match dtb__1321 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__1322, dtb__1323, dtb__1324, dtb__1325) -> (((((v_genRecordAlts fuel) st) isTail) sc) alts)
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__1326, dtb__1327, dtb__1328) -> ((((((v_genVariantAlts fuel) st) isTail) sc) dtb__1328) alts)
  | _ -> (v_internal "case on an unboxed family is not supported yet")
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown data family in native codegen: " ^ dtb__1320))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 3362 "app/Vuna/Target/Native/Module.vuna"
and v_genDefault = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match (v_findCatchAll alts) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_trapImpossible; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1329) -> (((((v_genArm fuel) st) isTail) sc) dtb__1329)
  | _ -> failwith "DT: impossible branch"
)))
# 3371 "app/Vuna/Target/Native/Module.vuna"
and v_genArm = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut5 = (v_runtimeBinders (Vuna_dIr_dModel.v_irAltBindersOf alt)) in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__1330, dtb__1331) -> (match dtb__1331 with
  | Core.C_List_Nil -> (let slotP = (v_freshSlot st) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in ((v_nbind ((((v_genExprAt (fuel - 1)) ((((v_pushBinderCls dtb__1330) slot) ((v_slotClsAt sc) (st).f_FGen_fgSlotCls)) (B_dData_dTuple_dOps.v_secondOf slotP))) isTail) (Vuna_dIr_dModel.v_irAltBodyOf alt))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((v_getLocal sc), (Core.C_List__x58__x58_ ((v_setLocal slot), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (st).f_FGen_fgSlots) }))))))
  | _ -> (v_internal "case arm has more than one runtime binder")
)
  | Core.C_List_Nil -> ((((v_genExprAt (fuel - 1)) st) isTail) (Vuna_dIr_dModel.v_irAltBodyOf alt))
  | _ -> failwith "DT: impossible branch"
))))
# 3388 "app/Vuna/Target/Native/Module.vuna"
and v_genVariantAlts = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (ctors : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (let tagP = ((v_freshSlotCls Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar) st) in (let tagSlot = (B_dData_dTuple_dOps.v_firstOf tagP) in (let setup = ((B_dData_dList.v_append (v_getLocal sc)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), Core.C_List_Nil))))) (v_storeSlot tagSlot))) in ((v_nbind ((((((((v_genVariantAltsGo fuel) (B_dData_dTuple_dOps.v_secondOf tagP)) isTail) sc) tagSlot) ctors) alts) alts)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append setup) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))
# 3403 "app/Vuna/Target/Native/Module.vuna"
and v_genVariantAltsGo = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (tagSlot : int) (ctors : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) (all : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match alts with
  | Core.C_List_Nil -> (((((v_genDefault (fuel - 1)) st) isTail) sc) all)
  | Core.C_List__x58__x58_ (dtb__1332, dtb__1333) -> (let nd_uscrut11 = (Vuna_dIr_dModel.v_irAltCtorOf dtb__1332) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1334) -> (match dtb__1334 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1335; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1336 } -> (match ((Vuna_dIr_dFamilyShape.v_irCtorTagIn ctors) dtb__1336) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown constructor in native codegen: " ^ dtb__1336))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1337) -> (let lNextP = (v_freshLabel st) in (let lNext = (B_dData_dTuple_dOps.v_firstOf lNextP) in (let lEndP = (v_freshLabel (B_dData_dTuple_dOps.v_secondOf lNextP)) in (let lEnd = (B_dData_dTuple_dOps.v_firstOf lEndP) in ((v_nbind (((((v_genVariantArm (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf lEndP)) isTail) sc) dtb__1332)) (fun (a : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((((((v_genVariantAltsGo (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf a)) isTail) sc) tagSlot) ctors) dtb__1333) all)) (fun (r : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff tagSlot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__1337)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", lNext)), Core.C_List_Nil)))), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf a), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lEnd)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lNext)), Core.C_List_Nil)))), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf r), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil)), Core.C_List_Nil))))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf r) }))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_genVariantAltsGo (fuel - 1)) st) isTail) sc) tagSlot) ctors) dtb__1333) all)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 3425 "app/Vuna/Target/Native/Module.vuna"
and v_genVariantArm = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind ((((v_bindFields st) sc) 1) (v_runtimeBinders (Vuna_dIr_dModel.v_irAltBindersOf alt)))) (fun (bp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf bp)) isTail) (Vuna_dIr_dModel.v_irAltBodyOf alt))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf bp)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (st).f_FGen_fgSlots) }))))))))
# 3445 "app/Vuna/Target/Native/Module.vuna"
and v_genRecordAlts = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match alts with
  | Core.C_List_Nil -> (((((v_genDefault (fuel - 1)) st) isTail) sc) Core.C_List_Nil)
  | Core.C_List__x58__x58_ (dtb__1338, dtb__1339) -> (match (Vuna_dIr_dModel.v_irAltCtorOf dtb__1338) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genDefault (fuel - 1)) st) isTail) sc) alts)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1340) -> ((v_nbind ((((v_bindFields st) sc) 0) (v_runtimeBinders (Vuna_dIr_dModel.v_irAltBindersOf dtb__1338)))) (fun (bp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf bp)) isTail) (Vuna_dIr_dModel.v_irAltBodyOf dtb__1338))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf bp)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (st).f_FGen_fgSlots) }))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 3457 "app/Vuna/Target/Native/Module.vuna"
and v_genNatArm = (fun (mc0 : int) (mc1 : t_FGen) (mc2 : bool) (mc3 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (mc4 : string) (mc5 : int) (mc6 : int B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1341) -> (if (mc0 <= 0) then (v_internal "native codegen fuel exhausted") else (let bs = (v_runtimeBinders (Vuna_dIr_dModel.v_irAltBindersOf dtb__1341)) in (let nd_uscrut10 = bs in (match nd_uscrut10 with
  | Core.C_List__x58__x58_ (dtb__1342, dtb__1343) -> (match dtb__1343 with
  | Core.C_List_Nil -> (if (mc4 = "none") then (v_internal "Nat case arm has a binder but no runtime binding") else (let slotP = (match mc6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1344) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1344; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_freshSlot mc1)
  | _ -> failwith "DT: impossible branch"
) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf slotP) in (let bindInstrs = (if (mc4 = "pred") then ((B_dData_dList.v_append (v_loadSlot mc5)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBin ("sub", (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil))) else (v_loadSlot mc5)) in ((v_nbind ((((v_genExprAt (mc0 - 1)) ((((v_pushBinderCls dtb__1342) slot) Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar) st1)) mc2) (Vuna_dIr_dModel.v_irAltBodyOf dtb__1341))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append bindInstrs) ((B_dData_dList.v_append (v_storeSlot slot)) (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (mc1).f_FGen_fgSlots) })))))))))
  | _ -> (v_internal "Nat case arm has more than one runtime binder")
)
  | Core.C_List_Nil -> ((((v_genExprAt (mc0 - 1)) mc1) mc2) (Vuna_dIr_dModel.v_irAltBodyOf dtb__1341))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
# 3518 "app/Vuna/Target/Native/Module.vuna"
and v_genNatCase = (fun (fuel : int) (st : t_FGen) (isTail : bool) (scrut : Vuna_dIr_dModel.t_Ir) (zero : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (succ : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (catch : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ((v_natScrutSlot st) scrut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1345) -> ((((((((((v_genNatCaseAt (fuel - 1)) st) isTail) Core.C_List_Nil) dtb__1345) ((v_natPredSlot st) scrut)) scrut) zero) succ) catch)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genExpr (fuel - 1)) st) scrut)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let slotP = ((v_freshSlotCls Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar) (B_dData_dTuple_dOps.v_secondOf p)) in (let slotSc = (B_dData_dTuple_dOps.v_firstOf slotP) in ((((((((((v_genNatCaseAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf slotP)) isTail) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (v_storeSlot slotSc))) slotSc) B_dData_dMaybe.C_Maybe_Nothing) scrut) zero) succ) catch)))))
  | _ -> failwith "DT: impossible branch"
)))
# 3534 "app/Vuna/Target/Native/Module.vuna"
and v_genNatCaseAt = (fun (fuel : int) (st : t_FGen) (isTail : bool) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (slotSc : int) (reuseSucc : int B_dData_dMaybe.t_Maybe) (scrut : Vuna_dIr_dModel.t_Ir) (zero : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (succ : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (catch : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let lzP = (v_freshLabel st) in (let lz = (B_dData_dTuple_dOps.v_firstOf lzP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lzP) in (let lendP = (v_freshLabel st1) in (let lend = (B_dData_dTuple_dOps.v_firstOf lendP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf lendP) in (let zeroAlt = (match zero with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1349) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1349))
  | B_dData_dMaybe.C_Maybe_Nothing -> catch
  | _ -> failwith "DT: impossible branch"
) in (let zeroMode = (match zero with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1348) -> "none"
  | B_dData_dMaybe.C_Maybe_Nothing -> "sc"
  | _ -> failwith "DT: impossible branch"
) in (let succAlt = (match succ with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1347) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1347))
  | B_dData_dMaybe.C_Maybe_Nothing -> catch
  | _ -> failwith "DT: impossible branch"
) in (let succMode = (match succ with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1346) -> "pred"
  | B_dData_dMaybe.C_Maybe_Nothing -> "sc"
  | _ -> failwith "DT: impossible branch"
) in (let zeroSt = ((v_withNatZero st2) scrut) in (let succSt = ((v_withNatSucc st2) scrut) in (if (Core.v_not ((v_hasNatBranch zero) catch)) then (v_internal "Nat case has no zero/catch branch") else (if (Core.v_not ((v_hasNatBranch succ) catch)) then (v_internal "Nat case has no succ/catch branch") else ((v_nbind (((((((v_genNatArm (fuel - 1)) zeroSt) isTail) zeroAlt) zeroMode) slotSc) B_dData_dMaybe.C_Maybe_Nothing)) (fun (z : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let succBase = { (B_dData_dTuple_dOps.v_secondOf z) with f_FGen_fgRanges = (succSt).f_FGen_fgRanges } in ((v_nbind (((((((v_genNatArm (fuel - 1)) succBase) isTail) succAlt) succMode) slotSc) reuseSucc)) (fun (s : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append pre) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slotSc))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", lz)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf s)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lend)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lz)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf z)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lend)), Core.C_List_Nil))))))) in (let outSt = { (B_dData_dTuple_dOps.v_secondOf s) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = outSt })))))))))))))))))))))))))

# 3585 "app/Vuna/Target/Native/Module.vuna"
let v_bindArgs = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (st : t_FGen) -> (((v_bindArgsGo bs) 0) st))

# 3637 "app/Vuna/Target/Native/Module.vuna"
let rec v_resolveAliasIn = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (((v_resolveAliasStep (fuel - 1)) defs) ir)))
# 3640 "app/Vuna/Target/Native/Module.vuna"
and v_resolveAliasStep = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1350, dtb__1351, dtb__1352, dtb__1353, dtb__1354) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1350, dtb__1351, dtb__1352, dtb__1353, (((v_resolveAliasIn mc0) mc1) dtb__1354)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1355) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map ((v_resolveAliasIn mc0) mc1)) dtb__1355)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1356, dtb__1357, dtb__1358, dtb__1359, dtb__1360) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_resolveAliasIn mc0) mc1) dtb__1356), dtb__1357, (((v_resolveAltM mc0) mc1) dtb__1358), (((v_resolveAltM mc0) mc1) dtb__1359), (((v_resolveAltM mc0) mc1) dtb__1360)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1361, dtb__1362, dtb__1363, dtb__1364) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__1361, dtb__1362, (((v_resolveAliasIn mc0) mc1) dtb__1363), ((B_dData_dList.v_map ((v_resolveAlt mc0) mc1)) dtb__1364)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1365, dtb__1366, dtb__1367) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_resolveAliasIn mc0) mc1) dtb__1365), (((v_resolveAliasIn mc0) mc1) dtb__1366), (((v_resolveAliasIn mc0) mc1) dtb__1367)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1368) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_resolveAliasIn mc0) mc1) dtb__1368)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1369, dtb__1370, dtb__1371) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__1369, dtb__1370, (((v_resolveAliasIn mc0) mc1) dtb__1371)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1372, dtb__1373, dtb__1374) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1372, (((v_resolveAliasIn mc0) mc1) dtb__1373), (((v_resolveAliasIn mc0) mc1) dtb__1374)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1375, dtb__1376, dtb__1377) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__1375, dtb__1376, (((v_resolveAliasIn mc0) mc1) dtb__1377)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1378, dtb__1379) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1378, ((B_dData_dList.v_map ((v_resolveAliasIn mc0) mc1)) dtb__1379)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1380, dtb__1381, dtb__1382, dtb__1383) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_resolveAliasIn mc0) mc1) dtb__1380), dtb__1381, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_resolveAliasIn mc0) mc1) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__1382), dtb__1383))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1384, dtb__1385, dtb__1386, dtb__1387) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_resolveAliasIn mc0) mc1) dtb__1384), dtb__1385, dtb__1386, dtb__1387))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1388, dtb__1389, dtb__1390, dtb__1391) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1388, dtb__1389, dtb__1390, ((B_dData_dList.v_map ((v_resolveAliasIn mc0) mc1)) dtb__1391)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1392, dtb__1393, dtb__1394) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp mc2) in (let head = (((v_resolveAliasIn mc0) mc1) (B_dData_dTuple_dOps.v_firstOf p)) in (let args = ((B_dData_dList.v_map ((v_resolveAliasIn mc0) mc1)) (B_dData_dTuple_dOps.v_secondOf p)) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1395) -> (let nd_uscrut10 = (((Vuna_dIr_dAlias.v_irAliasTargetOf 8) mc1) dtb__1395) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1396) -> (match dtb__1396 with
  | Vuna_dIr_dAlias.C_IrRtAlias_IrAliasRt (dtb__1397) -> (if ((B_dData_dList.v_length args) = (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText dtb__1397))) then (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1397, args)) else ((Vuna_dIr_dSynthetic.v_applyAllIr head) args))
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr head) args)
)
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr head) args)
))
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr head) args)
))))
  | _ -> mc2
))
# 3688 "app/Vuna/Target/Native/Module.vuna"
and v_resolveAlt = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_resolveAliasIn (fuel - 1)) defs) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 3692 "app/Vuna/Target/Native/Module.vuna"
and v_resolveAltM = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1398) -> (B_dData_dMaybe.C_Maybe_Just ((((v_resolveAlt mc0) mc1) dtb__1398)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3633 "app/Vuna/Target/Native/Module.vuna"
let v_resolveDefAliases = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1399, dtb__1400, dtb__1401, dtb__1402, dtb__1403, dtb__1404, dtb__1405, dtb__1406) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1399, dtb__1400, dtb__1401, dtb__1402, (((v_resolveAliasIn (64 + (4 * (Vuna_dIr_dModel.v_irSize dtb__1403)))) mc0) dtb__1403), dtb__1404, dtb__1405, dtb__1406))
  | _ -> failwith "DT: impossible branch"
))

# 3629 "app/Vuna/Target/Native/Module.vuna"
let v_resolveAliasDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_map (v_resolveDefAliases defs)) defs))

# 3711 "app/Vuna/Target/Native/Module.vuna"
let rec v_selfTailFuel = (fun (fuel : int) (name : string) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (match (Vuna_dIr_dTailMark.v_stripTail ir) with
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1407, dtb__1408, dtb__1409) -> (((v_selfTailFuel (fuel - 1)) name) dtb__1409)
  | dtb__1410 -> (let nd_uscrut4 = (Vuna_dIr_dAnalysis.v_flattenApp dtb__1410) in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1411; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1412 } -> (match dtb__1411 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1413) -> (dtb__1413 = name)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
)))

# 3708 "app/Vuna/Target/Native/Module.vuna"
let v_selfTailOf = (fun (name : string) (ir : Vuna_dIr_dModel.t_Ir) -> (((v_selfTailFuel ((Vuna_dIr_dModel.v_irSize ir) + 1)) name) ir))

# 3723 "app/Vuna/Target/Native/Module.vuna"
let v_loopRotateOf = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1414, dtb__1415, dtb__1416) -> (if (if ((v_selfTailOf mc0) dtb__1416) then (Core.v_not ((v_selfTailOf mc0) dtb__1415)) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_LoopRot_lrCond = dtb__1414; f_LoopRot_lrBody = dtb__1416; f_LoopRot_lrExit = dtb__1415; f_LoopRot_lrBodyIsElse = true })) else (if (if ((v_selfTailOf mc0) dtb__1415) then (Core.v_not ((v_selfTailOf mc0) dtb__1416)) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_LoopRot_lrCond = dtb__1414; f_LoopRot_lrBody = dtb__1415; f_LoopRot_lrExit = dtb__1416; f_LoopRot_lrBodyIsElse = false })) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3730 "app/Vuna/Target/Native/Module.vuna"
let rec v_dropLastSelfJump = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1417, dtb__1418) -> (match dtb__1418 with
  | Core.C_List_Nil -> (match dtb__1417 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__1419) -> (if (dtb__1419 = mc0) then (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> (match ((v_dropLastSelfJump mc0) dtb__1418) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1420) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__1417, dtb__1420))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3745 "app/Vuna/Target/Native/Module.vuna"
let v_loopAlignLimit = 16

# 3748 "app/Vuna/Target/Native/Module.vuna"
let v_alignSmallLoop = (fun (body : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if ((B_dData_dList.v_length body) <= v_loopAlignLimit) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IAlign (4)), Core.C_List_Nil)) else Core.C_List_Nil))

# 3751 "app/Vuna/Target/Native/Module.vuna"
let v_genLoopBody = (fun (fuel : int) (st : t_FGen) (inner : Vuna_dIr_dModel.t_Ir) (name : string) (loopLabel : string) -> (match ((v_loopRotateOf name) inner) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_genExpr fuel) st) inner)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1421) -> (match ((v_condBranch st) (dtb__1421).f_LoopRot_lrCond) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_genExpr fuel) st) inner)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1422) -> (let lbP = (v_freshLabel st) in (let lb = (B_dData_dTuple_dOps.v_firstOf lbP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lbP) in (let lcP = (v_freshLabel st1) in (let lc = (B_dData_dTuple_dOps.v_firstOf lcP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf lcP) in (let bodySt = (if (dtb__1421).f_LoopRot_lrBodyIsElse then (((v_withElse st2) st) (dtb__1421).f_LoopRot_lrCond) else ((v_withThen st2) (dtb__1421).f_LoopRot_lrCond)) in ((v_nbind ((((v_genExprAt (fuel - 1)) bodySt) true) (dtb__1421).f_LoopRot_lrBody)) (fun (pb : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let bodyInstrs = (match ((v_dropLastSelfJump loopLabel) (B_dData_dTuple_dOps.v_firstOf pb)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1423) -> dtb__1423
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dTuple_dOps.v_firstOf pb)
  | _ -> failwith "DT: impossible branch"
) in (let exitBase = { (B_dData_dTuple_dOps.v_secondOf pb) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (let exitSt = (if (dtb__1421).f_LoopRot_lrBodyIsElse then ((v_withThen exitBase) (dtb__1421).f_LoopRot_lrCond) else (((v_withElse exitBase) st) (dtb__1421).f_LoopRot_lrCond)) in ((v_nbind ((((v_genExprAt (fuel - 1)) exitSt) true) (dtb__1421).f_LoopRot_lrExit)) (fun (pe : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lc)), Core.C_List_Nil))) ((B_dData_dList.v_append (v_alignSmallLoop bodyInstrs)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lb)), Core.C_List_Nil))) ((B_dData_dList.v_append bodyInstrs) ((B_dData_dList.v_append (if (st).f_FGen_fgThreaded then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lc)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "safepoint"))), Core.C_List_Nil)))) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lc)), Core.C_List_Nil)))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf dtb__1422)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((B_dData_dTuple_dOps.v_secondOf dtb__1422), lb)), Core.C_List_Nil))) (B_dData_dTuple_dOps.v_firstOf pe)))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = { (B_dData_dTuple_dOps.v_secondOf pe) with f_FGen_fgRanges = (st).f_FGen_fgRanges } })))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 3786 "app/Vuna/Target/Native/Module.vuna"
let v_defUsesThread = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1424) -> (((B_dData_dList.v_foldl (fun (a : bool) (p : (Vuna_dIr_dSym.t_IrRtSym, int B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (if a then true else ((B_dData_dList.v_memName (Vuna_dIr_dSym.v_irRtSymText (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) Vuna_dIr_dRuntimeContract.v_irRtThreadNames)))) false) (Vuna_dIr_dRuntimeContract.v_irSymbolsOf dtb__1424))
  | _ -> failwith "DT: impossible branch"
))

# 3793 "app/Vuna/Target/Native/Module.vuna"
let v_defsUseThread = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((B_dData_dList.v_foldl (fun (a : bool) (d : Vuna_dIr_dModel.t_IrDef) -> (if a then true else (v_defUsesThread d)))) false) defs))

# 3798 "app/Vuna/Target/Native/Module.vuna"
let v_genDefFunc = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : string Core.t_List) (mc4 : string Core.t_List) (mc5 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc6 : int) (mc7 : bool) (mc8 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mc9 : Vuna_dIr_dModel.t_IrDef) -> (match mc9 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1425, dtb__1426, dtb__1427, dtb__1428, dtb__1429, dtb__1430, dtb__1431, dtb__1432) -> (let room = (Vuna_dTarget_dNative_dAbi.v_nativeTailRoomBytes ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount dtb__1426) Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs)) in (let modPath = (v_modulePathOf dtb__1425) in (let pool = ((v_modulePoolOf (v_moduleKeyOf dtb__1425)) mc1) in (let fpool = ((v_modulePoolOf (v_moduleKeyOf dtb__1425)) mc2) in (let st0 = { f_FGen_fgDefs = mc0; f_FGen_fgPool = pool; f_FGen_fgFloats = fpool; f_FGen_fgSlots = Core.C_List_Nil; f_FGen_fgSlotCls = Core.C_List_Nil; f_FGen_fgFams = mc5; f_FGen_fgNextSlot = 0; f_FGen_fgNextLabel = mc6; f_FGen_fgLams = Core.C_List_Nil; f_FGen_fgTailRoom = room; f_FGen_fgModule = modPath; f_FGen_fgOwner = dtb__1425; f_FGen_fgSelfLabel = ""; f_FGen_fgSelfLoop = ""; f_FGen_fgSelfParams = Core.C_List_Nil; f_FGen_fgSelfBinds = Core.C_List_Nil; f_FGen_fgRanges = mc8; f_FGen_fgStatics = Core.C_List_Nil; f_FGen_fgKnown = Core.C_List_Nil; f_FGen_fgReenter = ((v_memStr dtb__1425) mc3); f_FGen_fgDirtySlots = Core.C_List_Nil; f_FGen_fgFloatBinds = Core.C_List_Nil; f_FGen_fgFloatRegs = Core.C_List_Nil; f_FGen_fgFloatSlotRegs = Core.C_List_Nil; f_FGen_fgAllowDirty = false; f_FGen_fgThreaded = mc7; f_FGen_fgReads = (v_binderRefsOf dtb__1429) } in (if (dtb__1426 = 0) then ((v_nbind (((v_genExpr (v_nativeFuelOfBody dtb__1429)) st0) dtb__1429)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes (st1).f_FGen_fgNextSlot) in (let promo = ((Vuna_dTarget_dNative_dRegs.v_promoteLoops (st1).f_FGen_fgSlotCls) (((Vuna_dTarget_dNative_dLive.v_clearDeadSlots (st1).f_FGen_fgReenter) (st1).f_FGen_fgSlotCls) (Vuna_dTarget_dNative_dSelect.v_peephole (B_dData_dTuple_dOps.v_firstOf p)))) in (let raw = (Vuna_dTarget_dNative_dRegs.v_cacheSlotLoads (Vuna_dTarget_dNative_dRegs.v_retargetSetccPass (Vuna_dTarget_dNative_dRegs.v_foldSlotRoundTrips (Vuna_dTarget_dNative_dRegs.v_hoistLoopConsts (Vuna_dTarget_dNative_dSelect.v_cleanup (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpBody))))) in (let instrs = (Vuna_dTarget_dNative_dRegs.v_optimizeDispatch (Vuna_dTarget_dNative_dSelect.v_cleanup ((B_dData_dList.v_append raw) (Vuna_dTarget_dNative_dRegs.v_epilogueOf (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)))) in (let frameless = (if (if ((st1).f_FGen_fgNextSlot = 0) then ((v_listLengthI (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved) = 0) else false) then (Core.v_not (v_hasCallInstr (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpBody)) else false) in (let cleanBody = (Vuna_dTarget_dNative_dRegs.v_optimizeDispatch (Vuna_dTarget_dNative_dSelect.v_cleanup raw)) in (let holes = (if (if ((v_memStr dtb__1425) mc4) then ((Vuna_dTarget_dNative_dLive.v_frameReused (st1).f_FGen_fgReenter) instrs) else false) then ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) instrs) else Core.C_List_Nil) in (let mainBody = (if frameless then (if (v_lastIsTerminal cleanBody) then cleanBody else ((B_dData_dList.v_append cleanBody) (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, Core.C_List_Nil)))) else ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_prologueOf (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)) ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) holes)) instrs))) in (let mainF = { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1425); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = (if frameless then 0 else frame); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = mainBody; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = modPath } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append (st1).f_FGen_fgLams) (Core.C_List__x58__x58_ (mainF, Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u1 = (st1).f_FGen_fgNextLabel; B_dData_dTuple.f_Tuple3_t3_u2 = (st1).f_FGen_fgStatics })))))))))))))) else (match dtb__1429 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1433, dtb__1434, dtb__1435) -> (let rbs = (v_runtimeBinders dtb__1433) in (let stB0 = { st0 with f_FGen_fgFloatBinds = ((B_dData_dList.v_concatMap (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if ((v_isFloatParamBinder st0) b) then (Core.C_List__x58__x58_ ((v_binderIdOf b), Core.C_List_Nil)) else Core.C_List_Nil))) rbs); f_FGen_fgFloatRegs = ((v_floatParamRegs st0) rbs) } in (if ((B_dData_dList.v_length rbs) <> dtb__1426) then (v_internal ("function body lambda arity mismatch: " ^ dtb__1425)) else ((v_nbind ((v_bindArgs rbs) stB0)) (fun (bp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let stB = (B_dData_dTuple_dOps.v_secondOf bp) in (let loopP = (v_freshLabel stB) in (let loopLabel = (B_dData_dTuple_dOps.v_firstOf loopP) in (let stLoop = { (B_dData_dTuple_dOps.v_secondOf loopP) with f_FGen_fgSelfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1425); f_FGen_fgSelfLoop = loopLabel; f_FGen_fgSelfParams = ((v_slotsOfBinders rbs) (stB).f_FGen_fgSlots); f_FGen_fgSelfBinds = rbs; f_FGen_fgDirtySlots = ((v_slotsOfBinders ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if ((v_memInt (v_binderIdOf b)) (((Vuna_dTarget_dNative_dDirty.v_dirtyParamIds dtb__1425) rbs) dtb__1435)) then (Core.v_not ((v_isFloatBindBinder stB) b)) else false))) rbs)) (stB).f_FGen_fgSlots) } in ((v_nbind (((((v_genLoopBody (v_nativeFuelOfBody dtb__1435)) stLoop) dtb__1435) dtb__1425) loopLabel)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let st1 = (B_dData_dTuple_dOps.v_secondOf q) in (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes (st1).f_FGen_fgNextSlot) in (let body0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf bp)) ((B_dData_dList.v_append (v_alignSmallLoop (B_dData_dTuple_dOps.v_firstOf q))) ((B_dData_dList.v_append (if mc7 then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (loopLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "safepoint"))), Core.C_List_Nil)))) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (loopLabel)), Core.C_List_Nil)))) (B_dData_dTuple_dOps.v_firstOf q)))) in (let bodySpill = ((v_spillReloadFloatRegs (st1).f_FGen_fgFloatSlotRegs) body0) in (let promo = ((Vuna_dTarget_dNative_dRegs.v_promoteLoops (st1).f_FGen_fgSlotCls) (((Vuna_dTarget_dNative_dLive.v_clearDeadSlots (st1).f_FGen_fgReenter) (st1).f_FGen_fgSlotCls) (Vuna_dTarget_dNative_dSelect.v_peephole bodySpill))) in (let instrs = (Vuna_dTarget_dNative_dRegs.v_optimizeDispatch (Vuna_dTarget_dNative_dSelect.v_cleanup ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_cacheSlotLoads (Vuna_dTarget_dNative_dRegs.v_retargetSetccPass (Vuna_dTarget_dNative_dRegs.v_foldSlotRoundTrips (Vuna_dTarget_dNative_dRegs.v_hoistLoopConsts (Vuna_dTarget_dNative_dSelect.v_cleanup (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpBody)))))) (Vuna_dTarget_dNative_dRegs.v_epilogueOf (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)))) in (let holes = (if (if ((v_memStr dtb__1425) mc4) then ((Vuna_dTarget_dNative_dLive.v_frameReused (st1).f_FGen_fgReenter) instrs) else false) then ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) instrs) else Core.C_List_Nil) in (let mainF = { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1425); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = frame; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_prologueOf (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)) ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) holes)) instrs)); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = modPath } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append (st1).f_FGen_fgLams) (Core.C_List__x58__x58_ (mainF, Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u1 = (st1).f_FGen_fgNextLabel; B_dData_dTuple.f_Tuple3_t3_u2 = (st1).f_FGen_fgStatics })))))))))))))))))))))
  | _ -> (v_internal ("function body is not a lambda: " ^ dtb__1425))
)))))))
  | _ -> failwith "DT: impossible branch"
))

# 3890 "app/Vuna/Target/Native/Module.vuna"
let rec v_labelCountOf = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1436, dtb__1437) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__1436) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__1436) else ((v_labelCountOf mc0) dtb__1437))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 3894 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_putLabelCount = (fun (mc0 : string) (mc1 : int) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1438, dtb__1439) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__1438) = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__1439)) else (Core.C_List__x58__x58_ (dtb__1438, (((v_putLabelCount mc0) mc1) dtb__1439))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 3899 "app/Vuna/Target/Native/Module.vuna"
let rec v_genDefs = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : string Core.t_List) (mc4 : string Core.t_List) (mc5 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc6 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc7 : bool) (mc8 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) (mc9 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc10 : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List Core.t_List) (mc11 : Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List) -> (match mc9 with
  | Core.C_List__x58__x58_ (dtb__1440, dtb__1441) -> (let key = (v_moduleKeyOf (Vuna_dIr_dModel.v_irDefName dtb__1440)) in (let start = ((v_labelCountOf key) mc6) in (let defFacts = (match mc8 with
  | Core.C_List__x58__x58_ (dtb__1447, dtb__1448) -> dtb__1447
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in ((v_nbind ((((((((((v_genDefFunc mc0) mc1) mc2) mc3) mc4) mc5) start) mc7) defFacts) dtb__1440)) (fun (p : (Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List, int, Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1442; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1443; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1444 } -> (let restFacts = (match mc8 with
  | Core.C_List__x58__x58_ (dtb__1445, dtb__1446) -> dtb__1446
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in ((((((((((((v_genDefs mc0) mc1) mc2) mc3) mc4) mc5) (((v_putLabelCount key) dtb__1443) mc6)) mc7) restFacts) dtb__1441) (Core.C_List__x58__x58_ (dtb__1442, mc10))) ((B_dData_dList.v_append dtb__1444) mc11)))
  | _ -> failwith "DT: impossible branch"
))))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_concatMap (fun (x : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (Obj.magic x))) (B_dData_dList.v_reverse mc10)); B_dData_dTuple.f_Tuple3_t3_u1 = 0; B_dData_dTuple.f_Tuple3_t3_u2 = mc11 }))
  | _ -> failwith "DT: impossible branch"
))

# 3924 "app/Vuna/Target/Native/Module.vuna"
let v_pureRtLabels = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "add"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "sub"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "mul"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "div"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_and"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_or"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_xor"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_not"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_shl"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_shr"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "eq_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "neq_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "lt_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "le_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gt_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "ge_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_add"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_sub"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_mul"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_div"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_from_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_length"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_at"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_hash"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_eq"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_neq"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_lt"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_le"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_gt"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_ge"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_level"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_counter"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_mark"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_span_begin"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_span_end"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_sample_start"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_sample_stop"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "log_on"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "log_emit"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "effect_id"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_bool"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_str"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "assert"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "prim_fail"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "todo"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_msg"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_assert"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_todo"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_divzero"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_array_oob"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_impossible"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_oom"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_mem_limit"), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 3983 "app/Vuna/Target/Native/Module.vuna"
let v_rtMayAllocate = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1449) -> (Core.v_not ((v_memStr dtb__1449) v_pureRtLabels))
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 4009 "app/Vuna/Target/Native/Module.vuna"
let v_appMayAllocate = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1450) -> (v_rtMayAllocate dtb__1450)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1451) -> false
  | _ -> true
))

# 3990 "app/Vuna/Target/Native/Module.vuna"
let rec v_irMayAllocate = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1452) -> (v_irMayAllocate dtb__1452)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1453, dtb__1454, dtb__1455) -> (v_irMayAllocate dtb__1455)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1456, dtb__1457, dtb__1458, dtb__1459) -> (v_irMayAllocate dtb__1456)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1460, dtb__1461, dtb__1462, dtb__1463, dtb__1464) -> (if (if (if (v_irMayAllocate dtb__1460) then true else (v_mayAllocateAltM dtb__1462)) then true else (v_mayAllocateAltM dtb__1463)) then true else (v_mayAllocateAltM dtb__1464))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1465, dtb__1466, dtb__1467, dtb__1468) -> (if (v_irMayAllocate dtb__1467) then true else (v_anyMayAllocateAlts dtb__1468))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1469, dtb__1470, dtb__1471) -> (if (if (v_irMayAllocate dtb__1469) then true else (v_irMayAllocate dtb__1470)) then true else (v_irMayAllocate dtb__1471))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1472, dtb__1473, dtb__1474) -> (if (v_irMayAllocate dtb__1473) then true else (v_irMayAllocate dtb__1474))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1475, dtb__1476, dtb__1477) -> (if (v_appMayAllocate dtb__1476) then true else (v_irMayAllocate dtb__1477))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1478, dtb__1479) -> (if (v_rtMayAllocate dtb__1478) then true else (v_anyMayAllocate dtb__1479))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1480) -> (v_rtMayAllocate dtb__1480)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1481, dtb__1482, dtb__1483) -> true
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1484, dtb__1485, dtb__1486, dtb__1487, dtb__1488) -> true
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1489) -> true
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1490, dtb__1491, dtb__1492, dtb__1493) -> true
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1494, dtb__1495, dtb__1496, dtb__1497) -> true
  | _ -> false
))
# 4014 "app/Vuna/Target/Native/Module.vuna"
and v_anyMayAllocate = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1498, dtb__1499) -> (if (v_irMayAllocate dtb__1498) then true else (v_anyMayAllocate dtb__1499))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 4018 "app/Vuna/Target/Native/Module.vuna"
and v_anyMayAllocateAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1500, dtb__1501) -> (if (v_irMayAllocate (dtb__1500).Vuna_dIr_dModel.f_IrAlt_irAltBody) then true else (v_anyMayAllocateAlts dtb__1501))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 4022 "app/Vuna/Target/Native/Module.vuna"
and v_mayAllocateAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1502) -> (v_irMayAllocate (dtb__1502).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 4026 "app/Vuna/Target/Native/Module.vuna"
let v_defMayAllocateDirectly = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (let nd_uscrut1 = (Vuna_dIr_dModel.v_irDefBody d) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1503) -> (match dtb__1503 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1504, dtb__1505, dtb__1506) -> (v_irMayAllocate dtb__1506)
  | _ -> (v_irMayAllocate dtb__1503)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))

# 4035 "app/Vuna/Target/Native/Module.vuna"
let v_allocatingDefNames = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) ((((Vuna_dIr_dAnalysis.v_reachableDefsByRefs (fun (_u : string) -> true)) 0) ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) ((B_dData_dList.v_filter v_defMayAllocateDirectly) defs))) defs)))

# 4043 "app/Vuna/Target/Native/Module.vuna"
let v_recursiveDefNames = (fun (unit : Vuna_dIr_dModel.t_IrUnit) -> ((B_dData_dList.v_concatMap (fun (g : Vuna_dIr_dModel.t_IrGroup) -> (if (Vuna_dIr_dModel.v_irGroupIsRec g) then ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) (Vuna_dIr_dModel.v_irGroupDefs g)) else Core.C_List_Nil))) (unit).Vuna_dIr_dModel.f_IrUnit_irUnitGroups))

# 4048 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_dedupeFuncs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1507, dtb__1508) -> (if ((v_hasFuncLabel (v_nativeFuncLabelOf dtb__1507)) dtb__1508) then (v_dedupeFuncs dtb__1508) else (Core.C_List__x58__x58_ (dtb__1507, (v_dedupeFuncs dtb__1508))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 4053 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_dedupeClosures = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1509, dtb__1510) -> (if ((v_hasNativeClosure (dtb__1509).Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel) dtb__1510) then (v_dedupeClosures dtb__1510) else (Core.C_List__x58__x58_ (dtb__1509, (v_dedupeClosures dtb__1510))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 4086 "app/Vuna/Target/Native/Module.vuna"
let v_operandLabelRefs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__1511) -> (Core.C_List__x58__x58_ (dtb__1511, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))

# 4091 "app/Vuna/Target/Native/Module.vuna"
let v_instrLabelRefs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_INop -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__1512) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__1513) -> (v_operandLabelRefs dtb__1513)
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__1514) -> (Core.C_List__x58__x58_ (dtb__1514, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__1515) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IPush (dtb__1516) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (dtb__1517, dtb__1518) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (dtb__1519, dtb__1520) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (dtb__1521, dtb__1522) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin (dtb__1523, dtb__1524, dtb__1525) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMask (dtb__1526, dtb__1527, dtb__1528) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMaskMem (dtb__1529, dtb__1530, dtb__1531) -> (v_operandLabelRefs dtb__1531)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmp (dtb__1532, dtb__1533) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmUnop (dtb__1534, dtb__1535) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmBin (dtb__1536, dtb__1537, dtb__1538) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt (dtb__1539, dtb__1540) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (dtb__1541, dtb__1542) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__1543, dtb__1544) -> (v_operandLabelRefs dtb__1543)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmBinMem (dtb__1545, dtb__1546, dtb__1547) -> (v_operandLabelRefs dtb__1547)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__1548, dtb__1549) -> (v_operandLabelRefs dtb__1549)
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__1550) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__1551) -> (Core.C_List__x58__x58_ (dtb__1551, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__1552, dtb__1553) -> (Core.C_List__x58__x58_ (dtb__1553, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__1554) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__1555) -> (Core.C_List__x58__x58_ (dtb__1555, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__1556) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepeCmpsb -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__1557) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned (dtb__1558) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__1559) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ICqo -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_INeg (dtb__1560) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__1561, dtb__1562) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__1563, dtb__1564) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__1565, dtb__1566, dtb__1567) -> (v_operandLabelRefs dtb__1567)
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__1568, dtb__1569) -> ((B_dData_dList.v_append (v_operandLabelRefs dtb__1568)) (v_operandLabelRefs dtb__1569))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__1570, dtb__1571, dtb__1572) -> (v_operandLabelRefs dtb__1572)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__1573, dtb__1574) -> (v_operandLabelRefs dtb__1574)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__1575) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__1576, dtb__1577, dtb__1578, dtb__1579) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__1580, dtb__1581, dtb__1582) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__1583, dtb__1584) -> (Core.C_List__x58__x58_ (dtb__1584, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzxAl -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__1585, dtb__1586) -> (v_operandLabelRefs dtb__1586)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (dtb__1587, dtb__1588) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (dtb__1589, dtb__1590) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockDec64 (dtb__1591) -> (v_operandLabelRefs dtb__1591)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc64 (dtb__1592) -> (v_operandLabelRefs dtb__1592)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc32 (dtb__1593) -> (v_operandLabelRefs dtb__1593)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockBts (dtb__1594, dtb__1595) -> (v_operandLabelRefs dtb__1594)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__1596, dtb__1597) -> (v_operandLabelRefs dtb__1596)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__1598, dtb__1599) -> (v_operandLabelRefs dtb__1598)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 (dtb__1600, dtb__1601) -> (v_operandLabelRefs dtb__1600)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__1602, dtb__1603) -> (v_operandLabelRefs dtb__1602)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__1604, dtb__1605) -> (v_operandLabelRefs dtb__1604)
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp32 (dtb__1606, dtb__1607) -> (v_operandLabelRefs dtb__1606)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem (dtb__1608, dtb__1609) -> (v_operandLabelRefs dtb__1608)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__1610, dtb__1611) -> (v_operandLabelRefs dtb__1611)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp (dtb__1612, dtb__1613) -> (v_operandLabelRefs dtb__1612)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp (dtb__1614, dtb__1615) -> (v_operandLabelRefs dtb__1614)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__1616, dtb__1617) -> ((B_dData_dList.v_append (v_operandLabelRefs dtb__1616)) (v_operandLabelRefs dtb__1617))
  | _ -> failwith "DT: impossible branch"
))

# 4158 "app/Vuna/Target/Native/Module.vuna"
let v_instrCallRefs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__1618) -> (Core.C_List__x58__x58_ (dtb__1618, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))

# 4163 "app/Vuna/Target/Native/Module.vuna"
let v_instrIndirect = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__1619) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__1620) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__1621) -> true
  | _ -> false
))

# 4169 "app/Vuna/Target/Native/Module.vuna"
let v_funcLabelRefs = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_concatMap v_instrLabelRefs) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody))

# 4172 "app/Vuna/Target/Native/Module.vuna"
let v_funcCallRefs = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_concatMap v_instrCallRefs) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody))

# 4175 "app/Vuna/Target/Native/Module.vuna"
let v_funcHasIndirect = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_instrIndirect i)))) false) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody))

# 4181 "app/Vuna/Target/Native/Module.vuna"
let v_instrScratchAccess = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (dtb__1622, dtb__1623) -> (dtb__1622 = Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (dtb__1624, dtb__1625) -> (dtb__1625 = Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)
  | _ -> false
))

# 4186 "app/Vuna/Target/Native/Module.vuna"
let v_funcScratchAccess = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_instrScratchAccess i)))) false) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody))

# 4189 "app/Vuna/Target/Native/Module.vuna"
let v_funcsScratchAccess = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if acc then true else (v_funcScratchAccess f)))) false) funcs))

# 4192 "app/Vuna/Target/Native/Module.vuna"
let v_funcsWithLabelIn = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (known : string Core.t_List) -> ((B_dData_dList.v_filter (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_memName (v_nativeFuncLabelOf f)) known))) funcs))

# 4196 "app/Vuna/Target/Native/Module.vuna"
let v_labelTblOf = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_nativeFuncLabelOf f); B_dData_dTuple.f_Tuple2_t2_u1 = f })) funcs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 4209 "app/Vuna/Target/Native/Module.vuna"
let v_refEdgeCount = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (acc + (B_dData_dList.v_length (v_funcLabelRefs f))))) 0) funcs))

# 4212 "app/Vuna/Target/Native/Module.vuna"
let rec v_closeLabels = (fun (fuel : int) (tbl : (string, Vuna_dTarget_dNative_dModel.t_NativeFunc) B_dContainer_dHashMap.t_HashMap) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : string Core.t_List) (work : string Core.t_List) -> (if (fuel <= 0) then acc else (match work with
  | Core.C_List_Nil -> acc
  | Core.C_List__x58__x58_ (dtb__1626, dtb__1627) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1626) seen) then (((((v_closeLabels (fuel - 1)) tbl) seen) acc) dtb__1627) else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1626) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_closeLabels (fuel - 1)) tbl) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1626) true) seen)) (Core.C_List__x58__x58_ (dtb__1626, acc))) dtb__1627)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1628) -> (((((v_closeLabels (fuel - 1)) tbl) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1626) true) seen)) (Core.C_List__x58__x58_ (dtb__1626, acc))) ((B_dData_dList.v_append (v_funcLabelRefs dtb__1628)) dtb__1627))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 4202 "app/Vuna/Target/Native/Module.vuna"
let v_reachFuncLabels = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (seeds : string Core.t_List) -> (let tbl = (v_labelTblOf funcs) in (let budget = ((bi_natAdd 8 (B_dData_dList.v_length seeds)) + (v_refEdgeCount funcs)) in (B_dData_dList.v_reverse (((((v_closeLabels budget) tbl) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil) seeds)))))

# 4250 "app/Vuna/Target/Native/Module.vuna"
let rec v_insertGroupMembers = (fun (mc0 : string Core.t_List) (mc1 : int) (mc2 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1629, dtb__1630) -> (((v_insertGroupMembers dtb__1630) mc1) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1629) mc1) mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 4246 "app/Vuna/Target/Native/Module.vuna"
let rec v_groupIndexTbl = (fun (mc0 : string Core.t_List Core.t_List) (mc1 : int) (mc2 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1631, dtb__1632) -> (((v_groupIndexTbl dtb__1632) (mc1 + 1)) (((v_insertGroupMembers dtb__1631) mc1) mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 4269 "app/Vuna/Target/Native/Module.vuna"
let rec v_memGroup = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1633, dtb__1634) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1633) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1635) -> (if (dtb__1635 = mc0) then true else (((v_memGroup mc0) dtb__1634) mc2))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_memGroup mc0) dtb__1634) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 4263 "app/Vuna/Target/Native/Module.vuna"
let v_callEdgeInGroup = (fun (from : string) (grpTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (targets : string Core.t_List) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) from) grpTbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1636) -> (((v_memGroup dtb__1636) targets) grpTbl)
  | _ -> failwith "DT: impossible branch"
))

# 4258 "app/Vuna/Target/Native/Module.vuna"
let v_liveCallCycle = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) (grpTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (liveSet : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (v_nativeFuncLabelOf f)) liveSet) then (((v_callEdgeInGroup (v_nativeFuncLabelOf f)) grpTbl) (v_funcCallRefs f)) else false))

# 4254 "app/Vuna/Target/Native/Module.vuna"
let v_callCycleIn = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (grpTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (liveSet : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if acc then true else (((v_liveCallCycle f) grpTbl) liveSet)))) false) funcs))

# 4230 "app/Vuna/Target/Native/Module.vuna"
let v_hasCallCycle = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (labels : string Core.t_List) -> (let names = ((B_dData_dList.v_map v_nativeFuncLabelOf) funcs) in (let groups = (match ((Vuna_dIr_dAnalysis.v_groupNames ((B_dData_dList.v_map (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_nativeFuncLabelOf f); B_dData_dTuple.f_Tuple2_t2_u1 = (v_funcLabelRefs f) })) funcs)) names) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__1637) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb__1638) -> dtb__1638
  | _ -> failwith "DT: impossible branch"
) in (match groups with
  | Core.C_List_Nil -> false
  | _ -> (let grpTbl = (((v_groupIndexTbl groups) 0) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) in (let liveSet = (B_dContainer_dHashMap.v_ofNames labels) in (((v_callCycleIn funcs) grpTbl) liveSet)))
))))

# 4277 "app/Vuna/Target/Native/Module.vuna"
let v_touchesHeapPtr = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_heap_ptr", (Core.C_List__x58__x58_ ("rt_arena_end", Core.C_List_Nil))))) (v_funcLabelRefs f)))

# 4280 "app/Vuna/Target/Native/Module.vuna"
let v_anyFuncIndirect = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if acc then true else (v_funcHasIndirect f)))) false) funcs))

# 4287 "app/Vuna/Target/Native/Module.vuna"
let v_initNeeds = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (live : string Core.t_List) -> (let liveFuncs = ((v_funcsWithLabelIn funcs) live) in { f_InitNeeds_inHeap = (if ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_alloc", (Core.C_List__x58__x58_ ("rt_alloc_leaf", Core.C_List_Nil))))) live) then true else (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if acc then true else (v_touchesHeapPtr f)))) false) liveFuncs)); f_InitNeeds_inStack = (if ((v_hasCallCycle funcs) live) then true else (v_anyFuncIndirect liveFuncs)); f_InitNeeds_inCpus = ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_spawn_exec", (Core.C_List__x58__x58_ ("rt_cmd_run_sh", (Core.C_List__x58__x58_ ("rt_wait_pid", (Core.C_List__x58__x58_ ("rt_child_push", (Core.C_List__x58__x58_ ("rt_child_drop", (Core.C_List__x58__x58_ ("rt_env_filter", Core.C_List_Nil))))))))))))) live); f_InitNeeds_inThreads = ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_thread_spawn", (Core.C_List__x58__x58_ ("rt_thread_join", (Core.C_List__x58__x58_ ("rt_mutex_lock", (Core.C_List__x58__x58_ ("rt_condvar_wait", Core.C_List_Nil))))))))) live); f_InitNeeds_inScratch = (v_funcsScratchAccess liveFuncs); f_InitNeeds_inClock = ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_now_us", Core.C_List_Nil))) live) }))

# 4302 "app/Vuna/Target/Native/Module.vuna"
let v_entryShowKind = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1639) -> (match dtb__1639 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1640) -> (match dtb__1640 with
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

# 4310 "app/Vuna/Target/Native/Module.vuna"
let v_startFunc = (fun (printResult : bool) (kind : string) (mainName : string) (runMainM : string B_dData_dMaybe.t_Maybe) (handlers : string Core.t_List) (cafs : string Core.t_List) (needs : t_InitNeeds) -> (let captureArgs = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsp, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_argcLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rsp, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_argvLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_envpLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), Core.C_List_Nil)))))))))))))))) in (let initHeap = (if (Core.v_not (needs).f_InitNeeds_inHeap) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeHeapSegLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeHeapLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 24)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dAbi.v_nativeHeapCardsLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 32)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeSegsLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeCurSegLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeHeapBytes)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeArenaEndLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeHeapPtrLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "seg_index_init"))), Core.C_List_Nil))))))))))))))))))))))))))))))))) in (let initStackInstrs = (if (Core.v_not (needs).f_InitNeeds_inStack) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("and", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((0 - 16))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_stack"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jz", ".Lstart_keep_stack")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lstart_keep_stack")), Core.C_List_Nil))))))))))))) in (let initMemGc = (if (Core.v_not (needs).f_InitNeeds_inHeap) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_mem"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_gc"))), Core.C_List_Nil))))) in (let initCpusInstrs = (if (Core.v_not (needs).f_InitNeeds_inCpus) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_cpus"))), Core.C_List_Nil))) in (let initVdsoInstrs = (if (needs).f_InitNeeds_inClock then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_vdso"))), Core.C_List_Nil)) else Core.C_List_Nil) in (let initLimits = ((B_dData_dList.v_append initVdsoInstrs) ((B_dData_dList.v_append initStackInstrs) ((B_dData_dList.v_append initMemGc) ((B_dData_dList.v_append initCpusInstrs) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_timeout"))), Core.C_List_Nil)))))) in (let runPart = (match runMainM with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1641) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1641))), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (let markHost = (fun (mc0 : string) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel mc0))), Core.C_List_Nil))))) in (let handlerPart = ((B_dData_dList.v_concatMap markHost) handlers) in (let cafInit = ((B_dData_dList.v_concatMap (fun (n : string) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel n))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip ((Vuna_dTarget_dNative_dAbi.v_nativeCafCellLabel n))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))))) cafs) in (let tcbInit = (if (needs).f_InitNeeds_inScratch then "init_tcb_scratch" else "init_tcb") in (let selftest = (if (needs).f_InitNeeds_inHeap then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "fiber_selftest"))), Core.C_List_Nil)) else Core.C_List_Nil) in (let gcProbeStartInstrs = (if (needs).f_InitNeeds_inHeap then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gc_probe_start"))), Core.C_List_Nil)) else Core.C_List_Nil) in (let gcProbeEndInstrs = (if (needs).f_InitNeeds_inHeap then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gc_probe_end"))), Core.C_List_Nil)) else Core.C_List_Nil) in (let callMain = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("and", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((0 - 16))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeStackTopLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel tcbInit))), Core.C_List_Nil))))))) ((B_dData_dList.v_append (if (needs).f_InitNeeds_inThreads then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_threads"))), Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_append selftest) ((B_dData_dList.v_append cafInit) ((B_dData_dList.v_append gcProbeStartInstrs) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel mainName))), Core.C_List_Nil))) ((B_dData_dList.v_append handlerPart) runPart))))))) in (let printer = (if printResult then (if (kind = "bool") then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_bool"))), Core.C_List_Nil)))) else (if (kind = "str") then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "show_str"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_str"))), Core.C_List_Nil)))))))) else (if (kind = "float") then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel v_floatRenderName))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_str"))), Core.C_List_Nil)))))))) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_int"))), Core.C_List_Nil))))))) else Core.C_List_Nil) in (let exitInstrs = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (231)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_ISyscall, Core.C_List_Nil)))))) in { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = Vuna_dTarget_dNative_dAbi.v_nativeEntryLabel; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = 0; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), Core.C_List_Nil))) ((B_dData_dList.v_append captureArgs) ((B_dData_dList.v_append initHeap) ((B_dData_dList.v_append initLimits) ((B_dData_dList.v_append callMain) ((B_dData_dList.v_append printer) ((B_dData_dList.v_append gcProbeEndInstrs) exitInstrs))))))); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = (v_modulePathOf mainName) })))))))))))))))))))

# 4441 "app/Vuna/Target/Native/Module.vuna"
let v_nlistMaxArityOf = (fun (mc0 : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1642) -> (match ((Vuna_dIr_dFamilyShape.v_irDeclOf (Vuna_dIr_dModel.v_irListFamilyOf dtb__1642)) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1643) -> (Vuna_dIr_dFamilyShape.v_irMaxArityIn (Vuna_dIr_dFamilyShape.v_irDeclCtorsOf dtb__1643))
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 4432 "app/Vuna/Target/Native/Module.vuna"
let v_nlistDescOf = (fun (lfM : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (fams : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> (match ((Vuna_dIr_dFamilyShape.v_irListShapeOf lfM) fams) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1644) -> (B_dData_dMaybe.C_Maybe_Just ({ f_NListDesc_nlNilTag = (dtb__1644).Vuna_dIr_dFamilyShape.f_IrListShape_irListShapeNilTag; f_NListDesc_nlConsTag = (dtb__1644).Vuna_dIr_dFamilyShape.f_IrListShape_irListShapeConsTag; f_NListDesc_nlConsFields = (dtb__1644).Vuna_dIr_dFamilyShape.f_IrListShape_irListShapeConsFields; f_NListDesc_nlMaxArity = ((v_nlistMaxArityOf lfM) fams) }))
  | _ -> failwith "DT: impossible branch"
))

# 4456 "app/Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_mapRetToLocal = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1645, dtb__1646) -> (match dtb__1645 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (mc0)), ((v_mapRetToLocal mc0) dtb__1646)))
  | _ -> (Core.C_List__x58__x58_ (dtb__1645, ((v_mapRetToLocal mc0) dtb__1646)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 4461 "app/Vuna/Target/Native/Module.vuna"
let v_bridgeFn = (fun (name : string) (slots : int) (body : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes slots) in (let instrs = ((B_dData_dList.v_append body) Vuna_dTarget_dNative_dAbi.v_nativeEpilogue) in { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel name); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = frame; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) instrs))) instrs); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = Vuna_dTarget_dNative_dAbi.v_nativeRuntimeModule })))

# 4450 "app/Vuna/Target/Native/Module.vuna"
let v_bridgeFnExits = (fun (name : string) (slots : int) (body : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let endLabel = ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel name) ^ "_end") in (((v_bridgeFn name) slots) ((B_dData_dList.v_append ((v_mapRetToLocal endLabel) body)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (endLabel)), Core.C_List_Nil))))))

# 4472 "app/Vuna/Target/Native/Module.vuna"
let v_nlistCellBytes = (fun (d : t_NListDesc) -> (8 * (1 + (d).f_NListDesc_nlMaxArity)))

# 4476 "app/Vuna/Target/Native/Module.vuna"
let v_getArgsFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (let acc = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let idx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let s = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (((v_bridgeFnExits "getArgs") 3) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_argcLabel)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_getargs_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_getargs_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_argvLabel)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_from_c"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlConsTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_getargs_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_getargs_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4491 "app/Vuna/Target/Native/Module.vuna"
let v_insertSortedFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "insert_sorted") 3) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_is_before")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_compare"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_is_before")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_is_walk")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_is_append")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_compare"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_is_splice")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_is_walk")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_is_splice")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "write_barrier"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_is_append")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "write_barrier"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_is_before")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4499 "app/Vuna/Target/Native/Module.vuna"
let v_sortListFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (((v_bridgeFnExits "sort_list") 4) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_sl_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_sl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "write_barrier"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "insert_sorted"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_sl_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_sl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4510 "app/Vuna/Target/Native/Module.vuna"
let v_buildCmdFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "build_cmd") 3) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchCmdOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bc_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bc_nosep")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 32)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_nosep")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R9)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_R10, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R11, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_chars")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R9)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bc_chars_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R11, Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (39)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bc_quote")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bc_next")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_quote")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 1)), 92)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 2)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 3)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (4)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_next")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_R10, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bc_chars")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_chars_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bc_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchCmdOff)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4518 "app/Vuna/Target/Native/Module.vuna"
let v_tryRunInFn = (fun (_ud : t_NListDesc) -> (((v_bridgeFnExits "tryRunIn") 4) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "build_cmd"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_to_c"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchCmdOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "cmd_run_sh"))), Core.C_List_Nil))))))))))))))))))))))

# 4527 "app/Vuna/Target/Native/Module.vuna"
let v_spawnSelfFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "spawn_self") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dAbi.v_nativeDataLabel "proc_self_exe"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnBufOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spw_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_spw_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_copy_into"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_spw_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spw_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "spawn_exec"))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4537 "app/Vuna/Target/Native/Module.vuna"
let v_spawnPipedFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "spawn_piped") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnBufOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spp_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_spp_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_copy_into"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_spp_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spp_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "spawn_piped_exec"))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4545 "app/Vuna/Target/Native/Module.vuna"
let v_spawnPtyFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "spawn_pty") 6) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnBufOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spt_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_spt_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_copy_into"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_spt_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spt_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "spawn_pty_exec"))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4553 "app/Vuna/Target/Native/Module.vuna"
let v_tryReadDirFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (((v_bridgeFnExits "tryReadDir") 6) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (Vuna_dTarget_dNative_dAbi.v_nativeTcbHostStatusOff, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_to_c"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "dir_open"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_rd_fail")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "dir_names"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "dir_close"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_rd_fail")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_rd_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_rd_built")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchDirNamesOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_from_c"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlConsTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_rd_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_rd_built")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "sort_list"))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_rd_fail")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "fs_fail"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4563 "app/Vuna/Target/Native/Module.vuna"
let v_strUnpackFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (let s = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let acc = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let i = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let b = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (((v_bridgeFn "strUnpack") 4) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_unpack_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jz", ".Lrt_bridge_unpack_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dModel.C_Reg_Rsi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, b)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlConsTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, b)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_unpack_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_unpack_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4577 "app/Vuna/Target/Native/Module.vuna"
let v_strPackFn = (fun (d : t_NListDesc) -> (let lst = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let cur = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let n = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let out = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let idx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (((v_bridgeFn "strPack") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_pack_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_pack_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_pack_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_pack_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_pack_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_pack_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_pack_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_pack_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4591 "app/Vuna/Target/Native/Module.vuna"
let v_strConcatManyFn = (fun (d : t_NListDesc) -> (let lst = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let cur = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let total = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let out = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let idx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (let src = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5) in (let len = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 6) in (((v_bridgeFn "strConcatMany") 7) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_cm_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_cm_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_cm_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_cm_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_cm_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_cm_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, src)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, src)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dModel.C_Reg_Rsi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_cm_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_cm_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4607 "app/Vuna/Target/Native/Module.vuna"
let v_arrayFromListFn = (fun (d : t_NListDesc) -> (let _ucell = (v_nlistCellBytes d) in (let lst = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let cur = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let n = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let arr = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let idx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (((v_bridgeFn "arrayFromList") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_afl_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_afl_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_afl_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_afl_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_afl_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_afl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_afl_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_afl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4622 "app/Vuna/Target/Native/Module.vuna"
let v_arrayToListFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (let arr = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let n = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let i = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let acc = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let elem = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (((v_bridgeFn "arrayToList") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_atl_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jz", ".Lrt_bridge_atl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, elem)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlConsTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, elem)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_atl_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_atl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4637 "app/Vuna/Target/Native/Module.vuna"
let v_strArgAtFn = (((v_bridgeFn "strArgAt") 0) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_argat_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_bridge_argat_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_argat_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_argat_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)))), Core.C_List_Nil)))))))))))))))))))

# 4650 "app/Vuna/Target/Native/Module.vuna"
let v_strSubstTemplateFn = (fun (d : t_NListDesc) -> (let tmpl = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let args = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let n = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let na = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let total = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (let i = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5) in (let j = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 6) in (let k = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 7) in (let out = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 8) in (let oidx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 9) in (let arg = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 10) in (let len = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 11) in (((v_bridgeFn "strSubstTemplate") 12) (v_cat (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, args)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_na_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_st_na_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_na_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_na_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, na)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_c_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (60)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", ".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_digits")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_c_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (48)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_bridge_st_c_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (57)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", ".Lrt_bridge_st_c_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("imul", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (10)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (48)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_digits")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (62)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", ".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, na)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_c_literal")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, args)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "strArgAt"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_literal")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_done")), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), Core.C_List_Nil)))))))))))))), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_f_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (60)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", ".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_digits")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_f_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (48)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_bridge_st_f_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (57)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", ".Lrt_bridge_st_f_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("imul", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (10)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (48)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_digits")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (62)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", ".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, na)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_f_literal")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, args)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "strArgAt"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arg)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arg)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dModel.C_Reg_Rsi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_literal")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_lit_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", ".Lrt_bridge_st_f_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_lit_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))), Core.C_List_Nil)))))))))))))))))))))))

# 4671 "app/Vuna/Target/Native/Module.vuna"
let v_nativeBridgeFuncs = (fun (lfM : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (fams : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> (match ((v_nlistDescOf lfM) fams) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__1647) -> (Core.C_List__x58__x58_ ((v_strUnpackFn dtb__1647), (Core.C_List__x58__x58_ ((v_strPackFn dtb__1647), (Core.C_List__x58__x58_ ((v_getArgsFn dtb__1647), (Core.C_List__x58__x58_ ((v_buildCmdFn dtb__1647), (Core.C_List__x58__x58_ ((v_tryRunInFn dtb__1647), (Core.C_List__x58__x58_ ((v_spawnSelfFn dtb__1647), (Core.C_List__x58__x58_ ((v_spawnPipedFn dtb__1647), (Core.C_List__x58__x58_ ((v_spawnPtyFn dtb__1647), (Core.C_List__x58__x58_ ((v_sortListFn dtb__1647), (Core.C_List__x58__x58_ ((v_insertSortedFn dtb__1647), (Core.C_List__x58__x58_ ((v_tryReadDirFn dtb__1647), (Core.C_List__x58__x58_ ((v_strConcatManyFn dtb__1647), (Core.C_List__x58__x58_ (v_strArgAtFn, (Core.C_List__x58__x58_ ((v_strSubstTemplateFn dtb__1647), (Core.C_List__x58__x58_ ((v_arrayFromListFn dtb__1647), (Core.C_List__x58__x58_ ((v_arrayToListFn dtb__1647), Core.C_List_Nil))))))))))))))))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 4713 "app/Vuna/Target/Native/Module.vuna"
let v_chainChecks = (fun (full : bool) (stages : (Vuna_dIr_dPassTable.t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (head0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match ((Vuna_dIr_dPassTable.v_checkHeadBefore stages) head0) with
  | B_dData_dResult.C_Result_Err (dtb__1648) -> (B_dData_dResult.C_Result_Err (dtb__1648))
  | B_dData_dResult.C_Result_Ok (dtb__1649) -> (Vuna_dIr_dPassTable.v_checkAfterAll ((Vuna_dIr_dPassTable.v_selectStages full) stages))
  | _ -> failwith "DT: impossible branch"
))

# 4705 "app/Vuna/Target/Native/Module.vuna"
let v_withStageChecks = (fun (fullChecks : bool) (stages : (Vuna_dIr_dPassTable.t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (head0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (k : (int) -> t_NativeBuildResult) -> (match ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeValidate) (fun (_u : int) -> (((v_chainChecks fullChecks) stages) head0))) with
  | B_dData_dResult.C_Result_Err (dtb__1650) -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported (dtb__1650))))))
  | B_dData_dResult.C_Result_Ok (dtb__1651) -> (k 0)
  | _ -> failwith "DT: impossible branch"
))

# 4743 "app/Vuna/Target/Native/Module.vuna"
let rec v_stageDefs = (fun (mc0 : string) (mc1 : (Vuna_dIr_dPassTable.t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1652, dtb__1653) -> (match dtb__1652 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1654; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1655 } -> (if ((dtb__1654).Vuna_dIr_dPassTable.f_PassSpec_psName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__1655)) else ((v_stageDefs mc0) dtb__1653))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 4756 "app/Vuna/Target/Native/Module.vuna"
let v_isEffectOpSym = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1656) -> (match dtb__1656 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> true
  | _ -> false
)
  | _ -> false
))

# 4763 "app/Vuna/Target/Native/Module.vuna"
let v_isEffectOpApp = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1657, dtb__1658) -> (v_isEffectOpSym dtb__1657)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1659) -> (v_isEffectOpSym dtb__1659)
  | _ -> false
))

# 4769 "app/Vuna/Target/Native/Module.vuna"
let rec v_hasEffectOpThunk = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1660, dtb__1661, dtb__1662, dtb__1663, dtb__1664) -> (if (v_isEffectOpApp dtb__1664) then true else ((v_hasEffectOpThunk (fuel - 1)) dtb__1664))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1665, dtb__1666, dtb__1667, dtb__1668) -> ((v_anyEffectOpThunk (fuel - 1)) dtb__1668)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1669, dtb__1670, dtb__1671, dtb__1672) -> ((v_hasEffectOpThunk (fuel - 1)) dtb__1669)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1673, dtb__1674, dtb__1675, dtb__1676) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1673) then true else ((v_anyEffectOpField (fuel - 1)) dtb__1675))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1677, dtb__1678) -> (if (v_isEffectOpSym dtb__1677) then true else ((v_anyEffectOpThunk (fuel - 1)) dtb__1678))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1679, dtb__1680, dtb__1681) -> ((v_hasEffectOpThunk (fuel - 1)) dtb__1681)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1682, dtb__1683, dtb__1684) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1683) then true else ((v_hasEffectOpThunk (fuel - 1)) dtb__1684))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1685, dtb__1686, dtb__1687) -> ((v_hasEffectOpThunk (fuel - 1)) dtb__1687)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1688, dtb__1689, dtb__1690) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1689) then true else ((v_hasEffectOpThunk (fuel - 1)) dtb__1690))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1691) -> ((v_hasEffectOpThunk (fuel - 1)) dtb__1691)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1692, dtb__1693, dtb__1694) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1692) then true else (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1693) then true else ((v_hasEffectOpThunk (fuel - 1)) dtb__1694)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1695, dtb__1696, dtb__1697, dtb__1698) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1697) then true else ((v_anyEffectOpAlt (fuel - 1)) dtb__1698))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1699, dtb__1700, dtb__1701, dtb__1702, dtb__1703) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1699) then true else (if ((v_anyEffectOpAltM (fuel - 1)) dtb__1701) then true else (if ((v_anyEffectOpAltM (fuel - 1)) dtb__1702) then true else ((v_anyEffectOpAltM (fuel - 1)) dtb__1703))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1704) -> ((v_anyEffectOpThunk (fuel - 1)) dtb__1704)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1705) -> false
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1706) -> false
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1707) -> (v_isEffectOpSym dtb__1707)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1708) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1709) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1710) -> false
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1711) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 4798 "app/Vuna/Target/Native/Module.vuna"
and v_anyEffectOpThunk = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then false else (match xs with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__1712, dtb__1713) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1712) then true else ((v_anyEffectOpThunk (fuel - 1)) dtb__1713))
  | _ -> failwith "DT: impossible branch"
)))
# 4808 "app/Vuna/Target/Native/Module.vuna"
and v_anyEffectOpField = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then false else (match fs with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__1714, dtb__1715) -> (if ((v_hasEffectOpThunk (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__1714)) then true else ((v_anyEffectOpField (fuel - 1)) dtb__1715))
  | _ -> failwith "DT: impossible branch"
)))
# 4818 "app/Vuna/Target/Native/Module.vuna"
and v_anyEffectOpAlt = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then false else (match alts with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__1716, dtb__1717) -> (if ((v_hasEffectOpThunk (fuel - 1)) (dtb__1716).Vuna_dIr_dModel.f_IrAlt_irAltBody) then true else ((v_anyEffectOpAlt (fuel - 1)) dtb__1717))
  | _ -> failwith "DT: impossible branch"
)))
# 4828 "app/Vuna/Target/Native/Module.vuna"
and v_anyEffectOpAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then false else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1718) -> ((v_hasEffectOpThunk (fuel - 1)) (dtb__1718).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | _ -> failwith "DT: impossible branch"
)))

# 4838 "app/Vuna/Target/Native/Module.vuna"
let v_defHasEffectOp = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1719, dtb__1720, dtb__1721, dtb__1722, dtb__1723, dtb__1724, dtb__1725, dtb__1726) -> ((v_hasEffectOpThunk (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__1723)))) dtb__1723)
  | _ -> failwith "DT: impossible branch"
))

# 4842 "app/Vuna/Target/Native/Module.vuna"
let rec v_anyDefHasEffectOp = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1727, dtb__1728) -> (if (v_defHasEffectOp dtb__1727) then true else (v_anyDefHasEffectOp dtb__1728))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 4877 "app/Vuna/Target/Native/Module.vuna"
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

# 4905 "app/Vuna/Target/Native/Module.vuna"
let v_nativePipelineFull = (Core.C_List__x58__x58_ (C_NativePass_NpIrSimplify, (Core.C_List__x58__x58_ (C_NativePass_NpSpecialize, (Core.C_List__x58__x58_ (C_NativePass_NpLsr, (Core.C_List__x58__x58_ (C_NativePass_NpInline, (Core.C_List__x58__x58_ (C_NativePass_NpDevirt, (Core.C_List__x58__x58_ (C_NativePass_NpInlineAgain, (Core.C_List__x58__x58_ (C_NativePass_NpDevirt, (Core.C_List__x58__x58_ (C_NativePass_NpLetFloat, (Core.C_List__x58__x58_ (C_NativePass_NpCse, (Core.C_List__x58__x58_ (C_NativePass_NpInlineTail, (Core.C_List__x58__x58_ (C_NativePass_NpSimplify, (Core.C_List__x58__x58_ (C_NativePass_NpIrSimplifyAgain, (Core.C_List__x58__x58_ (C_NativePass_NpMergeTailIf, (Core.C_List__x58__x58_ (C_NativePass_NpAlias, (Core.C_List__x58__x58_ (C_NativePass_NpFoldNatSums, (Core.C_List__x58__x58_ (C_NativePass_NpFoldAffine, (Core.C_List__x58__x58_ (C_NativePass_NpPrune, (Core.C_List__x58__x58_ (C_NativePass_NpAliasAgain, (Core.C_List__x58__x58_ (C_NativePass_NpFloatLets, Core.C_List_Nil))))))))))))))))))))))))))))))))))))))

# 4899 "app/Vuna/Target/Native/Module.vuna"
let v_nativePipeline = (fun (mc0 : Vuna_dIr_dPassTable.t_OptLevel) -> (match mc0 with
  | Vuna_dIr_dPassTable.C_OptLevel_Opt3 -> v_nativePipelineFull
  | Vuna_dIr_dPassTable.C_OptLevel_Opt2 -> v_nativePipelineFull
  | Vuna_dIr_dPassTable.C_OptLevel_Opt1 -> (Core.C_List__x58__x58_ (C_NativePass_NpIrSimplify, (Core.C_List__x58__x58_ (C_NativePass_NpSimplify, (Core.C_List__x58__x58_ (C_NativePass_NpFloatLets, Core.C_List_Nil))))))
  | Vuna_dIr_dPassTable.C_OptLevel_Opt0 -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 4937 "app/Vuna/Target/Native/Module.vuna"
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

# 5005 "app/Vuna/Target/Native/Module.vuna"
let rec v_runNativePipeline = (fun (mc0 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrUnit) (mc2 : string Core.t_List) (mc3 : t_NativePass Core.t_List) (mc4 : t_NativeState) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__1729, dtb__1730) -> (let st1 = (((((v_runNativePass mc0) mc1) mc2) dtb__1729) mc4) in (let tailP = (((((v_runNativePipeline mc0) mc1) mc2) dtb__1730) st1) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf tailP); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_nativePassSpec dtb__1729); B_dData_dTuple.f_Tuple2_t2_u1 = (st1).f_NativeState_nsDefs }, (B_dData_dTuple_dOps.v_secondOf tailP))) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 5013 "app/Vuna/Target/Native/Module.vuna"
let v_buildWithDump = (fun (level : Vuna_dIr_dPassTable.t_OptLevel) (fullChecks : bool) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (dump : string B_dData_dMaybe.t_Maybe) -> (let program0 = (Vuna_dIr_dSynthetic.v_stripRtLocsProgram program) in (let unit0 = (Vuna_dIr_dModel.v_irProgUnitOf program0) in (let defs0 = ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (unit0).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (match (unit0).Vuna_dIr_dModel.f_IrUnit_irUnitEntry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: no main definition"))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1731) -> (let mainName = (Vuna_dIr_dModel.v_irEntryMainOf dtb__1731) in (let runMainM = (if (Vuna_dIr_dModel.v_irEntryIsActionOf dtb__1731) then (Vuna_dIr_dModel.v_irEntryRunMainOf dtb__1731) else B_dData_dMaybe.C_Maybe_Nothing) in (match ((v_findDef mainName) defs0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: main definition not found"))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1732) -> (if ((Vuna_dIr_dModel.v_irDefArity dtb__1732) <> 0) then (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: main must be a zero-argument value")))))) else (let kindM = (if printResult then (v_entryShowKind (Vuna_dIr_dModel.v_irEntryShowOf dtb__1731)) else (B_dData_dMaybe.C_Maybe_Just ("none"))) in (match kindM with
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: custom Show entry is not supported yet"))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1733) -> (let baseSeeds = (match runMainM with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1746) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (mainName, (Core.C_List__x58__x58_ (dtb__1746, Core.C_List_Nil))))) (Vuna_dIr_dModel.v_irEntryHandlersOf dtb__1731))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (mainName, Core.C_List_Nil))) (Vuna_dIr_dModel.v_irEntryHandlersOf dtb__1731))
  | _ -> failwith "DT: impossible branch"
) in (let seeds0 = (if (dtb__1733 = "float") then (Core.C_List__x58__x58_ (v_floatRenderName, baseSeeds)) else baseSeeds) in (let reachPre = ((Vuna_dIr_dAnalysis.v_reachableDefs seeds0) defs0) in (let directOn = (Core.v_not (v_anyDefHasEffectOp reachPre)) in (let probeLowered = (if directOn then B_dData_dMaybe.C_Maybe_Nothing else ((Vuna_dTarget_dNative_dDirectEffect.v_lowerFromSeeds seeds0) reachPre)) in (let fuseEffects = (B_dData_dMaybe.v_isJust probeLowered) in (let fuseDirect = (if directOn then true else fuseEffects) in (let unit = (if fuseDirect then ((Vuna_dIr_dDirect.v_directUnit (fun (_u : string) -> B_dData_dMaybe.C_Maybe_Nothing)) unit0) else unit0) in (let defs = ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (unit).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (let reachFused = (if fuseDirect then ((((Vuna_dIr_dAnalysis.v_reachableDefsByRefs (fun (_u : string) -> false)) 0) seeds0) defs) else reachPre) in (let reLowered = (if fuseEffects then ((Vuna_dTarget_dNative_dDirectEffect.v_lowerFromSeeds seeds0) reachFused) else B_dData_dMaybe.C_Maybe_Nothing) in (let directLowered = (match reLowered with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1745) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1745))
  | B_dData_dMaybe.C_Maybe_Nothing -> probeLowered
  | _ -> failwith "DT: impossible branch"
) in (let directEffectOn = (B_dData_dMaybe.v_isJust directLowered) in (let machineOn = (if (if (Core.v_not directOn) then (Core.v_not directEffectOn) else false) then (Vuna_dIr_dCps.v_usesMachineLoop reachPre) else false) in (let seeds = (if machineOn then ((B_dData_dList.v_append Vuna_dIr_dCps.v_machineSeedRoots) seeds0) else seeds0) in (let ordered = (match directLowered with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1744) -> dtb__1744
  | B_dData_dMaybe.C_Maybe_Nothing -> (if machineOn then ((Vuna_dIr_dAnalysis.v_reachableDefs seeds) defs) else (if directOn then reachFused else reachPre))
  | _ -> failwith "DT: impossible branch"
) in (let cpsIn = (if directOn then (Vuna_dIr_dTailMark.v_annotateDefs ((B_dData_dList.v_map Vuna_dIr_dSynthetic.v_effCaseToLetDef) ordered)) else (match directLowered with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1743) -> (Vuna_dIr_dTailMark.v_annotateDefs ((B_dData_dList.v_map Vuna_dIr_dSynthetic.v_effCaseToLetDef) ordered))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeCps) (fun (_u : int) -> (Vuna_dIr_dCps.v_cpsDefsMachine ordered)))
  | _ -> failwith "DT: impossible branch"
)) in (match cpsIn with
  | B_dData_dResult.C_Result_Err (dtb__1734) -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported (dtb__1734))))))
  | B_dData_dResult.C_Result_Ok (dtb__1735) -> (let shared = ((Vuna_dIr_dModel.v_irProgSharedOf program)).Vuna_dIr_dModel.f_IrShared_irSharedRecordFields in (let st0 = { f_NativeState_nsDefs = dtb__1735; f_NativeState_nsRecNames = (v_recursiveDefNames unit); f_NativeState_nsChanged = false; f_NativeState_nsAccNames = Core.C_List_Nil; f_NativeState_nsPruned = dtb__1735; f_NativeState_nsAliased = dtb__1735 } in (let pipeline = (((((v_runNativePipeline shared) unit) seeds) (v_nativePipeline level)) st0) in (let endSt = (B_dData_dTuple_dOps.v_firstOf pipeline) in (let cpsFloatLets = (endSt).f_NativeState_nsDefs in (let cpsOrdered = (endSt).f_NativeState_nsPruned in (let cpsAliased = (endSt).f_NativeState_nsAliased in (let recNamesAll = ((B_dData_dList.v_append (endSt).f_NativeState_nsAccNames) (endSt).f_NativeState_nsRecNames) in (let stages = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_nativeCps; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1735 }, (B_dData_dTuple_dOps.v_secondOf pipeline))) in (let pools = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeReach) (fun (_u : int) -> (v_modulePools cpsOrdered))) in (let fpools = (v_moduleFloatPools cpsOrdered) in (let allocs = (v_allocatingDefNames cpsAliased) in (let threaded = (v_defsUseThread cpsFloatLets) in (let pfacts = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeParams) (fun (_u : int) -> (Vuna_dTarget_dNative_dParams.v_paramFactsOf cpsFloatLets))) in ((((v_withStageChecks fullChecks) stages) ordered) (fun (_u : int) -> (match dump with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1736) -> (match ((v_stageDefs dtb__1736) stages) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1737) -> (C_NativeBuildResult_NativeBuildDump (dtb__1737))
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported (("unknown pass: " ^ dtb__1736)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((match ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeEmit) (fun (_u : int) -> ((((((((((((v_genDefs cpsFloatLets) pools) fpools) recNamesAll) allocs) (unit).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls) Core.C_List_Nil) threaded) pfacts) cpsFloatLets) Core.C_List_Nil) Core.C_List_Nil))) with
  | C_NRes_NFail (dtb__1738) -> (Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (((Vuna_dTarget_dNative_dAudit.v_nativeAuditEnrich dtb__1738) cpsOrdered)))
  | C_NRes_NOk (dtb__1739) -> (match dtb__1739 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1740; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1741; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1742 } -> (let statics = (v_dedupeClosures dtb__1742) in (let bridgeFuncs = ((v_nativeBridgeFuncs ((Vuna_dIr_dModel.v_irProgSharedOf program)).Vuna_dIr_dModel.f_IrShared_irSharedListFam) (unit).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls) in (let baseFuncs = (v_dedupeFuncs ((B_dData_dList.v_append bridgeFuncs) ((B_dData_dList.v_append Vuna_dTarget_dNative_dRuntime.v_nativeRtFuncs) dtb__1740))) in (let printerSeeds = (if (dtb__1733 = "bool") then (Core.C_List__x58__x58_ ("rt_print_bool", Core.C_List_Nil)) else (if (dtb__1733 = "str") then (Core.C_List__x58__x58_ ("rt_show_str", (Core.C_List__x58__x58_ ("rt_print_str", Core.C_List_Nil)))) else (if (dtb__1733 = "float") then (Core.C_List__x58__x58_ ("rt_print_str", Core.C_List_Nil)) else (Core.C_List__x58__x58_ ("rt_print_int", Core.C_List_Nil))))) in (let renderSeeds = ((B_dData_dList.v_append ((B_dData_dList.v_map v_nativeFuncLabelOf) dtb__1740)) printerSeeds) in (let needs = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeInit) (fun (_u : int) -> ((v_initNeeds baseFuncs) ((v_reachFuncLabels baseFuncs) renderSeeds)))) in (let start = (((((((v_startFunc printResult) dtb__1733) mainName) runMainM) (Vuna_dIr_dModel.v_irEntryHandlersOf dtb__1731)) ((v_cafOrderOf mainName) cpsOrdered)) needs) in (let liveFinal = ((v_reachFuncLabels baseFuncs) ((B_dData_dList.v_append renderSeeds) (v_funcLabelRefs start))) in (let keptFuncs = ((B_dData_dList.v_filter (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_memName (v_nativeFuncLabelOf f)) liveFinal))) baseFuncs) in (let moduleLits = ((B_dData_dList.v_map (fun (p : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dString.v_split ".") (B_dData_dTuple_dOps.v_firstOf p)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_poolItems (B_dData_dTuple_dOps.v_secondOf p)) })) pools) in (let moduleFloats = ((B_dData_dList.v_map (fun (p : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dString.v_split ".") (B_dData_dTuple_dOps.v_firstOf p)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_floatPoolItems (B_dData_dTuple_dOps.v_secondOf p)) })) fpools) in (let drift = (((Core.v__x47__x61_ B_dClass_dEq.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Bool) (v_funcsScratchAccess keptFuncs)) (needs).f_InitNeeds_inScratch) in (let usesObs = ((B_dData_dList.v_anyMem ((B_dData_dList.v_map v_nativeFuncLabelOf) keptFuncs)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_level"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_mem_tick"), Core.C_List_Nil))))) in (let obsBssAll = (if usesObs then Vuna_dTarget_dNative_dObsRuntime.v_obsBss else Core.C_List_Nil) in (let obsRodataAll = (if usesObs then Vuna_dTarget_dNative_dObsRuntime.v_obsRodata else Core.C_List_Nil) in (if drift then (Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: internal: scratch gating drifted")))) else (Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk ({ Vuna_dTarget_dNative_dModel.f_NativeProgram_npRodata = ((B_dData_dList.v_append Vuna_dTarget_dNative_dRuntime.v_nativeRodata) obsRodataAll); Vuna_dTarget_dNative_dModel.f_NativeProgram_npBss = ((B_dData_dList.v_append Vuna_dTarget_dNative_dRuntime.v_nativeBss) ((B_dData_dList.v_append obsBssAll) (v_cafBssOf cpsOrdered))); Vuna_dTarget_dNative_dModel.f_NativeProgram_npClosures = statics; Vuna_dTarget_dNative_dModel.f_NativeProgram_npFuncs = ((B_dData_dList.v_append keptFuncs) (Core.C_List__x58__x58_ (start, Core.C_List_Nil))); Vuna_dTarget_dNative_dModel.f_NativeProgram_npModuleLits = moduleLits; Vuna_dTarget_dNative_dModel.f_NativeProgram_npModuleFloats = moduleFloats }))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))

# 4726 "app/Vuna/Target/Native/Module.vuna"
let v_buildWithLevel = (fun (level : Vuna_dIr_dPassTable.t_OptLevel) (fullChecks : bool) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) -> (match (((((v_buildWithDump level) fullChecks) program) printResult) B_dData_dMaybe.C_Maybe_Nothing) with
  | C_NativeBuildResult_NativeBuildOutcome (dtb__1747) -> dtb__1747
  | C_NativeBuildResult_NativeBuildDump (dtb__1748) -> (Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: internal: dump result leaked into build"))))
  | _ -> failwith "DT: impossible branch"
))

# 4723 "app/Vuna/Target/Native/Module.vuna"
let v_buildWith = (fun (fullChecks : bool) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) -> ((((v_buildWithLevel Vuna_dIr_dPassTable.C_OptLevel_Opt2) fullChecks) program) printResult))

# 4719 "app/Vuna/Target/Native/Module.vuna"
let v_build = (fun (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) -> (((v_buildWith false) program) printResult))

# 4737 "app/Vuna/Target/Native/Module.vuna"
let v_buildDumpLevel = (fun (level : Vuna_dIr_dPassTable.t_OptLevel) (program : Vuna_dIr_dModel.t_IrProgram) (name : string) -> (match (((((v_buildWithDump level) false) program) false) (B_dData_dMaybe.C_Maybe_Just (name))) with
  | C_NativeBuildResult_NativeBuildDump (dtb__1749) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1749))
  | C_NativeBuildResult_NativeBuildOutcome (dtb__1750) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 4734 "app/Vuna/Target/Native/Module.vuna"
let v_buildDump = (fun (program : Vuna_dIr_dModel.t_IrProgram) (name : string) -> (((v_buildDumpLevel Vuna_dIr_dPassTable.C_OptLevel_Opt2) program) name))

# 117 "app/Vuna/Target/Native/Module.vuna"
let v_fgDefs = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1751; f_FGen_fgPool = dtb__1752; f_FGen_fgFloats = dtb__1753; f_FGen_fgSlots = dtb__1754; f_FGen_fgSlotCls = dtb__1755; f_FGen_fgFams = dtb__1756; f_FGen_fgNextSlot = dtb__1757; f_FGen_fgNextLabel = dtb__1758; f_FGen_fgLams = dtb__1759; f_FGen_fgTailRoom = dtb__1760; f_FGen_fgModule = dtb__1761; f_FGen_fgOwner = dtb__1762; f_FGen_fgSelfLabel = dtb__1763; f_FGen_fgSelfLoop = dtb__1764; f_FGen_fgSelfParams = dtb__1765; f_FGen_fgSelfBinds = dtb__1766; f_FGen_fgRanges = dtb__1767; f_FGen_fgStatics = dtb__1768; f_FGen_fgKnown = dtb__1769; f_FGen_fgReenter = dtb__1770; f_FGen_fgDirtySlots = dtb__1771; f_FGen_fgFloatBinds = dtb__1772; f_FGen_fgFloatRegs = dtb__1773; f_FGen_fgFloatSlotRegs = dtb__1774; f_FGen_fgAllowDirty = dtb__1775; f_FGen_fgThreaded = dtb__1776; f_FGen_fgReads = dtb__1777 } -> dtb__1751
  | _ -> failwith "DT: impossible branch"
))

# 118 "app/Vuna/Target/Native/Module.vuna"
let v_fgPool = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1778; f_FGen_fgPool = dtb__1779; f_FGen_fgFloats = dtb__1780; f_FGen_fgSlots = dtb__1781; f_FGen_fgSlotCls = dtb__1782; f_FGen_fgFams = dtb__1783; f_FGen_fgNextSlot = dtb__1784; f_FGen_fgNextLabel = dtb__1785; f_FGen_fgLams = dtb__1786; f_FGen_fgTailRoom = dtb__1787; f_FGen_fgModule = dtb__1788; f_FGen_fgOwner = dtb__1789; f_FGen_fgSelfLabel = dtb__1790; f_FGen_fgSelfLoop = dtb__1791; f_FGen_fgSelfParams = dtb__1792; f_FGen_fgSelfBinds = dtb__1793; f_FGen_fgRanges = dtb__1794; f_FGen_fgStatics = dtb__1795; f_FGen_fgKnown = dtb__1796; f_FGen_fgReenter = dtb__1797; f_FGen_fgDirtySlots = dtb__1798; f_FGen_fgFloatBinds = dtb__1799; f_FGen_fgFloatRegs = dtb__1800; f_FGen_fgFloatSlotRegs = dtb__1801; f_FGen_fgAllowDirty = dtb__1802; f_FGen_fgThreaded = dtb__1803; f_FGen_fgReads = dtb__1804 } -> dtb__1779
  | _ -> failwith "DT: impossible branch"
))

# 120 "app/Vuna/Target/Native/Module.vuna"
let v_fgFloats = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1805; f_FGen_fgPool = dtb__1806; f_FGen_fgFloats = dtb__1807; f_FGen_fgSlots = dtb__1808; f_FGen_fgSlotCls = dtb__1809; f_FGen_fgFams = dtb__1810; f_FGen_fgNextSlot = dtb__1811; f_FGen_fgNextLabel = dtb__1812; f_FGen_fgLams = dtb__1813; f_FGen_fgTailRoom = dtb__1814; f_FGen_fgModule = dtb__1815; f_FGen_fgOwner = dtb__1816; f_FGen_fgSelfLabel = dtb__1817; f_FGen_fgSelfLoop = dtb__1818; f_FGen_fgSelfParams = dtb__1819; f_FGen_fgSelfBinds = dtb__1820; f_FGen_fgRanges = dtb__1821; f_FGen_fgStatics = dtb__1822; f_FGen_fgKnown = dtb__1823; f_FGen_fgReenter = dtb__1824; f_FGen_fgDirtySlots = dtb__1825; f_FGen_fgFloatBinds = dtb__1826; f_FGen_fgFloatRegs = dtb__1827; f_FGen_fgFloatSlotRegs = dtb__1828; f_FGen_fgAllowDirty = dtb__1829; f_FGen_fgThreaded = dtb__1830; f_FGen_fgReads = dtb__1831 } -> dtb__1807
  | _ -> failwith "DT: impossible branch"
))

# 121 "app/Vuna/Target/Native/Module.vuna"
let v_fgSlots = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1832; f_FGen_fgPool = dtb__1833; f_FGen_fgFloats = dtb__1834; f_FGen_fgSlots = dtb__1835; f_FGen_fgSlotCls = dtb__1836; f_FGen_fgFams = dtb__1837; f_FGen_fgNextSlot = dtb__1838; f_FGen_fgNextLabel = dtb__1839; f_FGen_fgLams = dtb__1840; f_FGen_fgTailRoom = dtb__1841; f_FGen_fgModule = dtb__1842; f_FGen_fgOwner = dtb__1843; f_FGen_fgSelfLabel = dtb__1844; f_FGen_fgSelfLoop = dtb__1845; f_FGen_fgSelfParams = dtb__1846; f_FGen_fgSelfBinds = dtb__1847; f_FGen_fgRanges = dtb__1848; f_FGen_fgStatics = dtb__1849; f_FGen_fgKnown = dtb__1850; f_FGen_fgReenter = dtb__1851; f_FGen_fgDirtySlots = dtb__1852; f_FGen_fgFloatBinds = dtb__1853; f_FGen_fgFloatRegs = dtb__1854; f_FGen_fgFloatSlotRegs = dtb__1855; f_FGen_fgAllowDirty = dtb__1856; f_FGen_fgThreaded = dtb__1857; f_FGen_fgReads = dtb__1858 } -> dtb__1835
  | _ -> failwith "DT: impossible branch"
))

# 124 "app/Vuna/Target/Native/Module.vuna"
let v_fgSlotCls = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1859; f_FGen_fgPool = dtb__1860; f_FGen_fgFloats = dtb__1861; f_FGen_fgSlots = dtb__1862; f_FGen_fgSlotCls = dtb__1863; f_FGen_fgFams = dtb__1864; f_FGen_fgNextSlot = dtb__1865; f_FGen_fgNextLabel = dtb__1866; f_FGen_fgLams = dtb__1867; f_FGen_fgTailRoom = dtb__1868; f_FGen_fgModule = dtb__1869; f_FGen_fgOwner = dtb__1870; f_FGen_fgSelfLabel = dtb__1871; f_FGen_fgSelfLoop = dtb__1872; f_FGen_fgSelfParams = dtb__1873; f_FGen_fgSelfBinds = dtb__1874; f_FGen_fgRanges = dtb__1875; f_FGen_fgStatics = dtb__1876; f_FGen_fgKnown = dtb__1877; f_FGen_fgReenter = dtb__1878; f_FGen_fgDirtySlots = dtb__1879; f_FGen_fgFloatBinds = dtb__1880; f_FGen_fgFloatRegs = dtb__1881; f_FGen_fgFloatSlotRegs = dtb__1882; f_FGen_fgAllowDirty = dtb__1883; f_FGen_fgThreaded = dtb__1884; f_FGen_fgReads = dtb__1885 } -> dtb__1863
  | _ -> failwith "DT: impossible branch"
))

# 125 "app/Vuna/Target/Native/Module.vuna"
let v_fgFams = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1886; f_FGen_fgPool = dtb__1887; f_FGen_fgFloats = dtb__1888; f_FGen_fgSlots = dtb__1889; f_FGen_fgSlotCls = dtb__1890; f_FGen_fgFams = dtb__1891; f_FGen_fgNextSlot = dtb__1892; f_FGen_fgNextLabel = dtb__1893; f_FGen_fgLams = dtb__1894; f_FGen_fgTailRoom = dtb__1895; f_FGen_fgModule = dtb__1896; f_FGen_fgOwner = dtb__1897; f_FGen_fgSelfLabel = dtb__1898; f_FGen_fgSelfLoop = dtb__1899; f_FGen_fgSelfParams = dtb__1900; f_FGen_fgSelfBinds = dtb__1901; f_FGen_fgRanges = dtb__1902; f_FGen_fgStatics = dtb__1903; f_FGen_fgKnown = dtb__1904; f_FGen_fgReenter = dtb__1905; f_FGen_fgDirtySlots = dtb__1906; f_FGen_fgFloatBinds = dtb__1907; f_FGen_fgFloatRegs = dtb__1908; f_FGen_fgFloatSlotRegs = dtb__1909; f_FGen_fgAllowDirty = dtb__1910; f_FGen_fgThreaded = dtb__1911; f_FGen_fgReads = dtb__1912 } -> dtb__1891
  | _ -> failwith "DT: impossible branch"
))

# 126 "app/Vuna/Target/Native/Module.vuna"
let v_fgNextSlot = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1913; f_FGen_fgPool = dtb__1914; f_FGen_fgFloats = dtb__1915; f_FGen_fgSlots = dtb__1916; f_FGen_fgSlotCls = dtb__1917; f_FGen_fgFams = dtb__1918; f_FGen_fgNextSlot = dtb__1919; f_FGen_fgNextLabel = dtb__1920; f_FGen_fgLams = dtb__1921; f_FGen_fgTailRoom = dtb__1922; f_FGen_fgModule = dtb__1923; f_FGen_fgOwner = dtb__1924; f_FGen_fgSelfLabel = dtb__1925; f_FGen_fgSelfLoop = dtb__1926; f_FGen_fgSelfParams = dtb__1927; f_FGen_fgSelfBinds = dtb__1928; f_FGen_fgRanges = dtb__1929; f_FGen_fgStatics = dtb__1930; f_FGen_fgKnown = dtb__1931; f_FGen_fgReenter = dtb__1932; f_FGen_fgDirtySlots = dtb__1933; f_FGen_fgFloatBinds = dtb__1934; f_FGen_fgFloatRegs = dtb__1935; f_FGen_fgFloatSlotRegs = dtb__1936; f_FGen_fgAllowDirty = dtb__1937; f_FGen_fgThreaded = dtb__1938; f_FGen_fgReads = dtb__1939 } -> dtb__1919
  | _ -> failwith "DT: impossible branch"
))

# 127 "app/Vuna/Target/Native/Module.vuna"
let v_fgNextLabel = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1940; f_FGen_fgPool = dtb__1941; f_FGen_fgFloats = dtb__1942; f_FGen_fgSlots = dtb__1943; f_FGen_fgSlotCls = dtb__1944; f_FGen_fgFams = dtb__1945; f_FGen_fgNextSlot = dtb__1946; f_FGen_fgNextLabel = dtb__1947; f_FGen_fgLams = dtb__1948; f_FGen_fgTailRoom = dtb__1949; f_FGen_fgModule = dtb__1950; f_FGen_fgOwner = dtb__1951; f_FGen_fgSelfLabel = dtb__1952; f_FGen_fgSelfLoop = dtb__1953; f_FGen_fgSelfParams = dtb__1954; f_FGen_fgSelfBinds = dtb__1955; f_FGen_fgRanges = dtb__1956; f_FGen_fgStatics = dtb__1957; f_FGen_fgKnown = dtb__1958; f_FGen_fgReenter = dtb__1959; f_FGen_fgDirtySlots = dtb__1960; f_FGen_fgFloatBinds = dtb__1961; f_FGen_fgFloatRegs = dtb__1962; f_FGen_fgFloatSlotRegs = dtb__1963; f_FGen_fgAllowDirty = dtb__1964; f_FGen_fgThreaded = dtb__1965; f_FGen_fgReads = dtb__1966 } -> dtb__1947
  | _ -> failwith "DT: impossible branch"
))

# 129 "app/Vuna/Target/Native/Module.vuna"
let v_fgLams = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1967; f_FGen_fgPool = dtb__1968; f_FGen_fgFloats = dtb__1969; f_FGen_fgSlots = dtb__1970; f_FGen_fgSlotCls = dtb__1971; f_FGen_fgFams = dtb__1972; f_FGen_fgNextSlot = dtb__1973; f_FGen_fgNextLabel = dtb__1974; f_FGen_fgLams = dtb__1975; f_FGen_fgTailRoom = dtb__1976; f_FGen_fgModule = dtb__1977; f_FGen_fgOwner = dtb__1978; f_FGen_fgSelfLabel = dtb__1979; f_FGen_fgSelfLoop = dtb__1980; f_FGen_fgSelfParams = dtb__1981; f_FGen_fgSelfBinds = dtb__1982; f_FGen_fgRanges = dtb__1983; f_FGen_fgStatics = dtb__1984; f_FGen_fgKnown = dtb__1985; f_FGen_fgReenter = dtb__1986; f_FGen_fgDirtySlots = dtb__1987; f_FGen_fgFloatBinds = dtb__1988; f_FGen_fgFloatRegs = dtb__1989; f_FGen_fgFloatSlotRegs = dtb__1990; f_FGen_fgAllowDirty = dtb__1991; f_FGen_fgThreaded = dtb__1992; f_FGen_fgReads = dtb__1993 } -> dtb__1975
  | _ -> failwith "DT: impossible branch"
))

# 132 "app/Vuna/Target/Native/Module.vuna"
let v_fgTailRoom = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1994; f_FGen_fgPool = dtb__1995; f_FGen_fgFloats = dtb__1996; f_FGen_fgSlots = dtb__1997; f_FGen_fgSlotCls = dtb__1998; f_FGen_fgFams = dtb__1999; f_FGen_fgNextSlot = dtb__2000; f_FGen_fgNextLabel = dtb__2001; f_FGen_fgLams = dtb__2002; f_FGen_fgTailRoom = dtb__2003; f_FGen_fgModule = dtb__2004; f_FGen_fgOwner = dtb__2005; f_FGen_fgSelfLabel = dtb__2006; f_FGen_fgSelfLoop = dtb__2007; f_FGen_fgSelfParams = dtb__2008; f_FGen_fgSelfBinds = dtb__2009; f_FGen_fgRanges = dtb__2010; f_FGen_fgStatics = dtb__2011; f_FGen_fgKnown = dtb__2012; f_FGen_fgReenter = dtb__2013; f_FGen_fgDirtySlots = dtb__2014; f_FGen_fgFloatBinds = dtb__2015; f_FGen_fgFloatRegs = dtb__2016; f_FGen_fgFloatSlotRegs = dtb__2017; f_FGen_fgAllowDirty = dtb__2018; f_FGen_fgThreaded = dtb__2019; f_FGen_fgReads = dtb__2020 } -> dtb__2003
  | _ -> failwith "DT: impossible branch"
))

# 134 "app/Vuna/Target/Native/Module.vuna"
let v_fgModule = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2021; f_FGen_fgPool = dtb__2022; f_FGen_fgFloats = dtb__2023; f_FGen_fgSlots = dtb__2024; f_FGen_fgSlotCls = dtb__2025; f_FGen_fgFams = dtb__2026; f_FGen_fgNextSlot = dtb__2027; f_FGen_fgNextLabel = dtb__2028; f_FGen_fgLams = dtb__2029; f_FGen_fgTailRoom = dtb__2030; f_FGen_fgModule = dtb__2031; f_FGen_fgOwner = dtb__2032; f_FGen_fgSelfLabel = dtb__2033; f_FGen_fgSelfLoop = dtb__2034; f_FGen_fgSelfParams = dtb__2035; f_FGen_fgSelfBinds = dtb__2036; f_FGen_fgRanges = dtb__2037; f_FGen_fgStatics = dtb__2038; f_FGen_fgKnown = dtb__2039; f_FGen_fgReenter = dtb__2040; f_FGen_fgDirtySlots = dtb__2041; f_FGen_fgFloatBinds = dtb__2042; f_FGen_fgFloatRegs = dtb__2043; f_FGen_fgFloatSlotRegs = dtb__2044; f_FGen_fgAllowDirty = dtb__2045; f_FGen_fgThreaded = dtb__2046; f_FGen_fgReads = dtb__2047 } -> dtb__2031
  | _ -> failwith "DT: impossible branch"
))

# 136 "app/Vuna/Target/Native/Module.vuna"
let v_fgOwner = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2048; f_FGen_fgPool = dtb__2049; f_FGen_fgFloats = dtb__2050; f_FGen_fgSlots = dtb__2051; f_FGen_fgSlotCls = dtb__2052; f_FGen_fgFams = dtb__2053; f_FGen_fgNextSlot = dtb__2054; f_FGen_fgNextLabel = dtb__2055; f_FGen_fgLams = dtb__2056; f_FGen_fgTailRoom = dtb__2057; f_FGen_fgModule = dtb__2058; f_FGen_fgOwner = dtb__2059; f_FGen_fgSelfLabel = dtb__2060; f_FGen_fgSelfLoop = dtb__2061; f_FGen_fgSelfParams = dtb__2062; f_FGen_fgSelfBinds = dtb__2063; f_FGen_fgRanges = dtb__2064; f_FGen_fgStatics = dtb__2065; f_FGen_fgKnown = dtb__2066; f_FGen_fgReenter = dtb__2067; f_FGen_fgDirtySlots = dtb__2068; f_FGen_fgFloatBinds = dtb__2069; f_FGen_fgFloatRegs = dtb__2070; f_FGen_fgFloatSlotRegs = dtb__2071; f_FGen_fgAllowDirty = dtb__2072; f_FGen_fgThreaded = dtb__2073; f_FGen_fgReads = dtb__2074 } -> dtb__2059
  | _ -> failwith "DT: impossible branch"
))

# 138 "app/Vuna/Target/Native/Module.vuna"
let v_fgSelfLabel = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2075; f_FGen_fgPool = dtb__2076; f_FGen_fgFloats = dtb__2077; f_FGen_fgSlots = dtb__2078; f_FGen_fgSlotCls = dtb__2079; f_FGen_fgFams = dtb__2080; f_FGen_fgNextSlot = dtb__2081; f_FGen_fgNextLabel = dtb__2082; f_FGen_fgLams = dtb__2083; f_FGen_fgTailRoom = dtb__2084; f_FGen_fgModule = dtb__2085; f_FGen_fgOwner = dtb__2086; f_FGen_fgSelfLabel = dtb__2087; f_FGen_fgSelfLoop = dtb__2088; f_FGen_fgSelfParams = dtb__2089; f_FGen_fgSelfBinds = dtb__2090; f_FGen_fgRanges = dtb__2091; f_FGen_fgStatics = dtb__2092; f_FGen_fgKnown = dtb__2093; f_FGen_fgReenter = dtb__2094; f_FGen_fgDirtySlots = dtb__2095; f_FGen_fgFloatBinds = dtb__2096; f_FGen_fgFloatRegs = dtb__2097; f_FGen_fgFloatSlotRegs = dtb__2098; f_FGen_fgAllowDirty = dtb__2099; f_FGen_fgThreaded = dtb__2100; f_FGen_fgReads = dtb__2101 } -> dtb__2087
  | _ -> failwith "DT: impossible branch"
))

# 140 "app/Vuna/Target/Native/Module.vuna"
let v_fgSelfLoop = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2102; f_FGen_fgPool = dtb__2103; f_FGen_fgFloats = dtb__2104; f_FGen_fgSlots = dtb__2105; f_FGen_fgSlotCls = dtb__2106; f_FGen_fgFams = dtb__2107; f_FGen_fgNextSlot = dtb__2108; f_FGen_fgNextLabel = dtb__2109; f_FGen_fgLams = dtb__2110; f_FGen_fgTailRoom = dtb__2111; f_FGen_fgModule = dtb__2112; f_FGen_fgOwner = dtb__2113; f_FGen_fgSelfLabel = dtb__2114; f_FGen_fgSelfLoop = dtb__2115; f_FGen_fgSelfParams = dtb__2116; f_FGen_fgSelfBinds = dtb__2117; f_FGen_fgRanges = dtb__2118; f_FGen_fgStatics = dtb__2119; f_FGen_fgKnown = dtb__2120; f_FGen_fgReenter = dtb__2121; f_FGen_fgDirtySlots = dtb__2122; f_FGen_fgFloatBinds = dtb__2123; f_FGen_fgFloatRegs = dtb__2124; f_FGen_fgFloatSlotRegs = dtb__2125; f_FGen_fgAllowDirty = dtb__2126; f_FGen_fgThreaded = dtb__2127; f_FGen_fgReads = dtb__2128 } -> dtb__2115
  | _ -> failwith "DT: impossible branch"
))

# 142 "app/Vuna/Target/Native/Module.vuna"
let v_fgSelfParams = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2129; f_FGen_fgPool = dtb__2130; f_FGen_fgFloats = dtb__2131; f_FGen_fgSlots = dtb__2132; f_FGen_fgSlotCls = dtb__2133; f_FGen_fgFams = dtb__2134; f_FGen_fgNextSlot = dtb__2135; f_FGen_fgNextLabel = dtb__2136; f_FGen_fgLams = dtb__2137; f_FGen_fgTailRoom = dtb__2138; f_FGen_fgModule = dtb__2139; f_FGen_fgOwner = dtb__2140; f_FGen_fgSelfLabel = dtb__2141; f_FGen_fgSelfLoop = dtb__2142; f_FGen_fgSelfParams = dtb__2143; f_FGen_fgSelfBinds = dtb__2144; f_FGen_fgRanges = dtb__2145; f_FGen_fgStatics = dtb__2146; f_FGen_fgKnown = dtb__2147; f_FGen_fgReenter = dtb__2148; f_FGen_fgDirtySlots = dtb__2149; f_FGen_fgFloatBinds = dtb__2150; f_FGen_fgFloatRegs = dtb__2151; f_FGen_fgFloatSlotRegs = dtb__2152; f_FGen_fgAllowDirty = dtb__2153; f_FGen_fgThreaded = dtb__2154; f_FGen_fgReads = dtb__2155 } -> dtb__2143
  | _ -> failwith "DT: impossible branch"
))

# 144 "app/Vuna/Target/Native/Module.vuna"
let v_fgSelfBinds = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2156; f_FGen_fgPool = dtb__2157; f_FGen_fgFloats = dtb__2158; f_FGen_fgSlots = dtb__2159; f_FGen_fgSlotCls = dtb__2160; f_FGen_fgFams = dtb__2161; f_FGen_fgNextSlot = dtb__2162; f_FGen_fgNextLabel = dtb__2163; f_FGen_fgLams = dtb__2164; f_FGen_fgTailRoom = dtb__2165; f_FGen_fgModule = dtb__2166; f_FGen_fgOwner = dtb__2167; f_FGen_fgSelfLabel = dtb__2168; f_FGen_fgSelfLoop = dtb__2169; f_FGen_fgSelfParams = dtb__2170; f_FGen_fgSelfBinds = dtb__2171; f_FGen_fgRanges = dtb__2172; f_FGen_fgStatics = dtb__2173; f_FGen_fgKnown = dtb__2174; f_FGen_fgReenter = dtb__2175; f_FGen_fgDirtySlots = dtb__2176; f_FGen_fgFloatBinds = dtb__2177; f_FGen_fgFloatRegs = dtb__2178; f_FGen_fgFloatSlotRegs = dtb__2179; f_FGen_fgAllowDirty = dtb__2180; f_FGen_fgThreaded = dtb__2181; f_FGen_fgReads = dtb__2182 } -> dtb__2171
  | _ -> failwith "DT: impossible branch"
))

# 146 "app/Vuna/Target/Native/Module.vuna"
let v_fgRanges = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2183; f_FGen_fgPool = dtb__2184; f_FGen_fgFloats = dtb__2185; f_FGen_fgSlots = dtb__2186; f_FGen_fgSlotCls = dtb__2187; f_FGen_fgFams = dtb__2188; f_FGen_fgNextSlot = dtb__2189; f_FGen_fgNextLabel = dtb__2190; f_FGen_fgLams = dtb__2191; f_FGen_fgTailRoom = dtb__2192; f_FGen_fgModule = dtb__2193; f_FGen_fgOwner = dtb__2194; f_FGen_fgSelfLabel = dtb__2195; f_FGen_fgSelfLoop = dtb__2196; f_FGen_fgSelfParams = dtb__2197; f_FGen_fgSelfBinds = dtb__2198; f_FGen_fgRanges = dtb__2199; f_FGen_fgStatics = dtb__2200; f_FGen_fgKnown = dtb__2201; f_FGen_fgReenter = dtb__2202; f_FGen_fgDirtySlots = dtb__2203; f_FGen_fgFloatBinds = dtb__2204; f_FGen_fgFloatRegs = dtb__2205; f_FGen_fgFloatSlotRegs = dtb__2206; f_FGen_fgAllowDirty = dtb__2207; f_FGen_fgThreaded = dtb__2208; f_FGen_fgReads = dtb__2209 } -> dtb__2199
  | _ -> failwith "DT: impossible branch"
))

# 148 "app/Vuna/Target/Native/Module.vuna"
let v_fgStatics = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2210; f_FGen_fgPool = dtb__2211; f_FGen_fgFloats = dtb__2212; f_FGen_fgSlots = dtb__2213; f_FGen_fgSlotCls = dtb__2214; f_FGen_fgFams = dtb__2215; f_FGen_fgNextSlot = dtb__2216; f_FGen_fgNextLabel = dtb__2217; f_FGen_fgLams = dtb__2218; f_FGen_fgTailRoom = dtb__2219; f_FGen_fgModule = dtb__2220; f_FGen_fgOwner = dtb__2221; f_FGen_fgSelfLabel = dtb__2222; f_FGen_fgSelfLoop = dtb__2223; f_FGen_fgSelfParams = dtb__2224; f_FGen_fgSelfBinds = dtb__2225; f_FGen_fgRanges = dtb__2226; f_FGen_fgStatics = dtb__2227; f_FGen_fgKnown = dtb__2228; f_FGen_fgReenter = dtb__2229; f_FGen_fgDirtySlots = dtb__2230; f_FGen_fgFloatBinds = dtb__2231; f_FGen_fgFloatRegs = dtb__2232; f_FGen_fgFloatSlotRegs = dtb__2233; f_FGen_fgAllowDirty = dtb__2234; f_FGen_fgThreaded = dtb__2235; f_FGen_fgReads = dtb__2236 } -> dtb__2227
  | _ -> failwith "DT: impossible branch"
))

# 151 "app/Vuna/Target/Native/Module.vuna"
let v_fgKnown = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2237; f_FGen_fgPool = dtb__2238; f_FGen_fgFloats = dtb__2239; f_FGen_fgSlots = dtb__2240; f_FGen_fgSlotCls = dtb__2241; f_FGen_fgFams = dtb__2242; f_FGen_fgNextSlot = dtb__2243; f_FGen_fgNextLabel = dtb__2244; f_FGen_fgLams = dtb__2245; f_FGen_fgTailRoom = dtb__2246; f_FGen_fgModule = dtb__2247; f_FGen_fgOwner = dtb__2248; f_FGen_fgSelfLabel = dtb__2249; f_FGen_fgSelfLoop = dtb__2250; f_FGen_fgSelfParams = dtb__2251; f_FGen_fgSelfBinds = dtb__2252; f_FGen_fgRanges = dtb__2253; f_FGen_fgStatics = dtb__2254; f_FGen_fgKnown = dtb__2255; f_FGen_fgReenter = dtb__2256; f_FGen_fgDirtySlots = dtb__2257; f_FGen_fgFloatBinds = dtb__2258; f_FGen_fgFloatRegs = dtb__2259; f_FGen_fgFloatSlotRegs = dtb__2260; f_FGen_fgAllowDirty = dtb__2261; f_FGen_fgThreaded = dtb__2262; f_FGen_fgReads = dtb__2263 } -> dtb__2255
  | _ -> failwith "DT: impossible branch"
))

# 153 "app/Vuna/Target/Native/Module.vuna"
let v_fgReenter = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2264; f_FGen_fgPool = dtb__2265; f_FGen_fgFloats = dtb__2266; f_FGen_fgSlots = dtb__2267; f_FGen_fgSlotCls = dtb__2268; f_FGen_fgFams = dtb__2269; f_FGen_fgNextSlot = dtb__2270; f_FGen_fgNextLabel = dtb__2271; f_FGen_fgLams = dtb__2272; f_FGen_fgTailRoom = dtb__2273; f_FGen_fgModule = dtb__2274; f_FGen_fgOwner = dtb__2275; f_FGen_fgSelfLabel = dtb__2276; f_FGen_fgSelfLoop = dtb__2277; f_FGen_fgSelfParams = dtb__2278; f_FGen_fgSelfBinds = dtb__2279; f_FGen_fgRanges = dtb__2280; f_FGen_fgStatics = dtb__2281; f_FGen_fgKnown = dtb__2282; f_FGen_fgReenter = dtb__2283; f_FGen_fgDirtySlots = dtb__2284; f_FGen_fgFloatBinds = dtb__2285; f_FGen_fgFloatRegs = dtb__2286; f_FGen_fgFloatSlotRegs = dtb__2287; f_FGen_fgAllowDirty = dtb__2288; f_FGen_fgThreaded = dtb__2289; f_FGen_fgReads = dtb__2290 } -> dtb__2283
  | _ -> failwith "DT: impossible branch"
))

# 155 "app/Vuna/Target/Native/Module.vuna"
let v_fgDirtySlots = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2291; f_FGen_fgPool = dtb__2292; f_FGen_fgFloats = dtb__2293; f_FGen_fgSlots = dtb__2294; f_FGen_fgSlotCls = dtb__2295; f_FGen_fgFams = dtb__2296; f_FGen_fgNextSlot = dtb__2297; f_FGen_fgNextLabel = dtb__2298; f_FGen_fgLams = dtb__2299; f_FGen_fgTailRoom = dtb__2300; f_FGen_fgModule = dtb__2301; f_FGen_fgOwner = dtb__2302; f_FGen_fgSelfLabel = dtb__2303; f_FGen_fgSelfLoop = dtb__2304; f_FGen_fgSelfParams = dtb__2305; f_FGen_fgSelfBinds = dtb__2306; f_FGen_fgRanges = dtb__2307; f_FGen_fgStatics = dtb__2308; f_FGen_fgKnown = dtb__2309; f_FGen_fgReenter = dtb__2310; f_FGen_fgDirtySlots = dtb__2311; f_FGen_fgFloatBinds = dtb__2312; f_FGen_fgFloatRegs = dtb__2313; f_FGen_fgFloatSlotRegs = dtb__2314; f_FGen_fgAllowDirty = dtb__2315; f_FGen_fgThreaded = dtb__2316; f_FGen_fgReads = dtb__2317 } -> dtb__2311
  | _ -> failwith "DT: impossible branch"
))

# 158 "app/Vuna/Target/Native/Module.vuna"
let v_fgFloatBinds = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2318; f_FGen_fgPool = dtb__2319; f_FGen_fgFloats = dtb__2320; f_FGen_fgSlots = dtb__2321; f_FGen_fgSlotCls = dtb__2322; f_FGen_fgFams = dtb__2323; f_FGen_fgNextSlot = dtb__2324; f_FGen_fgNextLabel = dtb__2325; f_FGen_fgLams = dtb__2326; f_FGen_fgTailRoom = dtb__2327; f_FGen_fgModule = dtb__2328; f_FGen_fgOwner = dtb__2329; f_FGen_fgSelfLabel = dtb__2330; f_FGen_fgSelfLoop = dtb__2331; f_FGen_fgSelfParams = dtb__2332; f_FGen_fgSelfBinds = dtb__2333; f_FGen_fgRanges = dtb__2334; f_FGen_fgStatics = dtb__2335; f_FGen_fgKnown = dtb__2336; f_FGen_fgReenter = dtb__2337; f_FGen_fgDirtySlots = dtb__2338; f_FGen_fgFloatBinds = dtb__2339; f_FGen_fgFloatRegs = dtb__2340; f_FGen_fgFloatSlotRegs = dtb__2341; f_FGen_fgAllowDirty = dtb__2342; f_FGen_fgThreaded = dtb__2343; f_FGen_fgReads = dtb__2344 } -> dtb__2339
  | _ -> failwith "DT: impossible branch"
))

# 161 "app/Vuna/Target/Native/Module.vuna"
let v_fgFloatRegs = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2345; f_FGen_fgPool = dtb__2346; f_FGen_fgFloats = dtb__2347; f_FGen_fgSlots = dtb__2348; f_FGen_fgSlotCls = dtb__2349; f_FGen_fgFams = dtb__2350; f_FGen_fgNextSlot = dtb__2351; f_FGen_fgNextLabel = dtb__2352; f_FGen_fgLams = dtb__2353; f_FGen_fgTailRoom = dtb__2354; f_FGen_fgModule = dtb__2355; f_FGen_fgOwner = dtb__2356; f_FGen_fgSelfLabel = dtb__2357; f_FGen_fgSelfLoop = dtb__2358; f_FGen_fgSelfParams = dtb__2359; f_FGen_fgSelfBinds = dtb__2360; f_FGen_fgRanges = dtb__2361; f_FGen_fgStatics = dtb__2362; f_FGen_fgKnown = dtb__2363; f_FGen_fgReenter = dtb__2364; f_FGen_fgDirtySlots = dtb__2365; f_FGen_fgFloatBinds = dtb__2366; f_FGen_fgFloatRegs = dtb__2367; f_FGen_fgFloatSlotRegs = dtb__2368; f_FGen_fgAllowDirty = dtb__2369; f_FGen_fgThreaded = dtb__2370; f_FGen_fgReads = dtb__2371 } -> dtb__2367
  | _ -> failwith "DT: impossible branch"
))

# 163 "app/Vuna/Target/Native/Module.vuna"
let v_fgFloatSlotRegs = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2372; f_FGen_fgPool = dtb__2373; f_FGen_fgFloats = dtb__2374; f_FGen_fgSlots = dtb__2375; f_FGen_fgSlotCls = dtb__2376; f_FGen_fgFams = dtb__2377; f_FGen_fgNextSlot = dtb__2378; f_FGen_fgNextLabel = dtb__2379; f_FGen_fgLams = dtb__2380; f_FGen_fgTailRoom = dtb__2381; f_FGen_fgModule = dtb__2382; f_FGen_fgOwner = dtb__2383; f_FGen_fgSelfLabel = dtb__2384; f_FGen_fgSelfLoop = dtb__2385; f_FGen_fgSelfParams = dtb__2386; f_FGen_fgSelfBinds = dtb__2387; f_FGen_fgRanges = dtb__2388; f_FGen_fgStatics = dtb__2389; f_FGen_fgKnown = dtb__2390; f_FGen_fgReenter = dtb__2391; f_FGen_fgDirtySlots = dtb__2392; f_FGen_fgFloatBinds = dtb__2393; f_FGen_fgFloatRegs = dtb__2394; f_FGen_fgFloatSlotRegs = dtb__2395; f_FGen_fgAllowDirty = dtb__2396; f_FGen_fgThreaded = dtb__2397; f_FGen_fgReads = dtb__2398 } -> dtb__2395
  | _ -> failwith "DT: impossible branch"
))

# 165 "app/Vuna/Target/Native/Module.vuna"
let v_fgAllowDirty = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2399; f_FGen_fgPool = dtb__2400; f_FGen_fgFloats = dtb__2401; f_FGen_fgSlots = dtb__2402; f_FGen_fgSlotCls = dtb__2403; f_FGen_fgFams = dtb__2404; f_FGen_fgNextSlot = dtb__2405; f_FGen_fgNextLabel = dtb__2406; f_FGen_fgLams = dtb__2407; f_FGen_fgTailRoom = dtb__2408; f_FGen_fgModule = dtb__2409; f_FGen_fgOwner = dtb__2410; f_FGen_fgSelfLabel = dtb__2411; f_FGen_fgSelfLoop = dtb__2412; f_FGen_fgSelfParams = dtb__2413; f_FGen_fgSelfBinds = dtb__2414; f_FGen_fgRanges = dtb__2415; f_FGen_fgStatics = dtb__2416; f_FGen_fgKnown = dtb__2417; f_FGen_fgReenter = dtb__2418; f_FGen_fgDirtySlots = dtb__2419; f_FGen_fgFloatBinds = dtb__2420; f_FGen_fgFloatRegs = dtb__2421; f_FGen_fgFloatSlotRegs = dtb__2422; f_FGen_fgAllowDirty = dtb__2423; f_FGen_fgThreaded = dtb__2424; f_FGen_fgReads = dtb__2425 } -> dtb__2423
  | _ -> failwith "DT: impossible branch"
))

# 167 "app/Vuna/Target/Native/Module.vuna"
let v_fgThreaded = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2426; f_FGen_fgPool = dtb__2427; f_FGen_fgFloats = dtb__2428; f_FGen_fgSlots = dtb__2429; f_FGen_fgSlotCls = dtb__2430; f_FGen_fgFams = dtb__2431; f_FGen_fgNextSlot = dtb__2432; f_FGen_fgNextLabel = dtb__2433; f_FGen_fgLams = dtb__2434; f_FGen_fgTailRoom = dtb__2435; f_FGen_fgModule = dtb__2436; f_FGen_fgOwner = dtb__2437; f_FGen_fgSelfLabel = dtb__2438; f_FGen_fgSelfLoop = dtb__2439; f_FGen_fgSelfParams = dtb__2440; f_FGen_fgSelfBinds = dtb__2441; f_FGen_fgRanges = dtb__2442; f_FGen_fgStatics = dtb__2443; f_FGen_fgKnown = dtb__2444; f_FGen_fgReenter = dtb__2445; f_FGen_fgDirtySlots = dtb__2446; f_FGen_fgFloatBinds = dtb__2447; f_FGen_fgFloatRegs = dtb__2448; f_FGen_fgFloatSlotRegs = dtb__2449; f_FGen_fgAllowDirty = dtb__2450; f_FGen_fgThreaded = dtb__2451; f_FGen_fgReads = dtb__2452 } -> dtb__2451
  | _ -> failwith "DT: impossible branch"
))

# 170 "app/Vuna/Target/Native/Module.vuna"
let v_fgReads = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2453; f_FGen_fgPool = dtb__2454; f_FGen_fgFloats = dtb__2455; f_FGen_fgSlots = dtb__2456; f_FGen_fgSlotCls = dtb__2457; f_FGen_fgFams = dtb__2458; f_FGen_fgNextSlot = dtb__2459; f_FGen_fgNextLabel = dtb__2460; f_FGen_fgLams = dtb__2461; f_FGen_fgTailRoom = dtb__2462; f_FGen_fgModule = dtb__2463; f_FGen_fgOwner = dtb__2464; f_FGen_fgSelfLabel = dtb__2465; f_FGen_fgSelfLoop = dtb__2466; f_FGen_fgSelfParams = dtb__2467; f_FGen_fgSelfBinds = dtb__2468; f_FGen_fgRanges = dtb__2469; f_FGen_fgStatics = dtb__2470; f_FGen_fgKnown = dtb__2471; f_FGen_fgReenter = dtb__2472; f_FGen_fgDirtySlots = dtb__2473; f_FGen_fgFloatBinds = dtb__2474; f_FGen_fgFloatRegs = dtb__2475; f_FGen_fgFloatSlotRegs = dtb__2476; f_FGen_fgAllowDirty = dtb__2477; f_FGen_fgThreaded = dtb__2478; f_FGen_fgReads = dtb__2479 } -> dtb__2479
  | _ -> failwith "DT: impossible branch"
))

# 795 "app/Vuna/Target/Native/Module.vuna"
let v_saInstrs = (fun (p : t_SelfArgs) -> (match p with
  | { f_SelfArgs_saInstrs = dtb__2480; f_SelfArgs_saState = dtb__2481; f_SelfArgs_saPending = dtb__2482 } -> dtb__2480
  | _ -> failwith "DT: impossible branch"
))

# 796 "app/Vuna/Target/Native/Module.vuna"
let v_saState = (fun (p : t_SelfArgs) -> (match p with
  | { f_SelfArgs_saInstrs = dtb__2483; f_SelfArgs_saState = dtb__2484; f_SelfArgs_saPending = dtb__2485 } -> dtb__2484
  | _ -> failwith "DT: impossible branch"
))

# 797 "app/Vuna/Target/Native/Module.vuna"
let v_saPending = (fun (p : t_SelfArgs) -> (match p with
  | { f_SelfArgs_saInstrs = dtb__2486; f_SelfArgs_saState = dtb__2487; f_SelfArgs_saPending = dtb__2488 } -> dtb__2488
  | _ -> failwith "DT: impossible branch"
))

# 2773 "app/Vuna/Target/Native/Module.vuna"
let v_swScrut = (fun (p : t_SwitchPlan) -> (match p with
  | { f_SwitchPlan_swScrut = dtb__2489; f_SwitchPlan_swAlts = dtb__2490; f_SwitchPlan_swFallback = dtb__2491 } -> dtb__2489
  | _ -> failwith "DT: impossible branch"
))

# 2774 "app/Vuna/Target/Native/Module.vuna"
let v_swAlts = (fun (p : t_SwitchPlan) -> (match p with
  | { f_SwitchPlan_swScrut = dtb__2492; f_SwitchPlan_swAlts = dtb__2493; f_SwitchPlan_swFallback = dtb__2494 } -> dtb__2493
  | _ -> failwith "DT: impossible branch"
))

# 2775 "app/Vuna/Target/Native/Module.vuna"
let v_swFallback = (fun (p : t_SwitchPlan) -> (match p with
  | { f_SwitchPlan_swScrut = dtb__2495; f_SwitchPlan_swAlts = dtb__2496; f_SwitchPlan_swFallback = dtb__2497 } -> dtb__2497
  | _ -> failwith "DT: impossible branch"
))

# 3702 "app/Vuna/Target/Native/Module.vuna"
let v_lrCond = (fun (p : t_LoopRot) -> (match p with
  | { f_LoopRot_lrCond = dtb__2498; f_LoopRot_lrBody = dtb__2499; f_LoopRot_lrExit = dtb__2500; f_LoopRot_lrBodyIsElse = dtb__2501 } -> dtb__2498
  | _ -> failwith "DT: impossible branch"
))

# 3703 "app/Vuna/Target/Native/Module.vuna"
let v_lrBody = (fun (p : t_LoopRot) -> (match p with
  | { f_LoopRot_lrCond = dtb__2502; f_LoopRot_lrBody = dtb__2503; f_LoopRot_lrExit = dtb__2504; f_LoopRot_lrBodyIsElse = dtb__2505 } -> dtb__2503
  | _ -> failwith "DT: impossible branch"
))

# 3704 "app/Vuna/Target/Native/Module.vuna"
let v_lrExit = (fun (p : t_LoopRot) -> (match p with
  | { f_LoopRot_lrCond = dtb__2506; f_LoopRot_lrBody = dtb__2507; f_LoopRot_lrExit = dtb__2508; f_LoopRot_lrBodyIsElse = dtb__2509 } -> dtb__2508
  | _ -> failwith "DT: impossible branch"
))

# 3705 "app/Vuna/Target/Native/Module.vuna"
let v_lrBodyIsElse = (fun (p : t_LoopRot) -> (match p with
  | { f_LoopRot_lrCond = dtb__2510; f_LoopRot_lrBody = dtb__2511; f_LoopRot_lrExit = dtb__2512; f_LoopRot_lrBodyIsElse = dtb__2513 } -> dtb__2513
  | _ -> failwith "DT: impossible branch"
))

# 4077 "app/Vuna/Target/Native/Module.vuna"
let v_inHeap = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2514; f_InitNeeds_inStack = dtb__2515; f_InitNeeds_inCpus = dtb__2516; f_InitNeeds_inThreads = dtb__2517; f_InitNeeds_inScratch = dtb__2518; f_InitNeeds_inClock = dtb__2519 } -> dtb__2514
  | _ -> failwith "DT: impossible branch"
))

# 4078 "app/Vuna/Target/Native/Module.vuna"
let v_inStack = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2520; f_InitNeeds_inStack = dtb__2521; f_InitNeeds_inCpus = dtb__2522; f_InitNeeds_inThreads = dtb__2523; f_InitNeeds_inScratch = dtb__2524; f_InitNeeds_inClock = dtb__2525 } -> dtb__2521
  | _ -> failwith "DT: impossible branch"
))

# 4079 "app/Vuna/Target/Native/Module.vuna"
let v_inCpus = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2526; f_InitNeeds_inStack = dtb__2527; f_InitNeeds_inCpus = dtb__2528; f_InitNeeds_inThreads = dtb__2529; f_InitNeeds_inScratch = dtb__2530; f_InitNeeds_inClock = dtb__2531 } -> dtb__2528
  | _ -> failwith "DT: impossible branch"
))

# 4080 "app/Vuna/Target/Native/Module.vuna"
let v_inThreads = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2532; f_InitNeeds_inStack = dtb__2533; f_InitNeeds_inCpus = dtb__2534; f_InitNeeds_inThreads = dtb__2535; f_InitNeeds_inScratch = dtb__2536; f_InitNeeds_inClock = dtb__2537 } -> dtb__2535
  | _ -> failwith "DT: impossible branch"
))

# 4081 "app/Vuna/Target/Native/Module.vuna"
let v_inScratch = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2538; f_InitNeeds_inStack = dtb__2539; f_InitNeeds_inCpus = dtb__2540; f_InitNeeds_inThreads = dtb__2541; f_InitNeeds_inScratch = dtb__2542; f_InitNeeds_inClock = dtb__2543 } -> dtb__2542
  | _ -> failwith "DT: impossible branch"
))

# 4082 "app/Vuna/Target/Native/Module.vuna"
let v_inClock = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2544; f_InitNeeds_inStack = dtb__2545; f_InitNeeds_inCpus = dtb__2546; f_InitNeeds_inThreads = dtb__2547; f_InitNeeds_inScratch = dtb__2548; f_InitNeeds_inClock = dtb__2549 } -> dtb__2549
  | _ -> failwith "DT: impossible branch"
))

# 4426 "app/Vuna/Target/Native/Module.vuna"
let v_nlNilTag = (fun (p : t_NListDesc) -> (match p with
  | { f_NListDesc_nlNilTag = dtb__2550; f_NListDesc_nlConsTag = dtb__2551; f_NListDesc_nlConsFields = dtb__2552; f_NListDesc_nlMaxArity = dtb__2553 } -> dtb__2550
  | _ -> failwith "DT: impossible branch"
))

# 4427 "app/Vuna/Target/Native/Module.vuna"
let v_nlConsTag = (fun (p : t_NListDesc) -> (match p with
  | { f_NListDesc_nlNilTag = dtb__2554; f_NListDesc_nlConsTag = dtb__2555; f_NListDesc_nlConsFields = dtb__2556; f_NListDesc_nlMaxArity = dtb__2557 } -> dtb__2555
  | _ -> failwith "DT: impossible branch"
))

# 4428 "app/Vuna/Target/Native/Module.vuna"
let v_nlConsFields = (fun (p : t_NListDesc) -> (match p with
  | { f_NListDesc_nlNilTag = dtb__2558; f_NListDesc_nlConsTag = dtb__2559; f_NListDesc_nlConsFields = dtb__2560; f_NListDesc_nlMaxArity = dtb__2561 } -> dtb__2560
  | _ -> failwith "DT: impossible branch"
))

# 4429 "app/Vuna/Target/Native/Module.vuna"
let v_nlMaxArity = (fun (p : t_NListDesc) -> (match p with
  | { f_NListDesc_nlNilTag = dtb__2562; f_NListDesc_nlConsTag = dtb__2563; f_NListDesc_nlConsFields = dtb__2564; f_NListDesc_nlMaxArity = dtb__2565 } -> dtb__2565
  | _ -> failwith "DT: impossible branch"
))

# 4929 "app/Vuna/Target/Native/Module.vuna"
let v_nsDefs = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2566; f_NativeState_nsRecNames = dtb__2567; f_NativeState_nsChanged = dtb__2568; f_NativeState_nsAccNames = dtb__2569; f_NativeState_nsPruned = dtb__2570; f_NativeState_nsAliased = dtb__2571 } -> dtb__2566
  | _ -> failwith "DT: impossible branch"
))

# 4930 "app/Vuna/Target/Native/Module.vuna"
let v_nsRecNames = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2572; f_NativeState_nsRecNames = dtb__2573; f_NativeState_nsChanged = dtb__2574; f_NativeState_nsAccNames = dtb__2575; f_NativeState_nsPruned = dtb__2576; f_NativeState_nsAliased = dtb__2577 } -> dtb__2573
  | _ -> failwith "DT: impossible branch"
))

# 4931 "app/Vuna/Target/Native/Module.vuna"
let v_nsChanged = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2578; f_NativeState_nsRecNames = dtb__2579; f_NativeState_nsChanged = dtb__2580; f_NativeState_nsAccNames = dtb__2581; f_NativeState_nsPruned = dtb__2582; f_NativeState_nsAliased = dtb__2583 } -> dtb__2580
  | _ -> failwith "DT: impossible branch"
))

# 4932 "app/Vuna/Target/Native/Module.vuna"
let v_nsAccNames = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2584; f_NativeState_nsRecNames = dtb__2585; f_NativeState_nsChanged = dtb__2586; f_NativeState_nsAccNames = dtb__2587; f_NativeState_nsPruned = dtb__2588; f_NativeState_nsAliased = dtb__2589 } -> dtb__2587
  | _ -> failwith "DT: impossible branch"
))

# 4933 "app/Vuna/Target/Native/Module.vuna"
let v_nsPruned = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2590; f_NativeState_nsRecNames = dtb__2591; f_NativeState_nsChanged = dtb__2592; f_NativeState_nsAccNames = dtb__2593; f_NativeState_nsPruned = dtb__2594; f_NativeState_nsAliased = dtb__2595 } -> dtb__2594
  | _ -> failwith "DT: impossible branch"
))

# 4934 "app/Vuna/Target/Native/Module.vuna"
let v_nsAliased = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2596; f_NativeState_nsRecNames = dtb__2597; f_NativeState_nsChanged = dtb__2598; f_NativeState_nsAccNames = dtb__2599; f_NativeState_nsPruned = dtb__2600; f_NativeState_nsAliased = dtb__2601 } -> dtb__2601
  | _ -> failwith "DT: impossible branch"
))
